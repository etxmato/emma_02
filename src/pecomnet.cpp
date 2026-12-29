/*
 *******************************************************************
 *** This software is copyright 2008 by Marcel van Tongeren      ***
 *** You have permission to use, modify, copy, and distribute    ***
 *** this software so long as this copyright notice is retained. ***
 *** This software may not be used in commercial applications    ***
 *** without express written permission from the author.         ***
 *******************************************************************
 ***                                                             ***
 *** PecomNet is based on the pecom-file-server reference        ***
 *** implementation by Marko Šolajić                             ***
 *** (https://github.com/msolajic/pecom-file-server); his code   ***
 *** was used to create this implementation with his permission. ***
 ***                                                             ***
 *******************************************************************
*/

#include "wx/wxprec.h"

#ifdef __BORLANDC__
    #pragma hdrstop
#endif

#ifndef WX_PRECOMP
    #include "wx/wx.h"
#endif

#include <algorithm>
#include <set>
#include "wx/dir.h"
#include "wx/ffile.h"
#include "wx/filefn.h"
#include "wx/filename.h"

#include "main.h"
#include "pecomnet.h"

struct PecomNameLess
{
    bool operator()(const wxString &first, const wxString &second) const
    {
        return first.Upper() < second.Upper();
    }
};

static wxString addSlash(const wxString &path)
{
    if (path.Right(1) != "/" && path.Right(1) != "\\")
        return path + "/";
    return path;
}

static bool isPecomFileName(const wxString &path)
{
    return path.Right(6).Upper() == ".PECOM";
}

// Map a Pecom file name to its disk name. A name ending in ".pecom" (or the 3-char ".pec"
// extension the Pecom name parser can carry) is stored with a lowercase ".pecom" extension;
// any other name is used as-is.
static bool pecomDiskName(const wxString &filename, wxString &diskName)
{
    int dot = filename.Find('.', true);
    if (dot != wxNOT_FOUND)
    {
        wxString stem = filename.Left(dot);
        wxString ext = filename.Mid(dot + 1).Upper();
        if (ext == "PECOM" || ext == "PEC")
        {
            diskName = stem + ".pecom";
            return true;
        }
    }
    diskName = filename;
    return false;
}

// Size of the emulator .pecom header, following the file types handled by GuiMain::pload().
static size_t pecomHeaderLength(const std::vector<Byte> &file)
{
    if (file.empty())
        return 0;

    size_t length;
    switch (file[0])
    {
        case 1:                 // machine code LOAD: start/end/exec addresses
            length = 11;
        break;

        case 2:                 // regular LOAD
        case 3:                 // F&M BASIC LOAD
        case 6:                 // new regular LOAD
            length = 15;
        break;

        case 4:                 // old, incorrect data only LOAD
            length = 5;
        break;

        case 5:                 // data only LOAD
            length = 7;
        break;

        default:
            return 0;
    }
    return (file.size() >= length) ? length : 0;
}

// All PecomNet callbacks (switchQ, cycle, receivedByte, ...) run on the emulation thread.
// The message window must only be modified on the GUI thread: calling AppendText from the
// emulation thread races with AppKit's text checking and crashes in NSTextCheckingController.
// guiShowTextMessage() defers the message through EmmaCallAfter() to the GUI thread.
static void pecomMessage(const wxString &text)
{
    p_Main->guiShowTextMessage(text);
}

static bool jsonBool(const wxString &content, const wxString &key)
{
    int pos = content.Find("\"" + key + "\"");
    if (pos == wxNOT_FOUND)
        return false;
    int colon = content.Find(':', pos);
    if (colon == wxNOT_FOUND)
        return false;
    for (size_t i = colon + 1; i < content.Len(); i++)
    {
        EMMA_UNICHAR c = content[i];
        if (c == ' ' || c == '\t' || c == '\r' || c == '\n')
            continue;
        return c == 't';
    }
    return false;
}

PecomNet::PecomNet()
{
    cyclesPerMs_ = 0;
    lineActive_ = false;
    efLine_ = true;
    cycleCounter_ = 0;
    rxState_ = 0;
    rxBit_ = 0;
    rxByte_ = 0;
    bitCycles_ = PECOM_NET_BIT_CYCLES;
    bitFraction_ = 0;
    lastBitCycle_ = 0;
    lastBitValid_ = false;
    bitDeltaSum_ = 0;
    bitDeltaCount_ = 0;
    rxArmed_ = false;
    rxMode_ = PECOM_RX_OPCODE;
    rxRemaining_ = 0;
    printFrame_.clear();
    loggedIn_ = false;
    msgEnabled_ = true;
    writeMode_ = 0;
    writeTotalLen_ = 0;
    locksRlock_ = false;
    locksPlock_ = false;
}

PecomNet::~PecomNet()
{
}

void PecomNet::configure(PecomNetConfiguration configuration, double clockSpeed)
{
    pecomNetConfiguration_ = configuration;
    cyclesPerMs_ = clockSpeed * 1000000.0 / 8.0 / 1000.0;

    rootDir_ = addSlash(pecomNetConfiguration_.dirname);
    if (!wxDir::Exists(rootDir_))
        wxMkdir(rootDir_);
    loadLocks();

    p_Main->configureMessage(&pecomNetConfiguration_.ioGroupVector, "Pecom 64 Network File Server");
    p_Computer->setEfType(&pecomNetConfiguration_.ioGroupVector, pecomNetConfiguration_.ef, "network RX");
    p_Computer->setCycleType(CYCLE_TYPE_PECOM_NET, PECOM_NET_CYCLE);

    wxString message;
    p_Main->message("	Q: network data (Pecom to server)");
    message.Printf("	bit cell: %d CPU cycles (calibrated from RX waveform)", PECOM_NET_BIT_CYCLES);
    p_Main->message(message);
    message = "	directory: " + rootDir_;
    p_Main->message(message);
    if (pecomNetConfiguration_.printlog.Len() > 0)
    {
        message = "	print log: " + pecomNetConfiguration_.printlog;
        p_Main->message(message);
    }

    p_Main->message("");
}

void PecomNet::debugLog(const wxString &text)
{
#if PECOM_NET_DEBUG
    wxString message;
    int ioGroup = (p_Computer != NULL) ? p_Computer->getIoGroup() : -2;
    unsigned long long cpuCycles = (p_Computer != NULL) ? (unsigned long long)p_Computer->getCpuCycles() : 0;
    unsigned long long instructions = (p_Computer != NULL) ? (unsigned long long)p_Computer->getInstructionCounter() : 0;
    message.Printf("PecomNet[cyc=%06llu cpu=%06llu ins=%06llu g=%d] %s",
        (unsigned long long)cycleCounter_, cpuCycles, instructions, ioGroup, text.c_str());
    pecomMessage(message);
#else
    (void)text;
#endif
}

bool PecomNet::switchQ(int q, Word instructionAddress)
{
    // The ROM RX routine (0xE719) executes 0xE726 SEQ once it has seen the idle MARK line
    // and is about to wait for the start bit at 0xE727 BN2. That callback is the signal
    // that the Pecom is ready to receive the next byte from the server.
    if (instructionAddress == PECOM_NET_IQ_RXARM)
    {
        if (q == 1)
        {
            rxArmed_ = true;
            debugLog("Q 0xE726 SEQ -> RX armed");
        }
        return true;
    }
    if (instructionAddress == PECOM_NET_IQ_RXREQ)
    {
        debugLog("Q 0xE74F REQ (RX stop bit check done)");
        return true;
    }

    // Keyboard-loop LOGIN/message poll sends its start bit from 0x8E2C before entering the
    // TX bit loop at 0xE6ED; accept it as an alternative start bit.
    if (instructionAddress == PECOM_NET_IQ_POLLSTART)
    {
        if (q == 1)
        {
            debugLog("Q 0x8E2C SEQ (poll byte start bit)");
            rxState_ = 1;
            rxBit_ = 0;
            rxByte_ = 0;
            lastBitValid_ = false;
            bitDeltaSum_ = 0;
            bitDeltaCount_ = 0;
        }
        return true;
    }

    // Q callbacks (one per SEQ/REQ) are classified by the instruction address: only
    // callbacks from the ROM network TX routine belong to the network; all others keep
    // going to the Q printer decoder.
    if (instructionAddress < PECOM_NET_TX_FIRST || instructionAddress > PECOM_NET_TX_LAST)
        return false;

    switch (instructionAddress)
    {
        case PECOM_NET_IQ_PRESTART:
            rxState_ = 0;
            rxBit_ = 0;
            rxByte_ = 0;
            lastBitValid_ = false;
            bitDeltaSum_ = 0;
            bitDeltaCount_ = 0;
        break;

        case PECOM_NET_IQ_START:
            rxState_ = 1;
            rxBit_ = 0;
            rxByte_ = 0;
        break;

        case PECOM_NET_IQ_BIT0:
        case PECOM_NET_IQ_BIT1:
            if (rxState_ == 1 && rxBit_ < 8)
            {
                // Consecutive data-bit callbacks are exactly one bit cell apart; measure the
                // cell in cycle() ticks so DMA cycle stealing (<dma> stretch) is included.
                if (lastBitValid_)
                {
                    uint64_t delta = cycleCounter_ - lastBitCycle_;
                    if (delta >= 20 && delta <= 400)
                    {
                        bitDeltaSum_ += delta;
                        bitDeltaCount_++;
                    }
                }
                lastBitCycle_ = cycleCounter_;
                lastBitValid_ = true;

                if (q == 0)
                    rxByte_ |= (Byte)(1 << rxBit_);
                rxBit_++;
            }
        break;

        case PECOM_NET_IQ_PARITY:
            if (rxState_ == 1 && rxBit_ == 8)
                rxState_ = 2;
        break;

        case PECOM_NET_IQ_STOP:
        {
            wxString debugText;
            debugText.Printf("Q 0xE70D REQ stop bit (state=%d byte=0x%02X)", rxState_, (int)rxByte_);
            debugLog(debugText);
            if (bitDeltaCount_ > 0)
            {
                double bitCycles = (double)bitDeltaSum_ / (double)bitDeltaCount_;
                if (bitCycles != bitCycles_)
                {
                    wxString calText;
                    calText.Printf("bit cell calibrated %.2f -> %.2f ticks (from %d intervals)", bitCycles_, bitCycles, bitDeltaCount_);
                    debugLog(calText);
                    bitCycles_ = bitCycles;
                }
            }
            lastBitValid_ = false;
            bitDeltaSum_ = 0;
            bitDeltaCount_ = 0;
            if (rxState_ == 2)
                receivedByte(rxByte_);
            rxState_ = 0;
        }
        break;
    }
    return true;
}

void PecomNet::cycle()
{
    cycleCounter_++;

    if (txSegments_.empty())
    {
        efLine_ = true;
        lineActive_ = false;
    }
    else
    {
        LineSegment &segment = txSegments_.front();
        efLine_ = segment.level;
        lineActive_ = true;
        if (--segment.cycles == 0)
        {
            txSegments_.pop_front();
            if (txSegments_.empty())
                debugLog("TX line released (idle MARK)");
        }
    }

    // Queue pending TX actions. Frames are paced by the receiver: each frame starts only
    // after the ROM RX routine reached its wait loop (0xE726 SEQ), so replies can never
    // arrive while the Pecom is still busy elsewhere or in the middle of a separator.
    while (!txActions_.empty())
    {
        TxAction action = txActions_.front();
        if (action.type == PECOM_TX_FRAME)
        {
            if (!rxArmed_)
                break;
            rxArmed_ = false;
            wxString debugText;
            debugText.Printf("TX frame 0x%02X%s", (int)action.value, action.separator ? " +sep 0x00" : "");
            debugLog(debugText);
            queueByteFrame(action.value);
            if (action.separator)
                queueByteFrame(0x00);           // separator: start bit = trailing SPACE pulse for 0xE750
            txActions_.pop_front();
        }
        else
        {
            wxString debugText;
            debugText.Printf("TX %s for %llu cycles", action.type == PECOM_TX_IDLE ? "idle" : "break", (unsigned long long)action.cycles);
            debugLog(debugText);
            queueSegments(action.cycles, action.type == PECOM_TX_IDLE);
            txActions_.pop_front();
        }
    }
}

void PecomNet::queueSegments(uint64_t cycles, bool level)
{
    if (cycles == 0)
        return;

    if (!txSegments_.empty() && txSegments_.back().level == level)
        txSegments_.back().cycles += cycles;
    else
    {
        LineSegment segment = { level, cycles };
        txSegments_.push_back(segment);
    }
}

void PecomNet::queueBit(bool level)
{
    // Use the calibrated bit cell with a fractional accumulator so an average cell of e.g.
    // 76.5 ticks (DMA stretch 1.5 x 51) is produced exactly, as consecutive 76 and 77 ticks.
    bitFraction_ += bitCycles_;
    uint64_t cycles = (uint64_t)bitFraction_;
    if (cycles == 0)
        cycles = 1;
    bitFraction_ -= (double)cycles;
    queueSegments(cycles, level);
}

void PecomNet::queueByteFrame(Byte value)
{
    queueBit(false);                            // start bit (SPACE)
    for (int bit = 0; bit < 8; bit++)
        queueBit(((value >> bit) & 1) != 0);    // data bits LSB first (1 = MARK, 0 = SPACE)
    queueBit(true);                             // stop bit 1 (MARK)
    queueBit(true);                             // stop bit 2 (MARK): 8N2
}

uint64_t PecomNet::msToCycles(double ms)
{
    return (uint64_t)(ms * cyclesPerMs_ + 0.5);
}

void PecomNet::queueFrame(Byte value, bool separator)
{
    TxAction action;
    action.type = PECOM_TX_FRAME;
    action.value = value;
    action.separator = separator;
    action.cycles = 0;
    txActions_.push_back(action);
}

void PecomNet::queueIdleMs(double ms)
{
    TxAction action;
    action.type = PECOM_TX_IDLE;
    action.value = 0;
    action.separator = false;
    action.cycles = msToCycles(ms);
    if (action.cycles > 0)
        txActions_.push_back(action);
}

void PecomNet::queueBreakMs(double ms)
{
    TxAction action;
    action.type = PECOM_TX_BREAK;
    action.value = 0;
    action.separator = false;
    action.cycles = msToCycles(ms);
    if (action.cycles > 0)
        txActions_.push_back(action);
}

void PecomNet::transmit(const std::vector<Byte> &data, bool holdBreakAfter, double breakHoldMs)
{
    if (data.empty())
        return;

    {
        wxString debugText = "transmit queued:";
        for (size_t i = 0; i < data.size(); i++)
            debugText += wxString::Format(" %02X", (int)data[i]);
        if (holdBreakAfter)
            debugText += wxString::Format(" + hold break %.1f ms", breakHoldMs);
        debugLog(debugText);
    }

    if (holdBreakAfter)
    {
        // Last byte is not followed by a separator; a BREAK (line held SPACE) gives the
        // trailing SPACE pulse, then keeps the Pecom waiting at 0xE6D7 until it ends.
        for (size_t i = 0; i + 1 < data.size(); i++)
            queueFrame(data[i], true);
        queueFrame(data[data.size() - 1], false);
        queueIdleMs(8.0);                       // Python: wire time + 8 ms before the BREAK
        queueBreakMs(breakHoldMs);
    }
    else
    {
        for (size_t i = 0; i < data.size(); i++)
            queueFrame(data[i], true);
    }
}

// ---------------------------------------------------------------------------
// Receive protocol parser (port of pecom_file_server.py recv_header / run)
// ---------------------------------------------------------------------------

int PecomNet::fixedHeaderLength(Byte op)
{
    // Header length from opcode up to and including EOT (0x04); the XOR byte follows.
    switch (op)
    {
        case 0x80: return 14;   // WRITE / DWRITE / BWRITE
        case 0x81: return 12;   // PGREAD / DREAD / READ
        case 0x82: return 13;   // PGREAD / DREAD / READ with channel
        case 0x84: return 11;   // DEL
        case 0x85: return 20;   // REN
        case 0x86: return 20;   // COPY
        case 0x87: return 21;   // COPY with source channel
        case 0x88: return 13;   // SEND
        case 0x89: return 5;    // DSPY
        case 0x8A: return 5;    // DIR
        case 0x8B: return 5;    // DIR * / DIR <channel>
        case 0x8C: return 4;    // PLOCK
        case 0x8D: return 4;    // PUNLOCK
        case 0x8E: return 4;    // PRINT / LPRINT / LLIST
        case 0x8F: return 4;    // RLOCK
        case 0x90: return 11;   // DLOCK
        case 0x91: return 4;    // RUNLOCK
        case 0x92: return 11;   // DUNLOCK
    }
    return 0;
}

void PecomNet::receivedByte(Byte value)
{
    {
        wxString debugText;
        debugText.Printf("RX byte 0x%02X (mode %d, remaining %d, armed %d)", (int)value, rxMode_, rxRemaining_, rxArmed_ ? 1 : 0);
        debugLog(debugText);
    }

    switch (rxMode_)
    {
        case PECOM_RX_OPCODE:
            if (value == 0x04)
            {
                handleLoginPoll();
                return;
            }
            // Ignore 0x00 handshake bytes and values outside the opcode range 0x80..0x92
            if (value < 0x80 || value > 0x92)
                return;

            rxFrame_.clear();
            rxFrame_.push_back(value);

            if (value == 0x83)
            {
                // MSG: variable length, terminated by EOT (0x04), then XOR
                rxMode_ = PECOM_RX_MSG;
                return;
            }

            rxRemaining_ = fixedHeaderLength(value);
            if (rxRemaining_ > 0)
                rxMode_ = PECOM_RX_FIXED;
        break;

        case PECOM_RX_FIXED:
            rxFrame_.push_back(value);
            if (--rxRemaining_ == 0)
            {
                rxMode_ = PECOM_RX_OPCODE;
                processFrame();
            }
        break;

        case PECOM_RX_MSG:
            rxFrame_.push_back(value);
            if (value == 0x04 && rxFrame_.size() >= 3)
                rxMode_ = PECOM_RX_MSG_XOR;
            else if (rxFrame_.size() > 160)
                rxMode_ = PECOM_RX_OPCODE;      // oversized MSG: discard
        break;

        case PECOM_RX_MSG_XOR:
            rxFrame_.push_back(value);
            rxMode_ = PECOM_RX_OPCODE;
            processFrame();
        break;

        case PECOM_RX_WRITE:
            rxFrame_.push_back(value);
            if (--rxRemaining_ <= 0)
            {
                rxMode_ = PECOM_RX_OPCODE;
                processWriteData();
            }
        break;

        case PECOM_RX_PRINT:
            if (value == 0x04)
            {
                rxMode_ = PECOM_RX_OPCODE;
                processPrintData();
            }
            else
            {
                printFrame_.push_back(value);
                if (printFrame_.size() > 1024 * 1024)       // runaway protection
                    rxMode_ = PECOM_RX_OPCODE;
            }
        break;
    }
}

void PecomNet::processFrame()
{
    if (rxFrame_.size() < 2)
        return;

    Byte xorRx = rxFrame_.back();
    std::vector<Byte> hdr(rxFrame_.begin(), rxFrame_.end() - 1);
    if (hdr.back() != 0x04 || xorBytes(hdr, hdr.size()) != xorRx)
    {
        // XOR or EOT error: single 0x01 byte, no hold break
        std::vector<Byte> error;
        error.push_back(0x01);
        transmit(error);
        return;
    }
    handleCommand(hdr);
}

void PecomNet::handleCommand(const std::vector<Byte> &hdr)
{
    wxString message;
    message.Printf("PecomNet: command 0x%02X (%d bytes)", (int)hdr[0], (int)hdr.size());
    pecomMessage(message);

    switch (hdr[0])
    {
        case 0x80:
            handleWrite(hdr);
        break;

        case 0x81:
        case 0x82:
            handleRead(hdr);
        break;

        case 0x8A:
        case 0x8B:
            handleDir(hdr);
        break;

        case 0x83:
            handleMsg(hdr);
        break;

        case 0x84:
            handleDel(hdr);
        break;

        case 0x85:
            handleRen(hdr);
        break;

        case 0x86:
        case 0x87:
            handleCopy(hdr);
        break;

        case 0x88:
            handleSend(hdr);
        break;

        case 0x89:
            // DSPY not supported: ERR 88 on the Pecom
            sendError();
        break;

        case 0x8C:
        case 0x8D:
        case 0x8F:
        case 0x91:
            handleGlobalLock(hdr[0]);
        break;

        case 0x8E:
            handlePrint();
        break;

        case 0x90:
            handleDlock(hdr, true);
        break;

        case 0x92:
            handleDlock(hdr, false);
        break;

        default:
            sendError();
        break;
    }
}

void PecomNet::sendError()
{
    std::vector<Byte> data;
    data.push_back(0x00);
    data.push_back(0x01);
    transmit(data);
}

void PecomNet::sendAck()
{
    std::vector<Byte> data;
    data.push_back(0x00);
    data.push_back(0x00);
    transmit(data);
}

void PecomNet::sendDataBlock(const std::vector<Byte> &data, double preDataDelayMs)
{
    // Standard response: ACK1, ACK2, len_hi, len_lo (len = data size + 1), pause,
    // then ACK3 (0x00) + data + XOR.
    size_t totalLen = data.size() + 1;
    std::vector<Byte> prefix;
    prefix.push_back(0x00);
    prefix.push_back(0x00);
    prefix.push_back((Byte)((totalLen >> 8) & 0xFF));
    prefix.push_back((Byte)(totalLen & 0xFF));
    transmit(prefix);

    std::vector<Byte> body;
    body.push_back(0x00);
    body.insert(body.end(), data.begin(), data.end());
    body.push_back(xorBytes(data, data.size()));

    queueIdleMs(preDataDelayMs);
    transmit(body);
}

void PecomNet::handleLoginPoll()
{
    if (!loggedIn_)
    {
        loggedIn_ = true;
        pecomMessage("PecomNet: Pecom logged in (LPRINT/LLIST/PRINT redirected to server)");
    }

    std::vector<Byte> data;
    data.push_back(0x04);
    transmit(data, true, 40.0);                 // 0x04 followed by ~40 ms BREAK
}

void PecomNet::handleRead(const std::vector<Byte> &hdr)
{
    int channel = -1;
    wxString filename;
    Byte modeFlag;

    if (hdr[0] == 0x82)
    {
        channel = hdr[1];
        filename = parsePecomName(hdr, 2);
        modeFlag = hdr[11];
    }
    else
    {
        filename = parsePecomName(hdr, 1);
        modeFlag = hdr[10];
    }

    wxString channelInfo;
    if (channel >= 0)
        channelInfo = wxString::Format(" [ch=%d]", channel);

    wxString path = resolveFile(filename, channel);
    wxString message;
    if (path.IsEmpty())
    {
        message.Printf("PecomNet: READ/%s%s '%s' -> not found", modeName(modeFlag).c_str(), channelInfo.c_str(), filename.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    std::vector<Byte> data;
    wxFFile file(path, "rb");
    if (file.IsOpened())
    {
        wxFileOffset length = file.Length();
        if (length > 0)
        {
            data.resize((size_t)length);
            if (file.Read(&data[0], (size_t)length) != (size_t)length)
                data.clear();
        }
    }

    if (data.empty())
    {
        message.Printf("PecomNet: READ/%s%s '%s' -> empty", modeName(modeFlag).c_str(), channelInfo.c_str(), filename.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    size_t headerLength = 0;
    if (isPecomFileName(path))
    {
        headerLength = pecomHeaderLength(data);
        if (headerLength > 0)
            data.erase(data.begin(), data.begin() + headerLength);
    }

    if (data.empty())
    {
        message.Printf("PecomNet: READ/%s%s '%s' -> empty", modeName(modeFlag).c_str(), channelInfo.c_str(), filename.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    if (headerLength > 0)
        message.Printf("PecomNet: READ/%s%s '%s' (%d B, skipped %d B .pecom header)", modeName(modeFlag).c_str(), channelInfo.c_str(), filename.c_str(), (int)data.size(), (int)headerLength);
    else
        message.Printf("PecomNet: READ/%s%s '%s' (%d B)", modeName(modeFlag).c_str(), channelInfo.c_str(), filename.c_str(), (int)data.size());
    pecomMessage(message);

    // Editor (0x03) needs time to prepare memory; BASIC/MONITOR only a short pause.
    double delay = (modeFlag == 0x03) ? 350.0 + data.size() * 0.08 : 20.0;
    sendDataBlock(data, delay);
}

void PecomNet::handleWrite(const std::vector<Byte> &hdr)
{
    int totalLen = ((int)hdr[1] << 8) | hdr[2];
    wxString filename = parsePecomName(hdr, 3);
    Byte modeFlag = hdr[12];
    wxString message;

    message.Printf("PecomNet: WRITE/%s '%s' (%d B)", modeName(modeFlag).c_str(), filename.c_str(), totalLen);
    pecomMessage(message);

    if (filename.IsEmpty() || isDLocked(filename))
    {
        message.Printf("PecomNet: WRITE '%s' rejected (%s)", filename.c_str(), filename.IsEmpty() ? "empty name" : "DLOCK");
        pecomMessage(message);
        sendError();
        return;
    }

    writeFilename_ = filename;
    writeMode_ = modeFlag;
    writeTotalLen_ = totalLen;
    rxFrame_.clear();
    rxMode_ = PECOM_RX_WRITE;
    rxRemaining_ = writeTotalLen_ + 1;          // payload (mode flag + data) + XOR

    {
        wxString debugText;
        debugText.Printf("WRITE waiting for %d payload bytes (+1 XOR), armed %d", writeTotalLen_, rxArmed_ ? 1 : 0);
        debugLog(debugText);
    }

    // ACK (00 00) followed by a short BREAK: the Pecom waits at 0xE6D7 until the line releases.
    std::vector<Byte> ack;
    ack.push_back(0x00);
    ack.push_back(0x00);
    transmit(ack, true, 5.0);
}

void PecomNet::processWriteData()
{
    if (rxFrame_.empty())
    {
        rxMode_ = PECOM_RX_OPCODE;
        return;
    }

    Byte xorRx = rxFrame_.back();
    std::vector<Byte> payload(rxFrame_.begin(), rxFrame_.end() - 1);
    if (xorBytes(payload, payload.size()) != xorRx)
    {
        wxString debugText;
        debugText.Printf("WRITE XOR error: %d bytes, rx 0x%02X calc 0x%02X, data discarded", (int)payload.size(), (int)xorRx, (int)xorBytes(payload, payload.size()));
        debugLog(debugText);
        pecomMessage("PecomNet: WRITE XOR error, data discarded");
        std::vector<Byte> error;
        error.push_back(0x01);
        transmit(error);
        return;
    }

    // First payload byte is the mode flag; strip it before writing the file.
    std::vector<Byte> fileData;
    if (payload.size() > 1)
        fileData.assign(payload.begin() + 1, payload.end());

    wxString existing = resolveFile(writeFilename_, -1);
    wxString diskName;
    bool isPecom = pecomDiskName(writeFilename_, diskName);
    wxString outPath = existing.IsEmpty() ? rootDir_ + diskName : existing;

    std::vector<Byte> saveData = fileData;
    if (isPecom)
        saveData = pecomAddHeader(fileData, writeMode_);

    bool written = false;
    wxFFile file(outPath, "wb");
    if (file.IsOpened())
    {
        if (saveData.empty())
            written = true;
        else
            written = (file.Write(&saveData[0], saveData.size()) == saveData.size());
    }

    wxString message;
    if (!written)
    {
        message.Printf("PecomNet: WRITE failed to save '%s'", outPath.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    if (saveData.size() != fileData.size())
        message.Printf("PecomNet: WRITE saved '%s' (%d B payload, %d B with .pecom header)", outPath.c_str(), (int)fileData.size(), (int)saveData.size());
    else
        message.Printf("PecomNet: WRITE saved '%s' (%d B)", outPath.c_str(), (int)saveData.size());
    pecomMessage(message);
    sendAck();
}

std::vector<Byte> PecomNet::pecomAddHeader(const std::vector<Byte> &data, Byte mode)
{
    if (mode != 0x01 && mode != 0x81)
        return data;

    ComputerConfiguration configuration = p_Main->getConfiguration();
    std::vector<Byte> out;

    if (mode == 0x01)
    {
        // Basic program: same type 6 "New Regular LOAD" header as GuiMain::onPsave().
        Word ram = configuration.basicConfiguration.ramAddress.value;
        Byte highRam = (Byte)((ram >> 8) & 0xFF);
        Word defus = (Word)(ram + 0x0C);
        Word eop = (Word)(ram + data.size());
        Word extra = (Word)(eop + 9);

        out.reserve(15 + data.size());
        out.push_back(6);
        for (int i = 0; i < 4; i++)
            out.push_back((Byte)configuration.basicConfiguration.pLoadSaveName[i]);
        out.push_back((Byte)(((defus >> 8) & 0xFF) - highRam));
        out.push_back((Byte)(defus & 0xFF));
        out.push_back((Byte)(((eop >> 8) & 0xFF) - highRam));
        out.push_back((Byte)(eop & 0xFF));
        for (int i = 0; i < 3; i++)             // string, array, eod
        {
            out.push_back((Byte)(((extra >> 8) & 0xFF) - highRam));
            out.push_back((Byte)(extra & 0xFF));
        }
        out.insert(out.end(), data.begin(), data.end());
        return out;
    }

    // Data file: [5] + name (P-64) + array length (type 5 "Data only LOAD", 7-byte header).
    size_t arrayLength = data.size();
    out.reserve(7 + data.size());
    out.push_back(5);
    for (int i = 0; i < 4; i++)
        out.push_back((Byte)configuration.basicConfiguration.pLoadSaveName[i]);
    out.push_back((Byte)((arrayLength >> 8) & 0xFF));
    out.push_back((Byte)(arrayLength & 0xFF));    // array length: treat payload as arrays
    out.insert(out.end(), data.begin(), data.end());
    return out;
}

void PecomNet::handleMsg(const std::vector<Byte> &hdr)
{
    if (hdr.size() < 3)
    {
        sendError();
        return;
    }

    Byte arg = hdr[1];
    if (arg == 0xFF)
    {
        msgEnabled_ = false;
        pecomMessage("PecomNet: MSG disabled (station messages off)");
        sendAck();
        return;
    }
    if (arg == 0x80)
    {
        msgEnabled_ = true;
        pecomMessage("PecomNet: MSG enabled (station messages on)");
        sendAck();
        return;
    }

    wxString text;
    for (size_t i = 2; i + 1 < hdr.size(); i++)
        text += (wxChar)(hdr[i] >= 32 && hdr[i] < 127 ? hdr[i] : '?');

    if (!msgEnabled_)
    {
        wxString message;
        message.Printf("PecomNet: MSG to station %d rejected (disabled): \"%s\"", arg, text.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    wxString message;
    message.Printf("PecomNet: MSG to station %d: \"%s\"", arg, text.c_str());
    pecomMessage(message);
    sendAck();
}

void PecomNet::handleSend(const std::vector<Byte> &hdr)
{
    if (hdr.size() < 11)
    {
        sendError();
        return;
    }

    Byte destination = hdr[1];
    wxString filename = parsePecomName(hdr, 2);
    wxString message;
    if (destination == 0x2A)
        message.Printf("PecomNet: SEND '%s' to all stations (logged)", filename.c_str());
    else
        message.Printf("PecomNet: SEND '%s' to station %d (logged)", filename.c_str(), destination);
    pecomMessage(message);
    sendAck();
}

void PecomNet::handleDir(const std::vector<Byte> &hdr)
{
    std::vector<wxString> lines;

    if (hdr[0] == 0x8A)
    {
        directoryFiles(rootDir_, lines, true);
        if (lines.empty())
            lines.push_back("(PRAZAN DIREKTORIJUM)");
    }
    else if (hdr[1] == 0x2A)
    {
        directoryFiles(rootDir_, lines, true);
        for (int ch = 0; ch < 16; ch++)
        {
            wxString sub = rootDir_ + wxString::Format("%d", ch);
            if (wxDir::Exists(sub))
            {
                std::vector<wxString> subFiles = listDirFiles(sub);
                lines.push_back(wxString::Format("--- KANAL %d (%d) ---", ch, (int)subFiles.size()));
                directoryFiles(sub, lines, false);
            }
        }
        if (lines.empty())
            lines.push_back("(PRAZAN DIREKTORIJUM)");
    }
    else
    {
        int channel = hdr[1];
        wxString sub = rootDir_ + wxString::Format("%d", channel);
        if (wxDir::Exists(sub))
        {
            directoryFiles(sub, lines, false);
            if (lines.empty())
                lines.push_back(wxString::Format("KANAL %d: (PRAZNO)", channel));
        }
        else
            lines.push_back(wxString::Format("KANAL %d: (NEMA FOLDERA)", channel));
    }

    wxString message;
    message.Printf("PecomNet: DIR -> %d line(s)", (int)lines.size());
    pecomMessage(message);

    wxString text;
    for (size_t i = 0; i < lines.size(); i++)
    {
        text += lines[i];
        text += "\r";
    }

    std::vector<Byte> data;
    for (size_t i = 0; i < text.Len(); i++)
    {
        EMMA_UNICHAR c = text[i];
        unsigned int value = EMMA_CHAR_VALUE(c);
        data.push_back((Byte)(value < 128 ? value : '?'));
    }

    double delay = 350.0 + data.size() * 0.08;  // 0.35 s + 80 us per byte
    sendDataBlock(data, delay);
}

void PecomNet::handleDel(const std::vector<Byte> &hdr)
{
    if (hdr.size() < 11)
    {
        sendError();
        return;
    }

    wxString pattern = parsePecomName(hdr, 1);
    std::vector<wxString> files = listDirFiles(rootDir_);
    std::vector<wxString> matched;
    for (size_t i = 0; i < files.size(); i++)
    {
        if (matchPecomWildcard(files[i], hdr, 1))
            matched.push_back(files[i]);
    }

    wxString message;
    if (matched.empty())
    {
        message.Printf("PecomNet: DEL '%s' -> no match", pattern.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    int deleted = 0;
    int blocked = 0;
    for (size_t i = 0; i < matched.size(); i++)
    {
        if (isDLocked(matched[i]))
            blocked++;
        else if (wxRemoveFile(rootDir_ + matched[i]))
            deleted++;
        else
            blocked++;
    }

    message.Printf("PecomNet: DEL '%s' -> deleted %d, blocked %d", pattern.c_str(), deleted, blocked);
    pecomMessage(message);
    if (deleted > 0 && blocked == 0)
        sendAck();
    else
        sendError();
}

void PecomNet::handleRen(const std::vector<Byte> &hdr)
{
    if (hdr.size() < 20)
    {
        sendError();
        return;
    }

    wxString oldName = parsePecomName(hdr, 1);
    wxString newName = parsePecomName(hdr, 10);
    wxString message;

    wxString srcPath = resolveFile(oldName, -1);
    if (oldName.IsEmpty() || newName.IsEmpty() || srcPath.IsEmpty() ||
        isDLocked(oldName) || isDLocked(newName))
    {
        message.Printf("PecomNet: REN '%s' -> '%s' rejected", oldName.c_str(), newName.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    wxString dstExisting = resolveFile(newName, -1);
    if (!dstExisting.IsEmpty())
    {
        if (dstExisting.Upper() == srcPath.Upper())
        {
            message.Printf("PecomNet: REN '%s' -> '%s' (same file)", oldName.c_str(), newName.c_str());
            pecomMessage(message);
            sendAck();
            return;
        }
        message.Printf("PecomNet: REN '%s' -> '%s' rejected (destination exists)", oldName.c_str(), newName.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    wxString dstDiskName;
    pecomDiskName(newName, dstDiskName);
    wxString dstPath = rootDir_ + dstDiskName;
    if (!wxRenameFile(srcPath, dstPath, false))
    {
        message.Printf("PecomNet: REN '%s' -> '%s' failed", oldName.c_str(), newName.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    message.Printf("PecomNet: REN '%s' -> '%s'", oldName.c_str(), newName.c_str());
    pecomMessage(message);
    sendAck();
}

void PecomNet::handleCopy(const std::vector<Byte> &hdr)
{
    int channel = -1;
    size_t srcOffset = 1;
    size_t dstOffset = 10;

    if (hdr[0] == 0x87)
    {
        if (hdr.size() < 21)
        {
            sendError();
            return;
        }
        channel = hdr[1];
        srcOffset = 2;
        dstOffset = 11;
    }
    else if (hdr.size() < 20)
    {
        sendError();
        return;
    }

    wxString srcName = parsePecomName(hdr, srcOffset);
    wxString dstName = parsePecomName(hdr, dstOffset);
    wxString channelInfo;
    if (channel >= 0)
        channelInfo = wxString::Format(" [ch=%d]", channel);
    wxString message;

    wxString srcPath = resolveFile(srcName, channel);
    if (srcName.IsEmpty() || dstName.IsEmpty() || srcPath.IsEmpty() || isDLocked(dstName))
    {
        message.Printf("PecomNet: COPY%s '%s' -> '%s' rejected", channelInfo.c_str(), srcName.c_str(), dstName.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    wxString dstExisting = resolveFile(dstName, -1);
    wxString dstDiskName;
    pecomDiskName(dstName, dstDiskName);
    wxString dstPath = dstExisting.IsEmpty() ? rootDir_ + dstDiskName : dstExisting;
    if (dstPath.Upper() == srcPath.Upper() || !wxCopyFile(srcPath, dstPath, true))
    {
        message.Printf("PecomNet: COPY%s '%s' -> '%s' failed", channelInfo.c_str(), srcName.c_str(), dstName.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    message.Printf("PecomNet: COPY%s '%s' -> '%s'", channelInfo.c_str(), srcName.c_str(), dstName.c_str());
    pecomMessage(message);
    sendAck();
}

void PecomNet::handleDlock(const std::vector<Byte> &hdr, bool lock)
{
    if (hdr.size() < 11)
    {
        sendError();
        return;
    }

    wxString pattern = parsePecomName(hdr, 1);
    std::vector<wxString> files = listDirFiles(rootDir_);
    std::vector<wxString> matched;
    for (size_t i = 0; i < files.size(); i++)
    {
        if (matchPecomWildcard(files[i], hdr, 1))
            matched.push_back(files[i]);
    }

    wxString message;
    if (matched.empty())
    {
        message.Printf("PecomNet: %s '%s' -> no match", lock ? "DLOCK" : "DUNLOCK", pattern.c_str());
        pecomMessage(message);
        sendError();
        return;
    }

    std::set<wxString> locks(locksDlock_.begin(), locksDlock_.end());
    for (size_t i = 0; i < matched.size(); i++)
    {
        wxString entry = matched[i].Upper();
        if (lock)
            locks.insert(entry);
        else
            locks.erase(entry);
    }
    locksDlock_.assign(locks.begin(), locks.end());
    saveLocks();

    message.Printf("PecomNet: %s '%s' -> %d file(s)", lock ? "DLOCK" : "DUNLOCK", pattern.c_str(), (int)matched.size());
    pecomMessage(message);
    sendAck();
}

void PecomNet::handleGlobalLock(Byte op)
{
    wxString label;
    switch (op)
    {
        case 0x8C:
            locksPlock_ = true;
            label = "PLOCK";
        break;

        case 0x8D:
            locksPlock_ = false;
            label = "PUNLOCK";
        break;

        case 0x8F:
            locksRlock_ = true;
            label = "RLOCK";
        break;

        case 0x91:
            locksRlock_ = false;
            label = "RUNLOCK";
        break;

        default:
            sendError();
            return;
    }

    saveLocks();
    pecomMessage("PecomNet: " + label);
    sendAck();
}

void PecomNet::handlePrint()
{
    printFrame_.clear();
    rxMode_ = PECOM_RX_PRINT;
    pecomMessage("PecomNet: PRINT/LPRINT/LLIST");

    std::vector<Byte> ack;
    ack.push_back(0x00);
    ack.push_back(0x00);
    transmit(ack, true, 5.0);                   // ACK followed by 5 ms BREAK, then print text
}

void PecomNet::processPrintData()
{
    wxString text;
    for (size_t i = 0; i < printFrame_.size(); i++)
    {
        Byte value = printFrame_[i];
        text += (wxChar)(value < 128 ? value : '?');
    }
    text.Replace("\r\n", "\n");
    text.Replace("\r", "\n");
    if (!text.IsEmpty() && text[text.Len() - 1] != '\n')
        text += "\n";

    wxString message;
    message.Printf("PecomNet: PRINT (%d B)", (int)printFrame_.size());
    pecomMessage(message);
    if (!text.IsEmpty())
        pecomMessage(text);
    appendPrintLog(text);
    printFrame_.clear();
}

void PecomNet::appendPrintLog(const wxString &text)
{
    if (pecomNetConfiguration_.printlog.IsEmpty())
        return;

    wxString path = pecomNetConfiguration_.printlog;
    bool absolute = path.StartsWith("/") || path.StartsWith("\\") ||
        (path.Len() > 1 && path[1] == ':');
    if (!absolute)
        path = rootDir_ + path;

    wxFFile file(path, "ab");
    if (file.IsOpened())
        file.Write(text, wxConvUTF8);
}

// ---------------------------------------------------------------------------
// File system helpers
// ---------------------------------------------------------------------------

void PecomNet::loadLocks()
{
    locksDlock_.clear();
    locksRlock_ = false;
    locksPlock_ = false;

    wxString path = rootDir_ + pecomNetConfiguration_.lockfile;
    if (!wxFile::Exists(path))
        return;

    wxString content;
    wxFFile file(path, "rb");
    if (!file.IsOpened())
        return;
    if (!file.ReadAll(&content, wxConvUTF8))
        return;

    int pos = content.Find("\"dlock\"");
    if (pos != wxNOT_FOUND)
    {
        int open = content.Find('[', pos);
        int close = (open == wxNOT_FOUND) ? wxNOT_FOUND : content.Find(']', open);
        if (open != wxNOT_FOUND && close != wxNOT_FOUND)
        {
            wxString list = content.Mid(open + 1, close - open - 1);
            int start = 0;
            while (true)
            {
                int q1 = list.Find('"', start);
                if (q1 == wxNOT_FOUND)
                    break;
                int q2 = list.Find('"', q1 + 1);
                if (q2 == wxNOT_FOUND)
                    break;
                locksDlock_.push_back(list.Mid(q1 + 1, q2 - q1 - 1).Upper());
                start = q2 + 1;
            }
            std::sort(locksDlock_.begin(), locksDlock_.end());
            locksDlock_.erase(std::unique(locksDlock_.begin(), locksDlock_.end()), locksDlock_.end());
        }
    }
    locksRlock_ = jsonBool(content, "rlock");
    locksPlock_ = jsonBool(content, "plock");
}

void PecomNet::saveLocks()
{
    wxString path = rootDir_ + pecomNetConfiguration_.lockfile;
    wxString content = "{\n  \"dlock\": [";

    if (locksDlock_.empty())
        content += "],\n";
    else
    {
        content += "\n";
        for (size_t i = 0; i < locksDlock_.size(); i++)
        {
            content += "    \"" + locksDlock_[i] + "\"";
            if (i + 1 < locksDlock_.size())
                content += ",";
            content += "\n";
        }
        content += "  ],\n";
    }
    content += wxString("  \"rlock\": ") + (locksRlock_ ? "true" : "false") + ",\n";
    content += wxString("  \"plock\": ") + (locksPlock_ ? "true" : "false") + "\n";
    content += "}\n";

    wxFFile file(path, "wb");
    if (file.IsOpened())
        file.Write(content, wxConvUTF8);
}

bool PecomNet::isDLocked(const wxString &filename)
{
    wxString upperName = filename.Upper();
    wxString diskName;
    pecomDiskName(filename, diskName);
    wxString upperDiskName = diskName.Upper();
    for (size_t i = 0; i < locksDlock_.size(); i++)
    {
        if (locksDlock_[i] == upperName || locksDlock_[i] == upperDiskName)
            return true;
    }
    return false;
}

bool PecomNet::matchPecomWildcard(const wxString &entry, const std::vector<Byte> &hdr, size_t offset)
{
    wxString patternName, patternExt, stem, ext;
    splitPecomName(hdr, offset, patternName, patternExt);
    splitDiskName(entry, stem, ext);

    if (patternName != "*" && patternName != stem)
        return false;
    if (patternExt == "*")
        return true;
    if (patternExt == ext)
        return true;
    // On the Pecom a .pecom file can only be addressed with the 3-char .PEC alias.
    return patternExt == "PEC" && ext == "PECOM";
}

std::vector<wxString> PecomNet::listDirFiles(const wxString &directory)
{
    std::vector<wxString> files;
    if (!wxDir::Exists(directory))
        return files;

    wxDir dir(directory);
    if (!dir.IsOpened())
        return files;

    wxString name;
    bool more = dir.GetFirst(&name, wxEmptyString, wxDIR_FILES);
    while (more)
    {
        if (!name.StartsWith("."))
            files.push_back(name);
        more = dir.GetNext(&name);
    }
    std::sort(files.begin(), files.end(), PecomNameLess());
    return files;
}

wxString PecomNet::channelDir(int channel)
{
    if (channel >= 0)
    {
        wxString sub = rootDir_ + wxString::Format("%d", channel);
        if (wxDir::Exists(sub))
            return addSlash(sub);
    }
    return rootDir_;
}

wxString PecomNet::resolveFile(const wxString &filename, int channel)
{
    wxString searchDir = channelDir(channel);
    wxString diskName;
    pecomDiskName(filename, diskName);
    wxString target = diskName.Upper();
    std::vector<wxString> files = listDirFiles(searchDir);
    for (size_t i = 0; i < files.size(); i++)
    {
        if (files[i].Upper() == target)
            return searchDir + files[i];
    }
    return "";
}

wxString PecomNet::modeName(Byte mode)
{
    switch (mode)
    {
        case 0x01: return "BASIC";
        case 0x81: return "DATA";
        case 0x02: return "MON";
        case 0x03: return "EDIT";
    }
    return wxString::Format("0x%02X", (int)mode);
}

void PecomNet::directoryFiles(const wxString &directory, std::vector<wxString> &lines, bool lockMark)
{
    wxString dir = addSlash(directory);
    std::vector<wxString> files = listDirFiles(directory);
    for (size_t i = 0; i < files.size(); i++)
    {
        wxULongLong size = wxFileName::GetSize(dir + files[i]);
        wxString line = formatDirName(files[i]);
        if (size == wxInvalidSize)
            line += wxString::Format(" %6ld", 0L);
        else
            line += wxString::Format(" %6lu", (unsigned long)size.GetValue());
        if (lockMark && isDLocked(files[i]))
            line += " *";
        lines.push_back(line);
    }
}

wxString PecomNet::rawName(const std::vector<Byte> &hdr, size_t offset, int length)
{
    wxString result;
    for (int i = 0; i < length; i++)
    {
        if (offset + (size_t)i < hdr.size())
            result += (wxChar)(unsigned char)hdr[offset + (size_t)i];
    }
    return result;
}

void PecomNet::splitPecomName(const std::vector<Byte> &hdr, size_t offset, wxString &name, wxString &ext)
{
    name = rawName(hdr, offset, 6).Upper();
    name.Trim(true).Trim(false);
    name.Replace("/", "");
    name.Replace("\\", "");
    ext = rawName(hdr, offset + 6, 3).Upper();
    ext.Trim(true).Trim(false);
    ext.Replace("/", "");
    ext.Replace("\\", "");
}

wxString PecomNet::parsePecomName(const std::vector<Byte> &hdr, size_t offset)
{
    wxString name, ext;
    splitPecomName(hdr, offset, name, ext);
    if (ext.IsEmpty())
        return name;
    return name + "." + ext;
}

void PecomNet::splitDiskName(const wxString &entry, wxString &stem, wxString &ext)
{
    wxString upperEntry = entry.Upper();
    int dot = upperEntry.Find('.', true);
    if (dot == wxNOT_FOUND)
    {
        stem = upperEntry;
        ext = "";
    }
    else
    {
        stem = upperEntry.Left(dot);
        ext = upperEntry.Mid(dot + 1);
    }
}

wxString PecomNet::formatDirName(const wxString &entry)
{
    wxString stem, ext;
    splitDiskName(entry, stem, ext);
    if (ext.IsEmpty())
        return wxString::Format("%-10s", stem.c_str());
    return wxString::Format("%-6s.%-3s", stem.c_str(), ext.c_str());
}

Byte PecomNet::xorBytes(const std::vector<Byte> &data, size_t end)
{
    Byte x = 0;
    for (size_t i = 0; i < end && i < data.size(); i++)
        x ^= data[i];
    return x;
}

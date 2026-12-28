#ifndef PECOMNET_H
#define PECOMNET_H

// Pecom 64 network file server (PecomNet) for the Ei Pecom 64 MMS network.
// The protocol and server behaviour are based on the pecom-file-server reference implementation
// by Marko Šolajić (https://github.com/msolajic/pecom-file-server); his code was used to create
// this implementation with his permission.

#include <deque>
#include <vector>

#include "computerconfig.h"

// Pecom 64 ROM network bit-bang routines (pecom64.v4.bin; 0xE000-0xEA90 identical in RU170887).
// TX routine: entry 0xE6CF, returns via 0xE6CE (SEP R3); it sends one byte per call.
#define PECOM_NET_TX_FIRST 0xE6CF
#define PECOM_NET_TX_LAST  0xE715

// SEQ/REQ instruction addresses inside the ROM network TX routine:
#define PECOM_NET_IQ_PRESTART 0xE6D1   // REQ, line idle
#define PECOM_NET_IQ_START    0xE6DE   // SEQ, start bit (SPACE)
#define PECOM_NET_IQ_BIT1     0xE6EF   // REQ (Q=0), data bit 1
#define PECOM_NET_IQ_BIT0     0xE6F2   // SEQ (Q=1), data bit 0
#define PECOM_NET_IQ_PARITY   0xE704   // SEQ, trailing SPACE bit
#define PECOM_NET_IQ_STOP     0xE70D   // REQ, stop bit (MARK)

// Keyboard-loop LOGIN/message poll: emits the start bit with its own SEQ at 0x8E2C and then
// jumps into the TX bit loop at 0xE6ED (data bits at 0xE6F2/0xE6EF, parity 0xE704, stop 0xE70D).
#define PECOM_NET_IQ_POLLSTART 0x8E2C  // SEQ, start bit of the 0x04 poll byte

// SEQ/REQ instruction addresses inside the ROM network RX routine (0xE719, returns via 0xE718):
#define PECOM_NET_IQ_RXARM    0xE726   // SEQ, receiver armed: idle MARK seen, about to wait for start bit
#define PECOM_NET_IQ_RXREQ    0xE74F   // REQ, after stop bit check, before waiting for trailing SPACE pulse

// Nominal bit cell = 51 CPU machine cycles (the ROM delay loops; 4800 bps on real hardware).
// The Pecom 64 config has periodic DMA cycles (<dma out="1">2</dma>), so every CPU machine cycle
// is stretched by DMA cycles in the emulator's cycle() tick stream. PecomNet therefore measures
// the bit period of the Pecom's own TX waveform (between data bit Q callbacks) and uses the
// measured value for the server TX bit cell; this value is only the initial fallback.
#define PECOM_NET_BIT_CYCLES 51

// TX action types (server -> Pecom); frames wait for the RX armed callback (0xE726)
#define PECOM_TX_FRAME 0
#define PECOM_TX_IDLE  1
#define PECOM_TX_BREAK 2

// RX protocol parser modes
#define PECOM_RX_OPCODE  0
#define PECOM_RX_FIXED   1
#define PECOM_RX_MSG     2
#define PECOM_RX_MSG_XOR 3
#define PECOM_RX_WRITE   4
#define PECOM_RX_PRINT   5

// Set to 1 to log PecomNet line-level diagnostics (Q events, TX frames, RX bytes, EF2 and
// ioGroup changes) to the Emma 02 message window; set to 0 to disable. Keep 0 for normal use:
// a larger program produces hundreds of lines.
#define PECOM_NET_DEBUG 0

class PecomNet
{
public:
    PecomNet();
    ~PecomNet();

    void configure(PecomNetConfiguration configuration, double clockSpeed);

    bool switchQ(int q, Word instructionAddress);
    bool isLineActive() { return lineActive_; }
    int ef() { return efLine_ ? 1 : 0; }
    void cycle();

    // Server -> Pecom transmitter (tx_mode "zero": every byte is followed by a 0x00 separator)
    void transmit(const std::vector<Byte> &data, bool holdBreakAfter = false, double breakHoldMs = 5.0);
    void queueIdleMs(double ms);
    void queueBreakMs(double ms);

protected:
    struct LineSegment
    {
        bool level;
        uint64_t cycles;
    };

    struct TxAction
    {
        int type;
        Byte value;
        bool separator;
        uint64_t cycles;
    };

    // Line layer
    void queueSegments(uint64_t cycles, bool level);
    void queueBit(bool level);
    void queueByteFrame(Byte value);
    void queueFrame(Byte value, bool separator);
    uint64_t msToCycles(double ms);
    void receivedByte(Byte value);
    void debugLog(const wxString &text);

    // Protocol layer
    int fixedHeaderLength(Byte op);
    void processFrame();
    void handleCommand(const std::vector<Byte> &hdr);
    void sendError();
    void sendAck();
    void sendDataBlock(const std::vector<Byte> &data, double preDataDelayMs);
    void handleLoginPoll();
    void handleDir(const std::vector<Byte> &hdr);
    void handleRead(const std::vector<Byte> &hdr);
    void handleWrite(const std::vector<Byte> &hdr);
    void processWriteData();
    void handleDel(const std::vector<Byte> &hdr);
    void handleRen(const std::vector<Byte> &hdr);
    void handleCopy(const std::vector<Byte> &hdr);
    void handleDlock(const std::vector<Byte> &hdr, bool lock);
    void handleGlobalLock(Byte op);
    void handlePrint();
    void processPrintData();
    void appendPrintLog(const wxString &text);
    void handleMsg(const std::vector<Byte> &hdr);
    void handleSend(const std::vector<Byte> &hdr);
    std::vector<Byte> pecomAddHeader(const std::vector<Byte> &data, Byte mode);

    // File system helpers
    void loadLocks();
    void saveLocks();
    bool isDLocked(const wxString &filename);
    bool matchPecomWildcard(const wxString &entry, const std::vector<Byte> &hdr, size_t offset);
    std::vector<wxString> listDirFiles(const wxString &directory);
    wxString channelDir(int channel);
    wxString resolveFile(const wxString &filename, int channel);
    void directoryFiles(const wxString &directory, std::vector<wxString> &lines, bool lockMark);
    static wxString modeName(Byte mode);
    static wxString rawName(const std::vector<Byte> &hdr, size_t offset, int length);
    static void splitPecomName(const std::vector<Byte> &hdr, size_t offset, wxString &name, wxString &ext);
    static wxString parsePecomName(const std::vector<Byte> &hdr, size_t offset);
    static void splitDiskName(const wxString &entry, wxString &stem, wxString &ext);
    static wxString formatDirName(const wxString &entry);
    static Byte xorBytes(const std::vector<Byte> &data, size_t end);

    PecomNetConfiguration pecomNetConfiguration_;
    double cyclesPerMs_;
    wxString rootDir_;

    bool lineActive_;      // server is driving EF2 (transmitting or holding BREAK)
    bool efLine_;          // EF2 towards the Pecom: true = MARK (idle), false = SPACE
    uint64_t cycleCounter_;
    std::deque<LineSegment> txSegments_;
    std::deque<TxAction> txActions_;
    bool rxArmed_;         // RX routine executed 0xE726 SEQ and is waiting for a start bit

    int rxState_;          // 0 = idle, 1 = data bits, 2 = parity bit received
    int rxBit_;
    Byte rxByte_;

    // Bit-timing calibration measured from the Pecom TX waveform (in cycle() ticks)
    double bitCycles_;     // current bit cell length
    double bitFraction_;   // fractional remainder for queueBit()
    uint64_t lastBitCycle_;
    bool lastBitValid_;
    uint64_t bitDeltaSum_;
    int bitDeltaCount_;

    int rxMode_;
    int rxRemaining_;
    std::vector<Byte> rxFrame_;
    std::vector<Byte> printFrame_;

    bool loggedIn_;
    bool msgEnabled_;
    wxString writeFilename_;
    Byte writeMode_;
    int writeTotalLen_;
    std::vector<wxString> locksDlock_;
    bool locksRlock_;
    bool locksPlock_;
};

#endif    // PECOMNET_H

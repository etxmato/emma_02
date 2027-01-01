#ifndef MACHINE_H
#define MACHINE_H

// Same convention as cdp1802.h / lcd: the project headers use unqualified
// vector/bitset. machine.h is included before xmlemu.h (where these used to
// come from via cdp1802.h), so bring them in here before computerconfig.h.
#include <vector>
#include <bitset>
#include <deque>
#include <map>
#include <memory>
using namespace std;

#include "wx/thread.h"
#include "wx/datetime.h"
#include "wx/gdicmn.h"
#include "wx/timer.h"

#ifndef FDCTYPE_MAX
#define FDCTYPE_MAX 3
#endif
#include "definition.h"
#include "computerconfig.h"
#include "machinedebugger.h"

// Forward declarations: Machine only stores pointers to these (defined by the
// includes that follow in main.h), so it can be included before xmlemu.h and
// the GUI class headers.
class Computer;
class Video;
class Serial;
class Printer;
class PecomNet;
class VIS1870;
class Tms9918;
class i8275;
class MC6845;
class HD44780;
class Scn2672;
class mc6847;
class Pixie;
class PixieFred;
class PixieVip2K;
class PixieStudioIV;
class Ct2425;
class AudioMixer;

// MachineLink: bounded thread-safe byte pipe between two machines' link
// endpoints (step 1.5). Each direction is an independent FIFO; the sending
// machine's emulation thread writes and the receiving machine's emulation
// thread polls non-blockingly, so neither thread ever blocks on the peer.
class MachineLinkQueue
{
public:
    MachineLinkQueue() : maxBytes_((size_t)65536) {}

    void write(Byte value)
    {
        wxCriticalSectionLocker lock(criticalSection_);
        if (bytes_.size() >= maxBytes_)
            bytes_.pop_front();
        bytes_.push_back(value);
    }

    bool read(Byte &value)
    {
        wxCriticalSectionLocker lock(criticalSection_);
        if (bytes_.empty())
            return false;
        value = bytes_.front();
        bytes_.pop_front();
        return true;
    }

private:
    wxCriticalSection criticalSection_;
    std::deque<Byte> bytes_;
    size_t maxBytes_;
};

class MachineLinkEndpoint
{
public:
    MachineLinkEndpoint(std::shared_ptr<MachineLinkQueue> transmitQueue, std::shared_ptr<MachineLinkQueue> receiveQueue)
        : transmitQueue_(transmitQueue), receiveQueue_(receiveQueue) {}

    void transmit(Byte value) { transmitQueue_->write(value); }
    bool receive(Byte &value) { return receiveQueue_->read(value); }

private:
    std::shared_ptr<MachineLinkQueue> transmitQueue_;
    std::shared_ptr<MachineLinkQueue> receiveQueue_;
};

// Machine identity shown in the GUI (was defined in guimain.h).
class ComputerInfo
{
public:
    wxString gui;
    wxString name;
    wxString configuration;
//    wxString extension;
    wxString ploadExtension;
};

// Machine context: per-instance emulated computer and its devices.
//
// Included early in main.h (before the GUI class headers), because the GUI
// class inline accessors (guimain.h) read currentMachine()->configuration.
// In the single-machine Phase 0 state the globals that used to live in main.h
// (p_Computer, p_Video, p_Vt100, p_Serial, pixiePointer, ...) as well as the
// GUI's computerConfiguration are members of the one Machine and are reached
// through the compatibility macros at the end of main.h. Later phases give the
// Suite one Machine per emulated instance.
//
// Do NOT declare local or member variables named p_Computer, p_Video,
// p_Vt100, p_Serial, p_Printer, p_PecomNet, <device>Pointer or
// computerConfiguration: those names are macros that expand to
// currentMachine()->member.

class Machine
{
public:
    Machine()
    {
        // Per-machine GUI selection/identity state (was in GuiMain).
        // The defaults match Main::readConfig().
        beepTimerPointer = NULL;
        running = false;
        cpuTypeXml = -1;
        cpuStartupRegisters = STARTUP_RANDOM;
        cpuStartupRam = STARTUP_ZEROED;
        cpuStartupVideoRam = STARTUP_ZEROED;
        keyboardType = "us";

        // Default to no debug support; the primary machine binds Main in its
        // constructor (Main implements MachineDebugger via GuiDebugger).
        debugger = nullDebugger();

        suiteId = "";
        suiteDebug = false;

        clear();
    }

    // Reset all per-machine pointers/counters without deleting anything.
    // Does not touch the process-wide GUI objects (p_Main, print/page setup).
    // The configuration is kept: it persists across runs like the old
    // GuiMain::computerConfiguration member did.
    void clear()
    {
        computer = NULL;
        for (int i=0; i<VIDEOXMLMAX; i++)
            video[i] = NULL;
        vt100[0] = NULL;    // UART1
        vt100[1] = NULL;    // UART2
        serial = NULL;

        vis1870 = NULL;
        tms9918 = NULL;
        i8275 = NULL;
        mc6845 = NULL;
        hd44780 = NULL;
        scn2672 = NULL;
        mc6847 = NULL;
        pixie = NULL;
        coin = NULL;
        cdp1864 = NULL;
        fredVideo = NULL;
        vip2KVideo = NULL;
        st4Video = NULL;
        ct2425.clear();
        numberOfCt2425 = 0;

        printerParallel = NULL;
        printerSerial = NULL;
        printerThermal = NULL;
        printer = NULL;

        pecomNet = NULL;
        running = false;
        stopRequested = false;
        panelRefreshOngoing = false;
        for (int i=0; i<VIDEOXMLMAX; i++)
            videoRefreshOngoing[i] = false;
        clientSize.x = 0;
        clientSize.y = 0;
        sizeChanged = false;
        messageAtLineStart = true;
        messageBuffering = false;
        messageBuffer = "";
        for (int fdcType=0; fdcType<FDCTYPE_MAX; fdcType++)
            for (int disk=0; disk<4; disk++)
                directoryMode[fdcType][disk] = false;
    }

    // Per-machine configuration (was GuiMain::computerConfiguration).
    ComputerConfiguration configuration;

    // XML reload cache (was GuiMain::oldXmlFileName_/oldXmlDate_): per machine
    // so two machines parsing the same XML file don't skip or share the cache.
    wxString oldXmlFileName;
    wxDateTime oldXmlDate;

    // True for the primary machine (the one bound to the Main debugger/GUI).
    bool isPrimary() const;

    ~Machine();
    void startBeepTimer(int ms);
    void stopBeepTimer();
    void beepTimeout();

    // Machine lifecycle (implemented in main.cpp). start() is the headless
    // machine core used by secondary machines; the primary uses the same
    // pieces interleaved with its Main GUI work in Main::onStart().
    void prepareStart();
    void createComputer(double percentageClock, int bass, int treble);
    void startRun();
    void start();
    void kill();

    // Per-machine GUI selection/identity state (was GuiMain members).
    ComputerInfo computerInfo;
    ScreenInfo screenInfo;
    int cpuTypeXml;
    int cpuStartupRegisters;
    int cpuStartupRam;
    int cpuStartupVideoRam;
    wxString keyboardType;
    bool running;

    // Suite membership: <machine id="..."> when created from a suite XML,
    // empty otherwise. suiteDebug is the entry's debug attribute (only the
    // primary machine has the Main debugger bound in Phase 1).
    wxString suiteId;
    bool suiteDebug;

    // Message window state: during a suite start each machine's configuration
    // output is collected in messageBuffer and flushed as one block per
    // machine (Main::flushSuiteMessages()). Direct (runtime) messages in a
    // suite run are prefixed with the suite id (see Main::message()).
    bool messageAtLineStart;
    bool messageBuffering;
    wxString messageBuffer;

    // Per-machine stop request. Set on the GUI thread to ask this machine's
    // run thread to exit its loop; reset before a (re)start. RunComputer
    // checks it in addition to the process-wide Main::emuClosing() flag.
    volatile bool stopRequested;
    void requestStop() { stopRequested = true; }
    void resetStopRequest() { stopRequested = false; }

    // Pending GUI client-size handshake for Main::eventGetClientSize() /
    // Main::eventSetClientSize() (was GuiMain::clientSize_/sizeChanged_):
    // per machine so two emulation threads do not share one handshake.
    wxSize clientSize;
    bool sizeChanged;

    // Disk state per machine (was GuiMain): populated by parseXmlFile and
    // read/written by the disk GUI and configureDiskExtensions().
    wxString floppyDirSwitched[FDCTYPE_MAX][4];
    wxString floppyDir[FDCTYPE_MAX][4];
    wxString floppy[FDCTYPE_MAX][4];
    bool directoryMode[FDCTYPE_MAX][4];

    // GUI refresh bookkeeping (was in GuiUpdate): one pending refresh per
    // video/UART slot and one per panel, per machine, so two machines with a
    // screen at the same index don't starve each other.
    wxCriticalSection panelRefreshCriticalSection;
    bool panelRefreshOngoing;
    bool videoRefreshOngoing[VIDEOXMLMAX];

    // Debugger used by the emulation core (CPU/memory/devices). Points at the
    // Main/DebugWindow GUI for the primary machine, the no-op NullDebugger for
    // machines running without debug info. Not cleared by clear().
    MachineDebugger *debugger;

    // One-shot beep-off timer owned by this machine (GUI thread). Created on
    // first use, stopped/deleted with the Machine; does not touch Machine::clear().
    wxTimer *beepTimerPointer;

    Computer *computer;
    Video *video[VIDEOXMLMAX];
    Video *vt100[2];
    Serial *serial;

    VIS1870 *vis1870;
    Tms9918 *tms9918;
    i8275 *i8275;
    MC6845 *mc6845;
    HD44780 *hd44780;
    Scn2672 *scn2672;
    mc6847 *mc6847;
    Pixie *pixie;
    Pixie *coin;
    Pixie *cdp1864;
    PixieFred *fredVideo;
    PixieVip2K *vip2KVideo;
    PixieStudioIV *st4Video;
    vector<Ct2425 *> ct2425;
    int numberOfCt2425;

    Printer *printerParallel;
    Printer *printerSerial;
    Printer *printerThermal;
    Printer *printer;

    PecomNet *pecomNet;
};

// Suite-level XML (root <suite>, file selected from the normal machine/config
// dropdowns, normally sitting in the primary machine's XML folder):
//
//   <suite>
//     <machine id="elf"  xml="Elf2K/serial.xml" debug="on"/>
//     <machine id="term" xml="VT1802/vt1802-12Mhz-7pixels.xml" debug="off">
//       <dip>0x7</dip>
//       <caps>off</caps>
//     </machine>
//     <link from="elf:serial" to="term:serial" baud="9600"/>
//   </suite>
//
// 'xml' is relative to the main XML directory (falling back to the suite's own
// directory). The primary machine is the first entry unless one is marked
// primary="on". A <link> marks the named terminal endpoint on both machines as
// linked (no link attribute needed in the machine XML); optional baud overrides
// the linked terminal receive and transmit baud. Machine children <dip> and
// <caps> are small suite-only overrides: <dip> sets the first DIP value and
// <caps>off|on</caps> sets forceUpperCase off/on after the machine XML is parsed.
struct SuiteMachineConfiguration
{
    wxString id;
    wxString xmlDirectory;   // resolved XML directory, with trailing separator
    wxString xmlFile;        // resolved XML file name
    bool debug;
    bool primary;
    int dipOverride;         // -1 = not overridden
    int capsOverride;        // -1 = not overridden, 0 = off, 1 = on
};

struct SuiteLinkConfiguration
{
    wxString from;           // "<machine id>:<endpoint>"
    wxString to;
    int baud;                // 0 = not overridden, else baud in bit/s
};

class SuiteConfiguration
{
public:
    SuiteConfiguration() { clear(); }

    void clear()
    {
        active = false;
        machines.clear();
        links.clear();
        primaryIndex = -1;
    }

    bool active;
    vector<SuiteMachineConfiguration> machines;
    vector<SuiteLinkConfiguration> links;
    int primaryIndex;
};

// Suite XML helpers (implemented in xmlparser.cpp). isSuiteXmlFile() checks
// the root element without touching the machine configuration.
bool isSuiteXmlFile(const wxString &fullPath);
bool parseSuiteXmlFile(const wxString &suiteFullPath, const wxString &xmlMainDir, SuiteConfiguration &suiteConfig);

// Suite: owns every Machine instance of one process. Phase 0 creates a single
// primary machine in Emu1802::OnInit(); Phase 1 adds secondary machines (and
// the suite-level XML that creates/links them).
class Suite
{
public:
    Suite();
    ~Suite();

    // Suite definition of the currently selected configuration (active only
    // while a <suite> file is selected).
    SuiteConfiguration suiteConfiguration;

    // Stop and delete the computers of all secondary machines (used by
    // Main::killComputer when the primary is stopped). Machine objects stay
    // alive: their run threads may still have a guiKillMachine() call queued.
    void killSecondaryMachines();

    // Create a new Machine owned by the Suite; the first one becomes primary.
    Machine *createMachine()
    {
        Machine *machine = new Machine();
        machines_.push_back(machine);
        if (primary_ == NULL)
            primary_ = machine;
        return machine;
    }

    Machine *primary() const { return primary_; }
    void setPrimary(Machine *machine) { primary_ = machine; }
    size_t size() const { return machines_.size(); }
    Machine *at(size_t index) const { return machines_[index]; }

    // Maps a suite <machine> entry index to its Machine: the primary entry
    // maps to primary(), the other entries to machines_[1..] in file order.
    // Returns NULL when the entry has no Machine yet.
    Machine *machineForEntry(int entryIndex) const;

    // Build the MachineLink endpoint pairs from suiteConfiguration.links.
    // Called by Main::onStart() before any Computer (and its Vt100) is created.
    // Endpoints are keyed "<machine id>:<endpoint name>" as written in the XML.
    void buildLinks();

    // Look up an endpoint for a machine's <vt link="..."> attribute. Returns
    // NULL when the suite is inactive or no matching <link> is defined.
    std::shared_ptr<MachineLinkEndpoint> endpointFor(const wxString &machineId, const wxString &endpointName);

    void requestStopAll()
    {
        for (size_t i=0; i<machines_.size(); i++)
            machines_[i]->requestStop();
    }

    // Shared SDL output mixer for all machines' Sound objects (step 1.5b).
    AudioMixer *audioMixer;

private:
    vector<Machine *> machines_;
    Machine *primary_;
    std::map<wxString, std::shared_ptr<MachineLinkEndpoint> > linkEndpoints_;
};


// Per-thread current machine. The emulation thread sets currentMachineTls in
// RunComputer::Entry() to the Machine owning its Computer; the GUI thread
// leaves it NULL and falls back to the primary machine. C++11 thread_local on
// Xcode/gcc, __declspec(thread) on MSVC (VC9 has no thread_local), plain global
// on any older compiler (single machine only).
#if defined(_MSC_VER)
#define EMMA_THREAD_LOCAL __declspec(thread)
#elif (__cplusplus >= 201103L) || (defined(__clang__) && defined(__has_feature) && __has_feature(cxx_thread_local))
#define EMMA_THREAD_LOCAL thread_local
#else
#define EMMA_THREAD_LOCAL
#endif

// Process-wide Suite, created in Emu1802::OnInit() and deleted in OnExit().
extern Suite *p_Suite;
extern EMMA_THREAD_LOCAL Machine *currentMachineTls;

inline bool Machine::isPrimary() const
{
    return p_Suite != NULL && p_Suite->primary() == this;
}

inline Machine *currentMachine()
{
    return (currentMachineTls != NULL) ? currentMachineTls : p_Suite->primary();
}

// Sets the thread-local current machine for the duration of a block and
// restores the previous value on exit (nested scopes are fine). Used on the
// GUI thread by machine-owned windows' event handlers and by deferred GUI
// calls, which run on the GUI thread but must resolve p_Computer / p_Video /
// p_Vt100 / computerConfiguration etc. to the machine that owns them.
class MachineScope
{
public:
    explicit MachineScope(Machine *machine) : saved_(currentMachineTls)
    {
        currentMachineTls = machine;
    }
    ~MachineScope()
    {
        currentMachineTls = saved_;
    }
private:
    Machine *saved_;
};

#endif // MACHINE_H

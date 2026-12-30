#ifndef MACHINE_H
#define MACHINE_H

// Same convention as cdp1802.h / lcd: the project headers use unqualified
// vector/bitset. machine.h is included before xmlemu.h (where these used to
// come from via cdp1802.h), so bring them in here before computerconfig.h.
#include <vector>
#include <bitset>
using namespace std;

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
        running = false;
        cpuTypeXml = -1;
        cpuStartupRegisters = STARTUP_RANDOM;
        cpuStartupRam = STARTUP_ZEROED;
        cpuStartupVideoRam = STARTUP_ZEROED;
        keyboardType = "us";

        // Default to no debug support; the primary machine binds Main in its
        // constructor (Main implements MachineDebugger via GuiDebugger).
        debugger = nullDebugger();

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
    }

    // Per-machine configuration (was GuiMain::computerConfiguration).
    ComputerConfiguration configuration;

    // Per-machine GUI selection/identity state (was GuiMain members).
    ComputerInfo computerInfo;
    ScreenInfo screenInfo;
    int cpuTypeXml;
    int cpuStartupRegisters;
    int cpuStartupRam;
    int cpuStartupVideoRam;
    wxString keyboardType;
    bool running;

    // Debugger used by the emulation core (CPU/memory/devices). Points at the
    // Main/DebugWindow GUI for the primary machine, the no-op NullDebugger for
    // machines running without debug info. Not cleared by clear().
    MachineDebugger *debugger;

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

// The active machine context. Phase 0: one instance, created in
// Emu1802::OnInit() and deleted in Emu1802::OnExit(). Later phases replace this
// with a Suite-owned list plus a thread-local current machine.
extern Machine *p_Machine;

inline Machine *currentMachine() { return p_Machine; }

#endif // MACHINE_H

#ifndef MACHINE_H
#define MACHINE_H

// Machine context: per-instance emulated computer and its devices.
//
// Included at the end of main.h (after xmlemu.h, video.h, serial.h and the
// UART/VIDEOXMLMAX constants), because it uses those types directly.
//
// In the single-machine Phase 0 state the globals that used to live in main.h
// (p_Computer, p_Video, p_Vt100, p_Serial, pixiePointer, ...) are members of
// the one Machine and are reached through the compatibility macros at the end
// of main.h. Later phases give the Suite one Machine per emulated instance.
//
// Do NOT declare local or member variables named p_Computer, p_Video,
// p_Vt100, p_Serial, p_Printer, p_PecomNet or <device>Pointer: those names are
// macros that expand to currentMachine()->member.

class Machine
{
public:
    Machine()
    {
        clear();
    }

    // Reset all per-machine pointers/counters without deleting anything.
    // Does not touch the process-wide GUI objects (p_Main, print/page setup).
    void clear()
    {
        computer = NULL;
        for (int i=0; i<VIDEOXMLMAX; i++)
            video[i] = NULL;
        vt100[UART1] = NULL;
        vt100[UART2] = NULL;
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
    }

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

#ifndef MACHINEDEBUGGER_H
#define MACHINEDEBUGGER_H

// Debugger interface used by the emulation core (CPU, memory, devices).
//
// The primary machine's debugger is the existing Main/DebugWindow GUI
// (Main is bound to currentMachine()->debugger when it is constructed).
// Secondary machines, and any machine that must run without debug support,
// use the no-op NullDebugger: every hook returns immediately and
// getTraceSync()/getDebugScrtMode() return false.
//
// Signatures must match the existing DebugWindow/GuiDebugger methods exactly
// (see debug.h and guidebugger.h); those methods then override the pure
// virtuals without any keyword changes (the project still supports C++03-era
// compilers, so no override/final).
//
// Requires main.h context (Byte, Word, wxString) and is included from
// machine.h, which is included by main.h.

class MachineDebugger
{
public:
    virtual ~MachineDebugger() {}

    virtual void cycleDebug() = 0;
    virtual void cyclePseudoDebug() = 0;
    virtual void checkRegisterTrap(Byte registerType, Word execAddress, Word value, bool noTrace) = 0;
    virtual void checkMemoryTrap(Word execAddress, Word address, Byte value, int type, bool dmaReadWrite = false) = 0;
    virtual void updateAssTabCheck(Word address) = 0;
    virtual void debugTrace(wxString buffer, bool overRideDebugMode = false) = 0;
    virtual void traceBackPush(wxString buffer) = 0;
    virtual void showInstructionTrace() = 0;
    virtual void showInstructionTrace(Word address, bool showDetails = true) = 0;
    virtual void chip8DebugTrace(wxString buffer) = 0;
    virtual void writeSepDatatype(Word address, Byte instructionCode) = 0;
    virtual bool getTraceSync() = 0;
    virtual bool getDebugScrtMode() = 0;
};

class NullDebugger : public MachineDebugger
{
public:
    virtual void cycleDebug() {}
    virtual void cyclePseudoDebug() {}
    virtual void checkRegisterTrap(Byte, Word, Word, bool) {}
    virtual void checkMemoryTrap(Word, Word, Byte, int, bool = false) {}
    virtual void updateAssTabCheck(Word) {}
    virtual void debugTrace(wxString, bool = false) {}
    virtual void traceBackPush(wxString) {}
    virtual void showInstructionTrace() {}
    virtual void showInstructionTrace(Word, bool = true) {}
    virtual void chip8DebugTrace(wxString) {}
    virtual void writeSepDatatype(Word, Byte) {}
    virtual bool getTraceSync() { return false; }
    virtual bool getDebugScrtMode() { return false; }
};

inline MachineDebugger *nullDebugger()
{
    static NullDebugger instance;
    return &instance;
}

#endif // MACHINEDEBUGGER_H

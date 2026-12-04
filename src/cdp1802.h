#ifndef CDP1802_H
#define CDP1802_H
 
#include <bitset>
using namespace std;

#include "iodevice.h"
#include "memory.h"
#include "sound.h"
#include "computerconfig.h"

#define STATE_FETCH 0
#define STATE_EXECUTE 1
#define STATE_DMA 2
#define STATE_INTERRUPT 3

#define STATE_FETCH_1 5 // This should always be 1 lower than STATE_EXECUTE_2_1805
#define STATE_FETCH_2 0
#define STATE_EXECUTE_1 1
#define STATE_EXECUTE_1_LBR 2
#define STATE_EXECUTE_2_LBR 3
#define STATE_EXECUTE_1_1805 4
#define STATE_EXECUTE_2_1805 6
#define STATE_EXECUTE_2_1805 6
#define STATE_EXECUTE_3_1805 7
#define STATE_EXECUTE_4_1805 8
#define STATE_EXECUTE_5_1805 9
#define STATE_EXECUTE_6_1805 10
#define STATE_EXECUTE_7_1805 11
#define STATE_EXECUTE_8_1805 12

#define INT_STD 0
#define INT_PIXIE 1

/*
#define DMA_IN 0
#define DMA_OUT 1
#define DMA_PIXIE 2
#define DMA_VISICOM 3
#define DMA_COLOR 4*/

class Interrupt
{
public:
    bool requested;
    bool mask;
    int picNumber;
    int requestedCounter;
};

class Cdp1802 : public IoDevice, public Memory, public Sound
{
public:
    Cdp1802();
    virtual ~Cdp1802() {};

    void initCpu();
    void resetCpu();
    void resetEffectiveClock();

    void machineCycle();
    virtual void cpuInstruction() = 0;

    void setClear(int value);
    int getClear() {return clear_;};
    void setWait(int value);
    int getWait() {return wait_;};
    void setIdle(bool value);
    void holdIdle();
    void setSys00Rpt(bool value);
    bool getSys00Rpt() {return sys00Rpt_;};
    void setSys00Cm(bool value);
    bool getSys00Cm() {return sys00Cm_;};
    void cpuCycleStep();
    void singleStateStep();
    void cpuCycleFetch();
    void cpuCycleFetch2();
    void cpuCycleExecute1();
    void cpuCycleExecute1_LBR();
    void cpuCycleExecute2_LBR();
    void cpuCycleFinalize();
    void cpuCycleExecute1_1805();
    void cpuCycleExecute2_1805();
    Byte dmaIn(Byte value);
    Byte dmaOut();
    Byte pixieDmaOut(int *color, int colorType);
    void visicomDmaOut(Byte *vram1, Byte *vram2);
    Byte pixieDmaOut();

    bool interrupt();
    void requestInterrupt(int type, bool state, int picNumber);
    void maskInterrupt(int type, bool state);
    void pixieInterrupt();
    void setEf(int flag, int value);

    bool readIntelFile(wxString fileName, int memoryType, long end, bool showFilename);
    bool readIntelFile(wxString fileName, MemoryDefinition* memoryDefintion, long romSize=-1);
    bool readLstFile(wxString fileName, int memoryType, long end, bool showFilename);
    long setRomMask(long romSize);
    void saveIntelFile(wxString fileName, long start, long end);
    void saveBinFile(wxString fileName, long start, long end);
    bool readBinFile(wxString fileName, int memoryType, Word address, long end, bool showFilename, bool showAddressPopup, Word specifiedStartAddress);
    bool readBinFile(wxString fileName, int memoryType, Word address, long end, LoadOffSet loadOffSet, bool showFilename, bool showAddressPopup, Word specifiedStartAddress);
    bool readRomMapperBinFile(size_t emsNumber, wxString fileName);
    bool readMultiCartBinFile(wxString dirName, wxString fileName);
    void setAddress(bool showFilename, Word start, Word end);
    bool readProgram(wxString romDir, wxString rom, int memoryType, Word address, bool showFilename);
    bool readProgram(wxString romDir, wxString rom, int memoryType, Word address, LoadOffSet loadOffSet, bool showFilename);
    bool readProgramCidelsa(wxString romDir, wxString rom, int memoryType, Word address, bool showFilename);
    bool readProgramTmc600(wxString romDir, wxString rom, int memoryType, Word address, bool showFilename);
    bool readProgramPecom(wxString romDir, wxString rom, int memoryType, Word address, bool showFilename);
    void readSt2Program(wxString dirName, wxString fileName, int memoryType);
    void readSt2Program(wxString fileNameFull, int memoryType);
    bool readFile(wxString fileName, int memoryType, Word address, long end, bool showFilename);
    bool readFile(wxString fileName, int memoryType, Word address, long end, LoadOffSet loadOffSet, bool showFilename);
    bool readFile(wxString fileName, int memoryType, Word address, long end, bool showFilename, bool showAddressPopup, Word specifiedStartAddress);

    Word getScratchpadRegister(int number) {return scratchpadRegister_[number];};
    void setScratchpadRegister(int number, Word scratchpadRegister, bool noTrace = false);
    Word getAndIncRegister0();
    Byte getAccumulator() {return accumulator_;};
    void setAccumulator(Byte value, bool noTrace = false);
    Byte getDataFlag() {return dataFlag_;};
    void setDataFlag(Byte value, bool noTrace = false);
    Byte getRegisterT() {return registerT_;};
    void setRegisterT(Byte value, bool noTrace = false);
    Byte getRegisterB() {return registerB_;};
    void setRegisterB(Byte value, bool noTrace = false);
    Byte getRegisterN() {return registerN_;};
    void setRegisterN(Byte value, bool noTrace = false);
    Byte getCounterJamValue() {return ch_;};
    void setCounterJamValue(Byte value, bool noTrace = false);
    Byte getCounterTimer() {return counter_;};
    void setCounterTimer(Byte value, bool noTrace = false);
    Byte getFlipFlopQ() { return flipFlopQ_; };
    void setFlipFlopQ(Byte value, bool noTrace = false);
    Byte isReadyToReceiveData(int ef) { return readyToReceiveData[ef]; };
    void setNotReadyToReceiveData(int ef) { readyToReceiveData[ef] = false; };
    Byte getProgramCounter() {return programCounter_;};
    void setProgramCounter(Byte value, bool noTrace = false);
    Byte getDataPointer() {return dataPointer_;};
    void setDataPointer(Byte value, bool noTrace = false);
    Byte getInterruptEnable() {return interruptEnable_;};
    void setInterruptEnable(Byte interruptEnable) {interruptEnable_ = interruptEnable;};
    Byte getCounterInterruptEnable() {return cie_;};
    void setCounterInterruptEnable(Byte cie) {cie_ = cie;};
    Byte getEfFlags() {return efFlags_;};
    void setCycle0() {cycle0_ = 1;};
    uint64_t getCpuCycles() {return cpuCycles_;};
    uint64_t getInstructionCounter() {return instructionCounter_;};
    long getSteps(){return steps_;};
    void setScrtLearnOn(bool on) {scrtLearnOn_ = on;};
    void setSteps(long steps);
    void setTraceStatus(bool trace) {trace_ = trace;};
    void setTraceBackStatus(bool traceBack) {traceBack_ = traceBack;};
    void setDmaTraceStatus(bool traceDma) {traceDma_ = traceDma;};
    void setIntTraceStatus(bool traceInt) {traceInt_ = traceInt;};
    void setChip8IntTraceStatus(bool traceChip8Int) {traceChip8Int_ = traceChip8Int;};
    Word getOutValue(int number) {return outValues_[number];};
    void setOutValue(int number, Byte outValue) {outValues_[number] = outValue;};
    Byte getInValue(int number) {return inValues_[number];};
    void setInValue(int number, Byte inValue) {inValues_[number] = inValue;};
    void setDebugMode (bool debugModeNew, bool debugChip8ModeNew, bool trace, bool traceBack, bool traceDma, bool traceInt, bool traceChip8Int);
    void debugTrace (wxString text);
    Byte getCpuMode() {return cpuMode_;};
    void useColour(int colourMask) {colourMask_ = colourMask;};
    Byte is1805CtrRunning() {return ctrRunning_;};
    bool getSkipTraceMode() {return skipTrace_ || skipTraceHb_;};
    
    void writeMemLabelType(Word address, Byte type);
    Byte readMemLabelType(Word address);

    virtual void setHeaderTitle(const wxString& title);
    virtual void updateTitle(wxString Title);

    void increaseExecutedMainMemory(long address, Byte type);
    void increaseExecutedExpansionRom(long address, Byte type);
    void increaseExecutedSlotMemory(int slot, long address, Byte type);
    void increaseExecutedMcrMemory(int map, long address, Byte type);
    void increaseExecutedExpansionRam(Word address, Byte type);
    void increaseExecutedExpansionEprom(Word address, Byte type);
    void increaseExecutedExpansionSuper(Word address, Byte type);
    void increaseExecutedCpuRam(Word address, Byte type);
    void increaseExecutedMultiCartRom(Word address, Byte type);
    void increaseExecutedTestCartRom(Word address, Byte type);
    void increaseExecutedEms(size_t emsNumber, long address, Byte type);
    void clearProfiler();
    
    void setCpuMode(int mode);

protected:
    Byte cycle0_;
    Byte cpuMode_;
    Byte cpuState_;

    int clear_;
    int wait_;

    // Debug data
    long steps_;
    Word outValues_[8];
    Byte inValues_[8];
    bool debugMode_;
    bool chip8DebugMode_;

    // 1802 CPU Registers
    Word scratchpadRegister_[16];
    volatile bool scrtLearnOn_;     // SCRT checkbox state, cached for the SEP path (set from the GUI thread)
    Byte programCounter_;
    Byte scrtProgramCounter_;

    Byte idle_;
    int cpuType_;
    bool singleStateStep_;
    bool sys00Rpt_;              // System 00 RPT switch: hold/repeat the execute machine cycle
    bool sys00Cm_;               // System 00 CM switch: clear memory during the RPT walk

    Byte bus_;
    Byte instructionCode_;
    Word instructionAddress_;
    wxString traceBuffer_;
    wxString lastTraceBuffer_;
    bool stopHiddenTrace_;
    bool startHiddenTrace_;
    bool stopHiddenBranchTrace_;
    bool startHiddenBranchTrace_;

    int expansionSlot_;
    int ramBank_;
    int epromBank_;
    int ramSwitched_;
    int epromSlot_;
    int superSlot_;
    int fdcSlot_;
    int networkSlot_;
  
    Word ramStart_;
    int ramMask_;
    int bootstrap_;
    Word addressLatch_;
    Word setLatch_;
    Word romMask_;
    
    Interrupt interruptStatus[INTERRUPT_TYPE_MAX];
    
    bool pseudoLoaded_;
    
    bool resetPressed_;
    bool clearResetPressed_;
    Byte interruptEnable_;

private:
    void decCounter();
    int colourMask_;
    bool readyToReceiveData[4];

    // 1802 CPU Registers
    Byte dataFlag_;
    Byte dataPointer_;
    Byte registerB_;
    Byte registerT_;
    Byte registerN_;            // N nibble (low nibble of the fetched instruction code)
    Byte efFlags_;
    Byte accumulator_;

    bool trace_;
    bool traceBack_;
    bool skipTrace_;
    bool skipTraceHb_;
    bool traceDma_;
    bool traceInt_;
    bool traceChip8Int_;
    
    int interruptType_;
    int dmaType_;

    // 1805 stuff
    Byte tq_;
    Byte ci_;
    Byte xi_;
    Byte cie_;
    Byte xie_;
    Byte counter_;
    Byte ch_;
    Byte ctrMode_;
    Byte ctrRunning_;
    Byte ctrPre_;
    
    bool skipMachineCycleAfterIdle_;
};

#endif    // CDP1802_H

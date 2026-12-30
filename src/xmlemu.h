#ifndef XMLEMU_H
#define XMLEMU_H

#include "cdp1802.h"
#include "fdc.h"
#include "ide.h"
#include "tu58.h"
#include "keyboard.h"
#include "ps2gpio.h"
#include "portext.h"
#include "ps2.h"
#include "vt100.h"
#include "serial.h"

#include "ami_int_controller.h"
#include "tms9918.h"
#include "pixie.h"
#include "mc6847.h"
#include "mc6845.h"
#include "hd44780.h"
#include "scn2671.h"
#include "scn2672.h"
#include "i8275.h"
#include "vis1870.h"
#include "sn76430n.h"
#include "keyb1871.h"
#include "bitkeypad.h"
#include "cvkeypad.h"
#include "keypadfred.h"
#include "keyblatch.h"
#include "keybmatrix.h"
#include "printer.h"
#include "pecomnet.h"
#include "keypad.h"
#include "joycard.h"
#include "usb.h"
#include "rtc.h"
#include "cdp1851.h"
#include "cdp1852.h"
#include "cdp1854.h"
#include "cdp1855.h"
#include "cdp1877.h"
#include "cdp1878.h"
#include "cd4536b.h"
#include "ct2425.h"
#include "dip.h"
#include "mm57109.h"
#include "upd765.h"
#include "ay-3-8912.h"

class NvramDetails
{
public:
    wxString dirname;
    wxString filename;
    Word start;
    Word end;
    bool mcr;
    int mcrMemNumber;
};

class Computer : public wxFrame, public Cdp1802, public Fdc, public Ide, public Tu58, public Keyboard, public Keyb1871, public PortExt, public Ps2, public Ps2gpio, public Joycard, public Usbcard, public RtcCDP1879, public RtcDs12788, public RtcMM58174, public RtcM48t58, public Upd765
{
public:
    Computer(const wxString& title, double clock, int tempo, const ComputerConfiguration& computerConfig);
    Computer() {};
    ~Computer();

    void onClose(wxCloseEvent&event);
    void resumeComputer();
    void charEvent(int keycode);
    void charEvent(wxKeyEvent& event, int keycode);
    bool keyDownPressed(int keycode);
    bool keyDownExtended(int keycode, wxKeyEvent& event);
    bool keyUpReleased(int keycode);
    bool keyUpReleased(int keycode, wxKeyEvent& event);

    void onRunButtonPress(wxCommandEvent&event);
    void onRunButtonPress0(wxCommandEvent&event);
    void onRunButtonPress(bool run0);
    void onRunButtonRelease();
    void onRun();
    void onButtonRelease(wxCommandEvent& event);
    void onButtonPress(wxCommandEvent& event);
    void onSwitchButtonPress(wxCommandEvent& event);
    void onInButtonPress(bool switchButton);
    void onInButtonRelease();
    void onAmButtonPress();
    void onAmButtonRelease();
    void onHexKeyDown(int keycode);
    void onHexDown(int hex);
    void onHexKeyUp(int keycode);
    void onClearButton(wxCommandEvent&event);
    void onClearButton();
    void onClearSwitch();
    void onClearSys00Button();
    void onStSys00Button();
    void onRsSys00Button();

    void configureComputer();
    void setPrinterEf();
    void reLoadKeyDefinition(wxString fileName);
    void reDefineKeysA(int *, int *);
    void reDefineKeysB(int *, int *);
    void initComputer();
    void createFrontPanels();
    void resetComputer();
    Byte ef(int flag);
    Byte in(Byte port, Word address);
    Byte inConfiguration(const InputConfiguration& inConfiguration, Byte port, Word address);
    Byte getData(bool switchButton);
    void out(Byte port, Word address, Byte value);
    void outConfiguration(const OutputConfiguration& outConfiguration, Byte port, Word address, Byte value);
    void cycle(int type);
    void cycleCd();
    void cycleCt2425();
    void answerCall(wxCommandEvent&event);
    void answerCall();
    void insertCoin(wxCommandEvent&event);
    void insertCoin(Byte value);
    void cycleVP550();
    void cycleBitKeyPad();
    void cycleDma();
    void cycleInt();
    void picInterruptRequest(int type, bool state, int picNumber);
    void cycleLed();
    void setCoinToneLatch(Byte value);
    void setCdp1863ColorToneLatch(Byte value);
    void setCdp1864ColorToneLatch(Byte value, int showTrace = SHOW_ADDRESS_TRACE);
    void setClockRate(double clock);
    void printOutPecom(int q);
    void onXmlF4(bool forceStart);
    void slotOut(Byte value);
    Byte slotShift(Byte value, int shift);
    void showLastIo();
    void showData(Byte value);
    void showCycleData(Byte val);
    void showCycleAddress(Word val);
    void forceLedUpdate();
    void setGoTimer();
    void setMode();
    void showState(int state);
    void showDmaLed();
    void showMrdLed(int state);
    void showMwrLed(int state);
    void showIntLed();
    void showStatusLed(int led, int status);
    void updateStatusBarLedStatus(bool status, int led);

    void autoBoot();
    void dmaOnBoot();
    void switchQ(int value);
    int getMpButtonState();
    void onWaitButton(wxCommandEvent&event);
    void onWaitButton();
    void setWaitButtonState(int value);
    void onStopButton(wxCommandEvent&event);
    void onPowerButton(wxCommandEvent&event);
    void onPowerButton();
    void powerOff();
    void powerOn();
    void runPressed();
    void onPause(wxCommandEvent&event);
    void onPause();
    void onMpButton(wxCommandEvent&event);
    void onMpButtonMulti(wxCommandEvent&event);
    void onMpButton();
    void onMpSuperButton(wxCommandEvent&event);
    void onMpSuperButton();
    void onMpButton(int buttonNumber);
    void onEmsButton(int buttonNumber, bool up);
    void onEmsButton(wxCommandEvent&event);
    void onDataIoSwitch();
    void setMultiCartGame();
    void onRamButton(wxCommandEvent&event);
    void onRamButton();
    void onMonitor(wxCommandEvent&event);
    void onMonitor();
    void onNanoMonitor(wxCommandEvent&event);
    void onNanoMonitor();
    void onLoadButton(wxCommandEvent&event);
    void onLoadButton(bool pushButton);
    void onLoadSys00Button();
    void onClearResetButtonPress();
    void onClearButtonRelease();
    void onSingleStep(wxCommandEvent&event);
    void onSingleStep();
    void onResetButton(wxCommandEvent&event);
    void onResetButton();
//    void onResetButtonPress();
//    void onResetButtonRelease();
    void onReadButton(wxCommandEvent&event);
    void onReadButton();
    void onCardButtonSwitch(wxCommandEvent&event);
    void onCardButtonSwitch();
    void updateCardReadStatus();
    void dataSwitch(int i);
    void inpSwitch(int input, int bit);

    // System 00 manual test/programming panel (MN, R-Select, Bus-Select, 0-7 switches,
    // R1/R0 byte select, and the WIN/WP/WR/WM write push buttons). All write handlers
    // are gated behind MN; the bus shown on the O-7 lights is resolved by sys00BusValue().
    void onMnButton();
    void onRegSelButton(int i);
    void onBusSelButton(int i);
    void onSys00BitSwitch(int i);
    void onSys00R1Button();
    void onSys00R0Button();
    void onWinSys00Button();
    void onWpSys00Button();
    void onWrSys00Button();
    void onWmSys00Button();
    void onRptSys00Button();
    void onCmSys00Button();
    void onPxSys00Button();
    void showMnLed(int status);
    void showNbLed(int status);
    void showBusData();
    Byte sys00BusValue();
    void efSwitch(int i);

    void onNumberKeyDown(int i);
    void onNumberKeyDown(wxCommandEvent& event);
    void onNumberKeyUp(wxCommandEvent& event);
    void onNumberKeyUp();
    void onEfKeyDown(int ef);
    void onEfKeyUp(int ef);

    void startComputer();
    void loadRomRam(size_t configNumber);
    void writeMemDataType(Word address, Byte type);
    Byte readMemDataType(Word address, uint64_t* executed);
    Byte readMem(Word address, bool dmaReadWrite = false);
    Byte readMemDebug(Word address, int function = 0);
    int readMemIo(Word address, int function);
    void writeMem(Word address, Byte value, bool writeRom, bool dmaReadWrite = false);
    void writeMemDebug(Word address, Byte value, bool writeRom);
    void writeMemIo(Word address, Byte value, bool writeRom);
    void cpuInstruction();
    void resetPressed();
    void showDataLeds(Byte value);
    void configureMemory();
    void configureExtensions();
    void configureVideoExtensions();
    void configureV1870Extension();
    void configureKeyboardExtensions();
    void configureDiskExtensions();
    void configurePrinterExtensions();
    void configurePecomNet();
    void configureSoundExtensions();
    void configureTapeExtensions();
    void configureCdp1863();
    void moveWindows();
    void updateTitle(wxString Title);
    void releaseButtonOnScreen1851(HexButton* buttonPointer, int buttonType, int pioNumber);
    void releaseButtonOnScreen1852(HexButton* buttonPointer, int buttonType, int pioNumber);
    void showCdp1851(int pioNumber, bool state);
    void showCdp1852(int pioNumber, bool state);
    void removeCdp1851(int pioNumber);
    void removeCdp1852(int pioNumber);
    void setForceUpperCase(bool status);
    void keyClear();
    void onReset();
    void sleepComputer(long ms);

    Byte getTmsMemory(int address);
    void setTmsMemory(int address, Byte value);
    Byte read8275CharRom(Word address);
    void write8275CharRom(Word address, Byte value);
    Byte read8275VideoRam(Word address);
    void write8275VideoRam(Word address, Byte value);
    Byte read1862ColorDirect(Word address);
    void write1862ColorDirect(Word address, Byte value);
    Byte read1864ColorDirect(Word address);
    void write1864ColorDirect(Word address, Byte value);
    Byte readSt4ColorDirect(Word address);
    void writeSt4ColorDirect(Word address, Byte value);
    Byte readScn2672Ram(Word address);
    void writeScn2672Ram(Word address, Byte value);
    Byte read6845CharRom(Word address);
    void write6845CharRom(Word address, Byte value);
    Byte read6847CharRom(Word address);
    void write6847CharRom(Word address, Byte value);
    int readDirect6847(Word address); 
    Word get6847RamMask();
    void writeDirect6847(Word address, int value); 
    void setLedMs(long ms);
    void setLedMsTemp(long ms);
    void setMathLed(int i, int status);
    Byte getKey(Byte vtOut);
    void activateMainWindow();
    void releaseButtonOnScreen(HexButton* buttonPointer);
    void setGreenLed(int status);
    void refreshPanel();
    void showPanel();
    void OnCdp1878TimerA(wxTimerEvent& event);
    void OnCdp1878TimerB(wxTimerEvent& event);
    void OnRtcTimer(wxTimerEvent& event);
    void writeRtc(int address, Byte value);
    void cid1Bit8(bool set);
    void changeDiskName(int disk, wxString dirName, wxString fileName);

    Byte readPramDirect(Word address);
    Byte readCramDirect(Word address);
    Byte readColourRamDirect(Word address);
    Byte readGraphicRamDirect(Word address);
    void writePramDirect(Word address, Byte value);
    void writeCramDirect(Word address, Byte value);
    void writeColourRamDirect(Word address, Byte value);
    void writeGraphicRamDirect(Word address, Byte value);
    int getMaxLinesPerChar();
    Word getPageMemorySize();
    Word getCharMemorySize();
    Word getGraphicMemorySize();
    Byte getPcbMask();
    void saveNvRam();
    void loadNvRam(size_t configNumber);
    void savePagerNvRam();
    void loadPagerNvRam();

    void checkComputerFunction();
    void checkRegFunction(char trigger);
    void executeFunction(int function, Word additionalAddress);
    bool checkKeyInputAddress(Word address);
    bool checkKeyInputAddress();

    void startComputerRun(bool load);

    // Machine (Suite instance) that owns this Computer. Set in the ctor from
    // currentMachine(); the run thread uses it to set the thread-local current
    // machine and, later, to find the per-machine stop flag.
    Machine *machine;
    
    void ctrlvText(wxString text);
    void ctrlvTextXml(wxString text);
    bool ctrlvTextScn2671(wxString text);
    int getCtrlvChar();
    int getCtrlvChar(bool increase);
    int getCtrlvCharTmc();
    size_t getCtrlvCharNum() {return ctrlvTextCharNum_;};
    void ctrlvTextCharNumPlusOne();

    int getRunState() {return elfRunState_;};
    bool isComputerRunning();
    bool isFAndMBasicRunning();
    void setCt2425ResetOnRun(bool status) {ct2425ResetOnRun_ = status;};
    bool consumeCt2425ResetOnRun() {bool ct2425ResetOnRun = ct2425ResetOnRun_; ct2425ResetOnRun_ = false; return ct2425ResetOnRun;};
    wxString getRunningGame(){return runningGame_;};

    void terminalSave(wxString fileName, int protocol);
    void terminalYsSave(wxString fileName, int protocol);
    void terminalLoad(wxString fileName, int protocol);
    void terminalStop();
    void setDivider(Byte value);
    void thrStatusVt100(bool data);
    void thrStatusSerial(bool data);
    void saveRtc();
    void loadRtc();
    void resetRtcDs12887();
    void setRtcDs12887Time(const wxDateTime& now);
    Byte readDirectRtc(Word address);
    void writeDirectRtc(Word address, Byte value);
    void setDosFileName();
    
    int getSelectedSlot() {return selectedSlot_;};
    void setSelectedSlot(int slot);

    int getSelectedBank() {return selectedBank_;};
    void setSelectedBank(int bank);

    void cidelsaStatusBarDown(int keycode);
    void cidelsaStatusBarUp(int keycode);

    void setBatchFileNumber(int number);
    void batchConvert();
    bool getBatchFile(wxString memAccessExtension);

    void closeKeyFile();
    void resetV1870VideoModeEf();

    void activateElfOsChip8();
    void fetchFileName(Word address, size_t length);
    
    void startLoad(int tapeNumber, bool button);
    void cassette(wxInt32 val);
    void cassette(wxInt16 val);
    void cassette(char val);
    void realCassette(short val);
    void cassetteXmlHw(wxInt32 val);
    void cassetteXmlHw(wxInt16 val);
    void cassetteXmlHw(char val);
    void stepCassetteCounter(long step);
    void cassetteCyberVision();
    void cassette56();
    void cassettePm();
    void startRecording(int tapeNumber);
    void finishStopTape(bool loadDelay);
    void resetTape();
    void tapeIo(Byte value);
    void onDataSwitch(wxCommandEvent&event);
    void onCardButton(wxCommandEvent&event);
    void cardButton(int cardValue);
    void setTempo(int tempo);

    int getGaugeValue() {return gaugeValue_;};
    void setGaugeValue(int value) {gaugeValue_ = (short)value;};
    void resetGaugeValue() {gaugeValue_ = 0;};
    void setTapePolarity(Byte polarity) {tapePolarity_ = polarity;};
    void setConversionType(int convTypeWav, int convType) {conversionTypeWav_ = convTypeWav; conversionType_ = convType;};

    bool isAudioChannelLeft() {return currentComputerConfiguration.hwTapeConfiguration.audioChannelLeft;};
    bool isDataChannelLeft() {return currentComputerConfiguration.hwTapeConfiguration.dataChannelLeft;};
    int getFrequency0() {return currentComputerConfiguration.hwTapeConfiguration.frequency0;};
    int getFrequency1() {return currentComputerConfiguration.hwTapeConfiguration.frequency1;};
    int getStartBit() {return currentComputerConfiguration.hwTapeConfiguration.startBit;};
    int getDataBits() {return currentComputerConfiguration.hwTapeConfiguration.dataBits;};
    int getStopBit() {return currentComputerConfiguration.hwTapeConfiguration.stopBit;};
    int getIoGroup() {return ioGroup_;};
    bool ioGroupCdp1870(int ioGroup, int qState);

    void onBackupYes(wxString dir, bool sub);
    void setEfKeyValue(int ef, Byte value);
    
    Word getChip8baseVar() {return chip8baseVar_;};
    bool isChip8MainLoop(Word address) {for (size_t i=0; i<chip8mainLoopCount_; i++) if (chip8mainLoop_[i]==address) return true; return false;};
    Word getChip8MainLoop() {return chip8mainLoopCount_>0 ? chip8mainLoop_[0] : 0;};
    wxString getPseudoType() {return pseudoType_;};
    wxString getPseudoVariant() {return currentComputerConfiguration.debuggerConfiguration.pseudoVariant;};
    Byte getPseudoProgramCounter() {return pseudoProgramCounter_;};
    Byte getPseudoDataStack() {return pseudoDataStack_;};
    void showChip8Registers();
    void showPtcRegisters();

    void reDefineInKey(int inKey1, int inKey2);
    int getInKey1() {return inKey1_;};
    int getInKey2() {return inKey2_;};

    void setDebugMemoryStart(Word address) {memoryStart_ = address;};
    Word getDebugMemoryStart() {return memoryStart_;};
    void writeDebugFile(wxString dir, wxString name, Word start, Word end);
    void readDebugFile(wxString dir, wxString name, wxString number, Word start);
    
    void switchBootStrap();
    Byte getTilHexFont(Word address, int segNumber);
    void multiTilAddressWrite(Byte value);

    void setThumbSwitch(Byte value) {thumbSwitchValue_ = value;};
    bool serialDataOutput(int connection, Byte transmitterHoldingRegister, int uartNumber);
    void sendSerialBreakComputer(int connection, bool fBreak);
    Byte readReceiverHoldingRegister(int uartNumber);
    void setSendPacket(bool status);
    void setTerminalLoad(bool status);
    void setTerminalSave(bool status);
    void dataAvailable(int uartNumber);
    void dataAvailable(Byte data, int uartNumber);
    void dataAvailableUart(bool data, int uartNumber);

private:
    RunComputer *threadPointer;
    bool threadStarted_;
    wxString title_;
    
    vector<PanelFrame *> panelPointer;
    int numberOfFrontPanels_;

    vector<Cdp1851Instance *> cdp1851InstancePointer;
    int numberOfCdp1851Instances_;

    vector<Cdp1854Instance *> cdp1854InstancePointer;
    int numberOfCdp1854Instances_;
    
    vector<Scn2671Instance *> scn2671InstancePointer;
    int numberOfScn2671Instances_;
    
    int uartVt100Connection_;
    int uartLoopBackConnection_;
    int uartUt58Connection_;

    Cdp1855Instance *cdp1855InstancePointer;
    Mm57109Instance *mm57109InstancePointer;

    AY_3_8912Instance *ay_3_8912InstancePointer;

    vector<Cdp1877Instance *> cdp1877InstancePointer;
    int numberOfCdp1877Instances_;

    AmiIntController *amiIntControllerPointer;

    vector<Cdp1878Instance *> cdp1878InstancePointer;
    int numberOfCdp1878Instances_;

    vector<Cdp1852Frame *> cdp1852FramePointer;
    int numberOfCdp1852Frames_;

    vector<Cd4536b *> cd4536bPointer;
    int numberOfCd4536b_;

    vector<DipInstance *> dipPointer;
    int numberOfDipInstances_;
    
    SN76430N *sn76430nPointer;
    BitKeypad *bitkeypadPointer[MAX_BITKEYPADS];
    CvKeypad *cvkeypadPointer;
    EtiKeypad *etikeypadPointer;
    KeypadFred *fredkeypadPointer;
    KeybLatch *latchKeyPointer[MAX_LATCHKEYPADS];
    KeybMatrix *matrixKeyboardPointer;
    Vt100 *vtPointer;

    bool videoNumber_;
    int thumbSwitchValue_;

    int ledCycleValue_;
    int ledCycleSize_;
    long ledTimeMs_;
    bool updateQLed_;
    bool updateTapeLed_;

    bool cycleKeyOn_;
    bool cycleFlashOn_;
    bool flashState_;
    bool runReleased_;
    int flashCycleValue_;
    bool vipMode_;

    int goCycleValue_;
    int goCycleSize_;

    Byte switches_;
    bool powerButtonState_;
    int waitButtonState_;
    int runButtonState_;
    int mpButtonState_;
    bool mpButtonState[4];
    bool mpSuperButtonActive_;
    bool nvRamDisable_;
    bool configured_;
    int loadButtonState_;
    bool sys00DirectLoad_;
    bool sys00NybbleValid_;
    Byte sys00Nybble_;
    Byte sys00LoadByte_;           // last byte DMA'd by the direct load (shown on O-7 in LOAD mode)
    // System 00 manual test/programming panel state (gated behind MN).
    bool sys00Mn_;
    Byte sys00BitSwitches_;      // the eight 0-7 bus-set toggle switches
    Byte sys00RegSel_;           // R-Select bitmask (register 0-F)
    Byte sys00BusSel_;           // Bus-Select bitmask (position 0-7)
    bool sys00R1_;               // R1 byte-select (high byte of R(regSel))
    bool sys00R0_;               // R0 byte-select (low byte of R(regSel))
    bool mnLedPointerDefined_;
    Byte inbuttonEfState_;
    Byte hexEfState_;
    char nextNybble_;
    Byte printerEfState_;
    int qLedStatus_;

    Byte tapeRunSwitch_;
    bool cardSwitchOn_;
    bool readSwitchOn_;
    int inpMode_;

    int keyDefA1_[16];
    int keyDefB1_[16];
    int keyDefA2_[16];
    int keyDefB2_[16];
    
    bool simDefA2_;
    bool simDefB2_;
    
    int keyDefGameHexA_[5];
    int keyDefGameHexB_[5];
    
    bool inPressed_;
    bool amPressed_;
    int dataSwitchState_[8];
    int efSwitchState_[4];

    Byte inpSwitchState_[8];

    Byte lastMode_;
    bool monitor_;
    int nanoMonitor_;
        
    bool thermalPrinting_;
    Byte thermalEF_;

    int selectedMap_;
    int selectedSlot_;
    int selectedBank_;
    int ioGroup_;

    int dmaCounter_;
    int intCounter_;
    int switchInt_;
    
    wxDateTime systemTime_;
    wxDateTime xmlComputerTime_;
    bool nvramWriteProtected_;
    
    vector<NvramDetails> nvramDetails;

    int elfRunState_;
    bool runPressed_;

    int cycleValue_;
    int cycleSize_;
    double computerClockSpeed_;

    int multiTilCycleValue_;
    int multiTilCycleSize_;

    unsigned int multiTilShift_;
    int multiTilByteCount_;
    Byte multiTilPolarity_;

    int multiSegWait_;
    int segLowByte_;

    int soundTempoCycleValue_;
    int soundTempoCycleSize_;
    int vipIIRunCycleSize_;

    wxString runningGame_;

    wxTimer *rtcTimerPointer;
    wxTimer *computerTimerPointer[2];
    int rtcCycle_;

    bool diagRomActive_;
    bool diagDmaLedOn_;

    int batchFileNumber_;
    bool batchInProgress_;

    int printerStatus_;
    int printBit_;
    int printValue_;
    bool pecomNetQ_;

    bool ramGroupAtV1870_;
    bool visRunning_;
        
    bool hexModemOnStart;

    int segNumber_;
    int segValue_;
    int qState_;

    bool tapeActivated_;
    long pauseTapeCounter_;
    int zeroWaveCounter_;

    wxInt32 lastSampleInt32_;
    wxInt16 lastSampleInt16_;
    char lastSampleChar_;
    int pulseCount_;
    Byte tapeInput_;
    Byte lastTapeInpt_;
    Byte polarity_;
    int bitNumber_;
    int silenceCount_;
    bool tapeEnd_;
    int toneTime_;
    Byte tapeError_;
    Byte tapedataReady_;
    int lastSec_;
    long tapeFinished_;
    Byte cassetteEf_;
    Byte oldCassetteEf_;

    int pulseCountStopTone_;
    bool tapeFormat56_;
    bool tapeFormatFixed_;
    int startBytes_;
    
    Byte tapePolarity_;
    short gaugeValue_;
    int conversionType_;
    int conversionTypeWav_;
    wxInt32 maxTapeInputInt32_;
    wxInt16 maxTapeInputInt16_;
    char maxTapeInputChar_;
    wxInt32 lastTapeInputInt32_;
    wxInt16 lastTapeInputInt16_;
    char lastTapeInputChar_;

    bool saveStarted_;
    bool loadStarted_;

    int bitKeypadValue_;
    int lastBitKeyPad_;
    int lastLatchKeyPad_;

    wxString tapeCounter_;
    Word endSave_;

    int colourMask1862_;
    bool colourLatch_;

    bool vp550IntOn_;
    bool runPressedAtStartup_;
    Byte printLatch_;

    bool specifiedSoftwareLoaded_;
    int emsButton_[2];
    
    int adInputNumber_;
    int adOutputFunction_;
    int adiValue_;
    int adiChannel_;
    
    int addressLatchCounter_;

    bool fAndMBasicRunning_;
    bool ct2425ResetOnRun_;
    
    Byte efKeyValue[5];
    Word chip8baseVar_;
    Word chip8mainLoop_[8];
    size_t chip8mainLoopCount_;
    int chip8Register[16];
    bool chip8register12bit_;
    wxString pseudoType_;
    Byte pseudoProgramCounter_;
    Byte pseudoDataStack_;

    wxString ctrlvTextStr_;
    size_t ctrlvTextCharNum_;

    int inKey1_;
    int inKey2_;
    
    Word memoryStart_;
    
    bool dataIoSwitchBus_;
    Byte lastIo_;

    int secondLastReadAddress_;
    int lastReadAddress_;
    int lastWriteAddress_;
    
    DECLARE_EVENT_TABLE()
};

#endif  // XMLEMU_H

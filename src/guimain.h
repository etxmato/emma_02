#ifndef GUIMAIN_H
#define GUIMAIN_H

#include "wx/xml/xml.h"
#include "computerconfig.h"

#define NO_COMPUTER 1
#define DELETED_COMPUTERS 0

#define MAINROM1 0

// Studio II
#define CARTROM 1

// Elf
#define MAINROM2 1

// MSDC
#define MAINROM3 2

// Telmac 600
//#define EXPROM 1

// Comx
#define EXPROM 1
#define CARTROM1 2
#define CARTROM2 3
#define CARTROM3 4
#define CARTROM4 5

#define FDCTYPE_17XX 0
#define FDCTYPE_UPD765 1
#define FDCTYPE_TU58_IDE 2
#define FDCTYPE_MAX 3

// CDP18S626
#define MEM_SECTION0 0
#define MEM_SECTION1 1
#define MEM_SECTION2 2
#define MEM_SECTION3 3

// CDP18S652
#define ROM_SOCKET1 0
#define ROM_SOCKET2 1
#define ROM_SOCKET3 2
#define ROM_SOCKET4 3

#define VIPII_ED 0
#define VIPII_RCA 1

#define GUI_COL_BLACK 0
#define GUI_COL_BLUE 1
#define GUI_COL_PINK 2
#define GUI_COL_RED 3
#define GUI_COL_ORANGE 4
#define GUI_COL_PURPLE 5
#define GUI_COL_STEEL 6
#define GUI_COL_GREY 7
#define GUI_COL_GREEN 8
#define GUI_COL_WHITE 9
#define GUI_COL_BLACK_FIXED 10
#define GUI_COL_BLUE_FIXED 11
#define GUI_COL_PINK_FIXED 12
#define GUI_COL_RED_FIXED 13
#define GUI_COL_ORANGE_FIXED 14
#define GUI_COL_PURPLE_FIXED 15
#define GUI_COL_STEEL_FIXED 16
#define GUI_COL_GREY_FIXED 17
#define GUI_COL_GREEN_FIXED 18
#define GUI_COL_WHITE_FIXED 19
#define GUI_COL_MAX 20

DECLARE_EVENT_TYPE(OPEN_PRINTER_WINDOW, 800) 

class GuiMain : public wxFrame
{
public:

    GuiMain(const wxString& title, const wxPoint& pos, const wxSize& size, Mode mode, wxString dataDir, wxString iniDir);
    ~GuiMain() {};

    WindowInfo getWinSizeInfo(wxString appDir, wxString fontSizeString);

    wxString readConfigDir(const wxString& key, const wxString& defVal = wxEmptyString);
    void writeConfigDir(const wxString& key, const wxString& value);

    void onPrintMode(wxCommandEvent& event);
    void openPrinterFrame(wxCommandEvent &event);
    void onF4();
    void setPrintMode();
    int getPrintMode();
    void onCharRom(wxCommandEvent& event);
    void onCharRomText(wxCommandEvent& event);
    void onVT100(wxCommandEvent& event);
    void onZoom(wxSpinEvent& event);
    void onZoom(int direction);
    void onZoomValue(wxCommandEvent& event);
    void onZoomVt(wxSpinEvent& event);
    void onZoomValueVt(wxCommandEvent& event);
    void onFullScreen(wxCommandEvent&event);
    void onInterlace(wxCommandEvent& event);
    void onUpperCase(wxCommandEvent& event);
    void onStretchDot(wxCommandEvent& event);
    void onScreenDump(wxCommandEvent& event);
    void onVolume(wxScrollEvent&event);
    void onRealCas(wxCommandEvent& event);
    void onTurbo(wxCommandEvent&event);
    void onTurboClock(wxCommandEvent& event);
    void onUseLocation(wxCommandEvent& event);
    void onCassetteLoad(wxCommandEvent& event);
    void onCassetteForward(wxCommandEvent& event);
    void onCassetteRewind(wxCommandEvent& event);
    void onCassetteSave(wxCommandEvent& event);
    void onCassetteStop(wxCommandEvent& event);
    void onCassetteLoad1(wxCommandEvent& event);
    void onCassetteSave1(wxCommandEvent& event);
    void onCassettePause(wxCommandEvent& event);
    void startHwSave();
    void startHwLoad();
    void onPsave(wxString fileName);
    void onDataSaveButton(wxCommandEvent& event);
    void onLoadRunButton(wxCommandEvent& event);
    void onLoadButton(wxCommandEvent& event);
    void onSaveStart(wxCommandEvent& event);
    void onSaveEnd(wxCommandEvent& event);
    void onSaveExec(wxCommandEvent& event);
    void getSoftware(wxString computer, wxString type, wxString software);
    void runSoftware(bool load);
    void onLoad(bool load);
    void onSaveButton(wxCommandEvent& event);
    void onClock(wxCommandEvent& event);
    void onBaudR(wxCommandEvent& event);
    void onBaudT(wxCommandEvent& event);
    void onClearRam(wxCommandEvent& event);
    void onClearRtc(wxCommandEvent& event);
    void onChoiceCpu(wxCommandEvent&event);

    bool getClearRamState() {return currentMachine()->configuration.clearRam;};
    bool getClearRtcState() {return currentMachine()->configuration.clearRtc;};
    void resetClearRamState();
    void resetClearRtcState();
    int getHwTapeState() {return hwTapeState_;};

    void onPsaveMenu(wxCommandEvent& event);
    void onVtSetup(wxCommandEvent& event);

    wxString convertLocale(wxString input);

    bool toDouble(wxString stringName, double* result);
    wxString getMainDir() {return currentMachine()->configuration.mainDir_;};
    bool getGuiMode() {return mode_.gui;};

    wxString getCharRomDir() {return currentMachine()->configuration.characterRomConfiguration.directory;};
    wxString getVtCharRomDir() {return currentMachine()->configuration.videoTerminalConfiguration.terminalInterfaceSetting[currentMachine()->configuration.videoTerminalConfiguration.selectedTerminalSetting].vtCharRomDirectory;};
    void setWaveDir(wxString fileDir) {currentMachine()->configuration.wavConfiguration[0].directory = fileDir;};
    wxString getTerminalPath(int filenumber) {return currentMachine()->configuration.videoTerminalConfiguration.terminalPaths[filenumber];}
    wxArrayString getTerminalFiles() {return currentMachine()->configuration.videoTerminalConfiguration.terminalFiles;}
    size_t getNumberOfTerminalFiles() {return currentMachine()->configuration.videoTerminalConfiguration.numberOfTerminalFiles;}

    wxString getSplashText() {return currentMachine()->configuration.splashConfiguration.text;};

    wxString getSelectedComputerText() {return currentMachine()->computerInfo.name;};
    wxString getRunningComputerText() {return currentMachine()->computerInfo.name;};
    wxString getRunningComputerPloadExtension() {return currentMachine()->computerInfo.ploadExtension;};
    int getVolume() {return currentMachine()->configuration.soundConfiguration.volume;};
    bool getInterlace() {return currentMachine()->configuration.interlace_;};
    bool getUseLoadLocation() {return currentMachine()->configuration.memAccessConfiguration.useLocation;};
    wxString getSaveStartString() {return currentMachine()->configuration.memAccessConfiguration.saveStartString;}; 
    wxString getSaveEndString() {return currentMachine()->configuration.memAccessConfiguration.saveEndString;}; 
    wxString getSaveExecString() {return currentMachine()->configuration.memAccessConfiguration.saveExecString;}; 
    int getBarLedPosComxX1() {return windowInfo.ledPosComxX1;};
    int getBarLedPosComxX2() {return windowInfo.ledPosComxX2;};
    double getBarLedSpacingComx() {return windowInfo.ledSpacingComx;};
    double getBarLedSpacingCidelsa() {return windowInfo.ledSpacingCidelsa;};
    double getBarLedSpacingVip2() {return windowInfo.ledSpacingVip2;};
    double getBarLedSpacingDiag() {return windowInfo.ledSpacingDiag;};
    int getBarLedPosComxY() {return windowInfo.ledPosComxY;};
    int getBarLedPosDiagY() {return windowInfo.ledPosDiagY;};
    int getBarLedPosVip2Y() {return windowInfo.ledPosVip2Y;};
    int getBarLedPosCidelsaY() {return windowInfo.ledPosCidelsaY;};
    int getStatusBarElementMeasure(int number) {return windowInfo.statusBarElementMeasure[number];};
    wxString getBarLeaderComx() {return windowInfo.statusBarLeaderComx;};
    wxString getBarLeaderCidelsa() {return windowInfo.statusBarLeaderCidelsa;};
    wxString getBarLeaderDiag() {return windowInfo.statusBarLeaderDiag;};
    wxString getBarLeaderVIP2() {return windowInfo.statusBarLeaderVIP2;};
    int getPrintX() {return printX_;};

    wxString getCharRomFile() {return currentMachine()->configuration.characterRomConfiguration.fileName;};
    wxString getVtCharRomFile() {return currentMachine()->configuration.videoTerminalConfiguration.terminalInterfaceSetting[currentMachine()->configuration.videoTerminalConfiguration.selectedTerminalSetting].vtCharRomFileName;};
    wxString getXmodemFile() {return currentMachine()->configuration.videoTerminalConfiguration.xmodemFileName;};
    wxString getXmodemFileFullStr() {return currentMachine()->configuration.videoTerminalConfiguration.xmodemFullFileName;};
    void setWaveFile(wxString fileName) {currentMachine()->configuration.wavConfiguration[0].fileName = fileName;};
    wxString getWaveFile(int number) {return currentMachine()->configuration.wavConfiguration[number].fileName;};
    wxString getKeyFile();
    wxString getKeyFileDir();
    wxString getScreenDumpFile();
    wxString getPrintFile();

    void setConfiguration(const ComputerConfiguration& computerConfig) { currentMachine()->configuration = computerConfig;};
    ComputerConfiguration getConfiguration(){ return currentMachine()->configuration;};

    long getBitValue(wxString reference);
    long get4BitValue(wxString reference);
    long get8BitValue(wxString reference);
    long get12BitValue(wxString reference);
    long get16BitValue(wxString reference);

    void setClock();
    void setClockRate();
    void setPloadFileName(wxString fileName) {currentMachine()->configuration.memAccessConfiguration.fileName = fileName;};
    void setPloadFullFileName(wxString fileName) {currentMachine()->configuration.memAccessConfiguration.fullFileName = fileName;};

    int getConfigItem(wxString Item, long DefaultValue);
    void setConfigItem(wxString Item, int Value);
    void setConfigItem(wxString Item, long Value);
    wxString getConfigItem(wxString Item, wxString DefaultValue);
    void setConfigItem(wxString Item, wxString Value);
    bool getConfigBool(wxString Item, bool DefaultValue);
    void setConfigBool(wxString Item, bool Value);
    int getChoiceSelection(wxString info);
    void setTextCtrl(wxString info, wxString value, bool noEvent = false);
    void setTextCtrl(wxString info, Word value);
    void setTextCtrl(wxString info, Byte value);
    void setRadioButton(wxString info, bool value);
    void setCheckBox(wxString info, bool status);
    void onHexKeyDef(wxCommandEvent&event);

    double getZoom(int videoNumber);
    double getZoomVt();
    wxPoint getCoinPos();
    void setCoinPos(wxPoint position);
    wxPoint getPixiePos();
    void setPixiePos(wxPoint position);
    wxPoint getCdp1864Pos();
    void setCdp1864Pos(wxPoint position);
    wxPoint getSt4Pos();
    void setSt4Pos(wxPoint position);
    wxPoint getVip2KPos();
    void setVip2KPos(wxPoint position);
    wxPoint getFredPos();
    void setFredPos(wxPoint position);
    wxPoint getTmsPos();
    void setTmsPos(wxPoint position);
    wxPoint getVtPos();
    void setVtPos(wxPoint position);
    wxPoint getScn2672Pos();
    void setScn2672Pos(wxPoint position);
    wxPoint get6845Pos();
    void set6845Pos(wxPoint position);
    wxPoint get6847Pos();
    void set6847Pos(wxPoint position);
    void setHd44780Pos(wxPoint position);
    wxPoint getHd44780Pos();
    wxPoint get8275Pos();
    void set8275Pos(wxPoint position);
    wxPoint getV1870Pos();
    void setV1870Pos(wxPoint position);
    wxPoint getSN76430NPos();
    void setSN76430NPos(wxPoint position);
    wxPoint getCdp1851Pos(int number);
    void setCdp1851Pos(wxPoint position, int number);
    wxPoint getCdp1852Pos(int number);
    void setCdp1852Pos(wxPoint position, int number);
    wxPoint getFrontPanelPos(int number);
    void setFrontPanelPos(wxPoint position, int number);

    wxString getDataDir() {return dataDir_;};
    wxString getApplicationDir() {return applicationDirectory_;};
    void setDataDir(wxString dataDir) {dataDir_ = dataDir;};

    int pload();
    bool startCassetteLoad(int tapeNumber);
    bool startLoad(int tapeNumber);
    void stopCassette();
    void startCassetteSave(int tapeNumber);
    void startSaveNew(int tapeNumber);
    bool startSaveCont(int tapeNumber, wxString tapeCounterStr);
    bool startSave(int tapeNumber, wxString messageStr, bool cont);
    void onTerminalSave(wxCommandEvent&event);
    void onTerminalLoad(wxCommandEvent&event);
    void onTerminalStop(wxCommandEvent&event);
    void startAutoTerminalLoad(int protocol);
    void startTerminalLoad(int protocol);
    void stopAutoTerminal();
    void stopTerminal();
    void startYsTerminalSave(int protocol);
    void startNet();
    void stopNet();
    void turboOn();
    void turboOff();
    void enableStartButtonGui(bool status);
    void enableLocationGui();
    void enableMemAccessGui(bool status);
    void enableTapeGui(bool status);
    void enableLoadGui(bool status);
    void setTapeState(int tapeState, wxString tapeNumber);
    void turboGui();
    void setComputerInfo(wxString name, wxString ploadExtension);
    void setScreenInfo(int start, int end, wxString colour[], int borderX[], int borderY[]);
    void setVtType(int Selection, bool GuiChange);
    void setBaudChoice();
    void setRealCas();
    void setRealCas2();
    void setRealCasOff();
    void setBaud(int baudR, int baudT);
    void saveSetup(int baudR, int baudT, bitset<32> setupFeature, int charactersPerRow, int charWidth);
    ScreenInfo getScreenInfo();
    bool isFullScreenFloat() {return fullScreenFloat_;};
    void onFullScreenFloat(wxCommandEvent&event);
    void correctZoomAndValue(bool setSpin, int videoNumber, bool applyZoom = true);
    void correctZoom(bool setSpin, int videoNumber, bool applyZoom = true);
    void correctZoomVtAndValue(bool setSpin, bool applyZoom = true);
    void correctZoomVt(bool setSpin, bool applyZoom = true);
    int getCpuType();
    void setCpuType(wxString type);
    bool isXmlRomRamOptionGui() {return XmlRomRamOptionGui_;};
    int getCpuStartupRegisters() {return currentMachine()->cpuStartupRegisters;};
    int getCpuStartupRam() {return currentMachine()->cpuStartupRam;};
    int getCpuStartupVideoRam() {return currentMachine()->cpuStartupVideoRam;};
    bool isComputerRunning() {return currentMachine()->running;};
    void setStatusLedUpdate(bool status) {statusLedUpdate_ = status;};
    void setSlotLedUpdate(bool status) {slotLedUpdate_ = status;};
    bool useNumPad() {return useNumPad_;};
    bool checkWavFile(wxString fileName);

    bool showSoundError();
    void hideSoundError();
        
    bool getDirectoryMode(int fdcType, int drive);
    void setDirectoryMode(int fdcType, int drive, bool state);
    wxString getFloppyDirSwitched(int fdcType, int drive);
    wxString getFloppyDir(int fdcType, int drive);
    wxString getFloppyFile(int fdcType, int drive);
    void setUpdFloppyGui(int drive);

    int getMessageBoxAnswer() {return messageBoxAnswer_;};
    wxColour getGuiTextColour(int colour) {return guiTextColour[colour];};
    wxColour getGuiBackGround() {return guiBackGround_;};
    bool isDarkMode() {return darkMode_;};

    bool isDiagOn();

    void onBatchConvertStart(wxCommandEvent&event);
    void batchConvertStop();
    void onBatchFileDialog(wxCommandEvent& event);
    wxArrayString getBatchPaths() {return batchPaths_;}
    wxString getBatchPath(int filenumber) {return batchPaths_[filenumber];}
    wxArrayString getBatchFiles() {return batchFiles_;}
    wxString getBatchFile(int filenumber) {return batchFiles_[filenumber];}
    size_t getNumberOfBatchFiles() {return numberOfBatchFiles_;}
    bool isBatchConvertActive() {return batchConvertActive_;};
    bool isTurboOn() {return turboOn_;};

    bool isTapeHwFred() {return (currentMachine()->configuration.hwTapeConfiguration.format != TAPE_FORMAT_CV && currentMachine()->configuration.hwTapeConfiguration.defined);}
    bool isTapeHwCybervision() {return (currentMachine()->configuration.hwTapeConfiguration.format == TAPE_FORMAT_CV && currentMachine()->configuration.hwTapeConfiguration.defined);}

    void checkWavFileDownload(bool downloadIfMissing = false);

protected:
    Mode mode_;

    wxConfigBase *regPointer;
    wxMenu *configurationMenu;
    wxMenu *configurationDeleteMenu;
    
    bool configurationMenuOn_;
    size_t configurationMenuInfoNumber_;
    vector<ConfigurationMenuInfo> configurationMenuInfo_;
    
    wxConfigBase *configPointer;
    Byte portExtender_;

    // The per-machine configuration moved to Machine::configuration (machine.h);
    // currentMachine()->configuration is used throughout the GUI classes.
    // Machine identity/screen/CPU-selection state (computerInfo, screenInfo,
    // cpuTypeXml_, cpuStartup*, keyboardType_, computerRunning_) also lives in
    // Machine now.

    // Set while controls are populated from config. wxTextCtrl::SetValue() and
    // wxComboBox::SetValue() emit wxEVT_TEXT, so without this the "text changed"
    // handlers write the displayed value back into config and the per-XML INI
    // keys. Lives in GuiMain so both GuiXml's apply code and GuiMain's own
    // population sites (char ROM combo) can test it. See todo 7.5 and
    // bug_fix_xml_override_leak.md.
    bool dropdownUpdateOngoing_;

    wxString comxPalClock_;
    wxString comxNtscClock_;
    wxString elf2KPixieClock_;
    wxString elf2K8275Clock_;

    wxString applicationDirectory_;
    wxString pathSeparator_;
    int mainWindowX_, mainWindowY_;
    int offsetX_;
    int offsetY_;
    int fontSize_;
    wxString fontSizeString_;

    bool guiInitialized_;
    int debuggerChoice_;
    int messageChoice_;
    int selectedTab_;
    bool fullScreenFloat_;
    bool useNumPad_;
    int cpuType_;
    int cpuTypeXml_;
    int defaultCpuType_;
    int cpuStartupRegisters_;
    int cpuStartupRam_;
    int cpuStartupVideoRam_;
    wxString keyboardType_;
    wxString keyboardTypeMenuItem_;
    
    bool XmlRomRamOptionGui_;

    bool useCtrlvKey_;
    bool useExitKey_;

    WindowInfo windowInfo;
    wxString workingDir_;
    wxString dataDir_;
    wxString iniDir_;
    int psaveData_[15];
    wxSize defaultGuiSize_;

    bool debugMode_;
    bool chip8DebugMode_;
    int zoomPosition_;
    int memoryDisplay_;

    int tapeState_;
    bool zoomEventOngoing_;
    bool fullScreenEventOngoing_;

    bool computerRunning_;

    wxTimer *traceTimeoutPointer;
    wxTimer *beepTimerPointer;
    wxTimer *keyDebounceTimeoutPointer;
    wxTimer *vuPointer;
    wxTimer *directAssPointer;
    wxTimer *guiSizeTimeoutPointer;
    wxTimer *guiRedrawBarTimeOutPointer;
    bool guiSizeTimerStarted_;
    wxTimer *guiSizeReapplyPointer;
    bool guiSizeReapplyStarted_;
    bool guiSizeStartupReapply_;

    bool slotLedUpdate_;
    bool statusLedUpdate_;

    wxBitmap ejectBitmap;
 
    int messageBoxAnswer_;
    wxString fileSelectorAnswer_;
    bool fileSelectorCancel_;
    int messageAddressPopupAnswer_;

    wxSize clientSize_;
    bool sizeChanged_;
    
    bool terminalSave_;
    bool terminalLoad_;

    wxString floppyDirSwitched_[FDCTYPE_MAX][4];
    wxString floppyDir_[FDCTYPE_MAX][4];
    wxString floppy_[FDCTYPE_MAX][4];
    
    bool directoryMode_[FDCTYPE_MAX][4];

    int printX_;
    
    wxString warningText_;
    
    wxDateTime oldXmlDate_;
    wxString oldXmlFileName_;
    
    bool darkMode_;
    wxColour guiBackGround_;
    wxColour guiTextColour[GUI_COL_MAX];

    int hwTapeState_;
    wxBitmap rewindBlackBitmap;
    wxBitmap rewindGreenBitmap;
    wxBitmap rewindDarkGreenBitmap;
    wxBitmap forwardBlackBitmap;
    wxBitmap forwardGreenBitmap;
    wxBitmap forwardDarkGreenBitmap;
    wxBitmap playBlackBitmap;
    wxBitmap playDarkGreenBitmap;
    wxBitmap playGreenBitmap;
    wxBitmap recOffBitmap;
    wxBitmap recOnBitmap;
    wxBitmap recPressedBitmap;

    bool turboOn_;
    bool netTurboActive_;

private:
    wxBitmap realCasOffBitmap;
    wxBitmap realCasOnBitmap;
    wxBitmap printerOffBitmap;
    wxBitmap printerOnBitmap;
    wxBitmap pauseOffBitmap;
    wxBitmap pauseOnBitmap;

    double savedSpeed_;

    bool batchConvertActive_;
    wxString batchSaveWavFileDir_;
    wxString batchSaveWavFile_;

    wxArrayString batchPaths_;
    wxArrayString batchFiles_;
    size_t numberOfBatchFiles_;

    DECLARE_EVENT_TABLE()
};

#endif // GUIMAIN_H

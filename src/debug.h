#ifndef DEBUG_H
#define DEBUG_H

#include "wx/listctrl.h"
#include "wx/imaglist.h"
#include "wx/thread.h"
#include "wx/panel.h"

#include "guidebugger.h"

#if defined(__linux__) && defined(__WXGTK3__)
// wxWindow::GTKApplyCssStyle is protected in wxGTK and the build machines do
// not install the GTK development headers, so expose it through a layout-free
// derived accessor instead of including <gtk/gtk.h>.
struct wxWindowGtkCssAccess : public wxWindow
{
    static void ApplyCssStyle(wxWindow* window, const char* style)
    {
        static_cast<wxWindowGtkCssAccess*>(window)->GTKApplyCssStyle(style);
    }
};
#endif

class InsertPointer
{
public:
    Word address;
    Byte instruction;
    Word branchAddress;
    bool insert;
    InsertPointer *next;
};

#define TREG_D 0
#define TREG_P 1
#define TREG_X 2
#define TREG_B 3
#define TREG_T 4
#define TREG_DF 5
#define TREG_Q 6
#define TREG_CH 7
#define TREG_CNTR 8
#define TREG_R0 9
#define TREG_R1 10
#define TREG_R2 11
#define TREG_R3 12
#define TREG_R4 13
#define TREG_R5 14
#define TREG_R6 15
#define TREG_R7 16
#define TREG_R8 17
#define TREG_R9 18
#define TREG_RA 19
#define TREG_RB 20
#define TREG_RC 21
#define TREG_RD 22
#define TREG_RE 23
#define TREG_RF 24
#define TREG_FAULT 25
#define TREG_N 26

#define CPU_MEMORY 0
#define CPU_TYPE 1
#define CPU_PROFILER 2
#define CDP_1870_P 3
#define CDP_1870_C 4
#define CDP_1870_COLOUR 5
#define CDP_1870_GRAPHIC 6
#define V_6845 7
#define V_6847 8
#define V_6847_RAM 9
#define TMS_MEMORY 10
#define SCN2672_RAM 11
#define VT_RAM 12
#define CDP_1862 13
#define CDP_1864 14
#define STUDIO_IV_COLOR 15
#define I_8275 16
#define I_8275_RAM 17
#define VIP2KSEQUENCER 18
#define RTCRAM 19

#define TEXT_ASSEMBLER true
#define DIRECT_ASSEMBLER false

#define MEM_LABEL_TYPE true
#define FIND_BRANCH false

#define PSEUDO_DETAILS_NONE 0
#define PSEUDO_DETAILS_X 1
#define PSEUDO_DETAILS_I 2
#define PSEUDO_DETAILS_MI 3
#define PSEUDO_DETAILS_R_8 4
#define PSEUDO_DETAILS_R_16 5
#define PSEUDO_DETAILS_MR 6
#define PSEUDO_DETAILS_RETURN 7
#define PSEUDO_DETAILS_MTOS_8 8
#define PSEUDO_DETAILS_MTOS_16 9
#define PSEUDO_DETAILS_MTOS_24 10

#define PSEUDO_DATA_STACK 0
#define PSEUDO_RETURN_STACK 1

#define PSEUDO_RETURN_STACK_REGISTER 0x2

class PseudoCodeDetails
{
public:
    long command;
    int length;
    wxString subCommand;
    wxString commandText;
    wxString parameterText;
};

enum
{
    DUMMY,
    ADD_VX_VY_VZ,
    ADD_VX_KK,
    ADD8_VX_VY_N,
    BEEP_F_KK_N,
    CALL_MMM,
    DRW_VX_KK,
    DRW_VX_VY_N,
    DRW_VX_L_N,
    JP_MMM,
    JZ_VX_KK,
    JNZ_VX_KK,
    JE_I_VX_KK,
    JNE_I_VX_KK,
    LD_B_VX_VY,
    LD_M6AA_VX,
    LD_M8AA_VX,
    LD_RA_MMM,
    LD_RB_MMM,
    LD_I_MMMM,
    LD_VX_KK,
    LD_VX_27KK,
    LD_27KK_VX,
    RND_VX_KK,
    SE_VX_KK,
    SE_VX_M6AA,
    SNE_VX_KK,
    SNE_VX_VY,
    SNE_VX_M6AA,
    SNE_VX_M8AA,
    SNE_X_KK,
    SUB_VX_VY_VZ,
    SUB_VY_VX_VZ,
    SYS_MMM,
    SYS1_AA,
    TAPE_KK,
    TONE_VX_VY,
    FEL1_COMMAND_0,
    FEL1_COMMAND_7,
    FEL1_COMMAND_E,
    FEL2_COMMAND_C,
    FEL2_COMMAND_E,
    FEL3_COMMAND_4,
    FEL3_COMMAND_6,
    FEL3_COMMAND_8,
    FEL3_COMMAND_C,
    FEL3_COMMAND_E,
    STIV_COMMAND_4,
    STIV_COMMAND_5,
    STIV_COMMAND_6,
    STIV_COMMAND_7,
    FPL_COMMAND_C,
    FPL_COMMAND_E,
    CARDTRAN_COMMAND,
    LAST_COMMAND
};

enum
{
    BPAT_TYPE_BREAK_POINT,
    BPAT_TYPE_REGISTER_TRAP,
    BPAT_TYPE_INSTRUCTION_TRAP,
    BPAT_TYPE_MEMORY_TRAP,
};

class AssInput
{
public:
    wxString command;
    wxString commandSeperator;
    wxString parameterString[8];
    long parameterValue[8];
    int parameterType[8];
    wxString seperator[8];
    int errorCode;
    int numberOfParameters;
};

class LabelInfo
{
public:
    bool labelDefined;
    bool branchToFound;
    bool outOfRange;
    Word outOfRangeAddress;
};

class DebugBitmapView : public wxPanel
{
public:
    DebugBitmapView();

    // The size is passed in by the owner: it must not be read back from the
    // bitmap. wxBitmap::GetWidth()/GetHeight() dereference bitmap ref data that
    // is not reliably present after a plain wxBitmap assignment, and the
    // wxGDIObject::IsOk() inherited by wxBitmap does not guard that pointer.
    void SetBitmap(const wxBitmap& bitmap, const wxSize& bitmapSize);

protected:
    void OnPaint(wxPaintEvent& event);

    virtual wxSize DoGetBestSize() const;

private:
    wxBitmap bitmap_;
    wxSize bitmapSize_;
    bool bitmapSizeValid_;

    DECLARE_DYNAMIC_CLASS(DebugBitmapView)
};

class DebugWindow : public GuiDebugger
{
public:
    DebugWindow(const wxString& title, const wxPoint& pos, const wxSize& size, Mode mode, wxString dataDir, wxString iniDir);
    ~DebugWindow();

    void clearDebugMemory();
    void readDebugConfig();
    void writeDebugConfig();

    void enableDebugGuiMemory();
    void enableChip8DebugGui(bool status);
    void enableDebugGui(bool status);
    void updateAssTabCheck(Word address);
    void cyclePseudoDebug();
    bool checkSingleCommand(Byte command);
    bool checkTrippleCommand(Byte command);
    bool checkQuadrupleCommand(Byte command);
    bool checkQuintupleCommand(Byte command);
    bool chip8BreakPointCheck();
    void showInstructionTrace();
    void showInstructionTrace(Word address, bool showDetails = true);
    void cycleDebug();
    void updateChip8Window();
    void updateWindow(); 
    void resetDisplay();
    void assemblerDisplay(wxString buffer);
    void debugTrace(wxString buffer, bool overRideDebugMode = false);
    void traceBackPush(wxString buffer);
    void traceBackDump(bool overRideDebugMode = false);
    void chip8DebugTrace(wxString buffer);
    void setPauseState();
    void SetDebugMode();
    void SetChip8DebugMode();

    void onLog(wxCommandEvent&event);
    void onClear(wxCommandEvent&event);
    void onTrace(wxCommandEvent&event);
    void onTraceBack(wxCommandEvent&event);
    void onTraceDma(wxCommandEvent&event);
    void onTraceInt(wxCommandEvent&event);
    void onTraceSync(wxCommandEvent&event);
    void onChip8TraceInt(wxCommandEvent&event);
    void onTraceTrap(wxCommandEvent&event);

    void onInt(wxCommandEvent&event);
    void onReset(wxCommandEvent&event);

    void onDegubPauseButton(wxCommandEvent&event);
    void onDegugStepButton(wxCommandEvent&event);
    void onDebugRunButton(wxCommandEvent&event);
    void onRunAddress(wxCommandEvent&event);
    void onTregValue(wxCommandEvent&event);
    void onNumberOfSteps(wxCommandEvent&event);

    void switchChip8BreakPoint(int item);
    void selectChip8BreakPoint(wxListEvent&event);
    void deselectChip8BreakPoint(wxListEvent&event);
    void keyChip8BreakPoint(wxListEvent&event);

    void O1(wxCommandEvent&event);
    void O2(wxCommandEvent&event);
    void O3(wxCommandEvent&event);
    void O4(wxCommandEvent&event);
    void O5(wxCommandEvent&event);
    void O6(wxCommandEvent&event);
    void O7(wxCommandEvent&event);

    void D(wxCommandEvent&event);
    void P(wxCommandEvent&event);
    void X(wxCommandEvent&event);
    void T(wxCommandEvent&event);
    void B(wxCommandEvent&event);
    void CH(wxCommandEvent&event);
    void CNTR(wxCommandEvent&event);
    void DF(wxCommandEvent&event);
    void Q(wxCommandEvent&event);
    void IE(wxCommandEvent&event);
    void CIE(wxCommandEvent&event);
    void EF1(wxCommandEvent&event);
    void EF2(wxCommandEvent&event);
    void EF3(wxCommandEvent&event);
    void EF4(wxCommandEvent&event);

    void chip8I(wxCommandEvent&event);
    void Vx(wxCommandEvent&event);
    void R0(wxCommandEvent&event);
    void R1(wxCommandEvent&event);
    void R2(wxCommandEvent&event);
    void R3(wxCommandEvent&event);
    void R4(wxCommandEvent&event);
    void R5(wxCommandEvent&event);
    void R6(wxCommandEvent&event);
    void R7(wxCommandEvent&event);
    void R8(wxCommandEvent&event);
    void R9(wxCommandEvent&event);
    void RA(wxCommandEvent&event);
    void RB(wxCommandEvent&event);
    void RC(wxCommandEvent&event);
    void RD(wxCommandEvent&event);
    void RE(wxCommandEvent&event);
    void RF(wxCommandEvent&event);

    void directAss();
    void setProfileColor(Byte executedColor);
    void onProfilerType(wxCommandEvent&event);
    void onProfilerCounter(wxCommandEvent&event);
    void onProfilerClear(wxCommandEvent&event);
    int getProfilerType()  {return profilerType_;};
    int getProfilerCounter()  {return profilerCounter_;};
    void drawAssCharacter(Word address, int line, int count);
    void onAssEnter(wxCommandEvent&event);
    int setMemLabel(Word address, bool removeMemLabel);
    void onAssAddress(wxCommandEvent&event);
    void onProfilerAddress(wxCommandEvent&event);
    void onAssThumbTrack(wxScrollEvent&event);
    void onProfilerThumbTrack(wxScrollEvent&event);
    void onAssSpinUp(wxSpinEvent&event);
    void onAssSpinUp(wxScrollEvent&event);
    void onProfilerSpinUp(wxScrollEvent&event);
    void assSpinUp();
    void assSpinUpScroll();
    void onAssSpinDown(wxSpinEvent&event);
    void onAssSpinDown(wxScrollEvent&event);
    void onProfilerSpinDown(wxScrollEvent&event);
    void assSpinDown();
    void assSpinDownScroll();
    void onAssSpinPageUp(wxSpinEvent&event);
    void onAssSpinPageUp(wxScrollEvent&event);
    void onProfilerSpinPageUp(wxScrollEvent&event);
    void onAssSpinPageUp();
    void onAssSpinPageDown(wxSpinEvent&event);
    void onAssSpinPageDown(wxScrollEvent&event);
    void onProfilerSpinPageDown(wxScrollEvent&event);
    void onAssSpinPageDown();
    void checkSlotAddressWarning(Word branchAddress);
    bool slotAddress(Word branchAddress);
    void assErrorDisplay(wxString buffer);
    void onAssRangeSpinUp(wxSpinEvent&event);
    void onAssRangeSpinDown(wxSpinEvent&event);
    void showConfiguration();
    void onAssMark(wxCommandEvent&event);
    int markType(long *address, int type);
    void onSaveDebugFile(wxCommandEvent&event);
    void onLaptimeTrigger(wxCommandEvent&event);
    bool getSaveDebugFile() {return saveDebugFile_;};
    int getLapTimeTrigger() {return lapTimeTrigger_;};
    void onClearErrorLog(wxCommandEvent&event);
    Byte getOut1();
    void setOut1(Byte out1);
    void onAssFrom(wxCommandEvent&event);
    void onAssFrom();
    void onAssFromL(wxCommandEvent&event);
    void onAssFromL();
    void onAssFromV(wxCommandEvent&event);
    void onAssFromV();
    void onAssFromAll(wxCommandEvent&event);
    void checkBranch(bool function, Word checkAddress);
    void checkLoadL(bool function, Word checkAddress);
    void checkLoadV();
    void onInsert(wxCommandEvent&event);
    bool branchChangeNeeded(int range, Word address, Word branchAddr);
    void insertByte(Word address, Byte instruction, int branchAddress, bool secondCardtranInsert);
    void onDelete(wxCommandEvent&event);
    void deleteByte(Word address, bool secondCardtranDelete);
    void shortLongBranch();
    void correctionList();
    void changeBranch(Word address, Word branchAddr);
    void onAssSave(wxCommandEvent&event);
    void onAssSave(int range);
    bool onAssLoad(int range);
    void onAssLoadAll(wxCommandEvent&event);
    void loadAll(wxString configFile);
    void onAssSaveSb(wxCommandEvent&event);
    void onAssSaveAll(wxCommandEvent&event);
    void onAssNew(wxCommandEvent&event);
    void assNew(int range);
    void assDefault(wxString fileName, Word start, Word end);
    void assDefault(wxString dirName, wxString fileName, int code_start, int code_end, int end);
    void scrtValues(bool status, bool Scrt, long CallReg, long CallAddress, long RetReg, long RetAddress);
    void setScrtValues(bool Scrt, long CallReg, long CallAddress, long RetReg, long RetAddress, wxString Game);
    void saveScrtValues(wxString Game);
    void onDebugScrt(wxCommandEvent&event);
    void onDebugCallReg(wxCommandEvent&event);
    void onDebugCallAddress(wxCommandEvent&event);
    void onDebugRetReg(wxCommandEvent&event);
    void onDebugRetAddress(wxCommandEvent&event);
    void onAssStore(wxCommandEvent&event);
    void onAssStore();
    void onAssDir(wxCommandEvent&event);
    bool saveAll(wxString configFile);
    void saveAll();
    void onAssDataView(wxCommandEvent&event);
    void onProfilerDataView(wxCommandEvent&event);
    void AssAddConfig(wxString dir, wxString name, Word programStart, Word programEnd, Word dataEnd, Byte slot);
    void AssStoreConfig(int range, wxString dir, wxString name, Word programStart, Word programEnd, Word dataEnd, Byte slot);
    void AssInitConfig();
    void AssInitLog();
    void onAssCopy(wxCommandEvent&event);
    void onAssDis(wxCommandEvent&event);
    void assDirOld(wxString fileName, long start, long end);
    void assLog(Byte value);
    void addressLog(Word value);
    void stopAssLog();
    void onAssTextChange(wxCommandEvent&event);
    bool findWorkingRang();
    void paintDebugBackground();
    void changeNumberOfDebugLines(int height);
    // Height/line count of the assembler or profiler drawing area, derived from
    // the current pane height and the per-distro pane offset. debugAreaLines()
    // may be 0 (nothing fits); debugAreaHeight() has a 4 px floor because
    // wxBitmap and SetMinSize need a positive extent. Every consumer uses these
    // so the bitmap, background, scrollbar and draw loop always agree.
    int debugAreaLines(int offset) const;
    int debugAreaHeight(int offset) const;

    void onDebugDisplayPage(wxCommandEvent&event); 
    void onDebugDisplayPageSpinUp(wxSpinEvent&event);
    void debugDisplayPageSpinUp(Word offset);
    void onDebugDisplayPageSpinDown(wxSpinEvent&event);
    void onDebugDisplayPageSpinDown(Word offset);
    void DebugDisplayPage();
    void DebugDisplayProfiler();
    void ShowCharacters(Word address, int y);
    void ShowStandardCharacter(Word address);
    void DebugDisplayMap();
    void DebugDisplay();
    void onDebugMemType(wxCommandEvent&event);
    void onDebugExpansionSlot(wxCommandEvent&event);
    void onDebugExpansionRam(wxCommandEvent&event);
    void onDebugEmsPage(wxCommandEvent&event);
    void onDebugEmsNumber(wxCommandEvent&event);
    void onDebugPager(wxCommandEvent&event);
    void onDebugPortExtender(wxCommandEvent&event);
    void onDebugSaveDump(wxCommandEvent&event);
    void onDebugCopy(wxCommandEvent&event);
    void onDebugCopyStart(wxCommandEvent&event);
    void onDebugCopyEnd(wxCommandEvent&event);
    void onDebugCopyTo(wxCommandEvent&event);
    void onDebugDisChip8(wxCommandEvent&event);

    void onEditMemory(wxCommandEvent&event);

    void setMemoryType(int id, int setType);
    void memoryDisplaySetGuiSize(int offset);
    void setW2kDebugEditSizes();
#if defined(__linux__)
    void setLinuxDebugButtonLabels();
    void setLinuxDebugChoiceSizes();
    void setLinuxDebugEditSizes();
#endif
    void memoryDisplay();
    Word getAddressMask();
    void DebugDisplayRtcRam();
    void DebugDisplayVip2kSequencer();
    void DebugDisplay1870VideoRam();
    void DebugDisplay1870ColourRam();
    void DebugDisplay1870GraphicRam();
    void DebugDisplay1864ColorRam();
    void DebugDisplay8275CharRom();
    void DebugDisplay8275VideoRam();
    void DebugDisplayScn2672Ram();
    void DebugDisplay6845CharRom();
    void DebugDisplay6847CharRom();
    void DebugDisplay6847VideoRam();
    void DebugDisplayTmsRam();
    void DebugDisplayVtRam();

    void onProtectedMode(wxCommandEvent& event);

    Byte debugReadMem(Word address);
    void debugWriteMem(Word address, Byte value);
    void setSwName(wxString swName);
    void updateTitle();
    void updateDebugMenu(bool debugMode);
    void onDebugMode(wxCommandEvent& event);
    void onFxDebugMode();

    wxString getAssemblySep(Word *address, Byte n, wxString *printBufferDetails, wxString *printBufferOpcode, Byte *scrtProgramCounter, bool *startHiddenTrace, bool *stopHiddenTrace, bool skipTrace);
    void writeSepDatatype(Word address, Byte instructionCode_);
    void scrtLearned(bool isCall, long registerValue, long address);
    void updateScrtCallFieldsGui(long registerValue, long address);
    void updateScrtReturnFieldsGui(long registerValue, long address);
    void updateChip8DebugMenu(bool debugMode);
    void onChip8DebugMode(wxCommandEvent& event);
    void onChip8PauseButton(wxCommandEvent&event);
    void setChip8PauseState();
    void onChip8StepButton(wxCommandEvent&event);
    void pseudoTrace(Word address);
    int  chip8PtcTracePhase(Word chip8PC);
    bool hideTraceCommand(Byte command);
    wxString getPseudoDefinition(Word* pseudoBaseVar, Word* pseudoMainLoop, size_t* pseudoMainLoopCount, bool* chip8register12bit, Byte* pseudoProgramCounter, Byte* pseudoDataStack, bool* pseudoLoaded);
    void forcePseudoDefinition(wxString pseudoType, wxString filename, wxString pseudoName);
    void definePseudoCommands();
    wxString pseudoDisassemble(Word address, bool includeDetails, bool showOpcode);
    wxString addDetails();
    wxString getStackDetails(Byte registerValue, int stackSelector);
    void onChip8Trace(wxCommandEvent&event);
    void onChip8ProtectedMode(wxCommandEvent&event);
    void onChip8Log(wxCommandEvent&event);
    void onChip8Clear(wxCommandEvent&event);

    void onChip8BreakPointAddress(wxCommandEvent&event);
    void onChip8BreakPointSet(wxCommandEvent&event);
    void deleteChip8BreakPoint(wxListEvent&event);
    void editChip8BreakPoint(wxListEvent&event);

    void onPercentageClock(wxScrollEvent&event);
    void onChip8PercentageClock(wxScrollEvent&event);

    bool getDebugScrtMode() {return currentMachine()->configuration.debuggerConfiguration.mode;};
    
    void setJumpCorrection(Byte instruction, int value);
    void setNumberOfBytes(Byte instruction, int value);
    int getNumberOfBytes(Byte instruction);
    bool getTraceInt() {return traceInt_;};
    bool getTraceSync() {return traceSync_;};

    int assemble(wxString *buffer, Byte* b1, Byte* b2, Byte* b3, Byte* b4, Byte* b5, Byte* b6, Byte* b7, bool allowX);
    int ignore_negative(int n);
    int findMinimum(int a, int b, int c);
    wxString extractWordMemTrap(wxString *buffer);
    wxString extractWord(wxString *buffer);
    wxString extractNextWord(wxString *buffer, wxString *seperator);
    // Pseudo-assembler command extraction: splits on space and comma only, so
    // mnemonics may contain + - = / (e.g. Forth "1+", "0=", "/MOD", "(+LOOP)").
    wxString extractNextWordPseudo(wxString *buffer, wxString *seperator);

protected:
    void trace();

    wxTextCtrl *traceWindowPointer;
    wxTextCtrl *assInputWindowPointer;
    wxTextCtrl *assErrorWindowPointer;
    wxListCtrl *chip8BreakPointWindowPointer;
    wxTextCtrl *registerTextPointer[16];
    wxTextCtrl *chip8varTextPointer[16];
    wxTextCtrl *chip8TraceWindowPointer;
    wxTextCtrl *outTextPointer[8];
    wxTextCtrl *inTextPointer[8];
    wxTextCtrl *efTextPointer[5];
    wxTextCtrl *dfTextPointer;
    wxTextCtrl *qTextPointer;
    wxTextCtrl *ieTextPointer;
    wxTextCtrl *cieTextPointer;
    wxTextCtrl *chTextPointer;
    wxTextCtrl *counterTextPointer;
    wxTextCtrl *dTextPointer;
    wxTextCtrl *pTextPointer;
    wxTextCtrl *xTextPointer;
    wxTextCtrl *tTextPointer;
    wxTextCtrl *bTextPointer;

    bool traceChip8Int_;
    bool traceInt_;
    bool traceSync_;
    bool chip8Trace_;
    bool xmlLoaded_;
    Word memoryStart_;
    long emsNumber_;
    bool chip8ProtectedMode_;
    long chip8Steps_;
    bool performChip8Step_;
    bool additionalChip8Details_;
    bool additionalChip8StackDetails_;
    bool additionalChip8ForceDsDetails_;
    bool additionalChip8ForceRsDetails_;
    int additionalChip8DetailsType_;
    Word additionalDetailsAddress_;
    Word additionalDetailsAddressV2_;
    wxString additionalDetailsPrintStr_;
    wxString additionalDetailsPrintStrV2_;

    Word topOfDataStack_;
    Word topOfReturnStack_;
    Word currentStackValue_[2];
    bool topOfStackSet_;
    int  chip8HideReturnStack_;    // PTC: R2 value to unhide at; -1 = not hiding
    bool chip8StepOver_;           // PTC: currently stepping over a compound opcode
    Word stepOverDsBefore_;        // data-stack pointer before the step-over's compound
    Word stepOverRsBefore_;        // return-stack pointer before the step-over's compound

    double percentageClock_;
    bool saveDebugFile_;
    int lapTimeTrigger_;
    wxString traceString_;
    wxString chipTraceString_;

    bool traceBack_;
    enum
    {
        traceBackSize_ = 256
    };
    wxString traceBackRing_[traceBackSize_];
    int traceBackIndex_;
    int traceBackCount_;
    wxCriticalSection traceBackCriticalSection_;

    wxString dirAssNewDir_;
    bool pseudoLoaded_;

    int profilerType_;
    int profilerCounter_;

private:
    wxMemoryDC dcLine, dcChar, dcAss;
    bool updatingTraceString_;

    wxBitmap *lineBmp[16];
    wxBitmap *assBmp;
    wxBitmap *profilerBmp;
    void addChip8BreakPoint();
    wxString cdp1802disassemble(Word* address, bool includeDetails, bool showOpcode, bool textAssembler, Word start, Word end);
    bool sepTraceValid(Word address, Byte n, SepConfiguration traceInfo);
    bool sepRegisterAndAddressValid(Word address, Byte n, SepConfiguration traceInfo);
    void storeByteAndAddress(Byte value, Word *address, Byte *byteValue);
    wxString getShortAddressOrLabel(Word address, bool textAssembler, Word start, Word end);
    wxString getLongAddressOrLabel(Word address, bool textAssembler, Word start, Word end);
    wxString getSubAddressOrLabel(Word address, bool textAssembler, Word start, Word end);
    wxString getLoadAddressOrLabel(Word address, Word start, Word end);
    wxString getReversedLoadAddressOrLabel(Word address, Word start, Word end);
    wxString getLoadAddress(Word address);
    wxString getCurrentAddresssLabel(Word address);
    wxString getHexByte(Word address, bool textAssembler);
    int assemblePseudo(wxString *buffer, Byte* b1, Byte* b2, Byte* b3, Byte* b4, Byte* b5);
    AssInput getAssInput(wxString buffer);
    int checkParameterPseudo(AssInput assInput, int64_t* pseudoCode);
    Byte getCardtranAddress(long address);
    int getByte(AssInput assInput, Byte* b2, bool allowX);
    int getSlot(AssInput assInput, Byte* b2);
    int getWord(AssInput assInput, Byte* b2, Byte* b3, bool allowX);
    int getWordPar2(AssInput assInput, Byte* b2, Byte* b3, bool allowX);
    int getRegisterNumber(AssInput assInput, long* registerNumber, Byte* b4, bool allowX);
    int translateChipParameter(wxString buffer, long* registerNumber, int* type);
    void assemble1802Line(wxString& debugIn, Byte& b1, Byte& b2, Byte& b3, Byte& b4, Byte& b5, Byte& b6, Byte& b7, int& count, Byte& typeOpcode, Byte& typeOperand1, Byte& typeOperand2, Byte& typeOperand3, Byte& typeOperand4, Byte& typeOperand5);

    Word chip8BreakPoints_[64];
    bool chip8BreakPointsSelected_[64];
    int numberOfChip8BreakPoints_;

    Word lastR_[16];
    Word lastI_;
    Word lastPC_;
    Byte lastD_;
    Byte lastP_;
    Byte lastX;
    Byte lastT_;
    Byte lastB_;
    Byte lastDf_;
    Byte lastQ_;
    Byte lastIe_;
    Byte lastCie_;
    Byte lastCh_;
    Byte lastCounter_;
    Byte lastEf1_;
    Byte lastEf2_;
    Byte lastEf3_;
    Byte lastEf4_;
    Word lastOut_[8];
    Byte lastIn_[8];

    long debugAddress_;
    bool protectedMode_;
    wxString debugDir_;

    wxBitmap pauseOnBitmap;
    wxBitmap pauseOffBitmap;
    wxString swName_;

    bool spinning_;

    wxString pseudoType_;

    bool dataViewDump;
    bool dataViewProfiler;
    
    int selectedInstructionTrap_;
    int selectedChip8BreakPoint_;
    int selectedmemoryTrap_;

    int uncheckButton_;
    int checkedButton_;
    wxImageList *imageList_;

    wxFile dirAssLogFile_;
    bool dirAssLog_;
    bool writingToLog_;
    int lastLogValue_;

    Word dirAssStart_;
    Word dirAssEnd_;
    Word dirAssAddress_;
    int    workingRange_;
    int    shownRange_;
    int    lastRange_;

    wxString dirAssConfigFile_;
    wxString dirAssConfigFileDir_;

    wxString lastAssError_;

    Word branchAddressTable[65536];
    bool branchAddressTableCorrection[65536];
    
    int disassemblePass_;
    bool disassembleAgain_;
    
    LabelInfo labelInfo_[65536];

    int numberOfDebugLines_;
    int debuggerFontPointSize_;
    int lineSpace_;
    int charWidth_;
    int charBaselineOffset_;
    int assWidth_;
    int profilerWidth_;
    
    wxTextFile inFile;
    wxTextFile outputTextFile;
    
    size_t psuedoNumber_;
    vector<PseudoCodeDetails> pseudoCodeDetails_;

    size_t singleByteCommandNumber_;
    vector<Byte> singleByteCommand_;

    size_t hideTraceCommandNumber_;     // opcodes flagged "hide_trace" in the .syntax file
    vector<Byte> hideTraceCommand_;     //  -> their internal bytecode trace is hidden

    size_t trippleByteCommandNumber_;
    vector<Byte> trippleByteCommand_;

    size_t quadrupleByteCommandNumber_;
    vector<Byte> quadrupleByteCommand_;

    size_t quintupleByteCommandNumber_;
    vector<Byte> quintupleByteCommand_;

    size_t jumpCommandNumber_;
    vector<Byte> jumpCommand_;
    vector<Word> jumpMask_;
    vector<Word> jumpOffset_;
    
    size_t branchCommandNumber_;
    vector<Byte> branchCommand_;
    vector<Byte> branchMask_;

    size_t decimalBranchCommandNumber_;
    vector<Byte> decimalBranchCommand_;    
    
    wxString commandSyntaxFile_;
    DECLARE_EVENT_TABLE()
};

#endif  // DEBUG_H


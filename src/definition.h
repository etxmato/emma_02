
#ifndef DEFINITION_H
#define DEFINITION_H

// Minimum width/height for a wxBitmap or wxImage allocation. wx asserts on a
// zero or negative size (and DebugBitmapView/wxImage indexing assumes a real
// buffer), while the video sizes are derived from XML configuration and window
// geometry and can reach 0 with a malformed config or a degenerate window.
// Wrap only the allocation; the logical videoWidth_/offsetX_ values and all
// drawing arithmetic stay as they are (todo 7.7).
inline int minSize(int value) { return value < 1 ? 1 : value; }

#define MAXROM 6
#define VIDEOXMLMAX 15

// CPU/RAM startup fill modes (moved here from main.h so machine.h can use
// the defaults in its constructor).
#define STARTUP_ZEROED 0
#define STARTUP_RANDOM 1
#define STARTUP_DYNAMIC 2

#define STATUSBAR_NONE 0
#define STATUSBAR_COMX 1
#define STATUSBAR_DIAG 2
#define STATUSBAR_CIDELSA 3
#define STATUSBAR_VIP2 4

#define MATRIX_CTRL_KEY 0
#define MATRIX_SHIFT_KEY 1
#define MATRIX_CAPS_KEY 2
#define MATRIX_ESC_KEY 3
#define LAST_MATRIX_EF_KEY 4

#define MATRIX_TEXT_RETURN_KEY 0
#define MATRIX_TEXT_END_KEY 1
#define MATRIX_TEXT_HOME_KEY 2
#define MATRIX_TEXT_DOWN_KEY 3
#define MATRIX_TEXT_LEFT_KEY 4
#define MATRIX_TEXT_RIGHT_KEY 5
#define MATRIX_TEXT_UP_KEY 6
#define MATRIX_TEXT_ESC_KEY 7
#define MATRIX_TEXT_BACK_KEY 8
#define MATRIX_TEXT_PAUSE_KEY 9
#define MATRIX_TEXT_MENU_KEY 10
#define MATRIX_TEXT_TAB_KEY 11
#define MATRIX_TEXT_NUMPAD_ENTER_KEY 12
#define MATRIX_TEXT_F1_KEY 13
#define MATRIX_TEXT_F2_KEY 14
#define MATRIX_TEXT_F3_KEY 15
#define MATRIX_TEXT_F4_KEY 16
#define MATRIX_TEXT_F5_KEY 17
#define MATRIX_TEXT_F6_KEY 18
#define MATRIX_TEXT_F7_KEY 19
#define MATRIX_TEXT_F8_KEY 20
#define MATRIX_TEXT_F9_KEY 21
#define MATRIX_TEXT_F10_KEY 22
#define MATRIX_TEXT_F11_KEY 23
#define MATRIX_TEXT_F12_KEY 24
#define MATRIX_TEXT_CTRL_F1_KEY 25
#define MATRIX_TEXT_CTRL_F2_KEY 26
#define MATRIX_TEXT_DEL_KEY 27
#define LAST_MATRIX_TEXT_KEY 28

#define TAPE_FORMAT_AUTO 0
#define TAPE_FORMAT_PM 1
#define TAPE_FORMAT_56 2
#define TAPE_FORMAT_CV 3

#define MAX_BITKEYPADS 7
#define MAX_LATCHKEYPADS 3

#define TAPE_MODE_PROGRAM 0x10
#define TAPE_MODE_DIRECT 0x20
#define TAPE_MODE_WRITE 0x40

#define INP_MODE_NONE 0
#define INP_MODE_KEYPAD 1
#define INP_MODE_TAPE_PROGRAM 2
#define INP_MODE_TAPE_DIRECT 3
#define INP_MODE_TAPE_RUN 4
#define INP_MODE_KEY_DIRECT 5

#define FRED_TAPE_FORMAT_AUTO 0
#define FRED_TAPE_FORMAT_PM 1
#define FRED_TAPE_FORMAT_56 2

#define MAX_NIBBLE_LEDS 2
#define MAX_BIT_LEDS 24
#define MAX_DATA_TIL 2
#define MAX_ADDRESS_TIL 4
#define MAX_MULTI_TIL 22
#define MAX_THUMB_VALUE 2

#define AD_CONVERTOR_PRINT 1
#define AD_CONVERTOR_TEMP 2
#define AD_CONVERTOR_SELECT 3

#define RESETSTATE 0
#define BASICSTATE 1
#define RUNSTATE 2
#define BASICSTATECW 3
#define UTSTATE 4
#define LAST_COMMAND_STATE 5

#define COMMAND_C 3

#define KEY_UP 0
#define KEY_LEFT 1
#define KEY_RIGHT 2
#define KEY_DOWN 3
#define KEY_FIRE 4
#define KEY_COIN 5

#define BOOTSTRAPREAD 0
#define BOOTSTRAPOUT 1
#define BOOTSTRAPIN 2
#define BOOTSTRAPIO 3
#define BOOTSTRAPRUN 4
#define BOOTSTRAPNONE 5
#define BOOTSTRAPTIMER 6
#define BOOTSTRAPTIMER_ONIN 7
#define BOOTSTRAPQ 8

#define LOAD 0
#define RESET 1
#define PAUSE 2
#define RUN 3
#define UNDEFINDEDMODE 5

#define PANEL_MAIN 0
#define POS_TYPE_GRID 0
#define POS_TYPE_RELATIVE 1
#define POS_TYPE_REAL 2

#define IN_BUTTON_PUSH false
#define IN_BUTTON_SWITCH true

#define TMS_GRAPHICS_I 0
#define TMS_GRAPHICS_II 1
#define TMS_MULTICOLOR 2
#define TMS_TEXT 4

#define VIS_INT_ENABLE 0
#define VIS_INT_REQUEST 1
#define VIS_COLOR_LATCH 2
#define VIS_R3 3
#define VIS_R4 4
#define VIS_R5_1 5
#define VIS_R6 6
#define VIS_R7 7
#define VIS_R5_0 8
#define VIS_REGISTER 9
#define VIS_DATA 10
#define VIS_NUMBER_OF_REGISTERS 11

#define SCN2672_R0 0
#define SCN2672_R1 1
#define SCN2672_R2 2
#define SCN2672_R3 3
#define SCN2672_R4 4
#define SCN2672_R5 5
#define SCN2672_R6 6
#define SCN2672_R7 7
#define SCN2672_R8 8
#define SCN2672_R9 9
#define SCN2672_R10 10
#define SCN2672_INITIALIZATION_REGISTER 11
#define SCN2672_COMMAND 12
#define SCN2672_SCREEN_START 13
#define SCN2672_CURSOR 14
#define SCN2672_POINTER 15
#define SCN2672_DATA 16
#define SCN2672_INTERRUPT 17
#define SCN2672_STATUS 18
#define SCN2672_SCANLINES 19
#define SCN2672_CHAR_WIDTH 20
#define SCN2672_EQUALIZING_CONSTANT 21
#define SCN2672_HORIZONTAL_SYNC_WIDTH 22
#define SCN2672_HORIZONTAL_BACK_PORCH 23
#define SCN2672_VERTICAL_FRONT_PORCH 24
#define SCN2672_VERTICAL_BACK_PORCH 25
#define SCN2672_SCREEN_ROWS 26
#define SCN2672_CHAR_PER_ROW 27
#define SCN2672_FIRST_CURSOR_LINE 28
#define SCN2672_LAST_CURSOR_LINE 29
#define SCN2672_UNDERLINE_LINE 30
#define SCN2672_DISPLAY_BUFFER_START 31
#define SCN2672_DISPLAY_BUFFER_END 32
#define SCN2672_SPLIT_SCREEN_INT_ROW 33
#define SCN2672_NUMBER_OF_REGISTERS 34

#define SCN2672_SEL_INTERLACE 0
#define SCN2672_SEL_CURSOR_BLINK_RATE 1
#define SCN2672_SEL_CURSOR_BLINK 2
#define SCN2672_SEL_CHAR_BLINK_RATE 3
#define SCN2672_NUMBER_OF_SELECTORS 4

#define CRT8002_ATTRIBUTE 0
#define CRT8002_ATTRIBUTE_SCREEN1 1
#define CRT8002_REVERSE 2
#define CRT8002_BLINK 3
#define CRT8002_GRAPHIC_MS0 4
#define CRT8002_GRAPHIC_MS1 5
#define CRT8002_UNDERLINE 6
#define CRT8002_STRIKE_THRU 7
#define CRT8002_BLANK 8
#define CRT8002_UNDERLINE_LINE1 9
#define CRT8002_UNDERLINE_LINE2 10
#define CRT8002_STRIKE_THRU_LINE1 11
#define CRT8002_STRIKE_THRU_LINE2 12
#define CRT8002_NUMBER_OF_REGISTERS 13

#define MC6845_R0 0
#define MC6845_R1 1
#define MC6845_R2 2
#define MC6845_R3 3
#define MC6845_R4 4
#define MC6845_R5 5
#define MC6845_R6 6
#define MC6845_R7 7
#define MC6845_R8 8
#define MC6845_R9 9
#define MC6845_R10 10
#define MC6845_R11 11
#define MC6845_R12_13 12
#define MC6845_R14_15 13
#define MC6845_ADDRESS 14
#define MC6845_DATA 15
#define MC6845_NUMBER_OF_REGISTERS 16

#define MC6847_VIDEO_MODE 0
#define MC6847_VIDEO_INV 1
#define MC6847_VIDEO_EXT 2
#define MC6847_VIDEO_CSS 3
#define MC6847_VIDEO_AS 4
#define MC6847_VIDEO_AG 5
#define MC6847_VIDEO_GM 6
#define MC6847_NUMBER_OF_REGISTERS 7

#define HD44780_COMMAND 0
#define HD44780_DATA 1
#define HD44780_ADDRESS 2
#define HD44780_BUSYFLAG 3
#define HD44780_NUMBER_OF_REGISTERS 4

#define PIXIE_DISABLE 0
#define PIXIE_ENABLE 1
#define PIXIE_NUMBER_OF_REGISTERS 2

#define COIN_VIDEO_ENABLE 0
#define COIN_VIDEO_NUMBER_OF_REGISTERS 1

#define CDP1862_COLOR_RAM 0
#define CDP1862_BACKGROUND 1
#define CDP1862_NUMBER_OF_REGISTERS 2

#define CDP1864_DISABLE 0
#define CDP1864_ENABLE 1
#define CDP1864_NUMBER_OF_RADIOBUTTONS 2

#define CDP1864_COLOR_RAM 0
#define CDP1864_TONE_LATCH 1
#define CDP1864_COLOR_TONE_LATCH 2
#define CDP1864_BACKGROUND 3
#define CDP1864_NUMBER_OF_REGISTERS 4

#define FRED_VIDEO_DISABLE 0
#define FRED_VIDEO_ENABLE 1
#define FRED_VIDEO_NUMBER_OF_RADIOBUTTONS 2

#define FRED_VIDEO_TYPE 0
#define FRED_VIDEO_NUMBER_OF_REGISTERS 1

#define VIP2K_VIDEO_DISABLE 0
#define VIP2K_VIDEO_ENABLE 1
#define VIP2K_VIDEO_NUMBER_OF_REGISTERS 2

#define ST4_VIDEO_DISABLE 0
#define ST4_VIDEO_ENABLE 1
#define ST4_VIDEO_DMA_ENABLE 2
#define ST4_VIDEO_NUMBER_OF_RADIOBUTTONS 3

#define ST4_VIDEO_BACKGROUND 0
#define ST4_VIDEO_MODE 1
#define ST4_VIDEO_NUMBER_OF_REGISTERS 2

#define ST4_VIDEO_WHITE_FOREGROUND 0
#define ST4_VIDEO_STANDARD 1
#define ST4_VIDEO_NUMBER_OF_SELECTORS 2

#define TMS9918_R0 0
#define TMS9918_R1 1
#define TMS9918_R2 2
#define TMS9918_R3 3
#define TMS9918_R4 4
#define TMS9918_R5 5
#define TMS9918_R6 6
#define TMS9918_R7 7
#define TMS9918_STATUS 8
#define TMS9918_FIFTH_SPRITE 9
#define TMS9918_DISPLAY_MODE 10
#define TMS9918_REGISTER 11
#define TMS9918_DATA 12
#define TMS9918_READ_ADDRESS 13
#define TMS9918_WRITE_ADDRESS 14
#define TMS9918_NUMBER_OF_REGISTERS 15

#define TMS9918_DISPLAY_MODE_SELECTOR 0
#define TMS9918_MEMORY_SIZE_LARGE 1
#define TMS9918_DISPLAY_ENABLE 2
#define TMS9918_INTERRUPT_ENABLE 3
#define TMS9918_SPRITE_SIZE 4
#define TMS9918_NUMBER_OF_SELECTORS 5

#define I8275_COMMAND 0
#define I8275_WRITE_PARAMETER 1
#define I8275_READ_PARAMETER 2
#define I8275_STATUS 3
#define I8275_CHAR_ROW 4
#define I8275_VERTICAL_RETRACE 5
#define I8275_ROWS_FRAME 6
#define I8275_UNDERLINE 7
#define I8275_LINES_ROW 8
#define I8275_CURSOR_FORMAT 9
#define I8275_HORIZONTAL_RETRACE 10
#define I8275_BURST_SPACE_CODE 11
#define I8275_DMA_CYCLES_BURST 12
#define I8275_CURSOR_CHAR 13
#define I8275_CURSOR_ROW 14
#define I8275_NUMBER_OF_REGISTERS 15

#define I8275_PARAMETER_S 0
#define I8275_PARAMETER_M 1
#define I8275_PARAMETER_F 2
#define I8275_PARAMETER_CC 3
#define I8275_DISPLAY 4
#define I8275_INTERRUPT 5
#define I8275_NUMBER_OF_SELECTORS 6

#define CT2425_GATES_AND_LEDS 0
#define CT2425_GATES 1
#define CT2425_LEDS 2
#define CT2425_VALIDATOR 3
#define CT2425_CONTROL 4
#define CT2425_SENSORS 5
#define CT2425_COINS 6
#define CT2425_UPPER_ESCROW 7
#define CT2425_LOWER_ESCROW 8
#define CT2425_NUMBER_OF_REGISTERS 9

#define CT2425_GATE1 0
#define CT2425_GATE2 1
#define CT2425_GATE3 2
#define CT2425_GATE4 3
#define CT2425_GATE5 4
#define CT2425_GATE6 5
#define CT2425_SENSOR1 6
#define CT2425_SENSOR2 7
#define CT2425_SENSOR3 8
#define CT2425_SENSOR4 9
#define CT2425_SENSOR5 10
#define CT2425_SPM 11
#define CT2425_LAST_COIN 12
#define CT2425_NUMBER_OF_SELECTORS 13

#define XML_SETTING 0
#define MANUAL_SETTING 1

#define NO_TREG_TRACE true

enum
{
    SHOW_ADDRESS_TRACE,
    DO_NOT_SHOW_ADDRESS_TRACE,
    DO_NOT_SHOW_ANY_TRACE,
};

enum
{
    UNDEFINED,
    RAM,
    RAM_MAP1,
    RAM_MAP2,
    RAM_MAP3,
    RAM_MAP4,
    RAM_MAP5,
    RAM_MAP6,
    RAM_MAP7,
    ROM,
    ROM_MAP1,
    ROM_MAP2,
    ROM_MAP3,
    ROM_MAP4,
    ROM_MAP5,
    ROM_MAP6,
    ROM_MAP7,
    NVRAM,
    NVRAM_MAP1,
    NVRAM_MAP2,
    NVRAM_MAP3,
    NVRAM_MAP4,
    NVRAM_MAP5,
    NVRAM_MAP6,
    NVRAM_MAP7,
    RAMROM,
    PAGER,
    PARTRAM,
    CRAM1870,
    PRAM1870,
    MC6845RAM,
    MC6845REGISTERS,
    EMSMEMORY,
    MC6847RAM,
    CARTRIDGEROM,
    MAPPEDRAM,
    COLOURRAM,
    VP570RAM,
    DIAGROM,
    MAPPEDROM,
    TESTCARTRIDGEROM,
    MCRMEM,
    CPURAM,
    UART1_82C51,
    UART2_82C51,
    NOCHANGE,
    SLOTMEM,
    SN76430NRAM,
    COLOURRAM1864,
    COLOURRAMST4,
    SCN2672_RAM,
    SCN2672_REGISTERS,
};

enum
{
    LOADLED,
    RESETLED,
    PAUSELED,
    RUNLED,
    SC0LED,
    SC1LED,
    WAITLED,
    CLEARLED,
    DMALED,
    INTERRUPTLED,
    DISKLED,
    MRDLED,
    MWRLED,
    IDLELED,
    MAX_CPU_STATE_LEDS
};

enum
{
    PIXIE_IN_OUT,
    PIXIE_IN_IN,
    PIXIE_OUT_OUT,
    PIXIE_DOUBLE
};

enum
{
    BUTTON_FUNC_IN,
    BUTTON_FUNC_RUN,
    BUTTON_FUNC_MP,
    BUTTON_FUNC_RUN0,
    BUTTON_FUNC_LOAD,
    BUTTON_FUNC_LOAD_SYS00,
    BUTTON_FUNC_PAUSE,
    BUTTON_FUNC_STEP,
    BUTTON_FUNC_RESET,
    BUTTON_FUNC_SUPER_MONITOR,
    BUTTON_FUNC_SUPER_MP,
    BUTTON_FUNC_STOP,
    BUTTON_FUNC_READ,
    BUTTON_FUNC_NANO_MONITOR,
    BUTTON_FUNC_CARDSWITCH,
    BUTTON_FUNC_POWER,
    BUTTON_FUNC_WAIT,
    BUTTON_FUNC_STOP_SYS00,
    BUTTON_FUNC_CLEAR,
    BUTTON_FUNC_CLEAR_RUN,
    BUTTON_FUNC_CLEAR_RESET,
    BUTTON_FUNC_CLEAR_SYS00,
    BUTTON_FUNC_ST_SYS00,
    BUTTON_FUNC_RS_SYS00,
    // System 00 manual test/programming panel (MN, R-Select, Bus-Select, 0-7 switches,
    // R1/R0 byte select, and the WIN/WP/WR/WM write push buttons). Gated behind MN.
    BUTTON_FUNC_MN,
    BUTTON_FUNC_REG_SEL,
    BUTTON_FUNC_BUS_SEL,
    BUTTON_FUNC_BIT_SYS00,
    BUTTON_FUNC_R1_SYS00,
    BUTTON_FUNC_R0_SYS00,
    BUTTON_FUNC_WIN_SYS00,
    BUTTON_FUNC_WP_SYS00,
    BUTTON_FUNC_WR_SYS00,
    BUTTON_FUNC_WM_SYS00,
    BUTTON_FUNC_RPT_SYS00,
    BUTTON_FUNC_CM_SYS00,
    BUTTON_FUNC_PX_SYS00,
    BUTTON_FUNC_NVRAM_DISABLE,
    BUTTON_FUNC_IN_INTERRUPT,
    BUTTON_FUNC_IN_SWITCH,

    BUTTON_FUNC_CARD,
    BUTTON_FUNC_DIPMP,
    BUTTON_FUNC_EMS,
    BUTTON_FUNC_TMC_AD,
    BUTTON_FUNC_BIT,
    BUTTON_FUNC_BIT_INP,
    BUTTON_FUNC_EF_SWITCH,
    BUTTON_FUNC_VELF,
    BUTTON_FUNC_HEX,
    BUTTON_FUNC_COIN,
    BUTTON_FUNC_CT2425,
    BUTTON_FUNC_EF,
    BUTTON_FUNC_THUMB_MINUS,
    BUTTON_FUNC_THUMB_PLUS,
    BUTTON_FUNC_F_S_CLOCK,
    BUTTON_FUNC_DATA_IO,
    BUTTON_FUNC_AM,
    LED_FUNC_POWER,
    LED_FUNC_STOP,
    LED_FUNC_READY,
    LED_FUNC_ERROR,
    LED_FUNC_Q,
    LED_FUNC_RESET,
    LED_FUNC_PAUSE,
    LED_FUNC_RUN,
    LED_FUNC_LOAD,
    LED_FUNC_BIT,
    LED_FUNC_BIT_OUT,
    LED_FUNC_SWITCH,
    LED_FUNC_BUTTON,
    LED_FUNC_ADDRESS,
    LED_FUNC_NIBBLE,
    LED_FUNC_FETCH,
    LED_FUNC_EXECUTE,
    LED_FUNC_WAIT,
    LED_FUNC_CLEAR,
    LED_FUNC_IDLE,
    LED_FUNC_DMA,
    LED_FUNC_INTERRUPT,
    LED_FUNC_DISK,
    LED_FUNC_MRD,
    LED_FUNC_MWR,
    LED_FUNC_CPUSTATE,
    LED_FUNC_MATH,
    LED_FUNC_MN,                // MN (Manual operations) light — on when MN enabled
    LED_FUNC_NB,                // System 00 NB (ready for next byte) light
    TIL_DATA,
    TIL_FUNC_OUT,
    TIL_ADDRESS,
    TIL_MULTI,
    LCD_FUNC_OUT,
    LCD_TEXT_FUNC_BIT_OUT,
};

enum
{
    SWITCH_BUTTON_VERTICAL,
    SWITCH_BUTTON_HORIZONTAL,
    ELF2K_POWER_BUTTON,
    DIP_SWITCH_BUTTON,
    SWITCH_BUTTON_VERTICAL_RED,
    SWITCH_BUTTON_VERTICAL_GREEN,
    SWITCH_BUTTON_ORANGE,
    SWITCH_BUTTON_SQUARE_GREEN,
    SWITCH_BUTTON_YELLOW,
    SWITCH_BUTTON_BLUE,
    SWITCH_BUTTON_VERTICAL_PIO, // Last switch button - all switch buttons need to be defined before this
    PUSH_SWITCH_BUTTON,
    PUSH_BUTTON,                // First push button - only push button can be defined after this
    PUSH_BUTTON_SMALL,
    PUSH_BUTTON_RECTANGLE,
    PUSH_BUTTON_RED,
    PUSH_BUTTON_ORANGE,
    PUSH_BUTTON_GREEN,
    PUSH_BUTTON_YELLOW,
    PUSH_BUTTON_BLUE,
    PUSH_BUTTON_PIO,
    PUSH_BUTTON_RECTANGLE_SMALL,
    PUSH_BUTTON_ROUND_BLACK,
    PUSH_BUTTON_ROUND_RED,
    PUSH_BUTTON_ROUND_RED_LARGE,
    PUSH_BUTTON_ROUND_GREEN_LARGE,
    PUSH_BUTTON_FLEX,
    ELF2K_LOAD_BUTTON,
    ELF2K_MP_BUTTON,
    ELF2K_RUN_BUTTON,
    ELF2K_IN_BUTTON,
    THUMB_MINUS_BUTTON,
    THUMB_PLUS_BUTTON,
    ROT_SWITCH_BUTTON,          // Rotating button with multiple positions
    ADI_SPINCTRL,
    ADI_VOLT_SPINCTRL,
    ADS_SPINCTRL,
    ADS_VOLT_SPINCTRL,
    CPU_SLIDER,
    THUMB_TEXT,
    PANEL_TEXT,
    PANEL_BIT_TEXT,
    PANEL_PNG,
    PANEL_RECTANGLE,
    PANEL_LINE,
    LED_SMALL_RED,
    LED_REAL_RED,
    LED_REAL_GREEN,
    LED_REAL_ORANGE,
    LED_LARGE_RED,
    LED_LARGE_GREEN,
    LED_LARGE_ORANGE,
    LED_LARGE_COLOR,
    LED_SMALL_RED_DISABLE,
    TIL_311,
    TIL_313,
    TIL_313_ITALIC,
    LCD_CD4056,
    TIL_LCD,
    TIL_LCD_DOT,
    TIL_MAN2815
};

enum
{
    FULL_TIL_313,
    FULL_TIL_313_ITALIC,
};

enum
{
    RUN_TYPE_DEFAULT,
    RUN_TYPE_BOOT,
    RUN_TYPE_RESET,
    RUN_TYPE_MONITOR,
    RUN_TYPE_SWITCH,
    RUN_TYPE_VELF,
    RUN_TYPE_UC1800,
    RUN_TYPE_MICROTUTOR,
};

enum
{
    STEP_TYPE_DEFAULT,
    STEP_TYPE_COSMICOS,
    STEP_TYPE_SWITCH_PUSH,
};

enum
{
    RESET_TYPE_DEFAULT,
    RESET_TYPE_FULL,
};

enum
{
    POWER_TYPE_DEFAULT,
    POWER_TYPE_KEEP,
};


enum
{
    HW_TAPE_STATE_OFF,
    HW_TAPE_STATE_PLAY,
    HW_TAPE_STATE_FF,
    HW_TAPE_STATE_REC,
    HW_TAPE_STATE_RW,
};

enum
{
    WRITE_ADDRESS_DEBUG,
    READ_ADDRESS_DEBUG,
};

enum
{
    FLIPFLOP_NONE,
    FLIPFLOP_IOGROUP,
    FLIPFLOP_VIS_MODE,
    FLIPFLOP_RS232_CTS,
    FLIPFLOP_VIS_PCB,
};

enum
{
    COL_V1870_MAIN =56,
    COL_MC6845_FORE =64,
    COL_MC6845_BACK,
    COL_VT_FORE,
    COL_VT_BACK,
    COL_VT_HIGH,
    COL_CDP1862_WHITE,
    COL_CDP1862_RED,
    COL_CDP1862_BLUE,
    COL_CDP1862_MAGENTA,
    COL_CDP1862_GREEN,
    COL_CDP1862_YELLOW,
    COL_CDP1862_CYAN,
    COL_CDP1862_BLACK,
    COL_CDP1862_BACK_BLUE,
    COL_CDP1862_BACK_BLACK,
    COL_CDP1862_BACK_GREEN,
    COL_CDP1862_BACK_RED,
    COL_PIXIE_FORE,
    COL_PIXIE_BACK,
    COL_PIXIE_VISICOM_COL1,
    COL_PIXIE_VISICOM_COL2,
    COL_PIXIE_VISICOM_COL3,
    COL_CDP1864_WHITE,
    COL_CDP1864_RED,
    COL_CDP1864_BLUE,
    COL_CDP1864_MAGENTA,
    COL_CDP1864_GREEN,
    COL_CDP1864_YELLOW,
    COL_CDP1864_CYAN,
    COL_CDP1864_BLACK,
    COL_CDP1864_BACK_BLUE,
    COL_CDP1864_BACK_BLACK,
    COL_CDP1864_BACK_GREEN,
    COL_CDP1864_BACK_RED,
    COL_I8275_FORE,
    COL_I8275_BACK,
    COL_I8275_HIGH,
    COL_MC6847_TEXT_BLACK,
    COL_MC6847_TEXT_GREEN,
    COL_MC6847_TEXT_ORANGE,
    COL_MC6847_GRAPH_GREEN,
    COL_MC6847_GRAPH_YELLOW,
    COL_MC6847_GRAPH_BLUE,
    COL_MC6847_GRAPH_RED,
    COL_MC6847_GRAPH_BUFF,
    COL_MC6847_GRAPH_CYAN,
    COL_MC6847_GRAPH_MAGENTA,
    COL_MC6847_GRAPH_ORANGE,
    COL_TMS_TRANSPARANT,
    COL_TMS_BLACK,
    COL_TMS_MEDIUM_GREEN,
    COL_TMS_LIGHT_GREEN,
    COL_TMS_DARK_BLUE,
    COL_TMS_LIGHT_BLUE,
    COL_TMS_DARK_RED,
    COL_TMS_AQUA_BLUE,
    COL_TMS_MEDIUM_RED,
    COL_TMS_LIGHT_RED,
    COL_TMS_DARK_YELLOW,
    COL_TMS_LIGHT_YELLOW,
    COL_TMS_DARK_GREEN,
    COL_TMS_PURPLE,
    COL_TMS_GRAY,
    COL_TMS_WHITE,
    COL_SN76430N_WHITE,
    COL_SN76430N_YELLOW,
    COL_SN76430N_GREEN,
    COL_SN76430N_RED,
    COL_SN76430N_BLACK,
    COL_ST4_BLACK,
    COL_ST4_RED,
    COL_ST4_BLUE,
    COL_ST4_MAGENTA,
    COL_ST4_GREEN,
    COL_ST4_YELLOW,
    COL_ST4_CYAN,
    COL_ST4_WHITE,
    COL_ST4_BACK_BLACK,
    COL_ST4_BACK_RED,
    COL_ST4_BACK_BLUE,
    COL_ST4_BACK_MAGENTA,
    COL_ST4_BACK_GREEN,
    COL_ST4_BACK_YELLOW,
    COL_ST4_BACK_CYAN,
    COL_ST4_BACK_WHITE,
    COL_SCN2672_FORE,
    COL_SCN2672_BACK,
    COL_HD44780_FORE,
    COL_HD44780_BACK,
    COL_MAX
};

enum
{
    PIXIE_COLOR_DEFAULT,
    PIXIE_COLOR_ETI_1862,
    PIXIE_COLOR_ETI_1864,
    PIXIE_COLOR_VIP_1862,
    PIXIE_COLOR_VIP_1864,
    PIXIE_COLOR_VICTORY_1862,
    PIXIE_COLOR_VICTORY_1864,
    PIXIE_COLOR_STUDIOIV,
    PIXIE_COLOR_TMC2000_1862,
    PIXIE_COLOR_TMC2000_1864,
    PIXIE_COLOR_VISICOM,
};

enum
{
    BAR_LED_RUN,
    BAR_LED_Q,
    BAR_LED_TAPE,
};

enum
{
    CART_NONE,
    CART_BIN,
    CART_ST2,
    CART_CH8,
};

enum
{
    // Terminal I/O
    VIDEO_TERMINAL_EF = 1,
    VIDEO_TERMINAL_EF_INTERRUPT,
    VIDEO_TERMINAL_OUT,
    VIDEO_TERMINAL_Q_OUT,
    VIDEO_TERMINAL_CYCLE,
    
    VT_UART1854_LOAD_CONTROL_OUT,
    VT_UART1854_LOAD_TRANSMITTER_OUT,
    VT_UART1854_READ_RECEIVER_IN,
    VT_UART1854_READ_STATUS_IN,

    UART16450_CONTROL_OUT,
    UART16450_WRITE_REGISTER_OUT,
    UART16450_READ_REGISTER_IN,
    UART16450_READ_STATUS_IN,
    
    EXTERNAL_VIDEO_TERMINAL_EF,
    EXTERNAL_VIDEO_TERMINAL_EF_INTERRUPT,
    EXTERNAL_VIDEO_TERMINAL_OUT,
    EXTERNAL_VIDEO_TERMINAL_CYCLE,
    
    EXTERNAL_VT_UART1854_LOAD_CONTROL_OUT,
    EXTERNAL_VT_UART1854_LOAD_TRANSMITTER_OUT,
    EXTERNAL_VT_UART1854_READ_RECEIVER_IN,
    EXTERNAL_VT_UART1854_READ_STATUS_IN,
    
    EXTERNAL_UART16450_CONTROL_OUT,
    EXTERNAL_UART16450_WRITE_REGISTER_OUT,
    EXTERNAL_UART16450_READ_REGISTER_IN,
    EXTERNAL_UART16450_READ_STATUS_IN,
    
    // UART I/O
    UART1854_LOAD_CONTROL_OUT,
    UART1854_LOAD_TRANSMITTER_OUT,
    UART1854_READ_RECEIVER_IN,
    UART1854_READ_STATUS_IN,
    UART1854_EF_INTERRUPT,
    UART1854_EF,
    UART1854_CYCLE,

    SCN2671_CYCLE,

    // Display I/O
    
    CDP1861_IN_FRAME_EF,
    CDP1861_DISABLE_OUT,
    CDP1861_ENABLE_IN,
    CDP1861_CYCLE,
    
    CDP1862_BACKGROUND_OUT,
    CDP1862_COLORRAM_OUT,
    CDP1862_CYCLE,
    
    CDP1864_TONE_LATCH_OUT,
    CDP1864_BACKGROUND_OUT,
    CDP1864_COLORRAM_OUT,
    CDP1864_DISABLE_IN,
    CDP1864_ENABLE_IN,
    CDP1864_CYCLE,
    
    VIS1870_EF,
    VIS1870_INT_RESET,
    VIS1870_OUT2,
    VIS1870_OUT3,
    VIS1870_OUT4,
    VIS1870_OUT5,
    VIS1870_OUT6,
    VIS1870_OUT7,
    VIS1870_CYCLE,
    
    VIS1870_TELMAC_DATA_OUT,
    VIS1870_TELMAC_REGISTER_OUT,
    VIS1870_BLINK_CYCLE,
    
    TMS_INTERRUPT_EF,
    TMS_REGISTER_PORT_OUT,
    TMS_DATA_PORT_OUT,
    TMS_CYCLE,
 
    SCN2672_CYCLE,
    SCN2672_BLINK_CYCLE,
    SCN2672_EF,

    MC6845_CYCLE,
    MC6845_BLINK_CYCLE,
    MC6845_EF,
    
    MC6847_OUT,
    MC6847_CYCLE,

    HD44780_CYCLE,
    HD44780_BLINK_CYCLE,
    HD44780_EF,
    HD44780_STATUS_IN,
    HD44780_DATA_IN,
    HD44780_COMMAND_OUT,
    HD44780_DATA_OUT,

    I8275_VERTICAL_EF,
    I8275_HORIZONTAL_EF,
    I8275_WRITE_COMMAND_OUT,
    I8275_WRITE_PARAMETER_OUT,
    I8275_READ_STATUS_IN,
    I8275_READ_PARAMETER_IN,
    I8275_CYCLE,
    
    STUDIOIV_VIDEO_OUT,
    STUDIOIV_VIDEO_DMA_ENABLE_OUT,
    STUDIOIV_VIDEO_CYCLE,
    
    VIP2K_VIDEO_DISABLE_OUT,
    VIP2K_VIDEO_ENABLE_IN,
    VIP2K_VIDEO_CYCLE,
    
    FRED_VIDEO_TYPE_OUT,
    FRED_VIDEO_CYCLE,
    
    COIN_VIDEO_ENABLE_OUT,
    COIN_VIDEO_CYCLE,
    
    SN76430N_CYCLE,
    
    // HEX & Led Display I/O
    HEX_DISPLAY_OUT,
    HEX_KEY_IN,
    HEX_KEY_EF,

    SWITCHES_IN_DIRECT,

    HEX_DISPLAY_COSMICOS_OUT,

    MULTI_TIL_DISPLAY_EF,
    MULTI_TIL_DISPLAY_OUT,
    MULTI_TIL_DISPLAY_OUT_HIGH,
    MULTI_TIL_DISPLAY_DIGIT,
    MULTI_TIL_DISPLAY_IN,
    MULTI_TIL_DISPLAY_CYCLE,
    
    LED_CIDELSA_OUT,

    LED_CYCLE,
    
    // Keyboard I/O
    CDP1871_REPEAT_EF,
    CDP1871_EF,
    CDP1871_IN,
    CDP1871_CYCLE,

    ASCII_KEYBOARD_EF,
    ASCII_KEYBOARD_IN,
    
    PS2_KEYBOARD_EF,
    PS2_KEYBOARD_OUT,
    PS2_KEYBOARD_IN,
    PS2_KEYBOARD_CYCLE,
    
    PS2_GPIO_EF,
    PS2_GPIO_WRITE_CONTROL_OUT,
    PS2_GPIO_READ_DATA_IN,
    PS2_GPIO_CYCLE,
    
    ASCII_KEYBOARD_CYCLE,
    
    LATCH_KEYBOARD_EF,
    LATCH_KEYPAD_EF1, // This needs to follow LATCH_KEYBOARD_EF directly!
    LATCH_KEYPAD_EF2,

    LATCH_KEYBOARD_OUT,
    LATCH_KEYPAD_OUT1, // This needs to follow LATCH_KEYBOARD_OUT directly!
    LATCH_KEYPAD_OUT2,
    
    LATCH_KEYPAD_DOUBLE_OUT,
    LATCH_KEYPAD_CYCLE,

    MATRIX_KEYBOARD_OUT,
    MATRIX_KEYBOARD_IN,
    
    KEY_TAPE_FRED_EF,
    KEY_FRED_MODE_OUT,
    KEY_TAPE_FRED_READ_DATA_IN,
    KEY_FRED_CYCLE,

    KEY_FRED_COIN_ARCADE_EF,
    KEY_FRED_COIN_ARCADE_IN,
    
    CV_KEYPAD_DATA_READY_EF,
    CV_KEYPAD_READ_DATA_IN,
    
    ETI_KEYPAD_EF,
    ETI_KEYPAD_OUT,
    ETI_KEYPAD_IN,
    
    BIT_KEYPAD_IN_0,
    BIT_KEYPAD_IN_1,
    BIT_KEYPAD_IN_2,
    BIT_KEYPAD_IN_3,
    BIT_KEYPAD_IN_4,
    BIT_KEYPAD_IN_5,
    BIT_KEYPAD_IN_6,
    BIT_KEYPAD_CYCLE,
    
    // Disk I/O
    FDC1770_EF,
    FDC1770_SELECT_OUT,
    FDC1770_WRITE_OUT,
    FDC1770_READ_IN,
    FDC1770_INTRQ_IN,
    FDC_CYCLE,
    
    FDC1793_EF,
    FDC1793_SELECT_OUT,
    FDC1793_WRITE_OUT,
    FDC1793_READ_IN,
    
    IDE_SELECT_PORT_OUT,
    IDE_WRITE_PORT_OUT,
    IDE_READ_PORT_IN,
    IDE_READ_STATUS_IN,
    IDE_CYCLE,

    UPD765_EF,
    UPD765_DMA_CONTROL_OUT,
    UPD765_DMA_COUNT_OUT,
    UPD765_WRITE_COMMAND_OUT,
    UPD765_READ_COMMAND_IN,
    UPD765_READ_STATUS_IN,
    UPD765_CYCLE,
    
    // Sound I/O
    SOUND_SUPER_VP550_CYCLE,
    
    BIT_SOUND_OUT,
    
    CDP1863_TONE_LATCH_OUT,
    CDP1863_TONE_SWITCH_OUT1,
    CDP1863_TONE_SWITCH_OUT2,
    
    COIN_TONE_LATCH_OUT,
    COIN_TONE_SWITCH_OUT1,
    COIN_TONE_SWITCH_OUT2,
    
    AY_3_8912_REGISTER_ADDRESS_1,
    AY_3_8912_REGISTER_ADDRESS_2,
    AY_3_8912_DATA,

    // Printer I/O
    SERIAL_PRINTER_OUT,
    SERIAL_PRINTER_IN,
    
    PARALLEL_PRINTER_OUT,
    PARALLEL_PRINTER_IN,
    
    THERMAL_PRINTER_EF,
    THERMAL_PRINTER_OUT,
    THERMAL_PRINTER_IN,
    THERMAL_PRINTER_CYCLE,
    
    CENTRONICS_PRINTER_OUT,
    CENTRONICS_PRINTER_EF,

    BASIC_PRINTER_EF,
    BASIC_PRINTER_OUT,
    
    BASIC_Q_PRINTER_EF,

    // Memory I/O
    EMS_PAGE_SELECT_OUT,

    MEMORY_SLOT_OUT,
    
    NVRAM_MEMORY_PROTECT_IN,
    
    RTC_CYCLE,
    RTC_EF,
    RTC_SELECT_PORT_OUT,
    RTC_WRITE_PORT_OUT,
    RTC_READ_PORT_IN,

    // Tape I/O
    TAPE_EF,
    
    TAPE_RUNNING_EF,
    TAPE_ON_OFF_OUT,
    TAPE_MICRO_OUT,
    TAPE_Q_OUT,
    
    // KEY_TAPE_FRED_EF,
    TAPE_ERROR_FRED_EF,
    TAPE_CONTROL_FRED_EF,
    TAPE_MODE_FRED_OUT,
    TAPE_SOUND_FRED_OUT,
    // KEY_TAPE_FRED_READ_DATA_IN,
    
    TAPE_CV_DATA_READY_EF,
    TAPE_CV_BUFFER_EMPTY_EF,
    TAPE_CV_WRITE_DATA_OUT,
    TAPE_CV_READ_DATA_IN,

    // Pecom 64 network file server I/O
    PECOM_NET_EF,
    PECOM_NET_CYCLE,

    // MDU I/O
    MDU_X,
    MDU_Y,
    MDU_Z,
    MDU_EF,
    MDU_STATUS,
    MDU_CONTROL,
    MDU_CYCLE,

    // MM57109 I/O
    MM_INPUT,
    MM_OUTPUT,
    MM_EF,
    MM_CYCLE,

    // TIMER I/O
    TIMER_COUNTER_HIGH_A,
    TIMER_COUNTER_HIGH_B,
    TIMER_COUNTER_LOW_A,
    TIMER_COUNTER_LOW_B,
    TIMER_CONTROL_A,
    TIMER_CONTROL_B,
    TIMER_INTERRUPT,
    TIMER_EF,
    TIMER_CYCLE,

    // Other I/O
    UNDEFINED_EF1,
    UNDEFINED_EF2,
    UNDEFINED_EF3,
    UNDEFINED_EF4,
    
    EFSWITCH,
    
    BITSWITCH_INP,
    BITLED_OUT,
    BITTEXT_OUT,
    TIL_OUT,
    DATATIL_OUT,

    COMX_DIAGNOSTIC_BOARD_IN1,
    COMX_DIAGNOSTIC_BOARD_IN2,
    COMX_DIAGNOSTIC_BOARD_OUT,
    
    SUPERBOARD_EF,
    SUPERBOARD_UART_OUT,
    SUPERBOARD_UART_IN,
    SUPERBOARD_RESET_EF_IN,
    
    PORT_EXTENDER_SELECT_OUT,
    PORT_EXTENDER_WRITE_OUT,
    PORT_EXTENDER_IN,

    NETWORK_CYCLE,
    
    DIP_IN,
    
    DRAM_DMA_CYCLE,
    
    INTERRUPT_CLOCK_CYCLE,
    
    AD_CONVERTOR_OUT,
    AD_CONVERTOR_IN,
    
    NANO_MONITOR_EF,
    
    CDP1851_A_EF,
    CDP1851_B_EF,
    CDP1851_IRQ,
    CDP1851_WRITE_A_OUT,
    CDP1851_WRITE_B_OUT,
    CDP1851_READ_A_OUT,
    CDP1851_READ_B_OUT,
    CDP1851_WRITE_CONTROL_OUT,
    CDP1851_READ_STATUS_IN,

    CDP1852_EF,
    CDP1852_WRITE_OUT,
    CDP1852_READ_IN,

    CD4536B_EF,
    CD4536B_WRITE_OUT,
    CD4536B_CYCLE,
        
    CT2425_IO_VALIDATOR,
    CT2425_IO_GATES,
    CT2425_IO_CONTROL,
    CT2425_IO_SENSORS,
    CT2425_IO_COINS,
    CT2425_IO_CYCLE,
    CT2425_IO_SPM_EF,
    
    FLIPFLOP_OUT,
    FLIPFLOP_EF,

    IO_PORT_DISABLE,
    
    LAST_IO_DEFINITION
};

enum
{
    UART_CONNECTION_NONE,
    UART_CONNECTION_TU58,
    UART_CONNECTION_VT1802,
    UART_CONNECTION_VIS1802,
    UART_CONNECTION_VT100,
    UART_CONNECTION_LOOP_BACK,
};

enum
{
    PIO_CONNECTION_NONE,
    PIO_CONNECTION_WINDOW,
    PIO_CONNECTION_PRINTER,
};

enum
{
    CYCLE_TYPE_COMPUTER,
    CYCLE_TYPE_VIDEO_VIS1870,
    CYCLE_TYPE_VIDEO_CDP1861,
    CYCLE_TYPE_VIDEO_I8275,
    CYCLE_TYPE_VIDEO_SCN2672,
    CYCLE_TYPE_VIDEO_MC6845,
    CYCLE_TYPE_VIDEO_MC6847,
    CYCLE_TYPE_VIDEO_HD44780,
    CYCLE_TYPE_VIDEO_TMS9918,
    CYCLE_TYPE_VIDEO_CDP1864,
    CYCLE_TYPE_VIDEO_SN76430N,
    CYCLE_TYPE_VIDEO_VIP2K,
    CYCLE_TYPE_VIDEO_FRED,
    CYCLE_TYPE_VIDEO_ST4,
    CYCLE_TYPE_VIDEO_COIN,
    CYCLE_TYPE_BLINK_SCN2672,
    CYCLE_TYPE_BLINK_MC6845,
    CYCLE_TYPE_BLINK_VIS1870,
    CYCLE_TYPE_BLINK_HD44780,
    CYCLE_TYPE_SEVEN_SEGMENT,
    CYCLE_TYPE_PRINT,
    CYCLE_TYPE_DISK_FDC,
    CYCLE_TYPE_DISK_IDE,
    CYCLE_TYPE_UART,
    CYCLE_TYPE_VIDEO_TERMINAL,
    CYCLE_TYPE_EXTERNAL_VIDEO_TERMINAL,
    CYCLE_TYPE_KEYBOARD,
    CYCLE_TYPE_DRAM_DMA,
    CYCLE_TYPE_INTERRUPT_CLOCK,
    CYCLE_TYPE_SOUND,
    CYCLE_TYPE_CD3536B,
    CYCLE_TYPE_CT2425,
    CYCLE_TYPE_RTC,
    CYCLE_TYPE_MDU,
    CYCLE_TYPE_TIMER,
    CYCLE_TYPE_PECOM_NET,
    CYCLE_TYPE_MAX,
};

enum
{
    INTERRUPT_TYPE_VIS,
    INTERRUPT_TYPE_KEYBOARD,
    INTERRUPT_TYPE_I8275_1,
    INTERRUPT_TYPE_I8275_4,
    INTERRUPT_TYPE_UART,
    INTERRUPT_TYPE_RTC,
    INTERRUPT_TYPE_INPUT,
    INTERRUPT_TYPE_PIO_A,
    INTERRUPT_TYPE_PIO_B,
    INTERRUPT_TYPE_CDP1852,
    INTERRUPT_TYPE_TIMER_A,
    INTERRUPT_TYPE_TIMER_B,
    INTERRUPT_TYPE_TIMED,
    INTERRUPT_TYPE_SCN2671_RXRDY,
    INTERRUPT_TYPE_SCN2671_KOVR,
    INTERRUPT_TYPE_SCN2671_KRDY,
    INTERRUPT_TYPE_SCN2671_KERR,
    INTERRUPT_TYPE_SCN2671_XINT,
    INTERRUPT_TYPE_SCN2671_BREAK_CHANGE,
    INTERRUPT_TYPE_SCN2671_TXEMT,
    INTERRUPT_TYPE_SCN2671_TXRDY,
    INTERRUPT_TYPE_SCN2672,
    INTERRUPT_TYPE_MAX
};

enum
{
	SEP_STRING,
	SEP_STRING_EXEC,
	SEP_REG,
	SEP_REG_HIGH,
	SEP_REG_LOW,
	SEP_D,
    SEP_DF,
    SEP_EF1,
    SEP_EF2,
    SEP_EF3,
    SEP_EF4,
	SEP_BYTE_SHOW,
    SEP_BYTE_SAVE,
    SEP_BYTE_LOAD,
    SEP_BYTE_VALUE,
    SEP_BYTE_PC,
    SEP_WORD_SHOW,
    SEP_WORD_SHOW_EXEC,
    SEP_WORD_SAVE,
    SEP_WORD_LOAD,
    SEP_WORD_VALUE,
    SEP_WORD_PC,
	SEP_WORD_GET_ADDRESS_DATA,
};

enum
{
    CDP1851_PRINTER_FUNC_LATCH,
    CDP1851_PRINTER_FUNC_IO,
    CDP1851_PRINTER_FUNC_INIT,
    CDP1851_PRINTER_FUNC_SELECT_OUT,
    CDP1851_PRINTER_FUNC_STROBE,
    CDP1851_PRINTER_FUNC_AUTO_LF,
    CDP1851_PRINTER_FUNC_SELECT_IN,
    CDP1851_PRINTER_FUNC_ERROR,
    CDP1851_PRINTER_FUNC_PAPER_OUT,
    CDP1851_PRINTER_FUNC_ACK,
    CDP1851_PRINTER_FUNC_BUSY,
    CDP1851_PRINTER_FUNC_NONE,
};

enum
{
    TERMINAL_SERIAL,
    TERMINAL_UART1854,
    TERMINAL_UART16450,
    TERMINAL_SCN2671,
};

enum
{
    MEM_TRAP_READ,
    MEM_TRAP_WRITE,
    MEM_TRAP_BOTH
};

enum
{
    XML_VT_BIT0,
    XML_VT_BIT1,
    XML_VT_BIT2,
    XML_VT_BIT3,
    XML_VT_BIT4,
    XML_VT_BIT5,
    XML_VT_BIT6,
    XML_VT_BIT7,
    XML_VT_BIT8,
    XML_VT_BIT9,
    XML_VT_BIT10,
    XML_VT_BIT11,
    XML_VT_BIT12,
    XML_VT_BIT13,
    XML_VT_BIT14,
    XML_VT_BIT15,
    XML_VT_BIT16,
    XML_VT_CHARACTERS,
    XML_VT_STOPBITS,
    XML_VT_CHAR_ROM,
    XML_VT_WAV_FILE,
    XML_VT_UART_1854,
    XML_VT_UART_16450,
    XML_VT_EF,
    XML_VT_Q,
    XML_VT_SERIAL_PORT,
    XML_VT_BITS_PER_CHARACTER,
    XML_VT_MAX,
};

#define READ_FUNCTION_NONE 0
#define READ_FUNCTION_FREEZE_PIC_VECTOR 1
#define READ_FUNCTION_NOT_DEBUG 2

static wxString interruptTypeList_[]=
{
    "VIS",
    "Keyboard",
    "i8275 frame",
    "i8275 row",
    "UART",
    "RTC",
    "INPUT",
    "CDP1851 A",
    "CDP1851 B",
    "CDP1852",
    "TIMER A",
    "TIMER B",
    "TIMED",
    "SCN2671 RxRDY",
    "SCN2671 KOVR",
    "SCN2671 KRDY",
    "SCN2671 KERR",
    "SCN2671 XINT",
    "SCN2671 BREAK",
    "SCN2671 TxEMT",
    "SCN2671 TxRDY",
    "SCN2672",
};

static wxString commandComputerList_[]=
{
    "evaluationkit",
    "CDP18S020",
    "coin",
    "CoinArcade",
    "comx35",
    "Comx",
    "comix35",
    "Comix",
    "cosmac",
    "CosmacElf",
    "gamesystem",
    "CosmacGameSystem",
    "cosmacgame",
    "CosmacGameSystem",
    "ct",
    "Payphone",
    "cv",
    "Cybervision",
    "cyber",
    "Cybervision",
    "edukit",
    "EDUKIT",
    "efa",
    "EFA-datorn",
    "elf2000",
    "Elf2K",
    "eti660",
    "Eti",
    "eti-660",
    "Eti",
    "fred",
    "FREDI",
    "fred15",
    "FREDII",
    "fred1.5",
    "FREDII",
    "fred2",
    "FREDII",
    "fred3",
    "FREDIII",
    "hec",
    "HEC1802",
    "hug",
    "HUG1802",
    "infinite", 
    "UC1800",
    "member",
    "Membership",
    "microtutori",
    "Microtutor",
    "microtutor1",
    "Microtutor",
    "microtutor2",
    "MicrotutorII", 
    "oscom", 
    "Nano",
    "oscomnano", 
    "Nano",
    "netronics", 
    "NetronicsElfII",
    "elfii", 
    "NetronicsElfII",
    "elf2", 
    "NetronicsElfII",
    "pecom",
    "Pecom64",
    "pico", 
    "PicoElfV2",
    "quest", 
    "QuestSuperElf",
    "studio", 
    "StudioII",
    "studio2", 
    "StudioII", 
    "studio3",
    "StudioIII", 
    "studio4", 
    "StudioIV", 
    "telmac600",
    "TMC600",
    "telmac1800",
    "TMC1800",
    "telmac2000", 
    "TMC2000",
    "vip2",
    "VipII",
    "victory",
    "Conic",
    "",
    ""
};

static wxString defaultComputerList_[]=
{
    "CDP18S020",
    "CDP18S020 Evaluation Kit",
    "tiny basic ram.xml",
    "CDS",
    "RCA COSMAC Development System",
    "cdp18s007-CDSIII.xml",
    "Cidelsa",
    "Cidelsa Arcade Game Console",
    "altair.xml",
    "CoinArcade",
    "RCA Video Coin Arcade Game Console",
    "bare.xml",
    "Comix",
    "COMiX-35",
    "pal_high_speed_direct_connect.xml",
    "Comx",
    "COMX-35",
    "superboard.xml",
    "Conic",
    "Conic (Apollo, Mustang, MPT-02 and M1200)",
    "soundic_victory_mpt-02.xml",
    "CosmacElf",
    "COSMAC Elf",
    "bare.xml",
    "CosmacGameSystem",
    "RCA COSMAC Computer Game System",
    "bare.xml",
    "Cosmicos",
    "Cosmicos - COSmac MIcro COmputer System",
    "ut4-monitor.xml",
    "Cybervision",
    "CyberVision 2001",
    "escape.xml",
    "Elf",
    "Elf",
    "elfos-serial.xml",
    "Elf2K",
    "COSMAC Elf 2000",
    "i8275.xml",
    "EDUKIT",
    "EDUKIT",
    "bare.xml",
    "EFA-datorn",
    "EFA-datorn",
    "efa-8-8k.xml",
    "Eti",
    "ETI-660",
    "wipeout.xml",
    "FREDI",
    "FRED I",
    "animate demo.xml",
    "FREDII",
    "FRED II",
    "bare.xml",
    "FREDIII",
    "FRED III",
    "bare.xml",
    "HEC1802",
    "HEC1802",
    "basic.xml",
    "HUG1802",
    "HUG1802",
    "basic.xml",
    "JVIP",
    "JVIP",
    "bare.xml",
    "MSI88",
    "MSI88e",
    "msi88_2.xml",
    "Macbug",
    "Macbug",
    "bare.xml",
    "MCDS",
    "RCA Microboard Computer Development System",
    "cdp18s695.xml",
    "Membership",
    "Membership Card",
    "monitor-j-basic3-rom-8000.xml",
    "Mephisto",
    "Mephisto",
    "mephisto3d-1805-en.xml",
    "Microboard",
    "RCA COSMAC Microboard Computer",
    "cdp18s600.xml",
    "Microtutor",
    "COSMAC Microtutor I",
    "bare.xml",
    "MicrotutorII",
    "COSMAC Microtutor II",
    "tops.xml",
    "MS2000",
    "RCA MicroDisk Development System MS2000",
    "hd.xml",
    "Nano",
    "Oscom Nano",
    "chip8.xml",
    "NetronicsElfII",
    "Netronics Elf II",
    "tinybasic-serial.xml",
    "Payphone",
    "CT Payphone",
    "CT34.xml",
    "Pecom32",
    "PECOM 32",
    "bare.xml",
    "Pecom64",
    "PECOM 64",
    "bare.xml",
    "PicoElfV2",
    "Pico/Elf V2",
    "elfos-uart.xml",
    "PTC",
    "PTC-701",
    "ptc701_r2.0.xml",
    "QuestSuperElf",
    "Quest Super Elf",
    "bare.xml",
    "SBC1802",
    "SBC1802",
    "sbc1802-expansion.xml",
    "Studio2020",
    "Studio 2020",
    "pal.xml",
    "StudioII",
    "RCA Studio II",
    "standard.xml",
    "StudioIII",
    "RCA Studio III",
    "standard-ntsc.xml",
    "StudioIV",
    "RCA Studio IV",
    "ntsc-basic-32k-2020.xml",
    "System00",
    "System 00",
    "bare.xml",
    "TMC600",
    "Telmac TMC-600",
    "exp-151182.xml",
    "TMC1800",
    "Telmac 1800",
    "chip8.xml",
    "TMC2000",
    "Telmac 2000",
    "chip8.xml",
    "UC1800",
    "Infinite UC1800",
    "keybug2020.xml",
    "Velf",
    "VELF",
    "bare.xml",
    "Vip",
    "COSMAC VIP",
    "fpb-vp590.xml",
    "Vip2K",
    "VIP2K Membership Card",
    "monitor-1.5,ntsc.xml",
    "VIS1802",
    "VIS1802",
    "vis1802.xml",
    "VP4801",
    "RCA APT VP4801",
    "vp4801-APT.xml",
    "VT1802",
    "VT1802",
    "vt1802-14Mhz-8pixels.xml",
    "VipII",
    "COSMAC VIP II",
    "ed.xml",
    "Visicom",
    "Visicom COM-100",
    "standard.xml",
    "VP3000",
    "VP3000 Interactive Data Terminal",
    "vp3301.xml",
    "",
    "",
    "",
};

enum // assembler error codes
{
    CHIP8_VX,           //0
    CHIP8_VX_MEM,       //1
    ASS_HEX_VALUE,      //2
    ASS_HEX_VALUE_MEM,  //3
    ASS_STRING,         //4
    ASS_REG,            //5
    ASS_SLOT,           //6
    FEL_C,              //7
    CHIP8_VX_MEM_1,     //8
    AM_REG_MEM,
    ASS_ERROR_DUMMY10,
    ASS_ERROR_DUMMY11,
    ASS_ERROR_DUMMY12,
    ASS_ERROR_DUMMY13,
    ASS_ERROR_DUMMY14,
    ASS_ERROR_DUMMY15,
    ASS_ERROR_DUMMY16,
    ASS_ERROR_DUMMY17,
    ASS_ERROR_DUMMY18,
    ASS_ERROR_DUMMY19,
    ASS_ERROR_DUMMY20,
    ASS_ERROR_DUMMY21,
    ASS_ERROR_DUMMY22,
    ASS_ERROR_START,
    ASS_ERROR_4BIT,
    ASS_ERROR_8BIT,
    ASS_ERROR_16BIT,
    ASS_ERROR_12BIT,
    ASS_ERROR_SP,
    ASS_ERROR_NS_8,
    ASS_ERROR_NS_8X,
    ASS_ERROR_NS_ETI,
    ASS_ERROR_NO_SLASH,
    ASS_ERROR_2ND_REG,
    ASS_ERROR_NO_REG0,
    ASS_ERROR_DUMMY_JUMP,
    ASS_ERROR_ONLY_REG0,
    ASS_ERROR_ONLY_REGB,
    ASS_ERROR_ONLY_REGC,
    ASS_ERROR_NO_VALUE_0,
    ASS_ERROR_NO_VALUE_F,
    ASS_ERROR_ONLY_VALUE_0,
    ASS_ERROR_4REG,
    ASS_ERROR_8REG,
    ASS_ERROR_SYNTAX,
    ASS_ERROR_REG,
    ASS_ERROR_DEC,
    ASS_ERROR_REG_EXP,
    ASS_ERROR_PAR,
    ASS_ERROR_IO,
    ASS_ERROR_COMMA,
    ASS_ERROR_MINUS,
    ASS_ERROR_AMP,
    ASS_ERROR_PLUS,
    ASS_ERROR_EQUAL,
    ASS_ERROR_SLASH,
    ASS_ERROR_DASH,
    ASS_ERROR_CPU_1802,
    ASS_ERROR_CPU_1804,
    ASS_ERROR_INST,
    ASS_ERROR_COMMAND_SEP,
    ASS_ERROR_SPRITE,
    ASS_ERROR_VIDEO,
    ASS_ERROR_LD,
    ASS_ERROR_CLR,
    ASS_ERROR_NO_ADDRESS,
    ASS_ERROR_END_START,
    ASS_ERROR_DEBUG_CLEAR,
    ASS_ERROR_DEBUG_ADDRESS,
    ASS_ERROR_COMPUTER_NOT_RUNNING,
    ASS_ERROR_NO_RANGE,
    ASS_ERROR_INVALID_START,
    ASS_ERROR_INVALID_FILE_NAME,
    ASS_ERROR_FILE_NOTFOUND,
    ASS_ERROR_REGAND16,
    ASS_ERROR_MACRO_NOT_FOUND,
    ASS_ERROR_MEMORY_WARNING,
    ASS_ERROR_SLOT,
    ASS_ERROR_SLOT_RANGE,
    ASS_ERROR_PAGE_RANGE,
    ASS_ERROR_CONF_SAVED,
    ASS_ERROR_CONF_LOADED,
    ASS_ERROR_COPIED_NO_JUMPS,
    ASS_ERROR_COPIED_JUMPS,
    ASS_ERROR_CPU_1801,
    ASS_ERROR_CPU_SYSTEM00,
    ASS_ERROR_CPU_ONLY_SYSTEM00,
    ASS_ERROR_STUDIO_CHIP_ADDRESS,
    ASS_ERROR_FEL2_CHIP_ADDRESS,
    ASS_ERROR_FPL_CHIP_ADDRESS,
    ASS_ERROR_RAM_CHIP_ADDRESS,
    ASS_ERROR_STUDIO_CHIP_ADDRESS_I,
    ASS_ERROR_STUDIOIV_ADDRESS_I,
    ASS_ERROR_CARDTRAN_ADDRESS,
    ASS_ERROR_CARDTRAN_DR,
    ASS_ERROR_COMX_NOT_RUNNING,
    WARNING_MISSING_SLOT_ADDRESS,
    ASS_ERROR_HEX,
    ASS_ERROR_HEX_MEM,
    ASS_ERROR_HEX_TO_HIGH,
    ASS_ERROR_NO_COMPUTER_RUNNING,
    ASS_ERROR_INCORR_ADDRESS,
    ASS_ERROR_MISSING_PAR,
    ASS_ERROR_INCORRECT_REG,
    ASS_ERROR_SYNTAX_FILE,
    ASS_ERROR_TEMP_PAR,
    ASS_ERROR_TEMP_CPU_1801,
    ASS_ERROR_COMX_SB_NOT_RUNNING,
    ASS_ERROR_LAST,
};

static wxString disAssErrorCodes[] =
{
    "4 bit value expected",
    "8 bit value expected",
    "16 bit value expected",
    "12 bit value expected",
    "sprite number 0 to 7 expected",
    "Not supported on Chip-8",
    "Not supported on Chip-8X",
    "Not supported on ETI Chip-8",
    "Seperator not allowed",
    "Second register value incorrect",
    "Register 0 not allowed",
    "Only register 0 allowed",
    "Dummy for JUMP",
    "Only register B allowed",
    "Only register C allowed",
    "Value 0 not allowed",
    "Value F not allowed",
    "Only fill with 0 allowed",
    "4 bit value or register expected",
    "8 bit value or register expected",
    "Syntax error",
    "Register value not recognized",
    "Decimal value not recognized",
    "Register value expected",
    "Too many parameters",
    "I/O value not recognized",
    "Comma expected after parameter",
    "Minus expected after parameter",
    "Ampersand expected after parameter",
    "Plus expected after parameter",
    "Equal sign expected after parameter",
    "Slash expected after parameter",
    "Dash expected after parameter",
    "Not supported on CDP1802",
    "Not supported on CDP1804,",
    "Instruction not recognized",
    "Space expected after command",
    "Incorrect sprite (SP) command",
    "Incorrect video command",
    "Incorrect load (LD) command",
    "Incorrect colour (CLR) command",
    "No address specified",
    "Start > end specified",
    "Debug memory cleared",
    "Not within any address range",
    "Computer not running",
    "No range defined",
    "Specify: end > code end >= start",
    "No file name specified",
    "File not found",
    "Register and 16 bit value expected",
    "Macro not found in memory",
    "Memory warning!",
    "Slot or page value not recognized",
    "Slot conig: > C000 and < DFFF",
    "Page conig: > 8000 and < BFFF",
    "Configuartion saved",
    "Configuration loaded",
    "Copied, NO branches corrected",
    "Copied, long branches corrected",
    "Not supported on CDP1801 or SYSTEM 00",
    "Not supported on SYSTEM 00",
    "Only supported on SYSTEM 00",
    "Specify address > 2FC and <= FFF",
    "Specify address > 1FF and <= FFF",
    "Specify address >= 600 and <= 6FF",
    "Specify address >= 800 and <= 8FF",
    "Specify address >= 100 and <= FFF",
    "Specify address >= 2700 and <= 27FF",
    "Specify address >= 200 and <= 2C6",
    "Parameter DR missing",
    "COMX-35 not running",
    "Warning: no slot specified",
    "Hexadecimal value expected",
    "Hexadecimal address expected",
    "Hexadecimal value to high",
    "No computer running",
    "Incorrect address value",
    "Missing parameter",
    "Incorrect register value",
    "Error in syntax file",
    "Too many parameters",
    "Not supported on CDP1801 or SYSTEM 00",
    "COMX SuperBoard not running",
};

class SwitchButton
{
public:
    SwitchButton(wxDC& dc, int type, wxColour bkgrClr, bool state, wxCoord x, wxCoord y, wxString label);
    ~SwitchButton();
    void onPaint(wxDC& dc);
    bool onMousePress(wxDC& dc, wxCoord x, wxCoord y);
    bool onMouseRelease(wxDC& dc, wxCoord x, wxCoord y);
    void setState(wxDC& dc, bool state);
    void setState(bool state);              // state only; onPaint() draws it later
    void enable(wxDC& dc, bool enabled);
    void enable(bool enabled);               // state only; onPaint() draws it later
    void maskBitmap(wxString label, wxBitmap *upBitmap, wxBitmap *downBitmap);
    void maskBitmap();

private:
    wxBitmap *upBitmapPointer;
    wxBitmap *downBitmapPointer;
    wxBitmap *disabledUpBitmapPointer;
    wxBitmap *disabledDownBitmapPointer;

    wxMask *maskUp;
    wxMask *maskDown;
    wxMask *maskDisabledUp;
    wxMask *maskDisabledDown;

    bool enabled_;
    
    wxCoord x_;
    wxCoord y_;
    bool state_;
    wxSize buttonSize_;
    wxCoord buttonStartX_;
    wxCoord buttonStartY_;
    int type_;
};

class RotButton
{
public:
    RotButton(wxDC& dc, int state, wxCoord x, wxCoord y);
    ~RotButton();
    void onPaint(wxDC& dc);
    bool onMouseLeftRelease(wxDC& dc, wxCoord x, wxCoord y);
    bool onMouseRightRelease(wxDC& dc, wxCoord x, wxCoord y);
    void setState(wxDC& dc, int state);

private:
    wxBitmap *bitmapPointer[16];
        
    wxCoord x_;
    wxCoord y_;
    int state_;
    wxSize buttonSize_;
    wxCoord buttonStartX_;
    wxCoord buttonStartY_;
};

class Machine;

class HexButton : public wxEvtHandler
{
public:
    HexButton(wxDC& dc, int type, wxCoord x, wxCoord y, wxString label, wxSize requestedSize = wxSize(0, 0), wxString label2 = wxEmptyString, wxString icon = wxEmptyString, int labelFont = 0,
              int keypadSize = 0, int keypadIconSize = 0, wxPoint keypadLabelPos = wxPoint(-1000, -1000), wxPoint keypadLabel2Margin = wxPoint(-1000, -1000), wxPoint keypadIconMargin = wxPoint(-1000, -1000));
    ~HexButton();
    void onPaint(wxDC& dc);
    bool onMousePress(wxDC& dc, wxCoord x, wxCoord y);
    bool onMouseRelease(wxDC& dc, wxCoord x, wxCoord y);
    virtual void OnTimer(wxTimerEvent& event);
    void releaseButtonOnScreen(wxDC& dc);
    void enable(wxDC& dc, bool enabled);
    void enable(bool enabled);               // state only; onPaint() draws it later

protected:
    bool state_;
    int buttonType_;
    Machine *machine_;      // Machine owning this button (OnTimer runs in its scope)

private:
    void drawLabel(wxDC& dc, const wxString& label, const wxString& label2, const wxString& icon);

    wxBitmap *upBitmapPointer;
    wxBitmap *downBitmapPointer;
    wxBitmap *disabledBitmapPointer;

    wxCoord x_;
    wxCoord y_;

    wxSize buttonSize_;
    int labelFont_;
    int keypadSize_;
    int keypadIconSize_;
    wxPoint keypadLabelPos_;
    wxPoint keypadLabel2Margin_;
    wxPoint keypadIconMargin_;
 
    bool enabled_;

    wxTimer *focusTimer;

    DECLARE_EVENT_TABLE()
};

#endif // DEFINITION_H

;=====================================================================
; FLY.ASM - GLIDE SLOPE flight loop (COMX-35), CALL(@4500) from BASIC
; Window view rows 1-10, instruments rows 12-20, keys, sound.
;=====================================================================
MODE    EQU     04410H
E0H     EQU     04411H
E0L     EQU     04412H
H0H     EQU     04413H
H0L     EQU     04414H
V0H     EQU     04415H
V0L     EQU     04416H
OVK     EQU     04417H
OSH     EQU     04418H
OSL     EQU     04419H
OEH     EQU     0441AH
OEL     EQU     0441BH
OTH     EQU     0441CH
OTL     EQU     0441DH
OG      EQU     0441EH
OOK     EQU     0441FH
P       EQU     04420H
G       EQU     04421H
B       EQU     04422H
A2      EQU     04423H
VUH     EQU     04424H
VUL     EQU     04425H
HQ2     EQU     04426H
HQ1     EQU     04427H
HQ0     EQU     04428H
EQ3     EQU     04429H
EQ2     EQU     0442AH
EQ1     EQU     0442BH
EQ0     EQU     0442CH
TQH     EQU     0442DH
TQL     EQU     0442EH
VKH     EQU     0442FH
VKL     EQU     04430H
HFH     EQU     04431H
HFL     EQU     04432H
EHH     EQU     04433H
EHL     EQU     04434H
SFH     EQU     04435H
SFL     EQU     04436H
J1      EQU     04437H
SNDT    EQU     04438H
NEG     EQU     04439H
T1H     EQU     0443AH
T1L     EQU     0443BH
T2H     EQU     0443CH
T2L     EQU     0443DH
KC      EQU     0443EH
IDX     EQU     0443FH
WCNT    EQU     0445AH
QRH     EQU     0445BH
QRL     EQU     0445CH
QWH     EQU     0445DH
QWL     EQU     0445EH
QE      EQU     0445FH
RFV     EQU     0448EH
RFI     EQU     0448FH
ABORT   EQU     04470H
YH      EQU     04440H
YF      EQU     04441H
YN      EQU     04442H
W0H     EQU     04443H
W0L     EQU     04444H
DWH     EQU     04445H
DWL     EQU     04446H
PHASE   EQU     04447H
BAR0    EQU     04448H
BAR1    EQU     04449H
BAR2    EQU     0444AH
BAR3    EQU     0444BH
ROW     EQU     0444CH
HWH     EQU     0444DH
HWL     EQU     0444EH
CC      EQU     0444FH
NN      EQU     04450H
OFFH    EQU     04451H
OFFL    EQU     04452H
CENT    EQU     04453H
SIGK    EQU     04454H
YHS     EQU     04455H
FC      EQU     04456H
ANIM    EQU     04457H
BASEH   EQU     04458H
BASEL   EQU     04459H
NB      EQU     04460H
ES      EQU     04468H
SIG     EQU     04490H
RBUF    EQU     044C0H
        ORG     04500H
START   SEX     R2
        GLO     R7
        STXD
        GHI     R7
        STXD
        GLO     R8
        STXD
        GHI     R8
        STXD
        GLO     R9
        STXD
        GHI     R9
        STXD
        GLO     RA
        STXD
        GHI     RA
        STXD
        GLO     RB
        STXD
        GHI     RB
        STXD
        GLO     RC
        STXD
        GHI     RC
        STXD
        GLO     RD
        STXD
        GHI     RD
        STXD
        GLO     RE
        STXD
        GHI     RE
        STXD
        GLO     RF
        STXD
        GHI     RF
        STXD
        LDI     044H
        PHI     RC
        LDI     041H
        PHI     RA
        LDI     095H
        PLO     RA
        LDA     RA
        PHI     RE
        LDN     RA
        PLO     RE
        LDI     HIGH (QB)
        PHI     RF
        LDI     LOW (QB)
        PLO     RF
        LDI     LOW QRH
        PLO     RC
        GHI     RF
        STR     RC
        INC     RC
        GLO     RF
        STR     RC
        LDI     LOW QWH
        PLO     RC
        GHI     RF
        STR     RC
        INC     RC
        GLO     RF
        STR     RC
        LDI     LOW QE
        PLO     RC
        LDI     1
        STR     RC
        LDI     LOW MODE
        PLO     RC
        LDN     RC
        LBZ     FLY
        SMI     3
        LBZ     PROFD
        LDI     HIGH (SH)
        PHI     RD
        LDI     LOW (SH)
        PLO     RD
        LDI     HIGH (960)
        PHI     R8
        LDI     LOW (960)
        PLO     R8
RS1     LDI     32
        STR     RD
        INC     RD
        DEC     R8
        GLO     R8
        BNZ     RS1
        GHI     R8
        BNZ     RS1
        LDI     LOW SIG
        PLO     RC
        LDI     40
        PLO     R8
RS2     LDI     0FFH
        STR     RC
        INC     RC
        DEC     R8
        GLO     R8
        BNZ     RS2
EXIT    NOP
        SEP     R4
        WORD    QFULL
        LDI     HIGH (41A8H)
        PHI     RA
        LDI     LOW (41A8H)
        PLO     RA
        LDI     0
        STR     RA
        IRX
        LDXA
        PHI     RF
        LDXA
        PLO     RF
        LDXA
        PHI     RE
        LDXA
        PLO     RE
        LDXA
        PHI     RD
        LDXA
        PLO     RD
        LDXA
        PHI     RC
        LDXA
        PLO     RC
        LDXA
        PHI     RB
        LDXA
        PLO     RB
        LDXA
        PHI     RA
        LDXA
        PLO     RA
        LDXA
        PHI     R9
        LDXA
        PLO     R9
        LDXA
        PHI     R8
        LDXA
        PLO     R8
        LDXA
        PHI     R7
        LDXA
        PLO     R7
        DEC     R2
        SEP     R5
MUL16   LDI     0
        PHI     RA
        PLO     RA
        PHI     RB
        PLO     RB
        LDI     16
        PLO     R7
MU1     GLO     RB
        SHL
        PLO     RB
        GHI     RB
        SHLC
        PHI     RB
        GLO     RA
        SHLC
        PLO     RA
        GHI     RA
        SHLC
        PHI     RA
        GLO     R9
        SHL
        PLO     R9
        GHI     R9
        SHLC
        PHI     R9
        BNF     MU2
        GLO     R8
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        GHI     R8
        STR     R2
        GHI     RB
        ADC
        PHI     RB
        GLO     RA
        ADCI    0
        PLO     RA
        GHI     RA
        ADCI    0
        PHI     RA
MU2     DEC     R7
        GLO     R7
        BNZ     MU1
        SEP     R5
DIV32   GHI     R8
        STR     R2
        GHI     RA
        SM
        BNF     DV0
        LBNZ     DVOV
        GLO     R8
        STR     R2
        GLO     RA
        SM
        LBDF     DVOV
DV0     LDI     16
        PLO     R7
DV1     GLO     RB
        SHL
        PLO     RB
        GHI     RB
        SHLC
        PHI     RB
        GLO     RA
        SHLC
        PLO     RA
        GHI     RA
        SHLC
        PHI     RA
        BDF     DV3
        GLO     R8
        STR     R2
        GLO     RA
        SM
        PLO     RF
        GHI     R8
        STR     R2
        GHI     RA
        SMB
        BNF     DV4
        PHI     RA
        GLO     RF
        PLO     RA
        INC     RB
        BR      DV4
DV3     GLO     R8
        STR     R2
        GLO     RA
        SM
        PLO     RA
        GHI     R8
        STR     R2
        GHI     RA
        SMB
        PHI     RA
        INC     RB
DV4     DEC     R7
        GLO     R7
        LBNZ     DV1
        SEP     R5
DVOV    LDI     0FFH
        PHI     RB
        PLO     RB
        SEP     R5
MULS    GHI     R9
        ANI     080H
        PLO     RF
        LBZ     MS1
        GLO     R9
        SDI     0
        PLO     R9
        GHI     R9
        SDBI    0
        PHI     R9
MS1     GLO     RF
        STR     R2
        LDI     LOW NEG
        PLO     RC
        LDX
        STR     RC
        SEP     R4
        WORD    MUL16
        LDI     LOW NEG
        PLO     RC
        LDN     RC
        LBZ     MS2
        GLO     RB
        SDI     0
        PLO     RB
        GHI     RB
        SDBI    0
        PHI     RB
        GLO     RA
        SDBI    0
        PLO     RA
        GHI     RA
        SDBI    0
        PHI     RA
MS2     SEP     R5
TAB16   NOP
        LDI     LOW A2
        PLO     RC
        LDN     RC
        ADI     4
        SHL
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        GHI     RB
        ADCI    0
        PHI     RB
        LDA     RB
        PHI     R9
        LDN     RB
        PLO     R9
        SEP     R5
DEC5    NOP
        LDI     LOW NB
        PLO     RC
        LDI     0
        PLO     R9
        LDI     0
        PHI     R9
DG1    GLO     R8
        SMI     LOW 10000
        PLO     RF
        GHI     R8
        SMBI    HIGH 10000
        BNF     DH2
        PHI     R8
        GLO     RF
        PLO     R8
        GHI     R9
        ADI     1
        PHI     R9
        BR      DG1
DH2    GHI     R9
        STR     R2
        GLO     R9
        OR
        BZ      DJ3
        LDI     1
        PLO     R9
        GHI     R9
        ADI     30H
        STR     RC
        INC     RC
        LBR     DN4x
DJ3    LDI     32
        STR     RC
        INC     RC
DN4x   NOP
        LDI     0
        PHI     R9
DG5    GLO     R8
        SMI     LOW 1000
        PLO     RF
        GHI     R8
        SMBI    HIGH 1000
        BNF     DH6
        PHI     R8
        GLO     RF
        PLO     R8
        GHI     R9
        ADI     1
        PHI     R9
        BR      DG5
DH6    GHI     R9
        STR     R2
        GLO     R9
        OR
        BZ      DJ7
        LDI     1
        PLO     R9
        GHI     R9
        ADI     30H
        STR     RC
        INC     RC
        LBR     DN8x
DJ7    LDI     32
        STR     RC
        INC     RC
DN8x   NOP
        LDI     0
        PHI     R9
DG9    GLO     R8
        SMI     LOW 100
        PLO     RF
        GHI     R8
        SMBI    HIGH 100
        BNF     DH10
        PHI     R8
        GLO     RF
        PLO     R8
        GHI     R9
        ADI     1
        PHI     R9
        BR      DG9
DH10    GHI     R9
        STR     R2
        GLO     R9
        OR
        BZ      DJ11
        LDI     1
        PLO     R9
        GHI     R9
        ADI     30H
        STR     RC
        INC     RC
        LBR     DN12x
DJ11    LDI     32
        STR     RC
        INC     RC
DN12x   NOP
        LDI     0
        PHI     R9
DG13    GLO     R8
        SMI     LOW 10
        PLO     RF
        GHI     R8
        SMBI    HIGH 10
        BNF     DH14
        PHI     R8
        GLO     RF
        PLO     R8
        GHI     R9
        ADI     1
        PHI     R9
        BR      DG13
DH14    GHI     R9
        STR     R2
        GLO     R9
        OR
        BZ      DJ15
        LDI     1
        PLO     R9
        GHI     R9
        ADI     30H
        STR     RC
        INC     RC
        LBR     DN16x
DJ15    LDI     32
        STR     RC
        INC     RC
DN16x   NOP
        GLO     R8
        ADI     30H
        STR     RC
        SEP     R5
PUTS    LDA     RB
        PLO     R7
        GLO     RD
        ADI     LOW SH
        PLO     RA
        GHI     RD
        ADCI    HIGH SH
        PHI     RA
        GLO     R7
        SEX     RA
        XOR
        SEX     R2
        LBZ     PK17
        GLO     R7
        STR     RA
        GLO     RD
        STR     R2
        GLO     RE
        ADD
        PLO     RA
        GHI     RD
        STR     R2
        GHI     RE
        ADC
        PHI     RA
        GLO     RA
        SMI     0C0H
        GHI     RA
        SMBI    0FBH
        LBNF    PN18
        GLO     RA
        SMI     0C0H
        PLO     RA
        GHI     RA
        SMBI    003H
        PHI     RA
PN18    NOP
        LDI     LOW QWH
        PLO     RC
        LDA     RC
        PHI     RF
        LDN     RC
        PLO     RF
        GHI     RA
        STR     RF
        INC     RF
        GLO     RA
        STR     RF
        INC     RF
        GLO     R7
        STR     RF
        INC     RF
        GLO     RF
        STR     RC
        DEC     RC
        GHI     RF
        STR     RC
        XRI     HIGH QEND
        LBNZ    PK17
        SEP     R4
        WORD    QFULL
PK17    NOP
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    PUTS
        SEP     R5
DRAWV   NOP
        LDI     LOW ROW
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW OFFH
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW OFFL
        PLO     RC
        LDI     40
        STR     RC
        LDI     LOW W0H
        PLO     RC
        LDA     RC
        PHI     R9
        LDN     RC
        PLO     R9
        LDI     LOW HWH
        PLO     RC
        GHI     R9
        STR     RC
        INC     RC
        GLO     R9
        STR     RC
ROWL    NOP
        LDI     LOW ANIM
        PLO     RC
        LDN     RC
        LBZ     DOVW
        LDI     LOW FC
        PLO     RC
        LDN     RC
        PLO     R8
        LDI     0
        PHI     R8
        PLO     R9
        PHI     R9
        LBR     SIGCHK
DOVW    NOP
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        SHL
        SHL
        SHL
        STR     R2
        LDI     LOW YH
        PLO     RC
        LDN     RC
        SM
        LBNF    GRND
        SMI     8
        LBDF    SKY
        ADI     8
        LBZ     GRND
        ADI     98
        LBR     UNI
SKY     LDI     97
        LBR     UNI
PLAIN   LDI     98
UNI     PLO     R8
        LDI     0
        PHI     R8
        PLO     R9
        PHI     R9
        LBR     SIGCHK
GRND    NOP
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        SHL
        SHL
        SHL
        ADI     4
        STR     R2
        LDI     LOW YF
        PLO     RC
        LDN     RC
        SD
        LBNF    PLAIN
        LDI     LOW YN
        PLO     RC
        LDN     RC
        SM
        LBNF    PLAIN
        LDI     LOW HWH
        PLO     RC
        LDA     RC
        PHI     RA
        LDN     RC
        PLO     RA
        GHI     RA
        ANI     080H
        LBNZ    PLAIN
        GHI     RA
        SHR
        PHI     RA
        GLO     RA
        RSHR
        PLO     RA
        GHI     RA
        SHR
        PHI     RA
        GLO     RA
        RSHR
        PLO     RA
        GHI     RA
        LBNZ    WIDE
        GLO     RA
        LBZ     PLAIN
        SMI     4
        LBNF    NARR
        GLO     RA
        SMI     118
        LBNF    PXOK
WIDE    LDI     117
        PLO     RA
PXOK    GLO     RA
        SDI     123
        PLO     RA
        LDI     0
        PHI     RA
DIV6    GLO     RA
        SMI     6
        BNF     DIV6D
        PLO     RA
        GHI     RA
        ADI     1
        PHI     RA
        BR      DIV6
DIV6D   NOP
        LDI     LOW PHASE
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        ADD
        ANI     1
        BZ      CB0
        LDI     117
        BR      CB1
CB0     LDI     32
CB1     PLO     R9
        LDI     1
        PHI     R8
        GHI     RA
        PLO     R8
        GLO     RA
        PHI     R9
        LBR     SIGCHK
NARR    LDI     2
        PHI     R8
        LDI     98
        PLO     R8
        LDI     0
        PHI     R9
        PLO     R9
SIGCHK  NOP
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        SHL
        SHL
        ADI     LOW SIG
        PLO     RC
        GHI     R8
        SEX     RC
        XOR
        LBNZ    SIGNEW
        INC     RC
        GLO     R8
        XOR
        LBNZ    SIGNEW
        INC     RC
        GHI     R9
        XOR
        LBNZ    SIGNEW
        INC     RC
        GLO     R9
        XOR
        LBNZ    SIGNEW
        SEX     R2
        LBR     NEXTR
SIGNEW  SEX     R2
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        SHL
        SHL
        ADI     LOW SIG
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        INC     RC
        GHI     R9
        STR     RC
        INC     RC
        GLO     R9
        STR     RC
        GHI     R8
        LBZ     BUNI
        SMI     1
        LBZ     BRWY
        LDI     98
        PLO     R8
        LBR     BUN2
BUNI    NOP
BUN2    GLO     R8
        STR     R2
        LDI     LOW RBUF
        PLO     RC
        LDI     40
        PLO     R7
BU1     LDX
        STR     RC
        INC     RC
        DEC     R7
        GLO     R7
        BNZ     BU1
        GHI     R8
        LBZ     FLUSH
        LDI     LOW RBUF+20
        PLO     RC
        LDI     118
        STR     RC
        LBR     FLUSH
BRWY    LDI     32
        STR     R2
        LDI     LOW RBUF
        PLO     RC
        LDI     40
        PLO     R7
BR1     LDX
        STR     RC
        INC     RC
        DEC     R7
        GLO     R7
        BNZ     BR1
        LDI     LOW RBUF
        PLO     RC
        LDI     98
        STR     R2
        GLO     R8
        PLO     R7
        LBZ     BR3
BR2     LDX
        STR     RC
        INC     RC
        DEC     R7
        GLO     R7
        BNZ     BR2
BR3     GHI     R9
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     RC
        GLO     R8
        SDI     LOW RBUF+40
        PLO     RC
        GHI     R9
        ADI     LOW UT
        PLO     RA
        LDI     HIGH UT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     RC
        INC     RC
        GLO     R8
        SMI     1
        PLO     R7
        LBZ     BR5
        LDI     98
        STR     R2
BR4     LDX
        STR     RC
        INC     RC
        DEC     R7
        GLO     R7
        BNZ     BR4
BR5     NOP
        LDI     LOW RBUF+20
        PLO     RC
        GLO     R9
        STR     RC
FLUSH   NOP
        LDI     LOW OFFH
        PLO     RC
        LDA     RC
        PHI     RD
        LDN     RC
        PLO     RD
        LDI     HIGH (RBUF)
        PHI     RB
        LDI     LOW (RBUF)
        PLO     RB
        LDI     40
        PLO     R8
        SEP     R4
        WORD    PUTS
NEXTR   NOP
        LDI     LOW HWH
        PLO     RC
        LDA     RC
        PHI     RA
        LDN     RC
        PLO     RA
        LDI     LOW DWL
        PLO     RC
        LDN     RC
        STR     R2
        GLO     RA
        ADD
        PLO     RA
        DEC     RC
        LDN     RC
        STR     R2
        GHI     RA
        ADC
        PHI     RA
        LDI     LOW HWH
        PLO     RC
        GHI     RA
        STR     RC
        INC     RC
        GLO     RA
        STR     RC
        LDI     LOW OFFL
        PLO     RC
        LDN     RC
        ADI     40
        STR     RC
        DEC     RC
        LDN     RC
        ADCI    0
        STR     RC
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        ADI     1
        STR     RC
        SMI     10
        LBNZ    ROWL
        LDI     LOW ANIM
        PLO     RC
        LDN     RC
        LBNZ    DVX
        LDI     HIGH (300)
        PHI     RD
        LDI     LOW (300)
        PLO     RD
        LDI     247
        PLO     R7
        GLO     RD
        ADI     LOW SH
        PLO     RA
        GHI     RD
        ADCI    HIGH SH
        PHI     RA
        GLO     R7
        SEX     RA
        XOR
        SEX     R2
        LBZ     PK20
        GLO     R7
        STR     RA
        GLO     RD
        STR     R2
        GLO     RE
        ADD
        PLO     RA
        GHI     RD
        STR     R2
        GHI     RE
        ADC
        PHI     RA
        GLO     RA
        SMI     0C0H
        GHI     RA
        SMBI    0FBH
        LBNF    PN21
        GLO     RA
        SMI     0C0H
        PLO     RA
        GHI     RA
        SMBI    003H
        PHI     RA
PN21    NOP
        LDI     LOW QWH
        PLO     RC
        LDA     RC
        PHI     RF
        LDN     RC
        PLO     RF
        GHI     RA
        STR     RF
        INC     RF
        GLO     RA
        STR     RF
        INC     RF
        GLO     R7
        STR     RF
        INC     RF
        GLO     RF
        STR     RC
        DEC     RC
        GHI     RF
        STR     RC
        XRI     HIGH QEND
        LBNZ    PK20
        SEP     R4
        WORD    QFULL
PK20    NOP
        LDI     HIGH (522)
        PHI     RD
        LDI     LOW (522)
        PLO     RD
        LDI     LOW BAR0
        PLO     RC
        LDN     RC
        PHI     R8
        LDI     18
        PLO     R8
        LDI     HIGH (BT0)
        PHI     RB
        LDI     LOW (BT0)
        PLO     RB
BL23    GHI     R8
        LBZ     BS24
        SMI     1
        PHI     R8
        LDN     RB
        LBR     BC25
BS24    LDI     32
BC25    PLO     R7
        INC     RB
        GLO     RD
        ADI     LOW SH
        PLO     RA
        GHI     RD
        ADCI    HIGH SH
        PHI     RA
        GLO     R7
        SEX     RA
        XOR
        SEX     R2
        LBZ     PK26
        GLO     R7
        STR     RA
        GLO     RD
        STR     R2
        GLO     RE
        ADD
        PLO     RA
        GHI     RD
        STR     R2
        GHI     RE
        ADC
        PHI     RA
        GLO     RA
        SMI     0C0H
        GHI     RA
        SMBI    0FBH
        LBNF    PN27
        GLO     RA
        SMI     0C0H
        PLO     RA
        GHI     RA
        SMBI    003H
        PHI     RA
PN27    NOP
        LDI     LOW QWH
        PLO     RC
        LDA     RC
        PHI     RF
        LDN     RC
        PLO     RF
        GHI     RA
        STR     RF
        INC     RF
        GLO     RA
        STR     RF
        INC     RF
        GLO     R7
        STR     RF
        INC     RF
        GLO     RF
        STR     RC
        DEC     RC
        GHI     RF
        STR     RC
        XRI     HIGH QEND
        LBNZ    PK26
        SEP     R4
        WORD    QFULL
PK26    NOP
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    BL23
        LDI     HIGH (542)
        PHI     RD
        LDI     LOW (542)
        PLO     RD
        LDI     LOW BAR1
        PLO     RC
        LDN     RC
        PHI     R8
        LDI     18
        PLO     R8
        LDI     HIGH (BT1)
        PHI     RB
        LDI     LOW (BT1)
        PLO     RB
BL29    GHI     R8
        LBZ     BS30
        SMI     1
        PHI     R8
        LDN     RB
        LBR     BC31
BS30    LDI     32
BC31    PLO     R7
        INC     RB
        GLO     RD
        ADI     LOW SH
        PLO     RA
        GHI     RD
        ADCI    HIGH SH
        PHI     RA
        GLO     R7
        SEX     RA
        XOR
        SEX     R2
        LBZ     PK32
        GLO     R7
        STR     RA
        GLO     RD
        STR     R2
        GLO     RE
        ADD
        PLO     RA
        GHI     RD
        STR     R2
        GHI     RE
        ADC
        PHI     RA
        GLO     RA
        SMI     0C0H
        GHI     RA
        SMBI    0FBH
        LBNF    PN33
        GLO     RA
        SMI     0C0H
        PLO     RA
        GHI     RA
        SMBI    003H
        PHI     RA
PN33    NOP
        LDI     LOW QWH
        PLO     RC
        LDA     RC
        PHI     RF
        LDN     RC
        PLO     RF
        GHI     RA
        STR     RF
        INC     RF
        GLO     RA
        STR     RF
        INC     RF
        GLO     R7
        STR     RF
        INC     RF
        GLO     RF
        STR     RC
        DEC     RC
        GHI     RF
        STR     RC
        XRI     HIGH QEND
        LBNZ    PK32
        SEP     R4
        WORD    QFULL
PK32    NOP
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    BL29
        LDI     HIGH (602)
        PHI     RD
        LDI     LOW (602)
        PLO     RD
        LDI     LOW BAR2
        PLO     RC
        LDN     RC
        PHI     R8
        LDI     18
        PLO     R8
        LDI     HIGH (BT2)
        PHI     RB
        LDI     LOW (BT2)
        PLO     RB
BL35    GHI     R8
        LBZ     BS36
        SMI     1
        PHI     R8
        LDN     RB
        LBR     BC37
BS36    LDI     32
BC37    PLO     R7
        INC     RB
        GLO     RD
        ADI     LOW SH
        PLO     RA
        GHI     RD
        ADCI    HIGH SH
        PHI     RA
        GLO     R7
        SEX     RA
        XOR
        SEX     R2
        LBZ     PK38
        GLO     R7
        STR     RA
        GLO     RD
        STR     R2
        GLO     RE
        ADD
        PLO     RA
        GHI     RD
        STR     R2
        GHI     RE
        ADC
        PHI     RA
        GLO     RA
        SMI     0C0H
        GHI     RA
        SMBI    0FBH
        LBNF    PN39
        GLO     RA
        SMI     0C0H
        PLO     RA
        GHI     RA
        SMBI    003H
        PHI     RA
PN39    NOP
        LDI     LOW QWH
        PLO     RC
        LDA     RC
        PHI     RF
        LDN     RC
        PLO     RF
        GHI     RA
        STR     RF
        INC     RF
        GLO     RA
        STR     RF
        INC     RF
        GLO     R7
        STR     RF
        INC     RF
        GLO     RF
        STR     RC
        DEC     RC
        GHI     RF
        STR     RC
        XRI     HIGH QEND
        LBNZ    PK38
        SEP     R4
        WORD    QFULL
PK38    NOP
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    BL35
        LDI     HIGH (622)
        PHI     RD
        LDI     LOW (622)
        PLO     RD
        LDI     LOW BAR3
        PLO     RC
        LDN     RC
        PHI     R8
        LDI     18
        PLO     R8
        LDI     HIGH (BT3)
        PHI     RB
        LDI     LOW (BT3)
        PLO     RB
BL41    GHI     R8
        LBZ     BS42
        SMI     1
        PHI     R8
        LDN     RB
        LBR     BC43
BS42    LDI     32
BC43    PLO     R7
        INC     RB
        GLO     RD
        ADI     LOW SH
        PLO     RA
        GHI     RD
        ADCI    HIGH SH
        PHI     RA
        GLO     R7
        SEX     RA
        XOR
        SEX     R2
        LBZ     PK44
        GLO     R7
        STR     RA
        GLO     RD
        STR     R2
        GLO     RE
        ADD
        PLO     RA
        GHI     RD
        STR     R2
        GHI     RE
        ADC
        PHI     RA
        GLO     RA
        SMI     0C0H
        GHI     RA
        SMBI    0FBH
        LBNF    PN45
        GLO     RA
        SMI     0C0H
        PLO     RA
        GHI     RA
        SMBI    003H
        PHI     RA
PN45    NOP
        LDI     LOW QWH
        PLO     RC
        LDA     RC
        PHI     RF
        LDN     RC
        PLO     RF
        GHI     RA
        STR     RF
        INC     RF
        GLO     RA
        STR     RF
        INC     RF
        GLO     R7
        STR     RF
        INC     RF
        GLO     RF
        STR     RC
        DEC     RC
        GHI     RF
        STR     RC
        XRI     HIGH QEND
        LBNZ    PK44
        SEP     R4
        WORD    QFULL
PK44    NOP
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    BL41
DVX     SEP     R5
VPAR    NOP
        LDI     LOW A2
        PLO     RC
        LDN     RC
        PLO     R8
        ANI     080H
        BZ      VP0
        LDI     0FFH
VP0     PHI     R8
        GLO     R8
        SDI     52
        PLO     R8
        GHI     R8
        SDBI    0
        PHI     R8
        LDI     LOW T1H
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     LOW T1H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        ANI     080H
        LBZ     CL47
        LDI     0
        LBR     CL49
CL47    GHI     R8
        LBNZ    CL48
        GLO     R8
        SMI     80
        LBNF    CL50
        LBZ     CL50
CL48    LDI     80
        LBR     CL49
CL50    GLO     R8
CL49    NOP
        STR     R2
        LDI     LOW YH
        PLO     RC
        LDX
        STR     RC
        LDI     LOW HFH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        BNZ     VP2
        GLO     R8
        SMI     10
        BDF     VP2
        LDI     10
        PLO     R8
VP2     NOP
        LDI     LOW T2H
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     LOW EHH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     R8
        ADI     200
        PLO     R8
        GHI     R8
        ADCI    0
        PHI     R8
        GHI     R8
        ANI     080H
        LBNZ    YL52
        GHI     R8
        LBNZ    YL51
        GLO     R8
        LBZ     YL52
YL51    NOP
        GLO     R8
        PLO     RD
        GHI     R8
        PHI     RD
        LDI     LOW T2H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        LDI     HIGH (121)
        PHI     R9
        LDI     LOW (121)
        PLO     R9
        SEP     R4
        WORD    MUL16
        GLO     RD
        PLO     R8
        GHI     RD
        PHI     R8
        SEP     R4
        WORD    DIV32
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        LDI     LOW T1H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     RB
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        GHI     RB
        STR     R2
        GHI     R8
        ADC
        PHI     R8
        LDI     LOW BASEH
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     LOW BASEH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        ANI     080H
        LBZ     CL54
        LDI     0
        LBR     CL56
CL54    GHI     R8
        LBNZ    CL55
        GLO     R8
        SMI     255
        LBNF    CL57
        LBZ     CL57
CL55    LDI     255
        LBR     CL56
CL57    GLO     R8
CL56    NOP
        STR     R2
        LDI     LOW YF
        PLO     RC
        LDX
        STR     RC
        LBR     YL53
YL52    LDI     255
        STR     R2
        LDI     LOW YF
        PLO     RC
        LDX
        STR     RC
YL53    NOP
        LDI     LOW EHH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     R8
        ADI     0
        PLO     R8
        GHI     R8
        ADCI    0
        PHI     R8
        GHI     R8
        ANI     080H
        LBNZ    YL59
        GHI     R8
        LBNZ    YL58
        GLO     R8
        LBZ     YL59
YL58    NOP
        GLO     R8
        PLO     RD
        GHI     R8
        PHI     RD
        LDI     LOW T2H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        LDI     HIGH (121)
        PHI     R9
        LDI     LOW (121)
        PLO     R9
        SEP     R4
        WORD    MUL16
        GLO     RD
        PLO     R8
        GHI     RD
        PHI     R8
        SEP     R4
        WORD    DIV32
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RB
        SHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        LDI     LOW T1H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     RB
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        GHI     RB
        STR     R2
        GHI     R8
        ADC
        PHI     R8
        LDI     LOW BASEH
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     LOW BASEH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        ANI     080H
        LBZ     CL61
        LDI     0
        LBR     CL63
CL61    GHI     R8
        LBNZ    CL62
        GLO     R8
        SMI     255
        LBNF    CL64
        LBZ     CL64
CL62    LDI     255
        LBR     CL63
CL64    GLO     R8
CL63    NOP
        STR     R2
        LDI     LOW YN
        PLO     RC
        LDX
        STR     RC
        LBR     YL60
YL59    LDI     255
        STR     R2
        LDI     LOW YN
        PLO     RC
        LDX
        STR     RC
YL60    NOP
        LDI     LOW A2
        PLO     RC
        LDN     RC
        PLO     R9
        ANI     080H
        BZ      VP3
        LDI     0FFH
VP3     PHI     R9
        LDI     HIGH (6283)
        PHI     R8
        LDI     LOW (6283)
        PLO     R8
        SEP     R4
        WORD    MULS
        GLO     RB
        SMI     019H
        PLO     RB
        GHI     RB
        SMBI    09AH
        PHI     RB
        GLO     RA
        SMBI    4
        PLO     RA
        GHI     RA
        SMBI    0
        PHI     RA
        GHI     RA
        ANI     080H
        STR     R2
        LDI     LOW NEG
        PLO     RC
        LDX
        STR     RC
        LBZ     VP4
        GLO     RB
        SDI     0
        PLO     RB
        GHI     RB
        SDBI    0
        PHI     RB
        GLO     RA
        SDBI    0
        PLO     RA
        GHI     RA
        SDBI    0
        PHI     RA
VP4     NOP
        LDI     LOW T2H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        SEP     R4
        WORD    DIV32
        GHI     RB
        ANI     080H
        BZ      VP5
        LDI     07DH
        PHI     RB
        LDI     0
        PLO     RB
VP5     NOP
        LDI     LOW NEG
        PLO     RC
        LDN     RC
        LBZ     VP6
        GLO     RB
        SDI     0
        PLO     RB
        GHI     RB
        SDBI    0
        PHI     RB
VP6     NOP
        LDI     LOW W0H
        PLO     RC
        GHI     RB
        STR     RC
        INC     RC
        GLO     RB
        STR     RC
        LDI     0
        PHI     RA
        PLO     RA
        LDI     HIGH (50266)
        PHI     RB
        LDI     LOW (50266)
        PLO     RB
        LDI     LOW T2H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        SEP     R4
        WORD    DIV32
        LDI     LOW DWH
        PLO     RC
        GHI     RB
        STR     RC
        INC     RC
        GLO     RB
        STR     RC
        LDI     LOW EQ2
        PLO     RC
        LDN     RC
        ANI     1
        STR     R2
        LDI     LOW PHASE
        PLO     RC
        LDX
        STR     RC
        LDI     LOW EHH
        PLO     RC
        LDA     RC
        PHI     RB
        LDN     RC
        PLO     RB
        GHI     RB
        ANI     080H
        BZ      VP7
        LDI     LOW BAR0
        PLO     RC
        LDI     0
        STR     RC
        LBR     VP8
VP7     NOP
        LDI     LOW EHH
        PLO     RC
        LDA     RC
        PHI     RB
        LDN     RC
        PLO     RB
        LDI     0
        PHI     RA
        PLO     RA
        LDI     HIGH (50)
        PHI     R8
        LDI     LOW (50)
        PLO     R8
        SEP     R4
        WORD    DIV32
        GHI     RB
        BNZ     BV65a
        GLO     RB
        SMI     19
        BNF     BV65b
BV65a     LDI     18
        PLO     RB
BV65b     GLO     RB
        STR     R2
        LDI     LOW BAR0
        PLO     RC
        LDX
        STR     RC
VP8     NOP
        LDI     LOW VKH
        PLO     RC
        LDA     RC
        PHI     RB
        LDN     RC
        PLO     RB
        LDI     0
        PHI     RA
        PLO     RA
        LDI     HIGH (20)
        PHI     R8
        LDI     LOW (20)
        PLO     R8
        SEP     R4
        WORD    DIV32
        GHI     RB
        BNZ     BV66a
        GLO     RB
        SMI     19
        BNF     BV66b
BV66a     LDI     18
        PLO     RB
BV66b     GLO     RB
        STR     R2
        LDI     LOW BAR1
        PLO     RC
        LDX
        STR     RC
        LDI     LOW HFH
        PLO     RC
        LDA     RC
        PHI     RB
        LDN     RC
        PLO     RB
        LDI     0
        PHI     RA
        PLO     RA
        LDI     HIGH (780)
        PHI     R8
        LDI     LOW (780)
        PLO     R8
        SEP     R4
        WORD    DIV32
        GHI     RB
        BNZ     BV67a
        GLO     RB
        SMI     19
        BNF     BV67b
BV67a     LDI     18
        PLO     RB
BV67b     GLO     RB
        STR     R2
        LDI     LOW BAR2
        PLO     RC
        LDX
        STR     RC
        LDI     LOW SFH
        PLO     RC
        LDA     RC
        PHI     RB
        LDN     RC
        PLO     RB
        GHI     RB
        ANI     080H
        BZ      BV68
        GLO     RB
        SDI     0
        PLO     RB
        GHI     RB
        SDBI    0
        PHI     RB
BV68    NOP
        LDI     0
        PHI     RA
        PLO     RA
        LDI     HIGH (500)
        PHI     R8
        LDI     LOW (500)
        PLO     R8
        SEP     R4
        WORD    DIV32
        GHI     RB
        BNZ     BV69a
        GLO     RB
        SMI     19
        BNF     BV69b
BV69a     LDI     18
        PLO     RB
BV69b     GLO     RB
        STR     R2
        LDI     LOW BAR3
        PLO     RC
        LDX
        STR     RC
        SEP     R5
INSTR   NOP
        LDI     LOW EHH
        PLO     RC
        LDA     RC
        PHI     RB
        LDN     RC
        PLO     RB
        GHI     RB
        ANI     080H
        STR     R2
        LDI     LOW NEG
        PLO     RC
        LDX
        STR     RC
        BZ      IN1
        GLO     RB
        SDI     0
        PLO     RB
        GHI     RB
        SDBI    0
        PHI     RB
IN1     LDI     0
        PHI     RA
        PLO     RA
        LDI     HIGH (10)
        PHI     R8
        LDI     LOW (10)
        PLO     R8
        SEP     R4
        WORD    DIV32
        LDI     0
        PHI     RA
        PLO     RA
        LDI     HIGH (10)
        PHI     R8
        LDI     LOW (10)
        PLO     R8
        SEP     R4
        WORD    DIV32
        GLO     RA
        ADI     30H
        STR     R2
        LDI     LOW ES+3
        PLO     RC
        LDX
        STR     RC
        GLO     RB
        PLO     R8
        GHI     RB
        PHI     R8
        SEP     R4
        WORD    DEC5
        LDI     LOW NB+3
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW ES+0
        PLO     RC
        LDX
        STR     RC
        LDI     LOW NB+4
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW ES+1
        PLO     RC
        LDX
        STR     RC
        LDI     '.'
        STR     R2
        LDI     LOW ES+2
        PLO     RC
        LDX
        STR     RC
        LDI     LOW NEG
        PLO     RC
        LDN     RC
        LBZ     IN2
        LDI     LOW ES+0
        PLO     RC
        LDN     RC
        XRI     32
        LBNZ    IN2
        LDI     '-'
        STR     R2
        LDI     LOW ES+0
        PLO     RC
        LDX
        STR     RC
IN2     NOP
        LDI     HIGH (491)
        PHI     RD
        LDI     LOW (491)
        PLO     RD
        LDI     HIGH (ES)
        PHI     RB
        LDI     LOW (ES)
        PLO     RB
        LDI     4
        PLO     R8
        SEP     R4
        WORD    PUTS
        LDI     LOW VKH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        SEP     R4
        WORD    DEC5
        LDI     HIGH (511)
        PHI     RD
        LDI     LOW (511)
        PLO     RD
        LDI     HIGH (NB+2)
        PHI     RB
        LDI     LOW (NB+2)
        PLO     RB
        LDI     3
        PLO     R8
        SEP     R4
        WORD    PUTS
        LDI     LOW HFH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        SEP     R4
        WORD    DEC5
        LDI     HIGH (571)
        PHI     RD
        LDI     LOW (571)
        PLO     RD
        LDI     HIGH (NB+0)
        PHI     RB
        LDI     LOW (NB+0)
        PLO     RB
        LDI     5
        PLO     R8
        SEP     R4
        WORD    PUTS
        LDI     LOW SFH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        ANI     080H
        STR     R2
        LDI     LOW NEG
        PLO     RC
        LDX
        STR     RC
        BZ      SP70
        GLO     R8
        SDI     0
        PLO     R8
        GHI     R8
        SDBI    0
        PHI     R8
SP70    NOP
        SEP     R4
        WORD    DEC5
        SEP     R4
        WORD    SIGNF
        LDI     HIGH (591)
        PHI     RD
        LDI     LOW (591)
        PLO     RD
        LDI     HIGH (NB+0)
        PHI     RB
        LDI     LOW (NB+0)
        PLO     RB
        LDI     6
        PLO     R8
        SEP     R4
        WORD    PUTS
        SEP     R5
SIGNF   NOP
        LDI     LOW NB+4
        PLO     RC
        LDI     5
        PLO     R8
SG1     LDN     RC
        INC     RC
        STR     RC
        DEC     RC
        DEC     RC
        DEC     R8
        GLO     R8
        BNZ     SG1
        LDI     LOW NB
        PLO     RC
        LDI     32
        STR     RC
        LDI     LOW NEG
        PLO     RC
        LDN     RC
        LBZ     SG4
        LDI     LOW NB+1
        PLO     RC
SG2     LDN     RC
        XRI     32
        LBNZ    SG3
        INC     RC
        LBR     SG2
SG3     DEC     RC
        LDI     '-'
        STR     RC
SG4     SEP     R5
SHANG   NOP
        LDI     LOW P
        PLO     RC
        LDN     RC
        SHL
        SHL
        SHL
        ADI     LOW ANGT
        PLO     RB
        LDI     HIGH ANGT
        ADCI    0
        PHI     RB
        LDI     HIGH (654)
        PHI     RD
        LDI     LOW (654)
        PLO     RD
        LDI     7
        PLO     R8
        SEP     R4
        WORD    PUTS
        SEP     R5
SHGEAR  NOP
        LDI     HIGH (GUPT)
        PHI     RB
        LDI     LOW (GUPT)
        PLO     RB
        LDI     LOW G
        PLO     RC
        LDN     RC
        BZ      GG2
        LDI     HIGH (GDNT)
        PHI     RB
        LDI     LOW (GDNT)
        PLO     RB
GG2     NOP
        LDI     HIGH (670)
        PHI     RD
        LDI     LOW (670)
        PLO     RD
        LDI     7
        PLO     R8
        SEP     R4
        WORD    PUTS
        SEP     R5
SHBRK   NOP
        LDI     HIGH (BSHT)
        PHI     RB
        LDI     LOW (BSHT)
        PLO     RB
        LDI     LOW B
        PLO     RC
        LDN     RC
        BZ      SB2
        LDI     HIGH (BOPT)
        PHI     RB
        LDI     LOW (BOPT)
        PLO     RB
SB2     NOP
        LDI     HIGH (814)
        PHI     RD
        LDI     LOW (814)
        PLO     RD
        LDI     7
        PLO     R8
        SEP     R4
        WORD    PUTS
        SEP     R5
GUIDE   NOP
        LDI     LOW EHH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        ANI     080H
        LBNZ    GU4
        GHI     R8
        LBNZ    GU0
        GLO     R8
        LBZ     GU4
GU0     GLO     R8
        ADI     50
        PLO     R8
        GHI     R8
        ADCI    0
        PHI     R8
        LDI     HIGH (TNT)
        PHI     RB
        LDI     LOW (TNT)
        PLO     RB
        SEP     R4
        WORD    TAB16
        GHI     R9
        ANI     080H
        LBNZ    GU2
        GHI     R9
        LBNZ    GU0a
        GLO     R9
        LBZ     GU2
GU0a    NOP
        SEP     R4
        WORD    MUL16
        GHI     RB
        PLO     R8
        GLO     RA
        PHI     R8
        GLO     R8
        PLO     RD
        GHI     R8
        PHI     RD
        LDI     HIGH (294)
        PHI     R9
        LDI     LOW (294)
        PLO     R9
        SEP     R4
        WORD    MUL16
        GLO     RB
        PLO     RF
        LDI     LOW HFH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     RB
        SDI     0
        GHI     RB
        STR     R2
        GLO     R8
        SMB
        GLO     RA
        STR     R2
        GHI     R8
        SMB
        GHI     RA
        SDBI    0
        LBNF    GU1a
        LBR     GU1
GU1a    NOP
        GLO     RD
        PLO     R8
        GHI     RD
        PHI     R8
        LDI     HIGH (223)
        PHI     R9
        LDI     LOW (223)
        PLO     R9
        SEP     R4
        WORD    MUL16
        LDI     LOW HFH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     RB
        SDI     0
        GHI     RB
        STR     R2
        GLO     R8
        SMB
        GLO     RA
        STR     R2
        GHI     R8
        SMB
        GHI     RA
        SDBI    0
        LBNF    GU2
        LDI     3
        LBR     GUS
GU1     LDI     1
        LBR     GUS
GU2     LDI     2
        LBR     GUS
GU4     LDI     4
GUS     STR     R2
        PLO     R9
        LDI     LOW J1
        PLO     RC
        LDN     RC
        SEX     R2
        XOR
        LBZ     GUP
        GLO     R9
        STR     RC
        GLO     R9
        SMI     1
        LBNZ    GU5
        LDI     HIGH (6028H)
        PHI     RF
        LDI     LOW (6028H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     LOW SNDT
        PLO     RC
        LDI     2
        STR     RC
        LBR     GUP
GU5     GLO     R9
        SMI     2
        LBNZ    GUP
        LDI     HIGH (2028H)
        PHI     RF
        LDI     LOW (2028H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     LOW SNDT
        PLO     RC
        LDI     2
        STR     RC
GUP     NOP
        LDI     LOW J1
        PLO     RC
        LDN     RC
        SMI     1
        SHL
        SHL
        SHL
        SHL
        ADI     LOW GTX
        PLO     RB
        LDI     HIGH GTX
        ADCI    0
        PHI     RB
        LDI     HIGH (734)
        PHI     RD
        LDI     LOW (734)
        PLO     RD
        LDI     16
        PLO     R8
        SEP     R4
        WORD    PUTS
GUX     SEP     R5
REFR    NOP
        LDI     LOW RFV
        PLO     RC
        LDN     RC
        ADI     1
        STR     RC
        SMI     11
        LBNF    RF1
        LDI     LOW RFV
        PLO     RC
        LDI     1
        STR     RC
RF1     NOP
        LDI     LOW RFV
        PLO     RC
        LDN     RC
        PLO     R8
        SMI     1
        SHL
        SHL
        ADI     LOW SIG
        PLO     RC
        LDI     0FFH
        STR     RC
        LDI     LOW RFI
        PLO     RC
        LDN     RC
        ADI     1
        STR     RC
        SMI     21
        LBNF    RF2
        LDI     LOW RFI
        PLO     RC
        LDI     12
        STR     RC
RF2     NOP
        LDI     LOW RFV
        PLO     RC
        LDN     RC
        PLO     R8
        LDI     0
        PHI     R8
        LDI     HIGH (40)
        PHI     R9
        LDI     LOW (40)
        PLO     R9
        SEP     R4
        WORD    MUL16
        GLO     RB
        ADI     LOW SH
        PLO     RA
        GHI     RB
        ADCI    HIGH SH
        PHI     RA
        LDI     40
        PLO     R8
RZ71    LDI     0
        STR     RA
        INC     RA
        DEC     R8
        GLO     R8
        BNZ     RZ71
        LDI     LOW RFI
        PLO     RC
        LDN     RC
        PLO     R8
        LDI     0
        PHI     R8
        LDI     HIGH (40)
        PHI     R9
        LDI     LOW (40)
        PLO     R9
        SEP     R4
        WORD    MUL16
        GLO     RB
        ADI     LOW SH
        PLO     RA
        GHI     RB
        ADCI    HIGH SH
        PHI     RA
        LDI     40
        PLO     R8
RZ72    LDI     0
        STR     RA
        INC     RA
        DEC     R8
        GLO     R8
        BNZ     RZ72
        SEP     R4
        WORD    SHANG
        SEP     R4
        WORD    SHGEAR
        SEP     R4
        WORD    SHBRK
        SEP     R5
KEYS    LDI     041H
        PHI     RA
        LDI     0A8H
        PLO     RA
        LDN     RA
        LBZ     KY0
        LDI     0
        STR     RA
        LDI     LOW ABORT
        PLO     RC
        LDI     1
        STR     RC
KY0     LDI     041H
        PHI     RA
        LDI     0A3H
        PLO     RA
        LDN     RA
        LBZ     KYX
        PLO     R9
        LDI     0
        STR     RA
        GLO     R9
        XRI     082H
        LBNZ    KY1
        LDI     LOW P
        PLO     RC
        LDN     RC
        SMI     9
        LBDF    KYX
        LDI     LOW P
        PLO     RC
        LDN     RC
        ADI     1
        STR     R2
        LDI     LOW P
        PLO     RC
        LDX
        STR     RC
        SEP     R4
        WORD    SHANG
        LDI     HIGH (3028H)
        PHI     RF
        LDI     LOW (3028H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     LOW SNDT
        PLO     RC
        LDI     1
        STR     RC
        LBR     KYX
KY1     GLO     R9
        XRI     085H
        LBNZ    KY2
        LDI     LOW P
        PLO     RC
        LDN     RC
        LBZ     KYX
        SMI     1
        STR     R2
        LDI     LOW P
        PLO     RC
        LDX
        STR     RC
        SEP     R4
        WORD    SHANG
        LDI     HIGH (3828H)
        PHI     RF
        LDI     LOW (3828H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     LOW SNDT
        PLO     RC
        LDI     1
        STR     RC
        LBR     KYX
KY2     GLO     R9
        ANI     0DFH
        XRI     'G'
        LBNZ    KY3
        LDI     LOW G
        PLO     RC
        LDN     RC
        LBNZ    KYX
        LDI     LOW G
        PLO     RC
        LDI     1
        STR     RC
        SEP     R4
        WORD    SHGEAR
        LDI     HIGH (5028H)
        PHI     RF
        LDI     LOW (5028H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     LOW SNDT
        PLO     RC
        LDI     3
        STR     RC
        LBR     KYX
KY3     GLO     R9
        ANI     0DFH
        XRI     'B'
        LBNZ    KYX
        LDI     LOW B
        PLO     RC
        LDN     RC
        XRI     1
        STR     R2
        LDI     LOW B
        PLO     RC
        LDX
        STR     RC
        SEP     R4
        WORD    SHBRK
        LDI     HIGH (4428H)
        PHI     RF
        LDI     LOW (4428H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     LOW SNDT
        PLO     RC
        LDI     2
        STR     RC
KYX     SEP     R5
WAIT1   NOP
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    KEYS
        SEP     R5
WAITF   NOP
WF1     BN1     WF1
WF2     B1      WF2
        LDI     LOW QRH
        PLO     RC
        LDA     RC
        PHI     RF
        LDN     RC
        PLO     RF
        LDI     QCAP
        PLO     RA
QF1     NOP
        LDI     LOW QWH
        PLO     RC
        LDA     RC
        STR     R2
        GHI     RF
        XOR
        LBNZ    QF2
        LDN     RC
        STR     R2
        GLO     RF
        XOR
        LBZ     QFE
QF2     B1      QFS
        LDA     RF
        PHI     R9
        LDA     RF
        PLO     R9
        LDA     RF
        STR     R9
        DEC     RA
        GLO     RA
        LBNZ    QF1
QFS     NOP
        LDI     LOW QRH
        PLO     RC
        GHI     RF
        STR     RC
        INC     RC
        GLO     RF
        STR     RC
        LDI     0
        STR     R2
        LDI     LOW QE
        PLO     RC
        LDX
        STR     RC
        SEP     R5
QFE     NOP
        LDI     HIGH (QB)
        PHI     RF
        LDI     LOW (QB)
        PLO     RF
        LDI     LOW QRH
        PLO     RC
        GHI     RF
        STR     RC
        INC     RC
        GLO     RF
        STR     RC
        LDI     LOW QWH
        PLO     RC
        GHI     RF
        STR     RC
        INC     RC
        GLO     RF
        STR     RC
        LDI     LOW QE
        PLO     RC
        LDI     1
        STR     RC
        SEP     R5
QFULL   NOP
        SEP     R4
        WORD    WAITF
        LDI     LOW QE
        PLO     RC
        LDN     RC
        LBZ     QFULL
        SEP     R5
SNDTK   NOP
        LDI     LOW SNDT
        PLO     RC
        LDN     RC
        LBZ     STX
        SMI     1
        STR     RC
        LBNZ    STX
        LDI     HIGH (0080H)
        PHI     RF
        LDI     LOW (0080H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
STX     SEP     R5
PHYS    NOP
        LDI     LOW P
        PLO     RC
        LDN     RC
        ADI     LOW PA2
        PLO     RA
        LDI     HIGH PA2
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     LOW A2
        PLO     RC
        LDX
        STR     RC
        LDI     LOW VKH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        LBNZ    PH1
        GLO     R8
        SMI     170
        LBDF    PH1
        SDI     0
        PLO     R8
        LDI     0
        PHI     R8
        LDI     HIGH (171)
        PHI     R9
        LDI     LOW (171)
        PLO     R9
        SEP     R4
        WORD    MUL16
        GHI     RB
        STR     R2
        LDI     LOW A2
        PLO     RC
        LDN     RC
        ADD
        PLO     R9
        SMI     101
        LBNF    PH0
        LDI     100
        PLO     R9
PH0     GLO     R9
        STR     R2
        LDI     LOW A2
        PLO     RC
        LDX
        STR     RC
PH1     NOP
        LDI     LOW VKH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     R8
        PLO     R9
        GHI     R8
        PHI     R9
        SEP     R4
        WORD    MUL16
        GLO     RA
        PHI     R8
        GHI     RB
        PLO     R8
        LDI     HIGH (69)
        PHI     R9
        LDI     LOW (69)
        PLO     R9
        SEP     R4
        WORD    MUL16
        GLO     RA
        PHI     RD
        GHI     RB
        PLO     RD
        GLO     RD
        PLO     RF
        GHI     RD
        PHI     RF
        LDI     LOW G
        PLO     RC
        LDN     RC
        LBZ     PH2
        GLO     RD
        PLO     R8
        GHI     RD
        PHI     R8
        LDI     HIGH (77)
        PHI     R9
        LDI     LOW (77)
        PLO     R9
        SEP     R4
        WORD    MUL16
        GHI     RB
        STR     R2
        GLO     RF
        ADD
        PLO     RF
        GLO     RA
        STR     R2
        GHI     RF
        ADC
        PHI     RF
PH2     NOP
        LDI     LOW B
        PLO     RC
        LDN     RC
        LBZ     PH3
        GLO     RD
        STR     R2
        GLO     RF
        ADD
        PLO     RF
        GHI     RD
        STR     R2
        GHI     RF
        ADC
        PHI     RF
PH3     NOP
        GLO     RF
        PLO     RD
        GHI     RF
        PHI     RD
        LDI     HIGH (SDVT)
        PHI     RB
        LDI     LOW (SDVT)
        PLO     RB
        SEP     R4
        WORD    TAB16
        LDI     LOW VUH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     R9
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        GHI     R9
        STR     R2
        GHI     R8
        ADC
        PHI     R8
        GLO     RD
        STR     R2
        GLO     R8
        SM
        PLO     R8
        GHI     RD
        STR     R2
        GHI     R8
        SMB
        PHI     R8
        ANI     080H
        LBNZ    PH4
        GHI     R8
        SMI     HIGH (64*50)
        LBDF    PH5
PH4     LDI     HIGH (64*50)
        PHI     R8
        LDI     0
        PLO     R8
PH5     NOP
        LDI     LOW VUH
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        GLO     R8
        ADI     32
        PLO     R8
        GHI     R8
        ADCI    0
        PHI     R8
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        LDI     LOW VKH
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     HIGH (SFPT)
        PHI     RB
        LDI     LOW (SFPT)
        PLO     RB
        SEP     R4
        WORD    TAB16
        LDI     LOW VKH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        SEP     R4
        WORD    MULS
        GHI     RA
        SHL
        GHI     RA
        RSHR
        PHI     RA
        GLO     RA
        RSHR
        PLO     RA
        GHI     RB
        RSHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RA
        SHL
        GHI     RA
        RSHR
        PHI     RA
        GLO     RA
        RSHR
        PLO     RA
        GHI     RB
        RSHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RA
        SHL
        GHI     RA
        RSHR
        PHI     RA
        GLO     RA
        RSHR
        PLO     RA
        GHI     RB
        RSHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        GHI     RA
        SHL
        GHI     RA
        RSHR
        PHI     RA
        GLO     RA
        RSHR
        PLO     RA
        GHI     RB
        RSHR
        PHI     RB
        GLO     RB
        RSHR
        PLO     RB
        LDI     LOW SFH
        PLO     RC
        GHI     RB
        STR     RC
        INC     RC
        GLO     RB
        STR     RC
        LDI     HIGH (SHTT)
        PHI     RB
        LDI     LOW (SHTT)
        PLO     RB
        SEP     R4
        WORD    TAB16
        LDI     LOW VKH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        SEP     R4
        WORD    MULS
        GHI     RA
        ANI     080H
        BZ      PHE
        LDI     0FFH
PHE     NOP
        STR     R2
        LDI     LOW NB+6
        PLO     RC
        LDX
        STR     RC
        LDI     LOW HQ0
        PLO     RC
        LDN     RC
        STR     R2
        GHI     RB
        SD
        STR     RC
        DEC     RC
        LDN     RC
        STR     R2
        GLO     RA
        SDB
        STR     RC
        DEC     RC
        LDN     RC
        STR     R2
        GHI     RA
        SDB
        STR     RC
        LDI     LOW NB+6
        PLO     RC
        LDN     RC
        STR     R2
        LDI     0
        SMB
        ANI     080H
        LBZ     PH6
        LDI     LOW HQ2
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW HQ1
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW HQ0
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW IDX
        PLO     RC
        LDI     1
        STR     RC
PH6     NOP
        LDI     HIGH (CETT)
        PHI     RB
        LDI     LOW (CETT)
        PLO     RB
        SEP     R4
        WORD    TAB16
        LDI     LOW VKH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        SEP     R4
        WORD    MUL16
        LDI     LOW EQ0
        PLO     RC
        LDN     RC
        STR     R2
        GHI     RB
        SD
        STR     RC
        DEC     RC
        LDN     RC
        STR     R2
        GLO     RA
        SDB
        STR     RC
        DEC     RC
        LDN     RC
        STR     R2
        GHI     RA
        SDB
        STR     RC
        DEC     RC
        LDN     RC
        SMBI    0
        STR     RC
        LDI     LOW TQL
        PLO     RC
        LDN     RC
        ADI     1
        STR     RC
        DEC     RC
        LDN     RC
        ADCI    0
        STR     RC
        SEP     R5
DERIV   NOP
        LDI     LOW HQ2
        PLO     RC
        LDA     RC
        PHI     R8
        LDA     RC
        PLO     R8
        LDN     RC
        PLO     R9
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GLO     R9
        RSHR
        PLO     R9
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GLO     R9
        RSHR
        PLO     R9
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GLO     R9
        RSHR
        PLO     R9
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GLO     R9
        RSHR
        PLO     R9
        GLO     R8
        PHI     R8
        GLO     R9
        PLO     R8
        LDI     LOW HFH
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     LOW EQ3
        PLO     RC
        LDA     RC
        PHI     R8
        LDA     RC
        PLO     R8
        LDN     RC
        PHI     R9
        GHI     R8
        SHL
        GHI     R8
        RSHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R9
        RSHR
        PHI     R9
        GHI     R8
        SHL
        GHI     R8
        RSHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R9
        RSHR
        PHI     R9
        GHI     R8
        SHL
        GHI     R8
        RSHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R9
        RSHR
        PHI     R9
        GHI     R8
        SHL
        GHI     R8
        RSHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R9
        RSHR
        PHI     R9
        GHI     R9
        PLO     R9
        GLO     R8
        PHI     R9
        GHI     R8
        ANI     080H
        PLO     RF
        LBZ     DR1
        GLO     R9
        SDI     0
        PLO     R9
        GHI     R9
        SDBI    0
        PHI     R9
DR1     GLO     RF
        STR     R2
        LDI     LOW NEG
        PLO     RC
        LDX
        STR     RC
        LDI     HIGH (100)
        PHI     R8
        LDI     LOW (100)
        PLO     R8
        SEP     R4
        WORD    MUL16
        GHI     RB
        PLO     RB
        GLO     RA
        PHI     RB
        LDI     LOW NEG
        PLO     RC
        LDN     RC
        LBZ     DR2
        GLO     RB
        SDI     0
        PLO     RB
        GHI     RB
        SDBI    0
        PHI     RB
DR2     NOP
        LDI     LOW EHH
        PLO     RC
        GHI     RB
        STR     RC
        INC     RC
        GLO     RB
        STR     RC
        SEP     R5
PROF    NOP
        LDI     LOW EHH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     R8
        SDI     LOW 900
        PLO     R8
        GHI     R8
        SDBI    HIGH 900
        PHI     R8
        ANI     080H
        LBNZ    PRX
        LDI     HIGH (7)
        PHI     R9
        LDI     LOW (7)
        PLO     R9
        SEP     R4
        WORD    MUL16
        LDI     HIGH (200)
        PHI     R8
        LDI     LOW (200)
        PLO     R8
        SEP     R4
        WORD    DIV32
        GHI     RB
        LBNZ    PRX
        GLO     RB
        SMI     40
        LBDF    PRX
        GLO     RB
        SHL
        ADI     LOW PRF
        PLO     RA
        LDI     HIGH PRF
        ADCI    0
        PHI     RA
        LDI     LOW HFH
        PLO     RC
        LDN     RC
        STR     RA
        INC     RA
        LDI     LOW HFL
        PLO     RC
        LDN     RC
        STR     RA
PRX     SEP     R5
PROFD   NOP
        LDI     LOW ROW
        PLO     RC
        LDI     0
        STR     RC
PD1     NOP
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        SHL
        ADI     LOW PRF
        PLO     RA
        LDI     HIGH PRF
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        GHI     RB
        LBNZ    PD2
        GLO     RB
        LBNZ    PD2
        LDI     99
        LBR     PD3
PD2     LDI     0
        PHI     RA
        PLO     RA
        LDI     HIGH (778)
        PHI     R8
        LDI     LOW (778)
        PLO     R8
        SEP     R4
        WORD    DIV32
        GLO     RB
        SMI     18
        LBNF    PD2a
        LDI     18
        PLO     RB
PD2a    GLO     RB
        SDI     20
PD3     NOP
        STR     R2
        LDI     LOW CC
        PLO     RC
        LDX
        STR     RC
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        ADI     80
        PLO     RD
        LDI     0
        ADCI    0
        PHI     RD
        LDI     2
        PLO     R8
PD4     NOP
        LDI     LOW CC
        PLO     RC
        LDN     RC
        STR     R2
        GLO     R8
        SM
        LBZ     PDY
        LBNF    PDS
        LDI     32
        LBR     PDP
PDY     LDI     250
        LBR     PDP
PDS     LDI     97
PDP     PLO     R7
        GLO     RD
        ADI     LOW SH
        PLO     RA
        GHI     RD
        ADCI    HIGH SH
        PHI     RA
        GLO     R7
        SEX     RA
        XOR
        SEX     R2
        LBZ     PK73
        GLO     R7
        STR     RA
        GLO     RD
        STR     R2
        GLO     RE
        ADD
        PLO     RA
        GHI     RD
        STR     R2
        GHI     RE
        ADC
        PHI     RA
        GLO     RA
        SMI     0C0H
        GHI     RA
        SMBI    0FBH
        LBNF    PN74
        GLO     RA
        SMI     0C0H
        PLO     RA
        GHI     RA
        SMBI    003H
        PHI     RA
PN74    NOP
        LDI     LOW QWH
        PLO     RC
        LDA     RC
        PHI     RF
        LDN     RC
        PLO     RF
        GHI     RA
        STR     RF
        INC     RF
        GLO     RA
        STR     RF
        INC     RF
        GLO     R7
        STR     RF
        INC     RF
        GLO     RF
        STR     RC
        DEC     RC
        GHI     RF
        STR     RC
        XRI     HIGH QEND
        LBNZ    PK73
        SEP     R4
        WORD    QFULL
PK73    NOP
        GLO     RD
        ADI     40
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        INC     R8
        GLO     R8
        SMI     21
        LBNZ    PD4
        LDI     LOW ROW
        PLO     RC
        LDN     RC
        ADI     1
        STR     RC
        SMI     40
        LBNZ    PD1
        LBR     EXIT
FLY     NOP
        LDI     LOW ABORT
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW RFV
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW RFI
        PLO     RC
        LDI     11
        STR     RC
        LDI     LOW P
        PLO     RC
        LDI     2
        STR     RC
        LDI     LOW G
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW B
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW J1
        PLO     RC
        LDI     99
        STR     RC
        LDI     LOW SNDT
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW IDX
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW TQH
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW TQL
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW ANIM
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW V0H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        LDI     LOW VUH
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     LOW H0H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        LDI     0
        PLO     R9
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R9
        SHLC
        PLO     R9
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R9
        SHLC
        PLO     R9
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R9
        SHLC
        PLO     R9
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        SHLC
        PHI     R8
        GLO     R9
        SHLC
        PLO     R9
        GLO     R9
        STR     R2
        LDI     LOW HQ2
        PLO     RC
        LDX
        STR     RC
        GHI     R8
        STR     R2
        LDI     LOW HQ1
        PLO     RC
        LDX
        STR     RC
        GLO     R8
        STR     R2
        LDI     LOW HQ0
        PLO     RC
        LDX
        STR     RC
        LDI     LOW E0H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        LDI     HIGH (10486)
        PHI     R9
        LDI     LOW (10486)
        PLO     R9
        SEP     R4
        WORD    MUL16
        LDI     LOW EQ3
        PLO     RC
        GHI     RA
        STR     RC
        INC     RC
        GLO     RA
        STR     RC
        INC     RC
        GHI     RB
        STR     RC
        INC     RC
        GLO     RB
        STR     RC
        LDI     HIGH (PRF)
        PHI     RA
        LDI     LOW (PRF)
        PLO     RA
        LDI     80
        PLO     R8
FY0     LDI     0
        STR     RA
        INC     RA
        DEC     R8
        GLO     R8
        BNZ     FY0
        SEP     R4
        WORD    DERIV
        LDI     LOW V0H
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        LDI     LOW VKH
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     LOW P
        PLO     RC
        LDN     RC
        ADI     LOW PA2
        PLO     RA
        LDI     HIGH PA2
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     LOW A2
        PLO     RC
        LDX
        STR     RC
        SEP     R4
        WORD    SHANG
        SEP     R4
        WORD    SHGEAR
        SEP     R4
        WORD    SHBRK
QLOOP   NOP
        SEP     R4
        WORD    PHYS
        SEP     R4
        WORD    DERIV
        SEP     R4
        WORD    KEYS
        LDI     LOW ABORT
        PLO     RC
        LDN     RC
        LBNZ    ABX
        LDI     LOW IDX
        PLO     RC
        LDN     RC
        LBNZ    TDOWN
        SEP     R4
        WORD    PROF
        SEP     R4
        WORD    VPAR
        SEP     R4
        WORD    REFR
        SEP     R4
        WORD    KEYS
        SEP     R4
        WORD    DRAWV
        SEP     R4
        WORD    KEYS
        SEP     R4
        WORD    INSTR
        SEP     R4
        WORD    GUIDE
        SEP     R4
        WORD    SNDTK
        LDI     LOW WCNT
        PLO     RC
        LDI     9
        STR     RC
QW      NOP
        SEP     R4
        WORD    WAIT1
        LDI     LOW WCNT
        PLO     RC
        LDN     RC
        SMI     1
        STR     RC
        LBNZ    QW
        LBR     QLOOP
ABX     NOP
        LDI     HIGH (0080H)
        PHI     RF
        LDI     LOW (0080H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LBR     EXIT
TDOWN   NOP
        LDI     LOW VKL
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW OVK
        PLO     RC
        LDX
        STR     RC
        LDI     LOW SFH
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW OSH
        PLO     RC
        LDX
        STR     RC
        LDI     LOW SFL
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW OSL
        PLO     RC
        LDX
        STR     RC
        LDI     LOW EHH
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW OEH
        PLO     RC
        LDX
        STR     RC
        LDI     LOW EHL
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW OEL
        PLO     RC
        LDX
        STR     RC
        LDI     LOW G
        PLO     RC
        LDN     RC
        STR     R2
        LDI     LOW OG
        PLO     RC
        LDX
        STR     RC
        LDI     LOW TQH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        GHI     R8
        SHR
        PHI     R8
        GLO     R8
        RSHR
        PLO     R8
        LDI     LOW OTH
        PLO     RC
        GHI     R8
        STR     RC
        INC     RC
        GLO     R8
        STR     RC
        LDI     LOW OOK
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW G
        PLO     RC
        LDN     RC
        LBZ     TDF
        LDI     LOW VKH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        LBNZ    TDF
        GLO     R8
        SMI     226
        LBDF    TDF
        LDI     LOW SFH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        ANI     080H
        LBNZ    TD1
        GLO     R8
        SMI     LOW 1701
        GHI     R8
        SMBI    HIGH 1701
        LBDF    TDF
TD1     NOP
        LDI     LOW EHH
        PLO     RC
        LDA     RC
        PHI     R8
        LDN     RC
        PLO     R8
        GHI     R8
        ANI     080H
        LBNZ    TD2
        GHI     R8
        LBNZ    TDF
        GLO     R8
        LBNZ    TDF
        LBR     TD3
TD2     GLO     R8
        SMI     LOW (-199)
        GHI     R8
        SMBI    HIGH (-199)
        LBNF    TDF
TD3     NOP
        LDI     LOW OOK
        PLO     RC
        LDI     1
        STR     RC
        LDI     LOW A2
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW HQ2
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW HQ1
        PLO     RC
        LDI     0
        STR     RC
        LDI     LOW HQ0
        PLO     RC
        LDI     128
        STR     RC
        LDI     6
        PLO     RD
RO1     GLO     RD
        STR     R2
        LDI     LOW FC
        PLO     RC
        LDX
        STR     RC
        SEP     R4
        WORD    DERIV
        SEP     R4
        WORD    VPAR
        SEP     R4
        WORD    DRAWV
        LDI     LOW FC
        PLO     RC
        LDN     RC
        SHL
        SHL
        SHL
        SDI     080H
        PHI     RF
        LDI     028H
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     LOW EQ1
        PLO     RC
        LDN     RC
        SMI     040H
        STR     RC
        DEC     RC
        LDN     RC
        SMBI    0
        STR     RC
        DEC     RC
        LDN     RC
        SMBI    0
        STR     RC
        LDI     LOW WCNT
        PLO     RC
        LDI     8
        STR     RC
RO2     NOP
        SEP     R4
        WORD    WAITF
        LDI     LOW WCNT
        PLO     RC
        LDN     RC
        SMI     1
        STR     RC
        LBNZ    RO2
        LDI     LOW FC
        PLO     RC
        LDN     RC
        SMI     1
        PLO     RD
        LBNZ    RO1
        LBR     TDE
TDF     NOP
        LDI     LOW ANIM
        PLO     RC
        LDI     1
        STR     RC
        LDI     6
        PLO     RD
CR1     GLO     RD
        ANI     1
        LBZ     CR2
        LDI     249
        LBR     CR3
CR2     LDI     226
CR3     NOP
        STR     R2
        LDI     LOW FC
        PLO     RC
        LDX
        STR     RC
        GLO     RD
        STR     R2
        LDI     LOW NB+7
        PLO     RC
        LDX
        STR     RC
        SEP     R4
        WORD    DRAWV
        LDI     LOW NB+7
        PLO     RC
        LDN     RC
        PLO     RD
        GLO     RD
        ADI     LOW CRN
        PLO     RA
        LDI     HIGH CRN
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     RF
        LDI     080H
        PLO     RF
        SEX     RF
        OUT     5
        SEX     R2
        LDI     HIGH (0080H)
        PHI     RF
        LDI     LOW (0080H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     LOW WCNT
        PLO     RC
        LDI     10
        STR     RC
CR4     NOP
        SEP     R4
        WORD    WAITF
        LDI     LOW WCNT
        PLO     RC
        LDN     RC
        SMI     1
        STR     RC
        LBNZ    CR4
        DEC     RD
        GLO     RD
        LBNZ    CR1
        LDI     LOW ANIM
        PLO     RC
        LDI     0
        STR     RC
TDE     NOP
        LDI     HIGH (0080H)
        PHI     RF
        LDI     LOW (0080H)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LDI     HIGH (0080H)
        PHI     RF
        LDI     LOW (0080H)
        PLO     RF
        SEX     RF
        OUT     5
        SEX     R2
        LBR     EXIT
SDVT
        WORD    65525,65528,65531,65533,0,3,5,8,11,13,16,19
        WORD    21,24,27,29,32,35,37,40,43,45,48,50
        WORD    53,56,58,61,63,66,69,71,74,76,79,82
        WORD    84,87,89,92,94,97,99,102,104,107,109,112
        WORD    114,117,119,122,124,127,129,131,134,136,139,141
        WORD    143,146,148,150,153,155,157,160,162,164,166,169
        WORD    171,173,175,177,180,182,184,186,188,190,192,194
        WORD    196,198,200,202,204,206,208,210,212,214,216,218
        WORD    220,222,223,225,227,229,230,232,234
SFPT
        WORD    65479,65494,65508,65522,0,14,28,42,57,71,85,99
        WORD    113,127,141,155,169,183,198,212,226,240,254,268
        WORD    281,295,309,323,337,351,365,378,392,406,419,433
        WORD    447,460,474,487,501,514,528,541,554,568,581,594
        WORD    607,620,633,646,659,672,685,698,711,723,736,748
        WORD    761,773,786,798,810,823,835,847,859,871,883,895
        WORD    906,918,930,941,953,964,975,987,998,1009,1020,1031
        WORD    1042,1053,1063,1074,1085,1095,1105,1116,1126,1136,1146,1156
        WORD    1166,1176,1185,1195,1204,1214,1223,1232,1242
SHTT
        WORD    65476,65491,65506,65521,0,15,30,45,60,75,90,106
        WORD    121,136,151,166,181,196,211,226,241,255,270,285
        WORD    300,315,330,345,359,374,389,403,418,433,447,462
        WORD    476,491,505,520,534,548,563,577,591,605,619,633
        WORD    647,661,675,689,703,717,730,744,758,771,785,798
        WORD    811,825,838,851,864,877,890,903,916,929,941,954
        WORD    966,979,991,1004,1016,1028,1040,1052,1064,1076,1088,1099
        WORD    1111,1122,1134,1145,1156,1168,1179,1190,1201,1211,1222,1233
        WORD    1243,1254,1264,1274,1284,1294,1304,1314,1324
CETT
        WORD    18630,18635,18638,18640,18641,18640,18638,18635,18630,18623,18615,18606
        WORD    18596,18584,18570,18555,18539,18521,18502,18482,18460,18436,18411,18385
        WORD    18358,18329,18299,18267,18234,18199,18163,18126,18087,18047,18006,17963
        WORD    17919,17873,17826,17778,17729,17678,17625,17572,17517,17461,17403,17344
        WORD    17284,17222,17159,17095,17029,16963,16894,16825,16754,16682,16609,16535
        WORD    16459,16382,16304,16224,16144,16062,15978,15894,15808,15722,15634,15544
        WORD    15454,15363,15270,15176,15081,14985,14887,14789,14689,14589,14487,14384
        WORD    14280,14175,14069,13961,13853,13744,13633,13522,13409,13296,13181,13066
        WORD    12949,12832,12713,12594,12473,12352,12230,12106,11982
TNT
        WORD    0,0,0,0,0,136,272,407,543,679,815,951
        WORD    1088,1224,1361,1498,1635,1772,1910,2048,2186,2325,2464,2603
        WORD    2743,2883,3024,3165,3306,3448,3591,3734,3878,4023,4168,4314
        WORD    4460,4607,4756,4904,5054,5204,5356,5508,5661,5816,5971,6127
        WORD    6284,6443,6603,6763,6925,7089,7253,7419,7586,7755,7925,8097
        WORD    8271,8445,8622,8800,8980,9162,9346,9532,9720,9909,10101,10295
        WORD    10492,10690,10891,11095,11301,11510,11721,11935,12153,12373,12596,12822
        WORD    13052,13285,13521,13762,14005,14253,14505,14761,15021,15285,15555,15828
        WORD    16107,16391,16680,16975,17275,17581,17893,18212,18537
PA2     BYTE    52,44,36,28,20,12,6,3,0,0FCH
CRN     BYTE    0,04H,07H,0AH,0DH,0FH,3FH
OT      BYTE    32,107,108,109,110,111,98
UT      BYTE    32,112,113,114,115,116,98
BT0     BYTE    120,120,120,120,120,120,120,120,120,120,120,120,120,120,120,120,120,120
BT1     BYTE    98,98,98,98,98,98,98,98,98,98,98,226,226,226,226,249,249,249
BT2     BYTE    97,97,97,97,97,97,97,97,97,97,97,97,97,97,97,97,97,97
BT3     BYTE    98,98,98,226,226,249,249,249,249,249,249,249,249,249,249,249,249,249
ANGT    BYTE    32,50,54,32,68,69,71,32
        BYTE    32,50,50,32,68,69,71,32
        BYTE    32,49,56,32,68,69,71,32
        BYTE    32,49,52,32,68,69,71,32
        BYTE    32,49,48,32,68,69,71,32
        BYTE    32,32,54,32,68,69,71,32
        BYTE    32,32,51,32,68,69,71,32
        BYTE    49,46,53,32,68,69,71,32
        BYTE    32,32,48,32,68,69,71,32
        BYTE    32,45,50,32,68,69,71,32
GUPT    BYTE    249,249,32,'U','P',32,32
GDNT    BYTE    98,98,32,'D','O','W','N'
BSHT    BYTE    98,98,32,'S','H','U','T'
BOPT    BYTE    226,226,32,'O','P','E','N'
GTX     BYTE    72,73,71,72,32,45,32,83,84,69,69,80,69,78,32,32
        BYTE    76,79,87,32,45,32,70,76,65,84,84,69,78,32,32,32
        BYTE    79,78,32,84,72,69,32,80,65,84,72,32,32,32,32,32
        BYTE    79,86,69,82,32,84,72,69,32,82,85,78,87,65,89,32
PRF     DS      80
SH      EQU     06000H
QB      EQU     06400H
QEND    EQU     07000H
QCAP    EQU     24
        END

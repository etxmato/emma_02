;=====================================================================
; BLITZ.ASM - BRICK BLITZ for the COMX-35 (1802 machine code, A18 syntax)
; An original bat-and-ball game.  Start: CALL(@4500).
;=====================================================================
PAGE    EQU     0F800H
CRAM    EQU     0F400H
R3ON    EQU     000C0H
R3OFF   EQU     000D0H
R4OFF   EQU     00080H
R5NORM  EQU     08088H
R5CMEM  EQU     08089H
LDCELL  EQU     00089H
K_UP    EQU     00082H
K_RIGHT EQU     00083H
K_LEFT  EQU     00084H
K_DOWN  EQU     00085H
K_ESC   EQU     00081H
K_CR    EQU     00080H
BGBUF   EQU     0A000H
QBUF    EQU     0A700H
CSAVE   EQU     09C00H
SHADOW  EQU     09000H
NEWMAP  EQU     09400H
NEWL    EQU     09800H
OLDL    EQU     09900H
MAP     EQU     08800H
OBJ     EQU     08C00H
LNC     EQU     08C40H
SHOT    EQU     08C50H
STACK   EQU     0AFF0H
SAVESP  EQU     0AA00H
RND     EQU     0AA02H
LASTK   EQU     0AA04H
RPT     EQU     0AA05H
QN      EQU     0AA06H
QR      EQU     0AA07H
QRO     EQU     0AA08H
SNDT    EQU     0AA09H
SNDS    EQU     0AA0AH
SNDW    EQU     0AA0BH
NSDT    EQU     0AA0DH
MUST    EQU     0AA0EH
MUSP    EQU     0AA0FH
MUTE    EQU     0AA11H
GOVER   EQU     0AA12H
SCORE   EQU     0AA13H
HISC    EQU     0AA19H
FRM     EQU     0AA1FH
LASTD   EQU     0AA21H
FCNT    EQU     0AA22H
FRESH   EQU     0AA23H
VCAP    EQU     0AA24H
DIRECT  EQU     0AA25H
TMPA    EQU     0AA26H
TMPB    EQU     0AA27H
TMPC    EQU     0AA28H
NN      EQU     0AA29H
ON      EQU     0AA2AH
SCD     EQU     0AA2BH
KEY     EQU     0AA2CH
SPH     EQU     0AA2DH
BX      EQU     0AA2EH
BY      EQU     0AA2FH
XA      EQU     0AA30H
YA      EQU     0AA31H
NX      EQU     0AA32H
NY      EQU     0AA33H
XS      EQU     0AA34H
YS      EQU     0AA35H
ANG     EQU     0AA36H
SPD     EQU     0AA37H
HITS    EQU     0AA38H
PX      EQU     0AA39H
PW      EQU     0AA3AH
CAUGHT  EQU     0AA3BH
CAUT    EQU     0AA3CH
LIVES   EQU     0AA3DH
ROUND   EQU     0AA3EH
BRK     EQU     0AA3FH
CAPT    EQU     0AA40H
CX      EQU     0AA41H
CY      EQU     0AA42H
CT      EQU     0AA43H
LOST    EQU     0AA44H
TX      EQU     0AA45H
TY      EQU     0AA46H
TS      EQU     0AA47H
TI      EQU     0AA48H
TJ      EQU     0AA49H
TK      EQU     0AA4AH
CNT     EQU     0AA4BH
ANIM    EQU     0AA4CH
MSGT    EQU     0AA4DH
VX      EQU     0AA4EH
VY      EQU     0AA4FH
TV      EQU     0AA50H
LVL     EQU     0AA51H
        ORG     4500H
START   SEX     R2
        GLO     R1
        STXD
        GHI     R1
        STXD
        GLO     R4
        STXD
        GHI     R4
        STXD
        GLO     R5
        STXD
        GHI     R5
        STXD
        GLO     R6
        STXD
        GHI     R6
        STXD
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
        SEX     R3
        DIS
        BYTE    23H
        LDI     HIGH (SCALL)
        PHI     R4
        LDI     LOW (SCALL)
        PLO     R4
        LDI     HIGH (SRET)
        PHI     R5
        LDI     LOW (SRET)
        PLO     R5
        LDI     HIGH (QP1)
        PHI     R1
        LDI     LOW (QP1)
        PLO     R1
        LDI     HIGH (SAVESP)
        PHI     RA
        LDI     LOW (SAVESP)
        PLO     RA
        GLO     R2
        STR     RA
        INC     RA
        GHI     R2
        STR     RA
        LDI     0
        PHI     R7
        LBR     INIT
        SEP     R3
SCALL   PHI     RF
        SEX     R2
        GHI     R6
        STXD
        GLO     R6
        STXD
        GHI     R3
        PHI     R6
        GLO     R3
        PLO     R6
        LDA     R6
        PHI     R3
        LDA     R6
        PLO     R3
        GHI     RF
        BR      SCALL-1
        SEP     R3
SRET    PHI     RF
        SEX     R2
        GHI     R6
        PHI     R3
        GLO     R6
        PLO     R3
        INC     R2
        LDA     R2
        PLO     R6
        LDN     R2
        PHI     R6
        GHI     RF
        BR      SRET-1
VIDINIT SEX     R3
        OUT     3
        BYTE    R3OFF
        LDI     HIGH (R4OFF)
        PHI     RF
        LDI     LOW (R4OFF)
        PLO     RF
        SEX     RF
        OUT     4
        LDI     HIGH (R5NORM)
        PHI     RF
        LDI     LOW (R5NORM)
        PLO     RF
        OUT     5
        LDI     HIGH (PAGE)
        PHI     RF
        LDI     LOW (PAGE)
        PLO     RF
        OUT     7
        SEX     R2
        SEP     R5
VIDON   SEX     R3
        OUT     3
        BYTE    R3ON
        SEX     R2
        SEP     R5
VIDOFF  SEX     R3
        OUT     3
        BYTE    R3OFF
        SEX     R2
        LDI     0CH
        PHI     RF
        LDI     0
        PLO     RF
VOF0    DEC     RF
        GHI     RF
        BNZ     VOF0
        SEP     R5
; WAITVB - return at the start of the non-display period
WAITVB
WV1     BN1     WV1
WV2     B1      WV2
        SEP     R5
CMEMON
        LDI     HIGH (PAGE+LDCELL)
        PHI     RA
        LDI     LOW (PAGE+LDCELL)
        PLO     RA
        GLO     RE
        STR     RA
        LDI     HIGH (R5CMEM)
        PHI     RF
        LDI     LOW (R5CMEM)
        PLO     RF
        SEX     RF
        OUT     5
        LDI     HIGH (LDCELL)
        PHI     RF
        LDI     LOW (LDCELL)
        PLO     RF
        OUT     6
        SEX     R2
        LDI     HIGH (CRAM)
        PHI     RB
        LDI     LOW (CRAM)
        PLO     RB
        SEP     R5
CMEMOFF
        LDI     HIGH (R5NORM)
        PHI     RF
        LDI     LOW (R5NORM)
        PLO     RF
        SEX     RF
        OUT     5
        SEX     R2
        SEP     R5
CHSAVE
        LDI     HIGH (CSAVE)
        PHI     RC
        LDI     LOW (CSAVE)
        PLO     RC
        LDI     0
        PLO     RE
CSV1
        SEP     R4
        WORD    CMEMON
        LDI     8
        PHI     RE
CSV2    LDA     RB
        STR     RC
        INC     RC
        GHI     RE
        SMI     1
        PHI     RE
        LBNZ    CSV2
        SEP     R4
        WORD    CMEMOFF
        INC     RE
        GLO     RE
        XRI     80H
        LBNZ    CSV1
        SEP     R5
CHREST
        LDI     HIGH (CSAVE)
        PHI     RC
        LDI     LOW (CSAVE)
        PLO     RC
        LBR     CHWR
CHLOAD
        LDI     HIGH (CHTAB)
        PHI     RC
        LDI     LOW (CHTAB)
        PLO     RC
CHWR    LDI     0
        PLO     RE
CLD1
        SEP     R4
        WORD    CMEMON
        LDI     8
        PHI     RE
CLD2    LDA     RC
        STR     RB
        INC     RB
        GHI     RE
        SMI     1
        PHI     RE
        LBNZ    CLD2
        SEP     R4
        WORD    CMEMOFF
        INC     RE
        GLO     RE
        XRI     80H
        LBNZ    CLD1
        SEP     R5
; CLRSCR - blank the page (display off)
CLRSCR
        LDI     HIGH (PAGE)
        PHI     RA
        LDI     LOW (PAGE)
        PLO     RA
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
CS1     LDI     20H
        STR     RA
        INC     RA
        DEC     RE
        GLO     RE
        LBNZ    CS1
        GHI     RE
        LBNZ    CS1
        SEP     R5
; POS - RE.1 = row, RE.0 = col -> RD = page address (uses RA)
POS     GHI     RE
        SHL
        ADI     LOW ROWTAB
        PLO     RA
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RD
        LDN     RA
        STR     R2
        GLO     RE
        ADD
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        SEP     R5
; PRT - RC = text, RD = page address, RF.0 = OR mask (80H = PCB).  Writes directly (display off)
PRT     LDA     RC
        LBZ     PRX
        STR     R2
        GLO     RF
        OR
        STR     RD
        INC     RD
        LBR     PRT
PRX     SEP     R5
; RAND - D = next pseudo-random byte (16-bit LFSR)
RAND
        LDI     HIGH (RND)
        PHI     RA
        LDI     LOW (RND)
        PLO     RA
        LDA     RA
        PHI     R7
        LDN     RA
        PLO     R7
        GHI     R7
        SHR
        PHI     R7
        GLO     R7
        SHRC
        PLO     R7
        LBNF    RD1
        GHI     R7
        XRI     0B4H
        PHI     R7
RD1     DEC     RA
        GHI     R7
        STR     RA
        INC     RA
        GLO     R7
        STR     RA
        LDI     0
        PHI     R7
        GLO     R7
        SEP     R5
GETKEY  BN3     GKN
        LBR     GK1
GKN
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        LBZ     GKX
        B2      GKH
        LDI     0
        STR     RA
        LBR     GKX
GKH
        LDI     HIGH (RPT)
        PHI     RB
        LDI     LOW (RPT)
        PLO     RB
        LDN     RB
        SMI     1
        STR     RB
        LBNZ    GKX
        LDI     5
        STR     RB
        LDN     RA
        SEP     R5
GKX     LDI     0
        SEP     R5
GK1     SEX     R2
        INP     3
        PLO     R7
        SMI     61H
        LBNF    GK2
        GLO     R7
        SMI     7BH
        LBDF    GK2
        GLO     R7
        SMI     20H
        PLO     R7
GK2
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R7
        SMI     82H
        LBNF    GK3
        SMI     4
        LBDF    GK3
        GLO     R7
        STR     RA
        LDI     HIGH (RPT)
        PHI     RB
        LDI     LOW (RPT)
        PLO     RB
        LDI     10
        STR     RB
GK3     GLO     R7
        SEP     R5
; SOUND - RC = tone word, D = frames, SNDS = sweep step
SOUND   PLO     RF
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    SNDQ
        GLO     RF
        PLO     R7
        LDI     HIGH (SNDT)
        PHI     RA
        LDI     LOW (SNDT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDW)
        PHI     RA
        LDI     LOW (SNDW)
        PLO     RA
        GHI     RC
        STR     RA
        INC     RA
        GLO     RC
        STR     RA
        SEX     RC
        OUT     4
        SEX     R2
        SEP     R5
SNDQ    SEP     R5
; NOISE - RC = noise word (high byte, low byte 80H), D = frames
NOISE   PLO     RF
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    SNDQ
        GLO     RF
        PLO     R7
        LDI     HIGH (NSDT)
        PHI     RA
        LDI     LOW (NSDT)
        PLO     RA
        GLO     R7
        STR     RA
        SEX     RC
        OUT     5
        SEX     R2
        SEP     R5
SNDTICK
        LDI     HIGH (SNDT)
        PHI     RA
        LDI     LOW (SNDT)
        PLO     RA
        LDN     RA
        LBZ     ST3
        SMI     1
        STR     RA
        LBNZ    ST2
        LDI     HIGH (R4OFF)
        PHI     RF
        LDI     LOW (R4OFF)
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
        LBR     ST3
ST2
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDN     RA
        LBZ     ST3
        STR     R2
        LDI     HIGH (SNDW)
        PHI     RA
        LDI     LOW (SNDW)
        PLO     RA
        LDN     RA
        ADD
        ANI     7FH
        STR     RA
        PHI     RF
        INC     RA
        LDN     RA
        PLO     RF
        SEX     RF
        OUT     4
        SEX     R2
ST3
        LDI     HIGH (NSDT)
        PHI     RA
        LDI     LOW (NSDT)
        PLO     RA
        LDN     RA
        LBZ     ST4
        SMI     1
        STR     RA
        LBNZ    ST4
        LDI     HIGH (R5NORM)
        PHI     RF
        LDI     LOW (R5NORM)
        PLO     RF
        SEX     RF
        OUT     5
        SEX     R2
ST4     SEP     R5
SILENCE
        LDI     HIGH (SNDT)
        PHI     RA
        LDI     LOW (SNDT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NSDT)
        PHI     RA
        LDI     LOW (NSDT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (R4OFF)
        PHI     RF
        LDI     LOW (R4OFF)
        PLO     RF
        SEX     RF
        OUT     4
        LDI     HIGH (R5NORM)
        PHI     RF
        LDI     LOW (R5NORM)
        PLO     RF
        OUT     5
        SEX     R2
        SEP     R5
QPRET   LDI     0
        PHI     R7
        SEP     R3
QP1     PLO     R7
        GHI     RE
        SHL
        ADI     LOW ROWTAB
        PLO     RC
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RC
        LDA     RC
        PHI     RD
        LDN     RC
        STR     R2
        GLO     RE
        ADD
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        GLO     RD
        PLO     RC
        GHI     RD
        ADI     0A8H
        PHI     RC
        GHI     R7
        LBZ     QP0
        GLO     R7
        STR     RC
QP0     GLO     R7
        LBNZ    QP2
        LDN     RC
        PLO     R7
QP2     GHI     RD
        ADI     98H
        PHI     RC
        GLO     RD
        PLO     RC
        GLO     R7
        STR     RC
        LDI     HIGH DIRECT
        PHI     RA
        LDI     LOW DIRECT
        PLO     RA
        LDN     RA
        LBZ     QP3
        GLO     R7
        STR     RD
        LBR     QPRET
QP3
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDN     RA
        SMI     250
        LBDF    QPRET
        LDN     RA
        ADI     1
        STR     RA
        SMI     1
        PLO     RC
        SHL
        PLO     RA
        LDI     0
        RSHL
        PHI     RA
        GLO     RC
        STR     R2
        GLO     RA
        ADD
        PLO     RA
        GHI     RA
        ADCI    HIGH QBUF
        PHI     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        INC     RA
        GLO     R7
        STR     RA
        LBR     QPRET
VBDRAW
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDN     RA
        LBZ     VBE
        PLO     R8
        STR     R2
        LDI     HIGH (VCAP)
        PHI     RA
        LDI     LOW (VCAP)
        PLO     RA
        LDN     RA
        SD
        LBNF    VBD2
        LDN     RA
        PLO     R8
VBD2
        LDI     HIGH (VCAP)
        PHI     RA
        LDI     LOW (VCAP)
        PLO     RA
        LDI     60
        STR     RA
        LDI     HIGH (QBUF)
        PHI     RA
        LDI     LOW (QBUF)
        PLO     RA
        LDI     0
        PLO     R9
VBQ     LDA     RA
        PHI     RD
        LDA     RA
        PLO     RD
        LDA     RA
        B1      VBQ2
        STR     RD
        INC     R9
        DEC     R8
        GLO     R8
        LBNZ    VBQ
        LBR     VBS
VBQ2    DEC     RA
        DEC     RA
        DEC     RA
VBS     GLO     RA
        PLO     RF
        GHI     RA
        PHI     RF
        GLO     R9
        STR     R2
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDN     RA
        SM
        LBZ     VBE
        PLO     R9
        PLO     R7
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RF
        PLO     RC
        GHI     RF
        PHI     RC
        LDI     HIGH (QBUF)
        PHI     RD
        LDI     LOW (QBUF)
        PLO     RD
        LDI     0
        PHI     R9
VBC     LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        DEC     R9
        GLO     R9
        LBNZ    VBC
        SEP     R5
VBE
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
PRQ     LDA     RB
        LBZ     PRQX
        STR     R2
        GLO     R8
        OR
        SEP     R1
        INC     RE
        LBR     PRQ
PRQX    SEP     R5
QFLUSH
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDN     RA
        LBZ     QFX
        PLO     R8
        LDI     HIGH (QBUF)
        PHI     RA
        LDI     LOW (QBUF)
        PLO     RA
QF1     LDA     RA
        PHI     RD
        LDA     RA
        PLO     RD
        LDA     RA
        STR     RD
        DEC     R8
        GLO     R8
        LBNZ    QF1
QFX
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (QR)
        PHI     RA
        LDI     LOW (QR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (QRO)
        PHI     RA
        LDI     LOW (QRO)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
COPYMEM LDA     RC
        STR     RD
        INC     RD
        DEC     RE
        GLO     RE
        LBNZ    COPYMEM
        GHI     RE
        LBNZ    COPYMEM
        SEP     R5
FILL    PLO     R7
FL1     GLO     R7
        STR     RD
        INC     RD
        DEC     RE
        GLO     RE
        LBNZ    FL1
        GHI     RE
        LBNZ    FL1
        SEP     R5
WAITN   PLO     R9
WN1
        SEP     R4
        WORD    WAITVB
        SEP     R4
        WORD    SNDTICK
        DEC     R9
        GLO     R9
        LBNZ    WN1
        SEP     R5
SPUT    PLO     R7
        GHI     RE
        SHL
        ADI     LOW ROWTAB
        PLO     RA
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RD
        LDN     RA
        STR     R2
        GLO     RE
        ADD
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        ADI     9CH
        PHI     RC
        GLO     RD
        PLO     RC
        GLO     R7
        STR     RC
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDN     RA
        SMI     80
        LBDF    SPX
        LDN     RA
        ADI     1
        STR     RA
        SMI     1
        PLO     RC
        SHL
        STR     R2
        GLO     RC
        ADD
        ADI     LOW NEWL
        PLO     RC
        LDI     HIGH NEWL
        PHI     RC
        GHI     RD
        STR     RC
        INC     RC
        GLO     RD
        STR     RC
        INC     RC
        GLO     R7
        STR     RC
SPX     SEP     R5
SYNC
        LDI     HIGH (ON)
        PHI     RA
        LDI     LOW (ON)
        PLO     RA
        LDN     RA
        LBZ     SY3
        PLO     R8
        LDI     HIGH (OLDL)
        PHI     RB
        LDI     LOW (OLDL)
        PLO     RB
SY1     LDA     RB
        PHI     RD
        LDA     RB
        PLO     RD
        INC     RB
        GHI     RD
        ADI     9CH
        PHI     RC
        GLO     RD
        PLO     RC
        LDN     RC
        LBNZ    SY2
        GHI     RD
        ADI     0A8H
        PHI     RC
        LDN     RC
        PLO     R7
        GHI     RD
        ADI     98H
        PHI     RC
        LDN     RC
        STR     R2
        GLO     R7
        XOR
        LBZ     SY2
        LDI     HIGH (QP2)
        PHI     R1
        LDI     LOW (QP2)
        PLO     R1
        SEP     R1
SY2
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD1
        LDN     RA
        LBZ     TKX1
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX1
TKD1    LDI     1
        STR     RA
TKX1
        DEC     R8
        GLO     R8
        LBNZ    SY1
SY3
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDN     RA
        LBZ     SY6
        PLO     R8
        LDI     HIGH (NEWL)
        PHI     RB
        LDI     LOW (NEWL)
        PLO     RB
SY4     LDA     RB
        PHI     RD
        LDA     RB
        PLO     RD
        INC     RB
        GHI     RD
        ADI     9CH
        PHI     RC
        GLO     RD
        PLO     RC
        LDN     RC
        LBZ     SY5
        PLO     R7
        LDI     0
        STR     RC
        GHI     RD
        ADI     98H
        PHI     RC
        LDN     RC
        STR     R2
        GLO     R7
        XOR
        LBZ     SY5
        LDI     HIGH (QP2)
        PHI     R1
        LDI     LOW (QP2)
        PLO     R1
        SEP     R1
SY5
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD2
        LDN     RA
        LBZ     TKX2
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX2
TKD2    LDI     1
        STR     RA
TKX2
        DEC     R8
        GLO     R8
        LBNZ    SY4
SY6
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ON)
        PHI     RA
        LDI     LOW (ON)
        PLO     RA
        GLO     R7
        STR     RA
        LBZ     SY8
        PLO     R8
        LDI     HIGH (NEWL)
        PHI     RB
        LDI     LOW (NEWL)
        PLO     RB
        LDI     HIGH (OLDL)
        PHI     RC
        LDI     LOW (OLDL)
        PLO     RC
SY7     LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        DEC     R8
        GLO     R8
        LBNZ    SY7
SY8
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
ADDSC   STR     R2
        LDN     RB
        ADD
        STR     RB
AS1     SMI     10
        LBNF    ASX
        STR     RB
        DEC     RB
        GLO     RB
        XRI     LOW (SCORE-1)
        LBZ     ASX
        LDN     RB
        ADI     1
        STR     RB
        LBR     AS1
ASX
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
ICONS   GLO     R8
        LBZ     IC2
        DEC     R8
        GLO     R9
        LBR     IC3
IC2     LDI     20H
IC3     SEP     R1
        INC     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    ICONS
        SEP     R5
PRQB    LDA     RB
        LBZ     PRQX2
        STR     R2
        LDI     1
        PHI     R7
        GLO     R8
        OR
        SEP     R1
        INC     RE
        LBR     PRQB
PRQX2   SEP     R5
MSGCLR
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (4106)
        PHI     RE
        LDI     LOW (4106)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQB
        SEP     R5
MAPAT   GHI     R8
        SHL
        ADI     LOW MROW
        PLO     RA
        LDI     HIGH MROW
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RD
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        LDN     RD
        SEP     R5
PUTBG
        ADI     LOW VCH
        PLO     RA
        LDI     HIGH VCH
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        SEP     R5
BUILD
        SEP     R4
        WORD    VIDOFF
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CLRSCR
        LDI     HIGH (BGBUF)
        PHI     RD
        LDI     LOW (BGBUF)
        PLO     RD
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
        LDI     20H
        SEP     R4
        WORD    FILL
        LDI     HIGH (SHADOW)
        PHI     RD
        LDI     LOW (SHADOW)
        PLO     RD
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
        LDI     20H
        SEP     R4
        WORD    FILL
        LDI     HIGH (MAP)
        PHI     RD
        LDI     LOW (MAP)
        PLO     RD
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (MAP+40)
        PHI     RD
        LDI     LOW (MAP+40)
        PLO     RD
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        LDI     1
        SEP     R4
        WORD    FILL
        LDI     HIGH (MAP+80)
        PHI     RD
        LDI     LOW (MAP+80)
        PLO     RD
        LDI     22
        PLO     R8
BU1     LDI     17
        STR     RD
        GLO     RD
        ADI     39
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        LDI     17
        STR     RD
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    BU1
        LDI     HIGH (BRK)
        PHI     RA
        LDI     LOW (BRK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW RTAB
        PLO     RA
        LDI     HIGH RTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDI     HIGH (MAP+162)
        PHI     RD
        LDI     LOW (MAP+162)
        PLO     RD
        LDI     8
        PHI     R8
BU2     LDI     18
        PLO     R8
BU3     LDA     RB
        STR     RD
        INC     RD
        LBZ     BU4
        ORI     16
        STR     RD
        ANI     15
        XRI     2
        LBZ     BU4
        LDI     HIGH (BRK)
        PHI     RA
        LDI     LOW (BRK)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
BU4     INC     RD
        DEC     R8
        GLO     R8
        LBNZ    BU3
        GLO     RD
        ADI     4
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    BU2
        LDI     HIGH (MAP+40)
        PHI     RA
        LDI     LOW (MAP+40)
        PLO     RA
        LDI     HIGH (PAGE+40)
        PHI     RD
        LDI     LOW (PAGE+40)
        PLO     RD
        LDI     HIGH (BGBUF+40)
        PHI     RC
        LDI     LOW (BGBUF+40)
        PLO     RC
        LDI     HIGH (SHADOW+40)
        PHI     RB
        LDI     LOW (SHADOW+40)
        PLO     RB
BU5     LDA     RA
        ADI     LOW VCH
        PLO     R8
        LDI     HIGH VCH
        ADCI    0
        PHI     R8
        LDN     R8
        STR     RD
        INC     RD
        STR     RC
        INC     RC
        STR     RB
        INC     RB
        GLO     RD
        XRI     LOW (PAGE+960)
        LBNZ    BU5
        GHI     RD
        XRI     HIGH (PAGE+960)
        LBNZ    BU5
        SEP     R4
        WORD    HUD
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ON)
        PHI     RA
        LDI     LOW (ON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
        SEP     R5
SCORED
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDN     RA
        LBZ     SDX
        LDI     0
        STR     RA
        LDI     HIGH (SCORE)
        PHI     RB
        LDI     LOW (SCORE)
        PLO     RB
        LDI     HIGH (0)
        PHI     RE
        LDI     LOW (0)
        PLO     RE
SD1     LDA     RB
        ADI     0B0H
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        GLO     RE
        XRI     6
        LBNZ    SD1
SDX     SEP     R5
LIVESD
        LDI     HIGH (8)
        PHI     RE
        LDI     LOW (8)
        PLO     RE
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     R8
        LDI     5
        PHI     R8
LV1     GLO     R8
        LBZ     LV2
        DEC     R8
        LDI     226
        LBR     LV3
LV2     LDI     20H
LV3     STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    LV1
        SEP     R5
ROUNDD
        LDI     HIGH (21)
        PHI     RE
        LDI     LOW (21)
        PLO     RE
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R9
        LDI     0B0H
        PHI     R9
RN1     GLO     R9
        SMI     10
        LBNF    RN2
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     RN1
RN2     GHI     R9
        SEP     R1
        INC     RE
        GLO     R9
        ADI     0B0H
        SEP     R1
        SEP     R5
HUD
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    SCORED
        SEP     R4
        WORD    LIVESD
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (15)
        PHI     RE
        LDI     LOW (15)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    ROUNDD
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (27)
        PHI     RE
        LDI     LOW (27)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (30)
        PHI     RE
        LDI     LOW (30)
        PLO     RE
HU1     LDA     RB
        ADI     30H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     36
        LBNZ    HU1
        SEP     R5
SETVEL
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        LDN     RA
        STR     R2
        SHL
        ADD
        STR     R2
        LDI     HIGH (ANG)
        PHI     RA
        LDI     LOW (ANG)
        PLO     RA
        LDN     RA
        ADD
        PLO     R9
        ADI     LOW VXT
        PLO     RA
        LDI     HIGH VXT
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (XS)
        PHI     RA
        LDI     LOW (XS)
        PLO     RA
        LDN     RA
        LBZ     SV1
        GHI     R9
        SDI     0
        PHI     R9
SV1     GHI     R9
        PLO     R7
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R9
        ADI     LOW VYT
        PLO     RA
        LDI     HIGH VYT
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (YS)
        PHI     RA
        LDI     LOW (YS)
        PLO     RA
        LDN     RA
        LBZ     SV2
        GHI     R9
        SDI     0
        PHI     R9
SV2     GHI     R9
        PLO     R7
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
HITBRICK PLO    R9
        ANI     15
        XRI     1
        LBNZ    HB1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2034H)
        PHI     RC
        LDI     LOW (2034H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        SEP     R5
HB1     GLO     R9
        ANI     15
        XRI     2
        LBNZ    HB2
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0534H)
        PHI     RC
        LDI     LOW (0534H)
        PLO     RC
        LDI     5
        SEP     R4
        WORD    SOUND
        SEP     R5
HB2     GLO     R9
        ANI     16
        LBZ     HB3
        DEC     RD
        DEC     R8
HB3     GLO     R9
        ANI     15
        XRI     3
        LBNZ    HB4
        LDI     4
        STR     RD
        INC     RD
        LDI     20
        STR     RD
        LDI     4
        SEP     R4
        WORD    PUTBG
        INC     R8
        LDI     20
        SEP     R4
        WORD    PUTBG
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0834H)
        PHI     RC
        LDI     LOW (0834H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        SEP     R5
HB4     GLO     R9
        ANI     15
        STXD
        LDI     0
        STR     RD
        INC     RD
        STR     RD
        LDI     0
        SEP     R4
        WORD    PUTBG
        INC     R8
        LDI     0
        SEP     R4
        WORD    PUTBG
        DEC     R8
        IRX
        LDX
        XRI     4
        LBNZ    HB5
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LBR     HB6
HB5     LDN     R2
        SMI     1
        STR     R2
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDN     R2
        SEP     R4
        WORD    ADDSC
HB6
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0C34H)
        PHI     RC
        LDI     LOW (0C34H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        LDI     HIGH (BRK)
        PHI     RA
        LDI     LOW (BRK)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (HITS)
        PHI     RA
        LDI     LOW (HITS)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     12
        LBNF    HB7
        STR     RA
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        LDN     RA
        SMI     4
        LBDF    HB7
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
HB7
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        LBNZ    HBX
        SEP     R4
        WORD    RAND
        ANI     7
        LBNZ    HBX
        SEP     R4
        WORD    RAND
        ANI     3
        LBZ     HBX
        PLO     R7
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        PLO     R7
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     R8
        PLO     R7
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CT)
        PHI     RA
        LDI     LOW (CT)
        PLO     RA
        LDI     0
        STR     RA
HBX     SEP     R5
STEPX
        LDI     HIGH (XS)
        PHI     RA
        LDI     LOW (XS)
        PLO     RA
        LDN     RA
        LBZ     SX1
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        LDN     RA
        SMI     2
        LBR     SX2
SX1
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        LDN     RA
        ADI     2
SX2     PLO     R9
        SMI     6
        LBNF    SXB
        GLO     R9
        SMI     233
        LBDF    SXB
        GLO     R9
        ADI     LOW COL6
        PLO     RA
        LDI     HIGH COL6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R8
        LDI     HIGH (BY)
        PHI     RA
        LDI     LOW (BY)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SHR
        PHI     R8
        GLO     R9
        STXD
        SEP     R4
        WORD    MAPAT
        IRX
        LBZ     SX3
        SEP     R4
        WORD    HITBRICK
        LBR     SXB
SX3     LDX
        PLO     R7
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     0
        SEP     R5
SXB
        LDI     HIGH (XS)
        PHI     RA
        LDI     LOW (XS)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SETVEL
        LDI     1
        SEP     R5
STEPY
        LDI     HIGH (YS)
        PHI     RA
        LDI     LOW (YS)
        PLO     RA
        LDN     RA
        LBZ     SY_1
        LDI     HIGH (BY)
        PHI     RA
        LDI     LOW (BY)
        PLO     RA
        LDN     RA
        SMI     2
        LBR     SY_2
SY_1
        LDI     HIGH (BY)
        PHI     RA
        LDI     LOW (BY)
        PLO     RA
        LDN     RA
        ADI     2
SY_2    PLO     R9
        SMI     16
        LBNF    SYB
        LDI     HIGH (YS)
        PHI     RA
        LDI     LOW (YS)
        PLO     RA
        LDN     RA
        LBNZ    SY_5
        GLO     R9
        SMI     176
        LBNF    SY_5
        LDI     HIGH (BY)
        PHI     RA
        LDI     LOW (BY)
        PLO     RA
        LDN     RA
        SMI     176
        LBDF    SY_4
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     LOW MUL6
        PLO     RA
        LDI     HIGH MUL6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R8
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     R2
        GLO     R8
        SD
        LBNF    SY_4
        PLO     RF
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        ADI     LOW MUL6
        PLO     RA
        LDI     HIGH MUL6
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RF
        SM
        LBDF    SY_4
        GLO     RF
        ADI     LOW COL6
        PLO     RA
        LDI     HIGH COL6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RF
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        XRI     7
        LBNZ    SY_3
        GLO     RF
        ADI     LOW Z7
        PLO     RA
        LDI     HIGH Z7
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RF
SY_3    GLO     RF
        SMI     5
        LBNF    SY_3A
        LDI     4
        PLO     RF
SY_3A   GLO     RF
        ADI     LOW ZANG
        PLO     RA
        LDI     HIGH ZANG
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ANG)
        PHI     RA
        LDI     LOW (ANG)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RF
        ADI     LOW ZDIR
        PLO     RA
        LDI     HIGH ZDIR
        ADCI    0
        PHI     RA
        LDN     RA
        XRI     2
        LBZ     SY_3B
        XRI     2
        PLO     R7
        LDI     HIGH (XS)
        PHI     RA
        LDI     LOW (XS)
        PLO     RA
        GLO     R7
        STR     RA
SY_3B
        LDI     HIGH (YS)
        PHI     RA
        LDI     LOW (YS)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    SETVEL
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1834H)
        PHI     RC
        LDI     LOW (1834H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        LDI     1
        SEP     R5
SY_4    GLO     R9
        SMI     186
        LBNF    SY_6
        LDI     HIGH (LOST)
        PHI     RA
        LDI     LOW (LOST)
        PLO     RA
        LDI     1
        STR     RA
        LDI     1
        SEP     R5
SY_5    GLO     R9
        SHR
        SHR
        SHR
        PHI     R8
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        LDN     RA
        ADI     LOW COL6
        PLO     RA
        LDI     HIGH COL6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R8
        GLO     R9
        STXD
        SEP     R4
        WORD    MAPAT
        IRX
        LBZ     SY_6A
        SEP     R4
        WORD    HITBRICK
        LBR     SYB
SY_6    GLO     R9
        LBR     SY_7
SY_6A   LDX
SY_7
        PLO     R7
        LDI     HIGH (BY)
        PHI     RA
        LDI     LOW (BY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     0
        SEP     R5
SYB
        LDI     HIGH (YS)
        PHI     RA
        LDI     LOW (YS)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SETVEL
        LDI     1
        SEP     R5
BALL
        LDI     HIGH (CAUGHT)
        PHI     RA
        LDI     LOW (CAUGHT)
        PLO     RA
        LDN     RA
        LBZ     BL1
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     LOW MUL6
        PLO     RA
        LDI     HIGH MUL6
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        ADI     LOW MUL6
        PLO     RA
        LDI     HIGH MUL6
        ADCI    0
        PHI     RA
        LDN     RA
        SHR
        ADD
        SMI     2
        ANI     0FEH
        PLO     R7
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BY)
        PHI     RA
        LDI     LOW (BY)
        PLO     RA
        LDI     172
        STR     RA
        SEP     R5
BL1
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (XA)
        PHI     RA
        LDI     LOW (XA)
        PLO     RA
        LDN     RA
        ADD
        PLO     R9
        ANI     15
        STR     RA
        GLO     R9
        ADI     128
        SHR
        SHR
        SHR
        SHR
        SMI     8
        PLO     R7
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        ADD
        PLO     R9
        ANI     15
        STR     RA
        GLO     R9
        ADI     128
        SHR
        SHR
        SHR
        SHR
        SMI     8
        PLO     R7
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        GLO     R7
        STR     RA
BL2
        LDI     HIGH (LOST)
        PHI     RA
        LDI     LOW (LOST)
        PLO     RA
        LDN     RA
        LBNZ    BLX
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        LDN     RA
        LBZ     BL4
        SEP     R4
        WORD    STEPX
        LBZ     BL3
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        LDI     0
        STR     RA
        LBR     BL4
BL3
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        LDN     RA
        ANI     80H
        LBZ     BL3A
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     BL4
BL3A
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
BL4
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDN     RA
        LBZ     BL6
        SEP     R4
        WORD    STEPY
        LBZ     BL5
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDI     0
        STR     RA
        LBR     BL6
BL5
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDN     RA
        ANI     80H
        LBZ     BL5A
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     BL6
BL5A
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
BL6
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        LDN     RA
        LBNZ    BL2
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDN     RA
        LBNZ    BL2
BLX     SEP     R5
BAT
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        LBNZ    BT1
        B2      BT0
        SEP     R5
BT0
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
BT1     PLO     R9
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
        XRI     K_LEFT
        LBNZ    BT2
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    BTX
        ADI     1
        STR     RA
        SEP     R5
BT2     GLO     R9
        XRI     K_RIGHT
        LBNZ    BTX
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        SDI     38
        STR     R2
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SD
        LBNF    BTX
        LBZ     BTX
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
BTX     SEP     R5
CAPS
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        LBZ     CPX
        LDI     HIGH (CT)
        PHI     RA
        LDI     LOW (CT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     4
        LBNF    CPX
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     22
        LBNZ    CP3
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SM
        LBNF    CPX
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SM
        STR     R2
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SD
        LBDF    CPX
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    CP1
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDI     7
        STR     RA
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SMI     32
        LBNF    CP0
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDI     31
        STR     RA
CP0     LBR     CP2
CP1
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    CP1A
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SETVEL
        LBR     CP2
CP1A
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    CP2
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    LIVESD
CP2
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (1034H)
        PHI     RC
        LDI     LOW (1034H)
        PLO     RC
        LDI     15
        SEP     R4
        WORD    SOUND
        SEP     R5
CP3
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     24
        LBNF    CPX
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDI     0
        STR     RA
CPX     SEP     R5
DRAW
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        LDN     RA
        ADI     LOW COL6
        PLO     RA
        LDI     HIGH COL6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (BY)
        PHI     RA
        LDI     LOW (BY)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SHR
        PHI     RE
        LDI     HIGH (BY)
        PHI     RA
        LDI     LOW (BY)
        PLO     RA
        LDN     RA
        ANI     6
        SHR
        PLO     R9
        SHL
        STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        LDN     RA
        ADI     LOW COL6
        PLO     RA
        LDI     HIGH COL6
        ADCI    0
        PHI     RA
        LDN     RA
        ADI     LOW MUL6
        PLO     RA
        LDI     HIGH MUL6
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BX)
        PHI     RA
        LDI     LOW (BX)
        PLO     RA
        LDN     RA
        SM
        SHR
        STR     R2
        GLO     R9
        ADD
        ADI     LOW BALLT
        PLO     RA
        LDI     HIGH BALLT
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R4
        WORD    SPUT
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     22
        PHI     RE
        LDI     141
        SEP     R4
        WORD    SPUT
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        SMI     2
        PLO     R7
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        GLO     R7
        STR     RA
DR1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        LBZ     DR2
        SMI     1
        STR     RA
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADD
        ADI     1
        PLO     RE
        LDI     22
        PHI     RE
        LDI     142
        SEP     R4
        WORD    SPUT
        LBR     DR1
DR2
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        ADD
        SMI     1
        PLO     RE
        LDI     22
        PHI     RE
        LDI     143
        SEP     R4
        WORD    SPUT
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        LBZ     DR3
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        SMI     1
        ADI     LOW CAPCH
        PLO     RA
        LDI     HIGH CAPCH
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R4
        WORD    SPUT
DR3
        SEP     R4
        WORD    SYNC
        SEP     R5
INIT    LDI     HIGH STACK
        PHI     R2
        LDI     LOW STACK
        PLO     R2
        SEP     R4
        WORD    VIDINIT
        SEP     R4
        WORD    VIDOFF
        SEP     R4
        WORD    CHSAVE
        SEP     R4
        WORD    CHLOAD
        LDI     HIGH (RND)
        PHI     RA
        LDI     LOW (RND)
        PLO     RA
        LDI     5AH
        STR     RA
        INC     RA
        LDI     0A5H
        STR     RA
        LDI     HIGH (HISC)
        PHI     RD
        LDI     LOW (HISC)
        PLO     RD
        LDI     HIGH (6)
        PHI     RE
        LDI     LOW (6)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (VCAP)
        PHI     RA
        LDI     LOW (VCAP)
        PLO     RA
        LDI     24
        STR     RA
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NEWMAP)
        PHI     RD
        LDI     LOW (NEWMAP)
        PLO     RD
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
TITLE   LDI     HIGH STACK
        PHI     R2
        LDI     LOW STACK
        PLO     R2
        SEP     R4
        WORD    VIDOFF
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ON)
        PHI     RA
        LDI     LOW (ON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CLRSCR
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (526)
        PHI     RE
        LDI     LOW (526)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (1030)
        PHI     RE
        LDI     LOW (1030)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (1286)
        PHI     RE
        LDI     LOW (1286)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (2054)
        PHI     RE
        LDI     LOW (2054)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (2310)
        PHI     RE
        LDI     LOW (2310)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (2566)
        PHI     RE
        LDI     LOW (2566)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (2822)
        PHI     RE
        LDI     LOW (2822)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (3331)
        PHI     RE
        LDI     LOW (3331)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (3587)
        PHI     RE
        LDI     LOW (3587)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (4104)
        PHI     RE
        LDI     LOW (4104)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (4360)
        PHI     RE
        LDI     LOW (4360)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (4616)
        PHI     RE
        LDI     LOW (4616)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (5387)
        PHI     RE
        LDI     LOW (5387)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (5901)
        PHI     RE
        LDI     LOW (5901)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (4102)
        PHI     RE
        LDI     LOW (4102)
        PLO     RE
        LDI     95
        SEP     R1
        LDI     HIGH (4358)
        PHI     RE
        LDI     LOW (4358)
        PLO     RE
        LDI     224
        SEP     R1
        LDI     HIGH (4614)
        PHI     RE
        LDI     LOW (4614)
        PLO     RE
        LDI     97
        SEP     R1
        LDI     HIGH (258)
        PHI     RE
        LDI     LOW (258)
        PLO     RE
        LDI     152
        SEP     R1
        LDI     HIGH (259)
        PHI     RE
        LDI     LOW (259)
        PLO     RE
        LDI     153
        SEP     R1
        LDI     HIGH (278)
        PHI     RE
        LDI     LOW (278)
        PLO     RE
        LDI     152
        SEP     R1
        LDI     HIGH (279)
        PHI     RE
        LDI     LOW (279)
        PLO     RE
        LDI     153
        SEP     R1
        LDI     HIGH (260)
        PHI     RE
        LDI     LOW (260)
        PLO     RE
        LDI     154
        SEP     R1
        LDI     HIGH (261)
        PHI     RE
        LDI     LOW (261)
        PLO     RE
        LDI     155
        SEP     R1
        LDI     HIGH (280)
        PHI     RE
        LDI     LOW (280)
        PLO     RE
        LDI     154
        SEP     R1
        LDI     HIGH (281)
        PHI     RE
        LDI     LOW (281)
        PLO     RE
        LDI     155
        SEP     R1
        LDI     HIGH (262)
        PHI     RE
        LDI     LOW (262)
        PLO     RE
        LDI     28
        SEP     R1
        LDI     HIGH (263)
        PHI     RE
        LDI     LOW (263)
        PLO     RE
        LDI     29
        SEP     R1
        LDI     HIGH (282)
        PHI     RE
        LDI     LOW (282)
        PLO     RE
        LDI     28
        SEP     R1
        LDI     HIGH (283)
        PHI     RE
        LDI     LOW (283)
        PLO     RE
        LDI     29
        SEP     R1
        LDI     HIGH (264)
        PHI     RE
        LDI     LOW (264)
        PLO     RE
        LDI     30
        SEP     R1
        LDI     HIGH (265)
        PHI     RE
        LDI     LOW (265)
        PLO     RE
        LDI     31
        SEP     R1
        LDI     HIGH (284)
        PHI     RE
        LDI     LOW (284)
        PLO     RE
        LDI     30
        SEP     R1
        LDI     HIGH (285)
        PHI     RE
        LDI     LOW (285)
        PLO     RE
        LDI     31
        SEP     R1
        LDI     HIGH (266)
        PHI     RE
        LDI     LOW (266)
        PLO     RE
        LDI     219
        SEP     R1
        LDI     HIGH (267)
        PHI     RE
        LDI     LOW (267)
        PLO     RE
        LDI     220
        SEP     R1
        LDI     HIGH (286)
        PHI     RE
        LDI     LOW (286)
        PLO     RE
        LDI     219
        SEP     R1
        LDI     HIGH (287)
        PHI     RE
        LDI     LOW (287)
        PLO     RE
        LDI     220
        SEP     R1
        LDI     HIGH (268)
        PHI     RE
        LDI     LOW (268)
        PLO     RE
        LDI     93
        SEP     R1
        LDI     HIGH (269)
        PHI     RE
        LDI     LOW (269)
        PLO     RE
        LDI     94
        SEP     R1
        LDI     HIGH (288)
        PHI     RE
        LDI     LOW (288)
        PLO     RE
        LDI     93
        SEP     R1
        LDI     HIGH (289)
        PHI     RE
        LDI     LOW (289)
        PLO     RE
        LDI     94
        SEP     R1
        LDI     HIGH (270)
        PHI     RE
        LDI     LOW (270)
        PLO     RE
        LDI     148
        SEP     R1
        LDI     HIGH (271)
        PHI     RE
        LDI     LOW (271)
        PLO     RE
        LDI     149
        SEP     R1
        LDI     HIGH (290)
        PHI     RE
        LDI     LOW (290)
        PLO     RE
        LDI     148
        SEP     R1
        LDI     HIGH (291)
        PHI     RE
        LDI     LOW (291)
        PLO     RE
        LDI     149
        SEP     R1
        LDI     HIGH (272)
        PHI     RE
        LDI     LOW (272)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (273)
        PHI     RE
        LDI     LOW (273)
        PLO     RE
        LDI     147
        SEP     R1
        LDI     HIGH (292)
        PHI     RE
        LDI     LOW (292)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (293)
        PHI     RE
        LDI     LOW (293)
        PLO     RE
        LDI     147
        SEP     R1
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (5906)
        PHI     RE
        LDI     LOW (5906)
        PLO     RE
TI1     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     24
        LBNZ    TI1
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
        SEP     R4
        WORD    MUSINIT
TW1
        SEP     R4
        WORD    WAITVB
        SEP     R4
        WORD    VBDRAW
        SEP     R4
        WORD    SNDTICK
        SEP     R4
        WORD    GMUSIC
        SEP     R4
        WORD    RAND
        SEP     R4
        WORD    GETKEY
        LBZ     TW1
        PLO     R9
        XRI     K_ESC
        LBZ     EXIT
        GLO     R9
        XRI     20H
        LBZ     NEWGAME
        GLO     R9
        XRI     5FH
        LBZ     NEWGAME
        GLO     R9
        XRI     K_CR
        LBZ     NEWGAME
        GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    TW1
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        LBR     TW1
GMUSIC
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    GMX
        LDI     HIGH (MUST)
        PHI     RA
        LDI     LOW (MUST)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    GMX
        LDI     HIGH (MUSP)
        PHI     RA
        LDI     LOW (MUSP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDA     RB
        LBNZ    GM1
        LDI     HIGH (TUNE)
        PHI     RB
        LDI     LOW (TUNE)
        PLO     RB
        LDA     RB
GM1     PHI     RC
        LDI     25H
        PLO     RC
        LDA     RB
        PLO     R7
        LDI     HIGH (MUST)
        PHI     RA
        LDI     LOW (MUST)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     2
        PLO     R9
        LDI     HIGH (MUSP)
        PHI     RA
        LDI     LOW (MUSP)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        GHI     RC
        XRI     7FH
        LBZ     GMX
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
        SEP     R4
        WORD    SOUND
GMX     SEP     R5
MUSINIT
        LDI     HIGH (TUNE)
        PHI     RC
        LDI     LOW (TUNE)
        PLO     RC
        LDI     HIGH (MUSP)
        PHI     RA
        LDI     LOW (MUSP)
        PLO     RA
        GHI     RC
        STR     RA
        INC     RA
        GLO     RC
        STR     RA
        LDI     HIGH (MUST)
        PHI     RA
        LDI     LOW (MUST)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
NEWGAME
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (SCORE)
        PHI     RD
        LDI     LOW (SCORE)
        PLO     RD
        LDI     HIGH (6)
        PHI     RE
        LDI     LOW (6)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     0
        STR     RA
NEWRND
        SEP     R4
        WORD    BUILD
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (4106)
        PHI     RE
        LDI     LOW (4106)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (4119)
        PHI     RE
        LDI     LOW (4119)
        PLO     RE
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        ADI     0B1H
        SEP     R1
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     60
        STR     RA
NEWBALL
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDI     5
        STR     RA
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDI     17
        STR     RA
        LDI     HIGH (CAUGHT)
        PHI     RA
        LDI     LOW (CAUGHT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CAUT)
        PHI     RA
        LDI     LOW (CAUT)
        PLO     RA
        LDI     90
        STR     RA
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LOST)
        PHI     RA
        LDI     LOW (LOST)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HITS)
        PHI     RA
        LDI     LOW (HITS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (XA)
        PHI     RA
        LDI     LOW (XA)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        SHR
        SMI     3
        LBNF    NB1
        LDI     0
NB1     ADI     3
        PLO     R7
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        GLO     R7
        STR     RA
MAIN
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDI     0
        STR     RA
MAINW
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD3
        LDN     RA
        LBZ     TKX3
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX3
TKD3    LDI     1
        STR     RA
TKX3
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDN     RA
        XOR
        LBZ     MAINW
        SEP     R4
        WORD    VBDRAW
        SEP     R4
        WORD    SNDTICK
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD4
        LDN     RA
        LBZ     TKX4
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX4
TKD4    LDI     1
        STR     RA
TKX4
        SEP     R4
        WORD    GETKEY
        LBZ     MN1
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    MK4
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        LBR     MN1
MK4     GLO     R9
        XRI     20H
        LBZ     MK5
        GLO     R9
        XRI     5FH
        LBNZ    MK6
MK5
        LDI     HIGH (CAUGHT)
        PHI     RA
        LDI     LOW (CAUGHT)
        PLO     RA
        LDN     RA
        LBZ     MN1
        LDI     HIGH (CAUT)
        PHI     RA
        LDI     LOW (CAUT)
        PLO     RA
        LDI     1
        STR     RA
        LBR     MN1
MK6     GLO     R9
        PLO     R7
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        GLO     R7
        STR     RA
MN1
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    MAINW
        STR     RA
        SMI     2
        LBNF    MN1C
        LDI     1
        STR     RA
MN1C
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    BAT
        LDI     HIGH (CAUGHT)
        PHI     RA
        LDI     LOW (CAUGHT)
        PLO     RA
        LDN     RA
        LBZ     MN2
        LDI     HIGH (CAUT)
        PHI     RA
        LDI     LOW (CAUT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MN2
        LDI     HIGH (CAUGHT)
        PHI     RA
        LDI     LOW (CAUGHT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (XS)
        PHI     RA
        LDI     LOW (XS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (YS)
        PHI     RA
        LDI     LOW (YS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (ANG)
        PHI     RA
        LDI     LOW (ANG)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    SETVEL
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2034H)
        PHI     RC
        LDI     LOW (2034H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
MN2
        SEP     R4
        WORD    BALL
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD5
        LDN     RA
        LBZ     TKX5
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX5
TKD5    LDI     1
        STR     RA
TKX5
        SEP     R4
        WORD    CAPS
        LDI     HIGH (LOST)
        PHI     RA
        LDI     LOW (LOST)
        PLO     RA
        LDN     RA
        LBZ     MN3
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (5028H)
        PHI     RC
        LDI     LOW (5028H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
        LDI     HIGH (0888H)
        PHI     RC
        LDI     LOW (0888H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    NOISE
        SEP     R4
        WORD    DRAW
        LDI     60
        SEP     R4
        WORD    WAITN
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    LIVESD
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        LBZ     GAMEOVER
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (4106)
        PHI     RE
        LDI     LOW (4106)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     50
        STR     RA
        LBR     NEWBALL
MN3
        LDI     HIGH (BRK)
        PHI     RA
        LDI     LOW (BRK)
        PLO     RA
        LDN     RA
        LBNZ    MN4
        SEP     R4
        WORD    DRAW
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (4106)
        PHI     RE
        LDI     LOW (4106)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        SEP     R4
        WORD    QFLUSHW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (1434H)
        PHI     RC
        LDI     LOW (1434H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
        LDI     90
        SEP     R4
        WORD    WAITN
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
        ADI     1
        ANI     7
        STR     RA
        LBR     NEWRND
MN4
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDN     RA
        LBZ     MN5
        SMI     1
        STR     RA
        LBNZ    MN5
        SEP     R4
        WORD    MSGCLR
MN5
        SEP     R4
        WORD    DRAW
        SEP     R4
        WORD    SCORED
        LBR     MAINW
GAMEOVER
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (4106)
        PHI     RE
        LDI     LOW (4106)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        SEP     R4
        WORD    QFLUSHW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (4028H)
        PHI     RC
        LDI     LOW (4028H)
        PLO     RC
        LDI     60
        SEP     R4
        WORD    SOUND
        LDI     HIGH (SCORE)
        PHI     RB
        LDI     LOW (SCORE)
        PLO     RB
        LDI     HIGH (HISC)
        PHI     RC
        LDI     LOW (HISC)
        PLO     RC
        LDI     6
        PLO     R9
GO1     LDA     RC
        STR     R2
        LDA     RB
        SM
        LBNF    GO3
        LBNZ    GO2
        DEC     R9
        GLO     R9
        LBNZ    GO1
        LBR     GO3
GO2
        LDI     HIGH (SCORE)
        PHI     RC
        LDI     LOW (SCORE)
        PLO     RC
        LDI     HIGH (HISC)
        PHI     RD
        LDI     LOW (HISC)
        PLO     RD
        LDI     HIGH (6)
        PHI     RE
        LDI     LOW (6)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
GO3     LDI     200
        SEP     R4
        WORD    WAITN
        LBR     TITLE
QFLUSHW
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDI     4
        STR     RA
QW1
        SEP     R4
        WORD    WAITVB
        LDI     HIGH (FRESH)
        PHI     RA
        LDI     LOW (FRESH)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    VBDRAW
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    QW1
        SEP     R5
MUSIC
        LDI     HIGH (MUST)
        PHI     RA
        LDI     LOW (MUST)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MUX
        LDI     HIGH (MUSP)
        PHI     RA
        LDI     LOW (MUSP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDA     RB
        LBNZ    MU1
        LDI     HIGH (TUNE)
        PHI     RB
        LDI     LOW (TUNE)
        PLO     RB
        LDA     RB
MU1     PHI     RC
        LDI     28H
        PLO     RC
        LDA     RB
        PLO     R7
        LDI     HIGH (MUST)
        PHI     RA
        LDI     LOW (MUST)
        PLO     RA
        GLO     R7
        STR     RA
        PLO     R9
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        GHI     RC
        XRI     7FH
        LBZ     MU2
        GLO     R9
        SMI     1
        SEP     R4
        WORD    SOUND
MU2
        LDI     HIGH (MUSP)
        PHI     RA
        LDI     LOW (MUSP)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
MUX     SEP     R5
EXIT
        SEP     R4
        WORD    VIDOFF
        SEP     R4
        WORD    SILENCE
        SEP     R4
        WORD    CHREST
        SEP     R4
        WORD    CLRSCR
        LDI     HIGH (8088H)
        PHI     RF
        LDI     LOW (8088H)
        PLO     RF
        SEX     RF
        OUT     5
        LDI     HIGH (4195H)
        PHI     RA
        LDI     LOW (4195H)
        PLO     RA
        LDA     RA
        PHI     RF
        LDN     RA
        PLO     RF
        SEX     RF
        OUT     7
        SEX     R3
        OUT     3
        BYTE    80H
        SEX     R2
        LDI     HIGH (SAVESP)
        PHI     RA
        LDI     LOW (SAVESP)
        PLO     RA
        LDA     RA
        PLO     R2
        LDN     RA
        PHI     R2
        SEX     R3
        RET
        BYTE    23H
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
        LDXA
        PHI     R6
        LDXA
        PLO     R6
        LDXA
        PHI     R5
        LDXA
        PLO     R5
        LDXA
        PHI     R4
        LDXA
        PLO     R4
        LDXA
        PHI     R1
        LDX
        PLO     R1
        SEP     R5
ROWTAB
        WORD    PAGE+0
        WORD    PAGE+40
        WORD    PAGE+80
        WORD    PAGE+120
        WORD    PAGE+160
        WORD    PAGE+200
        WORD    PAGE+240
        WORD    PAGE+280
        WORD    PAGE+320
        WORD    PAGE+360
        WORD    PAGE+400
        WORD    PAGE+440
        WORD    PAGE+480
        WORD    PAGE+520
        WORD    PAGE+560
        WORD    PAGE+600
        WORD    PAGE+640
        WORD    PAGE+680
        WORD    PAGE+720
        WORD    PAGE+760
        WORD    PAGE+800
        WORD    PAGE+840
        WORD    PAGE+880
        WORD    PAGE+920
COL6    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 001H, 001H, 001H, 001H, 001H, 001H, 002H, 002H, 002H, 002H
        BYTE    002H, 002H, 003H, 003H, 003H, 003H, 003H, 003H, 004H, 004H, 004H, 004H, 004H, 004H, 005H, 005H
        BYTE    005H, 005H, 005H, 005H, 006H, 006H, 006H, 006H, 006H, 006H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    008H, 008H, 008H, 008H, 008H, 008H, 009H, 009H, 009H, 009H, 009H, 009H, 00AH, 00AH, 00AH, 00AH
        BYTE    00AH, 00AH, 00BH, 00BH, 00BH, 00BH, 00BH, 00BH, 00CH, 00CH, 00CH, 00CH, 00CH, 00CH, 00DH, 00DH
        BYTE    00DH, 00DH, 00DH, 00DH, 00EH, 00EH, 00EH, 00EH, 00EH, 00EH, 00FH, 00FH, 00FH, 00FH, 00FH, 00FH
        BYTE    010H, 010H, 010H, 010H, 010H, 010H, 011H, 011H, 011H, 011H, 011H, 011H, 012H, 012H, 012H, 012H
        BYTE    012H, 012H, 013H, 013H, 013H, 013H, 013H, 013H, 014H, 014H, 014H, 014H, 014H, 014H, 015H, 015H
        BYTE    015H, 015H, 015H, 015H, 016H, 016H, 016H, 016H, 016H, 016H, 017H, 017H, 017H, 017H, 017H, 017H
        BYTE    018H, 018H, 018H, 018H, 018H, 018H, 019H, 019H, 019H, 019H, 019H, 019H, 01AH, 01AH, 01AH, 01AH
        BYTE    01AH, 01AH, 01BH, 01BH, 01BH, 01BH, 01BH, 01BH, 01CH, 01CH, 01CH, 01CH, 01CH, 01CH, 01DH, 01DH
        BYTE    01DH, 01DH, 01DH, 01DH, 01EH, 01EH, 01EH, 01EH, 01EH, 01EH, 01FH, 01FH, 01FH, 01FH, 01FH, 01FH
        BYTE    020H, 020H, 020H, 020H, 020H, 020H, 021H, 021H, 021H, 021H, 021H, 021H, 022H, 022H, 022H, 022H
        BYTE    022H, 022H, 023H, 023H, 023H, 023H, 023H, 023H, 024H, 024H, 024H, 024H, 024H, 024H, 025H, 025H
        BYTE    025H, 025H, 025H, 025H, 026H, 026H, 026H, 026H, 026H, 026H, 027H, 027H, 027H, 027H, 027H, 027H
MUL6    BYTE    000H, 006H, 00CH, 012H, 018H, 01EH, 024H, 02AH, 030H, 036H, 03CH, 042H, 048H, 04EH, 054H, 05AH
        BYTE    060H, 066H, 06CH, 072H, 078H, 07EH, 084H, 08AH, 090H, 096H, 09CH, 0A2H, 0A8H, 0AEH, 0B4H, 0BAH
        BYTE    0C0H, 0C6H, 0CCH, 0D2H, 0D8H, 0DEH, 0E4H, 0EAH, 0F0H, 0F6H, 0FCH, 0FFH
Z7      BYTE    000H, 001H, 001H, 002H, 003H, 003H, 004H, 004H
ZANG    BYTE    000H, 001H, 002H, 001H, 000H
ZDIR    BYTE    001H, 001H, 002H, 000H, 000H
VXT     BYTE    013H, 00EH, 008H, 017H, 011H, 009H, 01AH, 013H, 00AH, 01DH, 016H, 00CH, 021H, 018H, 00DH
VYT     BYTE    00BH, 011H, 015H, 00DH, 014H, 018H, 00FH, 017H, 01CH, 011H, 01AH, 020H, 013H, 01DH, 024H
BALLT   BYTE    081H, 082H, 083H, 084H, 085H, 086H, 087H, 088H, 089H, 08AH, 08BH, 08CH
VCH     BYTE    020H, 011H, 092H, 094H, 096H, 098H, 09AH, 01CH, 01EH, 0DBH, 05DH, 020H, 020H, 020H, 020H, 020H
        BYTE    020H, 010H, 093H, 095H, 097H, 099H, 09BH, 01DH, 01FH, 0DCH, 05EH, 020H, 020H, 020H, 020H, 020H
CAPCH   BYTE    05FH, 0E0H, 061H
MROW
        WORD    MAP+0
        WORD    MAP+40
        WORD    MAP+80
        WORD    MAP+120
        WORD    MAP+160
        WORD    MAP+200
        WORD    MAP+240
        WORD    MAP+280
        WORD    MAP+320
        WORD    MAP+360
        WORD    MAP+400
        WORD    MAP+440
        WORD    MAP+480
        WORD    MAP+520
        WORD    MAP+560
        WORD    MAP+600
        WORD    MAP+640
        WORD    MAP+680
        WORD    MAP+720
        WORD    MAP+760
        WORD    MAP+800
        WORD    MAP+840
        WORD    MAP+880
        WORD    MAP+920
RTAB
        WORD    RND0
        WORD    RND1
        WORD    RND2
        WORD    RND3
        WORD    RND4
        WORD    RND5
        WORD    RND6
        WORD    RND7
RND0    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H
        BYTE    005H, 005H, 005H, 005H, 005H, 005H, 006H, 006H, 006H, 006H, 006H, 006H, 006H, 006H, 006H, 006H
        BYTE    006H, 006H, 006H, 006H, 006H, 006H, 006H, 006H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 008H, 008H, 008H, 008H, 008H, 008H
        BYTE    008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 009H, 009H, 009H, 009H
        BYTE    009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 00AH, 00AH
        BYTE    00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH
RND1    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 005H, 005H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 006H, 006H, 006H, 006H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 008H, 008H, 008H
        BYTE    008H, 008H, 008H, 008H, 008H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 009H, 009H
        BYTE    009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 00AH
        BYTE    00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 000H, 000H, 000H, 000H, 000H
        BYTE    003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 000H, 000H
RND2    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 005H, 000H, 006H, 000H, 007H, 000H, 008H, 000H, 009H, 000H, 00AH, 000H, 005H, 000H
        BYTE    006H, 000H, 007H, 000H, 000H, 003H, 000H, 003H, 000H, 003H, 000H, 003H, 000H, 003H, 000H, 003H
        BYTE    000H, 003H, 000H, 003H, 000H, 003H, 006H, 000H, 007H, 000H, 008H, 000H, 009H, 000H, 00AH, 000H
        BYTE    005H, 000H, 006H, 000H, 007H, 000H, 008H, 000H, 000H, 003H, 000H, 003H, 000H, 003H, 000H, 003H
        BYTE    000H, 003H, 000H, 003H, 000H, 003H, 000H, 003H, 000H, 003H, 007H, 000H, 008H, 000H, 009H, 000H
        BYTE    00AH, 000H, 005H, 000H, 006H, 000H, 007H, 000H, 008H, 000H, 009H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 002H, 002H
        BYTE    000H, 000H, 002H, 002H, 000H, 000H, 002H, 002H, 000H, 000H, 002H, 002H, 000H, 000H, 002H, 002H
RND3    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 002H, 002H, 002H, 002H, 002H, 002H, 002H, 000H, 000H, 002H, 002H, 002H, 002H
        BYTE    002H, 002H, 002H, 000H, 000H, 002H, 008H, 008H, 008H, 008H, 008H, 000H, 000H, 000H, 000H, 008H
        BYTE    008H, 008H, 008H, 008H, 002H, 000H, 000H, 002H, 008H, 009H, 009H, 009H, 008H, 000H, 000H, 000H
        BYTE    000H, 008H, 009H, 009H, 009H, 008H, 002H, 000H, 000H, 002H, 008H, 009H, 006H, 009H, 008H, 000H
        BYTE    000H, 000H, 000H, 008H, 009H, 006H, 009H, 008H, 002H, 000H, 000H, 002H, 008H, 009H, 009H, 009H
        BYTE    008H, 000H, 000H, 000H, 000H, 008H, 009H, 009H, 009H, 008H, 002H, 000H, 000H, 002H, 008H, 008H
        BYTE    008H, 008H, 008H, 000H, 000H, 000H, 000H, 008H, 008H, 008H, 008H, 008H, 002H, 000H, 000H, 002H
        BYTE    002H, 002H, 002H, 002H, 002H, 002H, 000H, 000H, 002H, 002H, 002H, 002H, 002H, 002H, 002H, 000H
RND4    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 003H, 003H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 003H, 006H, 006H, 003H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 003H, 006H, 005H, 005H, 006H, 003H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 003H, 006H, 005H, 007H, 007H
        BYTE    005H, 006H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 003H, 006H, 005H, 007H
        BYTE    008H, 008H, 007H, 005H, 006H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 003H
        BYTE    006H, 005H, 007H, 007H, 005H, 006H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 003H, 006H, 005H, 005H, 006H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 003H, 006H, 006H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
RND5    BYTE    003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H
        BYTE    003H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 005H, 005H, 005H, 005H, 000H, 000H, 006H, 006H, 006H, 006H, 000H, 000H
        BYTE    007H, 007H, 007H, 007H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 008H, 008H, 008H, 008H, 000H, 000H
        BYTE    009H, 009H, 009H, 009H, 000H, 000H, 00AH, 00AH, 00AH, 00AH, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 003H, 003H, 003H, 003H
        BYTE    003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 002H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 002H, 002H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 002H
RND6    BYTE    000H, 000H, 000H, 007H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 007H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 007H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 007H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H
        BYTE    008H, 008H, 008H, 000H, 000H, 000H, 000H, 000H, 008H, 008H, 000H, 008H, 008H, 008H, 008H, 008H
        BYTE    008H, 008H, 008H, 000H, 008H, 008H, 000H, 000H, 000H, 008H, 008H, 008H, 008H, 008H, 008H, 008H
        BYTE    008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 000H, 000H, 008H, 000H, 008H, 008H, 008H
        BYTE    008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 000H, 008H, 000H, 000H, 008H, 000H, 008H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 008H, 000H, 008H, 000H, 000H, 000H
        BYTE    000H, 000H, 009H, 009H, 000H, 000H, 000H, 000H, 000H, 000H, 009H, 009H, 000H, 000H, 000H, 000H
RND7    BYTE    002H, 003H, 005H, 002H, 000H, 000H, 002H, 003H, 006H, 002H, 000H, 000H, 002H, 003H, 007H, 002H
        BYTE    000H, 000H, 000H, 005H, 000H, 000H, 000H, 000H, 006H, 000H, 000H, 000H, 000H, 000H, 007H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 005H, 000H, 000H, 000H, 000H, 006H, 000H, 000H, 000H, 000H, 000H
        BYTE    007H, 000H, 000H, 000H, 000H, 000H, 000H, 005H, 000H, 000H, 000H, 000H, 006H, 000H, 000H, 000H
        BYTE    000H, 000H, 007H, 000H, 000H, 000H, 000H, 000H, 000H, 005H, 000H, 000H, 000H, 000H, 006H, 000H
        BYTE    000H, 000H, 000H, 000H, 007H, 000H, 000H, 000H, 000H, 000H, 000H, 005H, 000H, 000H, 000H, 000H
        BYTE    006H, 000H, 000H, 000H, 000H, 000H, 007H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 00AH, 00AH
        BYTE    00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 009H, 009H
        BYTE    009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 000H, 000H
TUNE    BYTE    029H, 00CH, 021H, 00CH, 01BH, 00CH, 014H, 00CH, 015H, 00CH, 01BH, 00CH, 021H, 018H, 01FH, 00CH
        BYTE    018H, 00CH, 014H, 00CH, 00FH, 00CH, 010H, 018H, 07FH, 018H, 025H, 00CH, 01FH, 00CH, 018H, 00CH
        BYTE    012H, 00CH, 014H, 00CH, 018H, 00CH, 01FH, 018H, 01BH, 00CH, 015H, 00CH, 012H, 00CH, 00DH, 00CH
        BYTE    00FH, 018H, 07FH, 018H, 010H, 00CH, 012H, 00CH, 014H, 00CH, 01BH, 00CH, 018H, 00CH, 015H, 00CH
        BYTE    014H, 018H, 018H, 00CH, 01BH, 00CH, 01FH, 00CH, 021H, 00CH, 025H, 018H, 07FH, 018H, 029H, 00CH
        BYTE    025H, 00CH, 021H, 00CH, 01BH, 00CH, 014H, 00CH, 012H, 00CH, 010H, 018H, 012H, 00CH, 015H, 00CH
        BYTE    01BH, 00CH, 015H, 00CH, 014H, 030H, 029H, 00CH, 021H, 00CH, 01BH, 00CH, 014H, 00CH, 015H, 00CH
        BYTE    01BH, 00CH, 021H, 018H, 01FH, 00CH, 018H, 00CH, 014H, 00CH, 00FH, 00CH, 010H, 018H, 07FH, 018H
        BYTE    025H, 00CH, 01FH, 00CH, 018H, 00CH, 012H, 00CH, 014H, 00CH, 018H, 00CH, 01FH, 018H, 01BH, 00CH
        BYTE    015H, 00CH, 012H, 00CH, 00DH, 00CH, 00FH, 018H, 07FH, 018H, 010H, 00CH, 012H, 00CH, 014H, 00CH
        BYTE    01BH, 00CH, 018H, 00CH, 015H, 00CH, 014H, 018H, 018H, 00CH, 01BH, 00CH, 01FH, 00CH, 021H, 00CH
        BYTE    025H, 018H, 07FH, 018H, 029H, 00CH, 025H, 00CH, 021H, 00CH, 01BH, 00CH, 014H, 00CH, 012H, 00CH
        BYTE    010H, 018H, 012H, 00CH, 015H, 00CH, 01BH, 00CH, 015H, 00CH, 014H, 030H, 000H
TX1      TEXT    "                    "
        BYTE    0
TX2      TEXT    "ROUND"
        BYTE    0
TX3      TEXT    "HI"
        BYTE    0
TX4      TEXT    "BRICK  BLITZ"
        BYTE    0
TX5      TEXT    "KNOCK OUT EVERY BRICK WITH"
        BYTE    0
TX6      TEXT    "THE BALL. DO NOT LET IT FALL."
        BYTE    0
TX7      TEXT    "LEFT RIGHT   MOVE THE BAT"
        BYTE    0
TX8      TEXT    "SPACE        LAUNCH THE BALL"
        BYTE    0
TX9      TEXT    "M            SOUND ON/OFF"
        BYTE    0
TX10     TEXT    "ESC          QUIT"
        BYTE    0
TX11     TEXT    "SILVER BRICKS TAKE TWO HITS, GOLD"
        BYTE    0
TX12     TEXT    "ONES NEVER BREAK. CATCH CAPSULES:"
        BYTE    0
TX13     TEXT    "LONGER BAT"
        BYTE    0
TX14     TEXT    "SLOWER BALL"
        BYTE    0
TX15     TEXT    "EXTRA BAT"
        BYTE    0
TX16     TEXT    "SPACE  TO  START"
        BYTE    0
TX17     TEXT    "HIGH"
        BYTE    0
TX18     TEXT    "       ROUND        "
        BYTE    0
TX19     TEXT    "       READY        "
        BYTE    0
TX20     TEXT    "    ROUND CLEAR     "
        BYTE    0
TX21     TEXT    "     GAME OVER      "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0F0H, 0F0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0CCH, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C3H, 0C3H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0F0H, 0F0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C3H, 0C3H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0F0H, 0F0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C3H, 0C3H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0F0H, 0F0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0CCH
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C3H, 0C3H, 05FH, 071H, 0FFH, 0DFH, 000H, 000H, 000H, 000H
        BYTE    0FFH, 0C0H, 0FFH, 0FFH, 000H, 000H, 000H, 000H, 07EH, 063H, 0FFH, 0FEH, 000H, 000H, 000H, 000H
        BYTE    073H, 06DH, 073H, 06DH, 073H, 06DH, 073H, 06DH, 07FH, 06AH, 07FH, 055H, 07FH, 040H, 040H, 040H
        BYTE    0BFH, 0BFH, 0B0H, 0B0H, 0BFH, 0BFH, 080H, 080H, 0BFH, 0BFH, 083H, 083H, 0BFH, 0BFH, 080H, 080H
        BYTE    0FFH, 0F5H, 0EAH, 0F5H, 0EAH, 0FFH, 0C0H, 0C0H, 0FFH, 0EBH, 0D5H, 0EBH, 0D5H, 0FFH, 0C0H, 0C0H
        BYTE    0FFH, 0E4H, 0E9H, 0E2H, 0E4H, 0FFH, 0C0H, 0C0H, 0FFH, 0E2H, 0C9H, 0D0H, 0E4H, 0FFH, 0C0H, 0C0H
        BYTE    03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 000H, 000H, 03EH, 03EH, 03EH, 03EH, 03EH, 03EH, 000H, 000H
        BYTE    0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 080H, 080H, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 080H, 080H
        BYTE    0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 080H, 080H, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 080H, 080H
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0C0H, 0C0H, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    0CAH, 0CAH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CAH, 0CAH, 0DFH, 0CAH, 0DFH, 0CAH, 0CAH, 0C0H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0D8H, 0D9H, 0C2H, 0C4H, 0C8H, 0D3H, 0C3H, 0C0H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C4H, 0C4H, 0C8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C2H, 0C4H, 0C8H, 0C8H, 0C8H, 0C4H, 0C2H, 0C0H, 0C8H, 0C4H, 0C2H, 0C2H, 0C2H, 0C4H, 0C8H, 0C0H
        BYTE    0C0H, 0D5H, 0CEH, 0DFH, 0CEH, 0D5H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0DFH, 0C4H, 0C4H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0C4H, 0C8H, 0C0H, 0C0H, 0C0H, 0C0H, 0DFH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0CCH, 0C0H, 0C0H, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0C0H, 0C0H
        BYTE    0CEH, 0D1H, 0D3H, 0D5H, 0D9H, 0D1H, 0CEH, 0C0H, 0C4H, 0CCH, 0C4H, 0C4H, 0C4H, 0C4H, 0CEH, 0C0H
        BYTE    0CEH, 0D1H, 0C1H, 0C2H, 0C4H, 0C8H, 0DFH, 0C0H, 0DFH, 0C2H, 0C4H, 0C2H, 0C1H, 0D1H, 0CEH, 0C0H
        BYTE    0C2H, 0C6H, 0CAH, 0D2H, 0DFH, 0C2H, 0C2H, 0C0H, 0DFH, 0D0H, 0DEH, 0C1H, 0C1H, 0D1H, 0CEH, 0C0H
        BYTE    0C6H, 0C8H, 0D0H, 0DEH, 0D1H, 0D1H, 0CEH, 0C0H, 0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0C8H, 0C8H, 0C0H
        BYTE    0CEH, 0D1H, 0D1H, 0CEH, 0D1H, 0D1H, 0CEH, 0C0H, 0CEH, 0D1H, 0D1H, 0CFH, 0C1H, 0C2H, 0CCH, 0C0H
        BYTE    0C0H, 0CCH, 0CCH, 0C0H, 0CCH, 0CCH, 0C0H, 0C0H, 0C0H, 0CCH, 0CCH, 0C0H, 0CCH, 0C4H, 0C8H, 0C0H
        BYTE    0C2H, 0C4H, 0C8H, 0D0H, 0C8H, 0C4H, 0C2H, 0C0H, 0C0H, 0C0H, 0DFH, 0C0H, 0DFH, 0C0H, 0C0H, 0C0H
        BYTE    0C8H, 0C4H, 0C2H, 0C1H, 0C2H, 0C4H, 0C8H, 0C0H, 0CEH, 0D1H, 0C1H, 0C2H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    0CEH, 0D1H, 0D7H, 0D5H, 0D7H, 0D0H, 0CFH, 0C0H, 0CEH, 0D1H, 0D1H, 0DFH, 0D1H, 0D1H, 0D1H, 0C0H
        BYTE    0DEH, 0D1H, 0D1H, 0DEH, 0D1H, 0D1H, 0DEH, 0C0H, 0CEH, 0D1H, 0D0H, 0D0H, 0D0H, 0D1H, 0CEH, 0C0H
        BYTE    0DEH, 0D1H, 0D1H, 0D1H, 0D1H, 0D1H, 0DEH, 0C0H, 0DFH, 0D0H, 0D0H, 0DEH, 0D0H, 0D0H, 0DFH, 0C0H
        BYTE    0DFH, 0D0H, 0D0H, 0DEH, 0D0H, 0D0H, 0D0H, 0C0H, 0CEH, 0D1H, 0D0H, 0D7H, 0D1H, 0D1H, 0CFH, 0C0H
        BYTE    0D1H, 0D1H, 0D1H, 0DFH, 0D1H, 0D1H, 0D1H, 0C0H, 0CEH, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0CEH, 0C0H
        BYTE    0C7H, 0C2H, 0C2H, 0C2H, 0C2H, 0D2H, 0CCH, 0C0H, 0D1H, 0D2H, 0D4H, 0D8H, 0D4H, 0D2H, 0D1H, 0C0H
        BYTE    0D0H, 0D0H, 0D0H, 0D0H, 0D0H, 0D0H, 0DFH, 0C0H, 0D1H, 0DBH, 0D5H, 0D5H, 0D1H, 0D1H, 0D1H, 0C0H
        BYTE    0D1H, 0D9H, 0D5H, 0D3H, 0D1H, 0D1H, 0D1H, 0C0H, 0CEH, 0D1H, 0D1H, 0D1H, 0D1H, 0D1H, 0CEH, 0C0H
        BYTE    0DEH, 0D1H, 0D1H, 0DEH, 0D0H, 0D0H, 0D0H, 0C0H, 0CEH, 0D1H, 0D1H, 0D1H, 0D5H, 0D2H, 0CDH, 0C0H
        BYTE    0DEH, 0D1H, 0D1H, 0DEH, 0D4H, 0D2H, 0D1H, 0C0H, 0CFH, 0D0H, 0D0H, 0CEH, 0C1H, 0C1H, 0DEH, 0C0H
        BYTE    0DFH, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0D1H, 0D1H, 0D1H, 0D1H, 0D1H, 0D1H, 0CEH, 0C0H
        BYTE    0D1H, 0D1H, 0D1H, 0D1H, 0D1H, 0CAH, 0C4H, 0C0H, 0D1H, 0D1H, 0D1H, 0D5H, 0D5H, 0D5H, 0CAH, 0C0H
        BYTE    0D1H, 0D1H, 0CAH, 0C4H, 0CAH, 0D1H, 0D1H, 0C0H, 0D1H, 0D1H, 0CAH, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 040H, 040H
        BYTE    07EH, 07EH, 07EH, 07EH, 07EH, 07EH, 040H, 040H, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 040H, 040H
        BYTE    07EH, 07EH, 07EH, 07EH, 07EH, 07EH, 040H, 040H, 0DEH, 0E3H, 0EFH, 0E7H, 0EFH, 0E3H, 0DEH, 0C0H
        BYTE    09EH, 0A3H, 0AFH, 0A3H, 0BDH, 0A3H, 09EH, 080H, 09EH, 0AFH, 0AFH, 0AFH, 0AFH, 0A3H, 09EH, 080H
        BYTE    0C0H, 0C0H, 0C0H, 0DEH, 0FFH, 0DEH, 0C0H, 0C0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        END

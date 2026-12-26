;=====================================================================
; GRAVE.ASM - GRAVE KNIGHT for the COMX-35 (1802 machine code, A18 syntax)
; An original knight-and-ghouls game.  Start: CALL(@4500).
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
KX      EQU     0AA2EH
KY      EQU     0AA2FH
KDIR    EQU     0AA30H
KST     EQU     0AA31H
KT      EQU     0AA32H
JT      EQU     0AA33H
JDX     EQU     0AA34H
WALKF   EQU     0AA35H
ARMOR   EQU     0AA36H
INV     EQU     0AA37H
MOMT    EQU     0AA38H
MOMD    EQU     0AA39H
SCR     EQU     0AA3AH
LEVEL   EQU     0AA3BH
ROUND   EQU     0AA3CH
LIVES   EQU     0AA3DH
TSEC    EQU     0AA3EH
TSUB    EQU     0AA3FH
ENTX    EQU     0AA40H
ENTY    EQU     0AA41H
SFLAG   EQU     0AA42H
BOSSD   EQU     0AA43H
SPAWNT  EQU     0AA44H
KILLS   EQU     0AA45H
SLOT    EQU     0AA46H
TX      EQU     0AA47H
TY      EQU     0AA48H
TS      EQU     0AA49H
TI      EQU     0AA4AH
TJ      EQU     0AA4BH
TK      EQU     0AA4CH
CNT     EQU     0AA4DH
ANIM    EQU     0AA4EH
FLK     EQU     0AA4FH
LTIM    EQU     0AA50H
NZ      EQU     0AA51H
NG      EQU     0AA52H
HTMP    EQU     0AA53H
MSGT    EQU     0AA54H
FIREQ   EQU     0AA55H
AUTO    EQU     0AA56H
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
ZOMBIE  EQU     1
CROW    EQU     2
DEVIL   EQU     3
GHOST   EQU     4
BOSS    EQU     5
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
MSGCLR  LDI     6
        PHI     R8
        LDI     8
        PLO     R8
MC1
        SEP     R4
        WORD    GETC
        GLO     R9
        ADI     LOW TCHR
        PLO     RA
        LDI     HIGH TCHR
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
        INC     R8
        GLO     R8
        XRI     32
        LBNZ    MC1
        SEP     R5
GETC    GHI     R8
        LBZ     GCE
        SMI     24
        LBDF    GCE
        GLO     R8
        SMI     40
        LBDF    GCS
        GHI     R8
        SHL
        ADI     LOW (MROW-2)
        PLO     RA
        LDI     HIGH (MROW-2)
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     R9
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     RA
        GHI     R9
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        ADI     LOW TCLS
        PLO     RA
        LDI     HIGH TCLS
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
GCE     LDI     0
        PLO     R9
        SEP     R5
GCS     LDI     1
        PLO     R9
        SEP     R5
ISSUP   XRI     1
        LBZ     IS1
        XRI     3
        LBZ     IS1
        XRI     6
        LBZ     IS1
        LDI     0
        SEP     R5
IS1     LDI     1
        SEP     R5
LOADSCR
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
        LDI     HIGH (SCR)
        PHI     RA
        LDI     LOW (SCR)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW SCRTAB
        PLO     RA
        LDI     HIGH SCRTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDA     RB
        PLO     R7
        LDI     HIGH (SFLAG)
        PHI     RA
        LDI     LOW (SFLAG)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MAP)
        PHI     RD
        LDI     LOW (MAP)
        PLO     RD
LS1     LDA     RB
        PLO     R9
        ANI     7
        ADI     1
        PLO     R8
        GLO     R9
        SHR
        SHR
        SHR
        PHI     R9
LS2     GHI     R9
        STR     RD
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    LS2
        GLO     RD
        XRI     LOW (MAP+920)
        LBNZ    LS1
        GHI     RD
        XRI     HIGH (MAP+920)
        LBNZ    LS1
        GHI     RB
        STXD
        GLO     RB
        STXD
        LDI     HIGH (MAP)
        PHI     RA
        LDI     LOW (MAP)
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
LS3     LDA     RA
        ADI     LOW TCHR
        PLO     R8
        LDI     HIGH TCHR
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
        LBNZ    LS3
        GHI     RD
        XRI     HIGH (PAGE+960)
        LBNZ    LS3
        LDI     HIGH (OBJ)
        PHI     RD
        LDI     LOW (OBJ)
        PLO     RD
        LDI     HIGH (104)
        PHI     RE
        LDI     LOW (104)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDI     0
        STR     RA
        IRX
        LDXA
        PLO     RC
        LDX
        PHI     RC
LS6     LDA     RC
        XRI     0FFH
        LBZ     LS7
        XRI     0FFH
        STR     R2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     R2
        STR     RB
        INC     RB
        LDA     RC
        STR     RB
        INC     RB
        LDA     RC
        STR     RB
        DEC     RB
        DEC     RB
        GHI     RC
        STXD
        GLO     RC
        STXD
        SEP     R4
        WORD    INITOBJ
        IRX
        LDXA
        PLO     RC
        LDX
        PHI     RC
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     LS6
LS7
        LDI     HIGH (BOSSD)
        PHI     RA
        LDI     LOW (BOSSD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        LDI     40
        STR     RA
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
INITOBJ
        LDI     0
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     0
        PLO     R7
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     1
        PLO     R7
        GLO     RB
        ADI     6
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LDI     0FFH
        LBDF    IO1
        LDI     1
IO1
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     DEVIL
        LBNZ    IO2
        LDI     3
        PLO     R7
        GLO     RB
        ADI     6
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     30
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R5
IO2
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     BOSS
        LBNZ    IO3
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     10
        PLO     R7
        GLO     RB
        ADI     6
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     40
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
IO3     SEP     R5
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
        LDI     HIGH (7)
        PHI     RE
        LDI     LOW (7)
        PLO     RE
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     R8
        LDI     4
        PHI     R8
LV1     GLO     R8
        LBZ     LV2
        DEC     R8
        LDI     114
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
NUM3    PLO     R9
        LDI     0
        PHI     R9
        STXD
N31     GLO     R9
        SMI     100
        LBNF    N32
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     N31
N32     GHI     R9
        ADI     0B0H
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        LDI     0
        PHI     R9
N33     GLO     R9
        SMI     10
        LBNF    N34
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     N33
N34     GHI     R9
        ADI     0B0H
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        GLO     R9
        ADI     0B0H
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        IRX
        SEP     R5
TIMED
        LDI     HIGH (17)
        PHI     RE
        LDI     LOW (17)
        PLO     RE
        LDI     HIGH (TSEC)
        PHI     RA
        LDI     LOW (TSEC)
        PLO     RA
        LDN     RA
        LBR     NUM3
AUTOD
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDN     RA
        LBZ     AU1
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (35)
        PHI     RE
        LDI     LOW (35)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
AU1
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (35)
        PHI     RE
        LDI     LOW (35)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
HUD
        SEP     R4
        WORD    AUTOD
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
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    TIMED
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (23)
        PHI     RE
        LDI     LOW (23)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (29)
        PHI     RE
        LDI     LOW (29)
        PLO     RE
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        ADI     0B1H
        SEP     R1
        INC     RE
        LDI     '-'
        SEP     R1
        INC     RE
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        STR     R2
        SHL
        SHL
        ADD
        STR     R2
        LDI     HIGH (SCR)
        PHI     RA
        LDI     LOW (SCR)
        PLO     RA
        LDN     RA
        SM
        ADI     0B1H
        SEP     R1
        SEP     R5
SUPP
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    GETC
        SEP     R4
        WORD    ISSUP
        LBNZ    SUX
        INC     R8
        SEP     R4
        WORD    GETC
        SEP     R4
        WORD    ISSUP
SUX     SEP     R5
BLOCK
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        PHI     R8
        SEP     R4
        WORD    GETC
        XRI     1
        LBZ     BLY
        GHI     R8
        ADI     1
        PHI     R8
        SEP     R4
        WORD    GETC
        XRI     1
        LBZ     BLY
        LDI     0
        SEP     R5
BLY     LDI     1
        SEP     R5
HEADB
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     255
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    GETC
        XRI     1
        LBZ     BLY
        INC     R8
        SEP     R4
        WORD    GETC
        XRI     1
        LBZ     BLY
        LDI     0
        SEP     R5
LADAT
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    GETC
        GLO     R9
        XRI     7
        LBZ     LA0
        GLO     R9
        XRI     9
        LBZ     LA0
        GLO     R9
        XRI     8
        LBZ     LA1
        GLO     R9
        XRI     10
        LBZ     LA1
        INC     R8
        SEP     R4
        WORD    GETC
        GLO     R9
        XRI     7
        LBZ     LA2
        GLO     R9
        XRI     9
        LBZ     LA2
        LDI     0FFH
        SEP     R5
LA0
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        SEP     R5
LA1
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        SMI     1
        SEP     R5
LA2
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     1
        SEP     R5
ISLAD
        SEP     R4
        WORD    GETC
        SMI     3
        LBNF    IL0
        SMI     2
        LBDF    IL0
        LDI     1
        SEP     R5
IL0     LDI     0
        SEP     R5
STEP
        PLO     R7
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        ADD
        PLO     R8
        XRI     0FFH
        LBZ     STL
        GLO     R8
        XRI     39
        LBZ     STR_
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    ST1
        GLO     R8
        ADI     1
        PLO     R8
ST1
        SEP     R4
        WORD    BLOCK
        LBNZ    ST0
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        LDI     1
        SEP     R5
ST0     LDI     0
        SEP     R5
STL
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        STR     R2
        SHL
        SHL
        ADD
        STR     R2
        LDI     HIGH (SCR)
        PHI     RA
        LDI     LOW (SCR)
        PLO     RA
        LDN     RA
        XOR
        LBZ     ST0
        LDI     HIGH (SCR)
        PHI     RA
        LDI     LOW (SCR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDI     37
        STR     RA
        LBR     STNEW
STR_
        LDI     HIGH (SFLAG)
        PHI     RA
        LDI     LOW (SFLAG)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     STR1
        LDI     HIGH (BOSSD)
        PHI     RA
        LDI     LOW (BOSSD)
        PLO     RA
        LDN     RA
        LBZ     ST0
        SEP     R4
        WORD    NEXTLV
        LDI     0
        SEP     R5
STR1
        LDI     HIGH (SCR)
        PHI     RA
        LDI     LOW (SCR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDI     0
        STR     RA
STNEW
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ENTX)
        PHI     RA
        LDI     LOW (ENTX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ENTY)
        PHI     RA
        LDI     LOW (ENTY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    LOADSCR
        LDI     0
        SEP     R5
NEXTLV
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     2
        LBNZ    NX1
        STR     RA
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
NX1
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        STR     R2
        SHL
        SHL
        ADD
        PLO     R7
        LDI     HIGH (SCR)
        PHI     RA
        LDI     LOW (SCR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (ENTX)
        PHI     RA
        LDI     LOW (ENTX)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (ENTY)
        PHI     RA
        LDI     LOW (ENTY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TSEC)
        PHI     RA
        LDI     LOW (TSEC)
        PLO     RA
        LDI     180
        STR     RA
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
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
        SEP     R4
        WORD    LOADSCR
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     60
        STR     RA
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
        SEP     R5
HURT
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    HUX
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        XRI     4
        LBZ     HUX
        LDI     HIGH (ARMOR)
        PHI     RA
        LDI     LOW (ARMOR)
        PLO     RA
        LDN     RA
        LBZ     KILLK
        LDI     HIGH (ARMOR)
        PHI     RA
        LDI     LOW (ARMOR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (0C88H)
        PHI     RC
        LDI     LOW (0C88H)
        PLO     RC
        LDI     15
        SEP     R4
        WORD    NOISE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (3028H)
        PHI     RC
        LDI     LOW (3028H)
        PLO     RC
        LDI     15
        SEP     R4
        WORD    SOUND
HUX     SEP     R5
KILLK
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        XRI     4
        LBZ     HUX
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    NOISE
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
        LDI     40
        SEP     R4
        WORD    SOUND
        SEP     R5
KNIGHT
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBZ     KN0
        SMI     1
        STR     RA
KN0
        LDI     HIGH (MOMT)
        PHI     RA
        LDI     LOW (MOMT)
        PLO     RA
        LDN     RA
        LBZ     KN0A
        SMI     1
        STR     RA
KN0A
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        LBZ     KN0B
        SMI     1
        STR     RA
KN0B
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        B2      KF0
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
KF0
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDN     RA
        LBZ     KF0A
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
KF0A
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDN     RA
        LBZ     KF0B
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
KF0B
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        XRI     4
        LBZ     KDIE
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        XRI     3
        LBZ     KN1
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDN     RA
        LBZ     KN1
        SEP     R4
        WORD    THROW
KN1
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        LBZ     KGND
        XRI     1
        LBZ     KJMP
        XRI     3
        LBZ     KFALL
        LBR     KCLB
KDIE
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    KX_
        SEP     R4
        WORD    LOSELIFE
KX_     SEP     R5
KGND
        SEP     R4
        WORD    SUPP
        LBNZ    KG1
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDI     0
        STR     RA
        LBR     KFALL
KG1
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDN     RA
        XRI     K_UP
        LBNZ    KG3
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    LADAT
        XRI     0FFH
        LBZ     KG2
        XRI     0FFH
        PLO     R7
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
KG2
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (JT)
        PHI     RA
        LDI     LOW (JT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MOMT)
        PHI     RA
        LDI     LOW (MOMT)
        PLO     RA
        LDN     RA
        LBZ     KG2A
        LDI     HIGH (MOMD)
        PHI     RA
        LDI     LOW (MOMD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        GLO     R7
        STR     RA
KG2A
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     252
        STR     RA
        LDI     HIGH (2434H)
        PHI     RC
        LDI     LOW (2434H)
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        SEP     R5
KG3
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDN     RA
        XRI     K_DOWN
        LBNZ    KG4
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    LADAT
        XRI     0FFH
        LBZ     KG4
        XRI     0FFH
        PLO     R7
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R5
KG4     B2      KG5
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R5
KG5
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_RIGHT
        LBZ     KG6
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_LEFT
        LBZ     KG7
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R5
KG6
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     1
        LBR     KG8
KG7
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     0FFH
KG8
        PLO     R7
        LDI     HIGH (MOMD)
        PHI     RA
        LDI     LOW (MOMD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MOMT)
        PHI     RA
        LDI     LOW (MOMT)
        PLO     RA
        LDI     8
        STR     RA
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     3
        LBNF    KGX
        LDI     0
        STR     RA
        LDI     HIGH (MOMD)
        PHI     RA
        LDI     LOW (MOMD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    STEP
        LBZ     KGX
        LDI     HIGH (WALKF)
        PHI     RA
        LDI     LOW (WALKF)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    KDEAD
KGX     SEP     R5
KJMP
        LDI     HIGH (JT)
        PHI     RA
        LDI     LOW (JT)
        PLO     RA
        LDN     RA
        ADI     LOW JTAB
        PLO     RA
        LDI     HIGH JTAB
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     KJ3
        XRI     0FFH
        LBNZ    KJ2
        SEP     R4
        WORD    HEADB
        LBZ     KJ1
        LDI     HIGH (JT)
        PHI     RA
        LDI     LOW (JT)
        PLO     RA
        LDI     9
        STR     RA
        LBR     KJ3
KJ1
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     KJ3
KJ2
        SEP     R4
        WORD    SUPP
        LBZ     KJ2A
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
KJ2A
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    KDEAD
KJ3
        LDI     HIGH (JT)
        PHI     RA
        LDI     LOW (JT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     JLEN
        LBNZ    KJ4
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     2
        STR     RA
KJ4
        LDI     HIGH (JT)
        PHI     RA
        LDI     LOW (JT)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    KJX
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDN     RA
        LBZ     KJX
        SEP     R4
        WORD    STEP
KJX     SEP     R5
KFALL
        SEP     R4
        WORD    SUPP
        LBZ     KF2
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0C28H)
        PHI     RC
        LDI     LOW (0C28H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R5
KF2
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    KDEAD
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    KFX
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDN     RA
        LBZ     KFX
        SEP     R4
        WORD    STEP
KFX     SEP     R5
KCLB
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDN     RA
        LBNZ    KC0
        B2      KC0A
        SEP     R5
KC0A
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
KC0     PLO     R9
        XRI     K_LEFT
        LBZ     KC5
        GLO     R9
        XRI     K_RIGHT
        LBZ     KC5
        GLO     R9
        PLO     R7
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     1
        LBZ     KCX
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        XRI     K_UP
        LBNZ    KC3
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    ISLAD
        LBZ     KCX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    ISLAD
        LBNZ    KCX
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
KC3
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        XRI     K_DOWN
        LBNZ    KCX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    ISLAD
        LBZ     KC4
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R5
KC4
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
KC5
        SEP     R4
        WORD    SUPP
        LBZ     KCX
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     0
        STR     RA
KCX     SEP     R5
KDEAD
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SMI     22
        LBDF    KILLK
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    GETC
        XRI     5
        LBZ     KILLK
        INC     R8
        SEP     R4
        WORD    GETC
        XRI     5
        LBZ     KILLK
        SEP     R5
THROW
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        LBNZ    THX
        LDI     HIGH (LNC)
        PHI     RB
        LDI     LOW (LNC)
        PLO     RB
TH0     LDN     RB
        LBZ     TH1
        INC     RB
        INC     RB
        INC     RB
        INC     RB
        GLO     RB
        XRI     LOW (LNC+12)
        LBNZ    TH0
        SEP     R5
TH1     LDI     10
        STR     RB
        INC     RB
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDN     RA
        LBNZ    TH2
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     2
        LBR     TH3
TH2
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        SMI     1
TH3     STR     RB
        INC     RB
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDN     RA
        LBZ     TH4
        LDI     0FEH
TH4     ADI     1
        STR     RB
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (0834H)
        PHI     RC
        LDI     LOW (0834H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
THX     SEP     R5
LOSELIFE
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
        LDI     HIGH (ENTX)
        PHI     RA
        LDI     LOW (ENTX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ENTY)
        PHI     RA
        LDI     LOW (ENTY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ARMOR)
        PHI     RA
        LDI     LOW (ARMOR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     30
        STR     RA
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TSEC)
        PHI     RA
        LDI     LOW (TSEC)
        PLO     RA
        LDI     180
        STR     RA
        SEP     R4
        WORD    LOADSCR
        SEP     R5
LANCES
        LDI     HIGH (LNC)
        PHI     RC
        LDI     LOW (LNC)
        PLO     RC
LN1     LDN     RC
        LBZ     LN5
        SMI     1
        STR     RC
        LBZ     LN5
        LDI     2
        PLO     RF
LN2     INC     RC
        LDN     RC
        STR     R2
        INC     RC
        INC     RC
        LDN     RC
        ADD
        DEC     RC
        DEC     RC
        STR     RC
        PLO     R8
        SMI     40
        LBDF    LN4
        INC     RC
        LDN     RC
        PHI     R8
        DEC     RC
        DEC     RC
        GHI     RC
        STXD
        GLO     RC
        STXD
        GLO     RF
        STXD
        SEP     R4
        WORD    GETC
        XRI     1
        LBZ     LN3A
        SEP     R4
        WORD    HITAT
        XRI     0FFH
        LBNZ    LN3B
        IRX
        LDXA
        PLO     RF
        LDXA
        PLO     RC
        LDX
        PHI     RC
        DEC     RF
        GLO     RF
        LBNZ    LN2
        LBR     LN5
LN3B    XRI     0FFH
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    HITOBJ
LN3A    IRX
        LDXA
        PLO     RF
        LDXA
        PLO     RC
        LDX
        PHI     RC
LN4     GLO     RC
        ANI     0FCH
        PLO     RC
        LDI     0
        STR     RC
LN5     GLO     RC
        ANI     0FCH
        ADI     4
        PLO     RC
        XRI     LOW (LNC+12)
        LBNZ    LN1
        SEP     R5
HITAT   LDI     0
        PLO     R7
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        GLO     R7
        STR     RA
HA1
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        LBZ     HA3
        SMI     6
        LBDF    HA3
        LDN     RB
        ADI     LOW (OSIZE-1)
        PLO     RA
        LDI     HIGH (OSIZE-1)
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R9
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R8
        SM
        LBNF    HA3
        STR     R2
        GHI     R9
        SHR
        SHR
        SHR
        SHR
        SM
        LBZ     HA3
        LBNF    HA3
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R8
        SM
        LBNF    HA3
        STR     R2
        GHI     R9
        ANI     0FH
        SM
        LBZ     HA3
        LBNF    HA3
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        SEP     R5
HA3
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    HA1
        LDI     0FFH
        SEP     R5
HITOBJ
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        GLO     RB
        ADI     6
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     HO1
        LDI     HIGH (0688H)
        PHI     RC
        LDI     LOW (0688H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    NOISE
        LDI     6
        PLO     R7
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     BOSS
        LBZ     HOB
        LDI     0
        PLO     R7
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
HOB     SEP     R5
HO1
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R9
        PLO     R7
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     8
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     8
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (0A88H)
        PHI     RC
        LDI     LOW (0A88H)
        PLO     RC
        LDI     8
        SEP     R4
        WORD    NOISE
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        XRI     DEVIL
        LBNZ    HO2
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LBR     HO5
HO2
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        XRI     BOSS
        LBNZ    HO3
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (BOSSD)
        PHI     RA
        LDI     LOW (BOSSD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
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
        LBR     HO5
HO3
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        XRI     GHOST
        LBNZ    HO4
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     2
        SEP     R4
        WORD    ADDSC
        LBR     HO5
HO4
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
HO5
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (KILLS)
        PHI     RA
        LDI     LOW (KILLS)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     6
        LBNF    HOX
        LDI     0
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDI     0
        STR     RA
HO6
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        LBZ     HO7
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    HO6
        SEP     R5
HO7
        LDI     HIGH (ARMOR)
        PHI     RA
        LDI     LOW (ARMOR)
        PLO     RA
        LDN     RA
        LBZ     HO8
        LDI     6
        LBR     HO9
HO8     LDI     7
HO9     STR     RB
        INC     RB
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        DEC     RB
        DEC     RB
        SEP     R4
        WORD    INITOBJ
HOX     SEP     R5
FIREAT
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
        LDI     3
        PLO     RF
FA1     LDN     RB
        LBZ     FA2
        GLO     RB
        ADI     8
        PLO     RB
        DEC     RF
        GLO     RF
        LBNZ    FA1
        SEP     R5
FA2     LDI     1
        STR     RB
        INC     RB
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        SD
        LBZ     FA4
        LDI     1
        LBDF    FA4
        LDI     0FFH
FA4     STR     RB
        INC     RB
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SD
        LBZ     FA5
        LDI     1
        LBDF    FA5
        LDI     0FFH
FA5     STR     RB
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (1834H)
        PHI     RC
        LDI     LOW (1834H)
        PLO     RC
        LDI     5
        SEP     R4
        WORD    SOUND
        SEP     R5
SHOTS
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    SHX
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
SH1     LDN     RB
        LBZ     SH3
        INC     RB
        LDN     RB
        STR     R2
        INC     RB
        INC     RB
        LDN     RB
        DEC     RB
        DEC     RB
        ADD
        STR     RB
        PLO     R8
        SMI     40
        LBDF    SH2
        INC     RB
        LDN     RB
        STR     R2
        INC     RB
        INC     RB
        LDN     RB
        DEC     RB
        DEC     RB
        ADD
        STR     RB
        PHI     R8
        LBZ     SH2
        SMI     24
        LBDF    SH2
        DEC     RB
        DEC     RB
        SEP     R4
        WORD    GETC
        XRI     1
        LBNZ    SH3
SH2     GLO     RB
        ANI     0F8H
        PLO     RB
        LDI     0
        STR     RB
SH3     GLO     RB
        ANI     0F8H
        ADI     8
        PLO     RB
        XRI     LOW (SHOT+24)
        LBNZ    SH1
SHX     SEP     R5
OBJS    LDI     0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
OB1
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        LBZ     OB9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     1
        LBNZ    XO7
        SEP     R4
        WORD    OZOMB
        LBR     OB9
XO7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     2
        LBNZ    XO8
        SEP     R4
        WORD    OCROW
        LBR     OB9
XO8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     3
        LBNZ    XO9
        SEP     R4
        WORD    ODEV
        LBR     OB9
XO9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     4
        LBNZ    XO10
        SEP     R4
        WORD    OGHO
        LBR     OB9
XO10
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     5
        LBNZ    XO11
        SEP     R4
        WORD    OBOSS
        LBR     OB9
XO11
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     6
        LBNZ    XO12
        SEP     R4
        WORD    OPICK
        LBR     OB9
XO12
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     7
        LBNZ    XO13
        SEP     R4
        WORD    OPICK
        LBR     OB9
XO13
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     8
        LBNZ    XO14
        SEP     R4
        WORD    OBOOM
        LBR     OB9
XO14
OB9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    OB1
        SEP     R5
OZOMB
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        LBNZ    OZ2
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     10
        LBNF    OZX
        LDI     1
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     30
        PLO     R7
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OZX
OZ2
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     2
        LBNZ    OZ3
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     10
        LBNF    OZX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OZX
OZ3
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     4
        LBNF    OZX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    OZ4
        LDI     2
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OZX
OZ4
        SEP     R4
        WORD    WALKER
OZX     LBR     TOUCH
WBLK
        SEP     R4
        WORD    GETC
        XRI     1
        LBNZ    WB0
        GLO     R9
        SMI     3
        LBNF    WB1
        SMI     4
        LBDF    WB1
WB0     LDI     0
        SEP     R5
WB1     LDI     1
        SEP     R5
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
        LDI     HIGH (SNDT)
        PHI     RA
        LDI     LOW (SNDT)
        PLO     RA
        LDN     RA
        LBNZ    GMX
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
WALKER
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R8
        SMI     39
        LBDF    WK2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBNZ    WK0
        INC     R8
WK0
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        STXD
        SEP     R4
        WORD    HITAT
        PLO     R9
        IRX
        LDX
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        GLO     R9
        XRI     0FFH
        LBNZ    WK2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R8
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBNZ    WK0B
        INC     R8
WK0B
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     R8
        SEP     R4
        WORD    WBLK
        LBNZ    WK2
        GHI     R8
        ADI     1
        PHI     R8
        SEP     R4
        WORD    WBLK
        LBNZ    WK2
        GHI     R8
        ADI     1
        PHI     R8
        SEP     R4
        WORD    GETC
        SEP     R4
        WORD    ISSUP
        LBZ     WK2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R5
WK2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SDI     0
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R5
OCROW
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        LBNZ    OC2
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LBDF    OC1
        SDI     0
OC1     SMI     10
        LBDF    OCX
        LDI     1
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SD
        LDI     1
        LBDF    OC1A
        LDI     0FFH
OC1A
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OCX
OC2
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     1
        LBNZ    OCX
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SMI     40
        LBNF    OC3
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OCX
OC3
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SHR
        ANI     7
        ADI     LOW WAVE
        PLO     RA
        LDI     HIGH WAVE
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ANI     15
        LBNZ    OCX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LBDF    OCX
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
OCX     LBR     TOUCH
ODEV
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        LBNZ    OD3
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    OD1
        LDI     1
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SD
        LDI     1
        LBDF    OD0
        LDI     0FFH
OD0
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    FIREAT
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LBR     ODX
OD1     ANI     1
        LBNZ    ODX
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LBZ     OD2
        LBDF    OD1A
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OD2
OD1A
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OD2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     4
        LBZ     ODX
        LBNF    OD2A
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     ODX
OD2A
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     ODX
OD3
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBNZ    OD5
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        SMI     39
        LBDF    OD3A
        ADI     39
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OD3A
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SMI     20
        LBDF    OD4
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LBNF    ODX
OD4
        LDI     2
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     ODX
OD5
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SMI     4
        LBDF    ODX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     31
        ADI     30
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
ODX     LBR     TOUCH
OGHO
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     3
        LBNF    OGX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        LBZ     OG9
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LBZ     OG2
        LBDF    OG1
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OG2
OG1
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OG2
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ANI     1
        LBNZ    OGX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LBZ     OGX
        LBDF    OG3
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OGX
OG3
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OGX
OG9
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OGX     LBR     TOUCH
OBOSS
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        LBZ     OB_1
        SMI     1
        STR     RA
OB_1
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    OB_2
        LDI     35
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    FIREAT
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
OB_2
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     3
        LBNZ    OBX
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R9
        SMI     16
        LBNF    OB_3
        GLO     R9
        SMI     35
        LBDF    OB_3
        GLO     R9
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OBX
OB_3
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SDI     0
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OBX     LBR     TOUCH
OPICK
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PHI     R8
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    GETC
        SEP     R4
        WORD    ISSUP
        LBNZ    OP1
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SMI     22
        LBNF    OP1
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R5
OP1
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        LBNZ    TOUCH
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R5
OBOOM
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    OBMX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OBMX    SEP     R5
TOUCH
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        XRI     4
        LBZ     TCX
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     LOW (OSIZE-1)
        PLO     RA
        LDI     HIGH (OSIZE-1)
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     2
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LBDF    TCX
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R9
        SHR
        SHR
        SHR
        SHR
        ADD
        STR     R2
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        SM
        LBDF    TCX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     2
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LBDF    TCX
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R9
        ANI     0FH
        ADD
        STR     R2
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SM
        LBDF    TCX
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     6
        LBZ     TC1
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     7
        LBZ     TC2
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBNZ    TC0
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBNZ    TCX
TC0
        SEP     R4
        WORD    HURT
TCX     SEP     R5
TC1
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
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
        LDI     HIGH (0A34H)
        PHI     RC
        LDI     LOW (0A34H)
        PLO     RC
        LDI     15
        SEP     R4
        WORD    SOUND
        SEP     R5
TC2
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ARMOR)
        PHI     RA
        LDI     LOW (ARMOR)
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
        LDI     20
        SEP     R4
        WORD    SOUND
        SEP     R5
SHTOUCH
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        XRI     4
        LBZ     STX
        LDI     HIGH (SHOT)
        PHI     RC
        LDI     LOW (SHOT)
        PLO     RC
ST_1    LDN     RC
        LBZ     ST_3
        INC     RC
        LDN     RC
        DEC     RC
        STR     R2
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        SD
        LBNF    ST_3
        SMI     2
        LBDF    ST_3
        INC     RC
        INC     RC
        LDN     RC
        DEC     RC
        DEC     RC
        STR     R2
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SD
        LBNF    ST_3
        SMI     2
        LBDF    ST_3
        LDI     0
        STR     RC
        SEP     R4
        WORD    HURT
        SEP     R5
ST_3    GLO     RC
        ADI     8
        PLO     RC
        XRI     LOW (SHOT+24)
        LBNZ    ST_1
STX     SEP     R5
SPAWN
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        LDN     RA
        LBZ     SP0
        SMI     1
        STR     RA
        SEP     R5
SP0
        SEP     R4
        WORD    RAND
        ANI     31
        ADI     30
        PLO     R7
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        LBNZ    SPNX
        LDI     HIGH (NZ)
        PHI     RA
        LDI     LOW (NZ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NG)
        PHI     RA
        LDI     LOW (NG)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDI     0
        STR     RA
SP1
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        LBNZ    SP2
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    SP3
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     SP3
SP2     XRI     ZOMBIE
        LBNZ    SP2A
        LDI     HIGH (NZ)
        PHI     RA
        LDI     LOW (NZ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
SP2A
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     GHOST
        LBNZ    SP3
        LDI     HIGH (NG)
        PHI     RA
        LDI     LOW (NG)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
SP3
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    SP1
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     SPNX
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     HIGH (SFLAG)
        PHI     RA
        LDI     LOW (SFLAG)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     SP5
        LDI     HIGH (NZ)
        PHI     RA
        LDI     LOW (NZ)
        PLO     RA
        LDN     RA
        SMI     3
        LBDF    SP5
        SEP     R4
        WORD    RAND
        ANI     7
        ADI     5
        PLO     R9
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     SP4
        GLO     R9
        SDI     0
        PLO     R9
SP4
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R9
        ADD
        PLO     R8
        SMI     39
        LBDF    SP5
        GLO     R8
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    GETC
        SEP     R4
        WORD    ISSUP
        LBZ     SP5
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R8
        SEP     R4
        WORD    GETC
        SEP     R4
        WORD    ISSUP
        LBZ     SP5
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    HITAT
        XRI     0FFH
        LBNZ    SP5
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R8
        SEP     R4
        WORD    HITAT
        XRI     0FFH
        LBNZ    SP5
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    GETC
        LBNZ    SP5
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     R8
        SEP     R4
        WORD    GETC
        LBNZ    SP5
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R8
        SEP     R4
        WORD    GETC
        LBNZ    SP5
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R8
        SEP     R4
        WORD    GETC
        LBNZ    SP5
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     1
        STR     RB
        INC     RB
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        DEC     RB
        DEC     RB
        SEP     R4
        WORD    INITOBJ
        LDI     HIGH (0288H)
        PHI     RC
        LDI     LOW (0288H)
        PLO     RC
        LDI     8
        SEP     R4
        WORD    NOISE
        SEP     R5
SP5
        LDI     HIGH (SFLAG)
        PHI     RA
        LDI     LOW (SFLAG)
        PLO     RA
        LDN     RA
        ANI     2
        LBZ     SPNX
        LDI     HIGH (NG)
        PHI     RA
        LDI     LOW (NG)
        PLO     RA
        LDN     RA
        SMI     2
        LBDF    SPNX
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     4
        STR     RB
        INC     RB
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     SP6
        LDI     39
SP6     STR     RB
        INC     RB
        SEP     R4
        WORD    RAND
        ANI     7
        ADI     3
        STR     RB
        DEC     RB
        DEC     RB
        SEP     R4
        WORD    INITOBJ
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SDI     150
        STR     R2
        LDI     0
        SM
        PLO     R7
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
SPNX    SEP     R5
SPUTC   STR     R2
        GHI     RE
        LBZ     SCX
        SMI     24
        LBDF    SCX
        GLO     RE
        SMI     40
        LBDF    SCX
        LDN     R2
        LBR     SPUT
SCX     SEP     R5
DRAW2   GHI     RC
        PHI     RB
        GLO     RC
        PLO     RB
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
D21
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ANI     2
        SHR
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADD
        PHI     RE
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ANI     1
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADD
        PLO     RE
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDN     RA
        STR     R2
        LDA     RB
        XOR
        SEP     R4
        WORD    SPUTC
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    D21
        SEP     R5
DRAW
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        XRI     4
        LBNZ    DW1
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     DW5
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BOOMT)
        PHI     RC
        LDI     LOW (BOOMT)
        PLO     RC
        SEP     R4
        WORD    DRAW2
        LBR     DW5
DW1
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        ANI     2
        LBNZ    DW5
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ARMOR)
        PHI     RA
        LDI     LOW (ARMOR)
        PLO     RA
        LDN     RA
        LBZ     DW1A
        LDI     0
        LBR     DW1B
DW1A    LDI     80H
DW1B
        PLO     R7
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    DW2
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ANI     1
        SHL
        SHL
        ADI     LOW KCLT
        PLO     RC
        LDI     HIGH KCLT
        ADCI    0
        PHI     RC
        LBR     DW4
DW2
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDN     RA
        LBZ     DW3
        LDI     1
        LBR     DW3A
DW3
        LDI     HIGH (WALKF)
        PHI     RA
        LDI     LOW (WALKF)
        PLO     RA
        LDN     RA
DW3A    STR     R2
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDN     RA
        SHL
        ADD
        SHL
        SHL
        ADI     LOW KNT
        PLO     RC
        LDI     HIGH KNT
        ADCI    0
        PHI     RC
DW4
        SEP     R4
        WORD    DRAW2
DW5     LDI     0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
DW6
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        LBZ     DW9
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     1
        LBNZ    XD15
        SEP     R4
        WORD    DZOMB
        LBR     DW9
XD15
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     2
        LBNZ    XD16
        SEP     R4
        WORD    DCROW
        LBR     DW9
XD16
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     3
        LBNZ    XD17
        SEP     R4
        WORD    DDEV
        LBR     DW9
XD17
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     4
        LBNZ    XD18
        SEP     R4
        WORD    DGHO
        LBR     DW9
XD18
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     5
        LBNZ    XD19
        SEP     R4
        WORD    DBOSS
        LBR     DW9
XD19
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     6
        LBNZ    XD20
        SEP     R4
        WORD    DPOT
        LBR     DW9
XD20
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     7
        LBNZ    XD21
        SEP     R4
        WORD    DARM
        LBR     DW9
XD21
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     8
        LBNZ    XD22
        SEP     R4
        WORD    DBOOM
        LBR     DW9
XD22
DW9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    DW6
        LDI     HIGH (LNC)
        PHI     RB
        LDI     LOW (LNC)
        PLO     RB
DW10    LDN     RB
        LBZ     DW11
        INC     RB
        LDN     RB
        PLO     RE
        INC     RB
        LDN     RB
        PHI     RE
        INC     RB
        LDN     RB
        DEC     RB
        DEC     RB
        DEC     RB
        XRI     1
        LBZ     DW10A
        LDI     236
        LBR     DW10B
DW10A   LDI     235
DW10B
        SEP     R4
        WORD    SPUTC
DW11    GLO     RB
        ANI     0FCH
        ADI     4
        PLO     RB
        XRI     LOW (LNC+12)
        LBNZ    DW10
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
DW12    LDN     RB
        LBZ     DW13
        INC     RB
        LDN     RB
        PLO     RE
        INC     RB
        LDN     RB
        PHI     RE
        DEC     RB
        DEC     RB
        LDI     237
        SEP     R4
        WORD    SPUTC
DW13    GLO     RB
        ANI     0F8H
        ADI     8
        PLO     RB
        XRI     LOW (SHOT+24)
        LBNZ    DW12
        SEP     R4
        WORD    SYNC
        SEP     R5
DZOMB
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBZ     DZ1
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     159
        SEP     R4
        WORD    SPUTC
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     159
        LBR     SPUTC
DZ1
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBZ     DZ2
        LDI     HIGH (ZT+4)
        PHI     RC
        LDI     LOW (ZT+4)
        PLO     RC
        LBR     DRAW2
DZ2
        LDI     HIGH (ZT)
        PHI     RC
        LDI     LOW (ZT)
        PLO     RC
        LBR     DRAW2
DCROW
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        LBZ     DC2
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        SHR
        ANI     1
        PLO     R9
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBZ     DC1
        GLO     R9
        ADI     2
        PLO     R9
DC1     GLO     R9
        ADI     LOW CROWT
        PLO     RA
        LDI     HIGH CROWT
        ADCI    0
        PHI     RA
        LDN     RA
        LBR     DC3
DC2
        LDI     93
DC3     STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDN     R2
        LBR     SPUTC
DDEV
        LDI     HIGH (DEVT)
        PHI     RC
        LDI     LOW (DEVT)
        PLO     RC
        LBR     DRAW2
DGHO
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     DG1
        LDI     228
        LBR     DC3
DG1     LDI     227
        LBR     DC3
DPOT
        LDI     238
        LBR     DC3
DARM
        LDI     111
        LBR     DC3
DBOOM
        LDI     HIGH (BOOMT)
        PHI     RC
        LDI     LOW (BOOMT)
        PLO     RC
        LBR     DRAW2
DBOSS
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ANI     2
        LBZ     DB1
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDI     128
        STR     RA
DB1
        LDI     HIGH (OGT)
        PHI     RC
        LDI     LOW (OGT)
        PLO     RC
        SEP     R4
        WORD    DRAW2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (OGT+4)
        PHI     RB
        LDI     LOW (OGT+4)
        PLO     RB
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     2
        STR     RA
        LBR     D21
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
        LDI     40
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
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (526)
        PHI     RE
        LDI     LOW (526)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (1028)
        PHI     RE
        LDI     LOW (1028)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (1284)
        PHI     RE
        LDI     LOW (1284)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        LDI     HIGH (1798)
        PHI     RE
        LDI     LOW (1798)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (2054)
        PHI     RE
        LDI     LOW (2054)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        LDI     HIGH (2310)
        PHI     RE
        LDI     LOW (2310)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        LDI     HIGH (2566)
        PHI     RE
        LDI     LOW (2566)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        LDI     HIGH (2822)
        PHI     RE
        LDI     LOW (2822)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX31)
        PHI     RB
        LDI     LOW (TX31)
        PLO     RB
        LDI     HIGH (3078)
        PHI     RE
        LDI     LOW (3078)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX32)
        PHI     RB
        LDI     LOW (TX32)
        PLO     RB
        LDI     HIGH (3334)
        PHI     RE
        LDI     LOW (3334)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX33)
        PHI     RB
        LDI     LOW (TX33)
        PLO     RB
        LDI     HIGH (3587)
        PHI     RE
        LDI     LOW (3587)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX34)
        PHI     RB
        LDI     LOW (TX34)
        PLO     RB
        LDI     HIGH (3843)
        PHI     RE
        LDI     LOW (3843)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX35)
        PHI     RB
        LDI     LOW (TX35)
        PLO     RB
        LDI     HIGH (4099)
        PHI     RE
        LDI     LOW (4099)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX36)
        PHI     RB
        LDI     LOW (TX36)
        PLO     RB
        LDI     HIGH (4355)
        PHI     RE
        LDI     LOW (4355)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX37)
        PHI     RB
        LDI     LOW (TX37)
        PLO     RB
        LDI     HIGH (4611)
        PHI     RE
        LDI     LOW (4611)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX38)
        PHI     RB
        LDI     LOW (TX38)
        PLO     RB
        LDI     HIGH (4867)
        PHI     RE
        LDI     LOW (4867)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX39)
        PHI     RB
        LDI     LOW (TX39)
        PLO     RB
        LDI     HIGH (5387)
        PHI     RE
        LDI     LOW (5387)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX40)
        PHI     RB
        LDI     LOW (TX40)
        PLO     RB
        LDI     HIGH (5901)
        PHI     RE
        LDI     LOW (5901)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (263)
        PHI     RE
        LDI     LOW (263)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (287)
        PHI     RE
        LDI     LOW (287)
        PLO     RE
        LDI     27
        SEP     R1
        LDI     HIGH (264)
        PHI     RE
        LDI     LOW (264)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (288)
        PHI     RE
        LDI     LOW (288)
        PLO     RE
        LDI     28
        SEP     R1
        LDI     HIGH (519)
        PHI     RE
        LDI     LOW (519)
        PLO     RE
        LDI     3
        SEP     R1
        LDI     HIGH (543)
        PHI     RE
        LDI     LOW (543)
        PLO     RE
        LDI     29
        SEP     R1
        LDI     HIGH (520)
        PHI     RE
        LDI     LOW (520)
        PLO     RE
        LDI     4
        SEP     R1
        LDI     HIGH (544)
        PHI     RE
        LDI     LOW (544)
        PLO     RE
        LDI     30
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
NEWGAME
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
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCR)
        PHI     RA
        LDI     LOW (SCR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KILLS)
        PHI     RA
        LDI     LOW (KILLS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (ENTX)
        PHI     RA
        LDI     LOW (ENTX)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (ENTY)
        PHI     RA
        LDI     LOW (ENTY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (KST)
        PHI     RA
        LDI     LOW (KST)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ARMOR)
        PHI     RA
        LDI     LOW (ARMOR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TSEC)
        PHI     RA
        LDI     LOW (TSEC)
        PLO     RA
        LDI     180
        STR     RA
        LDI     HIGH (TSUB)
        PHI     RA
        LDI     LOW (TSUB)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MOMT)
        PHI     RA
        LDI     LOW (MOMT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SILENCE
        SEP     R4
        WORD    LOADSCR
        LDI     HIGH (TX41)
        PHI     RB
        LDI     LOW (TX41)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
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
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
        LBR     MN1
MK6     GLO     R9
        ANI     0DFH
        XRI     'A'
        LBNZ    MK7
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    AUTOD
        LBR     MN1
MK7
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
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
        SMI     3
        LBNF    MAINW
        STR     RA
        SMI     3
        LBNF    MN1C
        LDI     2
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
        WORD    KNIGHT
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
        WORD    LANCES
        SEP     R4
        WORD    OBJS
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD6
        LDN     RA
        LBZ     TKX6
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX6
TKD6    LDI     1
        STR     RA
TKX6
        SEP     R4
        WORD    SHOTS
        SEP     R4
        WORD    SHTOUCH
        SEP     R4
        WORD    SPAWN
        LDI     HIGH (TSUB)
        PHI     RA
        LDI     LOW (TSUB)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     20
        LBNF    MN2
        LDI     0
        STR     RA
        LDI     HIGH (TSEC)
        PHI     RA
        LDI     LOW (TSEC)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    TIMED
        LDI     HIGH (TSEC)
        PHI     RA
        LDI     LOW (TSEC)
        PLO     RA
        LDN     RA
        LBNZ    MN2
        SEP     R4
        WORD    KILLK
MN2
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDN     RA
        LBZ     MN3
        SMI     1
        STR     RA
        LBNZ    MN3
        SEP     R4
        WORD    MSGCLR
MN3
        SEP     R4
        WORD    DRAW
        SEP     R4
        WORD    SCORED
        LBR     MAINW
GAMEOVER
        LDI     HIGH (TX42)
        PHI     RB
        LDI     LOW (TX42)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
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
KNT     BYTE    001H, 002H, 003H, 004H, 005H, 002H, 006H, 007H, 008H, 009H, 00AH, 00BH, 008H, 00CH, 00DH, 00EH
KCLT    BYTE    00FH, 010H, 011H, 012H, 013H, 014H, 015H, 016H
ZT      BYTE    017H, 018H, 019H, 01AH, 01BH, 01CH, 01DH, 01EH
DEVT    BYTE    0DFH, 0E0H, 0E1H, 0E2H
OGT     BYTE    0E5H, 0E6H, 0E7H, 0E8H, 0E9H, 0EAH, 020H, 020H
BOOMT   BYTE    0F0H, 0F1H, 0F1H, 0F0H
CROWT   BYTE    05BH, 05CH, 05DH, 05EH
OSIZE   BYTE    022H, 011H, 022H, 011H, 023H, 011H, 011H, 022H
TCHR    BYTE    020H, 0F3H, 0F4H, 0F5H, 0F6H, 0F7H, 0F8H, 0F9H, 0FAH, 0F9H, 0FAH, 0FBH, 07CH, 0FDH, 0FEH, 0FFH
        BYTE    022H, 023H, 0A4H, 0A5H, 0A6H
TCLS    BYTE    000H, 001H, 001H, 001H, 001H, 001H, 001H, 003H, 003H, 004H, 004H, 002H, 005H, 001H, 001H, 001H
        BYTE    000H, 000H, 000H, 000H, 000H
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
JLEN    EQU     12
JTAB    BYTE    0FFH, 000H, 0FFH, 000H, 0FFH, 000H, 000H, 000H, 001H, 000H, 001H, 000H
WAVE    BYTE    000H, 0FFH, 0FFH, 000H, 000H, 001H, 001H, 000H
SCRTAB
        WORD    SCR0
        WORD    SCR1
        WORD    SCR2
        WORD    SCR3
        WORD    SCR4
        WORD    SCR5
        WORD    SCR6
        WORD    SCR7
        WORD    SCR8
        WORD    SCR9
SCR0    BYTE    001H, 007H, 007H, 007H, 0A0H, 002H, 0A0H, 007H, 007H, 007H, 002H, 0A0H, 007H, 005H, 0A0H, 007H
        BYTE    007H, 007H, 007H, 007H, 002H, 090H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 0A0H, 007H, 007H, 007H, 0A0H, 007H, 007H, 007H
        BYTE    006H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 001H, 081H, 007H, 007H, 007H, 007H
        BYTE    005H, 088H, 007H, 005H, 018H, 020H, 006H, 018H, 020H, 007H, 000H, 018H, 020H, 002H, 088H, 007H
        BYTE    005H, 028H, 030H, 006H, 028H, 030H, 007H, 000H, 028H, 030H, 002H, 088H, 005H, 00FH, 00FH, 00FH
        BYTE    00FH, 00FH, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H
        BYTE    017H, 002H, 011H, 011H, 0FFH
SCR1    BYTE    001H, 004H, 0A0H, 007H, 007H, 007H, 006H, 0A0H, 007H, 007H, 007H, 000H, 0A0H, 007H, 007H, 007H
        BYTE    007H, 002H, 0A0H, 006H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 001H, 0A0H, 007H, 007H, 007H
        BYTE    007H, 006H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 000H, 0A0H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 000H
        BYTE    018H, 020H, 002H, 018H, 020H, 007H, 007H, 007H, 007H, 000H, 028H, 030H, 002H, 028H, 030H, 007H
        BYTE    007H, 007H, 002H, 048H, 050H, 00FH, 00DH, 007H, 007H, 007H, 038H, 040H, 017H, 015H, 007H, 007H
        BYTE    001H, 018H, 020H, 003H, 038H, 040H, 017H, 015H, 00BH, 002H, 018H, 020H, 007H, 000H, 028H, 030H
        BYTE    003H, 038H, 040H, 017H, 017H, 011H, 002H, 028H, 030H, 002H, 00FH, 00DH, 017H, 017H, 011H, 00FH
        BYTE    017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 002H
        BYTE    017H, 00DH, 002H, 006H, 011H, 0FFH
SCR2    BYTE    000H, 007H, 007H, 007H, 005H, 0A0H, 007H, 007H, 007H, 007H, 007H, 006H, 0A0H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 004H, 0A0H, 007H, 007H, 007H, 0A0H, 007H, 007H, 007H, 007H, 004H, 0A0H, 007H
        BYTE    007H, 007H, 007H, 007H, 001H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 005H
        BYTE    0A0H, 007H, 001H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 006H, 081H, 007H, 007H, 007H, 007H, 005H, 088H, 006H, 05BH
        BYTE    001H, 05AH, 007H, 007H, 001H, 018H, 020H, 002H, 088H, 007H, 007H, 007H, 018H, 020H, 007H, 028H
        BYTE    030H, 002H, 088H, 007H, 007H, 007H, 028H, 030H, 004H, 00FH, 00CH, 007H, 005H, 00FH, 00CH, 017H
        BYTE    014H, 067H, 065H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 014H, 002H
        BYTE    021H, 011H, 0FFH
SCR3    BYTE    001H, 007H, 005H, 0A0H, 007H, 001H, 0A0H, 007H, 007H, 001H, 0A0H, 007H, 007H, 003H, 0A0H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 000H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 004H, 0A0H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 0A0H, 007H, 006H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 002H
        BYTE    018H, 020H, 005H, 018H, 020H, 007H, 007H, 007H, 005H, 028H, 030H, 005H, 028H, 030H, 007H, 007H
        BYTE    005H, 059H, 048H, 050H, 05FH, 05FH, 059H, 048H, 050H, 058H, 007H, 007H, 000H, 038H, 040H, 007H
        BYTE    007H, 001H, 038H, 040H, 007H, 007H, 001H, 038H, 040H, 007H, 007H, 001H, 038H, 040H, 007H, 007H
        BYTE    001H, 038H, 040H, 007H, 007H, 001H, 038H, 040H, 007H, 007H, 001H, 038H, 040H, 007H, 007H, 001H
        BYTE    038H, 040H, 007H, 007H, 001H, 038H, 040H, 007H, 007H, 001H, 038H, 040H, 004H, 018H, 020H, 007H
        BYTE    002H, 038H, 040H, 007H, 007H, 001H, 038H, 040H, 004H, 028H, 030H, 002H, 00FH, 00FH, 00FH, 00FH
        BYTE    00FH, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H
        BYTE    003H, 014H, 005H, 0FFH
SCR4    BYTE    004H, 007H, 001H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 003H, 0A0H, 007H, 003H, 0A0H, 007H
        BYTE    007H, 007H, 007H, 000H, 090H, 007H, 000H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 004H
        BYTE    0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 002H, 0A0H, 007H, 007H
        BYTE    003H, 0A0H, 007H, 007H, 007H, 000H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 002H
        BYTE    099H, 007H, 007H, 007H, 007H, 005H, 099H, 007H, 007H, 007H, 007H, 005H, 099H, 007H, 007H, 007H
        BYTE    007H, 005H, 099H, 007H, 007H, 007H, 007H, 005H, 099H, 004H, 018H, 020H, 007H, 007H, 007H, 006H
        BYTE    099H, 004H, 028H, 030H, 007H, 007H, 007H, 006H, 099H, 000H, 00FH, 00FH, 00FH, 00FH, 00FH, 017H
        BYTE    017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 005H, 01AH
        BYTE    011H, 0FFH
SCR5    BYTE    002H, 007H, 000H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 004H, 0A0H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 001H, 0A0H, 007H, 006H, 0A0H, 007H, 007H, 007H, 003H, 0A0H
        BYTE    007H, 000H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 004H
        BYTE    0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 001H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 004H
        BYTE    048H, 050H, 077H, 073H, 007H, 007H, 007H, 001H, 038H, 040H, 06FH, 06BH, 007H, 007H, 007H, 001H
        BYTE    038H, 040H, 06AH, 078H, 06BH, 078H, 06AH, 007H, 007H, 007H, 001H, 038H, 040H, 06FH, 06BH, 007H
        BYTE    007H, 007H, 001H, 038H, 040H, 06AH, 078H, 06BH, 078H, 06AH, 007H, 007H, 007H, 001H, 038H, 040H
        BYTE    06FH, 06BH, 007H, 001H, 00FH, 00FH, 00FH, 00FH, 00FH, 017H, 017H, 017H, 017H, 017H, 017H, 017H
        BYTE    017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 0FFH
SCR6    BYTE    002H, 007H, 007H, 007H, 007H, 0A0H, 007H, 007H, 007H, 005H, 0A0H, 002H, 0A0H, 005H, 0A0H, 007H
        BYTE    007H, 007H, 007H, 007H, 006H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    005H, 0A0H, 007H, 007H, 007H, 007H, 000H, 0A1H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 006H, 05BH, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    005H, 05AH, 007H, 000H, 05AH, 007H, 007H, 007H, 007H, 007H, 007H, 002H, 00FH, 00AH, 007H, 007H
        BYTE    001H, 00FH, 00AH, 017H, 012H, 007H, 007H, 001H, 017H, 017H, 015H, 007H, 007H, 001H, 017H, 017H
        BYTE    015H, 007H, 007H, 001H, 017H, 012H, 002H, 023H, 011H, 0FFH
SCR7    BYTE    002H, 007H, 007H, 007H, 004H, 0A0H, 007H, 007H, 001H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 000H, 0A0H, 007H, 007H, 003H, 0A0H, 000H, 0A0H, 005H, 0A0H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 006H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 003H, 0A0H, 007H, 007H, 007H, 077H, 073H, 007H, 007H, 007H, 004H, 069H, 078H, 06BH, 078H
        BYTE    069H, 007H, 007H, 007H, 005H, 06FH, 069H, 007H, 007H, 002H, 059H, 048H, 050H, 05FH, 05FH, 05FH
        BYTE    058H, 048H, 050H, 059H, 007H, 000H, 038H, 040H, 007H, 007H, 007H, 000H, 038H, 040H, 007H, 002H
        BYTE    038H, 040H, 007H, 007H, 007H, 000H, 038H, 040H, 007H, 002H, 038H, 040H, 007H, 007H, 007H, 000H
        BYTE    038H, 040H, 007H, 002H, 038H, 040H, 007H, 007H, 007H, 000H, 038H, 040H, 007H, 002H, 038H, 040H
        BYTE    007H, 007H, 007H, 000H, 038H, 040H, 007H, 002H, 038H, 040H, 007H, 001H, 069H, 007H, 004H, 038H
        BYTE    040H, 007H, 002H, 038H, 040H, 007H, 001H, 069H, 007H, 004H, 038H, 040H, 004H, 00FH, 00FH, 00FH
        BYTE    00FH, 00FH, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H
        BYTE    017H, 003H, 01EH, 004H, 0FFH
SCR8    BYTE    002H, 007H, 007H, 004H, 0A0H, 001H, 0A0H, 007H, 007H, 007H, 007H, 003H, 0A0H, 007H, 007H, 007H
        BYTE    004H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 004H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 004H
        BYTE    0A0H, 007H, 007H, 007H, 004H, 0A0H, 007H, 000H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 002H
        BYTE    05AH, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 05BH
        BYTE    004H, 05AH, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 005H, 00FH, 00BH
        BYTE    007H, 007H, 00FH, 00BH, 017H, 013H, 067H, 067H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H
        BYTE    017H, 017H, 017H, 013H, 003H, 00AH, 004H, 0FFH
SCR9    BYTE    006H, 007H, 004H, 0A0H, 007H, 004H, 0A0H, 004H, 0A0H, 007H, 007H, 004H, 0A0H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 001H, 0A0H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 000H, 0A0H, 007H
        BYTE    001H, 0A0H, 003H, 0A0H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 099H, 007H, 007H
        BYTE    007H, 007H, 005H, 099H, 002H, 074H, 007H, 007H, 007H, 005H, 099H, 002H, 06CH, 007H, 007H, 007H
        BYTE    005H, 099H, 002H, 06CH, 007H, 007H, 007H, 005H, 099H, 002H, 06CH, 007H, 007H, 007H, 005H, 099H
        BYTE    002H, 06CH, 007H, 007H, 007H, 005H, 099H, 000H, 00FH, 00FH, 00FH, 00FH, 00FH, 017H, 017H, 017H
        BYTE    017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 017H, 005H, 01AH, 011H, 0FFH
TUNE    BYTE    04AH, 014H, 03EH, 014H, 031H, 014H, 027H, 01EH, 025H, 00AH, 031H, 014H, 02FH, 014H, 031H, 014H
        BYTE    038H, 014H, 031H, 03CH, 04AH, 014H, 03EH, 014H, 031H, 014H, 025H, 014H, 021H, 00AH, 01FH, 00AH
        BYTE    021H, 014H, 025H, 014H, 027H, 014H, 02FH, 014H, 031H, 028H, 07FH, 014H, 025H, 014H, 031H, 014H
        BYTE    03EH, 014H, 034H, 01EH, 031H, 00AH, 03EH, 014H, 042H, 014H, 03EH, 014H, 04AH, 014H, 04FH, 03CH
        BYTE    04AH, 014H, 042H, 014H, 03EH, 014H, 038H, 014H, 031H, 014H, 02FH, 014H, 031H, 014H, 038H, 014H
        BYTE    04FH, 014H, 04AH, 028H, 07FH, 014H, 096H, 014H, 064H, 014H, 064H, 014H, 096H, 014H, 064H, 014H
        BYTE    064H, 014H, 070H, 014H, 04AH, 014H, 04AH, 014H, 064H, 014H, 042H, 014H, 042H, 014H, 02FH, 014H
        BYTE    025H, 014H, 01FH, 014H, 021H, 014H, 025H, 014H, 027H, 014H, 025H, 014H, 02FH, 014H, 038H, 014H
        BYTE    031H, 03CH, 038H, 014H, 02FH, 014H, 025H, 014H, 027H, 014H, 02FH, 014H, 031H, 014H, 038H, 00AH
        BYTE    03EH, 00AH, 042H, 014H, 04FH, 014H, 04AH, 028H, 07FH, 014H, 04AH, 014H, 03EH, 014H, 031H, 014H
        BYTE    027H, 01EH, 025H, 00AH, 031H, 014H, 02FH, 014H, 031H, 014H, 038H, 014H, 031H, 03CH, 04AH, 014H
        BYTE    03EH, 014H, 031H, 014H, 025H, 014H, 021H, 00AH, 01FH, 00AH, 021H, 014H, 025H, 014H, 027H, 014H
        BYTE    02FH, 014H, 031H, 028H, 07FH, 014H, 031H, 00AH, 034H, 00AH, 038H, 00AH, 03BH, 00AH, 03EH, 014H
        BYTE    042H, 014H, 03EH, 014H, 031H, 014H, 025H, 014H, 07FH, 00AH, 025H, 00AH, 027H, 014H, 025H, 03CH
        BYTE    01FH, 014H, 021H, 014H, 025H, 014H, 027H, 014H, 02FH, 014H, 038H, 014H, 042H, 014H, 04FH, 014H
        BYTE    042H, 014H, 04AH, 03CH, 096H, 014H, 064H, 014H, 064H, 014H, 096H, 014H, 064H, 014H, 064H, 014H
        BYTE    070H, 014H, 04AH, 014H, 04AH, 014H, 064H, 014H, 042H, 014H, 042H, 014H, 025H, 014H, 031H, 014H
        BYTE    03EH, 014H, 034H, 01EH, 031H, 00AH, 03EH, 014H, 042H, 014H, 03EH, 014H, 04AH, 014H, 04FH, 03CH
        BYTE    04AH, 014H, 042H, 014H, 03EH, 014H, 038H, 014H, 031H, 014H, 02FH, 014H, 031H, 014H, 038H, 014H
        BYTE    04FH, 014H, 04AH, 028H, 07FH, 014H, 02FH, 014H, 025H, 014H, 01FH, 014H, 021H, 014H, 025H, 014H
        BYTE    027H, 014H, 025H, 014H, 02FH, 014H, 038H, 014H, 031H, 03CH, 038H, 014H, 02FH, 014H, 025H, 014H
        BYTE    027H, 014H, 02FH, 014H, 031H, 014H, 038H, 00AH, 03EH, 00AH, 042H, 014H, 04FH, 014H, 04AH, 028H
        BYTE    07FH, 014H, 031H, 00AH, 034H, 00AH, 038H, 00AH, 03BH, 00AH, 03EH, 014H, 042H, 014H, 03EH, 014H
        BYTE    031H, 014H, 025H, 014H, 07FH, 00AH, 025H, 00AH, 027H, 014H, 025H, 03CH, 01FH, 014H, 021H, 014H
        BYTE    025H, 014H, 027H, 014H, 02FH, 014H, 038H, 014H, 042H, 014H, 04FH, 014H, 042H, 014H, 04AH, 03CH
        BYTE    000H
TX1      TEXT    "AUTO"
        BYTE    0
TX2      TEXT    "    "
        BYTE    0
TX3      TEXT    "TIME"
        BYTE    0
TX4      TEXT    "STAGE"
        BYTE    0
TX5      TEXT    "ON TO THE NEXT STAGE"
        BYTE    0
TX6      TEXT    "  THE GATE IS OPEN  "
        BYTE    0
TX23     TEXT    "GRAVE  KNIGHT"
        BYTE    0
TX24     TEXT    "FIGHT THROUGH THE GRAVEYARD AND"
        BYTE    0
TX25     TEXT    "THE HAUNTED TOWN TO THE CASTLE."
        BYTE    0
TX26     TEXT    "LEFT RIGHT   WALK"
        BYTE    0
TX27     TEXT    "UP           JUMP / CLIMB"
        BYTE    0
TX28     TEXT    "DOWN         CLIMB DOWN"
        BYTE    0
TX29     TEXT    "SPACE        THROW, HOLD TO REPEAT"
        BYTE    0
TX30     TEXT    "A            AUTO THROW ON/OFF"
        BYTE    0
TX31     TEXT    "M            SOUND ON/OFF"
        BYTE    0
TX32     TEXT    "ESC          QUIT"
        BYTE    0
TX33     TEXT    "TO JUMP FORWARD, LET GO OF THE ARROW"
        BYTE    0
TX34     TEXT    "AND PRESS UP AT ONCE."
        BYTE    0
TX35     TEXT    "ONE HIT TAKES YOUR ARMOUR, THE NEXT"
        BYTE    0
TX36     TEXT    "YOUR LIFE. POTS GIVE POINTS, ARMOUR"
        BYTE    0
TX37     TEXT    "PUTS IT BACK. BEAT THE OGRE AT THE"
        BYTE    0
TX38     TEXT    "GATE TO MOVE ON."
        BYTE    0
TX39     TEXT    "SPACE  TO  START"
        BYTE    0
TX40     TEXT    "HIGH"
        BYTE    0
TX41     TEXT    "   THE GRAVEYARD    "
        BYTE    0
TX42     TEXT    "     GAME OVER      "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C1H, 0C3H, 0C3H, 0C3H, 0C1H, 047H, 04BH, 04BH
        BYTE    0F0H, 0F8H, 0D8H, 0F8H, 0F0H, 078H, 074H, 076H, 04BH, 043H, 043H, 046H, 044H, 04CH, 040H, 040H
        BYTE    070H, 070H, 058H, 04CH, 044H, 046H, 040H, 040H, 0C1H, 0C3H, 0C3H, 0C3H, 0C1H, 043H, 045H, 045H
        BYTE    045H, 043H, 041H, 041H, 041H, 043H, 040H, 040H, 070H, 070H, 060H, 060H, 050H, 048H, 040H, 040H
        BYTE    0C3H, 0C7H, 0C6H, 0C7H, 0C3H, 047H, 04BH, 05BH, 0E0H, 0F0H, 0F0H, 0F0H, 0E0H, 078H, 074H, 074H
        BYTE    043H, 043H, 046H, 04CH, 048H, 058H, 040H, 040H, 074H, 070H, 070H, 058H, 048H, 04CH, 040H, 040H
        BYTE    0E0H, 0F0H, 0F0H, 0F0H, 0E0H, 070H, 068H, 068H, 043H, 043H, 041H, 041H, 042H, 044H, 040H, 040H
        BYTE    068H, 070H, 060H, 060H, 060H, 070H, 040H, 040H, 0C1H, 0C7H, 0C6H, 0C7H, 0C3H, 04FH, 04BH, 04BH
        BYTE    0F0H, 0FCH, 0ECH, 0FCH, 0F8H, 07EH, 07AH, 07AH, 043H, 043H, 042H, 046H, 040H, 040H, 040H, 040H
        BYTE    078H, 058H, 04CH, 044H, 044H, 040H, 040H, 040H, 0C3H, 0CFH, 0CDH, 0CFH, 0C7H, 04FH, 057H, 057H
        BYTE    0E0H, 0F8H, 0D8H, 0F8H, 0F0H, 07EH, 074H, 074H, 047H, 046H, 04CH, 048H, 048H, 040H, 040H, 040H
        BYTE    070H, 070H, 050H, 058H, 040H, 040H, 040H, 040H, 083H, 087H, 085H, 087H, 083H, 087H, 08FH, 08BH
        BYTE    0A0H, 0B0H, 090H, 0B0H, 0A0H, 0B8H, 0BEH, 0B0H, 083H, 083H, 043H, 046H, 044H, 04CH, 040H, 040H
        BYTE    0B0H, 0B0H, 050H, 050H, 058H, 040H, 040H, 040H, 081H, 083H, 082H, 083H, 081H, 087H, 0BFH, 083H
        BYTE    0B0H, 0B8H, 0A8H, 0B8H, 0B0H, 0B8H, 0B8H, 0B4H, 083H, 083H, 042H, 042H, 046H, 040H, 040H, 040H
        BYTE    0B0H, 0B0H, 070H, 058H, 048H, 04CH, 040H, 040H, 000H, 000H, 000H, 000H, 012H, 03FH, 03FH, 03FH
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    062H, 054H, 049H, 04AH, 04CH, 048H, 048H, 048H, 04CH, 04CH, 04CH, 04CH, 04CH, 04CH, 05CH, 07CH
        BYTE    08EH, 098H, 0B0H, 0B0H, 0B0H, 098H, 08EH, 080H, 0FFH, 0EAH, 0EAH, 0EAH, 0FFH, 0EAH, 0EAH, 0EAH
        BYTE    0C0H, 0C0H, 0C4H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 040H, 05DH, 07FH, 05EH, 04CH, 054H, 040H, 040H
        BYTE    044H, 04EH, 07FH, 07FH, 052H, 040H, 040H, 040H, 040H, 06EH, 07FH, 05EH, 04CH, 04AH, 040H, 040H
        BYTE    048H, 05CH, 07FH, 07FH, 052H, 040H, 040H, 040H, 026H, 037H, 0BAH, 03FH, 01FH, 00FH, 007H, 00FH
        BYTE    019H, 03BH, 097H, 03FH, 03EH, 03CH, 038H, 03CH, 01BH, 013H, 003H, 004H, 00CH, 000H, 000H, 000H
        BYTE    036H, 032H, 030H, 008H, 00CH, 000H, 000H, 000H, 0CCH, 0DEH, 0EDH, 0FFH, 0FFH, 0FFH, 0EAH, 0C0H
        BYTE    0CCH, 0DEH, 0EDH, 0FFH, 0FFH, 0FFH, 0D5H, 0C0H, 087H, 08FH, 09BH, 09FH, 08DH, 087H, 00FH, 01FH
        BYTE    0B8H, 0BCH, 0B6H, 0BEH, 0ACH, 0B8H, 03CH, 03EH, 03FH, 037H, 027H, 027H, 007H, 007H, 006H, 006H
        BYTE    03FH, 03BH, 039H, 039H, 038H, 038H, 018H, 018H, 00EH, 00CH, 01CH, 000H, 000H, 000H, 000H, 000H
        BYTE    01CH, 00CH, 00EH, 000H, 000H, 000H, 000H, 000H, 0C0H, 0C0H, 0C2H, 0FFH, 0C2H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C8H, 0FFH, 0C8H, 0C0H, 0C0H, 0C0H, 080H, 08CH, 01EH, 03FH, 03FH, 09EH, 08CH, 000H
        BYTE    080H, 08CH, 09EH, 0BFH, 0ADH, 0BFH, 09EH, 080H, 0C0H, 0F3H, 0FFH, 0EDH, 0FFH, 0DEH, 0DEH, 0C0H
        BYTE    0A4H, 092H, 00CH, 03FH, 00CH, 012H, 0A1H, 080H, 012H, 021H, 080H, 0A1H, 080H, 0A1H, 012H, 000H
        BYTE    0DCH, 0FEH, 0F6H, 0FEH, 0DCH, 0C0H, 0C0H, 0C0H, 0BFH, 0ADH, 012H, 024H, 009H, 012H, 024H, 008H
        BYTE    012H, 024H, 009H, 012H, 024H, 009H, 012H, 024H, 0C7H, 0CCH, 0D9H, 0D3H, 0D1H, 0D1H, 0D0H, 0D0H
        BYTE    0F8H, 0CCH, 0E6H, 0F2H, 0E2H, 0E2H, 0C2H, 0C2H, 0D3H, 0D0H, 0D0H, 0D0H, 0D0H, 0D0H, 0FFH, 0FFH
        BYTE    0F2H, 0C2H, 0C2H, 0C2H, 0C2H, 0C2H, 0FFH, 0FFH, 0A0H, 0BFH, 0A0H, 0A0H, 0A0H, 0BFH, 0A0H, 0A0H
        BYTE    081H, 0BFH, 081H, 081H, 081H, 0BFH, 081H, 081H, 0FFH, 0FFH, 0AAH, 088H, 080H, 080H, 080H, 080H
        BYTE    040H, 040H, 076H, 049H, 040H, 06CH, 053H, 040H, 03FH, 008H, 03FH, 001H, 03FH, 008H, 03FH, 001H
        BYTE    07FH, 06AH, 07FH, 055H, 07FH, 06AH, 07FH, 055H, 03FH, 021H, 0ADH, 0ADH, 0A1H, 0ADH, 02DH, 03FH
        END

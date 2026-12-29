;=====================================================================
; SK.ASM - SCRAMBLEX for the COMX-35 (1802 machine code, A18 syntax)
; An original scrolling soldier game.  Start: CALL(@4500).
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
FSR     EQU     08800H
CSR     EQU     08840H
OBJ     EQU     08C00H
SHOT    EQU     08D00H
BOMB    EQU     08C70H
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
SY      EQU     0AA2EH
SX      EQU     0AA2FH
LIVES   EQU     0AA30H
STAGE   EQU     0AA31H
ROUND   EQU     0AA32H
TOPV    EQU     0AA33H
SCX     EQU     0AA34H
SCT     EQU     0AA35H
FUEL    EQU     0AA36H
FUELT   EQU     0AA37H
DEAD    EQU     0AA38H
INV     EQU     0AA39H
SLOT    EQU     0AA3AH
TX      EQU     0AA3BH
TY      EQU     0AA3CH
TS      EQU     0AA3DH
CNT     EQU     0AA3EH
ANIM    EQU     0AA3FH
LTIM    EQU     0AA40H
BTIM    EQU     0AA41H
MSGT    EQU     0AA42H
FIREQ   EQU     0AA43H
AUTO    EQU     0AA44H
STEPS   EQU     0AA45H
SPOS    EQU     0AA46H
FH      EQU     0AA48H
CH      EQU     0AA49H
FK      EQU     0AA4AH
GTMP    EQU     0AA4BH
STSEED  EQU     0AA4CH
STFH    EQU     0AA4EH
STCH    EQU     0AA4FH
PFH     EQU     0AA50H
PCH     EQU     0AA51H
PFK     EQU     0AA52H
SPLEN   EQU     0AA53H
OBJT    EQU     0AA54H
BASEOK  EQU     0AA55H
NOFUEL  EQU     0AA56H
TMPX    EQU     0AA57H
HOLD    EQU     0AA58H
SCRD    EQU     0AA59H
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
POS     LDI     HIGH TOPV
        PHI     RA
        LDI     LOW TOPV
        PLO     RA
        LDN     RA
        STR     R2
        GHI     RE
        ADD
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
        LDI     HIGH TOPV
        PHI     RC
        LDI     LOW TOPV
        PLO     RC
        LDN     RC
        STR     R2
        GHI     RE
        ADD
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
        LDI     HIGH TOPV
        PHI     RA
        LDI     LOW TOPV
        PLO     RA
        LDN     RA
        STR     R2
        GHI     RE
        ADD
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
ROCKET  EQU     1
FUELO   EQU     2
SAUCER  EQU     3
METEOR  EQU     4
BASEO   EQU     5
BOOMO   EQU     8
COLB    STR     R2
        LDI     HIGH (SCX)
        PHI     RA
        LDI     LOW (SCX)
        PLO     RA
        LDN     RA
        ADD
        ANI     63
        ADI     LOW FSR
        PLO     RA
        LDI     HIGH FSR
        PHI     RA
        LDN     RA
        PHI     R9
        GLO     RA
        ADI     40H
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R5
TERC    PLO     RF
        GHI     R9
        ANI     1FH
        STR     R2
        GLO     RF
        SM
        LBNF    TC5
        LBNZ    TC2
        GHI     R9
        ANI     80H
        LBZ     TC1
        LDI     27
        SEP     R5
TC1     LDI     148
        SEP     R5
TC2     GHI     R9
        ANI     80H
        LBZ     TC3
        LDI     26
        SEP     R5
TC3     LDI     147
        SEP     R5
TC5     XRI     0FFH
        LBNZ    TC7
        GHI     R9
        ANI     60H
        LBZ     TC7
        XRI     20H
        LBNZ    TC6
        LDI     149
        SEP     R5
TC6     LDI     150
        SEP     R5
TC7     GLO     R9
        ANI     1FH
        LBZ     TCS
        STR     R2
        GLO     RF
        SM
        LBNF    TC8
        LBNZ    TC9
        LDI     151
        SEP     R5
TC8     LDI     147
        SEP     R5
TC9     XRI     1
        LBNZ    TCS
        GLO     R9
        ANI     60H
        LBZ     TCS
        XRI     20H
        LBNZ    TC10
        LDI     152
        SEP     R5
TC10    LDI     153
        SEP     R5
TCS     LDI     20H
        SEP     R5
SOLIDS
        SEP     R4
        WORD    SOLID
        LBZ     SOX
        XRI     20H
        XRI     149
        LBZ     SOX
        XRI     3
        LBZ     SOX
        XRI     14
        LBZ     SOX
        XRI     1
SOX     SEP     R5
SOLID   GLO     R8
        SEP     R4
        WORD    COLB
        GHI     R8
        SEP     R4
        WORD    TERC
        XRI     20H
        SEP     R5
GENCOL
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     4
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     GC5
        LDI     HIGH (GTMP)
        PHI     RA
        LDI     LOW (GTMP)
        PLO     RA
        LDN     RA
        LBNZ    GC4
        SEP     R4
        WORD    RAND
        ANI     3
        ADI     3
        PLO     R7
        LDI     HIGH (GTMP)
        PHI     RA
        LDI     LOW (GTMP)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     0
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     1
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        SM
        ADI     1
        PLO     R9
        SEP     R4
        WORD    RAND
        ANI     31
GC3     STR     R2
        GLO     R9
        SD
        LBNF    GC3A
        STR     R2
        LBR     GC3
GC3A
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     0
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FK)
        PHI     RA
        LDI     LOW (FK)
        PLO     RA
        LDI     128
        STR     RA
GC4
        LDI     HIGH (GTMP)
        PHI     RA
        LDI     LOW (GTMP)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     GC8
GC5
        LDI     HIGH (FK)
        PHI     RA
        LDI     LOW (FK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HOLD)
        PHI     RA
        LDI     LOW (HOLD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        XOR
        LBZ     GC5A
        SEP     R4
        WORD    RAND
        ANI     31
        LBNZ    GC5B
GC5A
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     0
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     1
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        SM
        ADI     1
        PLO     R9
        SEP     R4
        WORD    RAND
        ANI     31
GC5C    STR     R2
        GLO     R9
        SD
        LBNF    GC5D
        STR     R2
        LBR     GC5C
GC5D
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     0
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (HOLD)
        PHI     RA
        LDI     LOW (HOLD)
        PLO     RA
        GLO     R7
        STR     RA
GC5B
        SEP     R4
        WORD    RAND
        ANI     3
        LBZ     GC7A
        LDI     HIGH (HOLD)
        PHI     RA
        LDI     LOW (HOLD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        SM
        LBZ     GC7A
        LBDF    GC6
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     GC7A
GC6
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
GC7A
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     0
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        SM
        LBDF    GC7B
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
GC7B
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     1
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        SD
        LBDF    GC8
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
GC8
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     3
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        LBNZ    GC9
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        LBZ     GC12
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     GC12
GC9
        SEP     R4
        WORD    RAND
        ANI     3
        LBZ     GC10
        XRI     1
        LBZ     GC11
        LBR     GC11A
GC10
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     GC11A
GC11
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
GC11A
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     2
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        SM
        LBDF    GC11B
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
GC11B
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     3
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        SD
        LBDF    GC12
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
GC12
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        ADI     6
        STR     R2
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        SM
        LBDF    GC13
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        LBZ     GC12A
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     GC12
GC12A
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     GC12
GC13
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        XRI     4
        LBNZ    GC14
        LDI     HIGH (SPLEN)
        PHI     RA
        LDI     LOW (SPLEN)
        PLO     RA
        LDN     RA
        SMI     20
        LBNF    GC14
        SMI     12
        LBDF    GC14
        LDI     HIGH (PFH)
        PHI     RA
        LDI     LOW (PFH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FK)
        PHI     RA
        LDI     LOW (FK)
        PLO     RA
        LDI     0
        STR     RA
GC14
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PFH)
        PHI     RA
        LDI     LOW (PFH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SCX)
        PHI     RA
        LDI     LOW (SCX)
        PLO     RA
        LDN     RA
        ADI     40
        ANI     63
        ADI     LOW FSR
        PLO     RD
        LDI     HIGH FSR
        PHI     RD
        LDI     HIGH (FK)
        PHI     RA
        LDI     LOW (FK)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        OR
        STR     RD
        GLO     RD
        ADI     40H
        PLO     RD
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        STR     RD
        LDI     HIGH (SCX)
        PHI     RA
        LDI     LOW (SCX)
        PLO     RA
        LDN     RA
        ADI     39
        ANI     63
        PLO     R9
        ADI     LOW FSR
        PLO     RD
        LDI     HIGH FSR
        PHI     RD
        LDN     RD
        ANI     80H
        LBNZ    GC18
        LDN     RD
        ANI     1FH
        PLO     RF
        GLO     R9
        ADI     1
        ANI     63
        ADI     LOW FSR
        PLO     RC
        LDI     HIGH FSR
        PHI     RC
        LDN     RC
        ANI     1FH
        ADI     1
        STR     R2
        GLO     RF
        XOR
        LBNZ    GC16
        LDN     RD
        ORI     20H
        STR     RD
        LBR     GC18
GC16   GLO     R9
        SMI     1
        ANI     63
        ADI     LOW FSR
        PLO     RC
        LDN     RC
        ANI     1FH
        ADI     1
        STR     R2
        GLO     RF
        XOR
        LBNZ    GC18
        LDN     RD
        ORI     40H
        STR     RD
GC18    GLO     RD
        ADI     40H
        PLO     RD
        LDN     RD
        ANI     1FH
        LBZ     GC21
        PLO     RF
        GLO     R9
        ADI     1
        ANI     63
        ADI     LOW CSR
        PLO     RC
        LDN     RC
        ANI     1FH
        SMI     1
        STR     R2
        GLO     RF
        XOR
        LBNZ    GC19
        LDN     RD
        ORI     20H
        STR     RD
        LBR     GC21
GC19    GLO     R9
        SMI     1
        ANI     63
        ADI     LOW CSR
        PLO     RC
        LDN     RC
        ANI     1FH
        SMI     1
        STR     R2
        GLO     RF
        XOR
        LBNZ    GC21
        LDN     RD
        ORI     40H
        STR     RD
GC21    GLO     RD
        SMI     40H
        PLO     RD
        LDN     RD
        ANI     60H
        LBNZ    GC30
        LDN     RD
        ANI     1FH
        SMI     1
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDI     39
        STR     RA
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        XRI     4
        LBNZ    GC22
        LDI     HIGH (SPLEN)
        PHI     RA
        LDI     LOW (SPLEN)
        PLO     RA
        LDN     RA
        XRI     24
        LBNZ    GC22
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     5
        STR     RA
        SEP     R4
        WORD    NEWOBJ
        LBR     GC30
GC22
        SEP     R4
        WORD    RAND
        ANI     7FH
        PLO     R9
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     5
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R9
        SM
        LBDF    GC23
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    NEWOBJ
        LBR     GC30
GC23
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     6
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R9
        SM
        LBDF    GC30
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     GC30
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R4
        WORD    NEWOBJ
GC30
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     7
        ADI     LOW STT
        PLO     RA
        LDI     HIGH STT
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     GCX
        PLO     R9
        SEP     R4
        WORD    RAND
        ANI     15
        LBNZ    GCX
        GLO     R9
        PLO     R7
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDI     39
        STR     RA
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        ADI     2
        PLO     R9
        SEP     R4
        WORD    RAND
        ANI     7
        STR     R2
        GLO     R9
        ADD
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        ADI     3
        STR     R2
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        SM
        LBNF    GCX
        SEP     R4
        WORD    NEWOBJ
GCX     SEP     R5
NEWOBJ  LDI     0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
NO1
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
        LBZ     NO2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     12
        LBNZ    NO1
        SEP     R5
NO2
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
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
        LDI     0
        STR     RB
        INC     RB
        LDI     6
        STR     RB
        INC     RB
        LDI     0
        INC     RB
        STR     RB
        SEP     R5
SCROLL
        LDI     HIGH (SCX)
        PHI     RA
        LDI     LOW (SCX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    GENCOL
        LDI     HIGH (SPLEN)
        PHI     RA
        LDI     LOW (SPLEN)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (SCX)
        PHI     RA
        LDI     LOW (SCX)
        PLO     RA
        LDN     RA
        PHI     RF
        LDI     0
        PLO     R8
SR1     GHI     RF
        STR     R2
        GLO     R8
        ADD
        ANI     3FH
        PLO     RA
        LDI     HIGH FSR
        PHI     RA
        LDN     RA
        PHI     RB
        GLO     RA
        ORI     40H
        PLO     RA
        LDN     RA
        PLO     RB
        GLO     RA
        SMI     1
        ANI     3FH
        PLO     RA
        LDN     RA
        PHI     R9
        GLO     RA
        ORI     40H
        PLO     RA
        LDN     RA
        PLO     R9
        GHI     RB
        STR     R2
        GHI     R9
        XOR
        LBZ     SR5
        GHI     RB
        ANI     1FH
        STR     R2
        GHI     R9
        ANI     1FH
        SM
        LBDF    SR2
        GHI     R9
        ANI     1FH
        LBR     SR2A
SR2     LDN     R2
SR2A    SMI     1
        LBNZ    SR3
        LDI     1
SR3     PHI     R8
        GHI     RB
        ANI     1FH
        STR     R2
        GHI     R9
        ANI     1FH
        SD
        LBNF    SR4
        LDN     R2
        LBR     SR4A
SR4     GHI     R9
        ANI     1FH
SR4A
        PLO     R7
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        GLO     R7
        STR     RA
BL1
        GHI     R8
        SMI     24
        LBDF    BL1X
        GHI     RB
        ANI     1FH
        STR     R2
        GHI     R8
        SM
        LBNF    T1_5
        LBNZ    T1_2
        GHI     RB
        ANI     80H
        LBZ     T1_1
        LDI     27
        LBR     T1_E
T1_1     LDI     148
        LBR     T1_E
T1_2     GHI     RB
        ANI     80H
        LBZ     T1_3
        LDI     26
        LBR     T1_E
T1_3     LDI     147
        LBR     T1_E
T1_5     XRI     0FFH
        LBNZ    T1_7
        GHI     RB
        ANI     60H
        LBZ     T1_7
        XRI     20H
        LBNZ    T1_6
        LDI     149
        LBR     T1_E
T1_6     LDI     150
        LBR     T1_E
T1_7     GLO     RB
        ANI     1FH
        LBZ     T1_S
        STR     R2
        GHI     R8
        SM
        LBNF    T1_8
        LBNZ    T1_9
        LDI     151
        LBR     T1_E
T1_8     LDI     147
        LBR     T1_E
T1_9     XRI     1
        LBNZ    T1_S
        GLO     RB
        ANI     60H
        LBZ     T1_S
        XRI     20H
        LBNZ    T1_A
        LDI     152
        LBR     T1_E
T1_A     LDI     153
        LBR     T1_E
T1_S     LDI     20H
T1_E
        STXD
        GHI     R9
        ANI     1FH
        STR     R2
        GHI     R8
        SM
        LBNF    T2_5
        LBNZ    T2_2
        GHI     R9
        ANI     80H
        LBZ     T2_1
        LDI     27
        LBR     T2_E
T2_1     LDI     148
        LBR     T2_E
T2_2     GHI     R9
        ANI     80H
        LBZ     T2_3
        LDI     26
        LBR     T2_E
T2_3     LDI     147
        LBR     T2_E
T2_5     XRI     0FFH
        LBNZ    T2_7
        GHI     R9
        ANI     60H
        LBZ     T2_7
        XRI     20H
        LBNZ    T2_6
        LDI     149
        LBR     T2_E
T2_6     LDI     150
        LBR     T2_E
T2_7     GLO     R9
        ANI     1FH
        LBZ     T2_S
        STR     R2
        GHI     R8
        SM
        LBNF    T2_8
        LBNZ    T2_9
        LDI     151
        LBR     T2_E
T2_8     LDI     147
        LBR     T2_E
T2_9     XRI     1
        LBNZ    T2_S
        GLO     R9
        ANI     60H
        LBZ     T2_S
        XRI     20H
        LBNZ    T2_A
        LDI     152
        LBR     T2_E
T2_A     LDI     153
        LBR     T2_E
T2_S     LDI     20H
T2_E
        IRX
        XOR
        LBZ     BL1N
        LDN     R2
        PLO     RF
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        GLO     RF
        SEP     R1
BL1N
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R8
        XOR
        LBZ     BL1X
        GHI     R8
        ADI     1
        PHI     R8
        LBR     BL1
BL1X
SR5     GLO     RB
        STR     R2
        GLO     R9
        XOR
        LBZ     SR9
        GLO     RB
        ANI     1FH
        STR     R2
        GLO     R9
        ANI     1FH
        SM
        LBDF    SR6
        GLO     R9
        ANI     1FH
        LBR     SR6A
SR6     LDN     R2
SR6A    LBNZ    SR7
        LDI     1
SR7     PHI     R8
        GLO     RB
        ANI     1FH
        STR     R2
        GLO     R9
        ANI     1FH
        SD
        LBNF    SR8
        LDN     R2
        LBR     SR8A
SR8     GLO     R9
        ANI     1FH
SR8A    ADI     1
        PLO     R7
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        GLO     R7
        STR     RA
BL2
        GHI     R8
        SMI     24
        LBDF    BL2X
        GHI     RB
        ANI     1FH
        STR     R2
        GHI     R8
        SM
        LBNF    T3_5
        LBNZ    T3_2
        GHI     RB
        ANI     80H
        LBZ     T3_1
        LDI     27
        LBR     T3_E
T3_1     LDI     148
        LBR     T3_E
T3_2     GHI     RB
        ANI     80H
        LBZ     T3_3
        LDI     26
        LBR     T3_E
T3_3     LDI     147
        LBR     T3_E
T3_5     XRI     0FFH
        LBNZ    T3_7
        GHI     RB
        ANI     60H
        LBZ     T3_7
        XRI     20H
        LBNZ    T3_6
        LDI     149
        LBR     T3_E
T3_6     LDI     150
        LBR     T3_E
T3_7     GLO     RB
        ANI     1FH
        LBZ     T3_S
        STR     R2
        GHI     R8
        SM
        LBNF    T3_8
        LBNZ    T3_9
        LDI     151
        LBR     T3_E
T3_8     LDI     147
        LBR     T3_E
T3_9     XRI     1
        LBNZ    T3_S
        GLO     RB
        ANI     60H
        LBZ     T3_S
        XRI     20H
        LBNZ    T3_A
        LDI     152
        LBR     T3_E
T3_A     LDI     153
        LBR     T3_E
T3_S     LDI     20H
T3_E
        STXD
        GHI     R9
        ANI     1FH
        STR     R2
        GHI     R8
        SM
        LBNF    T4_5
        LBNZ    T4_2
        GHI     R9
        ANI     80H
        LBZ     T4_1
        LDI     27
        LBR     T4_E
T4_1     LDI     148
        LBR     T4_E
T4_2     GHI     R9
        ANI     80H
        LBZ     T4_3
        LDI     26
        LBR     T4_E
T4_3     LDI     147
        LBR     T4_E
T4_5     XRI     0FFH
        LBNZ    T4_7
        GHI     R9
        ANI     60H
        LBZ     T4_7
        XRI     20H
        LBNZ    T4_6
        LDI     149
        LBR     T4_E
T4_6     LDI     150
        LBR     T4_E
T4_7     GLO     R9
        ANI     1FH
        LBZ     T4_S
        STR     R2
        GHI     R8
        SM
        LBNF    T4_8
        LBNZ    T4_9
        LDI     151
        LBR     T4_E
T4_8     LDI     147
        LBR     T4_E
T4_9     XRI     1
        LBNZ    T4_S
        GLO     R9
        ANI     60H
        LBZ     T4_S
        XRI     20H
        LBNZ    T4_A
        LDI     152
        LBR     T4_E
T4_A     LDI     153
        LBR     T4_E
T4_S     LDI     20H
T4_E
        IRX
        XOR
        LBZ     BL2N
        LDN     R2
        PLO     RF
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        GLO     RF
        SEP     R1
BL2N
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R8
        XOR
        LBZ     BL2X
        GHI     R8
        ADI     1
        PHI     R8
        LBR     BL2
BL2X
SR9     INC     R8
        GLO     R8
        XRI     40
        LBNZ    SR1
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDI     0
        STR     RA
SR10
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
        LBZ     SR11
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        XRI     0FFH
        LBNZ    SR11
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
SR11
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     12
        LBNZ    SR10
        LDI     HIGH (BOMB)
        PHI     RB
        LDI     LOW (BOMB)
        PLO     RB
SR12    LDN     RB
        LBZ     SR13
        INC     RB
        LDN     RB
        SMI     1
        STR     RB
        DEC     RB
        XRI     0FFH
        LBNZ    SR13
        STR     RB
SR13    GLO     RB
        ADI     4
        PLO     RB
        XRI     LOW (BOMB+8)
        LBNZ    SR12
        SEP     R5
DRAWALL LDI     0
        PLO     R8
DA1     GLO     R8
        SEP     R4
        WORD    COLB
        LDI     1
        PHI     R8
DA2     GHI     R8
        SEP     R4
        WORD    TERC
        PLO     R7
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        GLO     R7
        SEP     R1
        GHI     R8
        ADI     1
        PHI     R8
        XRI     24
        LBNZ    DA2
        INC     R8
        GLO     R8
        XRI     40
        LBNZ    DA1
        SEP     R5
STAGEGO
        LDI     HIGH (RND)
        PHI     RA
        LDI     LOW (RND)
        PLO     RA
        LDA     RA
        STR     R2
        LDI     HIGH (STSEED)
        PHI     RB
        LDI     LOW (STSEED)
        PLO     RB
        LDN     R2
        STR     RB
        INC     RB
        LDN     RA
        STR     RB
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (STFH)
        PHI     RA
        LDI     LOW (STFH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (STCH)
        PHI     RA
        LDI     LOW (STCH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SPLEN)
        PHI     RA
        LDI     LOW (SPLEN)
        PLO     RA
        LDI     200
        STR     RA
        LDI     HIGH (BASEOK)
        PHI     RA
        LDI     LOW (BASEOK)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
RESTART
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
        LDI     HIGH (OBJ)
        PHI     RD
        LDI     LOW (OBJ)
        PLO     RD
        LDI     HIGH (128)
        PHI     RE
        LDI     LOW (128)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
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
        LDI     HIGH (STSEED)
        PHI     RB
        LDI     LOW (STSEED)
        PLO     RB
        LDI     HIGH (RND)
        PHI     RA
        LDI     LOW (RND)
        PLO     RA
        LDA     RB
        STR     RA
        INC     RA
        LDN     RB
        STR     RA
        LDI     HIGH (STFH)
        PHI     RA
        LDI     LOW (STFH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        GLO     R7
        STR     RA
        PLO     R7
        LDI     HIGH (PFH)
        PHI     RA
        LDI     LOW (PFH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (STCH)
        PHI     RA
        LDI     LOW (STCH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SPLEN)
        PHI     RA
        LDI     LOW (SPLEN)
        PLO     RA
        LDI     200
        STR     RA
        LDI     HIGH (GTMP)
        PHI     RA
        LDI     LOW (GTMP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCX)
        PHI     RA
        LDI     LOW (SCX)
        PLO     RA
        LDI     216
        STR     RA
        LDI     41
        PLO     R8
RS1     GLO     R8
        STXD
        SEP     R4
        WORD    GENCOL
        LDI     HIGH (SCX)
        PHI     RA
        LDI     LOW (SCX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        IRX
        LDX
        PLO     R8
        DEC     R8
        GLO     R8
        LBNZ    RS1
        LDI     HIGH (SCX)
        PHI     RA
        LDI     LOW (SCX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (SPLEN)
        PHI     RA
        LDI     LOW (SPLEN)
        PLO     RA
        LDI     200
        STR     RA
        LDI     HIGH (OBJ)
        PHI     RD
        LDI     LOW (OBJ)
        PLO     RD
        LDI     HIGH (128)
        PHI     RE
        LDI     LOW (128)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        SEP     R4
        WORD    DRAWALL
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDI     3
        STR     RA
        LDI     4
        SEP     R4
        WORD    COLB
        GHI     R9
        ANI     1FH
        STR     R2
        GLO     R9
        ANI     1FH
        ADD
        SHR
        PLO     R7
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (FUELT)
        PHI     RA
        LDI     LOW (FUELT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (SCT)
        PHI     RA
        LDI     LOW (SCT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NOFUEL)
        PHI     RA
        LDI     LOW (NOFUEL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BASEOK)
        PHI     RA
        LDI     LOW (BASEOK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SHOT)
        PHI     RD
        LDI     LOW (SHOT)
        PLO     RD
        LDI     HIGH (32)
        PHI     RE
        LDI     LOW (32)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (BOMB)
        PHI     RD
        LDI     LOW (BOMB)
        PLO     RD
        LDI     HIGH (8)
        PHI     RE
        LDI     LOW (8)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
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
        SEP     R4
        WORD    STNAME
        SEP     R5
STNAME
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW NMT
        PLO     RA
        LDI     HIGH NMT
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDI     HIGH (11)
        PHI     RE
        LDI     LOW (11)
        PLO     RE
SN1     LDA     RB
        LBZ     SN2
        ORI     80H
        SEP     R1
        INC     RE
        LBR     SN1
SN2
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     60
        STR     RA
        SEP     R5
PLAYER
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBZ     PL1
        SMI     1
        STR     RA
        LBNZ    PLX
        SEP     R4
        WORD    LOSELIFE
PLX     SEP     R5
PL1
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBZ     PL0
        SMI     1
        STR     RA
PL0
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        LBZ     PL1A
        SMI     1
        STR     RA
PL1A
        LDI     HIGH (BTIM)
        PHI     RA
        LDI     LOW (BTIM)
        PLO     RA
        LDN     RA
        LBZ     PL1B
        SMI     1
        STR     RA
PL1B
        B2      PL1C
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
PL1C
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDN     RA
        LBZ     PL1D
        SEP     R4
        WORD    LASER
PL1D
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDN     RA
        LBZ     PL1E
        SEP     R4
        WORD    LASER
        SEP     R4
        WORD    DROP
PL1E
        LDI     HIGH (NOFUEL)
        PHI     RA
        LDI     LOW (NOFUEL)
        PLO     RA
        LDN     RA
        LBZ     PL2
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    PLX
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R5
PL2
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        LBZ     PL2A
        PLO     R9
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
        LBR     PL3
PL2A    B2      PL2B
        SEP     R5
PL2B
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
PL3     PLO     R9
        GLO     R9
        XRI     K_UP
        LBNZ    PM3
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    PLX
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R5
PM3
        GLO     R9
        XRI     K_DOWN
        LBNZ    PM4
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        SMI     22
        LBDF    PLX
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R5
PM4
        GLO     R9
        XRI     K_LEFT
        LBNZ    PM5
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SMI     1
        LBNF    PLX
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R5
PM5
        GLO     R9
        XRI     K_RIGHT
        LBNZ    PM6
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SMI     20
        LBDF    PLX
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R5
PM6
        SEP     R5
LASER
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        LBNZ    LSX
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
LS1     LDN     RB
        LBZ     LS2
        INC     RB
        INC     RB
        INC     RB
        INC     RB
        GLO     RB
        XRI     LOW (SHOT+32)
        LBNZ    LS1
        SEP     R5
LS2     LDI     1
        STR     RB
        INC     RB
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        ADI     2
        STR     RB
        INC     RB
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     6
        STR     RA
        LDI     HIGH (0534H)
        PHI     RC
        LDI     LOW (0534H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
LSX     SEP     R5
DROP
        LDI     HIGH (BTIM)
        PHI     RA
        LDI     LOW (BTIM)
        PLO     RA
        LDN     RA
        LBNZ    DPX
        LDI     HIGH (BOMB)
        PHI     RB
        LDI     LOW (BOMB)
        PLO     RB
DP1     LDN     RB
        LBZ     DP2
        INC     RB
        INC     RB
        INC     RB
        INC     RB
        GLO     RB
        XRI     LOW (BOMB+8)
        LBNZ    DP1
        SEP     R5
DP2     LDI     1
        STR     RB
        INC     RB
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RB
        INC     RB
        LDI     0
        STR     RB
        LDI     HIGH (BTIM)
        PHI     RA
        LDI     LOW (BTIM)
        PLO     RA
        LDI     8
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
        LDI     10
        SEP     R4
        WORD    SOUND
DPX     SEP     R5
FUELUSE
        LDI     HIGH (NOFUEL)
        PHI     RA
        LDI     LOW (NOFUEL)
        PLO     RA
        LDN     RA
        LBNZ    FUX
        LDI     HIGH (FUELT)
        PHI     RA
        LDI     LOW (FUELT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     9
        LBNF    FUX
        LDI     0
        STR     RA
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        ANI     3
        LBNZ    FU1
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
FU1
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        LBNZ    FU2
        LDI     HIGH (NOFUEL)
        PHI     RA
        LDI     LOW (NOFUEL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (2028H)
        PHI     RC
        LDI     LOW (2028H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
FU2     SMI     8
        LBDF    FUX
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     FUX
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0A34H)
        PHI     RC
        LDI     LOW (0A34H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
FUX     SEP     R5
CRASH
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    CRX
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    CRX
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     30
        STR     RA
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     40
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
CRX     SEP     R5
HITSHIP
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    HSX
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        SMI     24
        LBDF    HS2
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    SOLIDS
        LBNZ    HS2
        INC     R8
        SEP     R4
        WORD    SOLIDS
        LBZ     HSX
HS2
        SEP     R4
        WORD    CRASH
HSX     SEP     R5
LOSELIFE
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        LBZ     GAMEOVER
        SEP     R4
        WORD    RESTART
        SEP     R5
HITAT   LDI     0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
HA1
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
        XRI     BOOMO
        LBZ     HA3
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R8
        XOR
        LBNZ    HA3
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R8
        XOR
        LBZ     HA2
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
        XRI     BASEO
        LBZ     HA2B
        LDN     RB
        XRI     SAUCER
        LBNZ    HA3
HA2B
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     R2
        GLO     R8
        XOR
        LBNZ    HA3
HA2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SEP     R5
HA3
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     12
        LBNZ    HA1
        LDI     0FFH
        SEP     R5
SHOTS
        LDI     HIGH (SHOT)
        PHI     RC
        LDI     LOW (SHOT)
        PLO     RC
SH1     LDN     RC
        LBZ     SH5
        INC     RC
        LDN     RC
        DEC     RC
        LBZ     SH1B
        SMI     1
        PLO     R8
        INC     RC
        INC     RC
        LDN     RC
        PHI     R8
        DEC     RC
        DEC     RC
        GHI     RC
        STXD
        GLO     RC
        STXD
        SEP     R4
        WORD    HITAT
        XRI     0FFH
        LBZ     SH1C
        XRI     0FFH
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    KILLOBJ
        IRX
        LDXA
        PLO     RC
        LDX
        PHI     RC
        LBR     SH4
SH1C    IRX
        LDXA
        PLO     RC
        LDX
        PHI     RC
SH1B
        LDI     HIGH (SCRD)
        PHI     RA
        LDI     LOW (SCRD)
        PLO     RA
        LDN     RA
        ADI     4
        PLO     RF
SH2     INC     RC
        LDN     RC
        ADI     1
        STR     RC
        PLO     R8
        INC     RC
        LDN     RC
        PHI     R8
        DEC     RC
        DEC     RC
        GLO     R8
        SMI     40
        LBDF    SH4
        GHI     RC
        STXD
        GLO     RC
        STXD
        GLO     RF
        STXD
        SEP     R4
        WORD    SOLID
        LBNZ    SH3
        SEP     R4
        WORD    HITAT
        XRI     0FFH
        LBZ     SH2A
        XRI     0FFH
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    KILLOBJ
        LBR     SH3
SH2A    IRX
        LDXA
        PLO     RF
        LDXA
        PLO     RC
        LDX
        PHI     RC
        DEC     RF
        GLO     RF
        LBNZ    SH2
        LBR     SH5
SH3     IRX
        LDXA
        PLO     RF
        LDXA
        PLO     RC
        LDX
        PHI     RC
SH4     LDI     0
        STR     RC
SH5     GLO     RC
        ANI     0FCH
        ADI     4
        PLO     RC
        XRI     LOW (SHOT+32)
        LBNZ    SH1
        SEP     R5
BOMBS
        LDI     HIGH (BOMB)
        PHI     RC
        LDI     LOW (BOMB)
        PLO     RC
BB1     LDN     RC
        LBZ     BB5
        INC     RC
        INC     RC
        INC     RC
        LDN     RC
        ADI     1
        STR     RC
        DEC     RC
        DEC     RC
        SMI     4
        LBDF    BB2
        LDN     RC
        ADI     1
        STR     RC
BB2     INC     RC
        LDN     RC
        ADI     1
        STR     RC
        PHI     R8
        DEC     RC
        LDN     RC
        PLO     R8
        DEC     RC
        GHI     R8
        SMI     24
        LBDF    BB4
        GLO     R8
        SMI     40
        LBDF    BB4
        GHI     RC
        STXD
        GLO     RC
        STXD
        SEP     R4
        WORD    HITAT
        XRI     0FFH
        LBZ     BB3
        XRI     0FFH
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    KILLOBJ
        LBR     BB3B
BB3
        SEP     R4
        WORD    SOLID
        LBZ     BB3C
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     8
        STR     RA
        GHI     R8
        SMI     1
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    NEWOBJ
        LDI     HIGH (0C88H)
        PHI     RC
        LDI     LOW (0C88H)
        PLO     RC
        LDI     6
        SEP     R4
        WORD    NOISE
BB3B    IRX
        LDXA
        PLO     RC
        LDX
        PHI     RC
        LBR     BB4
BB3C    IRX
        LDXA
        PLO     RC
        LDX
        PHI     RC
        LBR     BB5
BB4     LDI     0
        STR     RC
BB5     GLO     RC
        ANI     0FCH
        ADI     4
        PLO     RC
        XRI     LOW (BOMB+8)
        LBNZ    BB1
        SEP     R5
KILLOBJ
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
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     METEOR
        LBZ     KOX
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R9
        LDI     8
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     6
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (0A88H)
        PHI     RC
        LDI     LOW (0A88H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    NOISE
        GLO     R9
        XRI     ROCKET
        LBNZ    KO2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        LBZ     KO1
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     8
        SEP     R4
        WORD    ADDSC
        SEP     R5
KO1
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        SEP     R5
KO2     GLO     R9
        XRI     FUELO
        LBNZ    KO3
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        ADI     10
        STR     RA
        SMI     41
        LBNF    KO2A
        LDI     40
        STR     RA
KO2A
        LDI     HIGH (NOFUEL)
        PHI     RA
        LDI     LOW (NOFUEL)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     254
        STR     RA
        LDI     HIGH (1834H)
        PHI     RC
        LDI     LOW (1834H)
        PLO     RC
        LDI     12
        SEP     R4
        WORD    SOUND
        SEP     R5
KO3     GLO     R9
        XRI     SAUCER
        LBNZ    KO4
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        SEP     R5
KO4     GLO     R9
        XRI     BASEO
        LBNZ    KOX
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (BASEOK)
        PHI     RA
        LDI     LOW (BASEOK)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     60
        SEP     R4
        WORD    NOISE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (3034H)
        PHI     RC
        LDI     LOW (3034H)
        PLO     RC
        LDI     60
        SEP     R4
        WORD    SOUND
KOX     SEP     R5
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
        SEP     R4
        WORD    OVL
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
        WORD    OROCK
        LBR     OB8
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
        XRI     3
        LBNZ    XO8
        SEP     R4
        WORD    OSAUC
        LBR     OB8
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
        XRI     4
        LBNZ    XO9
        SEP     R4
        WORD    OMET
        LBR     OB8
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
        XRI     8
        LBNZ    XO10
        SEP     R4
        WORD    OBOOM
        LBR     OB8
XO10
OB8
        SEP     R4
        WORD    OVL
OB9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     12
        LBNZ    OB1
        SEP     R5
OVL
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
        LBZ     OVX
        XRI     BOOMO
        LBZ     OVX
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    OVX
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    OVX
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        ADI     1
        SM
        LBNF    OVX
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     SAUCER
        LBZ     OV2
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     BASEO
        LBZ     OV2
        LDI     0
        LBR     OV3
OV2     LDI     1
OV3     STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        STR     R2
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SD
        LBNF    OVX
        SEP     R4
        WORD    CRASH
OVX     SEP     R5
OROCK
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        LBNZ    OR2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SD
        SMI     14
        LBDF    ORX
        SEP     R4
        WORD    RAND
        ANI     3
        LBNZ    ORX
        LDI     1
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (2834H)
        PHI     RC
        LDI     LOW (2834H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
OR2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    ORX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
ORX     SEP     R5
OSAUC
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     OSA1
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        XRI     0FFH
        LBNZ    OSA1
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
OSA1
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     7
        LBNZ    OSX
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ANI     8
        LBZ     OSA2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     OSA3
OSA2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
OSA3
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     R8
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    SOLID
        LBZ     OSX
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
        LDI     0
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OSX     SEP     R5
OMET
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        XRI     0FFH
        LBNZ    OMX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OMX     SEP     R5
OBOOM
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    OBX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OBX     SEP     R5
SPUTC   STR     R2
        GHI     RE
        LBZ     SCX_
        SMI     24
        LBDF    SCX_
        GLO     RE
        SMI     40
        LBDF    SCX_
        LDN     R2
        LBR     SPUT
SCX_    SEP     R5
DRAW
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBZ     DW1
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        ANI     2
        LBZ     DW0
        LDI     142
        SEP     R4
        WORD    SPUTC
        LBR     DW3
DW0     LDI     143
        SEP     R4
        WORD    SPUTC
        LBR     DW3
DW1
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        ANI     2
        LBNZ    DW3
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     DW2
        LDI     131
        LBR     DW2A
DW2     LDI     129
DW2A
        SEP     R4
        WORD    SPUTC
        LDI     HIGH (SY)
        PHI     RA
        LDI     LOW (SY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     130
        SEP     R4
        WORD    SPUTC
DW3     LDI     0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
DW4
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
        LBZ     DW8
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     RE
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     RE
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SHL
        ADI     LOW OCH
        PLO     RA
        LDI     HIGH OCH
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R4
        WORD    SPUTC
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
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SHL
        ADI     1
        ADI     LOW OCH
        PLO     RA
        LDI     HIGH OCH
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     DW8
        PLO     R9
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     RE
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        PLO     RE
        GLO     R9
        SEP     R4
        WORD    SPUTC
DW8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     12
        LBNZ    DW4
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
DS11    LDN     RB
        LBZ     DS12
        INC     RB
        LDN     RB
        PLO     RE
        INC     RB
        LDN     RB
        PHI     RE
        DEC     RB
        DEC     RB
        LDI     132
        SEP     R4
        WORD    SPUTC
DS12    GLO     RB
        ANI     0FCH
        ADI     4
        PLO     RB
        XRI     LOW (SHOT+32)
        LBNZ    DS11
        LDI     HIGH (BOMB)
        PHI     RB
        LDI     LOW (BOMB)
        PLO     RB
DS13    LDN     RB
        LBZ     DS14
        INC     RB
        LDN     RB
        PLO     RE
        INC     RB
        LDN     RB
        PHI     RE
        DEC     RB
        DEC     RB
        LDI     133
        SEP     R4
        WORD    SPUTC
DS14    GLO     RB
        ANI     0FCH
        ADI     4
        PLO     RB
        XRI     LOW (BOMB+8)
        LBNZ    DS13
        SEP     R4
        WORD    SYNC
        SEP     R5
HUD
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDN     RA
        LBZ     HU0
        SMI     1
        STR     RA
        LBNZ    HU0
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (11)
        PHI     RE
        LDI     LOW (11)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
HU0
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDN     RA
        LBZ     HUX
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
HU1     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     6
        LBNZ    HU1
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     7
        PLO     RE
HU2     GLO     R9
        SMI     2
        LBNF    HU3
        LDI     144
        LBR     HU4
HU3     LDI     20H
HU4     SEP     R1
        DEC     R9
        INC     RE
        GLO     RE
        XRI     10
        LBNZ    HU2
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDN     RA
        LBNZ    HU7
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        ADI     3
        SHR
        SHR
        PLO     R9
        LDI     12
        PLO     RE
HU5     GLO     R9
        LBZ     HU6
        DEC     R9
        LDI     145
        LBR     HU6A
HU6     LDI     146
HU6A    SEP     R1
        INC     RE
        GLO     RE
        XRI     22
        LBNZ    HU5
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        ADI     24
        PLO     R9
        LDI     24
        PLO     RE
HU6B    GLO     RE
        STR     R2
        GLO     R9
        XOR
        LBZ     HU6C
        LDI     2DH
        LBR     HU6D
HU6C    LDI     0CFH
HU6D    SEP     R1
        INC     RE
        GLO     RE
        XRI     29
        LBNZ    HU6B
HU7
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (31)
        PHI     RE
        LDI     LOW (31)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (33)
        PHI     RE
        LDI     LOW (33)
        PLO     RE
HU8     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     39
        LBNZ    HU8
HUX     SEP     R5
INIT    LDI     HIGH STACK
        PHI     R2
        LDI     LOW STACK
        PLO     R2
        LDI     HIGH (TOPV)
        PHI     RA
        LDI     LOW (TOPV)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     60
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
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (527)
        PHI     RE
        LDI     LOW (527)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (1027)
        PHI     RE
        LDI     LOW (1027)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (1283)
        PHI     RE
        LDI     LOW (1283)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (1539)
        PHI     RE
        LDI     LOW (1539)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (2051)
        PHI     RE
        LDI     LOW (2051)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (2566)
        PHI     RE
        LDI     LOW (2566)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (2822)
        PHI     RE
        LDI     LOW (2822)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (3078)
        PHI     RE
        LDI     LOW (3078)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (3334)
        PHI     RE
        LDI     LOW (3334)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        LDI     HIGH (3590)
        PHI     RE
        LDI     LOW (3590)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (3846)
        PHI     RE
        LDI     LOW (3846)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        LDI     HIGH (4356)
        PHI     RE
        LDI     LOW (4356)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        LDI     HIGH (4612)
        PHI     RE
        LDI     LOW (4612)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        LDI     HIGH (5387)
        PHI     RE
        LDI     LOW (5387)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX31)
        PHI     RB
        LDI     LOW (TX31)
        PLO     RB
        LDI     HIGH (5901)
        PHI     RE
        LDI     LOW (5901)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (522)
        PHI     RE
        LDI     LOW (522)
        PLO     RE
        LDI     129
        SEP     R1
        LDI     HIGH (523)
        PHI     RE
        LDI     LOW (523)
        PLO     RE
        LDI     130
        SEP     R1
        LDI     HIGH (541)
        PHI     RE
        LDI     LOW (541)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (542)
        PHI     RE
        LDI     LOW (542)
        PLO     RE
        LDI     136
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
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FH)
        PHI     RA
        LDI     LOW (FH)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (CH)
        PHI     RA
        LDI     LOW (CH)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    STAGEGO
        SEP     R4
        WORD    RESTART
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
        LBR     MN1
MK7     GLO     R9
        ANI     0DFH
        XRI     'B'
        LBNZ    MK8
        SEP     R4
        WORD    DROP
        LBR     MN1
MK8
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
        LDI     HIGH (SCRD)
        PHI     RA
        LDI     LOW (SCRD)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    PLAYER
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
        WORD    BOMBS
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
        WORD    OBJS
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    MN2
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    MN2
        SEP     R4
        WORD    SCROLL
        LDI     HIGH (SCRD)
        PHI     RA
        LDI     LOW (SCRD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD7
        LDN     RA
        LBZ     TKX7
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX7
TKD7    LDI     1
        STR     RA
TKX7
        SEP     R4
        WORD    FUELUSE
MN2
        SEP     R4
        WORD    SHOTS
        SEP     R4
        WORD    HITSHIP
        SEP     R4
        WORD    DRAW
        SEP     R4
        WORD    HUD
        LDI     HIGH (SPLEN)
        PHI     RA
        LDI     LOW (SPLEN)
        PLO     RA
        LDN     RA
        LBNZ    MAINW
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        XRI     4
        LBNZ    MN4
        LDI     HIGH (BASEOK)
        PHI     RA
        LDI     LOW (BASEOK)
        PLO     RA
        LDN     RA
        LBNZ    MN3
        SEP     R4
        WORD    STAGEGO
        SEP     R4
        WORD    STNAME
        LBR     MAINW
MN3
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LBR     MN5
MN4
        LDI     HIGH (STAGE)
        PHI     RA
        LDI     LOW (STAGE)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
MN5
        SEP     R4
        WORD    STAGEGO
        SEP     R4
        WORD    STNAME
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
        LDI     30
        SEP     R4
        WORD    SOUND
        LBR     MAINW
GAMEOVER
        LDI     HIGH (TX32)
        PHI     RB
        LDI     LOW (TX32)
        PLO     RB
        LDI     HIGH (2830)
        PHI     RE
        LDI     LOW (2830)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX33)
        PHI     RB
        LDI     LOW (TX33)
        PLO     RB
        LDI     HIGH (3086)
        PHI     RE
        LDI     LOW (3086)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX34)
        PHI     RB
        LDI     LOW (TX34)
        PLO     RB
        LDI     HIGH (3342)
        PHI     RE
        LDI     LOW (3342)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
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
STT     BYTE    00AH, 015H, 000H, 000H, 000H, 028H, 014H, 000H, 011H, 015H, 000H, 000H, 000H, 000H, 018H, 003H
        BYTE    00DH, 014H, 002H, 008H, 000H, 014H, 018H, 004H, 009H, 014H, 000H, 000H, 001H, 028H, 018H, 000H
        BYTE    00EH, 014H, 003H, 009H, 000H, 01EH, 014H, 000H
OCH     BYTE    000H, 000H, 086H, 000H, 088H, 000H, 089H, 08AH, 08BH, 000H, 08CH, 08DH, 000H, 000H, 000H, 000H
        BYTE    08EH, 000H
NMT
        WORD    NM0
        WORD    NM1
        WORD    NM2
        WORD    NM3
        WORD    NM4
NM0      TEXT    "  THE MOUNTAINS  "
        BYTE    0
NM1      TEXT    "   SAUCER SKIES  "
        BYTE    0
NM2      TEXT    "   THE CAVERNS   "
        BYTE    0
NM3      TEXT    "     THE CITY    "
        BYTE    0
NM4      TEXT    "     THE BASE    "
        BYTE    0
TUNE    BYTE    031H, 003H, 029H, 003H, 021H, 003H, 018H, 003H, 031H, 003H, 029H, 003H, 021H, 003H, 018H, 003H
        BYTE    03EH, 003H, 031H, 003H, 029H, 003H, 01FH, 003H, 03EH, 003H, 031H, 003H, 029H, 003H, 01FH, 003H
        BYTE    029H, 003H, 021H, 003H, 01BH, 003H, 014H, 003H, 029H, 003H, 021H, 003H, 01BH, 003H, 014H, 003H
        BYTE    042H, 003H, 034H, 003H, 02CH, 003H, 021H, 003H, 042H, 003H, 034H, 003H, 02CH, 003H, 021H, 003H
        BYTE    018H, 006H, 014H, 006H, 010H, 00CH, 012H, 006H, 014H, 006H, 015H, 00CH, 014H, 006H, 018H, 006H
        BYTE    01AH, 00CH, 018H, 012H, 07FH, 006H, 031H, 003H, 029H, 003H, 021H, 003H, 018H, 003H, 031H, 003H
        BYTE    029H, 003H, 021H, 003H, 018H, 003H, 025H, 003H, 01FH, 003H, 018H, 003H, 012H, 003H, 025H, 003H
        BYTE    01FH, 003H, 018H, 003H, 012H, 003H, 021H, 003H, 01AH, 003H, 015H, 003H, 010H, 003H, 021H, 003H
        BYTE    01AH, 003H, 015H, 003H, 010H, 003H, 010H, 006H, 00FH, 006H, 010H, 006H, 012H, 006H, 014H, 006H
        BYTE    015H, 006H, 018H, 018H, 07FH, 018H, 000H
TX15     TEXT    "                   "
        BYTE    0
TX16     TEXT    "HI"
        BYTE    0
TX17     TEXT    "SCRAMBLEX"
        BYTE    0
TX18     TEXT    "FLY YOUR JET LOW OVER ENEMY"
        BYTE    0
TX19     TEXT    "GROUND, PAST ROCKETS, SAUCERS AND"
        BYTE    0
TX20     TEXT    "METEORS, AND DESTROY THE BASE."
        BYTE    0
TX21     TEXT    "SHOOT FUEL TANKS TO KEEP FLYING."
        BYTE    0
TX22     TEXT    "ARROWS     FLY"
        BYTE    0
TX23     TEXT    "SPACE      LASER (HOLD TO REPEAT)"
        BYTE    0
TX24     TEXT    "B          BOMB"
        BYTE    0
TX25     TEXT    "A          AUTO FIRE ON/OFF"
        BYTE    0
TX26     TEXT    "M          SOUND ON/OFF"
        BYTE    0
TX27     TEXT    "ESC        QUIT"
        BYTE    0
TX28     TEXT    "ROCKET 50/80  FUEL 150  SAUCER 100"
        BYTE    0
TX29     TEXT    "BASE 1000"
        BYTE    0
TX30     TEXT    "SPACE  TO  START"
        BYTE    0
TX31     TEXT    "HIGH"
        BYTE    0
TX32     TEXT    "            "
        BYTE    0
TX33     TEXT    "  GAME OVER "
        BYTE    0
TX34     TEXT    "            "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0E0H, 0F0H, 0F8H, 0FFH, 0BFH, 038H, 030H, 000H
        BYTE    000H, 000H, 030H, 03FH, 0FFH, 0F8H, 000H, 000H, 0E0H, 0F0H, 0F8H, 0FFH, 0BFH, 038H, 030H, 0A0H
        BYTE    080H, 080H, 080H, 0BFH, 080H, 080H, 080H, 080H, 0C0H, 0CCH, 0DEH, 0DEH, 0CCH, 0C0H, 0C0H, 0C0H
        BYTE    00CH, 00CH, 0DEH, 0D2H, 0DEH, 0DEH, 033H, 021H, 00CH, 00CH, 0DEH, 0D2H, 0DEH, 0DEH, 0ADH, 092H
        BYTE    05EH, 07FH, 061H, 0ADH, 061H, 07FH, 07FH, 052H, 0C3H, 0C5H, 0CFH, 05FH, 07FH, 0ADH, 05FH, 000H
        BYTE    0F0H, 0E8H, 0FCH, 07EH, 07FH, 0ADH, 07EH, 000H, 08EH, 09FH, 0B9H, 0BFH, 03EH, 01EH, 00CH, 000H
        BYTE    040H, 047H, 04FH, 057H, 0FFH, 0FFH, 0EAH, 0FFH, 040H, 078H, 07CH, 07AH, 0FFH, 0FFH, 0D5H, 0FFH
        BYTE    0A5H, 092H, 00CH, 02DH, 00CH, 012H, 0A5H, 080H, 000H, 008H, 094H, 08AH, 084H, 080H, 000H, 000H
        BYTE    0C0H, 0F0H, 0FFH, 0FFH, 0F0H, 0C0H, 0C0H, 0C0H, 080H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 080H, 080H
        BYTE    080H, 0BFH, 0A1H, 0A1H, 0A1H, 0BFH, 080H, 080H, 03FH, 024H, 024H, 03FH, 012H, 012H, 03FH, 024H
        BYTE    0BFH, 0BFH, 024H, 03FH, 012H, 012H, 03FH, 024H, 081H, 083H, 087H, 00FH, 01FH, 03FH, 03FH, 03FH
        BYTE    0A0H, 0B0H, 0B8H, 03CH, 03EH, 03FH, 03FH, 03FH, 024H, 03FH, 012H, 012H, 03FH, 024H, 0BFH, 0BFH
        BYTE    03FH, 03FH, 03FH, 01FH, 00FH, 087H, 083H, 081H, 03FH, 03FH, 03FH, 03EH, 03CH, 0B8H, 0B0H, 0A0H
        BYTE    0FFH, 06DH, 06DH, 0FFH, 0FFH, 06DH, 06DH, 0FFH, 0FFH, 0FFH, 0EDH, 06DH, 07FH, 0FFH, 0EDH, 06DH
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0DFH, 0C0H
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
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        END

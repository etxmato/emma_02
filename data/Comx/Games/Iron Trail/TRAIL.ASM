;=====================================================================
; CM.ASM - IRON TRAIL for the COMX-35 (1802 machine code, A18 syntax)
; An original scrolling soldier game.  Start: CALL(@4500).
;=====================================================================
PAGE    EQU     0F800H
CRAM    EQU     0F400H
R3ON    EQU     000C2H
R3OFF   EQU     000D2H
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
LNC     EQU     08C60H
SHOT    EQU     08C70H
HUDBUF  EQU     08D00H
NEWROW  EQU     08D30H
NEWT    EQU     08D60H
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
WALKF   EQU     0AA33H
INV     EQU     0AA34H
LIVES   EQU     0AA35H
GREN    EQU     0AA36H
LEVEL   EQU     0AA37H
TOPV    EQU     0AA38H
NTOP    EQU     0AA39H
SCRREQ  EQU     0AA3AH
NHMA    EQU     0AA3BH
HUDDST  EQU     0AA3DH
ROWDST  EQU     0AA3FH
LPTR    EQU     0AA41H
LEFT    EQU     0AA43H
DONE    EQU     0AA44H
SLOT    EQU     0AA45H
TX      EQU     0AA46H
TY      EQU     0AA47H
TS      EQU     0AA48H
TI      EQU     0AA49H
TJ      EQU     0AA4AH
TK      EQU     0AA4BH
CNT     EQU     0AA4CH
ANIM    EQU     0AA4DH
LTIM    EQU     0AA4EH
MSGT    EQU     0AA4FH
FIREQ   EQU     0AA50H
AUTO    EQU     0AA51H
DEAD    EQU     0AA52H
SPAWNT  EQU     0AA53H
GX      EQU     0AA54H
GY      EQU     0AA55H
GT      EQU     0AA56H
GON     EQU     0AA57H
STEPS   EQU     0AA58H
NOBJ    EQU     0AA59H
C1      EQU     0AA5AH
C2      EQU     0AA5BH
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
        LDI     HIGH (SCRREQ)
        PHI     RA
        LDI     LOW (SCRREQ)
        PLO     RA
        LDN     RA
        LBZ     VBD00
        SEP     R4
        WORD    VBSCROLL
VBD00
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
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
        NOP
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
SOLDIER EQU     1
RIFLE   EQU     2
BUNKO   EQU     3
CRATE   EQU     4
BOOM    EQU     8
MSGCLR  LDI     8
        PHI     RE
        LDI     10
        PLO     RE
MC1     LDI     0
        SEP     R1
        INC     RE
        GLO     RE
        XRI     30
        LBNZ    MC1
        SEP     R5
GETC    GHI     R8
        LBZ     GCE
        SMI     24
        LBDF    GCE
        GLO     R8
        SMI     40
        LBDF    GCS
        LDI     HIGH (TOPV)
        PHI     RA
        LDI     LOW (TOPV)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R8
        ADD
        SMI     24
        LBDF    GC1
        ADI     24
GC1     SHL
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
PUTT    PLO     R9
        STXD
        SEP     R4
        WORD    GETC
        IRX
        LDX
        STR     RD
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
        SEP     R5
DECROW  LDI     0
        PLO     RF
        LDI     HIGH (LPTR)
        PHI     RA
        LDI     LOW (LPTR)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDI     HIGH (NEWROW)
        PHI     RC
        LDI     LOW (NEWROW)
        PLO     RC
DR1     LDA     RB
        PLO     R9
        ANI     7
        ADI     1
        PLO     R8
        GLO     R9
        SHR
        SHR
        SHR
        PLO     R9
DR2     GLO     R9
        STR     RD
        INC     RD
        ADI     LOW TCHR
        PLO     RA
        LDI     HIGH TCHR
        ADCI    0
        PHI     RA
        LDN     RA
        STR     RC
        INC     RC
        INC     RF
        DEC     R8
        GLO     R8
        LBNZ    DR2
        GLO     RF
        XRI     40
        LBNZ    DR1
DR3     LDA     RB
        XRI     0FFH
        LBZ     DR4
        XRI     0FFH
        PLO     R7
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        GLO     R7
        STR     RA
        LDA     RB
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     RB
        STXD
        GLO     RB
        STXD
        SEP     R4
        WORD    NEWOBJ
        IRX
        LDXA
        PLO     RB
        LDX
        PHI     RB
        LBR     DR3
DR4
        LDI     HIGH (LPTR)
        PHI     RA
        LDI     LOW (LPTR)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        LDI     HIGH (LEFT)
        PHI     RA
        LDI     LOW (LEFT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R5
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
        XRI     8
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
        LDI     2
        STR     RB
        INC     RB
        LDI     0
        STR     RB
        INC     RB
        SEP     R4
        WORD    RAND
        ANI     31
        STR     RB
        INC     RB
        LDI     1
        STR     RB
        INC     RB
        LDI     0
        STR     RB
        SEP     R5
HUDBLD
        LDI     HIGH (HUDBUF)
        PHI     RD
        LDI     LOW (HUDBUF)
        PLO     RD
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        LDI     20H
        SEP     R4
        WORD    FILL
        LDI     HIGH (SCORE)
        PHI     RB
        LDI     LOW (SCORE)
        PLO     RB
        LDI     HIGH (HUDBUF)
        PHI     RD
        LDI     LOW (HUDBUF)
        PLO     RD
HB1     LDA     RB
        ADI     0B0H
        STR     RD
        INC     RD
        GLO     RD
        XRI     LOW (HUDBUF+6)
        LBNZ    HB1
        LDI     HIGH (HUDBUF+8)
        PHI     RD
        LDI     LOW (HUDBUF+8)
        PLO     RD
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        LBZ     HB3
        PLO     R9
HB2
        LDI     26
        STR     RD
        INC     RD
        DEC     R9
        GLO     R9
        LBZ     HB3
        SMI     4
        LBNF    HB2
HB3
        LDI     HIGH (HUDBUF+14)
        PHI     RD
        LDI     LOW (HUDBUF+14)
        PLO     RD
        LDI     23
        STR     RD
        INC     RD
        INC     RD
        LDI     HIGH (GREN)
        PHI     RA
        LDI     LOW (GREN)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     0B0H
        PHI     R9
HB4     GLO     R9
        SMI     10
        LBNF    HB5
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     HB4
HB5     GHI     R9
        STR     RD
        INC     RD
        GLO     R9
        ADI     0B0H
        STR     RD
        LDI     HIGH (HUDBUF+22)
        PHI     RD
        LDI     LOW (HUDBUF+22)
        PLO     RD
        LDI     HIGH (LVTXT)
        PHI     RC
        LDI     LOW (LVTXT)
        PLO     RC
HB6     LDA     RC
        LBZ     HB7
        STR     RD
        INC     RD
        LBR     HB6
HB7
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        ADI     0B1H
        STR     RD
        LDI     HIGH (HUDBUF+31)
        PHI     RD
        LDI     LOW (HUDBUF+31)
        PLO     RD
        LDI     HIGH (HITXT)
        PHI     RC
        LDI     LOW (HITXT)
        PLO     RC
HB8     LDA     RC
        LBZ     HB9
        STR     RD
        INC     RD
        LBR     HB8
HB9
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
HB10    LDA     RB
        ADI     30H
        STR     RD
        INC     RD
        GLO     RD
        XRI     LOW (HUDBUF+40)
        LBNZ    HB10
        SEP     R5
HUD
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDN     RA
        LBZ     HUX
        LDI     0
        STR     RA
        SEP     R4
        WORD    HUDBLD
        LDI     HIGH (HUDBUF)
        PHI     RB
        LDI     LOW (HUDBUF)
        PLO     RB
        LDI     0
        PHI     RE
        PLO     RE
HU1     LDA     RB
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        GLO     RE
        XRI     40
        LBNZ    HU1
HUX     SEP     R5
VBSCROLL B1     VBSY
        LBR     VBSZ
VBSY    SEP     R5
VBSZ
        LDI     HIGH (SCRREQ)
        PHI     RA
        LDI     LOW (SCRREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NHMA)
        PHI     RB
        LDI     LOW (NHMA)
        PLO     RB
        LDA     RB
        PHI     RF
        LDN     RB
        PLO     RF
        SEX     RF
        OUT     7
        SEX     R2
        LDI     HIGH (HUDDST)
        PHI     RB
        LDI     LOW (HUDDST)
        PLO     RB
        LDA     RB
        PHI     RD
        LDN     RB
        PLO     RD
        LDI     HIGH (HUDBUF)
        PHI     RC
        LDI     LOW (HUDBUF)
        PLO     RC
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDI     HIGH (ROWDST)
        PHI     RB
        LDI     LOW (ROWDST)
        PLO     RB
        LDA     RB
        PHI     RD
        LDN     RB
        PLO     RD
        LDI     HIGH (NEWROW)
        PHI     RC
        LDI     LOW (NEWROW)
        PLO     RC
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDI     HIGH (VCAP)
        PHI     RA
        LDI     LOW (VCAP)
        PLO     RA
        LDI     20
        STR     RA
VBSX    SEP     R5
SCROLLUP
        LDI     HIGH (TOPV)
        PHI     RA
        LDI     LOW (TOPV)
        PLO     RA
        LDN     RA
        PLO     R9
        LBNZ    SU1
        LDI     24
SU1     SMI     1
        PLO     R7
        LDI     HIGH (NTOP)
        PHI     RA
        LDI     LOW (NTOP)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NTOP)
        PHI     RA
        LDI     LOW (NTOP)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW ROWTAB
        PLO     RA
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RC
        LDN     RA
        PLO     RC
        LDI     HIGH (NHMA)
        PHI     RA
        LDI     LOW (NHMA)
        PLO     RA
        GHI     RC
        STR     RA
        INC     RA
        GLO     RC
        STR     RA
        LDI     HIGH (HUDDST)
        PHI     RA
        LDI     LOW (HUDDST)
        PLO     RA
        GHI     RC
        STR     RA
        INC     RA
        GLO     RC
        STR     RA
        LDI     HIGH (TOPV)
        PHI     RA
        LDI     LOW (TOPV)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW ROWTAB
        PLO     RA
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RC
        LDN     RA
        PLO     RC
        LDI     HIGH (ROWDST)
        PHI     RA
        LDI     LOW (ROWDST)
        PLO     RA
        GHI     RC
        STR     RA
        INC     RA
        GLO     RC
        STR     RA
        LDI     HIGH (NTOP)
        PHI     RA
        LDI     LOW (NTOP)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TOPV)
        PHI     RA
        LDI     LOW (TOPV)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    SHIFTALL
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TOPV)
        PHI     RA
        LDI     LOW (TOPV)
        PLO     RA
        LDN     RA
        ADI     1
        SMI     24
        LBDF    SU2
        ADI     24
SU2     SHL
        ADI     LOW MROW
        PLO     RA
        LDI     HIGH MROW
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    DECROW
        LDI     HIGH (ROWDST)
        PHI     RA
        LDI     LOW (ROWDST)
        PLO     RA
        LDA     RA
        ADI     0A8H
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (NEWROW)
        PHI     RC
        LDI     LOW (NEWROW)
        PLO     RC
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (ROWDST)
        PHI     RA
        LDI     LOW (ROWDST)
        PLO     RA
        LDA     RA
        ADI     098H
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (NEWROW)
        PHI     RC
        LDI     LOW (NEWROW)
        PLO     RC
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        SEP     R4
        WORD    HUDBLD
        LDI     HIGH (HUDDST)
        PHI     RA
        LDI     LOW (HUDDST)
        PLO     RA
        LDA     RA
        ADI     0A8H
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (HUDBUF)
        PHI     RC
        LDI     LOW (HUDBUF)
        PLO     RC
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (HUDDST)
        PHI     RA
        LDI     LOW (HUDDST)
        PLO     RA
        LDA     RA
        ADI     098H
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (HUDBUF)
        PHI     RC
        LDI     LOW (HUDBUF)
        PLO     RC
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (SCRREQ)
        PHI     RA
        LDI     LOW (SCRREQ)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
SHIFTALL LDI    0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
SA1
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
        LBZ     SA2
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
        SMI     23
        LBNF    SA2
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
SA2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    SA1
        LDI     HIGH (LNC)
        PHI     RB
        LDI     LOW (LNC)
        PLO     RB
SA3     LDN     RB
        LBZ     SA4
        INC     RB
        INC     RB
        LDN     RB
        ADI     1
        STR     RB
        DEC     RB
        DEC     RB
        SMI     24
        LBNF    SA4
        LDI     0
        STR     RB
SA4     GLO     RB
        ADI     4
        PLO     RB
        XRI     LOW (LNC+12)
        LBNZ    SA3
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
SA5     LDN     RB
        LBZ     SA6
        INC     RB
        INC     RB
        LDN     RB
        ADI     1
        STR     RB
        DEC     RB
        DEC     RB
        SMI     24
        LBNF    SA6
        LDI     0
        STR     RB
SA6     GLO     RB
        ADI     8
        PLO     RB
        XRI     LOW (SHOT+24)
        LBNZ    SA5
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDN     RA
        LBZ     SA7
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
SA7     SEP     R5
STARTLV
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
        LDI     HIGH (TOPV)
        PHI     RA
        LDI     LOW (TOPV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PAGE)
        PHI     RF
        LDI     LOW (PAGE)
        PLO     RF
        SEX     RF
        OUT     7
        SEX     R2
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
        LDI     HIGH (OBJ)
        PHI     RD
        LDI     LOW (OBJ)
        PLO     RD
        LDI     HIGH (144)
        PHI     RE
        LDI     LOW (144)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        STR     R2
        SHL
        ADD
        ADI     LOW LVTAB
        PLO     RA
        LDI     HIGH LVTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RC
        LDA     RA
        PLO     RC
        LDA     RA
        PLO     R7
        LDI     HIGH (LEFT)
        PHI     RA
        LDI     LOW (LEFT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LPTR)
        PHI     RA
        LDI     LOW (LPTR)
        PLO     RA
        GHI     RC
        STR     RA
        INC     RA
        GLO     RC
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     23
        STR     RA
SL1
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW MROW
        PLO     RA
        LDI     HIGH MROW
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    DECROW
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW ROWTAB
        PLO     RA
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (NEWROW)
        PHI     RC
        LDI     LOW (NEWROW)
        PLO     RC
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW ROWTAB
        PLO     RA
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RA
        LDA     RA
        ADI     0A8H
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (NEWROW)
        PHI     RC
        LDI     LOW (NEWROW)
        PLO     RC
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW ROWTAB
        PLO     RA
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RA
        LDA     RA
        ADI     098H
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (NEWROW)
        PHI     RC
        LDI     LOW (NEWROW)
        PLO     RC
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    SL1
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
        LDI     HIGH (SCRREQ)
        PHI     RA
        LDI     LOW (SCRREQ)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
        SEP     R5
FREEAT
        SEP     R4
        WORD    GETC
        LBZ     FA_1
        XRI     4
        LBZ     FA_1
        LDI     0
        SEP     R5
FA_1    LDI     1
        SEP     R5
KILLK
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    KKX
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    KKX
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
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
        LDI     30
        SEP     R4
        WORD    SOUND
KKX     SEP     R5
PLAYER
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
        LBZ     PL0A
        SMI     1
        STR     RA
PL0A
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
PL1     B2      PL1A
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
PL1A
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDN     RA
        LBZ     PL1B
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
PL1B
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDN     RA
        LBZ     PL1C
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
PL1C
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDN     RA
        LBZ     PL1D
        SEP     R4
        WORD    SHOOT
PL1D
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        LBZ     PL2
        PLO     R9
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
        LBR     PL3
PL2     B2      PL2A
        SEP     R5
PL2A
        LDI     HIGH (KT)
        PHI     RA
        LDI     LOW (KT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     1
        LBZ     PLX
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
PL3     PLO     R9
        GLO     R9
        XRI     K_UP
        LBNZ    PM1
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDI     0
        STR     RA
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
        XRI     4
        LBZ     LVDONE
        XRI     4
        LBNZ    PLX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SMI     10
        LBDF    PM1U
        LDI     HIGH (LEFT)
        PHI     RA
        LDI     LOW (LEFT)
        PLO     RA
        LDN     RA
        LBZ     PM1U
        LDI     HIGH (SCRREQ)
        PHI     RA
        LDI     LOW (SCRREQ)
        PLO     RA
        LDN     RA
        LBNZ    PLX
        SEP     R4
        WORD    SCROLLUP
        LBR     PM1W
PM1U
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    PLX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
PM1W
        LDI     HIGH (WALKF)
        PHI     RA
        LDI     LOW (WALKF)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R5
PM1
        GLO     R9
        XRI     K_RIGHT
        LBNZ    PM2
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R8
        SEP     R4
        WORD    GETC
        LBNZ    PLX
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
        ADI     1
        PLO     R8
        SEP     R4
        WORD    GETC
        LBNZ    PLX
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        SMI     39
        LBDF    PLX
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
PM2W
        LDI     HIGH (WALKF)
        PHI     RA
        LDI     LOW (WALKF)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R5
PM2
        GLO     R9
        XRI     K_DOWN
        LBNZ    PM3
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDI     2
        STR     RA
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
        LBNZ    PLX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SMI     22
        LBDF    PLX
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
PM3W
        LDI     HIGH (WALKF)
        PHI     RA
        LDI     LOW (WALKF)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R5
PM3
        GLO     R9
        XRI     K_LEFT
        LBNZ    PM4
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     R8
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        ADI     255
        PLO     R8
        SEP     R4
        WORD    GETC
        LBNZ    PLX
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
        ADI     255
        PLO     R8
        SEP     R4
        WORD    GETC
        LBNZ    PLX
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        LBZ     PLX
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
PM4W
        LDI     HIGH (WALKF)
        PHI     RA
        LDI     LOW (WALKF)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R5
PM4
        SEP     R5
SHOOT
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        LBNZ    SHX_
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    SHX_
        LDI     HIGH (LNC)
        PHI     RB
        LDI     LOW (LNC)
        PLO     RB
SO0     LDN     RB
        LBZ     SO1
        INC     RB
        INC     RB
        INC     RB
        INC     RB
        GLO     RB
        XRI     LOW (LNC+12)
        LBNZ    SO0
        SEP     R5
SO1     LDI     9
        STR     RB
        INC     RB
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        STR     RB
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
        LDI     5
        STR     RA
        LDI     HIGH (0634H)
        PHI     RC
        LDI     LOW (0634H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
SHX_    SEP     R5
THROWG
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDN     RA
        LBNZ    TGX
        LDI     HIGH (GREN)
        PHI     RA
        LDI     LOW (GREN)
        PLO     RA
        LDN     RA
        LBZ     TGX
        SMI     1
        STR     RA
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GX)
        PHI     RA
        LDI     LOW (GX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (GT)
        PHI     RA
        LDI     LOW (GT)
        PLO     RA
        LDI     6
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
        LDI     8
        SEP     R4
        WORD    SOUND
TGX     SEP     R5
GRENADE
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDN     RA
        LBZ     GRX
        XRI     1
        LBNZ    GR5
        LDI     HIGH (GT)
        PHI     RA
        LDI     LOW (GT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     GR1
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    GR1
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R5
GR1
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDI     8
        STR     RA
        LDI     HIGH (0E88H)
        PHI     RC
        LDI     LOW (0E88H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    NOISE
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDI     0
        STR     RA
GR2
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        ADI     LOW OFF9
        PLO     RA
        LDI     HIGH OFF9
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        SHR
        SHR
        SHR
        SHR
        SMI     1
        STR     R2
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        ADD
        PHI     R8
        GLO     R9
        ANI     0FH
        SMI     1
        STR     R2
        LDI     HIGH (GX)
        PHI     RA
        LDI     LOW (GX)
        PLO     RA
        LDN     RA
        ADD
        PLO     R8
        GHI     R8
        STXD
        GLO     R8
        STXD
        SEP     R4
        WORD    HITAT
        XRI     0FFH
        LBZ     GR3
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
GR3     IRX
        LDXA
        PLO     R8
        LDX
        PHI     R8
        SEP     R4
        WORD    GETC
        XRI     3
        LBNZ    GR4
        SEP     R4
        WORD    BLOWBUNK
GR4
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     9
        LBNZ    GR2
        SEP     R5
GR5
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        XRI     1
        LBNZ    GRX
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDI     0
        STR     RA
GRX     SEP     R5
BLOWBUNK GLO    R9
        XRI     16
        LBZ     BB1
        GLO     R9
        XRI     18
        LBNZ    BB2
BB1     DEC     R8
BB2     GLO     R9
        SMI     17
        LBNF    BB3
        GHI     R8
        SMI     1
        PHI     R8
BB3
        GHI     R8
        ADI     0
        PHI     R8
        GLO     R8
        ADI     0
        PLO     R8
        LDI     19
        SEP     R4
        WORD    PUTT
        GHI     R8
        SMI     0
        PHI     R8
        GLO     R8
        SMI     0
        PLO     R8
        GHI     R8
        ADI     0
        PHI     R8
        GLO     R8
        ADI     1
        PLO     R8
        LDI     19
        SEP     R4
        WORD    PUTT
        GHI     R8
        SMI     0
        PHI     R8
        GLO     R8
        SMI     1
        PLO     R8
        GHI     R8
        ADI     1
        PHI     R8
        GLO     R8
        ADI     0
        PLO     R8
        LDI     19
        SEP     R4
        WORD    PUTT
        GHI     R8
        SMI     1
        PHI     R8
        GLO     R8
        SMI     0
        PLO     R8
        GHI     R8
        ADI     1
        PHI     R8
        GLO     R8
        ADI     1
        PLO     R8
        LDI     19
        SEP     R4
        WORD    PUTT
        GHI     R8
        SMI     1
        PHI     R8
        GLO     R8
        SMI     1
        PLO     R8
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
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDI     0
        STR     RA
BB4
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
        XRI     BUNKO
        LBNZ    BB5
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R8
        XOR
        LBNZ    BB5
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R8
        XOR
        LBNZ    BB5
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
BB5
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    BB4
        SEP     R5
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
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     50
        STR     RA
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDI     0
        STR     RA
LL1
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
        XRI     SOLDIER
        LBNZ    LL2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     12
        LBNF    LL2
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
LL2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    LL1
        LDI     HIGH (SHOT)
        PHI     RD
        LDI     LOW (SHOT)
        PLO     RD
        LDI     HIGH (24)
        PHI     RE
        LDI     LOW (24)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        SEP     R5
LVDONE
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
SHELLS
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
        INC     RC
        INC     RC
        LDN     RC
        DEC     RC
        DEC     RC
        DEC     RC
        SHL
        ADI     LOW DIRT
        PLO     RA
        LDI     HIGH DIRT
        ADCI    0
        PHI     RA
        INC     RC
        LDA     RA
        STR     R2
        LDN     RC
        ADD
        STR     RC
        PLO     R8
        INC     RC
        LDN     RA
        STR     R2
        LDN     RC
        ADD
        STR     RC
        PHI     R8
        DEC     RC
        DEC     RC
        GLO     R8
        SMI     40
        LBDF    LN4
        GHI     R8
        LBZ     LN4
        SMI     24
        LBDF    LN4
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
        XRI     2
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
        XRI     BUNKO
        LBZ     LN3A
        SEP     R4
        WORD    KILLOBJ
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
        XRI     BOOM
        LBZ     KOX
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     CRATE
        LBZ     KOX
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        GLO     R7
        STR     RA
        XRI     BUNKO
        LBZ     KOX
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
        XRI     RIFLE
        LBNZ    KO1
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     2
        SEP     R4
        WORD    ADDSC
        LBR     KO2
KO1
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
KO2
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
KOX     SEP     R5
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
SHTOUCH
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    STX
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
        XOR
        LBNZ    ST_3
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
        WORD    KILLK
        SEP     R5
ST_3    GLO     RC
        ADI     8
        PLO     RC
        XRI     LOW (SHOT+24)
        LBNZ    ST_1
STX     SEP     R5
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
        LBNZ    XO5
        SEP     R4
        WORD    OSOL
        LBR     OB9
XO5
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
        LBNZ    XO6
        SEP     R4
        WORD    ORIF
        LBR     OB9
XO6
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
        LBNZ    XO7
        SEP     R4
        WORD    OBUN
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
        XRI     4
        LBNZ    XO8
        SEP     R4
        WORD    OCRT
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
        XRI     8
        LBNZ    XO9
        SEP     R4
        WORD    OBOOM
        LBR     OB9
XO9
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
FIRECHK
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SDI     50
        SD
        LBDF    FCX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    FCX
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
FCX     SEP     R5
OSOL
        SEP     R4
        WORD    FIRECHK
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
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     4
        LBNF    TOUCH
        LDI     0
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
        STR     R2
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SM
        PLO     R9
        ANI     80H
        LBNZ    OS1
        GLO     R9
        SMI     2
        LBNF    OS3
        LDI     2
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OS4
OS1     GLO     R9
        ADI     4
        ANI     80H
        LBZ     OS3
        LDI     0
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OS4
OS3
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
        LBZ     TOUCH
        LBDF    OS3A
        LDI     1
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     OS4
OS3A
        LDI     3
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OS4
        SEP     R4
        WORD    ESTEP
        LBNZ    TOUCH
        SEP     R4
        WORD    RAND
        ANI     1
        SHL
        ADI     1
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    ESTEP
        LBR     TOUCH
ESTEP
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW DIRT
        PLO     RA
        LDI     HIGH DIRT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R9
        ADI     1
        ADI     LOW DIRT
        PLO     RA
        LDI     HIGH DIRT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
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
        LDN     RA
        SMI     40
        LBDF    ES0
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SMI     1
        LBNF    ES0
        LBZ     ES0
        SMI     21
        LBDF    ES0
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
        WORD    FREEAT
        LBZ     ES0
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
        WORD    FREEAT
        LBZ     ES0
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
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     1
        SEP     R5
ES0     LDI     0
        SEP     R5
ORIF
        SEP     R4
        WORD    FIRECHK
        LBR     TOUCH
OBUN
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     90
        LBNF    OBX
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
        ADI     2
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     22
        LBDF    OBX
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        STXD
        SEP     R4
        WORD    NEWOBJ
        IRX
        LDX
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
OBX     SEP     R5
OCRT
        LBR     TOUCH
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
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    TCX
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    TCX
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDN     RA
        SM
        ADI     1
        SMI     3
        LBDF    TCX
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     CRATE
        LBZ     TC1
        SEP     R4
        WORD    KILLK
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
        LDI     HIGH (GREN)
        PHI     RA
        LDI     LOW (GREN)
        PLO     RA
        LDN     RA
        ADI     3
        STR     RA
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     1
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
SPAWN
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    SPWX
        SEP     R4
        WORD    RAND
        ANI     31
        ADI     40
        PLO     R7
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDN     RA
        LBNZ    SPWX
        SEP     R4
        WORD    RAND
        ANI     31
        ADI     4
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     2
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
        WORD    FREEAT
        LBZ     SPWX
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    NEWOBJ
SPWX    SEP     R5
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
TALL    LDA     RC
        PLO     R7
        LDI     HIGH (C1)
        PHI     RA
        LDI     LOW (C1)
        PLO     RA
        GLO     R7
        STR     RA
        LDN     RC
        PLO     R7
        LDI     HIGH (C2)
        PHI     RA
        LDI     LOW (C2)
        PLO     RA
        GLO     R7
        STR     RA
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
        LDI     HIGH (C1)
        PHI     RA
        LDI     LOW (C1)
        PLO     RA
        LDN     RA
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
        PLO     RE
        LDI     HIGH (C2)
        PHI     RA
        LDI     LOW (C2)
        PLO     RA
        LDN     RA
        LBR     SPUTC
DRAW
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
        ANI     4
        LBZ     DW0
        LDI     HIGH (BOOMT)
        PHI     RC
        LDI     LOW (BOOMT)
        PLO     RC
        LBR     DW2
DW0
        LDI     HIGH (BOOMT+2)
        PHI     RC
        LDI     LOW (BOOMT+2)
        PLO     RC
        LBR     DW2
DW1
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        ANI     2
        LBNZ    DW3
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        LDI     HIGH (WALKF)
        PHI     RA
        LDI     LOW (WALKF)
        PLO     RA
        LDN     RA
        ADD
        SHL
        ADI     LOW PLT
        PLO     RC
        LDI     HIGH PLT
        ADCI    0
        PHI     RC
DW2
        SEP     R4
        WORD    TALL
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
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     BUNKO
        LBZ     DW8
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     CRATE
        LBNZ    DW5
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
        LDI     23
        SEP     R4
        WORD    SPUTC
        LBR     DW8
DW5
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     BOOM
        LBNZ    DW6
        LDI     HIGH (BOOMT)
        PHI     RC
        LDI     LOW (BOOMT)
        PLO     RC
        SEP     R4
        WORD    TALL
        LBR     DW8
DW6
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SHL
        ADI     LOW ENT
        PLO     RC
        LDI     HIGH ENT
        ADCI    0
        PHI     RC
        SEP     R4
        WORD    TALL
DW8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    DW4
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
        DEC     RB
        DEC     RB
        LDI     149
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
        LDI     150
        SEP     R4
        WORD    SPUTC
DW13    GLO     RB
        ANI     0F8H
        ADI     8
        PLO     RB
        XRI     LOW (SHOT+24)
        LBNZ    DW12
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDN     RA
        LBZ     DW16
        XRI     1
        LBNZ    DW14
        LDI     HIGH (GX)
        PHI     RA
        LDI     LOW (GX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     23
        SEP     R4
        WORD    SPUTC
        LBR     DW16
DW14
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDI     0
        STR     RA
DW15
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        ADI     LOW OFF9
        PLO     RA
        LDI     HIGH OFF9
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        SHR
        SHR
        SHR
        SHR
        SMI     1
        STR     R2
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        ADD
        PHI     RE
        GLO     R9
        ANI     0FH
        SMI     1
        STR     R2
        LDI     HIGH (GX)
        PHI     RA
        LDI     LOW (GX)
        PLO     RA
        LDN     RA
        ADD
        PLO     RE
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     DW15A
        LDI     152
        LBR     DW15B
DW15A   LDI     153
DW15B
        SEP     R4
        WORD    SPUTC
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     9
        LBNZ    DW15
DW16
        SEP     R4
        WORD    SYNC
        SEP     R5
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
        LDI     HIGH (TOPV)
        PHI     RA
        LDI     LOW (TOPV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PAGE)
        PHI     RF
        LDI     LOW (PAGE)
        PLO     RF
        SEX     RF
        OUT     7
        SEX     R2
        LDI     HIGH (SCRREQ)
        PHI     RA
        LDI     LOW (SCRREQ)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (527)
        PHI     RE
        LDI     LOW (527)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (1028)
        PHI     RE
        LDI     LOW (1028)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (1284)
        PHI     RE
        LDI     LOW (1284)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (1798)
        PHI     RE
        LDI     LOW (1798)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (2054)
        PHI     RE
        LDI     LOW (2054)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (2310)
        PHI     RE
        LDI     LOW (2310)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (2566)
        PHI     RE
        LDI     LOW (2566)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (2822)
        PHI     RE
        LDI     LOW (2822)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (3078)
        PHI     RE
        LDI     LOW (3078)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (3587)
        PHI     RE
        LDI     LOW (3587)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (3843)
        PHI     RE
        LDI     LOW (3843)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (4099)
        PHI     RE
        LDI     LOW (4099)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (4355)
        PHI     RE
        LDI     LOW (4355)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (5131)
        PHI     RE
        LDI     LOW (5131)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (5645)
        PHI     RE
        LDI     LOW (5645)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (264)
        PHI     RE
        LDI     LOW (264)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (520)
        PHI     RE
        LDI     LOW (520)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (287)
        PHI     RE
        LDI     LOW (287)
        PLO     RE
        LDI     145
        SEP     R1
        LDI     HIGH (543)
        PHI     RE
        LDI     LOW (543)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (5650)
        PHI     RE
        LDI     LOW (5650)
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
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (GREN)
        PHI     RA
        LDI     LOW (GREN)
        PLO     RA
        LDI     5
        STR     RA
NEWLV
        LDI     HIGH (KX)
        PHI     RA
        LDI     LOW (KX)
        PLO     RA
        LDI     19
        STR     RA
        LDI     HIGH (KY)
        PHI     RA
        LDI     LOW (KY)
        PLO     RA
        LDI     19
        STR     RA
        LDI     HIGH (KDIR)
        PHI     RA
        LDI     LOW (KDIR)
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
        LDI     30
        STR     RA
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDI     0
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
        LDI     HIGH (GON)
        PHI     RA
        LDI     LOW (GON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        LDI     80
        STR     RA
        SEP     R4
        WORD    STARTLV
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (2058)
        PHI     RE
        LDI     LOW (2058)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     40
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
        LBR     MN1
MK7     GLO     R9
        ANI     0DFH
        XRI     'G'
        LBNZ    MK8
        SEP     R4
        WORD    THROWG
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
        SEP     R4
        WORD    PLAYER
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDN     RA
        LBNZ    LVCLEAR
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
        WORD    SHELLS
        SEP     R4
        WORD    GRENADE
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
        WORD    HUD
        LBR     MAINW
LVCLEAR
        SEP     R4
        WORD    DRAW
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        LDI     HIGH (2058)
        PHI     RE
        LDI     LOW (2058)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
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
        LDI     50
        SEP     R4
        WORD    SOUND
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     120
        SEP     R4
        WORD    WAITN
        LDI     HIGH (GREN)
        PHI     RA
        LDI     LOW (GREN)
        PLO     RA
        LDN     RA
        ADI     3
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LBR     NEWLV
GAMEOVER
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (2058)
        PHI     RE
        LDI     LOW (2058)
        PLO     RE
        LDI     128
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
PLT     BYTE    001H, 002H, 001H, 003H, 004H, 005H, 004H, 006H, 007H, 008H, 007H, 009H, 00AH, 00BH, 00AH, 00CH
ENT     BYTE    08DH, 08EH, 08FH, 090H, 091H, 092H, 093H, 094H
BOOMT   BYTE    098H, 099H, 099H, 098H
DIRT    BYTE    000H, 0FFH, 001H, 000H, 000H, 001H, 0FFH, 000H
OFF9    BYTE    000H, 001H, 002H, 010H, 011H, 012H, 020H, 021H, 022H
OSIZE   BYTE    012H, 012H, 012H, 012H, 012H, 012H, 012H, 012H
TCHR    BYTE    020H, 01BH, 01CH, 01DH, 01EH, 05CH, 05DH, 0DEH, 0DFH, 060H, 0E1H, 0E2H, 0E3H, 0E4H, 0E5H, 0E6H
        BYTE    0E7H, 0E8H, 0E9H, 0EAH, 0EBH, 0ECH
TCLS    BYTE    000H, 000H, 000H, 001H, 001H, 001H, 001H, 001H, 001H, 002H, 000H, 001H, 001H, 001H, 001H, 003H
        BYTE    003H, 003H, 003H, 000H, 001H, 004H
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
LVTAB
        WORD    LVD0
        BYTE    177
        WORD    LVD1
        BYTE    197
LVD0    BYTE    002H, 008H, 007H, 007H, 007H, 000H, 008H, 002H, 010H, 005H, 0FFH, 007H, 006H, 010H, 006H, 008H
        BYTE    007H, 007H, 0FFH, 008H, 007H, 001H, 010H, 007H, 005H, 008H, 007H, 000H, 008H, 002H, 0FFH, 008H
        BYTE    002H, 008H, 002H, 010H, 007H, 007H, 007H, 005H, 008H, 0FFH, 007H, 004H, 008H, 007H, 007H, 007H
        BYTE    001H, 0FFH, 007H, 003H, 010H, 004H, 008H, 007H, 007H, 004H, 0FFH, 007H, 003H, 008H, 005H, 010H
        BYTE    007H, 007H, 003H, 0FFH, 007H, 007H, 007H, 001H, 010H, 007H, 004H, 0FFH, 007H, 007H, 008H, 003H
        BYTE    008H, 007H, 007H, 001H, 0FFH, 003H, 010H, 007H, 007H, 000H, 010H, 007H, 006H, 008H, 000H, 0FFH
        BYTE    007H, 002H, 010H, 007H, 010H, 007H, 000H, 008H, 007H, 000H, 0FFH, 000H, 010H, 007H, 007H, 007H
        BYTE    007H, 005H, 0FFH, 000H, 010H, 007H, 007H, 004H, 010H, 007H, 004H, 010H, 001H, 0FFH, 001H, 010H
        BYTE    007H, 007H, 007H, 007H, 004H, 0FFH, 006H, 008H, 007H, 007H, 004H, 008H, 007H, 001H, 0FFH, 007H
        BYTE    007H, 007H, 004H, 010H, 002H, 010H, 002H, 008H, 001H, 0FFH, 001H, 010H, 001H, 010H, 007H, 006H
        BYTE    008H, 007H, 007H, 001H, 0FFH, 007H, 007H, 002H, 008H, 000H, 008H, 007H, 003H, 010H, 004H, 0FFH
        BYTE    007H, 000H, 008H, 000H, 010H, 007H, 007H, 001H, 010H, 007H, 000H, 0FFH, 001H, 010H, 001H, 008H
        BYTE    007H, 007H, 007H, 007H, 001H, 0FFH, 007H, 007H, 010H, 007H, 000H, 010H, 007H, 004H, 0FFH, 001H
        BYTE    008H, 007H, 007H, 001H, 010H, 007H, 007H, 001H, 0FFH, 007H, 007H, 007H, 001H, 008H, 007H, 000H
        BYTE    008H, 002H, 0FFH, 007H, 007H, 007H, 002H, 008H, 007H, 003H, 0FFH, 002H, 008H, 007H, 005H, 010H
        BYTE    007H, 001H, 008H, 007H, 001H, 0FFH, 007H, 007H, 007H, 005H, 011H, 007H, 0FFH, 007H, 000H, 010H
        BYTE    001H, 028H, 030H, 007H, 001H, 008H, 001H, 028H, 030H, 000H, 010H, 007H, 000H, 0FFH, 004H, 008H
        BYTE    005H, 018H, 020H, 006H, 010H, 004H, 018H, 020H, 003H, 028H, 030H, 004H, 0FFH, 003H, 010H, 007H
        BYTE    005H, 008H, 004H, 028H, 030H, 004H, 010H, 018H, 020H, 001H, 010H, 001H, 001H, 020H, 0FFH, 007H
        BYTE    002H, 010H, 005H, 010H, 005H, 018H, 020H, 003H, 010H, 007H, 0FFH, 007H, 007H, 007H, 007H, 002H
        BYTE    010H, 003H, 0FFH, 001H, 047H, 047H, 043H, 010H, 002H, 047H, 005H, 0FFH, 007H, 002H, 010H, 007H
        BYTE    002H, 010H, 001H, 010H, 007H, 004H, 0FFH, 007H, 003H, 008H, 007H, 007H, 000H, 010H, 001H, 008H
        BYTE    005H, 001H, 021H, 0FFH, 007H, 001H, 038H, 004H, 038H, 001H, 010H, 005H, 038H, 007H, 038H, 002H
        BYTE    008H, 0FFH, 007H, 003H, 008H, 007H, 007H, 007H, 008H, 000H, 010H, 0FFH, 007H, 002H, 008H, 007H
        BYTE    007H, 001H, 008H, 007H, 000H, 0FFH, 002H, 008H, 002H, 028H, 030H, 007H, 007H, 007H, 006H, 0FFH
        BYTE    006H, 018H, 020H, 007H, 007H, 000H, 008H, 002H, 008H, 028H, 030H, 028H, 030H, 008H, 003H, 0FFH
        BYTE    010H, 003H, 028H, 030H, 007H, 008H, 007H, 010H, 005H, 018H, 020H, 018H, 020H, 001H, 008H, 001H
        BYTE    001H, 014H, 0FFH, 001H, 010H, 001H, 018H, 020H, 010H, 007H, 000H, 010H, 007H, 007H, 005H, 0FFH
        BYTE    007H, 007H, 001H, 008H, 002H, 010H, 007H, 005H, 010H, 001H, 0FFH, 04FH, 04AH, 053H, 04FH, 04FH
        BYTE    04FH, 048H, 0FFH, 04FH, 04AH, 053H, 04FH, 04FH, 04FH, 048H, 0FFH, 04FH, 04AH, 053H, 04FH, 04FH
        BYTE    04FH, 048H, 0FFH, 007H, 007H, 007H, 002H, 010H, 007H, 010H, 002H, 0FFH, 007H, 007H, 007H, 010H
        BYTE    004H, 010H, 008H, 005H, 008H, 000H, 0FFH, 007H, 007H, 003H, 008H, 004H, 010H, 003H, 010H, 007H
        BYTE    002H, 005H, 002H, 014H, 0FFH, 006H, 008H, 007H, 001H, 010H, 007H, 002H, 008H, 007H, 000H, 0FFH
        BYTE    010H, 006H, 008H, 007H, 000H, 008H, 001H, 028H, 030H, 002H, 028H, 030H, 005H, 010H, 004H, 0FFH
        BYTE    003H, 028H, 030H, 028H, 030H, 006H, 008H, 000H, 010H, 002H, 018H, 020H, 002H, 018H, 020H, 001H
        BYTE    008H, 007H, 000H, 0FFH, 003H, 018H, 020H, 018H, 020H, 007H, 028H, 030H, 010H, 007H, 007H, 002H
        BYTE    010H, 000H, 001H, 017H, 0FFH, 000H, 008H, 007H, 005H, 018H, 020H, 000H, 008H, 007H, 005H, 010H
        BYTE    003H, 010H, 0FFH, 001H, 008H, 002H, 028H, 030H, 002H, 028H, 030H, 007H, 001H, 010H, 004H, 008H
        BYTE    007H, 001H, 0FFH, 005H, 018H, 020H, 002H, 018H, 020H, 007H, 007H, 005H, 010H, 003H, 0FFH, 008H
        BYTE    007H, 007H, 006H, 010H, 001H, 010H, 003H, 028H, 030H, 008H, 004H, 001H, 005H, 0FFH, 007H, 003H
        BYTE    010H, 005H, 008H, 006H, 008H, 000H, 010H, 001H, 018H, 020H, 005H, 0FFH, 007H, 001H, 008H, 007H
        BYTE    010H, 007H, 006H, 010H, 003H, 0FFH, 003H, 008H, 007H, 003H, 008H, 007H, 000H, 008H, 005H, 010H
        BYTE    004H, 001H, 008H, 0FFH, 000H, 008H, 007H, 007H, 007H, 007H, 005H, 0FFH, 003H, 010H, 001H, 008H
        BYTE    007H, 007H, 006H, 010H, 007H, 0FFH, 007H, 007H, 007H, 007H, 006H, 008H, 0FFH, 007H, 007H, 001H
        BYTE    008H, 007H, 007H, 004H, 0FFH, 001H, 008H, 000H, 008H, 028H, 030H, 003H, 008H, 007H, 005H, 008H
        BYTE    006H, 028H, 030H, 003H, 0FFH, 003H, 010H, 018H, 020H, 007H, 007H, 007H, 002H, 018H, 020H, 003H
        BYTE    0FFH, 008H, 007H, 007H, 007H, 008H, 007H, 028H, 030H, 008H, 002H, 001H, 009H, 0FFH, 007H, 008H
        BYTE    007H, 002H, 008H, 001H, 010H, 006H, 010H, 001H, 018H, 020H, 003H, 0FFH, 007H, 007H, 008H, 007H
        BYTE    007H, 001H, 010H, 008H, 002H, 0FFH, 001H, 038H, 007H, 001H, 038H, 001H, 008H, 007H, 006H, 038H
        BYTE    006H, 0FFH, 007H, 002H, 010H, 002H, 008H, 007H, 004H, 010H, 007H, 001H, 0FFH, 007H, 007H, 004H
        BYTE    008H, 007H, 005H, 008H, 002H, 0FFH, 006H, 008H, 007H, 007H, 007H, 007H, 0FFH, 005H, 010H, 007H
        BYTE    007H, 000H, 008H, 004H, 010H, 002H, 008H, 004H, 0FFH, 004H, 008H, 002H, 008H, 002H, 010H, 068H
        BYTE    070H, 007H, 007H, 007H, 0FFH, 007H, 005H, 058H, 060H, 001H, 008H, 002H, 010H, 007H, 007H, 000H
        BYTE    0FFH, 007H, 010H, 007H, 000H, 010H, 004H, 010H, 007H, 006H, 001H, 023H, 0FFH, 003H, 010H, 005H
        BYTE    008H, 007H, 007H, 004H, 010H, 002H, 008H, 001H, 0FFH, 001H, 008H, 007H, 004H, 028H, 030H, 007H
        BYTE    007H, 005H, 0FFH, 007H, 003H, 008H, 002H, 018H, 020H, 028H, 030H, 007H, 028H, 030H, 000H, 008H
        BYTE    007H, 0FFH, 010H, 007H, 007H, 000H, 018H, 020H, 010H, 006H, 018H, 020H, 010H, 000H, 028H, 030H
        BYTE    001H, 028H, 030H, 000H, 010H, 001H, 01BH, 0FFH, 003H, 008H, 000H, 010H, 001H, 008H, 007H, 005H
        BYTE    010H, 006H, 018H, 020H, 001H, 018H, 020H, 001H, 0FFH, 006H, 010H, 001H, 010H, 003H, 010H, 007H
        BYTE    007H, 002H, 008H, 003H, 0FFH, 001H, 010H, 007H, 007H, 007H, 007H, 004H, 0FFH, 000H, 008H, 003H
        BYTE    028H, 030H, 005H, 028H, 030H, 003H, 010H, 007H, 000H, 010H, 007H, 000H, 0FFH, 005H, 018H, 020H
        BYTE    005H, 018H, 020H, 003H, 008H, 007H, 010H, 007H, 001H, 001H, 008H, 0FFH, 000H, 009H, 007H, 007H
        BYTE    007H, 007H, 004H, 0FFH, 007H, 003H, 068H, 070H, 007H, 000H, 010H, 007H, 006H, 008H, 0FFH, 007H
        BYTE    003H, 058H, 060H, 003H, 010H, 007H, 001H, 008H, 007H, 001H, 0FFH, 001H, 008H, 007H, 008H, 007H
        BYTE    007H, 007H, 003H, 0FFH, 010H, 000H, 008H, 010H, 007H, 007H, 005H, 010H, 007H, 004H, 0FFH, 005H
        BYTE    010H, 007H, 002H, 068H, 070H, 007H, 007H, 003H, 0FFH, 007H, 007H, 001H, 058H, 060H, 007H, 002H
        BYTE    008H, 007H, 0FFH, 002H, 010H, 007H, 007H, 007H, 007H, 003H, 0FFH, 002H, 010H, 007H, 007H, 007H
        BYTE    002H, 008H, 007H, 0FFH, 007H, 007H, 007H, 001H, 010H, 007H, 004H, 0FFH, 04FH, 04FH, 04FH, 04CH
        BYTE    053H, 04EH, 0FFH, 04FH, 04FH, 04FH, 04CH, 053H, 04EH, 0FFH, 04FH, 04FH, 04FH, 04CH, 053H, 04EH
        BYTE    0FFH, 008H, 007H, 007H, 007H, 001H, 010H, 004H, 010H, 005H, 0FFH, 007H, 008H, 004H, 010H, 007H
        BYTE    006H, 010H, 007H, 000H, 0FFH, 007H, 007H, 007H, 000H, 010H, 007H, 005H, 002H, 017H, 002H, 026H
        BYTE    0FFH, 004H, 008H, 001H, 008H, 007H, 007H, 004H, 008H, 007H, 000H, 0FFH, 000H, 038H, 000H, 008H
        BYTE    007H, 004H, 009H, 001H, 038H, 007H, 000H, 008H, 007H, 0FFH, 003H, 008H, 007H, 006H, 010H, 007H
        BYTE    005H, 010H, 003H, 0FFH, 007H, 010H, 007H, 007H, 007H, 006H, 001H, 020H, 0FFH, 007H, 000H, 010H
        BYTE    007H, 007H, 007H, 005H, 0FFH, 007H, 007H, 007H, 002H, 008H, 007H, 003H, 0FFH, 007H, 007H, 002H
        BYTE    009H, 002H, 008H, 007H, 006H, 0FFH, 007H, 007H, 008H, 002H, 010H, 007H, 007H, 002H, 001H, 014H
        BYTE    0FFH, 000H, 008H, 000H, 009H, 007H, 007H, 007H, 007H, 002H, 0FFH, 007H, 007H, 007H, 002H, 010H
        BYTE    007H, 002H, 010H, 0FFH, 007H, 007H, 007H, 007H, 000H, 008H, 005H, 001H, 01CH, 0FFH, 010H, 007H
        BYTE    007H, 003H, 008H, 000H, 008H, 007H, 004H, 008H, 001H, 0FFH, 007H, 000H, 008H, 006H, 008H, 007H
        BYTE    007H, 005H, 0FFH, 007H, 007H, 004H, 008H, 004H, 011H, 008H, 007H, 001H, 0FFH, 005H, 008H, 002H
        BYTE    008H, 007H, 007H, 000H, 008H, 001H, 010H, 007H, 001H, 00EH, 0FFH, 008H, 001H, 010H, 007H, 007H
        BYTE    007H, 007H, 003H, 0FFH, 007H, 007H, 007H, 005H, 008H, 007H, 000H, 0FFH, 007H, 003H, 010H, 005H
        BYTE    028H, 030H, 007H, 010H, 007H, 001H, 0FFH, 002H, 008H, 007H, 002H, 010H, 002H, 018H, 020H, 000H
        BYTE    010H, 007H, 001H, 028H, 030H, 001H, 028H, 030H, 000H, 0FFH, 001H, 010H, 005H, 008H, 007H, 003H
        BYTE    010H, 005H, 028H, 030H, 008H, 000H, 018H, 020H, 001H, 018H, 020H, 000H, 001H, 002H, 0FFH, 007H
        BYTE    007H, 007H, 000H, 008H, 002H, 018H, 020H, 007H, 000H, 0FFH, 007H, 003H, 010H, 007H, 007H, 006H
        BYTE    068H, 070H, 001H, 0FFH, 010H, 007H, 002H, 008H, 007H, 007H, 000H, 010H, 004H, 058H, 060H, 001H
        BYTE    0FFH, 007H, 007H, 007H, 008H, 007H, 006H, 0FFH, 000H, 010H, 007H, 007H, 007H, 007H, 005H, 0FFH
        BYTE    007H, 007H, 007H, 003H, 010H, 002H, 010H, 000H, 010H, 004H, 0FFH, 006H, 028H, 030H, 007H, 007H
        BYTE    000H, 008H, 007H, 004H, 0FFH, 003H, 010H, 001H, 018H, 020H, 002H, 028H, 030H, 003H, 008H, 007H
        BYTE    005H, 008H, 005H, 001H, 00BH, 0FFH, 007H, 003H, 018H, 020H, 007H, 008H, 003H, 068H, 070H, 007H
        BYTE    002H, 0FFH, 010H, 000H, 008H, 007H, 003H, 010H, 002H, 008H, 006H, 058H, 060H, 007H, 002H, 0FFH
        BYTE    006H, 008H, 007H, 004H, 008H, 007H, 008H, 007H, 000H, 0FFH, 010H, 007H, 007H, 006H, 010H, 007H
        BYTE    008H, 004H, 008H, 0FFH, 007H, 006H, 010H, 003H, 010H, 007H, 005H, 008H, 003H, 0FFH, 007H, 007H
        BYTE    001H, 008H, 007H, 007H, 004H, 0FFH, 007H, 001H, 008H, 007H, 006H, 008H, 007H, 003H, 010H, 0FFH
        BYTE    003H, 008H, 007H, 007H, 004H, 010H, 007H, 004H, 0FFH, 005H, 068H, 070H, 007H, 002H, 008H, 007H
        BYTE    001H, 010H, 007H, 000H, 0FFH, 000H, 010H, 002H, 010H, 058H, 060H, 002H, 010H, 007H, 007H, 007H
        BYTE    003H, 0FFH, 007H, 007H, 003H, 009H, 004H, 008H, 007H, 003H, 0FFH, 007H, 007H, 007H, 006H, 008H
        BYTE    007H, 0FFH, 007H, 007H, 068H, 070H, 001H, 008H, 007H, 008H, 007H, 001H, 0FFH, 005H, 010H, 008H
        BYTE    003H, 008H, 002H, 058H, 060H, 007H, 007H, 004H, 008H, 0FFH, 007H, 000H, 010H, 007H, 007H, 007H
        BYTE    005H, 0FFH, 007H, 007H, 003H, 010H, 007H, 005H, 009H, 002H, 0FFH, 005H, 010H, 007H, 007H, 007H
        BYTE    007H, 000H, 0FFH, 002H, 038H, 007H, 000H, 008H, 001H, 038H, 007H, 007H, 038H, 005H, 0FFH, 004H
        BYTE    010H, 004H, 010H, 007H, 004H, 008H, 007H, 005H, 0FFH, 010H, 006H, 010H, 007H, 007H, 005H, 008H
        BYTE    005H, 008H, 000H, 0FFH, 003H, 010H, 001H, 008H, 007H, 001H, 010H, 002H, 010H, 007H, 007H, 000H
        BYTE    0FFH, 007H, 007H, 001H, 008H, 004H, 010H, 007H, 006H, 0FFH, 007H, 007H, 001H, 008H, 001H, 010H
        BYTE    007H, 002H, 008H, 001H, 008H, 002H, 001H, 01EH, 001H, 006H, 001H, 021H, 0FFH, 003H, 010H, 007H
        BYTE    000H, 008H, 010H, 000H, 008H, 007H, 007H, 005H, 0FFH, 007H, 007H, 007H, 002H, 010H, 007H, 003H
        BYTE    002H, 00AH, 002H, 01DH, 0FFH, 0A7H, 0A7H, 0A1H, 0ABH, 0A7H, 0A7H, 0A1H, 0FFH, 0A7H, 0A7H, 0A1H
        BYTE    0ABH, 0A7H, 0A7H, 0A1H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H
        BYTE    0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H
        BYTE    007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H
        BYTE    007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H
        BYTE    0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H
        BYTE    007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H
        BYTE    007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H
        BYTE    0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H
        BYTE    007H, 007H, 0FFH
LVD1    BYTE    006H, 010H, 002H, 010H, 002H, 008H, 006H, 010H, 007H, 007H, 0FFH, 007H, 008H, 006H, 010H, 007H
        BYTE    010H, 007H, 000H, 008H, 003H, 0FFH, 007H, 007H, 004H, 008H, 007H, 003H, 008H, 004H, 0FFH, 007H
        BYTE    007H, 002H, 008H, 007H, 007H, 003H, 0FFH, 000H, 010H, 007H, 007H, 007H, 008H, 004H, 008H, 004H
        BYTE    010H, 000H, 0FFH, 007H, 007H, 005H, 008H, 006H, 008H, 004H, 011H, 001H, 0FFH, 007H, 006H, 010H
        BYTE    007H, 007H, 007H, 0FFH, 007H, 006H, 008H, 007H, 007H, 007H, 0FFH, 007H, 007H, 000H, 008H, 007H
        BYTE    007H, 003H, 008H, 000H, 0FFH, 007H, 007H, 002H, 011H, 007H, 007H, 002H, 0FFH, 005H, 010H, 007H
        BYTE    005H, 010H, 007H, 007H, 001H, 0FFH, 007H, 007H, 005H, 008H, 007H, 007H, 000H, 0FFH, 007H, 007H
        BYTE    000H, 010H, 007H, 007H, 005H, 0FFH, 007H, 003H, 008H, 002H, 010H, 007H, 005H, 008H, 006H, 008H
        BYTE    0FFH, 007H, 002H, 010H, 007H, 007H, 002H, 010H, 007H, 0FFH, 007H, 000H, 010H, 002H, 008H, 007H
        BYTE    007H, 007H, 001H, 0FFH, 007H, 007H, 003H, 010H, 007H, 007H, 002H, 0FFH, 004H, 010H, 003H, 008H
        BYTE    004H, 010H, 007H, 007H, 006H, 0FFH, 003H, 010H, 007H, 000H, 008H, 007H, 007H, 002H, 008H, 000H
        BYTE    010H, 002H, 0FFH, 002H, 010H, 007H, 007H, 007H, 007H, 000H, 010H, 001H, 0FFH, 003H, 010H, 007H
        BYTE    011H, 007H, 007H, 001H, 010H, 005H, 0FFH, 007H, 007H, 003H, 010H, 001H, 008H, 007H, 007H, 0FFH
        BYTE    002H, 010H, 007H, 007H, 007H, 007H, 003H, 0FFH, 007H, 007H, 006H, 010H, 007H, 002H, 008H, 002H
        BYTE    008H, 0FFH, 007H, 007H, 002H, 008H, 001H, 010H, 007H, 007H, 000H, 0FFH, 007H, 003H, 008H, 007H
        BYTE    006H, 008H, 003H, 008H, 005H, 0FFH, 001H, 028H, 030H, 007H, 005H, 008H, 007H, 000H, 010H, 002H
        BYTE    010H, 000H, 008H, 004H, 0FFH, 008H, 000H, 018H, 020H, 028H, 030H, 006H, 010H, 006H, 010H, 007H
        BYTE    003H, 028H, 030H, 003H, 0FFH, 003H, 018H, 020H, 010H, 007H, 007H, 007H, 002H, 018H, 020H, 003H
        BYTE    001H, 016H, 0FFH, 006H, 008H, 007H, 007H, 007H, 007H, 0FFH, 04FH, 04AH, 053H, 04FH, 04FH, 04FH
        BYTE    048H, 0FFH, 04FH, 04AH, 053H, 04FH, 04FH, 04FH, 048H, 0FFH, 04FH, 04AH, 053H, 04FH, 04FH, 04FH
        BYTE    048H, 0FFH, 001H, 008H, 003H, 010H, 007H, 003H, 010H, 007H, 007H, 002H, 0FFH, 007H, 007H, 007H
        BYTE    003H, 010H, 001H, 008H, 001H, 008H, 004H, 0FFH, 007H, 006H, 010H, 007H, 007H, 007H, 002H, 005H
        BYTE    002H, 014H, 0FFH, 007H, 007H, 002H, 010H, 007H, 007H, 003H, 0FFH, 007H, 004H, 008H, 007H, 000H
        BYTE    010H, 003H, 088H, 090H, 007H, 001H, 0FFH, 004H, 010H, 007H, 007H, 005H, 078H, 080H, 007H, 001H
        BYTE    003H, 01CH, 0FFH, 007H, 001H, 008H, 007H, 006H, 010H, 003H, 010H, 002H, 008H, 003H, 001H, 002H
        BYTE    0FFH, 007H, 001H, 008H, 007H, 007H, 007H, 004H, 0FFH, 007H, 007H, 007H, 002H, 008H, 005H, 010H
        BYTE    004H, 0FFH, 005H, 038H, 001H, 039H, 006H, 008H, 003H, 008H, 004H, 038H, 000H, 008H, 010H, 006H
        BYTE    0FFH, 007H, 007H, 004H, 008H, 007H, 007H, 001H, 0FFH, 003H, 008H, 007H, 001H, 010H, 007H, 002H
        BYTE    008H, 003H, 008H, 006H, 0FFH, 007H, 000H, 010H, 007H, 008H, 007H, 001H, 010H, 007H, 001H, 0FFH
        BYTE    007H, 002H, 068H, 070H, 005H, 011H, 007H, 007H, 002H, 0FFH, 005H, 010H, 003H, 058H, 060H, 001H
        BYTE    010H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 002H, 010H, 005H, 008H, 004H, 0FFH, 001H, 008H
        BYTE    001H, 010H, 007H, 004H, 038H, 008H, 003H, 010H, 007H, 038H, 002H, 038H, 000H, 0FFH, 007H, 007H
        BYTE    007H, 006H, 010H, 007H, 0FFH, 007H, 001H, 010H, 001H, 010H, 004H, 010H, 007H, 007H, 002H, 010H
        BYTE    001H, 01CH, 0FFH, 007H, 005H, 008H, 007H, 008H, 007H, 007H, 0FFH, 007H, 007H, 005H, 008H, 004H
        BYTE    010H, 008H, 006H, 008H, 001H, 0FFH, 000H, 047H, 047H, 043H, 003H, 047H, 045H, 000H, 0FFH, 007H
        BYTE    005H, 010H, 004H, 008H, 010H, 001H, 010H, 007H, 006H, 002H, 027H, 0FFH, 010H, 004H, 010H, 003H
        BYTE    008H, 007H, 007H, 001H, 010H, 007H, 000H, 0FFH, 007H, 007H, 007H, 006H, 008H, 007H, 0FFH, 007H
        BYTE    007H, 007H, 038H, 004H, 010H, 038H, 007H, 0FFH, 007H, 000H, 010H, 008H, 007H, 007H, 007H, 004H
        BYTE    004H, 024H, 0FFH, 007H, 007H, 001H, 008H, 007H, 007H, 004H, 0FFH, 004H, 008H, 007H, 000H, 028H
        BYTE    030H, 006H, 010H, 003H, 028H, 030H, 002H, 010H, 003H, 010H, 0FFH, 000H, 008H, 000H, 008H, 006H
        BYTE    028H, 030H, 001H, 018H, 020H, 007H, 001H, 028H, 030H, 018H, 020H, 002H, 010H, 004H, 004H, 01AH
        BYTE    0FFH, 007H, 002H, 018H, 020H, 007H, 002H, 028H, 030H, 000H, 018H, 020H, 000H, 010H, 000H, 008H
        BYTE    005H, 010H, 001H, 015H, 0FFH, 007H, 003H, 068H, 070H, 007H, 000H, 008H, 018H, 020H, 007H, 005H
        BYTE    0FFH, 007H, 003H, 058H, 060H, 010H, 007H, 004H, 010H, 001H, 010H, 007H, 0FFH, 007H, 007H, 005H
        BYTE    008H, 007H, 007H, 000H, 001H, 023H, 0FFH, 001H, 008H, 003H, 010H, 004H, 038H, 004H, 038H, 005H
        BYTE    038H, 007H, 004H, 0FFH, 000H, 010H, 000H, 010H, 007H, 008H, 007H, 007H, 008H, 007H, 001H, 0FFH
        BYTE    007H, 008H, 007H, 007H, 007H, 006H, 0FFH, 007H, 007H, 002H, 010H, 006H, 008H, 006H, 010H, 003H
        BYTE    0FFH, 010H, 007H, 007H, 007H, 007H, 006H, 0FFH, 007H, 028H, 030H, 007H, 001H, 008H, 007H, 010H
        BYTE    000H, 008H, 001H, 008H, 004H, 0FFH, 000H, 028H, 030H, 000H, 008H, 002H, 018H, 020H, 007H, 004H
        BYTE    028H, 030H, 007H, 003H, 008H, 010H, 000H, 0FFH, 000H, 018H, 020H, 028H, 030H, 010H, 001H, 028H
        BYTE    030H, 007H, 008H, 003H, 018H, 020H, 007H, 006H, 0FFH, 002H, 018H, 020H, 002H, 018H, 020H, 007H
        BYTE    007H, 007H, 005H, 0FFH, 007H, 007H, 007H, 001H, 010H, 007H, 000H, 008H, 000H, 010H, 000H, 0FFH
        BYTE    04FH, 04EH, 053H, 04FH, 04FH, 04CH, 0FFH, 04FH, 04EH, 053H, 04FH, 04FH, 04CH, 0FFH, 04FH, 04EH
        BYTE    053H, 04FH, 04FH, 04CH, 0FFH, 002H, 010H, 007H, 007H, 007H, 007H, 003H, 0FFH, 000H, 008H, 010H
        BYTE    007H, 007H, 007H, 010H, 007H, 003H, 0FFH, 007H, 002H, 010H, 007H, 007H, 007H, 000H, 011H, 000H
        BYTE    002H, 009H, 002H, 018H, 0FFH, 007H, 007H, 007H, 003H, 010H, 006H, 010H, 002H, 0FFH, 000H, 008H
        BYTE    007H, 002H, 088H, 090H, 007H, 007H, 007H, 000H, 0FFH, 007H, 004H, 078H, 080H, 007H, 004H, 008H
        BYTE    002H, 010H, 006H, 003H, 00DH, 0FFH, 007H, 002H, 008H, 007H, 007H, 007H, 003H, 001H, 01BH, 0FFH
        BYTE    000H, 008H, 007H, 001H, 008H, 003H, 008H, 006H, 010H, 007H, 005H, 0FFH, 007H, 000H, 010H, 003H
        BYTE    010H, 007H, 010H, 003H, 010H, 007H, 002H, 0FFH, 005H, 010H, 003H, 008H, 002H, 010H, 001H, 038H
        BYTE    007H, 001H, 038H, 007H, 001H, 0FFH, 010H, 007H, 006H, 010H, 002H, 010H, 007H, 007H, 002H, 0FFH
        BYTE    001H, 008H, 003H, 010H, 001H, 010H, 001H, 008H, 007H, 007H, 007H, 001H, 0FFH, 007H, 007H, 005H
        BYTE    008H, 007H, 007H, 000H, 0FFH, 007H, 001H, 008H, 001H, 008H, 007H, 007H, 000H, 008H, 007H, 0FFH
        BYTE    047H, 047H, 003H, 047H, 045H, 005H, 0FFH, 000H, 008H, 001H, 008H, 007H, 007H, 007H, 003H, 010H
        BYTE    002H, 010H, 001H, 0FFH, 001H, 010H, 007H, 007H, 007H, 007H, 001H, 010H, 001H, 001H, 009H, 0FFH
        BYTE    007H, 001H, 011H, 007H, 007H, 007H, 003H, 0FFH, 007H, 002H, 038H, 005H, 010H, 007H, 000H, 038H
        BYTE    001H, 010H, 003H, 008H, 002H, 0FFH, 002H, 010H, 005H, 008H, 007H, 010H, 007H, 005H, 010H, 004H
        BYTE    0FFH, 008H, 004H, 010H, 007H, 004H, 008H, 007H, 007H, 002H, 0FFH, 000H, 047H, 047H, 042H, 003H
        BYTE    047H, 043H, 000H, 010H, 001H, 0FFH, 004H, 008H, 007H, 007H, 007H, 007H, 001H, 0FFH, 007H, 007H
        BYTE    003H, 010H, 006H, 008H, 001H, 008H, 007H, 001H, 005H, 0FFH, 007H, 006H, 008H, 007H, 001H, 008H
        BYTE    005H, 008H, 003H, 008H, 000H, 0FFH, 007H, 007H, 007H, 007H, 004H, 010H, 001H, 0FFH, 007H, 007H
        BYTE    000H, 010H, 007H, 006H, 088H, 090H, 004H, 0FFH, 007H, 007H, 003H, 008H, 006H, 010H, 003H, 078H
        BYTE    080H, 004H, 003H, 021H, 0FFH, 003H, 010H, 007H, 002H, 010H, 006H, 010H, 007H, 006H, 001H, 004H
        BYTE    0FFH, 002H, 047H, 047H, 047H, 042H, 003H, 045H, 0FFH, 006H, 010H, 004H, 008H, 007H, 007H, 008H
        BYTE    007H, 000H, 0FFH, 001H, 008H, 007H, 007H, 010H, 007H, 003H, 010H, 006H, 0FFH, 007H, 007H, 007H
        BYTE    002H, 008H, 002H, 008H, 007H, 0FFH, 007H, 007H, 005H, 010H, 007H, 007H, 000H, 0FFH, 007H, 001H
        BYTE    028H, 030H, 004H, 010H, 001H, 028H, 030H, 007H, 005H, 010H, 002H, 0FFH, 007H, 001H, 018H, 020H
        BYTE    003H, 008H, 002H, 018H, 020H, 007H, 007H, 001H, 0FFH, 007H, 007H, 007H, 003H, 008H, 005H, 008H
        BYTE    000H, 008H, 001H, 0FFH, 004H, 010H, 007H, 007H, 007H, 007H, 001H, 0FFH, 007H, 003H, 008H, 007H
        BYTE    007H, 002H, 010H, 001H, 010H, 003H, 0FFH, 005H, 010H, 007H, 007H, 008H, 007H, 007H, 001H, 017H
        BYTE    0FFH, 007H, 007H, 007H, 007H, 001H, 011H, 002H, 008H, 0FFH, 002H, 010H, 007H, 007H, 007H, 000H
        BYTE    008H, 007H, 001H, 0FFH, 04FH, 04FH, 048H, 053H, 04FH, 04FH, 04AH, 0FFH, 04FH, 04FH, 048H, 053H
        BYTE    04FH, 04FH, 04AH, 0FFH, 04FH, 04FH, 048H, 053H, 04FH, 04FH, 04AH, 0FFH, 005H, 008H, 007H, 007H
        BYTE    007H, 010H, 000H, 008H, 005H, 0FFH, 006H, 008H, 003H, 010H, 003H, 008H, 007H, 007H, 004H, 010H
        BYTE    0FFH, 007H, 007H, 007H, 008H, 007H, 002H, 008H, 002H, 002H, 00BH, 002H, 01AH, 0FFH, 007H, 004H
        BYTE    010H, 007H, 007H, 007H, 001H, 0FFH, 007H, 010H, 007H, 002H, 028H, 030H, 007H, 003H, 010H, 004H
        BYTE    0FFH, 004H, 010H, 007H, 005H, 018H, 020H, 028H, 030H, 005H, 008H, 007H, 000H, 0FFH, 007H, 007H
        BYTE    005H, 018H, 020H, 001H, 010H, 003H, 028H, 030H, 028H, 030H, 001H, 010H, 001H, 001H, 011H, 0FFH
        BYTE    007H, 007H, 002H, 008H, 003H, 010H, 002H, 068H, 070H, 000H, 018H, 020H, 018H, 020H, 004H, 0FFH
        BYTE    007H, 003H, 008H, 000H, 010H, 007H, 004H, 058H, 060H, 003H, 010H, 004H, 0FFH, 007H, 003H, 008H
        BYTE    004H, 010H, 007H, 005H, 010H, 005H, 001H, 008H, 0FFH, 007H, 004H, 008H, 002H, 010H, 006H, 010H
        BYTE    007H, 004H, 008H, 0FFH, 007H, 001H, 008H, 007H, 002H, 010H, 007H, 003H, 010H, 003H, 0FFH, 005H
        BYTE    008H, 004H, 008H, 001H, 008H, 007H, 007H, 000H, 008H, 005H, 0FFH, 000H, 010H, 000H, 028H, 030H
        BYTE    002H, 008H, 003H, 028H, 030H, 006H, 008H, 007H, 007H, 000H, 0FFH, 002H, 018H, 020H, 007H, 018H
        BYTE    020H, 000H, 008H, 007H, 000H, 010H, 006H, 028H, 030H, 003H, 0FFH, 028H, 030H, 007H, 002H, 008H
        BYTE    007H, 000H, 010H, 001H, 008H, 003H, 028H, 030H, 000H, 018H, 020H, 003H, 0FFH, 018H, 020H, 010H
        BYTE    006H, 008H, 003H, 028H, 030H, 007H, 004H, 008H, 018H, 020H, 006H, 0FFH, 002H, 008H, 005H, 010H
        BYTE    003H, 018H, 020H, 003H, 008H, 010H, 007H, 007H, 000H, 001H, 002H, 0FFH, 000H, 008H, 007H, 007H
        BYTE    007H, 004H, 010H, 007H, 0FFH, 007H, 008H, 000H, 008H, 007H, 007H, 008H, 007H, 003H, 0FFH, 008H
        BYTE    038H, 000H, 008H, 038H, 007H, 007H, 003H, 038H, 007H, 005H, 0FFH, 007H, 007H, 003H, 009H, 007H
        BYTE    007H, 001H, 0FFH, 007H, 007H, 007H, 005H, 008H, 007H, 000H, 0FFH, 003H, 010H, 003H, 008H, 007H
        BYTE    007H, 007H, 005H, 0FFH, 007H, 005H, 010H, 007H, 007H, 007H, 000H, 0FFH, 007H, 007H, 000H, 008H
        BYTE    007H, 007H, 000H, 008H, 003H, 0FFH, 007H, 008H, 002H, 028H, 030H, 007H, 005H, 008H, 007H, 002H
        BYTE    0FFH, 005H, 010H, 004H, 018H, 020H, 007H, 002H, 008H, 002H, 028H, 030H, 010H, 006H, 008H, 0FFH
        BYTE    005H, 038H, 010H, 003H, 008H, 002H, 038H, 001H, 038H, 006H, 038H, 000H, 018H, 020H, 001H, 008H
        BYTE    005H, 0FFH, 007H, 001H, 010H, 007H, 007H, 007H, 004H, 0FFH, 007H, 001H, 008H, 007H, 002H, 010H
        BYTE    007H, 007H, 000H, 001H, 023H, 0FFH, 007H, 007H, 007H, 010H, 007H, 006H, 0FFH, 007H, 007H, 008H
        BYTE    001H, 010H, 007H, 004H, 008H, 005H, 0FFH, 001H, 008H, 007H, 007H, 002H, 010H, 007H, 007H, 000H
        BYTE    0FFH, 002H, 008H, 007H, 007H, 005H, 010H, 002H, 009H, 007H, 0FFH, 004H, 008H, 004H, 010H, 007H
        BYTE    007H, 006H, 010H, 003H, 0FFH, 006H, 008H, 004H, 010H, 007H, 007H, 002H, 008H, 005H, 0FFH, 038H
        BYTE    007H, 002H, 038H, 005H, 008H, 010H, 001H, 008H, 006H, 010H, 002H, 038H, 003H, 0FFH, 006H, 010H
        BYTE    005H, 008H, 000H, 008H, 007H, 007H, 005H, 010H, 0FFH, 004H, 008H, 001H, 010H, 000H, 010H, 007H
        BYTE    000H, 008H, 007H, 007H, 002H, 001H, 007H, 0FFH, 007H, 007H, 007H, 002H, 010H, 004H, 010H, 005H
        BYTE    0FFH, 007H, 007H, 007H, 009H, 007H, 005H, 0FFH, 007H, 007H, 007H, 004H, 010H, 007H, 001H, 0FFH
        BYTE    007H, 007H, 007H, 008H, 004H, 011H, 007H, 001H, 002H, 0FFH, 004H, 008H, 006H, 008H, 004H, 008H
        BYTE    007H, 007H, 003H, 0FFH, 007H, 005H, 010H, 001H, 008H, 007H, 010H, 006H, 010H, 004H, 0FFH, 007H
        BYTE    000H, 010H, 001H, 010H, 007H, 007H, 004H, 008H, 003H, 008H, 001H, 006H, 001H, 021H, 0FFH, 007H
        BYTE    003H, 010H, 007H, 007H, 000H, 008H, 007H, 000H, 0FFH, 007H, 004H, 010H, 004H, 008H, 007H, 007H
        BYTE    010H, 002H, 002H, 00AH, 002H, 01DH, 0FFH, 0A7H, 0A7H, 0A1H, 0ABH, 0A7H, 0A7H, 0A1H, 0FFH, 0A7H
        BYTE    0A7H, 0A1H, 0ABH, 0A7H, 0A7H, 0A1H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H
        BYTE    007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H
        BYTE    007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H
        BYTE    0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H
        BYTE    007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H
        BYTE    007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H
        BYTE    0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H
        BYTE    007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H, 007H, 007H, 007H, 007H, 0FFH, 007H
        BYTE    007H, 007H, 007H, 007H, 0FFH
LVTXT    TEXT    "LEVEL "
        BYTE    0
HITXT    TEXT    "HI "
        BYTE    0
TUNE    BYTE    04AH, 006H, 07FH, 006H, 04AH, 003H, 04AH, 003H, 04AH, 006H, 07FH, 006H, 04AH, 006H, 04AH, 006H
        BYTE    07FH, 006H, 04AH, 003H, 04AH, 003H, 04AH, 006H, 07FH, 006H, 04AH, 006H, 025H, 00CH, 025H, 006H
        BYTE    021H, 006H, 01FH, 00CH, 025H, 00CH, 018H, 012H, 01BH, 006H, 01FH, 00CH, 021H, 00CH, 01FH, 00CH
        BYTE    01FH, 006H, 01BH, 006H, 018H, 00CH, 01FH, 00CH, 021H, 012H, 025H, 006H, 027H, 00CH, 031H, 00CH
        BYTE    04AH, 006H, 07FH, 006H, 04AH, 003H, 04AH, 003H, 04AH, 006H, 07FH, 006H, 04AH, 006H, 02FH, 00CH
        BYTE    025H, 00CH, 01FH, 00CH, 017H, 00CH, 018H, 012H, 01BH, 006H, 01FH, 00CH, 021H, 00CH, 025H, 00CH
        BYTE    01FH, 006H, 021H, 006H, 025H, 00CH, 027H, 00CH, 025H, 024H, 07FH, 00CH, 04AH, 006H, 07FH, 006H
        BYTE    04AH, 003H, 04AH, 003H, 04AH, 006H, 07FH, 006H, 04AH, 006H, 04AH, 006H, 07FH, 006H, 04AH, 003H
        BYTE    04AH, 003H, 04AH, 006H, 07FH, 006H, 04AH, 006H, 025H, 00CH, 025H, 006H, 021H, 006H, 01FH, 00CH
        BYTE    025H, 00CH, 018H, 012H, 01BH, 006H, 01FH, 00CH, 021H, 00CH, 01FH, 00CH, 01FH, 006H, 01BH, 006H
        BYTE    018H, 00CH, 01FH, 00CH, 021H, 012H, 025H, 006H, 027H, 00CH, 031H, 00CH, 02FH, 00CH, 025H, 00CH
        BYTE    01FH, 00CH, 017H, 00CH, 018H, 012H, 01BH, 006H, 01FH, 00CH, 021H, 00CH, 025H, 00CH, 01FH, 006H
        BYTE    021H, 006H, 025H, 00CH, 027H, 00CH, 025H, 024H, 07FH, 00CH, 000H
TX10     TEXT    "IRON  TRAIL"
        BYTE    0
TX11     TEXT    "FIGHT YOUR WAY UP THE TRAIL TO THE"
        BYTE    0
TX12     TEXT    "ENEMY FORTRESS AND THROUGH ITS GATE."
        BYTE    0
TX13     TEXT    "ARROWS       MOVE"
        BYTE    0
TX14     TEXT    "SPACE        FIRE, HOLD TO REPEAT"
        BYTE    0
TX15     TEXT    "G            THROW A GRENADE"
        BYTE    0
TX16     TEXT    "A            AUTO FIRE ON/OFF"
        BYTE    0
TX17     TEXT    "M            SOUND ON/OFF"
        BYTE    0
TX18     TEXT    "ESC          QUIT"
        BYTE    0
TX19     TEXT    "YOU FIRE THE WAY YOU FACE. GRENADES"
        BYTE    0
TX20     TEXT    "FLY FORWARD OVER WALLS AND ARE THE"
        BYTE    0
TX21     TEXT    "ONLY WAY TO BLOW UP A BUNKER. PICK UP"
        BYTE    0
TX22     TEXT    "CRATES FOR MORE GRENADES."
        BYTE    0
TX23     TEXT    "SPACE  TO  START"
        BYTE    0
TX24     TEXT    "HIGH"
        BYTE    0
TX25     TEXT    "      MOVE OUT      "
        BYTE    0
TX26     TEXT    " THE FORT IS TAKEN  "
        BYTE    0
TX27     TEXT    "     GAME OVER      "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0CCH, 0DEH, 08CH, 09EH, 0BFH, 0ADH, 0ADH, 09EH
        BYTE    092H, 092H, 092H, 0B2H, 083H, 080H, 080H, 080H, 092H, 092H, 092H, 093H, 0B0H, 080H, 080H, 080H
        BYTE    0CCH, 0CEH, 08CH, 09CH, 0BFH, 08EH, 08CH, 08CH, 08CH, 094H, 092H, 0B3H, 080H, 080H, 080H, 080H
        BYTE    08CH, 08CH, 08CH, 08EH, 080H, 080H, 080H, 080H, 0CCH, 0DEH, 092H, 08CH, 09EH, 0BFH, 0ADH, 0ADH
        BYTE    09EH, 092H, 092H, 0B2H, 083H, 080H, 080H, 080H, 09EH, 092H, 092H, 093H, 0B0H, 080H, 080H, 080H
        BYTE    0CCH, 0DCH, 08CH, 08EH, 0BFH, 09CH, 08CH, 08CH, 08CH, 08AH, 092H, 0B3H, 080H, 080H, 080H, 080H
        BYTE    08CH, 08CH, 08CH, 09CH, 080H, 080H, 080H, 080H, 08CH, 09EH, 00CH, 01EH, 03FH, 02DH, 02DH, 01EH
        BYTE    012H, 012H, 012H, 032H, 003H, 000H, 000H, 000H, 08CH, 08EH, 00CH, 01CH, 03FH, 00EH, 00CH, 00CH
        BYTE    00CH, 014H, 012H, 033H, 000H, 000H, 000H, 000H, 08CH, 09EH, 012H, 00CH, 01EH, 03FH, 02DH, 02DH
        BYTE    01EH, 012H, 012H, 032H, 003H, 000H, 000H, 000H, 08CH, 09CH, 00CH, 00EH, 03FH, 01CH, 00CH, 00CH
        BYTE    00CH, 00AH, 012H, 033H, 000H, 000H, 000H, 000H, 0C0H, 0C0H, 0CCH, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    080H, 080H, 08CH, 08CH, 080H, 080H, 080H, 080H, 080H, 080H, 09CH, 0BEH, 0BEH, 09CH, 080H, 080H
        BYTE    0A4H, 092H, 00CH, 03FH, 00CH, 012H, 0A1H, 080H, 012H, 021H, 080H, 0A1H, 080H, 0A1H, 012H, 000H
        BYTE    0CCH, 0DEH, 08CH, 0BFH, 08CH, 092H, 080H, 080H, 080H, 088H, 080H, 081H, 080H, 0A0H, 080H, 080H
        BYTE    080H, 080H, 094H, 088H, 080H, 080H, 080H, 080H, 087H, 09FH, 0BFH, 09FH, 0BFH, 0BFH, 09FH, 08FH
        BYTE    0A0H, 0BBH, 0BFH, 0BEH, 0BFH, 0BFH, 0BEH, 0BCH, 003H, 001H, 001H, 003H, 000H, 000H, 000H, 000H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 030H, 020H, 020H, 030H, 000H, 000H, 000H, 000H
        BYTE    087H, 0BFH, 09FH, 08FH, 081H, 001H, 003H, 000H, 0B8H, 0BFH, 0BEH, 0BCH, 0A0H, 020H, 030H, 000H
        BYTE    0CEH, 0DFH, 0F9H, 0FCH, 0FFH, 0DEH, 0C0H, 0C0H, 080H, 09BH, 0BFH, 0B3H, 0BFH, 09EH, 080H, 080H
        BYTE    0C0H, 0F6H, 0C9H, 0C0H, 0ECH, 0D3H, 0C0H, 0F6H, 0BFH, 0A1H, 0BFH, 0A1H, 0BFH, 0A1H, 0BFH, 0A1H
        BYTE    00FH, 01FH, 03FH, 03FH, 010H, 016H, 016H, 090H, 03CH, 03EH, 03FH, 03FH, 002H, 01AH, 01AH, 082H
        BYTE    091H, 091H, 09FH, 080H, 080H, 080H, 080H, 080H, 0A2H, 0A2H, 0BEH, 080H, 080H, 080H, 080H, 080H
        BYTE    0CFH, 0DFH, 0F0H, 0E7H, 0E4H, 0FFH, 0FFH, 0FFH, 0FCH, 0FEH, 0C3H, 0F9H, 0C9H, 0FFH, 0FFH, 0FFH
        BYTE    0FFH, 0DFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FFH, 0FEH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0E8H, 0D6H, 0F5H, 0DAH, 0EDH, 0C0H, 0C0H, 0FFH, 0C8H, 0FFH, 0C1H, 0FFH, 0C8H, 0FFH, 0C1H
        BYTE    0BFH, 0AAH, 0AAH, 0AAH, 0BFH, 0AAH, 0AAH, 0AAH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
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

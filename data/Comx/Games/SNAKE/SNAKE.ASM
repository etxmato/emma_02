;=====================================================================
; NP.ASM - SNAKE for the COMX-35 (1802 machine code, A18 syntax)
; Start: CALL(@4500).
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
SNK     EQU     08C00H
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
FCNT    EQU     0AA4EH
FRESH   EQU     0AA23H
VCAP    EQU     0AA24H
DIRECT  EQU     0AA25H
TMPA    EQU     0AA26H
TMPB    EQU     0AA27H
TMPC    EQU     0AA28H
KEY     EQU     0AA29H
PY      EQU     0AA2AH
PX      EQU     0AA2BH
PD      EQU     0AA2CH
PFR     EQU     0AA2DH
PT      EQU     0AA2EH
PPER    EQU     0AA2FH
SPER    EQU     0AA30H
LIVES   EQU     0AA31H
ROUND   EQU     0AA32H
PHASE   EQU     0AA33H
EGGS    EQU     0AA34H
SNLEFT  EQU     0AA36H
EATS    EQU     0AA37H
INV     EQU     0AA38H
DEAD    EQU     0AA39H
SCD     EQU     0AA3AH
SLOT    EQU     0AA3BH
HY      EQU     0AA3CH
HX      EQU     0AA3DH
TY      EQU     0AA3EH
TX      EQU     0AA3FH
NY      EQU     0AA40H
NX      EQU     0AA41H
CD      EQU     0AA42H
VV      EQU     0AA43H
KK      EQU     0AA46H
BEST    EQU     0AA49H
CNT     EQU     0AA4AH
MSGT    EQU     0AA4BH
TOPV    EQU     0AA4CH
RT      EQU     0AA4DH
GO      EQU     0AA4FH
ISRED   EQU     0AA50H
TMP     EQU     0AA51H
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
        SEP     R4
        WORD    CLRSCR
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (527)
        PHI     RE
        LDI     LOW (527)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (1027)
        PHI     RE
        LDI     LOW (1027)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (1283)
        PHI     RE
        LDI     LOW (1283)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (1539)
        PHI     RE
        LDI     LOW (1539)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (1795)
        PHI     RE
        LDI     LOW (1795)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (2051)
        PHI     RE
        LDI     LOW (2051)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (2307)
        PHI     RE
        LDI     LOW (2307)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (2819)
        PHI     RE
        LDI     LOW (2819)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (3075)
        PHI     RE
        LDI     LOW (3075)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (3331)
        PHI     RE
        LDI     LOW (3331)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (3843)
        PHI     RE
        LDI     LOW (3843)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (4355)
        PHI     RE
        LDI     LOW (4355)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (4611)
        PHI     RE
        LDI     LOW (4611)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (5387)
        PHI     RE
        LDI     LOW (5387)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (5901)
        PHI     RE
        LDI     LOW (5901)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (523)
        PHI     RE
        LDI     LOW (523)
        PLO     RE
        LDI     131
        SEP     R1
        LDI     HIGH (540)
        PHI     RE
        LDI     LOW (540)
        PLO     RE
        LDI     155
        SEP     R1
        LDI     HIGH (541)
        PHI     RE
        LDI     LOW (541)
        PLO     RE
        LDI     155
        SEP     R1
        LDI     HIGH (542)
        PHI     RE
        LDI     LOW (542)
        PLO     RE
        LDI     154
        SEP     R1
        LDI     HIGH (3847)
        PHI     RE
        LDI     LOW (3847)
        PLO     RE
        LDI     9
        SEP     R1
        LDI     HIGH (3866)
        PHI     RE
        LDI     LOW (3866)
        PLO     RE
        LDI     227
        SEP     R1
        LDI     HIGH (3867)
        PHI     RE
        LDI     LOW (3867)
        PLO     RE
        LDI     226
        SEP     R1
        LDI     HIGH (3868)
        PHI     RE
        LDI     LOW (3868)
        PLO     RE
        LDI     225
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
NEWRD   LDI     HIGH STACK
        PHI     R2
        LDI     LOW STACK
        PLO     R2
        SEP     R4
        WORD    STARTRD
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
        LDI     30
        SEP     R4
        WORD    SOUND
MAIN
        SEP     R4
        WORD    WAITVB
        SEP     R4
        WORD    VBDRAW
        SEP     R4
        WORD    SNDTICK
        SEP     R4
        WORD    RAND
        SEP     R4
        WORD    GETKEY
        LBZ     MK9
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    MK1
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        LBR     MK9
MK1     GLO     R9
        PLO     R7
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        GLO     R7
        STR     RA
MK9
        LDI     HIGH (PT)
        PHI     RA
        LDI     LOW (PT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MN1
        LDI     HIGH (PPER)
        PHI     RA
        LDI     LOW (PPER)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PT)
        PHI     RA
        LDI     LOW (PT)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    PSTEP
MN1
        SEP     R4
        WORD    SNAKES
        SEP     R4
        WORD    PSTATE
        SEP     R4
        WORD    HUD
        LDI     HIGH (RT)
        PHI     RA
        LDI     LOW (RT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        XRI     14
        LBNZ    HS1
        LDI     HIGH (7188H)
        PHI     RC
        LDI     LOW (7188H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    NOISE
        LBR     HS2
HS1
        LDI     HIGH (RT)
        PHI     RA
        LDI     LOW (RT)
        PLO     RA
        LDN     RA
        LBNZ    HS2
        LDI     HIGH (7188H)
        PHI     RC
        LDI     LOW (7188H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    NOISE
        LDI     HIGH (RT)
        PHI     RA
        LDI     LOW (RT)
        PLO     RA
        LDI     72
        STR     RA
HS2
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDN     RA
        LBNZ    MN1B
        LDI     HIGH (EGGS)
        PHI     RA
        LDI     LOW (EGGS)
        PLO     RA
        LDA     RA
        STR     R2
        LDN     RA
        OR
        LBNZ    MN1B
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    UNFENCE
        LDI     HIGH (SPER)
        PHI     RA
        LDI     LOW (SPER)
        PLO     RA
        LDN     RA
        SMI     4
        LBNF    MN1A
        LDI     HIGH (SPER)
        PHI     RA
        LDI     LOW (SPER)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
MN1A
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     150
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
MN1B
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDN     RA
        LBZ     MN2
        SMI     1
        STR     RA
        LBNZ    MN2
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
MN2
        LDI     HIGH (GO)
        PHI     RA
        LDI     LOW (GO)
        PLO     RA
        LDN     RA
        LBZ     MAIN
        XRI     1
        LBZ     RDCLEAR
        LBR     GAMEOVER
RDCLEAR
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     150
        STR     RA
        SEP     R4
        WORD    QFLUSHW
        SEP     R4
        WORD    FANFARE
        LDI     120
        SEP     R4
        WORD    WAITN
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     NEWRD
GAMEOVER
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     150
        STR     RA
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
FANFARE
        LDI     HIGH (FANT)
        PHI     RB
        LDI     LOW (FANT)
        PLO     RB
FF1     LDA     RB
        LBZ     FFX
        PHI     RC
        LDI     34H
        PLO     RC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     9
        SEP     R4
        WORD    SOUND
        LDI     10
        SEP     R4
        WORD    WAITN
        LBR     FF1
FFX     SEP     R5
STARTRD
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
        LDI     HIGH (MAP)
        PHI     RD
        LDI     LOW (MAP)
        PLO     RD
        LDI     HIGH (40)
        PHI     RE
        LDI     LOW (40)
        PLO     RE
        LDI     0FFH
        SEP     R4
        WORD    FILL
        LDI     HIGH (MAP+40)
        PHI     RD
        LDI     LOW (MAP+40)
        PLO     RD
        LDI     HIGH (920)
        PHI     RE
        LDI     LOW (920)
        PLO     RE
        LDI     1
        SEP     R4
        WORD    FILL
        LDI     1
        PHI     R8
        LDI     0
        PLO     R8
BX1
        GHI     R8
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
        LDI     0FFH
        STR     RD
        GHI     R8
        XRI     23
        LBZ     BX2
        GHI     R8
        XRI     1
        LBZ     BX2
        GLO     R8
        LBZ     BX2
        XRI     39
        LBZ     BX2
        LDI     1
        STR     RD
BX2     INC     R8
        GLO     R8
        XRI     40
        LBNZ    BX1
        LDI     0
        PLO     R8
        GHI     R8
        ADI     1
        PHI     R8
        XRI     24
        LBNZ    BX1
        LDI     HIGH (NESTT)
        PHI     RC
        LDI     LOW (NESTT)
        PLO     RC
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     15
        STR     RA
FN1     LDA     RC
        PHI     R8
        LDA     RC
        PLO     R8
        LDI     HIGH (FENT)
        PHI     RB
        LDI     LOW (FENT)
        PLO     RB
FN2     LDA     RB
        XRI     80H
        LBZ     FN3
        XRI     80H
        STR     R2
        GHI     R8
        ADD
        PHI     RF
        LDA     RB
        STR     R2
        GLO     R8
        ADD
        PLO     RF
        GHI     R8
        STXD
        GLO     R8
        STXD
        GHI     RF
        PHI     R8
        GLO     RF
        PLO     R8
        GHI     R8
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
        LDA     RB
        STR     RD
        IRX
        LDXA
        PLO     R8
        LDX
        PHI     R8
        LBR     FN2
FN3
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    FN1
        LDI     HIGH (SNK)
        PHI     RD
        LDI     LOW (SNK)
        PLO     RD
        LDI     HIGH (1024)
        PHI     RE
        LDI     LOW (1024)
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
        LDI     HIGH (NESTT)
        PHI     RC
        LDI     LOW (NESTT)
        PLO     RC
SN1
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHR
        SHR
        ADI     8CH
        PHI     RB
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        LDI     1
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     0
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     5
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     6
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     7
        ADI     4
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDA     RC
        PHI     R8
        LDA     RC
        PLO     R8
        GLO     RB
        ADI     20H
        PLO     RD
        GHI     RB
        PHI     RD
        GHI     R8
        ADI     0
        STR     RD
        INC     RD
        GLO     R8
        ADI     0
        STR     RD
        INC     RD
        GHI     RD
        STXD
        GLO     RD
        STXD
        GHI     R8
        STXD
        GLO     R8
        STXD
        GHI     R8
        ADI     0
        PHI     R8
        GLO     R8
        ADI     0
        PLO     R8
        GHI     R8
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
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     10H
        STR     RD
        IRX
        LDXA
        PLO     R8
        LDXA
        PHI     R8
        LDXA
        PLO     RD
        LDX
        PHI     RD
        GHI     R8
        ADI     1
        STR     RD
        INC     RD
        GLO     R8
        ADI     0
        STR     RD
        INC     RD
        GHI     RD
        STXD
        GLO     RD
        STXD
        GHI     R8
        STXD
        GLO     R8
        STXD
        GHI     R8
        ADI     1
        PHI     R8
        GLO     R8
        ADI     0
        PLO     R8
        GHI     R8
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
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     10H
        STR     RD
        IRX
        LDXA
        PLO     R8
        LDXA
        PHI     R8
        LDXA
        PLO     RD
        LDX
        PHI     RD
        GHI     R8
        ADI     2
        STR     RD
        INC     RD
        GLO     R8
        ADI     0
        STR     RD
        INC     RD
        GHI     RD
        STXD
        GLO     RD
        STXD
        GHI     R8
        STXD
        GLO     R8
        STXD
        GHI     R8
        ADI     2
        PHI     R8
        GLO     R8
        ADI     0
        PLO     R8
        GHI     R8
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
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     10H
        STR     RD
        IRX
        LDXA
        PLO     R8
        LDXA
        PHI     R8
        LDXA
        PLO     RD
        LDX
        PHI     RD
        GHI     R8
        ADI     2
        STR     RD
        INC     RD
        GLO     R8
        ADI     1
        STR     RD
        INC     RD
        GHI     RD
        STXD
        GLO     RD
        STXD
        GHI     R8
        STXD
        GLO     R8
        STXD
        GHI     R8
        ADI     2
        PHI     R8
        GLO     R8
        ADI     1
        PLO     R8
        GHI     R8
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
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     10H
        STR     RD
        IRX
        LDXA
        PLO     R8
        LDXA
        PHI     R8
        LDXA
        PLO     RD
        LDX
        PHI     RD
        GHI     R8
        ADI     1
        STR     RD
        INC     RD
        GLO     R8
        ADI     1
        STR     RD
        INC     RD
        GHI     RD
        STXD
        GLO     RD
        STXD
        GHI     R8
        STXD
        GLO     R8
        STXD
        GHI     R8
        ADI     1
        PHI     R8
        GLO     R8
        ADI     1
        PLO     R8
        GHI     R8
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
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     10H
        STR     RD
        IRX
        LDXA
        PLO     R8
        LDXA
        PHI     R8
        LDXA
        PLO     RD
        LDX
        PHI     RD
        GHI     R8
        ADI     0
        STR     RD
        INC     RD
        GLO     R8
        ADI     1
        STR     RD
        INC     RD
        GHI     RD
        STXD
        GLO     RD
        STXD
        GHI     R8
        STXD
        GLO     R8
        STXD
        GHI     R8
        ADI     0
        PHI     R8
        GLO     R8
        ADI     1
        PLO     R8
        GHI     R8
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
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     10H
        STR     RD
        IRX
        LDXA
        PLO     R8
        LDXA
        PHI     R8
        LDXA
        PLO     RD
        LDX
        PHI     RD
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     15
        LBNZ    SN1
        LDI     HIGH (5655)
        PHI     R8
        LDI     LOW (5655)
        PLO     R8
        GHI     R8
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
        LDI     0
        STR     RD
        LDI     HIGH (EGGS)
        PHI     RA
        LDI     LOW (EGGS)
        PLO     RA
        LDI     HIGH 497
        STR     RA
        INC     RA
        LDI     LOW 497
        STR     RA
        LDI     HIGH (RT)
        PHI     RA
        LDI     LOW (RT)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (SNLEFT)
        PHI     RA
        LDI     LOW (SNLEFT)
        PLO     RA
        LDI     15
        STR     RA
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (EATS)
        PHI     RA
        LDI     LOW (EATS)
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
        LDI     60
        STR     RA
        LDI     HIGH (GO)
        PHI     RA
        LDI     LOW (GO)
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
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDI     22
        STR     RA
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDI     23
        STR     RA
        LDI     HIGH (PD)
        PHI     RA
        LDI     LOW (PD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PFR)
        PHI     RA
        LDI     LOW (PFR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PT)
        PHI     RA
        LDI     LOW (PT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        SMI     4
        LBNF    SR1
        LDI     0
SR1     ADI     4
        SDI     11
        PLO     R7
        LDI     HIGH (SPER)
        PHI     RA
        LDI     LOW (SPER)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (PPER)
        PHI     RA
        LDI     LOW (PPER)
        PLO     RA
        LDI     7
        STR     RA
        LDI     1
        PHI     R8
SR2     LDI     0
        PLO     R8
SR3
        GHI     R8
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
        XRI     0FFH
        LBNZ    SR3E
        SEP     R4
        WORD    BOXCH
        STXD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        IRX
        LDX
        SEP     R1
        LBR     SR4
SR3E    XRI     0FFH
        PLO     R9
        ANI     0F0H
        XRI     20H
        LBNZ    SR3F
        GLO     R9
        ANI     7
        ADI     LOW FENC
        PLO     RA
        LDI     HIGH FENC
        ADCI    0
        PHI     RA
        LDN     RA
        STXD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        IRX
        LDX
        SEP     R1
        LBR     SR4
SR3F    GLO     R9
        XRI     1
        LBNZ    SR4
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        LDI     9
        SEP     R1
SR4     INC     R8
        GLO     R8
        XRI     40
        LBNZ    SR3
        GHI     R8
        ADI     1
        PHI     R8
        XRI     24
        LBNZ    SR2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDI     0
        STR     RA
SR5
        SEP     R4
        WORD    SDRAW
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     15
        LBNZ    SR5
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PDRAW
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
        SEP     R4
        WORD    VIDON
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     150
        STR     RA
        SEP     R5
UNFENCE LDI     2
        PHI     R8
UF1     LDI     1
        PLO     R8
UF2
        GHI     R8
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
        ANI     0F0H
        XRI     20H
        LBNZ    UF3
        STR     RD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        LDI     32
        SEP     R1
UF3     INC     R8
        GLO     R8
        XRI     39
        LBNZ    UF2
        GHI     R8
        ADI     1
        PHI     R8
        XRI     23
        LBNZ    UF1
        SEP     R5
BOXCH   LDI     0
        PLO     R9
        GHI     R8
        XRI     1
        LBNZ    BC1
        INC     R9
BC1     GHI     R8
        XRI     23
        LBNZ    BC2
        GLO     R9
        ADI     2
        PLO     R9
BC2     GLO     R8
        LBNZ    BC3
        GLO     R9
        ADI     4
        PLO     R9
BC3     GLO     R8
        XRI     39
        LBNZ    BC4
        GLO     R9
        ADI     8
        PLO     R9
BC4     GLO     R9
        ADI     LOW BOXT
        PLO     RA
        LDI     HIGH BOXT
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
SDRAW
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHR
        SHR
        ADI     8CH
        PHI     RB
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        LBZ     SDX
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R9
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     R9
SD1     GHI     R9
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW (SGT+4)
        PLO     RA
        LDI     HIGH SGT
        ADCI    0
        PHI     RA
        LDN     RA
        STXD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        IRX
        LDX
        SEP     R1
        GHI     R9
        SMI     1
        PHI     R9
        DEC     R9
        GLO     R9
        LBNZ    SD1
        SEP     R4
        WORD    STAIL
        SEP     R4
        WORD    SHEAD
SDX     SEP     R5
SHEAD
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADD
        ADI     LOW SGT
        PLO     RA
        LDI     HIGH SGT
        ADCI    0
        PHI     RA
        LDN     RA
        STXD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        IRX
        LDX
        SEP     R1
        SEP     R5
STAIL
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     2
        LBNF    STX
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        SMI     1
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW (SGT+5)
        PLO     RA
        LDI     HIGH SGT
        ADCI    0
        PHI     RA
        LDN     RA
        STXD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        IRX
        LDX
        SEP     R1
STX     SEP     R5
SNAKES  LDI     0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
SS1
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHR
        SHR
        ADI     8CH
        PHI     RB
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBNZ    SS2
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    SS2
        LDI     HIGH (SPER)
        PHI     RA
        LDI     LOW (SPER)
        PLO     RA
        LDN     RA
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    SMOVE
SS2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     15
        LBNZ    SS1
        SEP     R5
VAL     GHI     R8
        LBZ     VLN
        SMI     24
        LBDF    VLN
        GLO     R8
        SMI     40
        LBDF    VLN
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R8
        XOR
        LBNZ    VL1
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R8
        XOR
        LBNZ    VL1
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    VLN
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    VLN
        LDI     2
        SEP     R5
VL1
        GHI     R8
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
        LBZ     VLY
        XRI     1
        LBNZ    VL2
        LDI     HIGH (ISRED)
        PHI     RA
        LDI     LOW (ISRED)
        PLO     RA
        LDN     RA
        SEP     R5
VL2     XRI     1
        PLO     R9
        ANI     0F0H
        XRI     20H
        LBNZ    VL3
        LDI     HIGH (ISRED)
        PHI     RA
        LDI     LOW (ISRED)
        PLO     RA
        LDN     RA
        SEP     R5
VL3     GLO     R9
        STR     R2
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     10H
        XOR
        LBNZ    VLN
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R8
        XOR
        LBNZ    VLN
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R8
        XOR
        LBNZ    VLN
VLY     LDI     1
        SEP     R5
VLN     LDI     0
        SEP     R5
SMOVE
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        LBZ     SM0
        LDI     1
SM0     XRI     1
        PLO     R7
        LDI     HIGH (ISRED)
        PHI     RA
        LDI     LOW (ISRED)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
        PLO     R7
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        PLO     R7
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        ADI     1
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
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
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     0
        ANI     3
        PLO     R9
        LDI     HIGH (KK+0)
        PHI     RA
        LDI     LOW (KK+0)
        PLO     RA
        GLO     R9
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R8
        GLO     R9
        SHL
        ADI     LOW DIRT
        PLO     RA
        LDI     HIGH DIRT
        ADCI    0
        PHI     RA
        LDA     RA
        STR     R2
        GHI     R8
        ADD
        PHI     R8
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        SEP     R4
        WORD    VAL
        PLO     R9
        LDI     HIGH (VV+0)
        PHI     RA
        LDI     LOW (VV+0)
        PLO     RA
        GLO     R9
        STR     RA
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        ANI     3
        PLO     R9
        LDI     HIGH (KK+1)
        PHI     RA
        LDI     LOW (KK+1)
        PLO     RA
        GLO     R9
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R8
        GLO     R9
        SHL
        ADI     LOW DIRT
        PLO     RA
        LDI     HIGH DIRT
        ADCI    0
        PHI     RA
        LDA     RA
        STR     R2
        GHI     R8
        ADD
        PHI     R8
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        SEP     R4
        WORD    VAL
        PLO     R9
        LDI     HIGH (VV+1)
        PHI     RA
        LDI     LOW (VV+1)
        PLO     RA
        GLO     R9
        STR     RA
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     3
        ANI     3
        PLO     R9
        LDI     HIGH (KK+2)
        PHI     RA
        LDI     LOW (KK+2)
        PLO     RA
        GLO     R9
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R8
        GLO     R9
        SHL
        ADI     LOW DIRT
        PLO     RA
        LDI     HIGH DIRT
        ADCI    0
        PHI     RA
        LDA     RA
        STR     R2
        GHI     R8
        ADD
        PHI     R8
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        SEP     R4
        WORD    VAL
        PLO     R9
        LDI     HIGH (VV+2)
        PHI     RA
        LDI     LOW (VV+2)
        PLO     RA
        GLO     R9
        STR     RA
        LDI     HIGH (VV+0)
        PHI     RA
        LDI     LOW (VV+0)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    SMB0
        LDI     0
        LBR     SMGO
SMB0
        LDI     HIGH (VV+1)
        PHI     RA
        LDI     LOW (VV+1)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    SMB1
        LDI     1
        LBR     SMGO
SMB1
        LDI     HIGH (VV+2)
        PHI     RA
        LDI     LOW (VV+2)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    SMB2
        LDI     2
        LBR     SMGO
SMB2
        SEP     R4
        WORD    RAND
        ANI     7FH
        STR     R2
        LDI     HIGH (ISRED)
        PHI     RA
        LDI     LOW (ISRED)
        PLO     RA
        LDN     RA
        LBNZ    SMC9
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     40
        SD
        LBDF    SMC9
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        SD
        PLO     R9
        ANI     80H
        LBZ     SMC1
        GLO     R9
        SDI     0
        PLO     R9
        LDI     0
        LBR     SMC2
SMC1    LDI     2
SMC2    PHI     R9
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        SD
        PLO     RF
        ANI     80H
        LBZ     SMC3
        GLO     RF
        SDI     0
        PLO     RF
        LDI     3
        LBR     SMC4
SMC3    LDI     1
SMC4    PHI     RF
        GLO     RF
        STR     R2
        GLO     R9
        SD
        LBDF    SMC5
        GHI     R9
        LBR     SMC6
SMC5    GHI     RF
SMC6    PLO     R9
        LDI     HIGH (KK+0)
        PHI     RA
        LDI     LOW (KK+0)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R9
        XOR
        LBNZ    SMD0
        LDI     HIGH (VV+0)
        PHI     RA
        LDI     LOW (VV+0)
        PLO     RA
        LDN     RA
        LBZ     SMD0
        LDI     0
        LBR     SMGO
SMD0
        LDI     HIGH (KK+1)
        PHI     RA
        LDI     LOW (KK+1)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R9
        XOR
        LBNZ    SMD1
        LDI     HIGH (VV+1)
        PHI     RA
        LDI     LOW (VV+1)
        PLO     RA
        LDN     RA
        LBZ     SMD1
        LDI     1
        LBR     SMGO
SMD1
        LDI     HIGH (KK+2)
        PHI     RA
        LDI     LOW (KK+2)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R9
        XOR
        LBNZ    SMD2
        LDI     HIGH (VV+2)
        PHI     RA
        LDI     LOW (VV+2)
        PLO     RA
        LDN     RA
        LBZ     SMD2
        LDI     2
        LBR     SMGO
SMD2
SMC9
        LDI     HIGH (VV)
        PHI     RA
        LDI     LOW (VV)
        PLO     RA
        LDN     RA
        LBZ     SME
        SEP     R4
        WORD    RAND
        ANI     3
        LBZ     SME
        LDI     0
        LBR     SMGO
SME
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     SME2
        LDI     HIGH (VV+1)
        PHI     RA
        LDI     LOW (VV+1)
        PLO     RA
        LDN     RA
        LBZ     SMF1
        LDI     1
        LBR     SMGO
SMF1
        LDI     HIGH (VV+2)
        PHI     RA
        LDI     LOW (VV+2)
        PLO     RA
        LDN     RA
        LBZ     SMF2
        LDI     2
        LBR     SMGO
SMF2
        LDI     HIGH (VV+0)
        PHI     RA
        LDI     LOW (VV+0)
        PLO     RA
        LDN     RA
        LBZ     SMF0
        LDI     0
        LBR     SMGO
SMF0
        LBR     SREV
SME2
        LDI     HIGH (VV+2)
        PHI     RA
        LDI     LOW (VV+2)
        PLO     RA
        LDN     RA
        LBZ     SMG2
        LDI     2
        LBR     SMGO
SMG2
        LDI     HIGH (VV+1)
        PHI     RA
        LDI     LOW (VV+1)
        PLO     RA
        LDN     RA
        LBZ     SMG1
        LDI     1
        LBR     SMGO
SMG1
        LDI     HIGH (VV+0)
        PHI     RA
        LDI     LOW (VV+0)
        PLO     RA
        LDN     RA
        LBZ     SMG0
        LDI     0
        LBR     SMGO
SMG0
        LBR     SREV
SMGO    ADI     LOW KK
        PLO     RA
        LDI     HIGH KK
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CD)
        PHI     RA
        LDI     LOW (CD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     HIGH (CD)
        PHI     RA
        LDI     LOW (CD)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW DIRT
        PLO     RA
        LDI     HIGH DIRT
        ADCI    0
        PHI     RA
        LDA     RA
        STR     R2
        GHI     R8
        ADD
        PHI     R8
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R8
        XOR
        LBNZ    SMH1
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R8
        XOR
        LBNZ    SMH1
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     70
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
SMH1
        GHI     R8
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
        XRI     1
        LBNZ    SMH3
        LDI     HIGH (EGGS+1)
        PHI     RA
        LDI     LOW (EGGS+1)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        DEC     RA
        LDN     RA
        SMBI    0
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHR
        SHR
        ADI     8CH
        PHI     RB
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     15
        LBDF    SMH3
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     SMH4
SMH3
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R8
        XOR
        LBNZ    SMH3A
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R8
        XOR
        LBZ     SMH4
SMH3A   GHI     R8
        STXD
        GLO     R8
        STXD
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        PLO     R8
        GHI     R8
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
        LDI     0
        STR     RD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        LDI     32
        SEP     R1
        IRX
        LDXA
        PLO     R8
        LDX
        PHI     R8
SMH4    GHI     R8
        STXD
        GLO     R8
        STXD
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW (SGT+4)
        PLO     RA
        LDI     HIGH SGT
        ADCI    0
        PHI     RA
        LDN     RA
        STXD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        IRX
        LDX
        SEP     R1
        IRX
        LDXA
        PLO     R8
        LDX
        PHI     R8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHR
        SHR
        ADI     8CH
        PHI     RB
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        GHI     R8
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
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     10H
        STR     RD
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        ANI     15
        STR     RA
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (CD)
        PHI     RA
        LDI     LOW (CD)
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
        SEP     R4
        WORD    SHEAD
        SEP     R4
        WORD    STAIL
        SEP     R5
SREV
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     2
        LBNF    SRX
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SHR
        PLO     R9
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     R9
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        ADI     1
        PLO     RF
SRV1    GHI     R9
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     RA
        PLO     RC
        GHI     RA
        PHI     RC
        GLO     RF
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STXD
        LDN     RC
        STR     RA
        IRX
        LDX
        STR     RC
        INC     RA
        INC     RC
        LDN     RA
        STXD
        LDN     RC
        STR     RA
        IRX
        LDX
        STR     RC
        GHI     R9
        SMI     1
        PHI     R9
        INC     RF
        DEC     R9
        GLO     R9
        LBNZ    SRV1
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDA     RA
        PHI     RC
        LDN     RA
        PLO     RC
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDA     RA
        STR     R2
        GHI     RC
        SD
        LBZ     SRV3
        XRI     1
        LBZ     SRV2
        LDI     0
        LBR     SRV4
SRV2    LDI     2
        LBR     SRV4
SRV3    LDN     RA
        STR     R2
        GLO     RC
        SD
        XRI     1
        LBZ     SRV3A
        LDI     3
        LBR     SRV4
SRV3A   LDI     1
SRV4
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    SHEAD
        SEP     R4
        WORD    STAIL
SRX     SEP     R5
PDRAW
        LDI     HIGH (PD)
        PHI     RA
        LDI     LOW (PD)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        LDI     HIGH (PFR)
        PHI     RA
        LDI     LOW (PFR)
        PLO     RA
        LDN     RA
        ANI     1
        ADD
        ADI     LOW MGT
        PLO     RA
        LDI     HIGH MGT
        ADCI    0
        PHI     RA
        LDN     RA
        STXD
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        IRX
        LDX
        SEP     R1
        SEP     R5
PSTEP
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    PSX
        LDI     HIGH (EATS)
        PHI     RA
        LDI     LOW (EATS)
        PLO     RA
        LDN     RA
        LBZ     PS0
        SMI     1
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (PT)
        PHI     RA
        LDI     LOW (PT)
        PLO     RA
        LDI     3
        STR     RA
        LBR     EATONE
PS0
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        LBNZ    PS1
        B2      PS0A
        SEP     R5
PS0A
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
PS1     PLO     R9
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
        XRI     K_UP
        LBZ     PS2
        GLO     R9
        XRI     K_RIGHT
        LBZ     PS3
        GLO     R9
        XRI     K_DOWN
        LBZ     PS4
        GLO     R9
        XRI     K_LEFT
        LBZ     PS5
PSX     SEP     R5
PS2
        LDI     0
        LBR     PS6
PS3
        LDI     1
        LBR     PS6
PS4
        LDI     2
        LBR     PS6
PS5
        LDI     3
        LBR     PS6
PS6
        PLO     R7
        LDI     HIGH (PD)
        PHI     RA
        LDI     LOW (PD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     HIGH (PD)
        PHI     RA
        LDI     LOW (PD)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW DIRT
        PLO     RA
        LDI     HIGH DIRT
        ADCI    0
        PHI     RA
        LDA     RA
        STR     R2
        GHI     R8
        ADD
        PHI     R8
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        GHI     R8
        LBZ     PSD
        SMI     24
        LBDF    PSD
        GLO     R8
        SMI     40
        LBDF    PSD
        GHI     R8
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
        LBZ     PMOVE
        PLO     R9
        ANI     0F0H
        XRI     10H
        LBZ     PS8
        GLO     R9
        ANI     0F0H
        XRI     20H
        LBZ     PS7F
        GLO     R9
        XRI     1
        LBNZ    PSD
        LDI     0
        STR     RD
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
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
        LDI     2
        SEP     R4
        WORD    SOUND
        LDI     HIGH (EGGS+1)
        PHI     RA
        LDI     LOW (EGGS+1)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        DEC     RA
        LDN     RA
        SMBI    0
        STR     RA
        INC     RA
        OR
        LBR     PMOVE
PS7F    LDI     0
        STR     RD
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2C34H)
        PHI     RC
        LDI     LOW (2C34H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LBR     PMOVE
PS8
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDN     RA
        LBZ     PSD
        GHI     R8
        STXD
        GLO     R8
        STXD
        GHI     R8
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
        SMI     10H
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
        SHR
        SHR
        ADI     8CH
        PHI     RB
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        ADI     1
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        IRX
        LDXA
        PLO     R8
        LDX
        PHI     R8
        LDA     RA
        STR     R2
        GHI     R8
        XOR
        LBNZ    PSD
        LDN     RA
        STR     R2
        GLO     R8
        XOR
        LBNZ    PSD
        LDI     2
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R7
        LDI     HIGH (EATS)
        PHI     RA
        LDI     LOW (EATS)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (2034H)
        PHI     RC
        LDI     LOW (2034H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LBR     EATONE
PSD
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PDRAW
        SEP     R5
PMOVE   GHI     R8
        STXD
        GLO     R8
        STXD
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        PLO     R8
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        LDI     32
        SEP     R1
        IRX
        LDXA
        PLO     R8
        LDX
        PHI     R8
        GHI     R8
        PLO     R7
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        PLO     R7
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (PFR)
        PHI     RA
        LDI     LOW (PFR)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    PDRAW
        SEP     R5
EATONE
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHR
        SHR
        ADI     8CH
        PHI     RB
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        ADI     1
        ANI     15
        SHL
        ADI     20H
        STR     R2
        GLO     RB
        ADD
        PLO     RA
        GHI     RB
        PHI     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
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
        LDI     0
        STR     RD
        SEP     R4
        WORD    PMOVE
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHR
        SHR
        ADI     8CH
        PHI     RB
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     EO1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2834H)
        PHI     RC
        LDI     LOW (2834H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        SEP     R5
EO1
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (EATS)
        PHI     RA
        LDI     LOW (EATS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     2
        SEP     R4
        WORD    ADDSC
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
        LDI     HIGH (SNLEFT)
        PHI     RA
        LDI     LOW (SNLEFT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    EOX
        LDI     HIGH (GO)
        PHI     RA
        LDI     LOW (GO)
        PLO     RA
        LDI     1
        STR     RA
EOX     SEP     R5
PSTATE
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBZ     PT3
        SMI     1
        STR     RA
        SMI     1
        LBNZ    PTX
        LDI     HIGH (5655)
        PHI     R8
        LDI     LOW (5655)
        PLO     R8
        GHI     R8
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
        LBZ     PT1
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R5
PT1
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
        LBNZ    PT2
        LDI     HIGH (GO)
        PHI     RA
        LDI     LOW (GO)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R5
PT2
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDI     22
        STR     RA
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDI     23
        STR     RA
        LDI     HIGH (PD)
        PHI     RA
        LDI     LOW (PD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     90
        STR     RA
        LDI     HIGH (EATS)
        PHI     RA
        LDI     LOW (EATS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (5655)
        PHI     R8
        LDI     LOW (5655)
        PLO     R8
        SEP     R4
        WORD    PDRAW
        SEP     R5
PT3
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBZ     PTX
        SMI     1
        STR     RA
        ANI     7
        LBNZ    PTX
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        ANI     8
        LBZ     PT4
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     0
        PHI     R7
        LDI     32
        SEP     R1
        SEP     R5
PT4
        SEP     R4
        WORD    PDRAW
PTX     SEP     R5
HUD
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
        LDI     131
        LBR     HU4
HU3     LDI     20H
HU4     SEP     R1
        DEC     R9
        INC     RE
        GLO     RE
        XRI     10
        LBNZ    HU2
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (30)
        PHI     RE
        LDI     LOW (30)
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
HU5     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     39
        LBNZ    HU5
HUX     SEP     R5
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
DIRT    BYTE    0FFH, 000H, 000H, 001H, 001H, 000H, 000H, 0FFH
NESTT   BYTE    00BH, 013H, 003H, 003H, 003H, 00BH, 003H, 013H, 003H, 01BH, 003H, 023H, 00BH, 003H, 00BH, 00BH
        BYTE    00BH, 01BH, 00BH, 023H, 013H, 003H, 013H, 00BH, 013H, 013H, 013H, 01BH, 013H, 023H
SGT     BYTE    097H, 098H, 099H, 09AH, 09BH, 09CH, 000H, 000H, 01DH, 01EH, 01FH, 05BH, 05CH, 05DH, 000H, 000H
        BYTE    0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H, 000H, 000H, 0E4H, 0E5H, 0E6H, 0E7H, 0E8H, 0E9H, 000H, 000H
        BYTE    06AH, 06BH, 06CH, 06DH, 06EH, 06FH, 000H, 000H, 01DH, 01EH, 01FH, 05BH, 05CH, 05DH, 000H, 000H
        BYTE    0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H, 000H, 000H, 0E4H, 0E5H, 0E6H, 0E7H, 0E8H, 0E9H, 000H, 000H
        BYTE    06AH, 06BH, 06CH, 06DH, 06EH, 06FH, 000H, 000H, 01DH, 01EH, 01FH, 05BH, 05CH, 05DH, 000H, 000H
        BYTE    0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H, 000H, 000H, 0E4H, 0E5H, 0E6H, 0E7H, 0E8H, 0E9H, 000H, 000H
        BYTE    06AH, 06BH, 06CH, 06DH, 06EH, 06FH, 000H, 000H, 01DH, 01EH, 01FH, 05BH, 05CH, 05DH, 000H, 000H
        BYTE    0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H, 000H, 000H
MGT     BYTE    081H, 082H, 083H, 084H, 085H, 086H, 087H, 088H
BOXT    BYTE    000H, 090H, 090H, 000H, 091H, 092H, 094H, 000H, 091H, 093H, 095H, 000H, 000H, 000H, 000H, 000H
FENT    BYTE    0FFH, 0FFH, 022H, 0FFH, 000H, 020H, 0FFH, 001H, 020H, 0FFH, 002H, 023H, 000H, 0FFH, 021H, 000H
        BYTE    002H, 021H, 001H, 0FFH, 021H, 001H, 002H, 021H, 002H, 0FFH, 021H, 002H, 002H, 021H, 003H, 0FFH
        BYTE    024H, 003H, 000H, 020H, 003H, 001H, 020H, 003H, 002H, 025H, 080H
FENC    BYTE    08AH, 08BH, 08CH, 08DH, 08EH, 08FH, 000H, 000H
FANT    BYTE    02AH, 022H, 01CH, 015H, 01CH, 015H, 010H, 000H
TUNE    BYTE    031H, 00AH, 02CH, 005H, 029H, 005H, 023H, 00AH, 021H, 00FH, 023H, 005H, 029H, 005H, 02CH, 005H
        BYTE    031H, 014H, 07FH, 00AH, 021H, 00AH, 01FH, 005H, 021H, 005H, 023H, 00AH, 029H, 00AH, 02CH, 005H
        BYTE    029H, 005H, 02CH, 005H, 034H, 005H, 031H, 014H, 07FH, 014H, 000H
TX1      TEXT    "S N A K E"
        BYTE    0
TX2      TEXT    "YOUR MONGOOSE IS IN A PIT OF EGGS."
        BYTE    0
TX3      TEXT    "EAT THEM ALL.  THE SNAKES LIE COILED"
        BYTE    0
TX4      TEXT    "IN PENS AMONG THE EGGS, BUT THE"
        BYTE    0
TX5      TEXT    "RED SNAKE EATS EGGS TOO AND SETS THE"
        BYTE    0
TX6      TEXT    "OTHERS FREE.  MEET A SNAKE HEAD ON"
        BYTE    0
TX7      TEXT    "AND IT EATS YOU."
        BYTE    0
TX8      TEXT    "WHEN THE EGGS ARE GONE IT IS YOUR"
        BYTE    0
TX9      TEXT    "TURN: CATCH A SNAKE BY THE TAIL AND"
        BYTE    0
TX10     TEXT    "EAT IT ALL THE WAY TO THE HEAD."
        BYTE    0
TX11     TEXT    "EGG  10      SNAKE  200"
        BYTE    0
TX12     TEXT    "ARROWS  MOVE     M  SOUND ON/OFF"
        BYTE    0
TX13     TEXT    "ESC     QUIT"
        BYTE    0
TX14     TEXT    "SPACE  TO  START"
        BYTE    0
TX15     TEXT    "HIGH"
        BYTE    0
TX16     TEXT    " EAT THE SNAKES "
        BYTE    0
TX17     TEXT    "                "
        BYTE    0
TX18     TEXT    "  PIT CLEARED   "
        BYTE    0
TX19     TEXT    "   GAME  OVER   "
        BYTE    0
TX20     TEXT    "  EAT THE EGGS  "
        BYTE    0
TX21     TEXT    "HI"
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 08CH, 09EH, 092H, 09EH, 0BFH, 09EH, 092H, 088H
        BYTE    08CH, 09EH, 092H, 09EH, 0BFH, 09EH, 092H, 084H, 080H, 0B2H, 09FH, 0BFH, 09BH, 0B2H, 080H, 080H
        BYTE    080H, 094H, 09FH, 0BFH, 09BH, 094H, 080H, 080H, 088H, 092H, 09EH, 0BFH, 09EH, 092H, 09EH, 08CH
        BYTE    084H, 092H, 09EH, 0BFH, 09EH, 092H, 09EH, 08CH, 080H, 093H, 0BEH, 0BFH, 0B6H, 093H, 080H, 080H
        BYTE    080H, 08AH, 0BEH, 0BFH, 0B6H, 08AH, 080H, 080H, 080H, 08CH, 09EH, 09EH, 09EH, 08CH, 080H, 080H
        BYTE    080H, 080H, 080H, 0BFH, 080H, 080H, 080H, 080H, 088H, 088H, 088H, 088H, 088H, 088H, 088H, 088H
        BYTE    080H, 080H, 080H, 08FH, 088H, 088H, 088H, 088H, 080H, 080H, 080H, 0B8H, 088H, 088H, 088H, 088H
        BYTE    088H, 088H, 088H, 08FH, 080H, 080H, 080H, 080H, 088H, 088H, 088H, 0B8H, 080H, 080H, 080H, 080H
        BYTE    0C0H, 0C0H, 0FFH, 0C0H, 0FFH, 0C0H, 0C0H, 0C0H, 0D4H, 0D4H, 0D4H, 0D4H, 0D4H, 0D4H, 0D4H, 0D4H
        BYTE    0C0H, 0C0H, 0DFH, 0D0H, 0D7H, 0D4H, 0D4H, 0D4H, 0C0H, 0C0H, 0FCH, 0C4H, 0F4H, 0D4H, 0D4H, 0D4H
        BYTE    0D4H, 0D4H, 0D7H, 0D0H, 0DFH, 0C0H, 0C0H, 0C0H, 0D4H, 0D4H, 0F4H, 0C4H, 0FCH, 0C0H, 0C0H, 0C0H
        BYTE    0A1H, 092H, 08CH, 092H, 0A1H, 080H, 080H, 080H, 00CH, 01EH, 02DH, 03FH, 01EH, 01EH, 01EH, 01EH
        BYTE    000H, 03EH, 03BH, 03FH, 03FH, 03BH, 03EH, 000H, 01EH, 01EH, 01EH, 01EH, 03FH, 02DH, 01EH, 00CH
        BYTE    000H, 01FH, 037H, 03FH, 03FH, 037H, 01FH, 000H, 000H, 01EH, 03FH, 03FH, 03FH, 03FH, 01EH, 000H
        BYTE    000H, 00CH, 01EH, 01EH, 00CH, 000H, 000H, 000H, 0CCH, 0DEH, 0EDH, 0FFH, 0DEH, 0DEH, 0DEH, 0DEH
        BYTE    0C0H, 0FEH, 0FBH, 0FFH, 0FFH, 0FBH, 0FEH, 0C0H, 0DEH, 0DEH, 0DEH, 0DEH, 0FFH, 0EDH, 0DEH, 0CCH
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 0C0H, 0DFH, 0F7H, 0FFH, 0FFH, 0F7H, 0DFH, 0C0H
        BYTE    0C0H, 0DEH, 0FFH, 0FFH, 0FFH, 0FFH, 0DEH, 0C0H, 0C0H, 0CCH, 0DEH, 0DEH, 0CCH, 0C0H, 0C0H, 0C0H
        BYTE    04CH, 05EH, 06DH, 07FH, 05EH, 05EH, 05EH, 05EH, 040H, 07EH, 07BH, 07FH, 07FH, 07BH, 07EH, 040H
        BYTE    05EH, 05EH, 05EH, 05EH, 07FH, 06DH, 05EH, 04CH, 040H, 05FH, 077H, 07FH, 07FH, 077H, 05FH, 040H
        BYTE    040H, 05EH, 07FH, 07FH, 07FH, 07FH, 05EH, 040H, 040H, 04CH, 05EH, 05EH, 04CH, 040H, 040H, 040H
        BYTE    0CCH, 0DEH, 0EDH, 0FFH, 0DEH, 0DEH, 0DEH, 0DEH, 0C0H, 0FEH, 0FBH, 0FFH, 0FFH, 0FBH, 0FEH, 0C0H
        BYTE    0DEH, 0DEH, 0DEH, 0DEH, 0FFH, 0EDH, 0DEH, 0CCH, 0C0H, 0DFH, 0F7H, 0FFH, 0FFH, 0F7H, 0DFH, 0C0H
        BYTE    0C0H, 0DEH, 0FFH, 0FFH, 0FFH, 0FFH, 0DEH, 0C0H, 0C0H, 0CCH, 0DEH, 0DEH, 0CCH, 0C0H, 0C0H, 0C0H
        BYTE    04CH, 05EH, 06DH, 07FH, 05EH, 05EH, 05EH, 05EH, 040H, 07EH, 07BH, 07FH, 07FH, 07BH, 07EH, 040H
        BYTE    05EH, 05EH, 05EH, 05EH, 07FH, 06DH, 05EH, 04CH, 040H, 05FH, 077H, 07FH, 07FH, 077H, 05FH, 040H
        BYTE    040H, 05EH, 07FH, 07FH, 07FH, 07FH, 05EH, 040H, 040H, 04CH, 05EH, 05EH, 04CH, 040H, 040H, 040H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        END

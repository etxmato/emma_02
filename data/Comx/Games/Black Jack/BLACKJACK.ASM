;=====================================================================
; BJ.ASM - BLACKJACK for the COMX-35 (1802 machine code, A18 syntax)
; The classic card game; all code, graphics and sound new.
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
FRESH   EQU     0AA12H
VCAP    EQU     0AA13H
DIRECT  EQU     0AA14H
TMPA    EQU     0AA15H
TMPB    EQU     0AA16H
TMPC    EQU     0AA17H
TMPD    EQU     0AA18H
TMPE    EQU     0AA19H
MONEY   EQU     0AA1AH
BEST    EQU     0AA1CH
BET     EQU     0AA1EH
LASTBET EQU     0AA20H
CVAL    EQU     0AA22H
CSUIT   EQU     0AA23H
CCOL    EQU     0AA24H
CROW    EQU     0AA25H
NDIG    EQU     0AA26H
KEY     EQU     0AA27H
DECKP   EQU     0AA28H
PN      EQU     0AA29H
DN      EQU     0AA2AH
PTOT    EQU     0AA2BH
DTOT    EQU     0AA2CH
SOFT    EQU     0AA2DH
HN      EQU     0AA2EH
OUTC    EQU     0AA2FH
DBL     EQU     0AA30H
PH      EQU     0AA31H
DH      EQU     0AA3DH
DECK    EQU     0AA49H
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
        LDI     3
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
QP2     LDI     HIGH DIRECT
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
FRAME
        SEP     R4
        WORD    WAITVB
        SEP     R4
        WORD    VBDRAW
        SEP     R4
        WORD    SNDTICK
        SEP     R4
        WORD    RAND
        SEP     R5
WAITF   PLO     RF
WF1     GLO     RF
        STXD
        SEP     R4
        WORD    FRAME
        IRX
        LDX
        PLO     RF
        DEC     RF
        GLO     RF
        LBNZ    WF1
        SEP     R5
TOGSND
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1244H)
        PHI     RC
        LDI     LOW (1244H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        SEP     R5
ROOM
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDN     RA
        LBNZ    RMX
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDN     RA
        SMI     140
        LBNF    RMX
        SEP     R4
        WORD    FRAME
        LBR     ROOM
RMX     SEP     R5
FELTROW PHI     RE
        LDI     0
        PLO     RE
        SEP     R4
        WORD    ROOM
FR1     LDI     1
        SEP     R1
        INC     RE
        GLO     RE
        XRI     40
        LBNZ    FR1
        SEP     R5
FELTALL
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDI     0
        STR     RA
FA1
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    FELTROW
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     24
        LBNZ    FA1
        SEP     R5
MCLR
        LDI     HIGH (MSGB)
        PHI     RA
        LDI     LOW (MSGB)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
MPTR
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        ADI     LOW MSGB
        PLO     RD
        LDI     HIGH MSGB
        ADCI    0
        PHI     RD
        SEP     R5
MCH     PLO     RF
        SEP     R4
        WORD    MPTR
        GLO     RF
        STR     RD
        INC     RD
        LDI     0
        STR     RD
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R5
MADD    LDA     RB
        LBZ     MAX
        SEP     R4
        WORD    MCH
        LBR     MADD
MAX     SEP     R5
MSHOW   STXD
        SEP     R4
        WORD    FELTROW
        IRX
        LDX
        PHI     RE
        LDI     HIGH (MSGB)
        PHI     RB
        LDI     LOW (MSGB)
        PLO     RB
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        SDI     40
        SHR
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
PRNUM
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDI     5
        STR     RA
        LDI     HIGH (POW10)
        PHI     RB
        LDI     LOW (POW10)
        PLO     RB
PN1     LDA     RB
        PHI     RD
        LDA     RB
        PLO     RD
        LDI     0
        PLO     R9
PN2     GLO     RD
        STR     R2
        GLO     R8
        SM
        PLO     RF
        GHI     RD
        STR     R2
        GHI     R8
        SMB
        LBNF    PN3
        PHI     R8
        GLO     RF
        PLO     R8
        INC     R9
        LBR     PN2
PN3     GLO     R9
        LBNZ    PN4
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        LBNZ    PN4
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    PN5
PN4
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     1
        STR     RA
        GLO     R9
        ADI     0B0H
        SEP     R4
        WORD    MCH
PN5
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PN1
        SEP     R5
DRAWCARD
        SEP     R4
        WORD    ROOM
        LDI     HIGH (CARDT)
        PHI     RB
        LDI     LOW (CARDT)
        PLO     RB
        LDI     HIGH (CROW)
        PHI     RA
        LDI     LOW (CROW)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     8
        PLO     R8
DC1     LDI     6
        PHI     R8
DC2     LDA     RB
        PLO     R9
        SMI     0F0H
        LBNF    DCLIT
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDN     RA
        LBNZ    DC3
        LDI     138
        LBR     DCPUT
DC3     GLO     R9
        XRI     0F8H
        LBNZ    DC4
        LDI     20H
        LBR     DCPUT
DC4     GLO     R9
        SMI     0F4H
        LBNF    DC5
        STR     R2
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADD
        PLO     R9
        GLO     R9
        ADI     LOW SUITCH
        PLO     RA
        LDI     HIGH SUITCH
        ADCI    0
        PHI     RA
        LDN     RA
        LBR     DCPUT
DC5     GLO     R9
        ANI     3
        PLO     R9
        LDI     0
        PHI     R9
DC6     GLO     R9
        LBZ     DC7
        DEC     R9
        GHI     R9
        ADI     30
        PHI     R9
        LBR     DC6
DC7
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        LDN     RA
        ANI     2
        LBZ     DC8
        GHI     R9
        ADI     15
        PHI     R9
DC8
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R9
        ADD
        PLO     R9
        GLO     R9
        ADI     LOW RKT
        PLO     RA
        LDI     HIGH RKT
        ADCI    0
        PHI     RA
        LDN     RA
        LBR     DCPUT
DCLIT   GLO     R9
DCPUT   SEP     R1
        INC     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    DC2
        GLO     RE
        SMI     6
        PLO     RE
        GHI     RE
        ADI     1
        PHI     RE
        DEC     R8
        GLO     R8
        LBNZ    DC1
        SEP     R5
TWODIG  PLO     R8
        LDI     0
        PHI     R8
TD1     GLO     R8
        SMI     10
        LBNF    TDX
        PLO     R8
        GHI     R8
        ADI     1
        PHI     R8
        LBR     TD1
TDX     SEP     R5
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
        LDI     HIGH (100)
        PHI     R8
        LDI     LOW (100)
        PLO     R8
        LDI     HIGH (BEST)
        PHI     RA
        LDI     LOW (BEST)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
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
        SEP     R4
        WORD    FELTALL
        LDI     HIGH (10)
        PHI     RE
        LDI     LOW (10)
        PLO     RE
        LDI     228
        SEP     R1
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     230
        SEP     R1
        LDI     HIGH (27)
        PHI     RE
        LDI     LOW (27)
        PLO     RE
        LDI     229
        SEP     R1
        LDI     HIGH (29)
        PHI     RE
        LDI     LOW (29)
        PLO     RE
        LDI     231
        SEP     R1
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (14)
        PHI     RE
        LDI     LOW (14)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (CROW)
        PHI     RA
        LDI     LOW (CROW)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        LDI     14
        STR     RA
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDI     14
        STR     RA
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R4
        WORD    DRAWCARD
        LDI     HIGH (CROW)
        PHI     RA
        LDI     LOW (CROW)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDI     13
        STR     RA
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWCARD
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (2820)
        PHI     RE
        LDI     LOW (2820)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (3072)
        PHI     RE
        LDI     LOW (3072)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (3328)
        PHI     RE
        LDI     LOW (3328)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (3592)
        PHI     RE
        LDI     LOW (3592)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (4103)
        PHI     RE
        LDI     LOW (4103)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (4622)
        PHI     RE
        LDI     LOW (4622)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (5131)
        PHI     RE
        LDI     LOW (5131)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (4877)
        PHI     RE
        LDI     LOW (4877)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWSND
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (BEST)
        PHI     RA
        LDI     LOW (BEST)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PRNUM
        LDI     22
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    VIDON
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
TT1
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     TT1
        PLO     R9
        GLO     R9
        XRI     129
        LBZ     EXIT
        GLO     R9
        XRI     32
        LBZ     NEWGAME
        GLO     R9
        XRI     95
        LBZ     NEWGAME
        GLO     R9
        XRI     128
        LBZ     NEWGAME
        GLO     R9
        XRI     77
        LBZ     TT2
        LBR     TT1
TT2
        SEP     R4
        WORD    TOGSND
        SEP     R4
        WORD    SHOWSND
        LBR     TT1
SHOWSND
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    SS1
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (4886)
        PHI     RE
        LDI     LOW (4886)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
SS1
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (4886)
        PHI     RE
        LDI     LOW (4886)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
GSND
        SEP     R4
        WORD    TOGSND
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    GS1
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     23
        SEP     R4
        WORD    MSHOW
        SEP     R5
GS1
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     23
        SEP     R4
        WORD    MSHOW
        SEP     R5
SHUFFLE
        LDI     HIGH (DECK)
        PHI     RB
        LDI     LOW (DECK)
        PLO     RB
        LDI     0
        PLO     R8
SF1     LDI     2
        PHI     R8
SF2     GLO     R8
        SHL
        SHL
        SHL
        SHL
        STR     R2
        GHI     R8
        OR
        STR     RB
        INC     RB
        GHI     R8
        ADI     1
        PHI     R8
        XRI     15
        LBNZ    SF2
        INC     R8
        GLO     R8
        XRI     4
        LBNZ    SF1
        LDI     51
        PLO     R9
SF3
        SEP     R4
        WORD    RAND
        ANI     3FH
        STR     R2
        GLO     R9
        SM
        LBNF    SF3
        LDN     R2
        ADI     LOW DECK
        PLO     RC
        LDI     HIGH DECK
        ADCI    0
        PHI     RC
        GLO     R9
        ADI     LOW DECK
        PLO     RD
        LDI     HIGH DECK
        ADCI    0
        PHI     RD
        LDN     RC
        PLO     RF
        LDN     RD
        STR     RC
        GLO     RF
        STR     RD
        DEC     R9
        GLO     R9
        LBNZ    SF3
        LDI     HIGH (DECKP)
        PHI     RA
        LDI     LOW (DECKP)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
DRAWC
        LDI     HIGH (DECKP)
        PHI     RA
        LDI     LOW (DECKP)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     1
        ADI     LOW DECK
        PLO     RC
        LDI     HIGH DECK
        ADCI    0
        PHI     RC
        LDN     RC
        SEP     R5
SHOWC   PLO     R9
        SHL
        SHL
        ADI     2
        PLO     R7
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDN     RA
        LBZ     SW1
        LDI     HIGH (CROW)
        PHI     RA
        LDI     LOW (CROW)
        PLO     RA
        LDI     2
        STR     RA
        GLO     R9
        GLO     R9
        ADI     LOW DH
        PLO     RA
        LDI     HIGH DH
        ADCI    0
        PHI     RA
        LBR     SW2
SW1
        LDI     HIGH (CROW)
        PHI     RA
        LDI     LOW (CROW)
        PLO     RA
        LDI     12
        STR     RA
        GLO     R9
        GLO     R9
        ADI     LOW PH
        PLO     RA
        LDI     HIGH PH
        ADCI    0
        PHI     RA
SW2     LDN     RA
        PLO     R8
        ANI     0FH
        PLO     R7
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        SHR
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDN     RA
        LBZ     SW3
        GLO     R9
        XRI     1
        LBNZ    SW3
        LDI     HIGH (OUTC)
        PHI     RA
        LDI     LOW (OUTC)
        PLO     RA
        LDN     RA
        LBNZ    SW3
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDI     0
        STR     RA
SW3
        SEP     R4
        WORD    DRAWCARD
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2003H)
        PHI     RC
        LDI     LOW (2003H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        LDI     14
        SEP     R4
        WORD    WAITF
        SEP     R5
HIT
        SEP     R4
        WORD    DRAWC
        PLO     R8
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDN     RA
        LBZ     HT1
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW DH
        PLO     RA
        LDI     HIGH DH
        ADCI    0
        PHI     RA
        GLO     R8
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     HT2
HT1
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW PH
        PLO     RA
        LDI     HIGH PH
        ADCI    0
        PHI     RA
        GLO     R8
        STR     RA
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
HT2     SMI     1
        SEP     R4
        WORD    SHOWC
        SEP     R5
TOTAL
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDN     RA
        LBZ     TO1
        LDI     HIGH (DH)
        PHI     RB
        LDI     LOW (DH)
        PLO     RB
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        LBR     TO2
TO1
        LDI     HIGH (PH)
        PHI     RB
        LDI     LOW (PH)
        PLO     RB
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDN     RA
TO2     PLO     R9
        LDI     0
        PLO     R8
        PHI     R8
TO3     GLO     R9
        LBZ     TO6
        LDA     RB
        ANI     0FH
        PLO     RF
        XRI     14
        LBNZ    TO4
        GHI     R8
        ADI     1
        PHI     R8
        LDI     11
        LBR     TO5
TO4     GLO     RF
        SMI     11
        LBNF    TO4A
        LDI     10
        LBR     TO5
TO4A    GLO     RF
TO5     STR     R2
        GLO     R8
        ADD
        PLO     R8
        DEC     R9
        LBR     TO3
TO6     GLO     R8
        SMI     22
        LBNF    TO7
        GHI     R8
        LBZ     TO7
        SMI     1
        PHI     R8
        GLO     R8
        SMI     10
        PLO     R8
        LBR     TO6
TO7     GLO     R8
        SEP     R5
SHOWTOT
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    TOTAL
        PLO     R7
        LDI     HIGH (PTOT)
        PHI     RA
        LDI     LOW (PTOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    TOTAL
        PLO     R7
        LDI     HIGH (DTOT)
        PHI     RA
        LDI     LOW (DTOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (2818)
        PHI     RE
        LDI     LOW (2818)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (PTOT)
        PHI     RA
        LDI     LOW (PTOT)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TWODIG
        LDI     HIGH (2822)
        PHI     RE
        LDI     LOW (2822)
        PLO     RE
        SEP     R4
        WORD    PR2
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (258)
        PHI     RE
        LDI     LOW (258)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (OUTC)
        PHI     RA
        LDI     LOW (OUTC)
        PLO     RA
        LDN     RA
        LBZ     STX
        LDI     HIGH (DTOT)
        PHI     RA
        LDI     LOW (DTOT)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TWODIG
        LDI     HIGH (265)
        PHI     RE
        LDI     LOW (265)
        PLO     RE
        SEP     R4
        WORD    PR2
STX     SEP     R5
PR2     GHI     R8
        LBZ     PR2A
        ADI     0B0H
        SEP     R1
PR2A    INC     RE
        GLO     R8
        ADI     0B0H
        SEP     R1
        SEP     R5
ADDMON
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     R8
        STR     R2
        GLO     RD
        ADD
        PLO     RD
        GHI     R8
        STR     R2
        GHI     RD
        ADC
        PHI     RD
        LBDF    AM1
        GLO     RD
        SMI     LOW 65000
        GHI     RD
        SMBI    HIGH 65000
        LBNF    AM2
AM1
        LDI     HIGH (65000)
        PHI     RD
        LDI     LOW (65000)
        PLO     RD
AM2
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (BEST)
        PHI     RA
        LDI     LOW (BEST)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        STR     R2
        GLO     R8
        SM
        GHI     RD
        STR     R2
        GHI     R8
        SMB
        LBNF    AM3
        LDI     HIGH (BEST)
        PHI     RA
        LDI     LOW (BEST)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
AM3     SEP     R5
SUBMON
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     R8
        STR     R2
        GLO     RD
        SM
        PLO     RD
        GHI     R8
        STR     R2
        GHI     RD
        SMB
        PHI     RD
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        SEP     R5
NEWGAME
        LDI     HIGH (100)
        PHI     R8
        LDI     LOW (100)
        PLO     R8
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (10)
        PHI     R8
        LDI     LOW (10)
        PLO     R8
        LDI     HIGH (LASTBET)
        PHI     RA
        LDI     LOW (LASTBET)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        SEP     R4
        WORD    SHUFFLE
HAND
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
        SEP     R4
        WORD    FELTALL
        LDI     HIGH (10)
        PHI     RE
        LDI     LOW (10)
        PLO     RE
        LDI     228
        SEP     R1
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     230
        SEP     R1
        LDI     HIGH (27)
        PHI     RE
        LDI     LOW (27)
        PLO     RE
        LDI     229
        SEP     R1
        LDI     HIGH (29)
        PHI     RE
        LDI     LOW (29)
        PLO     RE
        LDI     231
        SEP     R1
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (14)
        PHI     RE
        LDI     LOW (14)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (5888)
        PHI     RE
        LDI     LOW (5888)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
        LDI     HIGH (DECKP)
        PHI     RA
        LDI     LOW (DECKP)
        PLO     RA
        LDN     RA
        SMI     36
        LBNF    HA1
        SEP     R4
        WORD    SHUFFLE
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (0288H)
        PHI     RC
        LDI     LOW (0288H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    NOISE
        LDI     40
        SEP     R4
        WORD    WAITF
HA1
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PRNUM
        LDI     20
        SEP     R4
        WORD    MSHOW
BET0
        LDI     HIGH (NDIG)
        PHI     RA
        LDI     LOW (NDIG)
        PLO     RA
        LDI     0
        STR     RA
BET1
        SEP     R4
        WORD    SHOWBET
BET2
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     BET2
        PLO     R9
        GLO     R9
        XRI     129
        LBZ     TITLE
        GLO     R9
        XRI     128
        LBZ     BETOK
        GLO     R9
        XRI     132
        LBZ     BETDEL
        GLO     R9
        XRI     127
        LBZ     BETDEL
        GLO     R9
        XRI     77
        LBZ     BETM
        LBR     BET3
BETM
        SEP     R4
        WORD    GSND
        LBR     BET2
BETDEL
        LDI     HIGH (NDIG)
        PHI     RA
        LDI     LOW (NDIG)
        PLO     RA
        LDN     RA
        LBZ     BET2
        SMI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (4002H)
        PHI     RC
        LDI     LOW (4002H)
        PLO     RC
        LDI     1
        SEP     R4
        WORD    SOUND
        LBR     BET1
BET3    GLO     R9
        SMI     30H
        LBNF    BET2
        SMI     10
        LBDF    BET2
        LDI     HIGH (NDIG)
        PHI     RA
        LDI     LOW (NDIG)
        PLO     RA
        LDN     RA
        XRI     5
        LBZ     BET2
        LDI     HIGH (NDIG)
        PHI     RA
        LDI     LOW (NDIG)
        PLO     RA
        LDN     RA
        ADI     LOW DIG
        PLO     RB
        LDI     HIGH DIG
        ADCI    0
        PHI     RB
        GLO     R9
        SMI     30H
        STR     RB
        LDI     HIGH (NDIG)
        PHI     RA
        LDI     LOW (NDIG)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2002H)
        PHI     RC
        LDI     LOW (2002H)
        PLO     RC
        LDI     1
        SEP     R4
        WORD    SOUND
        LBR     BET1
SHOWBET
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TBET)
        PHI     RB
        LDI     LOW (TBET)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (DIG)
        PHI     RB
        LDI     LOW (DIG)
        PLO     RB
        LDI     HIGH (NDIG)
        PHI     RA
        LDI     LOW (NDIG)
        PLO     RA
        LDN     RA
        PLO     R8
SB1     GLO     R8
        LBZ     SB2
        LDA     RB
        ADI     0B0H
        SEP     R4
        WORD    MCH
        DEC     R8
        LBR     SB1
SB2     LDI     232
        SEP     R4
        WORD    MCH
        LDI     21
        SEP     R4
        WORD    MSHOW
        SEP     R5
BETOK
        LDI     HIGH (NDIG)
        PHI     RA
        LDI     LOW (NDIG)
        PLO     RA
        LDN     RA
        LBNZ    BK0
        LDI     HIGH (LASTBET)
        PHI     RA
        LDI     LOW (LASTBET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LBR     BK3
BK0
        LDI     HIGH (0)
        PHI     R8
        LDI     LOW (0)
        PLO     R8
        LDI     HIGH (DIG)
        PHI     RB
        LDI     LOW (DIG)
        PLO     RB
        LDI     HIGH (NDIG)
        PHI     RA
        LDI     LOW (NDIG)
        PLO     RA
        LDN     RA
        PLO     R9
BK1     GLO     R9
        LBZ     BK3
        GLO     R8
        SHL
        PLO     RD
        GHI     R8
        RSHL
        PHI     RD
        LBDF    BKOV
        GLO     RD
        SHL
        PLO     RF
        GHI     RD
        RSHL
        PHI     RF
        LBDF    BKOV
        GLO     RF
        SHL
        PLO     RF
        GHI     RF
        RSHL
        PHI     RF
        LBDF    BKOV
        GLO     RD
        STR     R2
        GLO     RF
        ADD
        PLO     R8
        GHI     RD
        STR     R2
        GHI     RF
        ADC
        PHI     R8
        LBDF    BKOV
        LDA     RB
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        GHI     R8
        ADCI    0
        PHI     R8
        LBDF    BKOV
        DEC     R9
        LBR     BK1
BKOV
        LDI     HIGH (65535)
        PHI     R8
        LDI     LOW (65535)
        PLO     R8
BK3
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        GHI     R8
        LBNZ    BK4
        GLO     R8
        LBNZ    BK4
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    BUZZ
        LBR     BET0
BK4
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     R8
        STR     R2
        GLO     RD
        SM
        GHI     R8
        STR     R2
        GHI     RD
        SMB
        LBDF    BK5
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PRNUM
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    BUZZ
        LBR     BET0
BUZZ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (7F03H)
        PHI     RC
        LDI     LOW (7F03H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        SEP     R5
BK5
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (LASTBET)
        PHI     RA
        LDI     LOW (LASTBET)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OUTC)
        PHI     RA
        LDI     LOW (OUTC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     22
        SEP     R4
        WORD    FELTROW
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PRNUM
        LDI     21
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    HIT
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    HIT
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    HIT
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    HIT
        SEP     R4
        WORD    SHOWTOT
        LDI     HIGH (PTOT)
        PHI     RA
        LDI     LOW (PTOT)
        PLO     RA
        LDN     RA
        XRI     21
        LBNZ    PL0
        SEP     R4
        WORD    REVEAL
        LDI     HIGH (DTOT)
        PHI     RA
        LDI     LOW (DTOT)
        PLO     RA
        LDN     RA
        XRI     21
        LBZ     PUSH
        LBR     BJWIN
PL0
        LDI     HIGH (DH)
        PHI     RA
        LDI     LOW (DH)
        PLO     RA
        LDN     RA
        ANI     0FH
        SMI     10
        LBNF    PLAY
        LDI     HIGH (DTOT)
        PHI     RA
        LDI     LOW (DTOT)
        PLO     RA
        LDN     RA
        XRI     21
        LBNZ    PLAY
        SEP     R4
        WORD    REVEAL
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
        LBR     LOSE
PLAY
        SEP     R4
        WORD    CANDBL
        LBZ     PY1
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LBR     PY2
PY1
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
PY2
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     PY2
        PLO     R9
        GLO     R9
        XRI     72
        LBZ     PHIT
        GLO     R9
        XRI     83
        LBZ     DEALER
        GLO     R9
        XRI     68
        LBZ     PDBL
        GLO     R9
        XRI     129
        LBZ     TITLE
        GLO     R9
        XRI     77
        LBZ     PYM
        LBR     PY2
PYM
        SEP     R4
        WORD    GSND
        LBR     PY2
PHIT
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    HIT
        SEP     R4
        WORD    SHOWTOT
        LDI     HIGH (PTOT)
        PHI     RA
        LDI     LOW (PTOT)
        PLO     RA
        LDN     RA
        SMI     22
        LBDF    BUST
        LDI     HIGH (PTOT)
        PHI     RA
        LDI     LOW (PTOT)
        PLO     RA
        LDN     RA
        XRI     21
        LBZ     DEALER
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDN     RA
        XRI     9
        LBZ     DEALER
        LBR     PLAY
PDBL
        SEP     R4
        WORD    CANDBL
        LBZ     PY2
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        RSHL
        PHI     R8
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PRNUM
        LDI     21
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    HIT
        SEP     R4
        WORD    SHOWTOT
        LDI     HIGH (PTOT)
        PHI     RA
        LDI     LOW (PTOT)
        PLO     RA
        LDN     RA
        SMI     22
        LBDF    BUST
        LBR     DEALER
CANDBL
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    CDN
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GLO     R8
        SHL
        PLO     R8
        GHI     R8
        RSHL
        PHI     R8
        LBDF    CDN
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     R8
        STR     R2
        GLO     RD
        SM
        GHI     R8
        STR     R2
        GHI     RD
        SMB
        LBNF    CDN
        LDI     1
        SEP     R5
CDN     LDI     0
        SEP     R5
REVEAL
        LDI     HIGH (OUTC)
        PHI     RA
        LDI     LOW (OUTC)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     1
        STR     RA
        LDI     1
        SEP     R4
        WORD    SHOWC
        SEP     R4
        WORD    SHOWTOT
        SEP     R5
DEALER
        LDI     22
        SEP     R4
        WORD    FELTROW
        SEP     R4
        WORD    REVEAL
DL1
        LDI     HIGH (DTOT)
        PHI     RA
        LDI     LOW (DTOT)
        PLO     RA
        LDN     RA
        SMI     17
        LBDF    DL2
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        XRI     9
        LBZ     DL2
        LDI     20
        SEP     R4
        WORD    WAITF
        LDI     HIGH (HN)
        PHI     RA
        LDI     LOW (HN)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    HIT
        SEP     R4
        WORD    SHOWTOT
        LBR     DL1
DL2
        LDI     HIGH (DTOT)
        PHI     RA
        LDI     LOW (DTOT)
        PLO     RA
        LDN     RA
        SMI     22
        LBNF    DL3
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
        LBR     WIN
DL3
        LDI     HIGH (DTOT)
        PHI     RA
        LDI     LOW (DTOT)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (PTOT)
        PHI     RA
        LDI     LOW (PTOT)
        PLO     RA
        LDN     RA
        SM
        LBZ     PUSH
        LBDF    WIN
        LBR     LOSE
BUST
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
LOSE
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    SUBMON
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX31)
        PHI     RB
        LDI     LOW (TX31)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PRNUM
        LDI     HIGH (TX32)
        PHI     RB
        LDI     LOW (TX32)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2006H)
        PHI     RC
        LDI     LOW (2006H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     12
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2806H)
        PHI     RC
        LDI     LOW (2806H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
        LDI     22
        SEP     R4
        WORD    WAITF
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
        LBNZ    NEXT
        GLO     R8
        LBNZ    NEXT
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX33)
        PHI     RB
        LDI     LOW (TX33)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     20
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX34)
        PHI     RB
        LDI     LOW (TX34)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX35)
        PHI     RB
        LDI     LOW (TX35)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
BR1
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     BR1
        PLO     R9
        GLO     R9
        XRI     89
        LBZ     NEWGAME
        GLO     R9
        XRI     78
        LBZ     TITLE
        GLO     R9
        XRI     129
        LBZ     TITLE
        LBR     BR1
PUSH
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX36)
        PHI     RB
        LDI     LOW (TX36)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1806H)
        PHI     RC
        LDI     LOW (1806H)
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
        LDI     10
        SEP     R4
        WORD    WAITF
        LBR     NEXT
BJWIN
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
        SHR
        PHI     RD
        GLO     R8
        RSHR
        PLO     RD
        GLO     RD
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        GHI     RD
        STR     R2
        GHI     R8
        ADC
        PHI     R8
        LBNF    BJ1
        LDI     HIGH (65535)
        PHI     R8
        LDI     LOW (65535)
        PLO     R8
BJ1
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX37)
        PHI     RB
        LDI     LOW (TX37)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
        LBR     WIN2
WIN
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
WIN2
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    ADDMON
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX38)
        PHI     RB
        LDI     LOW (TX38)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PRNUM
        LDI     HIGH (TX39)
        PHI     RB
        LDI     LOW (TX39)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1406H)
        PHI     RC
        LDI     LOW (1406H)
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     7
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1006H)
        PHI     RC
        LDI     LOW (1006H)
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     7
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0C06H)
        PHI     RC
        LDI     LOW (0C06H)
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     7
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0A06H)
        PHI     RC
        LDI     LOW (0A06H)
        PLO     RC
        LDI     14
        SEP     R4
        WORD    SOUND
        LDI     15
        SEP     R4
        WORD    WAITF
NEXT
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX40)
        PHI     RB
        LDI     LOW (TX40)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        SEP     R4
        WORD    PRNUM
        LDI     20
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (TX41)
        PHI     RB
        LDI     LOW (TX41)
        PLO     RB
        LDI     HIGH (5888)
        PHI     RE
        LDI     LOW (5888)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
NX1
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     NX1
        PLO     R9
        GLO     R9
        XRI     32
        LBZ     HAND
        GLO     R9
        XRI     95
        LBZ     HAND
        GLO     R9
        XRI     128
        LBZ     HAND
        GLO     R9
        XRI     129
        LBZ     TITLE
        GLO     R9
        XRI     77
        LBZ     NXM
        LBR     NX1
NXM
        SEP     R4
        WORD    GSND
        LBR     NX1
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
TUNE    BYTE    0
POW10   WORD    10000, 1000, 100, 10, 1
CARDT   BYTE    082H, 083H, 083H, 083H, 083H, 084H, 085H, 0F0H, 0F1H, 0F8H, 0F8H, 086H, 085H, 0F8H, 0F8H, 0F8H
        BYTE    0F8H, 086H, 085H, 0F8H, 0F4H, 0F5H, 0F8H, 086H, 085H, 0F8H, 0F6H, 0F7H, 0F8H, 086H, 085H, 0F8H
        BYTE    0F8H, 0F8H, 0F8H, 086H, 085H, 0F8H, 0F8H, 0F2H, 0F3H, 086H, 087H, 088H, 088H, 088H, 088H, 089H
SUITCH  BYTE    099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09FH, 0DBH, 0DCH, 0DDH, 0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H
RKT     BYTE    020H, 020H, 08BH, 08CH, 08DH, 08EH, 08FH, 090H, 091H, 092H, 093H, 094H, 095H, 096H, 097H, 020H
        BYTE    020H, 0B2H, 0B3H, 0B4H, 0B5H, 0B6H, 0B7H, 0B8H, 0B9H, 0B1H, 0CAH, 0D1H, 0CBH, 0C1H, 020H, 020H
        BYTE    020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 098H, 020H, 020H, 020H, 020H, 020H, 020H, 020H
        BYTE    020H, 020H, 020H, 020H, 020H, 020H, 020H, 0B0H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H
        BYTE    020H, 020H, 020H, 020H, 020H, 020H, 093H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H
        BYTE    020H, 020H, 020H, 020H, 020H, 0B1H, 020H, 020H, 020H, 020H, 020H, 020H, 08BH, 08CH, 08DH, 08EH
        BYTE    08FH, 090H, 091H, 092H, 098H, 094H, 095H, 096H, 097H, 020H, 020H, 0B2H, 0B3H, 0B4H, 0B5H, 0B6H
        BYTE    0B7H, 0B8H, 0B9H, 0B0H, 0CAH, 0D1H, 0CBH, 0C1H
TBET     TEXT    "YOUR BET? $"
        BYTE    0
TX1      TEXT    "BLACK  JACK"
        BYTE    0
TX2      TEXT    "GET CLOSER TO 21 THAN THE DEALER"
        BYTE    0
TX3      TEXT    "WITHOUT GOING OVER. ACES COUNT 1 OR 11,"
        BYTE    0
TX4      TEXT    "PICTURE CARDS 10. BLACKJACK PAYS 3 TO 2."
        BYTE    0
TX5      TEXT    "THE DEALER STANDS ON 17."
        BYTE    0
TX6      TEXT    "H HIT   S STAND   D DOUBLE"
        BYTE    0
TX7      TEXT    "SPACE  PLAY"
        BYTE    0
TX8      TEXT    "ESC  BACK TO BASIC"
        BYTE    0
TX9      TEXT    "M  SOUND"
        BYTE    0
TX10     TEXT    "YOU START WITH $100     BEST $"
        BYTE    0
TX11     TEXT    "ON "
        BYTE    0
TX12     TEXT    "OFF"
        BYTE    0
TX13     TEXT    "SOUND ON"
        BYTE    0
TX14     TEXT    "SOUND OFF"
        BYTE    0
TX15     TEXT    "YOU    "
        BYTE    0
TX16     TEXT    "DEALER    "
        BYTE    0
TX17     TEXT    "BLACK  JACK"
        BYTE    0
TX18     TEXT    "TYPE A BET, RETURN (RETURN = SAME BET)"
        BYTE    0
TX19     TEXT    "SHUFFLING THE DECK"
        BYTE    0
TX20     TEXT    "YOU HAVE $"
        BYTE    0
TX21     TEXT    "PLEASE BET AT LEAST $1."
        BYTE    0
TX22     TEXT    "SORRY, YOU ONLY HAVE $"
        BYTE    0
TX23     TEXT    "."
        BYTE    0
TX24     TEXT    "BET $"
        BYTE    0
TX25     TEXT    "THE DEALER HAS BLACKJACK."
        BYTE    0
TX26     TEXT    "H HIT   S STAND   D DOUBLE"
        BYTE    0
TX27     TEXT    "H HIT   S STAND"
        BYTE    0
TX28     TEXT    "DOUBLED - BET $"
        BYTE    0
TX29     TEXT    "THE DEALER BUSTS."
        BYTE    0
TX30     TEXT    "BUST!"
        BYTE    0
TX31     TEXT    "YOU LOSE $"
        BYTE    0
TX32     TEXT    "."
        BYTE    0
TX33     TEXT    "YOU HAVE $0"
        BYTE    0
TX34     TEXT    "SORRY, FRIEND, YOU ARE OUT OF MONEY."
        BYTE    0
TX35     TEXT    "PLAY AGAIN? (Y/N)"
        BYTE    0
TX36     TEXT    "PUSH - YOUR BET IS RETURNED."
        BYTE    0
TX37     TEXT    "BLACKJACK!"
        BYTE    0
TX38     TEXT    "YOU WIN $"
        BYTE    0
TX39     TEXT    "!"
        BYTE    0
TX40     TEXT    "YOU HAVE $"
        BYTE    0
TX41     TEXT    "SPACE NEXT HAND    M SOUND    ESC QUIT "
        BYTE    0
DIG     BYTE    0,0,0,0,0,0
MSGB    BYTE    0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0A0H, 080H, 080H, 080H, 084H, 080H, 080H, 080H
        BYTE    0C0H, 0C0H, 0C0H, 0CFH, 0D0H, 0D0H, 0D0H, 0D0H, 0C0H, 0C0H, 0C0H, 0FFH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0FCH, 0C2H, 0C2H, 0C2H, 0C2H, 0D0H, 0D0H, 0D0H, 0D0H, 0D0H, 0D0H, 0D0H, 0D0H
        BYTE    0C2H, 0C2H, 0C2H, 0C2H, 0C2H, 0C2H, 0C2H, 0C2H, 0D0H, 0D0H, 0D0H, 0CFH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0FFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C2H, 0C2H, 0C2H, 0FCH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    061H, 052H, 08CH, 08CH, 052H, 061H, 061H, 052H, 00EH, 011H, 001H, 002H, 004H, 008H, 01FH, 000H
        BYTE    01FH, 002H, 004H, 002H, 001H, 011H, 00EH, 000H, 002H, 006H, 00AH, 012H, 01FH, 002H, 002H, 000H
        BYTE    01FH, 010H, 01EH, 001H, 001H, 011H, 00EH, 000H, 006H, 008H, 010H, 01EH, 011H, 011H, 00EH, 000H
        BYTE    01FH, 001H, 002H, 004H, 008H, 008H, 008H, 000H, 00EH, 011H, 011H, 00EH, 011H, 011H, 00EH, 000H
        BYTE    00EH, 011H, 011H, 00FH, 001H, 002H, 00CH, 000H, 004H, 00CH, 004H, 004H, 004H, 004H, 00EH, 000H
        BYTE    007H, 002H, 002H, 002H, 002H, 012H, 00CH, 000H, 00EH, 011H, 011H, 011H, 015H, 012H, 00DH, 000H
        BYTE    011H, 012H, 014H, 018H, 014H, 012H, 011H, 000H, 00EH, 011H, 011H, 01FH, 011H, 011H, 011H, 000H
        BYTE    00EH, 011H, 013H, 015H, 019H, 011H, 00EH, 000H, 000H, 000H, 00EH, 01FH, 03FH, 03FH, 03FH, 03FH
        BYTE    000H, 000H, 01CH, 01EH, 03FH, 03FH, 03FH, 03FH, 01FH, 00FH, 007H, 003H, 001H, 000H, 000H, 000H
        BYTE    03EH, 03CH, 038H, 030H, 020H, 000H, 000H, 000H, 000H, 001H, 003H, 007H, 00FH, 01FH, 03FH, 03FH
        BYTE    000H, 020H, 030H, 038H, 03CH, 03EH, 03FH, 03FH, 01FH, 00FH, 007H, 003H, 001H, 000H, 000H, 000H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    0CAH, 0CAH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CAH, 0CAH, 0DFH, 0CAH, 0DFH, 0CAH, 0CAH, 0C0H
        BYTE    0C8H, 0DEH, 0E8H, 0DCH, 0CAH, 0FCH, 0C8H, 0C0H, 0D8H, 0D9H, 0C2H, 0C4H, 0C8H, 0D3H, 0C3H, 0C0H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 03EH, 03CH, 038H, 030H, 020H, 000H, 000H, 000H
        BYTE    0C1H, 0C3H, 0C7H, 0CFH, 0DFH, 0FFH, 0FFH, 0FFH, 0E0H, 0F0H, 0F8H, 0FCH, 0FEH, 0FFH, 0FFH, 0FFH
        BYTE    0DEH, 0C1H, 0C3H, 0C7H, 0C0H, 0C0H, 0C0H, 0C0H, 0DEH, 0E0H, 0F0H, 0F8H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C3H, 0C7H, 0C7H, 0C3H, 0D9H, 0FFH, 0FFH, 0D9H, 0F0H, 0F8H, 0F8H, 0F0H, 0E6H, 0FFH, 0FFH, 0E6H
        BYTE    0C1H, 0C3H, 0C7H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0E0H, 0F0H, 0F8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    000H, 036H, 03EH, 03EH, 01CH, 008H, 000H, 000H, 008H, 01CH, 03EH, 03EH, 01CH, 008H, 000H, 000H
        BYTE    0C8H, 0DCH, 0FEH, 0FEH, 0C8H, 0DCH, 0C0H, 0C0H, 0DCH, 0DCH, 0FEH, 0FEH, 0C8H, 0DCH, 0C0H, 0C0H
        BYTE    080H, 080H, 080H, 080H, 080H, 080H, 0BEH, 0BEH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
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

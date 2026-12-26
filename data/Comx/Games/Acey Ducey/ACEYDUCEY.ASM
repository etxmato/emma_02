;=====================================================================
; AD.ASM - ACEY DUCEY for the COMX-35 (1802 machine code, A18 syntax)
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
CA      EQU     0AA20H
CB      EQU     0AA21H
CX      EQU     0AA22H
SA      EQU     0AA23H
SB      EQU     0AA24H
SX      EQU     0AA25H
CVAL    EQU     0AA26H
CSUIT   EQU     0AA27H
CCOL    EQU     0AA28H
NDIG    EQU     0AA29H
HANDS   EQU     0AA2AH
KEY     EQU     0AA2BH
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
        LDI     HIGH (1024)
        PHI     RE
        LDI     LOW (1024)
        PLO     RE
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
RNDCARD
        SEP     R4
        WORD    RAND
        ANI     0FH
        SMI     2
        LBNF    RNDCARD
        SMI     13
        LBDF    RNDCARD
        ADI     15
        SEP     R5
RNDSUIT
        SEP     R4
        WORD    RAND
        ANI     3
        SEP     R5
DEAL    PLO     RF
        GLO     RF
        PLO     R7
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWCARD
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (3002H)
        PHI     RC
        LDI     LOW (3002H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LDI     8
        SEP     R4
        WORD    WAITF
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        GLO     R7
        STR     RA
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
        LDI     10
        SEP     R4
        WORD    WAITF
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
        LDI     HIGH (264)
        PHI     RE
        LDI     LOW (264)
        PLO     RE
        LDI     228
        SEP     R1
        LDI     HIGH (266)
        PHI     RE
        LDI     LOW (266)
        PLO     RE
        LDI     230
        SEP     R1
        LDI     HIGH (285)
        PHI     RE
        LDI     LOW (285)
        PLO     RE
        LDI     229
        SEP     R1
        LDI     HIGH (287)
        PHI     RE
        LDI     LOW (287)
        PLO     RE
        LDI     231
        SEP     R1
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (269)
        PHI     RE
        LDI     LOW (269)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        LDI     8
        STR     RA
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDI     5
        STR     RA
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWCARD
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        LDI     17
        STR     RA
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWCARD
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        LDI     26
        STR     RA
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDI     11
        STR     RA
        LDI     HIGH (CSUIT)
        PHI     RA
        LDI     LOW (CSUIT)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    DRAWCARD
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (3332)
        PHI     RE
        LDI     LOW (3332)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (3587)
        PHI     RE
        LDI     LOW (3587)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (3846)
        PHI     RE
        LDI     LOW (3846)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (4106)
        PHI     RE
        LDI     LOW (4106)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (4622)
        PHI     RE
        LDI     LOW (4622)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (5131)
        PHI     RE
        LDI     LOW (5131)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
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
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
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
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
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
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     20
        SEP     R4
        WORD    MSHOW
        SEP     R5
GS1
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     20
        SEP     R4
        WORD    MSHOW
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
        LDI     HIGH (HANDS)
        PHI     RA
        LDI     LOW (HANDS)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     HIGH (264)
        PHI     RE
        LDI     LOW (264)
        PLO     RE
        LDI     228
        SEP     R1
        LDI     HIGH (266)
        PHI     RE
        LDI     LOW (266)
        PLO     RE
        LDI     230
        SEP     R1
        LDI     HIGH (285)
        PHI     RE
        LDI     LOW (285)
        PLO     RE
        LDI     229
        SEP     R1
        LDI     HIGH (287)
        PHI     RE
        LDI     LOW (287)
        PLO     RE
        LDI     231
        SEP     R1
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (269)
        PHI     RE
        LDI     LOW (269)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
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
HAND
        LDI     HIGH (HANDS)
        PHI     RA
        LDI     LOW (HANDS)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     13
        SEP     R4
        WORD    FELTROW
        LDI     14
        SEP     R4
        WORD    FELTROW
        LDI     16
        SEP     R4
        WORD    FELTROW
        LDI     18
        SEP     R4
        WORD    FELTROW
        LDI     20
        SEP     R4
        WORD    FELTROW
HD1
        SEP     R4
        WORD    RNDCARD
        PLO     R7
        LDI     HIGH (CA)
        PHI     RA
        LDI     LOW (CA)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RNDCARD
        PLO     R7
        LDI     HIGH (CB)
        PHI     RA
        LDI     LOW (CB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CA)
        PHI     RA
        LDI     LOW (CA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CB)
        PHI     RA
        LDI     LOW (CB)
        PLO     RA
        LDN     RA
        SM
        LBZ     HD1
        LBNF    HD1
        SEP     R4
        WORD    RNDSUIT
        PLO     R7
        LDI     HIGH (SA)
        PHI     RA
        LDI     LOW (SA)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RNDSUIT
        PLO     R7
        LDI     HIGH (SB)
        PHI     RA
        LDI     LOW (SB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RNDCARD
        PLO     R7
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RNDSUIT
        PLO     R7
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CCOL)
        PHI     RA
        LDI     LOW (CCOL)
        PLO     RA
        LDI     17
        STR     RA
        LDI     HIGH (CVAL)
        PHI     RA
        LDI     LOW (CVAL)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWCARD
        LDI     HIGH (CA)
        PHI     RA
        LDI     LOW (CA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SA)
        PHI     RA
        LDI     LOW (SA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     5
        SEP     R4
        WORD    DEAL
        LDI     HIGH (CB)
        PHI     RA
        LDI     LOW (CB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SB)
        PHI     RA
        LDI     LOW (SB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     29
        SEP     R4
        WORD    DEAL
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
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
        LDI     13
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
        LDI     16
        SEP     R4
        WORD    MSHOW
        SEP     R5
BETOK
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
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     18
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
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     8
        SEP     R4
        WORD    WAITF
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
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     60
        SEP     R4
        WORD    WAITF
        LBR     HAND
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
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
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
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     18
        SEP     R4
        WORD    MSHOW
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
        LBR     BET0
BK5
        LDI     18
        SEP     R4
        WORD    FELTROW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (0C04H)
        PHI     RC
        LDI     LOW (0C04H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
        LDI     24
        SEP     R4
        WORD    WAITF
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     17
        SEP     R4
        WORD    DEAL
        LDI     HIGH (CA)
        PHI     RA
        LDI     LOW (CA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SM
        LBZ     LOSE
        LBNF    LOSE
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CB)
        PHI     RA
        LDI     LOW (CB)
        PLO     RA
        LDN     RA
        SM
        LBZ     LOSE
        LBNF    LOSE
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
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
        LBDF    WINC1
        GLO     R8
        SMI     LOW 65000
        GHI     R8
        SMBI    HIGH 65000
        LBNF    WINC2
WINC1
        LDI     HIGH (65000)
        PHI     R8
        LDI     LOW (65000)
        PLO     R8
WINC2
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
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
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     18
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
        LBNF    NEXT
        LDI     HIGH (BEST)
        PHI     RA
        LDI     LOW (BEST)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LBR     NEXT
LOSE
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (BET)
        PHI     RA
        LDI     LOW (BET)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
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
        LDI     HIGH (MONEY)
        PHI     RA
        LDI     LOW (MONEY)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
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
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     18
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
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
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
        LDI     13
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     18
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     20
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
NEXT
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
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
        LDI     13
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     20
        SEP     R4
        WORD    MSHOW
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
TX1      TEXT    "ACEY  DUCEY"
        BYTE    0
TX2      TEXT    "THE DEALER TURNS OVER TWO CARDS."
        BYTE    0
TX3      TEXT    "BET ON WHETHER THE NEXT CARD FALLS"
        BYTE    0
TX4      TEXT    "BETWEEN THEM. ACES ARE HIGH."
        BYTE    0
TX5      TEXT    "YOU START WITH $100."
        BYTE    0
TX6      TEXT    "SPACE  PLAY"
        BYTE    0
TX7      TEXT    "ESC  BACK TO BASIC"
        BYTE    0
TX8      TEXT    "M  SOUND"
        BYTE    0
TX9      TEXT    "BEST $"
        BYTE    0
TX10     TEXT    "ON "
        BYTE    0
TX11     TEXT    "OFF"
        BYTE    0
TX12     TEXT    "SOUND ON"
        BYTE    0
TX13     TEXT    "SOUND OFF"
        BYTE    0
TX14     TEXT    "ACEY  DUCEY"
        BYTE    0
TX15     TEXT    "TYPE A BET, RETURN  0 = NO BET  ESC QUIT"
        BYTE    0
TX16     TEXT    "YOU NOW HAVE $"
        BYTE    0
TX17     TEXT    "CHICKEN!!"
        BYTE    0
TX18     TEXT    "SORRY, YOU ONLY HAVE $"
        BYTE    0
TX19     TEXT    "."
        BYTE    0
TX20     TEXT    "YOU WIN $"
        BYTE    0
TX21     TEXT    "!"
        BYTE    0
TX22     TEXT    "SORRY, YOU LOSE $"
        BYTE    0
TX23     TEXT    "."
        BYTE    0
TX24     TEXT    "YOU NOW HAVE $"
        BYTE    0
TX25     TEXT    "SORRY, FRIEND, BUT YOU BLEW YOUR WAD."
        BYTE    0
TX26     TEXT    "PLAY AGAIN? (Y/N)"
        BYTE    0
TX27     TEXT    "YOU NOW HAVE $"
        BYTE    0
TX28     TEXT    "PRESS SPACE FOR THE NEXT HAND"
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

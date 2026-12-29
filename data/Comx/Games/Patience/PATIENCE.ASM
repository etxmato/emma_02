;=====================================================================
; PT.ASM - PATIENCE for the COMX-35 (1802 machine code, A18 syntax)
; Klondike rules; all code, card graphics and sound new.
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
CUR     EQU     0AA80H
SELP    EQU     0AA81H
PP      EQU     0AA82H
TC      EQU     0AA83H
TR      EQU     0AA84H
TI      EQU     0AA85H
TN      EQU     0AA86H
TK      EQU     0AA87H
MC      EQU     0AA88H
MR      EQU     0AA89H
SC2     EQU     0AA8AH
SR2     EQU     0AA8BH
CARD    EQU     0AA8CH
DST     EQU     0AA8DH
SRC     EQU     0AA8EH
CNT     EQU     0AA8FH
FROM    EQU     0AA90H
UNDOK   EQU     0AA91H
WON     EQU     0AA92H
DP      EQU     0AA93H
PEND    EQU     0AA94H
NDIG    EQU     0AAA1H
MSGT    EQU     0AAA2H
PILES   EQU     09000H
PN      EQU     091A0H
SCOREW  EQU     091ADH
MOVESW  EQU     091AFH
UNDO    EQU     09200H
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

PADR    PLO     RF
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        GLO     RF
        SHR
        SHR
        SHR
        ADI     144
        PHI     RB
        SEP     R5
PCNT    ADI     LOW PN
        PLO     RA
        LDI     HIGH PN
        PHI     RA
        LDN     RA
        SEP     R5
TOPC    PHI     RF
        STXD
        SEP     R4
        WORD    PCNT
        PLO     R9
        IRX
        LDX
        SEP     R4
        WORD    PADR
        GLO     R9
        LBZ     TPE
        SMI     1
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        LDN     RB
        SEP     R5
TPE     LDI     0FFH
        SEP     R5
PUSH    PLO     R9
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PADR
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PCNT
        STR     R2
        ADI     1
        STR     RA
        GLO     RB
        ADD
        PLO     RB
        GLO     R9
        STR     RB
        SEP     R5
POP
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        PLO     R9
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PCNT
        SMI     1
        STR     RA
        GLO     R9
        SEP     R5
RANKOF  ANI     3FH
        ADI     LOW RANKT
        PLO     RA
        LDI     HIGH RANKT
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
SUITOF  ANI     3FH
        ADI     LOW SUITT
        PLO     RA
        LDI     HIGH SUITT
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
REDOF   ANI     3FH
        ADI     LOW REDT
        PLO     RA
        LDI     HIGH REDT
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
PUT3    GHI     RE
        SMI     24
        LBDF    P3S
        LDA     RB
        SEP     R1
        INC     RE
        LDA     RB
        SEP     R1
        INC     RE
        LDA     RB
        SEP     R1
        DEC     RE
        DEC     RE
        SEP     R5
P3S     INC     RB
        INC     RB
        INC     RB
        SEP     R5
CARDT   ANI     3FH
        PLO     RF
        SHL
        SHL
        SHL
        STR     R2
        GLO     RF
        ADD
        PLO     RF
        ADI     LOW FACET
        PLO     RB
        LDI     HIGH FACET
        ADCI    0
        PHI     RB
        GLO     RF
        SMI     0
        LBNF    CT1
        SEP     R5
CT1     SEP     R5
CARDT2  ANI     3FH
        PLO     RF
        LDI     0
        PHI     RF
        GLO     RF
        SHL
        PLO     RB
        GHI     RF
        SHLC
        PHI     RB
        GLO     RB
        SHL
        PLO     RB
        GHI     RB
        SHLC
        PHI     RB
        GLO     RB
        SHL
        PLO     RB
        GHI     RB
        SHLC
        PHI     RB
        GLO     RF
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        GHI     RB
        ADCI    0
        PHI     RB
        GLO     RB
        ADI     LOW FACET
        PLO     RB
        GHI     RB
        ADCI    HIGH FACET
        PHI     RB
        SEP     R5
FULL    PLO     R9
        ANI     40H
        LBNZ    FU1
        LDI     HIGH (BACKT)
        PHI     RB
        LDI     LOW (BACKT)
        PLO     RB
        LBR     FU2
FU1     GLO     R9
        SEP     R4
        WORD    CARDT2
FU2
        SEP     R4
        WORD    PUT3
        GHI     RE
        ADI     1
        PHI     RE
        SEP     R4
        WORD    PUT3
        GHI     RE
        ADI     1
        PHI     RE
        SEP     R4
        WORD    PUT3
        SEP     R5
TOPROW  PLO     R9
        ANI     40H
        LBNZ    TR1
        LDI     HIGH (BACKT)
        PHI     RB
        LDI     LOW (BACKT)
        PLO     RB
        LBR     TR2
TR1     GLO     R9
        SEP     R4
        WORD    CARDT2
TR2
        SEP     R4
        WORD    PUT3
        SEP     R5
EMPTY
        LDI     HIGH (EMPTYT)
        PHI     RB
        LDI     LOW (EMPTYT)
        PLO     RB
        SEP     R4
        WORD    PUT3
        GHI     RE
        ADI     1
        PHI     RE
        SEP     R4
        WORD    PUT3
        GHI     RE
        ADI     1
        PHI     RE
        SEP     R4
        WORD    PUT3
        SEP     R5
DRAWP
        PLO     R7
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    ROOM
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        LDN     RA
        ADI     LOW COLKT
        PLO     RA
        LDI     HIGH COLKT
        PHI     RA
        LDN     RA
        ADI     LOW XCOLT
        PLO     RA
        LDI     HIGH XCOLT
        PHI     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    DPT
        LDI     0
        PHI     RE
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PCNT
        LBNZ    DP1
        SEP     R4
        WORD    EMPTY
        SEP     R5
DP1
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        LDN     RA
        LBNZ    DP2
        LDI     0
        SEP     R4
        WORD    FULL
        SEP     R5
DP2
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        ORI     40H
        SEP     R4
        WORD    FULL
        SEP     R5
DPT     LDI     4
        PHI     RE
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PCNT
        PLO     R7
        LDI     HIGH (TN)
        PHI     RA
        LDI     LOW (TN)
        PLO     RA
        GLO     R7
        STR     RA
        LBNZ    DT1
        SEP     R4
        WORD    EMPTY
        GHI     RE
        ADI     1
        PHI     RE
        LBR     DT5
DT1
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDI     0
        STR     RA
DT2
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PADR
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        LDN     RB
        PHI     R8
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     R2
        LDI     HIGH (TN)
        PHI     RA
        LDI     LOW (TN)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DT3
        GHI     R8
        SEP     R4
        WORD    FULL
        GHI     RE
        ADI     1
        PHI     RE
        LBR     DT5
DT3     GHI     R8
        SEP     R4
        WORD    TOPROW
        GHI     RE
        ADI     1
        PHI     RE
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     DT2
DT5
        LDI     HIGH (DP)
        PHI     RA
        LDI     LOW (DP)
        PLO     RA
        LDN     RA
        ADI     LOW (PEND-6)
        PLO     RA
        LDI     HIGH PEND
        PHI     RA
        LDN     RA
        PLO     R8
        GHI     RE
        STR     RA
DT6     GHI     RE
        STR     R2
        GLO     R8
        SM
        LBNF    DTX
        LBZ     DTX
        SEP     R4
        WORD    ROOM
        LDI     HIGH (FELTT)
        PHI     RB
        LDI     LOW (FELTT)
        PLO     RB
        SEP     R4
        WORD    PUT3
        GHI     RE
        ADI     1
        PHI     RE
        LBR     DT6
DTX     SEP     R5
MPOS    PLO     R9
        ADI     LOW COLKT
        PLO     RA
        LDI     HIGH COLKT
        PHI     RA
        LDN     RA
        ADI     LOW XCOLT
        PLO     RA
        LDI     HIGH XCOLT
        PHI     RA
        LDN     RA
        SMI     1
        PLO     RE
        GLO     R9
        SMI     6
        LBDF    MP1
        LDI     1
        PHI     RE
        SEP     R5
MP1     GLO     R9
        STXD
        SEP     R4
        WORD    PCNT
        PLO     R8
        IRX
        LDX
        SEP     R4
        WORD    PADR
        LDI     0
        PHI     R8
MP2     GHI     R8
        STR     R2
        GLO     R8
        SM
        LBZ     MP4
        LBNF    MP4
        LDA     RB
        ANI     40H
        LBNZ    MP4
        GHI     R8
        ADI     1
        PHI     R8
        LBR     MP2
MP4     GHI     R8
        ADI     4
        SMI     24
        LBNF    MP5
        LDI     23
        LBR     MP6
MP5     ADI     24
MP6     PHI     RE
        SEP     R5
MARKS
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     MK1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     124
        SEP     R1
MK1
        LDI     HIGH (SC2)
        PHI     RA
        LDI     LOW (SC2)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     MK2
        LDI     HIGH (SR2)
        PHI     RA
        LDI     LOW (SR2)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (SC2)
        PHI     RA
        LDI     LOW (SC2)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     124
        SEP     R1
MK2
        LDI     HIGH (SC2)
        PHI     RA
        LDI     LOW (SC2)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     MK3
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    MPOS
        GLO     RE
        PLO     R7
        LDI     HIGH (SC2)
        PHI     RA
        LDI     LOW (SC2)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     RE
        PLO     R7
        LDI     HIGH (SR2)
        PHI     RA
        LDI     LOW (SR2)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     254
        SEP     R1
MK3
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    MPOS
        GLO     RE
        PLO     R7
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     RE
        PLO     R7
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     MK4
        LDI     127
        LBR     MK5
MK4     LDI     253
MK5     SEP     R1
        SEP     R5
NUM4
        LDI     HIGH (POW4)
        PHI     RB
        LDI     LOW (POW4)
        PLO     RB
        LDI     4
        PLO     R9
N41     LDA     RB
        PHI     RF
        LDA     RB
        PLO     RF
        LDI     0
        PHI     R9
N42     GLO     R8
        STR     R2
        GLO     RF
        SD
        PLO     R7
        GHI     R8
        STR     R2
        GHI     RF
        SDB
        LBNF    N43
        PHI     R8
        GLO     R7
        PLO     R8
        GHI     R9
        ADI     1
        PHI     R9
        LBR     N42
N43     GHI     R9
        ADI     0B0H
        SEP     R1
        INC     RE
        DEC     R9
        GLO     R9
        LBNZ    N41
        SEP     R5
PANEL
        LDI     HIGH (SCOREW)
        PHI     RA
        LDI     LOW (SCOREW)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     3
        PHI     RE
        LDI     31
        PLO     RE
        SEP     R4
        WORD    NUM4
        LDI     HIGH (MOVESW)
        PHI     RA
        LDI     LOW (MOVESW)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     6
        PHI     RE
        LDI     31
        PLO     RE
        SEP     R4
        WORD    NUM4
        LDI     0
        SEP     R4
        WORD    PCNT
        PLO     R8
        LDI     0
        PHI     R8
        LDI     9
        PHI     RE
        LDI     31
        PLO     RE
        SEP     R4
        WORD    NUM4
        SEP     R5
SHOWSND
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    SN1
        LDI     HIGH (TQ0)
        PHI     RB
        LDI     LOW (TQ0)
        PLO     RB
        LDI     19
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
SN1
        LDI     HIGH (TQ1)
        PHI     RB
        LDI     LOW (TQ1)
        PLO     RB
        LDI     19
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
PANELT
        LDI     HIGH (TQ2)
        PHI     RB
        LDI     LOW (TQ2)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     30
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ3)
        PHI     RB
        LDI     LOW (TQ3)
        PLO     RB
        LDI     2
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ4)
        PHI     RB
        LDI     LOW (TQ4)
        PLO     RB
        LDI     5
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ5)
        PHI     RB
        LDI     LOW (TQ5)
        PLO     RB
        LDI     8
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ6)
        PHI     RB
        LDI     LOW (TQ6)
        PLO     RB
        LDI     12
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ7)
        PHI     RB
        LDI     LOW (TQ7)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ8)
        PHI     RB
        LDI     LOW (TQ8)
        PLO     RB
        LDI     14
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ9)
        PHI     RB
        LDI     LOW (TQ9)
        PLO     RB
        LDI     15
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ10)
        PHI     RB
        LDI     LOW (TQ10)
        PLO     RB
        LDI     16
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ11)
        PHI     RB
        LDI     LOW (TQ11)
        PLO     RB
        LDI     17
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ12)
        PHI     RB
        LDI     LOW (TQ12)
        PLO     RB
        LDI     18
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ13)
        PHI     RB
        LDI     LOW (TQ13)
        PLO     RB
        LDI     20
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ14)
        PHI     RB
        LDI     LOW (TQ14)
        PLO     RB
        LDI     21
        PHI     RE
        LDI     29
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWSND
        SEP     R4
        WORD    PANEL
        SEP     R5
ADDSC   PLO     R9
        LDI     HIGH (SCOREW+1)
        PHI     RA
        LDI     LOW (SCOREW+1)
        PLO     RA
        GLO     R9
        STR     R2
        LDN     RA
        ADD
        STR     RA
        DEC     RA
        GLO     R9
        ANI     80H
        LBNZ    AS1
        LDN     RA
        ADCI    0
        STR     RA
        SEP     R5
AS1     LDN     RA
        ADCI    0FFH
        STR     RA
        LBDF    ASX
        LDI     0
        STR     RA
        INC     RA
        STR     RA
ASX     SEP     R5
ADDMV
        LDI     HIGH (MOVESW+1)
        PHI     RA
        LDI     LOW (MOVESW+1)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        DEC     RA
        LDN     RA
        ADCI    0
        STR     RA
        SEP     R5
SNAP
        LDI     144
        PHI     RC
        LDI     0
        PLO     RC
        LDI     146
        PHI     RD
        LDI     0
        PLO     RD
        LDI     1
        PHI     RE
        LDI     177
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
BUZZ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     96
        PHI     RC
        LDI     6
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
        SEP     R5
FITS
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    FI5
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    FINO
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        XRI     0FFH
        LBNZ    FI2
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    RANKOF
        LBZ     FIOK
        LBR     FINO
FI2
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        PLO     R7
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    SUITOF
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    SUITOF
        STR     R2
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    FINO
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    RANKOF
        ADI     1
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    RANKOF
        STR     R2
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        XOR
        LBZ     FIOK
        LBR     FINO
FI5
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        XRI     0FFH
        LBNZ    FI6
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    RANKOF
        XRI     12
        LBZ     FIOK
        LBR     FINO
FI6
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        PLO     R7
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        GLO     R7
        STR     RA
        ANI     40H
        LBZ     FINO
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    REDOF
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    REDOF
        STR     R2
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        XOR
        LBZ     FINO
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    RANKOF
        SMI     1
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    RANKOF
        STR     R2
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        XOR
        LBZ     FIOK
FINO    LDI     0
        SEP     R5
FIOK    LDI     1
        SEP     R5
TRYMOVE
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        XOR
        LBZ     TMNO
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PCNT
        LBZ     TMNO
        PLO     R7
        LDI     HIGH (TN)
        PHI     RA
        LDI     LOW (TN)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    TM2
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        LBZ     TMNO
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        PLO     R7
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    FITS
        LBZ     TMNO
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     1
        STR     RA
        LBR     TM5
TM2
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDI     0
        STR     RA
TM3
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PADR
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        LDN     RB
        PLO     R9
        ANI     40H
        LBZ     TM4
        GLO     R9
        PLO     R7
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TN)
        PHI     RA
        LDI     LOW (TN)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        SD
        SMI     1
        LBZ     TM3A
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SMI     6
        LBNF    TM4
TM3A
        SEP     R4
        WORD    FITS
        LBZ     TM4
        LDI     HIGH (TN)
        PHI     RA
        LDI     LOW (TN)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        SD
        PLO     R7
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     TM5
TM4
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (TN)
        PHI     RA
        LDI     LOW (TN)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    TM3
TMNO    LDI     0
        SEP     R5
TM5
        SEP     R4
        WORD    SNAP
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        STXD
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PCNT
        IRX
        SM
        STR     RA
        PLO     R7
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        GLO     R7
        STR     RA
TM6
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PADR
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        LDN     RB
        ORI     40H
        PHI     R8
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     R8
        SEP     R4
        WORD    PUSH
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    TM6
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    TM7
        LDI     10
        SEP     R4
        WORD    ADDSC
        LBR     TM8
TM7
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    TM7A
        LDI     5
        SEP     R4
        WORD    ADDSC
        LBR     TM8
TM7A
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    TM8
        LDI     0F1H
        SEP     R4
        WORD    ADDSC
TM8
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SMI     6
        LBNF    TM9
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        XRI     0FFH
        LBZ     TM9
        LDN     RB
        ANI     40H
        LBNZ    TM9
        LDN     RB
        ORI     40H
        STR     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     32
        PHI     RC
        LDI     4
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
TM9
        SEP     R4
        WORD    ADDMV
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWP
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWP
        SEP     R4
        WORD    PANEL
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    TMS
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     24
        PHI     RC
        LDI     6
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
        LBR     TMX
TMS
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     44
        PHI     RC
        LDI     4
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
TMX
        SEP     R4
        WORD    CHKWIN
        LDI     1
        SEP     R5
DRAW
        SEP     R4
        WORD    SNAP
        LDI     0
        SEP     R4
        WORD    PCNT
        LBZ     DR2
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    POP
        ORI     40H
        PHI     R8
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     1
        STR     RA
        GHI     R8
        SEP     R4
        WORD    PUSH
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     52
        PHI     RC
        LDI     2
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        LBR     DR5
DR2     LDI     1
        SEP     R4
        WORD    PCNT
        LBNZ    DR3
        SEP     R4
        WORD    BUZZ
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
DR3
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    POP
        ANI     3FH
        PHI     R8
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     0
        STR     RA
        GHI     R8
        SEP     R4
        WORD    PUSH
        LDI     1
        SEP     R4
        WORD    PCNT
        LBNZ    DR3
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     48
        PHI     RC
        LDI     8
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
DR5
        SEP     R4
        WORD    ADDMV
        LDI     0
        SEP     R4
        WORD    DRAWP
        LDI     1
        SEP     R4
        WORD    DRAWP
        SEP     R4
        WORD    PANEL
        SEP     R5
HOME
        PLO     R7
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     2
        LBNF    HO1
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SMI     6
        LBNF    HONO
HO1
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        LBZ     HONO
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDI     2
        STR     RA
HO2
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        XRI     0FFH
        LBZ     HONO
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        ANI     40H
        LBZ     HONO
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        PLO     R7
        LDI     HIGH (CARD)
        PHI     RA
        LDI     LOW (CARD)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    FITS
        LBZ     HO3
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    PCNT
        PLO     R8
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     1
        STR     RA
        GLO     R8
        PLO     R7
        LDI     HIGH (TN)
        PHI     RA
        LDI     LOW (TN)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     TM5
HO3
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    HO2
HONO    LDI     0
        SEP     R5
AUTO
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDI     0
        STR     RA
AU1     LDI     1
        PLO     R8
AU2     GLO     R8
        STXD
        GLO     R8
        SEP     R4
        WORD    HOME
        IRX
        LBZ     AU3
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDI     1
        STR     RA
        LDI     10
        SEP     R4
        WORD    WAITF
        LDI     HIGH (WON)
        PHI     RA
        LDI     LOW (WON)
        PLO     RA
        LDN     RA
        LBNZ    AUX
        LBR     AU1
AU3     LDX
        PLO     R8
        INC     R8
        GLO     R8
        XRI     13
        LBZ     AU4
        GLO     R8
        SMI     2
        LBNF    AU2
        SMI     4
        LBDF    AU2
        LDI     6
        PLO     R8
        LBR     AU2
AU4
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDN     RA
        LBNZ    AUX
        SEP     R4
        WORD    BUZZ
AUX     SEP     R5
CHKWIN  LDI     0
        PHI     R8
        LDI     2
        PLO     R8
CW1     GLO     R8
        SEP     R4
        WORD    PCNT
        STR     R2
        GHI     R8
        ADD
        PHI     R8
        INC     R8
        GLO     R8
        XRI     6
        LBNZ    CW1
        GHI     R8
        XRI     52
        LBNZ    CWX
        LDI     HIGH (WON)
        PHI     RA
        LDI     LOW (WON)
        PLO     RA
        LDI     1
        STR     RA
CWX     SEP     R5
DOUNDO
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDN     RA
        LBNZ    UD1
        SEP     R4
        WORD    BUZZ
        SEP     R5
UD1
        LDI     146
        PHI     RC
        LDI     0
        PLO     RC
        LDI     144
        PHI     RD
        LDI     0
        PLO     RD
        LDI     1
        PHI     RE
        LDI     177
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    ALLP
        SEP     R4
        WORD    PANEL
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     34
        PHI     RC
        LDI     8
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        SEP     R5
ALLP    LDI     0
        PLO     R8
AP1     GLO     R8
        STXD
        GLO     R8
        SEP     R4
        WORD    DRAWP
        IRX
        LDX
        PLO     R8
        INC     R8
        GLO     R8
        XRI     13
        LBNZ    AP1
        SEP     R5
DEAL
        LDI     144
        PHI     RD
        LDI     0
        PLO     RD
        LDI     1
        PHI     RE
        LDI     177
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (PEND)
        PHI     RD
        LDI     LOW (PEND)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     7
        PLO     RE
        LDI     4
        SEP     R4
        WORD    FILL
        LDI     0
        PLO     R8
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     0
        STR     RA
DL1     GLO     R8
        SEP     R4
        WORD    PUSH
        INC     R8
        GLO     R8
        XRI     52
        LBNZ    DL1
        LDI     51
        PLO     R8
DL2
        SEP     R4
        WORD    RAND
        ANI     3FH
        PLO     R9
        GLO     R8
        STR     R2
        GLO     R9
        SD
        LBNF    DL2
        LDI     144
        PHI     RB
        LDI     0
        PLO     RB
        GLO     R8
        STR     R2
        GLO     RB
        ADD
        PLO     RC
        GHI     RB
        PHI     RC
        GLO     R9
        STR     R2
        GLO     RB
        ADD
        PLO     RD
        GHI     RB
        PHI     RD
        LDN     RC
        PLO     R7
        LDN     RD
        STR     RC
        GLO     R7
        STR     RD
        DEC     R8
        GLO     R8
        LBNZ    DL2
        LDI     0
        PLO     R8
DL3     GLO     R8
        PHI     R8
DL4
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    POP
        PLO     R9
        GHI     R8
        LBNZ    DL5
        GLO     R9
        ORI     40H
        PLO     R9
DL5     GLO     R8
        ADI     6
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R9
        SEP     R4
        WORD    PUSH
        GHI     R8
        LBZ     DL6
        SMI     1
        PHI     R8
        LBR     DL4
DL6     INC     R8
        GLO     R8
        XRI     7
        LBNZ    DL3
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDI     6
        STR     RA
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (SC2)
        PHI     RA
        LDI     LOW (SC2)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (WON)
        PHI     RA
        LDI     LOW (WON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
CURLR   PLO     R9
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    CL5
        GLO     R9
        XRI     K_LEFT
        LBNZ    CL2
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        LBZ     CLX
        SMI     1
        STR     RA
        LBR     CLX
CL2
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        XRI     5
        LBZ     CLX
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     CLX
CL5     GLO     R9
        XRI     K_LEFT
        LBNZ    CL6
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        XRI     6
        LBZ     CLX
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     CLX
CL6
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        XRI     12
        LBZ     CLX
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
CLX     SEP     R5
CURUD   PLO     R9
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    CU5
        GLO     R9
        XRI     K_DOWN
        LBNZ    CUX
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     LOW COLKT
        PLO     RA
        LDI     HIGH COLKT
        PHI     RA
        LDN     RA
        ADI     6
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
CU5     GLO     R9
        XRI     K_UP
        LBNZ    CUX
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SMI     6
        ADI     LOW UPT
        PLO     RA
        LDI     HIGH UPT
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
CUX     SEP     R5
ENTER
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        LBNZ    EN1
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    DRAW
        SEP     R5
EN1
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    EN3
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        XRI     0FFH
        LBZ     ENB
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOPC
        ANI     40H
        LBZ     ENB
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     42
        PHI     RC
        LDI     2
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R5
ENB
        SEP     R4
        WORD    BUZZ
        SEP     R5
EN3
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    EN4
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R5
EN4
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SRC)
        PHI     RA
        LDI     LOW (SRC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DST)
        PHI     RA
        LDI     LOW (DST)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    TRYMOVE
        LBNZ    ENX
        SEP     R4
        WORD    BUZZ
ENX     SEP     R5
FELTFILL
        LDI     HIGH (PAGE)
        PHI     RD
        LDI     LOW (PAGE)
        PLO     RD
        LDI     3
        PHI     RE
        LDI     192
        PLO     RE
        LDI     124
        SEP     R4
        WORD    FILL
        LDI     HIGH (BGBUF)
        PHI     RD
        LDI     LOW (BGBUF)
        PLO     RD
        LDI     3
        PHI     RE
        LDI     192
        PLO     RE
        LDI     124
        SEP     R4
        WORD    FILL
        SEP     R5
BLANKPAN
        LDI     0
        PLO     R8
BP1     GLO     R8
        PHI     RE
        LDI     29
        PLO     RE
BP2     LDI     20H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     40
        LBNZ    BP2
        INC     R8
        GLO     R8
        XRI     24
        LBNZ    BP1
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
        LDI     56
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
        WORD    FELTFILL
        LDI     1
        PHI     RE
        LDI     12
        PLO     RE
        LDI     142
        SEP     R1
        LDI     1
        PHI     RE
        LDI     13
        PLO     RE
        LDI     129
        SEP     R1
        LDI     1
        PHI     RE
        LDI     14
        PLO     RE
        LDI     226
        SEP     R1
        LDI     2
        PHI     RE
        LDI     12
        PLO     RE
        LDI     143
        SEP     R1
        LDI     2
        PHI     RE
        LDI     13
        PLO     RE
        LDI     227
        SEP     R1
        LDI     2
        PHI     RE
        LDI     14
        PLO     RE
        LDI     144
        SEP     R1
        LDI     3
        PHI     RE
        LDI     12
        PLO     RE
        LDI     145
        SEP     R1
        LDI     3
        PHI     RE
        LDI     13
        PLO     RE
        LDI     146
        SEP     R1
        LDI     3
        PHI     RE
        LDI     14
        PLO     RE
        LDI     147
        SEP     R1
        LDI     1
        PHI     RE
        LDI     15
        PLO     RE
        LDI     220
        SEP     R1
        LDI     1
        PHI     RE
        LDI     16
        PLO     RE
        LDI     219
        SEP     R1
        LDI     1
        PHI     RE
        LDI     17
        PLO     RE
        LDI     228
        SEP     R1
        LDI     2
        PHI     RE
        LDI     15
        PLO     RE
        LDI     221
        SEP     R1
        LDI     2
        PHI     RE
        LDI     16
        PLO     RE
        LDI     229
        SEP     R1
        LDI     2
        PHI     RE
        LDI     17
        PLO     RE
        LDI     222
        SEP     R1
        LDI     3
        PHI     RE
        LDI     15
        PLO     RE
        LDI     223
        SEP     R1
        LDI     3
        PHI     RE
        LDI     16
        PLO     RE
        LDI     224
        SEP     R1
        LDI     3
        PHI     RE
        LDI     17
        PLO     RE
        LDI     225
        SEP     R1
        LDI     1
        PHI     RE
        LDI     18
        PLO     RE
        LDI     220
        SEP     R1
        LDI     1
        PHI     RE
        LDI     19
        PLO     RE
        LDI     159
        SEP     R1
        LDI     1
        PHI     RE
        LDI     20
        PLO     RE
        LDI     230
        SEP     R1
        LDI     2
        PHI     RE
        LDI     18
        PLO     RE
        LDI     221
        SEP     R1
        LDI     2
        PHI     RE
        LDI     19
        PLO     RE
        LDI     231
        SEP     R1
        LDI     2
        PHI     RE
        LDI     20
        PLO     RE
        LDI     222
        SEP     R1
        LDI     3
        PHI     RE
        LDI     18
        PLO     RE
        LDI     223
        SEP     R1
        LDI     3
        PHI     RE
        LDI     19
        PLO     RE
        LDI     224
        SEP     R1
        LDI     3
        PHI     RE
        LDI     20
        PLO     RE
        LDI     225
        SEP     R1
        LDI     1
        PHI     RE
        LDI     21
        PLO     RE
        LDI     142
        SEP     R1
        LDI     1
        PHI     RE
        LDI     22
        PLO     RE
        LDI     139
        SEP     R1
        LDI     1
        PHI     RE
        LDI     23
        PLO     RE
        LDI     232
        SEP     R1
        LDI     2
        PHI     RE
        LDI     21
        PLO     RE
        LDI     143
        SEP     R1
        LDI     2
        PHI     RE
        LDI     22
        PLO     RE
        LDI     233
        SEP     R1
        LDI     2
        PHI     RE
        LDI     23
        PLO     RE
        LDI     144
        SEP     R1
        LDI     3
        PHI     RE
        LDI     21
        PLO     RE
        LDI     145
        SEP     R1
        LDI     3
        PHI     RE
        LDI     22
        PLO     RE
        LDI     146
        SEP     R1
        LDI     3
        PHI     RE
        LDI     23
        PLO     RE
        LDI     147
        SEP     R1
        LDI     1
        PHI     RE
        LDI     24
        PLO     RE
        LDI     142
        SEP     R1
        LDI     1
        PHI     RE
        LDI     25
        PLO     RE
        LDI     138
        SEP     R1
        LDI     1
        PHI     RE
        LDI     26
        PLO     RE
        LDI     226
        SEP     R1
        LDI     2
        PHI     RE
        LDI     24
        PLO     RE
        LDI     143
        SEP     R1
        LDI     2
        PHI     RE
        LDI     25
        PLO     RE
        LDI     227
        SEP     R1
        LDI     2
        PHI     RE
        LDI     26
        PLO     RE
        LDI     144
        SEP     R1
        LDI     3
        PHI     RE
        LDI     24
        PLO     RE
        LDI     145
        SEP     R1
        LDI     3
        PHI     RE
        LDI     25
        PLO     RE
        LDI     146
        SEP     R1
        LDI     3
        PHI     RE
        LDI     26
        PLO     RE
        LDI     147
        SEP     R1
        LDI     HIGH (TQ15)
        PHI     RB
        LDI     LOW (TQ15)
        PLO     RB
        LDI     5
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ16)
        PHI     RB
        LDI     LOW (TQ16)
        PLO     RB
        LDI     7
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ17)
        PHI     RB
        LDI     LOW (TQ17)
        PLO     RB
        LDI     8
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ18)
        PHI     RB
        LDI     LOW (TQ18)
        PLO     RB
        LDI     9
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ19)
        PHI     RB
        LDI     LOW (TQ19)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ20)
        PHI     RB
        LDI     LOW (TQ20)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ21)
        PHI     RB
        LDI     LOW (TQ21)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     7
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ22)
        PHI     RB
        LDI     LOW (TQ22)
        PLO     RB
        LDI     14
        PHI     RE
        LDI     7
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ23)
        PHI     RB
        LDI     LOW (TQ23)
        PLO     RB
        LDI     15
        PHI     RE
        LDI     7
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ24)
        PHI     RB
        LDI     LOW (TQ24)
        PLO     RB
        LDI     16
        PHI     RE
        LDI     7
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ25)
        PHI     RB
        LDI     LOW (TQ25)
        PLO     RB
        LDI     17
        PHI     RE
        LDI     7
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ26)
        PHI     RB
        LDI     LOW (TQ26)
        PLO     RB
        LDI     18
        PHI     RE
        LDI     7
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ27)
        PHI     RB
        LDI     LOW (TQ27)
        PLO     RB
        LDI     19
        PHI     RE
        LDI     7
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ28)
        PHI     RB
        LDI     LOW (TQ28)
        PLO     RB
        LDI     21
        PHI     RE
        LDI     13
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ29)
        PHI     RB
        LDI     LOW (TQ29)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     10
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
TW1
        SEP     R4
        WORD    FRAME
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
        XRI     'M'
        LBNZ    TW1
        SEP     R4
        WORD    TOGSND
        LBR     TW1
NEWGAME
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
        WORD    FELTFILL
        SEP     R4
        WORD    BLANKPAN
        SEP     R4
        WORD    DEAL
        SEP     R4
        WORD    ALLP
        SEP     R4
        WORD    PANELT
        SEP     R4
        WORD    MARKS
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     32
        PHI     RC
        LDI     16
        PLO     RC
        LDI     12
        SEP     R4
        WORD    SOUND
MAIN
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     MAIN
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        XRI     K_LEFT
        LBZ     KLR
        GLO     R9
        XRI     K_RIGHT
        LBZ     KLR
        GLO     R9
        XRI     K_UP
        LBZ     KUD
        GLO     R9
        XRI     K_DOWN
        LBZ     KUD
        GLO     R9
        XRI     K_CR
        LBZ     KRET
        GLO     R9
        XRI     20H
        LBZ     KSP
        GLO     R9
        XRI     5FH
        LBZ     KSP
        GLO     R9
        XRI     'H'
        LBZ     KH
        GLO     R9
        XRI     'A'
        LBZ     KA
        GLO     R9
        XRI     'U'
        LBZ     KU
        GLO     R9
        XRI     'N'
        LBZ     NEWGAME
        GLO     R9
        XRI     'M'
        LBZ     KM
        GLO     R9
        SMI     '1'
        LBNF    MAIN
        SMI     7
        LBDF    MAIN
        GLO     R9
        SMI     '1'-6
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     MK
KLR     GLO     R9
        SEP     R4
        WORD    CURLR
        LBR     MK
KUD     GLO     R9
        SEP     R4
        WORD    CURUD
        LBR     MK
KRET
        SEP     R4
        WORD    ENTER
        LBR     MK
KSP
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    DRAW
        LBR     MK
KH
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    HOME
        LBNZ    MK
        SEP     R4
        WORD    BUZZ
        LBR     MK
KA
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    AUTO
        LBR     MK
KU
        SEP     R4
        WORD    DOUNDO
        LBR     MK
KM
        SEP     R4
        WORD    TOGSND
        SEP     R4
        WORD    SHOWSND
MK
        SEP     R4
        WORD    MARKS
        LDI     HIGH (WON)
        PHI     RA
        LDI     LOW (WON)
        PLO     RA
        LDN     RA
        LBZ     MAIN
        LDI     HIGH (TQ30)
        PHI     RB
        LDI     LOW (TQ30)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     5
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ31)
        PHI     RB
        LDI     LOW (TQ31)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     5
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ32)
        PHI     RB
        LDI     LOW (TQ32)
        PLO     RB
        LDI     12
        PHI     RE
        LDI     5
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ33)
        PHI     RB
        LDI     LOW (TQ33)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     5
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     28
        PHI     RC
        LDI     8
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
        LDI     10
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     24
        PHI     RC
        LDI     8
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
        LDI     10
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     20
        PHI     RC
        LDI     8
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
        LDI     10
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     16
        PHI     RC
        LDI     16
        PLO     RC
        LDI     24
        SEP     R4
        WORD    SOUND
        LDI     26
        SEP     R4
        WORD    WAITF
WIN1
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     WIN1
        XRI     K_ESC
        LBZ     TITLE
        LBR     NEWGAME
TUNE    BYTE    0
RANKT   BYTE    000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 00AH, 00BH, 00CH, 000H, 001H, 002H
        BYTE    003H, 004H, 005H, 006H, 007H, 008H, 009H, 00AH, 00BH, 00CH, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    006H, 007H, 008H, 009H, 00AH, 00BH, 00CH, 000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H
        BYTE    009H, 00AH, 00BH, 00CH
SUITT   BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 002H, 002H, 002H, 002H, 002H, 002H
        BYTE    002H, 002H, 002H, 002H, 002H, 002H, 002H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H
        BYTE    003H, 003H, 003H, 003H
REDT    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H
FACET   BYTE    08EH, 081H, 0E2H, 08FH, 0E3H, 090H, 091H, 092H, 093H, 08EH, 082H, 0E2H, 08FH, 0E3H, 090H, 091H
        BYTE    092H, 093H, 08EH, 083H, 0E2H, 08FH, 0E3H, 090H, 091H, 092H, 093H, 08EH, 084H, 0E2H, 08FH, 0E3H
        BYTE    090H, 091H, 092H, 093H, 08EH, 085H, 0E2H, 08FH, 0E3H, 090H, 091H, 092H, 093H, 08EH, 086H, 0E2H
        BYTE    08FH, 0E3H, 090H, 091H, 092H, 093H, 08EH, 087H, 0E2H, 08FH, 0E3H, 090H, 091H, 092H, 093H, 08EH
        BYTE    088H, 0E2H, 08FH, 0E3H, 090H, 091H, 092H, 093H, 08EH, 089H, 0E2H, 08FH, 0E3H, 090H, 091H, 092H
        BYTE    093H, 08EH, 08AH, 0E2H, 08FH, 0E3H, 090H, 091H, 092H, 093H, 08EH, 08BH, 0E2H, 08FH, 0E3H, 090H
        BYTE    091H, 092H, 093H, 08EH, 08CH, 0E2H, 08FH, 0E3H, 090H, 091H, 092H, 093H, 08EH, 08DH, 0E2H, 08FH
        BYTE    0E3H, 090H, 091H, 092H, 093H, 0DCH, 094H, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 095H
        BYTE    0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 096H, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H
        BYTE    0DCH, 097H, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 098H, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH
        BYTE    0E0H, 0E1H, 0DCH, 099H, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09AH, 0E4H, 0DDH, 0E5H
        BYTE    0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09BH, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09CH, 0E4H
        BYTE    0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09DH, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH
        BYTE    09EH, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09FH, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H
        BYTE    0E1H, 0DCH, 0DBH, 0E4H, 0DDH, 0E5H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 094H, 0E6H, 0DDH, 0E7H, 0DEH
        BYTE    0DFH, 0E0H, 0E1H, 0DCH, 095H, 0E6H, 0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 096H, 0E6H, 0DDH
        BYTE    0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 097H, 0E6H, 0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 098H
        BYTE    0E6H, 0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 099H, 0E6H, 0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H
        BYTE    0DCH, 09AH, 0E6H, 0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09BH, 0E6H, 0DDH, 0E7H, 0DEH, 0DFH
        BYTE    0E0H, 0E1H, 0DCH, 09CH, 0E6H, 0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09DH, 0E6H, 0DDH, 0E7H
        BYTE    0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09EH, 0E6H, 0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 09FH, 0E6H
        BYTE    0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 0DCH, 0DBH, 0E6H, 0DDH, 0E7H, 0DEH, 0DFH, 0E0H, 0E1H, 08EH
        BYTE    081H, 0E8H, 08FH, 0E9H, 090H, 091H, 092H, 093H, 08EH, 082H, 0E8H, 08FH, 0E9H, 090H, 091H, 092H
        BYTE    093H, 08EH, 083H, 0E8H, 08FH, 0E9H, 090H, 091H, 092H, 093H, 08EH, 084H, 0E8H, 08FH, 0E9H, 090H
        BYTE    091H, 092H, 093H, 08EH, 085H, 0E8H, 08FH, 0E9H, 090H, 091H, 092H, 093H, 08EH, 086H, 0E8H, 08FH
        BYTE    0E9H, 090H, 091H, 092H, 093H, 08EH, 087H, 0E8H, 08FH, 0E9H, 090H, 091H, 092H, 093H, 08EH, 088H
        BYTE    0E8H, 08FH, 0E9H, 090H, 091H, 092H, 093H, 08EH, 089H, 0E8H, 08FH, 0E9H, 090H, 091H, 092H, 093H
        BYTE    08EH, 08AH, 0E8H, 08FH, 0E9H, 090H, 091H, 092H, 093H, 08EH, 08BH, 0E8H, 08FH, 0E9H, 090H, 091H
        BYTE    092H, 093H, 08EH, 08CH, 0E8H, 08FH, 0E9H, 090H, 091H, 092H, 093H, 08EH, 08DH, 0E8H, 08FH, 0E9H
        BYTE    090H, 091H, 092H, 093H
BACKT   BYTE    0EAH, 0EBH, 0ECH, 0EDH, 0EEH, 0EFH, 0F0H, 0F1H, 0F2H
EMPTYT  BYTE    073H, 074H, 075H, 076H, 077H, 078H, 079H, 07AH, 07BH
FELTT   BYTE    07CH, 07CH, 07CH
XCOLT   BYTE    001H, 005H, 009H, 00DH, 011H, 015H, 019H
COLKT   BYTE    000H, 001H, 003H, 004H, 005H, 006H, 000H, 001H, 002H, 003H, 004H, 005H, 006H
UPT     BYTE    000H, 001H, 001H, 002H, 003H, 004H, 005H
POW4    WORD    1000, 100, 10, 1
TQ0      TEXT    "M SOUND ON "
        BYTE    0
TQ1      TEXT    "M SOUND OFF"
        BYTE    0
TQ2      TEXT    "PATIENCE"
        BYTE    0
TQ3      TEXT    "SCORE"
        BYTE    0
TQ4      TEXT    "MOVES"
        BYTE    0
TQ5      TEXT    "STOCK"
        BYTE    0
TQ6      TEXT    "ARROWS MOVE"
        BYTE    0
TQ7      TEXT    "1-7 COLUMN"
        BYTE    0
TQ8      TEXT    "RET SELECT"
        BYTE    0
TQ9      TEXT    "SPACE DRAW"
        BYTE    0
TQ10     TEXT    "H SEND HOME"
        BYTE    0
TQ11     TEXT    "A ALL HOME"
        BYTE    0
TQ12     TEXT    "U UNDO"
        BYTE    0
TQ13     TEXT    "N NEW DEAL"
        BYTE    0
TQ14     TEXT    "ESC QUIT"
        BYTE    0
TQ15     TEXT    "PATIENCE"
        BYTE    0
TQ16     TEXT    " BUILD FOUR HOME PILES, ACE TO KING "
        BYTE    0
TQ17     TEXT    " ONE SUIT EACH. ON THE SEVEN       "
        BYTE    0
TQ18     TEXT    " COLUMNS, PLACE CARDS DOWNWARD IN  "
        BYTE    0
TQ19     TEXT    " ALTERNATE COLORS. ONLY A KING MAY "
        BYTE    0
TQ20     TEXT    " START AN EMPTY COLUMN.            "
        BYTE    0
TQ21     TEXT    " ARROWS     MOVE THE POINTER "
        BYTE    0
TQ22     TEXT    " RETURN     TAKE / PUT DOWN  "
        BYTE    0
TQ23     TEXT    " SPACE      DRAW A CARD      "
        BYTE    0
TQ24     TEXT    " H  SEND HOME   A  ALL HOME "
        BYTE    0
TQ25     TEXT    " U  UNDO        N  NEW DEAL "
        BYTE    0
TQ26     TEXT    " 1-7  JUMP TO A COLUMN      "
        BYTE    0
TQ27     TEXT    " M  SOUND       ESC  QUIT   "
        BYTE    0
TQ28     TEXT    " SPACE  DEAL "
        BYTE    0
TQ29     TEXT    " ESC  BACK TO BASIC "
        BYTE    0
TQ30     TEXT    "                  "
        BYTE    0
TQ31     TEXT    "     YOU WIN!     "
        BYTE    0
TQ32     TEXT    "  SPACE NEW DEAL  "
        BYTE    0
TQ33     TEXT    "                  "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0FFH, 0C0H, 0DCH, 0F6H, 0F6H, 0FEH, 0F6H, 0F6H
        BYTE    0FFH, 0C0H, 0FCH, 0C6H, 0DCH, 0F0H, 0F0H, 0FEH, 0FFH, 0C0H, 0FCH, 0C6H, 0DCH, 0C6H, 0C6H, 0FCH
        BYTE    0FFH, 0C0H, 0F6H, 0F6H, 0F6H, 0FEH, 0C6H, 0C6H, 0FFH, 0C0H, 0FEH, 0F0H, 0FCH, 0C6H, 0C6H, 0FCH
        BYTE    0FFH, 0C0H, 0DCH, 0F0H, 0FCH, 0F6H, 0F6H, 0DCH, 0FFH, 0C0H, 0FEH, 0C6H, 0CCH, 0D8H, 0D8H, 0D8H
        BYTE    0FFH, 0C0H, 0DCH, 0F6H, 0DCH, 0F6H, 0F6H, 0DCH, 0FFH, 0C0H, 0DCH, 0F6H, 0F6H, 0DEH, 0C6H, 0DCH
        BYTE    0FFH, 0C0H, 0EEH, 0EAH, 0EAH, 0EAH, 0EAH, 0EEH, 0FFH, 0C0H, 0CEH, 0C6H, 0C6H, 0C6H, 0F6H, 0DCH
        BYTE    0FFH, 0C0H, 0DCH, 0F6H, 0F6H, 0F6H, 0DCH, 0C6H, 0FFH, 0C0H, 0F6H, 0F6H, 0FCH, 0FCH, 0F6H, 0F6H
        BYTE    0DFH, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H
        BYTE    0C1H, 0C1H, 0C1H, 0C1H, 0C1H, 0C1H, 0C1H, 0C1H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0DFH, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FFH, 0C0H, 0C0H, 0C1H, 0C1H, 0C1H, 0C1H, 0C1H, 0FEH, 0C0H, 0C0H
        BYTE    03FH, 000H, 01CH, 036H, 036H, 03EH, 036H, 036H, 03FH, 000H, 03CH, 006H, 01CH, 030H, 030H, 03EH
        BYTE    03FH, 000H, 03CH, 006H, 01CH, 006H, 006H, 03CH, 03FH, 000H, 036H, 036H, 036H, 03EH, 006H, 006H
        BYTE    03FH, 000H, 03EH, 030H, 03CH, 006H, 006H, 03CH, 03FH, 000H, 01CH, 030H, 03CH, 036H, 036H, 01CH
        BYTE    03FH, 000H, 03EH, 006H, 00CH, 018H, 018H, 018H, 03FH, 000H, 01CH, 036H, 01CH, 036H, 036H, 01CH
        BYTE    03FH, 000H, 01CH, 036H, 036H, 01EH, 006H, 01CH, 03FH, 000H, 02EH, 02AH, 02AH, 02AH, 02AH, 02EH
        BYTE    03FH, 000H, 00EH, 006H, 006H, 006H, 036H, 01CH, 03FH, 000H, 01CH, 036H, 036H, 036H, 01CH, 006H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    0C2H, 0C4H, 0C8H, 0C8H, 0C8H, 0C4H, 0C2H, 0C0H, 0C8H, 0C4H, 0C2H, 0C2H, 0C2H, 0C4H, 0C8H, 0C0H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0C4H, 0C8H, 0C0H, 0C0H, 0C0H, 0C0H, 0DFH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0CCH, 0C0H, 0C0H, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0C0H, 0C0H
        BYTE    0CEH, 0D1H, 0D3H, 0D5H, 0D9H, 0D1H, 0CEH, 0C0H, 0C4H, 0CCH, 0C4H, 0C4H, 0C4H, 0C4H, 0CEH, 0C0H
        BYTE    0CEH, 0D1H, 0C1H, 0C2H, 0C4H, 0C8H, 0DFH, 0C0H, 0DFH, 0C2H, 0C4H, 0C2H, 0C1H, 0D1H, 0CEH, 0C0H
        BYTE    0C2H, 0C6H, 0CAH, 0D2H, 0DFH, 0C2H, 0C2H, 0C0H, 0DFH, 0D0H, 0DEH, 0C1H, 0C1H, 0D1H, 0CEH, 0C0H
        BYTE    0C6H, 0C8H, 0D0H, 0DEH, 0D1H, 0D1H, 0CEH, 0C0H, 0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0C8H, 0C8H, 0C0H
        BYTE    0CEH, 0D1H, 0D1H, 0CEH, 0D1H, 0D1H, 0CEH, 0C0H, 0CEH, 0D1H, 0D1H, 0CFH, 0C1H, 0C2H, 0CCH, 0C0H
        BYTE    0C0H, 0CCH, 0CCH, 0C0H, 0CCH, 0CCH, 0C0H, 0C0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0CEH, 0D1H, 0C1H, 0C2H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0CEH, 0D1H, 0D1H, 0DFH, 0D1H, 0D1H, 0D1H, 0C0H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 03FH, 000H, 036H, 036H, 03CH, 03CH, 036H, 036H
        BYTE    01FH, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 020H, 020H, 020H, 020H, 020H, 01FH, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 03FH, 000H, 000H, 001H, 001H, 001H, 001H, 001H, 03EH, 000H, 000H
        BYTE    0FEH, 0C1H, 0C9H, 0DDH, 0FFH, 0C9H, 0DDH, 0C1H, 0C0H, 0CCH, 0DEH, 0FFH, 0FFH, 0CCH, 0DEH, 0C0H
        BYTE    03EH, 001H, 015H, 03FH, 03FH, 01DH, 009H, 001H, 000H, 012H, 03FH, 03FH, 01EH, 00CH, 000H, 000H
        BYTE    03EH, 001H, 009H, 01DH, 03FH, 01DH, 009H, 001H, 000H, 00CH, 01EH, 03FH, 01EH, 00CH, 000H, 000H
        BYTE    0FEH, 0C1H, 0DDH, 0DDH, 0FFH, 0FFH, 0C9H, 0C1H, 0C0H, 0CCH, 0DEH, 0DEH, 0FFH, 0EDH, 0CCH, 0C0H
        BYTE    05FH, 060H, 06AH, 065H, 06AH, 065H, 06AH, 065H, 07FH, 040H, 06AH, 055H, 06AH, 055H, 06AH, 055H
        BYTE    07EH, 041H, 069H, 055H, 069H, 055H, 069H, 055H, 06AH, 065H, 06AH, 065H, 06AH, 065H, 06AH, 065H
        BYTE    06AH, 055H, 06AH, 055H, 06AH, 055H, 06AH, 055H, 069H, 055H, 069H, 055H, 069H, 055H, 069H, 055H
        BYTE    06AH, 065H, 06AH, 065H, 060H, 05FH, 040H, 040H, 06AH, 055H, 06AH, 055H, 040H, 07FH, 040H, 040H
        BYTE    069H, 055H, 069H, 055H, 041H, 07EH, 040H, 040H, 095H, 080H, 0A0H, 080H, 0A0H, 080H, 0A0H, 080H
        BYTE    0AAH, 080H, 080H, 080H, 080H, 080H, 080H, 080H, 0AAH, 080H, 081H, 080H, 081H, 080H, 081H, 080H
        BYTE    0A0H, 080H, 0A0H, 080H, 0A0H, 080H, 0A0H, 080H, 080H, 080H, 080H, 080H, 080H, 080H, 080H, 080H
        BYTE    081H, 080H, 081H, 080H, 081H, 080H, 081H, 080H, 0A0H, 080H, 0A0H, 080H, 095H, 080H, 080H, 080H
        BYTE    080H, 080H, 080H, 080H, 0AAH, 080H, 080H, 080H, 081H, 080H, 081H, 080H, 0AAH, 080H, 080H, 080H
        BYTE    040H, 040H, 040H, 041H, 040H, 040H, 040H, 040H, 080H, 0A0H, 0B8H, 0BEH, 0B8H, 0A0H, 080H, 080H
        BYTE    000H, 018H, 03CH, 03CH, 018H, 000H, 000H, 000H, 0C0H, 0E0H, 0F0H, 0F8H, 0F0H, 0E0H, 0C0H, 0C0H
        END

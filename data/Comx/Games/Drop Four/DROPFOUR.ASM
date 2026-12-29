;=====================================================================
; DROPFOUR.ASM - DROP FOUR for the COMX-35 (1802 machine code, A18 syntax)
; An original four-in-a-row game: code, graphics and sound all new.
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
B       EQU     0AB00H
WM      EQU     0AB2AH
COL     EQU     0AB54H
OCOL    EQU     0AB55H
TURN    EQU     0AB56H
MODE    EQU     0AB57H
LEVEL   EQU     0AB58H
FIRST   EQU     0AB59H
W1      EQU     0AB5AH
W2      EQU     0AB5BH
WD      EQU     0AB5CH
MOVES   EQU     0AB5DH
FTIM    EQU     0AB5EH
FLT     EQU     0AB5FH
DONE    EQU     0AB60H
PHASE   EQU     0AB61H
TI      EQU     0AB62H
TT      EQU     0AB63H
TA      EQU     0AB64H
TB      EQU     0AB65H
TC      EQU     0AB66H
TD      EQU     0AB67H
TE      EQU     0AB68H
TF      EQU     0AB69H
RR      EQU     0AB6AH
CC      EQU     0AB6BH
DR      EQU     0AB6CH
DC      EQU     0AB6DH
PP      EQU     0AB6EH
CNT     EQU     0AB6FH
BEST    EQU     0AB70H
BCOL    EQU     0AB71H
SC      EQU     0AB72H
LOOPI   EQU     0AB73H
LOOPJ   EQU     0AB74H
DIRN    EQU     0AB75H
HOVER   EQU     0AB76H
SAVI    EQU     0AB77H
SCORE   EQU     0AB78H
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
        LDI     HIGH (MODE)
        PHI     RA
        LDI     LOW (MODE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDI     2
        STR     RA
        LBR     TITLE
SPR     GLO     RE
        PLO     RF
SPR1    GHI     R9
        PLO     R8
        GLO     RF
        PLO     RE
SPR2    GLO     RE
        SMI     40
        LBDF    SPR5
        GHI     RE
        SMI     24
        LBDF    SPR5
        GLO     R9
        LBZ     SPR3
        SMI     1
        LBZ     SPRD
        LDI     1
        PHI     R7
        LDA     RB
        LBR     SPR4
SPRD    LDI     0
        PHI     R7
        LDA     RB
        LBR     SPR4
SPR3    LDI     0
        PHI     R7
SPR4    SEP     R1
        LBR     SPR6
SPR5    GLO     R9
        LBZ     SPR6
        INC     RB
SPR6    INC     RE
        DEC     R8
        GLO     R8
        LBNZ    SPR2
        GHI     RE
        ADI     1
        PHI     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    SPR1
        SEP     R5
RUN     PLO     R9
RUN1    LDI     1
        PHI     R7
        GLO     R9
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    RUN1
        SEP     R5
RUNS    LDA     RB
        XRI     0FFH
        LBZ     RSX
        XRI     0FFH
        PHI     RE
        LDA     RB
        PLO     RE
        LDA     RB
        PLO     R8
        LDA     RB
        PHI     R9
        LDA     RB
        PLO     R9
RS1     LDI     1
        PHI     R7
        GHI     R9
        SEP     R1
        GLO     R9
        STR     R2
        GHI     R9
        PLO     R9
        LDN     R2
        PHI     R9
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    RS1
        LBR     RUNS
RSX     SEP     R5
NUMN    LDA     RB
        PHI     RF
        LDA     RB
        PLO     RF
        LDI     0
        PHI     R9
NN2     GLO     R8
        STR     R2
        GLO     RF
        SD
        PLO     R7
        GHI     R8
        STR     R2
        GHI     RF
        SDB
        LBNF    NN3
        PHI     R8
        GLO     R7
        PLO     R8
        GHI     R9
        ADI     1
        PHI     R9
        LBR     NN2
NN3     LDI     0
        PHI     R7
        GHI     R9
        ADI     0B0H
        SEP     R1
        INC     RE
        DEC     R9
        GLO     R9
        LBNZ    NUMN
        SEP     R5
ADDSC   STR     R2
        LDI     HIGH (SCORE+1)
        PHI     RA
        LDI     LOW (SCORE+1)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        DEC     RA
        LDN     RA
        ADCI    0
        STR     RA
        SEP     R5
RNDN    PLO     RF
        SEP     R4
        WORD    RAND
        ANI     7FH
        PLO     R7
RN1     GLO     R7
        STR     R2
        GLO     RF
        SD
        LBNF    RN2
        PLO     R7
        LBR     RN1
RN2     GLO     R7
        SEP     R5
CELL
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    CE9
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SMI     7
        LBDF    CE9
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        STR     R2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SD
        STR     R2
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        SEP     R5
CE9     LDI     0FFH
        SEP     R5
TOP
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDI     5
        STR     RA
TP1
        SEP     R4
        WORD    CELL
        LBZ     TP2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        XRI     0FFH
        LBNZ    TP1
        LDI     0FFH
        SEP     R5
TP2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SEP     R5
CNTDIR
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
CD1
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DC)
        PHI     RA
        LDI     LOW (DC)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CELL
        STR     R2
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    CD2
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     CD1
CD2
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        SEP     R5
LINE
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     LOW (DRT)
        PLO     RB
        LDI     HIGH (DRT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     LOW (DCT)
        PLO     RB
        LDI     HIGH (DCT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (DC)
        PHI     RA
        LDI     LOW (DC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CNTDIR
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        LDN     RA
        SDI     0
        PLO     R7
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DC)
        PHI     RA
        LDI     LOW (DC)
        PLO     RA
        LDN     RA
        SDI     0
        PLO     R7
        LDI     HIGH (DC)
        PHI     RA
        LDI     LOW (DC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CNTDIR
        STR     R2
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        ADD
        ADI     1
        SEP     R5
MAXL
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDI     0
        STR     RA
ML1
        SEP     R4
        WORD    LINE
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     1
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SM
        LBDF    ML2
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
ML2
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    ML1
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SEP     R5
DRAWC
        PLO     R7
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    ROOM
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDN     RA
        LBZ     DW2
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (WM)
        PLO     RB
        LDI     HIGH (WM)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     DW2
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDI     3
        STR     RA
DW2
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (D4ROW)
        PLO     RB
        LDI     HIGH (D4ROW)
        ADCI    0
        PHI     RB
        LDN     RB
        PHI     RE
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (D4COL)
        PLO     RB
        LDI     HIGH (D4COL)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     RE
DW9
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        STR     R2
        SHL
        ADD
        ADI     LOW (TILET)
        PLO     RB
        LDI     HIGH (TILET)
        ADCI    0
        PHI     RB
        LDI     4
        PHI     R9
        LDI     3
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
        SEP     R5
DISC    PHI     RE
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     2
        PLO     RE
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        STR     R2
        SHL
        ADD
        ADI     LOW (TILET)
        PLO     RB
        LDI     HIGH (TILET)
        ADCI    0
        PHI     RB
        LDI     4
        PHI     R9
        LDI     3
        PHI     R8
        LDI     1
        PLO     R9
        SEP     R4
        WORD    ROOM
        SEP     R4
        WORD    SPR
        SEP     R5
UNHOVER
        LDI     HIGH (OCOL)
        PHI     RA
        LDI     LOW (OCOL)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    UH1
        SEP     R5
UH1
        LDI     0
        PHI     RE
        LDI     0
        PLO     RE
        LDI     HIGH (OCOL)
        PHI     RA
        LDI     LOW (OCOL)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     2
        PLO     RE
        LDI     4
        PHI     R9
        LDI     3
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (OCOL)
        PHI     RA
        LDI     LOW (OCOL)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R5
SHOWHV
        SEP     R4
        WORD    UNHOVER
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     0
        SEP     R4
        WORD    DISC
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OCOL)
        PHI     RA
        LDI     LOW (OCOL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
DRAWALL
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
DA1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     42
        LBNZ    DA1
        SEP     R5
PANEL
        LDI     HIGH (TQ0)
        PHI     RB
        LDI     LOW (TQ0)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     32
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ1)
        PHI     RB
        LDI     LOW (TQ1)
        PLO     RB
        LDI     2
        PHI     RE
        LDI     32
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     4
        PHI     RE
        LDI     32
        PLO     RE
        LDI     234
        SEP     R1
        LDI     HIGH (TQ2)
        PHI     RB
        LDI     LOW (TQ2)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     34
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (W1)
        PHI     RA
        LDI     LOW (W1)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     5
        PHI     RE
        LDI     34
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     7
        PHI     RE
        LDI     32
        PLO     RE
        LDI     107
        SEP     R1
        LDI     HIGH (TQ3)
        PHI     RB
        LDI     LOW (TQ3)
        PLO     RB
        LDI     7
        PHI     RE
        LDI     34
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (W2)
        PHI     RA
        LDI     LOW (W2)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     8
        PHI     RE
        LDI     34
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     HIGH (TQ4)
        PHI     RB
        LDI     LOW (TQ4)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     32
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (WD)
        PHI     RA
        LDI     LOW (WD)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     11
        PHI     RE
        LDI     34
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     HIGH (TQ5)
        PHI     RB
        LDI     LOW (TQ5)
        PLO     RB
        LDI     14
        PHI     RE
        LDI     32
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ6)
        PHI     RB
        LDI     LOW (TQ6)
        PLO     RB
        LDI     15
        PHI     RE
        LDI     32
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ7)
        PHI     RB
        LDI     LOW (TQ7)
        PLO     RB
        LDI     16
        PHI     RE
        LDI     32
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ8)
        PHI     RB
        LDI     LOW (TQ8)
        PLO     RB
        LDI     17
        PHI     RE
        LDI     32
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ9)
        PHI     RB
        LDI     LOW (TQ9)
        PLO     RB
        LDI     18
        PHI     RE
        LDI     32
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ10)
        PHI     RB
        LDI     LOW (TQ10)
        PLO     RB
        LDI     19
        PHI     RE
        LDI     32
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
TURNMSG
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    TM2
        LDI     HIGH (TQ11)
        PHI     RB
        LDI     LOW (TQ11)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
TM2
        LDI     HIGH (TQ12)
        PHI     RB
        LDI     LOW (TQ12)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
DROP
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOP
        PLO     R7
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    UNHOVER
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
DR1
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        STR     R2
        SHL
        ADD
        ADI     4
        SEP     R4
        WORD    DISC
        LDI     2
        SEP     R4
        WORD    WAITF
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        XOR
        LBZ     DR2
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        STR     R2
        SHL
        ADD
        ADI     4
        SEP     R4
        WORD    DISC
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     DR1
DR2
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CELL
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (MOVES)
        PHI     RA
        LDI     LOW (MOVES)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     28
        PHI     RC
        LDI     4
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     3
        PHI     RC
        LDI     136
        PLO     RC
        LDI     2
        SEP     R4
        WORD    NOISE
        SEP     R5
MARKWIN
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDI     0
        STR     RA
MW1
        SEP     R4
        WORD    LINE
        SMI     4
        LBNF    MW5
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CELL
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (WM)
        PLO     RB
        LDI     HIGH (WM)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     LOW (DRT)
        PLO     RB
        LDI     HIGH (DRT)
        ADCI    0
        PHI     RB
        LDN     RB
        ADI     0
        PLO     R7
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     LOW (DCT)
        PLO     RB
        LDI     HIGH (DCT)
        ADCI    0
        PHI     RB
        LDN     RB
        ADI     0
        PLO     R7
        LDI     HIGH (DC)
        PHI     RA
        LDI     LOW (DC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
L1
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DC)
        PHI     RA
        LDI     LOW (DC)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CELL
        STR     R2
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    L2
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (WM)
        PLO     RB
        LDI     HIGH (WM)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LBR     L1
L2
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     LOW (DRT)
        PLO     RB
        LDI     HIGH (DRT)
        ADCI    0
        PHI     RB
        LDN     RB
        SDI     0
        PLO     R7
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     LOW (DCT)
        PLO     RB
        LDI     HIGH (DCT)
        ADCI    0
        PHI     RB
        LDN     RB
        SDI     0
        PLO     R7
        LDI     HIGH (DC)
        PHI     RA
        LDI     LOW (DC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
L3
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DC)
        PHI     RA
        LDI     LOW (DC)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CELL
        STR     R2
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    L4
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (WM)
        PLO     RB
        LDI     HIGH (WM)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LBR     L3
L4
MW5
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    MW1
        SEP     R5
AI
        LDI     HIGH (BCOL)
        PHI     RA
        LDI     LOW (BCOL)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (BEST)
        PHI     RA
        LDI     LOW (BEST)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     3
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
L5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOP
        XRI     0FFH
        LBZ     L6
        XRI     0FFH
        PLO     R7
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MAXL
        SMI     4
        LBDF    AIW
L6
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     7
        LBNZ    L5
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     1
        LBZ     AI3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
L7
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOP
        XRI     0FFH
        LBZ     L8
        XRI     0FFH
        PLO     R7
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     3
        PLO     R7
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MAXL
        SMI     4
        LBDF    AIB
L8
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     7
        LBNZ    L7
AI3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
AI4
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOP
        XRI     0FFH
        LBZ     AI9
        XRI     0FFH
        PLO     R7
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (CENT)
        PLO     RB
        LDI     HIGH (CENT)
        ADCI    0
        PHI     RB
        LDN     RB
        ADI     64
        PLO     R7
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    AI5
        SEP     R4
        WORD    RAND
        ANI     7
        STR     R2
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        LBR     AI8
AI5
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MAXL
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     3
        PLO     R7
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MAXL
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     1
        STR     R2
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    AI8
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        LBZ     AI8
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CELL
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SAVI)
        PHI     RA
        LDI     LOW (SAVI)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     3
        PLO     R7
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MAXL
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (RR)
        PHI     RA
        LDI     LOW (RR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (SAVI)
        PHI     RA
        LDI     LOW (SAVI)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SMI     4
        LBNF    AI8
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        SMI     40
        PLO     R7
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        GLO     R7
        STR     RA
AI8
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BEST)
        PHI     RA
        LDI     LOW (BEST)
        PLO     RA
        LDN     RA
        SD
        LBNF    AI9
        LBZ     AI9
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BEST)
        PHI     RA
        LDI     LOW (BEST)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BCOL)
        PHI     RA
        LDI     LOW (BCOL)
        PLO     RA
        GLO     R7
        STR     RA
AI9
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     7
        LBNZ    AI4
        SEP     R5
AIW
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BCOL)
        PHI     RA
        LDI     LOW (BCOL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
AIB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BCOL)
        PHI     RA
        LDI     LOW (BCOL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
BEGIN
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
        SEP     R5
SHOW
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
        SEP     R5
FILLBG  PLO     RF
        LDI     HIGH (PAGE)
        PHI     RD
        LDI     LOW (PAGE)
        PLO     RD
        LDI     3
        PHI     RE
        LDI     192
        PLO     RE
        GLO     RF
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
        GLO     RF
        SEP     R4
        WORD    FILL
        SEP     R5
OPTIONS
        LDI     10
        PHI     RE
        LDI     4
        PLO     RE
        LDI     32
        SEP     R1
        LDI     11
        PHI     RE
        LDI     4
        PLO     RE
        LDI     32
        SEP     R1
        LDI     HIGH (MODE)
        PHI     RA
        LDI     LOW (MODE)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    OP1
        LDI     10
        PHI     RE
        LDI     4
        PLO     RE
        LDI     234
        SEP     R1
        LBR     OP2
OP1
        LDI     11
        PHI     RE
        LDI     4
        PLO     RE
        LDI     234
        SEP     R1
OP2
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    OP3
        LDI     HIGH (TQ13)
        PHI     RB
        LDI     LOW (TQ13)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
OP3
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    OP4
        LDI     HIGH (TQ14)
        PHI     RB
        LDI     LOW (TQ14)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
OP4
        LDI     HIGH (TQ15)
        PHI     RB
        LDI     LOW (TQ15)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
TITLE   LDI     HIGH STACK
        PHI     R2
        LDI     LOW STACK
        PLO     R2
        SEP     R4
        WORD    BEGIN
        LDI     20H
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (TQ16)
        PHI     RB
        LDI     LOW (TQ16)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     15
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ17)
        PHI     RB
        LDI     LOW (TQ17)
        PLO     RB
        LDI     3
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ18)
        PHI     RB
        LDI     LOW (TQ18)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ19)
        PHI     RB
        LDI     LOW (TQ19)
        PLO     RB
        LDI     5
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ20)
        PHI     RB
        LDI     LOW (TQ20)
        PLO     RB
        LDI     6
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ21)
        PHI     RB
        LDI     LOW (TQ21)
        PLO     RB
        LDI     7
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ22)
        PHI     RB
        LDI     LOW (TQ22)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ23)
        PHI     RB
        LDI     LOW (TQ23)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ24)
        PHI     RB
        LDI     LOW (TQ24)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ25)
        PHI     RB
        LDI     LOW (TQ25)
        PLO     RB
        LDI     16
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ26)
        PHI     RB
        LDI     LOW (TQ26)
        PLO     RB
        LDI     17
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ27)
        PHI     RB
        LDI     LOW (TQ27)
        PLO     RB
        LDI     18
        PHI     RE
        LDI     4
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
        LDI     14
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     1
        PHI     RE
        LDI     12
        PLO     RE
        LDI     234
        SEP     R1
        LDI     1
        PHI     RE
        LDI     27
        PLO     RE
        LDI     107
        SEP     R1
        SEP     R4
        WORD    OPTIONS
        SEP     R4
        WORD    SHOW
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     0
        STR     RA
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
        LBZ     NEWSET
        GLO     R9
        XRI     5FH
        LBZ     NEWSET
        GLO     R9
        XRI     K_CR
        LBZ     NEWSET
        GLO     R9
        XRI     '1'
        LBNZ    TW2
        LDI     HIGH (MODE)
        PHI     RA
        LDI     LOW (MODE)
        PLO     RA
        LDI     1
        STR     RA
        LBR     TW9
TW2     GLO     R9
        XRI     '2'
        LBNZ    TW3
        LDI     HIGH (MODE)
        PHI     RA
        LDI     LOW (MODE)
        PLO     RA
        LDI     2
        STR     RA
        LBR     TW9
TW3     GLO     R9
        XRI     'L'
        LBNZ    TW4
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    TW9
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDI     1
        STR     RA
        LBR     TW9
TW4     GLO     R9
        XRI     'M'
        LBNZ    TW1
        SEP     R4
        WORD    TOGSND
        LBR     TW1
TW9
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
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R4
        WORD    OPTIONS
        LBR     TW1
NEWSET
        LDI     HIGH (W1)
        PHI     RA
        LDI     LOW (W1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (W2)
        PHI     RA
        LDI     LOW (W2)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (WD)
        PHI     RA
        LDI     LOW (WD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIRST)
        PHI     RA
        LDI     LOW (FIRST)
        PLO     RA
        LDI     1
        STR     RA
NEWGAME
        SEP     R4
        WORD    BEGIN
        LDI     20H
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (FRAMERUNS)
        PHI     RB
        LDI     LOW (FRAMERUNS)
        PLO     RB
        SEP     R4
        WORD    RUNS
        LDI     HIGH (B)
        PHI     RD
        LDI     LOW (B)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     42
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (WM)
        PHI     RD
        LDI     LOW (WM)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     42
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (MOVES)
        PHI     RA
        LDI     LOW (MOVES)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (OCOL)
        PHI     RA
        LDI     LOW (OCOL)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (FIRST)
        PHI     RA
        LDI     LOW (FIRST)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    DRAWALL
        SEP     R4
        WORD    PANEL
        SEP     R4
        WORD    SHOW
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
        LDI     10
        SEP     R4
        WORD    SOUND
NEXTTURN
        SEP     R4
        WORD    TURNMSG
        LDI     HIGH (MODE)
        PHI     RA
        LDI     LOW (MODE)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    HUMAN
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     COMPUTER
HUMAN
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    SHOWHV
HU0
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     HU0
        PLO     R9
        GLO     R9
        XRI     K_LEFT
        LBNZ    HU1
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        LBZ     HU0
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    SHOWHV
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     48
        PHI     RC
        LDI     2
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LBR     HU0
HU1     GLO     R9
        XRI     K_RIGHT
        LBNZ    HU2
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    HU0
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    SHOWHV
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     48
        PHI     RC
        LDI     2
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LBR     HU0
HU2     GLO     R9
        SMI     '1'
        LBNF    HU3
        SMI     7
        LBDF    HU3
        GLO     R9
        SMI     '1'
        PLO     R7
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    SHOWHV
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     48
        PHI     RC
        LDI     2
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LBR     HU0
HU3     GLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        XRI     'M'
        LBNZ    HU4
        SEP     R4
        WORD    TOGSND
        LBR     HU0
HU4     GLO     R9
        XRI     20H
        LBZ     HU5
        GLO     R9
        XRI     5FH
        LBZ     HU5
        GLO     R9
        XRI     K_CR
        LBZ     HU5
        GLO     R9
        XRI     K_DOWN
        LBNZ    HU0
HU5
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOP
        XRI     0FFH
        LBNZ    HU6
        LDI     15
        PHI     RC
        LDI     136
        PLO     RC
        LDI     6
        SEP     R4
        WORD    NOISE
        LBR     HU0
HU6
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DROP
        LBR     AFTER
COMPUTER
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (TQ29)
        PHI     RB
        LDI     LOW (TQ29)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWHV
        LDI     15
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    AI
CP1
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BCOL)
        PHI     RA
        LDI     LOW (BCOL)
        PLO     RA
        LDN     RA
        XOR
        LBZ     CP3
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BCOL)
        PHI     RA
        LDI     LOW (BCOL)
        PLO     RA
        LDN     RA
        SM
        LBNF    CP2
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     CP2A
CP2
        LDI     HIGH (COL)
        PHI     RA
        LDI     LOW (COL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
CP2A
        SEP     R4
        WORD    SHOWHV
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     48
        PHI     RC
        LDI     2
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LDI     5
        SEP     R4
        WORD    WAITF
        LBR     CP1
CP3
        LDI     10
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    DROP
AFTER
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PP)
        PHI     RA
        LDI     LOW (PP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MAXL
        SMI     4
        LBDF    WON
        LDI     HIGH (MOVES)
        PHI     RA
        LDI     LOW (MOVES)
        PLO     RA
        LDN     RA
        XRI     42
        LBZ     DRAWN
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     3
        PLO     R7
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     NEXTTURN
WON
        SEP     R4
        WORD    MARKWIN
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    WN2
        LDI     HIGH (W1)
        PHI     RA
        LDI     LOW (W1)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (TQ30)
        PHI     RB
        LDI     LOW (TQ30)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     WN3
WN2
        LDI     HIGH (W2)
        PHI     RA
        LDI     LOW (W2)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (TQ31)
        PHI     RB
        LDI     LOW (TQ31)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
WN3
        SEP     R4
        WORD    PANEL
        SEP     R4
        WORD    FANFARE
        LBR     ENDWAIT
DRAWN
        LDI     HIGH (WD)
        PHI     RA
        LDI     LOW (WD)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    PANEL
        LDI     HIGH (TQ32)
        PHI     RB
        LDI     LOW (TQ32)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     48
        PHI     RC
        LDI     8
        PLO     RC
        LDI     16
        SEP     R4
        WORD    SOUND
ENDWAIT
        LDI     HIGH (TQ33)
        PHI     RB
        LDI     LOW (TQ33)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDI     15
        STR     RA
EW1
        SEP     R4
        WORD    FRAME
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    EW2
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDI     15
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
EW1A
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (WM)
        PLO     RB
        LDI     HIGH (WM)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     EW1B
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
EW1B
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     42
        LBNZ    EW1A
EW2
        SEP     R4
        WORD    GETKEY
        LBZ     EW1
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        XRI     20H
        LBZ     EW3
        GLO     R9
        XRI     5FH
        LBZ     EW3
        GLO     R9
        XRI     K_CR
        LBNZ    EW1
EW3
        LDI     HIGH (FIRST)
        PHI     RA
        LDI     LOW (FIRST)
        PLO     RA
        LDN     RA
        XRI     3
        PLO     R7
        LDI     HIGH (FIRST)
        PHI     RA
        LDI     LOW (FIRST)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     NEWGAME
FANFARE
        SEP     R4
        WORD    SILENCE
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
        SEP     R5
TUNE    BYTE    0
TILET   BYTE    001H, 002H, 003H, 001H, 004H, 001H, 001H, 005H, 001H, 006H, 007H, 001H, 088H, 089H, 08AH, 08BH
        BYTE    08CH, 08DH, 08DH, 08EH, 08FH, 090H, 091H, 092H, 013H, 014H, 015H, 016H, 017H, 018H, 018H, 019H
        BYTE    01AH, 01BH, 01CH, 01DH, 09EH, 09FH, 0DBH, 0DCH, 0DDH, 0DEH, 0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H
D4ROW   BYTE    004H, 004H, 004H, 004H, 004H, 004H, 004H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 00AH, 00AH
        BYTE    00AH, 00AH, 00AH, 00AH, 00AH, 00DH, 00DH, 00DH, 00DH, 00DH, 00DH, 00DH, 010H, 010H, 010H, 010H
        BYTE    010H, 010H, 010H, 013H, 013H, 013H, 013H, 013H, 013H, 013H
D4COL   BYTE    002H, 006H, 00AH, 00EH, 012H, 016H, 01AH, 002H, 006H, 00AH, 00EH, 012H, 016H, 01AH, 002H, 006H
        BYTE    00AH, 00EH, 012H, 016H, 01AH, 002H, 006H, 00AH, 00EH, 012H, 016H, 01AH, 002H, 006H, 00AH, 00EH
        BYTE    012H, 016H, 01AH, 002H, 006H, 00AH, 00EH, 012H, 016H, 01AH
DRT     BYTE    000H, 001H, 001H, 001H
DCT     BYTE    001H, 000H, 001H, 0FFH
CENT    BYTE    000H, 001H, 002H, 004H, 002H, 001H, 000H
        BYTE    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
FRAMERUNS
        BYTE    003H, 001H, 001H, 066H, 066H
        BYTE    003H, 01EH, 001H, 067H, 067H
        BYTE    016H, 001H, 001H, 068H, 068H
        BYTE    016H, 01EH, 001H, 069H, 069H
        BYTE    016H, 002H, 01CH, 064H, 064H
        BYTE    004H, 001H, 001H, 065H, 065H
        BYTE    005H, 001H, 001H, 065H, 065H
        BYTE    006H, 001H, 001H, 065H, 065H
        BYTE    007H, 001H, 001H, 065H, 065H
        BYTE    008H, 001H, 001H, 065H, 065H
        BYTE    009H, 001H, 001H, 065H, 065H
        BYTE    00AH, 001H, 001H, 065H, 065H
        BYTE    00BH, 001H, 001H, 065H, 065H
        BYTE    00CH, 001H, 001H, 065H, 065H
        BYTE    00DH, 001H, 001H, 065H, 065H
        BYTE    00EH, 001H, 001H, 065H, 065H
        BYTE    00FH, 001H, 001H, 065H, 065H
        BYTE    010H, 001H, 001H, 065H, 065H
        BYTE    011H, 001H, 001H, 065H, 065H
        BYTE    012H, 001H, 001H, 065H, 065H
        BYTE    013H, 001H, 001H, 065H, 065H
        BYTE    014H, 001H, 001H, 065H, 065H
        BYTE    015H, 001H, 001H, 065H, 065H
        BYTE    004H, 01EH, 001H, 065H, 065H
        BYTE    005H, 01EH, 001H, 065H, 065H
        BYTE    006H, 01EH, 001H, 065H, 065H
        BYTE    007H, 01EH, 001H, 065H, 065H
        BYTE    008H, 01EH, 001H, 065H, 065H
        BYTE    009H, 01EH, 001H, 065H, 065H
        BYTE    00AH, 01EH, 001H, 065H, 065H
        BYTE    00BH, 01EH, 001H, 065H, 065H
        BYTE    00CH, 01EH, 001H, 065H, 065H
        BYTE    00DH, 01EH, 001H, 065H, 065H
        BYTE    00EH, 01EH, 001H, 065H, 065H
        BYTE    00FH, 01EH, 001H, 065H, 065H
        BYTE    010H, 01EH, 001H, 065H, 065H
        BYTE    011H, 01EH, 001H, 065H, 065H
        BYTE    012H, 01EH, 001H, 065H, 065H
        BYTE    013H, 01EH, 001H, 065H, 065H
        BYTE    014H, 01EH, 001H, 065H, 065H
        BYTE    015H, 01EH, 001H, 065H, 065H
        BYTE    0FFH
POW5    WORD    10000, 1000, 100, 10, 1
TQ0      TEXT    "DROP"
        BYTE    0
TQ1      TEXT    "FOUR"
        BYTE    0
TQ2      TEXT    "RED"
        BYTE    0
TQ3      TEXT    "GREEN"
        BYTE    0
TQ4      TEXT    "DRAWS"
        BYTE    0
TQ5      TEXT    "ARROWS"
        BYTE    0
TQ6      TEXT    "OR 1-7"
        BYTE    0
TQ7      TEXT    "SPACE"
        BYTE    0
TQ8      TEXT    " DROP"
        BYTE    0
TQ9      TEXT    "M SOUND"
        BYTE    0
TQ10     TEXT    "ESC QUIT"
        BYTE    0
TQ11     TEXT    "             RED TO PLAY              "
        BYTE    0
TQ12     TEXT    "            GREEN TO PLAY             "
        BYTE    0
TQ13     TEXT    "EASY  "
        BYTE    0
TQ14     TEXT    "NORMAL"
        BYTE    0
TQ15     TEXT    "HARD  "
        BYTE    0
TQ16     TEXT    "DROP  FOUR"
        BYTE    0
TQ17     TEXT    "TAKE TURNS DROPPING DISCS INTO THE"
        BYTE    0
TQ18     TEXT    "GRID.  EACH ONE FALLS TO THE LOWEST"
        BYTE    0
TQ19     TEXT    "FREE SPACE IN ITS COLUMN.  THE FIRST"
        BYTE    0
TQ20     TEXT    "TO LINE UP FOUR IN A ROW - ACROSS,"
        BYTE    0
TQ21     TEXT    "UP AND DOWN OR DIAGONALLY - WINS."
        BYTE    0
TQ22     TEXT    "1  ONE PLAYER - YOU ARE RED"
        BYTE    0
TQ23     TEXT    "2  TWO PLAYERS"
        BYTE    0
TQ24     TEXT    "L  LEVEL"
        BYTE    0
TQ25     TEXT    "LEFT RIGHT OR 1-7 CHOOSE A COLUMN,"
        BYTE    0
TQ26     TEXT    "SPACE, RETURN OR DOWN DROPS IT."
        BYTE    0
TQ27     TEXT    "ESC  BACK      M  SOUND"
        BYTE    0
TQ28     TEXT    "SPACE  START"
        BYTE    0
TQ29     TEXT    "          GREEN IS THINKING           "
        BYTE    0
TQ30     TEXT    "              RED WINS!               "
        BYTE    0
TQ31     TEXT    "             GREEN WINS!              "
        BYTE    0
TQ32     TEXT    "      A DRAW - THE GRID IS FULL       "
        BYTE    0
TQ33     TEXT    "    SPACE NEXT GAME      ESC TITLE    "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 0C7H, 0D8H, 0E0H, 000H, 000H, 000H, 000H, 000H, 0F8H, 0C6H, 0C1H
        BYTE    0C1H, 0C1H, 0C2H, 0C2H, 0C2H, 0C2H, 0C1H, 0C1H, 0E0H, 0E0H, 0D0H, 0D0H, 0D0H, 0D0H, 0E0H, 0E0H
        BYTE    0E0H, 0D8H, 0C7H, 000H, 000H, 000H, 000H, 000H, 0C1H, 0C6H, 0F8H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 001H, 003H, 003H, 000H, 000H, 007H, 01FH, 03FH, 03FH, 03FH, 03FH
        BYTE    000H, 000H, 038H, 03EH, 03FH, 03FH, 03FH, 03FH, 000H, 000H, 000H, 000H, 000H, 020H, 030H, 030H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 003H, 003H, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH
        BYTE    038H, 038H, 038H, 038H, 038H, 038H, 030H, 030H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    03FH, 03FH, 01FH, 007H, 000H, 000H, 000H, 000H, 03FH, 03FH, 03EH, 038H, 000H, 000H, 000H, 000H
        BYTE    020H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 081H, 083H, 083H
        BYTE    000H, 000H, 087H, 09FH, 0BFH, 0BFH, 0BFH, 0BFH, 000H, 000H, 0B8H, 0BEH, 0BFH, 0BFH, 0BFH, 0BFH
        BYTE    000H, 000H, 000H, 000H, 000H, 0A0H, 0B0H, 0B0H, 087H, 087H, 087H, 087H, 087H, 087H, 083H, 083H
        BYTE    0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0B0H, 0B0H
        BYTE    081H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0BFH, 0BFH, 09FH, 087H, 000H, 000H, 000H, 000H
        BYTE    0BFH, 0BFH, 0BEH, 0B8H, 000H, 000H, 000H, 000H, 0A0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 0C1H, 0C3H, 0C3H, 000H, 000H, 0C7H, 0DFH, 0FFH, 0FFH, 0FFH, 0FFH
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 000H, 000H, 0F8H, 0FEH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    000H, 000H, 000H, 000H, 000H, 0E0H, 0F0H, 0F0H, 0C7H, 0C7H, 0C7H, 0C7H, 0C7H, 0C7H, 0C3H, 0C3H
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0F8H, 0F8H, 0F8H, 0F8H, 0F8H, 0F8H, 0F0H, 0F0H
        BYTE    0C1H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0FFH, 0FFH, 0DFH, 0C7H, 000H, 000H, 000H, 000H
        BYTE    0FFH, 0FFH, 0FEH, 0F8H, 000H, 000H, 000H, 000H, 0E0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 07FH, 07FH, 000H, 000H, 000H, 000H, 04CH, 04CH, 04CH, 04CH, 04CH, 04CH, 04CH, 04CH
        BYTE    000H, 000H, 04FH, 04FH, 04CH, 04CH, 04CH, 04CH, 000H, 000H, 07CH, 07CH, 04CH, 04CH, 04CH, 04CH
        BYTE    04CH, 04CH, 04FH, 04FH, 000H, 000H, 000H, 000H, 04CH, 04CH, 07CH, 07CH, 000H, 000H, 000H, 000H
        BYTE    000H, 01EH, 03FH, 03FH, 03FH, 03FH, 01EH, 000H, 000H, 09EH, 0BFH, 0BFH, 0BFH, 0BFH, 09EH, 000H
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

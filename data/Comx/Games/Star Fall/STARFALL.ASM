;=====================================================================
; STARFALL.ASM - STARFALL for the COMX-35 (1802 machine code, A18 syntax)
; An original space shooter: code, graphics and sound all new.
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
SX      EQU     0AB00H
OSX     EQU     0AB01H
SDIRTY  EQU     0AB02H
HELD    EQU     0AB03H
HTIM    EQU     0AB04H
FIREQ   EQU     0AB05H
MTIM    EQU     0AB06H
EVT     EQU     0AB07H
LIVES   EQU     0AB08H
WAVE    EQU     0AB09H
SCORE   EQU     0AB0AH
HI      EQU     0AB0CH
BONUSF  EQU     0AB0EH
BON     EQU     0AB0FH
BH      EQU     0AB10H
BC      EQU     0AB11H
OBH     EQU     0AB12H
EON     EQU     0AB13H
EH      EQU     0AB17H
EC      EQU     0AB1BH
EOH     EQU     0AB1FH
EBT     EQU     0AB23H
ESPD    EQU     0AB24H
EFIRE   EQU     0AB25H
FX      EQU     0AB26H
FDIR    EQU     0AB27H
FTIM    EQU     0AB28H
FSPD    EQU     0AB29H
FFR     EQU     0AB2AH
FDIRTY  EQU     0AB2BH
FR      EQU     0AB2CH
FXR     EQU     0AB2DH
GRID    EQU     0AB32H
NA      EQU     0AB5AH
DON     EQU     0AB5BH
DR      EQU     0AB5EH
DC      EQU     0AB61H
DSL     EQU     0AB64H
DMO     EQU     0AB67H
DT      EQU     0AB6AH
ODR     EQU     0AB6DH
ODC     EQU     0AB70H
DTIM    EQU     0AB73H
DSPD    EQU     0AB74H
DDEL    EQU     0AB75H
DDB     EQU     0AB76H
MAXD    EQU     0AB77H
NDIV    EQU     0AB78H
XON     EQU     0AB79H
XR      EQU     0AB7CH
XC      EQU     0AB7FH
XT      EQU     0AB82H
CON     EQU     0AB85H
CC      EQU     0AB86H
OCC     EQU     0AB87H
CDEL    EQU     0AB88H
CTIM    EQU     0AB89H
TA      EQU     0AB8AH
TB      EQU     0AB8BH
TC      EQU     0AB8CH
TD      EQU     0AB8DH
TE      EQU     0AB8EH
TF      EQU     0AB8FH
LOOPI   EQU     0AB90H
LOOPJ   EQU     0AB91H
HITK    EQU     0AB92H
LOOPS   EQU     0AB93H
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
        LDI     HIGH (HI)
        PHI     RA
        LDI     LOW (HI)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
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
INPUT
        LDI     HIGH (HTIM)
        PHI     RA
        LDI     LOW (HTIM)
        PLO     RA
        LDN     RA
        LBZ     IN1
        LDI     HIGH (HTIM)
        PHI     RA
        LDI     LOW (HTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    IN1
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDI     0
        STR     RA
IN1
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDN     RA
        LBZ     IN4
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
IN4
        SEP     R4
        WORD    GETKEY
        LBNZ    IN5
        SEP     R5
IN5     PLO     R9
        XRI     K_RIGHT
        LBNZ    IN6
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (HTIM)
        PHI     RA
        LDI     LOW (HTIM)
        PLO     RA
        LDI     6
        STR     RA
        SEP     R5
IN6     GLO     R9
        XRI     K_LEFT
        LBNZ    IN7
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (HTIM)
        PHI     RA
        LDI     LOW (HTIM)
        PLO     RA
        LDI     6
        STR     RA
        SEP     R5
IN7     GLO     R9
        XRI     K_UP
        LBZ     IN8J
        GLO     R9
        XRI     20H
        LBZ     IN8J
        GLO     R9
        XRI     5FH
        LBNZ    IN10
IN8J
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     5
        STR     RA
        SEP     R5
IN10    GLO     R9
        XRI     'M'
        LBNZ    IN11
        SEP     R4
        WORD    TOGSND
        SEP     R5
IN11    GLO     R9
        XRI     K_ESC
        LBNZ    IN12
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     9
        STR     RA
        SEP     R5
IN12    GLO     R9
        XRI     'P'
        LBNZ    IN14
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (TQ0)
        PHI     RB
        LDI     LOW (TQ0)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     13
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
IN13
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     IN13
        XRI     K_ESC
        LBNZ    IN13A
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     9
        STR     RA
IN13A
        SEP     R4
        WORD    STATUS
IN14    SEP     R5
SHIP
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDN     RA
        LBZ     SH3
        LDI     HIGH (MTIM)
        PHI     RA
        LDI     LOW (MTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    SH3
        LDI     HIGH (MTIM)
        PHI     RA
        LDI     LOW (MTIM)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    SH2
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SMI     38
        LBDF    SH3
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (SDIRTY)
        PHI     RA
        LDI     LOW (SDIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LBR     SH3
SH2
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        LBZ     SH3
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (SDIRTY)
        PHI     RA
        LDI     LOW (SDIRTY)
        PLO     RA
        LDI     1
        STR     RA
SH3
        LDI     HIGH (SDIRTY)
        PHI     RA
        LDI     LOW (SDIRTY)
        PLO     RA
        LDN     RA
        LBZ     SH5
        LDI     HIGH (SDIRTY)
        PHI     RA
        LDI     LOW (SDIRTY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OSX)
        PHI     RA
        LDI     LOW (OSX)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     SH4
        LDI     21
        PHI     RE
        LDI     0
        PLO     RE
        LDI     HIGH (OSX)
        PHI     RA
        LDI     LOW (OSX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     2
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
SH4
        LDI     HIGH (SHIPT)
        PHI     RB
        LDI     LOW (SHIPT)
        PLO     RB
        LDI     21
        PHI     RE
        LDI     0
        PLO     RE
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     2
        PHI     R8
        LDI     1
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OSX)
        PHI     RA
        LDI     LOW (OSX)
        PLO     RA
        GLO     R7
        STR     RA
SH5
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDN     RA
        LBZ     SHX
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDN     RA
        LBNZ    SHX
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BH)
        PHI     RA
        LDI     LOW (BH)
        PLO     RA
        LDI     41
        STR     RA
        LDI     HIGH (OBH)
        PHI     RA
        LDI     LOW (OBH)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     8
        PHI     RC
        LDI     2
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
SHX     SEP     R5
PBUL
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDN     RA
        LBNZ    PB1
        SEP     R5
PB1
        LDI     HIGH (OBH)
        PHI     RA
        LDI     LOW (OBH)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     PB2
        LDI     HIGH (OBH)
        PHI     RA
        LDI     LOW (OBH)
        PLO     RA
        LDN     RA
        SHR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
PB2
        LDI     HIGH (BH)
        PHI     RA
        LDI     LOW (BH)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SMI     2
        LBDF    PB3
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
PB3
        LDI     HIGH (BH)
        PHI     RA
        LDI     LOW (BH)
        PLO     RA
        LDN     RA
        SHR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    HITTEST
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDN     RA
        LBZ     PBX
        LDI     HIGH (BH)
        PHI     RA
        LDI     LOW (BH)
        PLO     RA
        LDN     RA
        SHR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BH)
        PHI     RA
        LDI     LOW (BH)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    PB4
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     149
        SEP     R1
        LBR     PB5
PB4
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     150
        SEP     R1
PB5
        LDI     HIGH (BH)
        PHI     RA
        LDI     LOW (BH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OBH)
        PHI     RA
        LDI     LOW (OBH)
        PLO     RA
        GLO     R7
        STR     RA
PBX     SEP     R5
HITTEST
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    HT5
        PLO     RF
        ANI     1
        LBNZ    HT5
        GLO     RF
        SHR
        PLO     RF
        SMI     5
        LBDF    HT5
        GLO     RF
        PLO     R7
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (FXR)
        PLO     RB
        LDI     HIGH (FXR)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        SM
        PLO     RF
        SMI     24
        LBDF    HT5
        GLO     RF
        ADI     LOW (MOD3T)
        PLO     RB
        LDI     HIGH (MOD3T)
        ADCI    0
        PHI     RB
        LDN     RB
        SMI     2
        LBDF    HT5
        GLO     RF
        ADI     LOW (DIV3T)
        PLO     RB
        LDI     HIGH (DIV3T)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        STR     R2
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     1
        LBNZ    HT5
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (NA)
        PHI     RA
        LDI     LOW (NA)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        ADD
        STR     R2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (FXR)
        PLO     RB
        LDI     HIGH (FXR)
        ADCI    0
        PHI     RB
        LDN     RB
        ADD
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
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (ROWPT)
        PLO     RB
        LDI     HIGH (ROWPT)
        ADCI    0
        PHI     RB
        LDN     RB
        SEP     R4
        WORD    ADDSC
        SEP     R4
        WORD    BOOM
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
HT5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
HT6
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     HT8
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DR)
        PLO     RB
        LDI     HIGH (DR)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    HT8
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DC)
        PLO     RB
        LDI     HIGH (DC)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        SM
        SMI     2
        LBDF    HT8
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DC)
        PLO     RB
        LDI     HIGH (DC)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODR)
        PLO     RB
        LDI     HIGH (ODR)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0FFH
        LBZ     HT7
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODC)
        PLO     RB
        LDI     HIGH (ODC)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODR)
        PLO     RB
        LDI     HIGH (ODR)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
HT7
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DSL)
        PLO     RB
        LDI     HIGH (DSL)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (NA)
        PHI     RA
        LDI     LOW (NA)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (NDIV)
        PHI     RA
        LDI     LOW (NDIV)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DT)
        PLO     RB
        LDI     HIGH (DT)
        ADCI    0
        PHI     RB
        LDN     RB
        ADI     LOW (ROWPT2)
        PLO     RB
        LDI     HIGH (ROWPT2)
        ADCI    0
        PHI     RB
        LDN     RB
        SEP     R4
        WORD    ADDSC
        SEP     R4
        WORD    BOOM
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
HT8
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     3
        LBNZ    HT6
        LDI     HIGH (CON)
        PHI     RA
        LDI     LOW (CON)
        PLO     RA
        LDN     RA
        LBZ     HTX
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    HTX
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        SM
        SMI     2
        LBDF    HTX
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (OCC)
        PHI     RA
        LDI     LOW (OCC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (CON)
        PHI     RA
        LDI     LOW (CON)
        PLO     RA
        LDI     0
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
        LDI     30
        SEP     R4
        WORD    ADDSC
        SEP     R4
        WORD    BOOM
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     4
        PHI     RC
        LDI     8
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
HTX     SEP     R5
BOOM
        LDI     10
        PHI     RC
        LDI     136
        PLO     RC
        LDI     10
        SEP     R4
        WORD    NOISE
        SEP     R4
        WORD    STATUS
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
BM1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (XON)
        PLO     RB
        LDI     HIGH (XON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     BM2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     3
        LBNZ    BM1
        SEP     R5
BM2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (XON)
        PLO     RB
        LDI     HIGH (XON)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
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
        LDN     RA
        ADI     LOW (XR)
        PLO     RB
        LDI     HIGH (XR)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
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
        LDN     RA
        ADI     LOW (XC)
        PLO     RB
        LDI     HIGH (XC)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (XT)
        PLO     RB
        LDI     HIGH (XT)
        ADCI    0
        PHI     RB
        LDI     17
        STR     RB
        SEP     R5
EXPL
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
EX1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (XON)
        PLO     RB
        LDI     HIGH (XON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     EX5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (XR)
        PLO     RB
        LDI     HIGH (XR)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (XC)
        PLO     RB
        LDI     HIGH (XC)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (XT)
        PLO     RB
        LDI     HIGH (XT)
        ADCI    0
        PHI     RB
        LDN     RB
        SMI     1
        STR     RB
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        XRI     16
        LBNZ    EX2
        LDI     0
        ADI     LOW (XAT)
        PLO     RB
        LDI     HIGH (XAT)
        ADCI    0
        PHI     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     1
        PLO     R9
        SEP     R4
        WORD    SPR
        LBR     EX5
EX2
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        XRI     8
        LBNZ    EX3
        LDI     0
        ADI     LOW (XBT)
        PLO     RB
        LDI     HIGH (XBT)
        ADCI    0
        PHI     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     1
        PLO     R9
        SEP     R4
        WORD    SPR
        LBR     EX5
EX3
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        LBNZ    EX5
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (XON)
        PLO     RB
        LDI     HIGH (XON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
EX5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     3
        LBNZ    EX1
        SEP     R5
FROW
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        SHL
        ADI     3
        PHI     RE
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        ADI     LOW (FXR)
        PLO     RB
        LDI     HIGH (FXR)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        SM
        LBZ     FW1
        LBNF    FW1
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
FW1
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        ADI     LOW (TROWT)
        PLO     RB
        LDI     HIGH (TROWT)
        ADCI    0
        PHI     RB
        LDN     RB
        SHL
        STR     R2
        LDI     HIGH (FFR)
        PHI     RA
        LDI     LOW (FFR)
        PLO     RA
        LDN     RA
        ADD
        SHL
        ADI     LOW (ALT)
        PLO     RB
        LDI     HIGH (ALT)
        ADCI    0
        PHI     RB
        LDA     RB
        PHI     R9
        LDN     RB
        PHI     RF
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDI     8
        PLO     R8
        LDI     0
        PHI     R7
FW3     LDA     RB
        XRI     1
        LBNZ    FW5
        GHI     R9
        SEP     R1
        INC     RE
        GHI     RF
        SEP     R1
        INC     RE
        LBR     FW6
FW5     LDI     0
        SEP     R1
        INC     RE
        LDI     0
        SEP     R1
        INC     RE
FW6     LDI     0
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    FW3
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        ADI     LOW (FXR)
        PLO     RB
        LDI     HIGH (FXR)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        SEP     R5
FORM
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    FO3
        LDI     HIGH (FSPD)
        PHI     RA
        LDI     LOW (FSPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FFR)
        PHI     RA
        LDI     LOW (FFR)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LDI     HIGH (FDIRTY)
        PHI     RA
        LDI     LOW (FDIRTY)
        PLO     RA
        LDI     31
        STR     RA
        LDI     HIGH (FDIR)
        PHI     RA
        LDI     LOW (FDIR)
        PLO     RA
        LDN     RA
        LBNZ    FO2
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        SMI     14
        LBDF    FO1
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     FO3
FO1
        LDI     HIGH (FDIR)
        PHI     RA
        LDI     LOW (FDIR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     FO3
FO2
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    FO2A
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     FO3
FO2A
        LDI     HIGH (FDIR)
        PHI     RA
        LDI     LOW (FDIR)
        PLO     RA
        LDI     0
        STR     RA
FO3
        LDI     HIGH (FDIRTY)
        PHI     RA
        LDI     LOW (FDIRTY)
        PLO     RA
        LDN     RA
        LBZ     FOX
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     5
        STR     RA
FO4
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        ADI     1
        SMI     5
        LBDF    FO5
        ADI     5
FO5
        PLO     R7
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        ADI     LOW (BITT)
        PLO     RB
        LDI     HIGH (BITT)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (FDIRTY)
        PHI     RA
        LDI     LOW (FDIRTY)
        PLO     RA
        LDN     RA
        AND
        LBNZ    FO6
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    FO4
        SEP     R5
FO6
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        ADI     LOW (BITT)
        PLO     RB
        LDI     HIGH (BITT)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0FFH
        STR     R2
        LDI     HIGH (FDIRTY)
        PHI     RA
        LDI     LOW (FDIRTY)
        PLO     RA
        LDN     RA
        AND
        STR     RA
        SEP     R4
        WORD    FROW
FOX     SEP     R5
FALL
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDI     0
        STR     RA
FA1
        SEP     R4
        WORD    FROW
        LDI     HIGH (FR)
        PHI     RA
        LDI     LOW (FR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     5
        LBNZ    FA1
        LDI     HIGH (FDIRTY)
        PHI     RA
        LDI     LOW (FDIRTY)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
DIVERS
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        LDN     RA
        LBZ     DV1
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    DV5
DV1
        LDI     HIGH (NDIV)
        PHI     RA
        LDI     LOW (NDIV)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MAXD)
        PHI     RA
        LDI     LOW (MAXD)
        PLO     RA
        LDN     RA
        SM
        LBZ     DV5
        LBNF    DV5
        SEP     R4
        WORD    RAND
        ANI     3FH
        PLO     RF
        SMI     40
        LBDF    DV5
        GLO     RF
        PLO     R7
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     1
        LBNZ    DV5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
DV2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     DV3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     3
        LBNZ    DV2
        LBR     DV5
DV3
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDI     2
        STR     RB
        LDI     HIGH (NDIV)
        PHI     RA
        LDI     LOW (NDIV)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DMO)
        PLO     RB
        LDI     HIGH (DMO)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODR)
        PLO     RB
        LDI     HIGH (ODR)
        ADCI    0
        PHI     RB
        LDI     255
        STR     RB
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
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
        LDN     RA
        ADI     LOW (DSL)
        PLO     RB
        LDI     HIGH (DSL)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        GLO     R7
        STR     RA
        SHL
        ADI     3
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
        LDN     RA
        ADI     LOW (DR)
        PLO     RB
        LDI     HIGH (DR)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (DR)
        PHI     RA
        LDI     LOW (DR)
        PLO     RA
        LDN     RA
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ANI     7
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        SHL
        STR     R2
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        ADD
        STR     R2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (FXR)
        PLO     RB
        LDI     HIGH (FXR)
        ADCI    0
        PHI     RB
        LDN     RB
        ADD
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
        LDN     RA
        ADI     LOW (DC)
        PLO     RB
        LDI     HIGH (DC)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (TROWT)
        PLO     RB
        LDI     HIGH (TROWT)
        ADCI    0
        PHI     RB
        LDN     RB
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
        LDN     RA
        ADI     LOW (DT)
        PLO     RB
        LDI     HIGH (DT)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DR)
        PLO     RB
        LDI     HIGH (DR)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DC)
        PLO     RB
        LDI     HIGH (DC)
        ADCI    0
        PHI     RB
        LDN     RB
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
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     16
        PHI     RC
        LDI     3
        PLO     RC
        LDI     14
        SEP     R4
        WORD    SOUND
        LDI     HIGH (DDB)
        PHI     RA
        LDI     LOW (DDB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     40
        SEP     R4
        WORD    RNDN
        STR     R2
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
DV5
        LDI     HIGH (DTIM)
        PHI     RA
        LDI     LOW (DTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     DV6
        SEP     R5
DV6
        LDI     HIGH (DSPD)
        PHI     RA
        LDI     LOW (DSPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DTIM)
        PHI     RA
        LDI     LOW (DTIM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
DV7
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     DV20
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODR)
        PLO     RB
        LDI     HIGH (ODR)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0FFH
        LBZ     DV8
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODR)
        PLO     RB
        LDI     HIGH (ODR)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODC)
        PLO     RB
        LDI     HIGH (ODC)
        ADCI    0
        PHI     RB
        LDN     RB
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
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
DV8
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DR)
        PLO     RB
        LDI     HIGH (DR)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DC)
        PLO     RB
        LDI     HIGH (DC)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DMO)
        PLO     RB
        LDI     HIGH (DMO)
        ADCI    0
        PHI     RB
        LDN     RB
        LBNZ    DV12
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     1
        LBZ     DV10
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SM
        LBZ     DV10
        LBNF    DV9
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     DV10
DV9
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
DV10
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SMI     23
        LBNF    DV11
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DMO)
        PLO     RB
        LDI     HIGH (DMO)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
DV11
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DMO)
        PLO     RB
        LDI     HIGH (DMO)
        ADCI    0
        PHI     RB
        LDN     RB
        LBNZ    DV16
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SMI     6
        LBNF    DV16
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SMI     18
        LBDF    DV16
        SEP     R4
        WORD    RAND
        STR     R2
        LDI     HIGH (EFIRE)
        PHI     RA
        LDI     LOW (EFIRE)
        PLO     RA
        LDN     RA
        SM
        LBDF    DV16
        SEP     R4
        WORD    EFIRE1
        LBR     DV16
DV12
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DSL)
        PLO     RB
        LDI     HIGH (DSL)
        ADCI    0
        PHI     RB
        LDN     RB
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        GLO     R7
        STR     RA
        SHL
        ADI     3
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DSL)
        PLO     RB
        LDI     HIGH (DSL)
        ADCI    0
        PHI     RB
        LDN     RB
        ANI     7
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        SHL
        STR     R2
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        ADD
        STR     R2
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SM
        LBZ     DV13
        LBNF    DV13
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
DV13
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        SM
        LBZ     DV15
        LBNF    DV14
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     DV15
DV14
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
DV15
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DV16
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DV16
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DSL)
        PLO     RB
        LDI     HIGH (DSL)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (NDIV)
        PHI     RA
        LDI     LOW (NDIV)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (BITT)
        PLO     RB
        LDI     HIGH (BITT)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (FDIRTY)
        PHI     RA
        LDI     LOW (FDIRTY)
        PLO     RA
        LDN     RA
        OR
        STR     RA
        LBR     DV20
DV16
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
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
        LDN     RA
        ADI     LOW (DR)
        PLO     RB
        LDI     HIGH (DR)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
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
        LDN     RA
        ADI     LOW (ODR)
        PLO     RB
        LDI     HIGH (ODR)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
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
        LDN     RA
        ADI     LOW (DC)
        PLO     RB
        LDI     HIGH (DC)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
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
        LDN     RA
        ADI     LOW (ODC)
        PLO     RB
        LDI     HIGH (ODC)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DT)
        PLO     RB
        LDI     HIGH (DT)
        ADCI    0
        PHI     RB
        LDN     RB
        SHL
        STR     R2
        LDI     HIGH (FFR)
        PHI     RA
        LDI     LOW (FFR)
        PLO     RA
        LDN     RA
        ADD
        SHL
        ADI     LOW (ALT)
        PLO     RB
        LDI     HIGH (ALT)
        ADCI    0
        PHI     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     1
        PLO     R9
        SEP     R4
        WORD    SPR
DV20
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     3
        LBNZ    DV7
        SEP     R5
EFIRE1
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
EF1
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (EON)
        PLO     RB
        LDI     HIGH (EON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     EF2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    EF1
        SEP     R5
EF2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (EON)
        PLO     RB
        LDI     HIGH (EON)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        ADI     1
        SHL
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (EH)
        PLO     RB
        LDI     HIGH (EH)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (EC)
        PLO     RB
        LDI     HIGH (EC)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (EOH)
        PLO     RB
        LDI     HIGH (EOH)
        ADCI    0
        PHI     RB
        LDI     255
        STR     RB
        SEP     R5
EBUL
        LDI     HIGH (EBT)
        PHI     RA
        LDI     LOW (EBT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     EB0
        SEP     R5
EB0
        LDI     HIGH (ESPD)
        PHI     RA
        LDI     LOW (ESPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (EBT)
        PHI     RA
        LDI     LOW (EBT)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     3FH
        STR     R2
        LDI     HIGH (EFIRE)
        PHI     RA
        LDI     LOW (EFIRE)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SHR
        SM
        LBNF    EB0X
        LBZ     EB0X
        SEP     R4
        WORD    RAND
        ANI     3FH
        PLO     RF
        SMI     40
        LBDF    EB0X
        GLO     RF
        PLO     R7
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     1
        LBNZ    EB0X
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        GLO     R7
        STR     RA
        SHL
        ADI     3
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ANI     7
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        SHL
        STR     R2
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        ADD
        STR     R2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (FXR)
        PLO     RB
        LDI     HIGH (FXR)
        ADCI    0
        PHI     RB
        LDN     RB
        ADD
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    EFIRE1
EB0X
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
EB1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EON)
        PLO     RB
        LDI     HIGH (EON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     EB9
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EC)
        PLO     RB
        LDI     HIGH (EC)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EOH)
        PLO     RB
        LDI     HIGH (EOH)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0FFH
        LBZ     EB2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EOH)
        PLO     RB
        LDI     HIGH (EOH)
        ADCI    0
        PHI     RB
        LDN     RB
        SHR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
EB2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EH)
        PLO     RB
        LDI     HIGH (EH)
        ADCI    0
        PHI     RB
        LDN     RB
        ADI     1
        STR     RB
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     46
        LBNF    EB3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EON)
        PLO     RB
        LDI     HIGH (EON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LBR     EB9
EB3
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SHR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    EB4
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     151
        SEP     R1
        LBR     EB5
EB4
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     152
        SEP     R1
EB5
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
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
        LDN     RA
        ADI     LOW (EOH)
        PLO     RB
        LDI     HIGH (EOH)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SMI     21
        LBNF    EB9
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SM
        SMI     2
        LBDF    EB9
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     4
        STR     RA
EB9
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    EB1
        SEP     R5
SHIPHIT
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
SHH1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     SHH2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DR)
        PLO     RB
        LDI     HIGH (DR)
        ADCI    0
        PHI     RB
        LDN     RB
        SMI     21
        LBNF    SHH2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DC)
        PLO     RB
        LDI     HIGH (DC)
        ADCI    0
        PHI     RB
        LDN     RB
        ADI     1
        STR     R2
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        SD
        LBNF    SHH2
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     R2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DC)
        PLO     RB
        LDI     HIGH (DC)
        ADCI    0
        PHI     RB
        LDN     RB
        SD
        LBNF    SHH2
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     4
        STR     RA
SHH2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     3
        LBNZ    SHH1
        SEP     R5
COMET
        LDI     HIGH (CON)
        PHI     RA
        LDI     LOW (CON)
        PLO     RA
        LDN     RA
        LBNZ    CM2
        LDI     HIGH (CDEL)
        PHI     RA
        LDI     LOW (CDEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     CM1
        SEP     R5
CM1
        LDI     HIGH (CON)
        PHI     RA
        LDI     LOW (CON)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OCC)
        PHI     RA
        LDI     LOW (OCC)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (CTIM)
        PHI     RA
        LDI     LOW (CTIM)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     6
        PHI     RC
        LDI     4
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
CM2
        LDI     HIGH (CTIM)
        PHI     RA
        LDI     LOW (CTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     CM3
        SEP     R5
CM3
        LDI     HIGH (CTIM)
        PHI     RA
        LDI     LOW (CTIM)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (OCC)
        PHI     RA
        LDI     LOW (OCC)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     CM4
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (OCC)
        PHI     RA
        LDI     LOW (OCC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
CM4
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        SMI     38
        LBNF    CM5
        LDI     HIGH (CON)
        PHI     RA
        LDI     LOW (CON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     250
        SEP     R4
        WORD    RNDN
        ADI     200
        PLO     R7
        LDI     HIGH (CDEL)
        PHI     RA
        LDI     LOW (CDEL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
CM5
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     0
        ADI     LOW (COMT)
        PLO     RB
        LDI     HIGH (COMT)
        ADCI    0
        PHI     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     1
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OCC)
        PHI     RA
        LDI     LOW (OCC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
STATUS
        LDI     HIGH (TQ1)
        PHI     RB
        LDI     LOW (TQ1)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     0
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ2)
        PHI     RB
        LDI     LOW (TQ2)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     13
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ3)
        PHI     RB
        LDI     LOW (TQ3)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     21
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ4)
        PHI     RB
        LDI     LOW (TQ4)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SCORE)
        PHI     RA
        LDI     LOW (SCORE)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     0
        PHI     RE
        LDI     6
        PLO     RE
        LDI     HIGH (POW5+0)
        PHI     RB
        LDI     LOW (POW5+0)
        PLO     RB
        LDI     5
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     0
        PHI     RE
        LDI     11
        PLO     RE
        LDI     176
        SEP     R1
        LDI     HIGH (HI)
        PHI     RA
        LDI     LOW (HI)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     0
        PHI     RE
        LDI     33
        PLO     RE
        LDI     HIGH (POW5+0)
        PHI     RB
        LDI     LOW (POW5+0)
        PLO     RB
        LDI     5
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     0
        PHI     RE
        LDI     38
        PLO     RE
        LDI     176
        SEP     R1
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     0
        PHI     RE
        LDI     19
        PLO     RE
        LDI     HIGH (POW5+8)
        PHI     RB
        LDI     LOW (POW5+8)
        PLO     RB
        LDI     1
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     0
        PHI     RE
        LDI     26
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     HIGH (BONUSF)
        PHI     RA
        LDI     LOW (BONUSF)
        PLO     RA
        LDN     RA
        LBNZ    STX
        LDI     HIGH (SCORE)
        PHI     RA
        LDI     LOW (SCORE)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    STX
        LBNZ    STB
        LDI     HIGH (SCORE+1)
        PHI     RA
        LDI     LOW (SCORE+1)
        PLO     RA
        LDN     RA
        SMI     0E8H
        LBNF    STX
STB
        LDI     HIGH (BONUSF)
        PHI     RA
        LDI     LOW (BONUSF)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     20
        PHI     RC
        LDI     4
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
        LBR     STATUS
STX     SEP     R5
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
MSG     PLO     R9
        LDI     80H
        PLO     R8
        GLO     R9
        STXD
        SEP     R4
        WORD    PRQ
        IRX
        LDX
        SEP     R4
        WORD    WAITF
        SEP     R5
CLRMSG
        LDI     15
        PHI     RE
        LDI     8
        PLO     RE
        LDI     24
        PLO     R8
CLM1    LDI     0
        PHI     R7
        LDI     0
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    CLM1
        SEP     R5
WAVESET
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        SDI     14
        LBNF    WS1
        SMI     4
        LBDF    WS2
WS1     LDI     0
WS2     ADI     4
        PLO     R7
        LDI     HIGH (FSPD)
        PHI     RA
        LDI     LOW (FSPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        SHR
        SDI     8
        LBNF    WS3
        SMI     3
        LBDF    WS4
WS3     LDI     0
WS4     ADI     3
        PLO     R7
        LDI     HIGH (DSPD)
        PHI     RA
        LDI     LOW (DSPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        SHR
        ADI     1
        SMI     4
        LBNF    WS5
        LDI     0
WS5     ADI     4
        PLO     R7
        LDI     HIGH (MAXD)
        PHI     RA
        LDI     LOW (MAXD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MAXD)
        PHI     RA
        LDI     LOW (MAXD)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    WS5A
        LDI     3
        PLO     R7
        LDI     HIGH (MAXD)
        PHI     RA
        LDI     LOW (MAXD)
        PLO     RA
        GLO     R7
        STR     RA
WS5A
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SDI     120
        LBNF    WS6
        SMI     30
        LBDF    WS7
WS6     LDI     0
WS7     ADI     30
        PLO     R7
        LDI     HIGH (DDB)
        PHI     RA
        LDI     LOW (DDB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     12
        PLO     R7
        LDI     HIGH (EFIRE)
        PHI     RA
        LDI     LOW (EFIRE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        SMI     4
        LBDF    WS8
        LDI     HIGH (ESPD)
        PHI     RA
        LDI     LOW (ESPD)
        PLO     RA
        LDI     2
        STR     RA
        LBR     WS9
WS8
        LDI     HIGH (ESPD)
        PHI     RA
        LDI     LOW (ESPD)
        PLO     RA
        LDI     1
        STR     RA
WS9     SEP     R5
NEWWAVE
        SEP     R4
        WORD    BEGIN
        LDI     20H
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (SCENERUNS)
        PHI     RB
        LDI     LOW (SCENERUNS)
        PLO     RB
        SEP     R4
        WORD    RUNS
        LDI     HIGH (GRID)
        PHI     RD
        LDI     LOW (GRID)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     40
        PLO     RE
        LDI     1
        SEP     R4
        WORD    FILL
        LDI     HIGH (NA)
        PHI     RA
        LDI     LOW (NA)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (NDIV)
        PHI     RA
        LDI     LOW (NDIV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FX)
        PHI     RA
        LDI     LOW (FX)
        PLO     RA
        LDI     8
        STR     RA
        LDI     HIGH (FDIR)
        PHI     RA
        LDI     LOW (FDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FXR)
        PHI     RD
        LDI     LOW (FXR)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     5
        PLO     RE
        LDI     8
        SEP     R4
        WORD    FILL
        SEP     R4
        WORD    WAVESET
        LDI     HIGH (FSPD)
        PHI     RA
        LDI     LOW (FSPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    FALL
        LDI     HIGH (DON)
        PHI     RD
        LDI     LOW (DON)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (EON)
        PHI     RD
        LDI     LOW (EON)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (XON)
        PHI     RD
        LDI     LOW (XON)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CON)
        PHI     RA
        LDI     LOW (CON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     200
        SEP     R4
        WORD    RNDN
        ADI     150
        PLO     R7
        LDI     HIGH (CDEL)
        PHI     RA
        LDI     LOW (CDEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DDB)
        PHI     RA
        LDI     LOW (DDB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DTIM)
        PHI     RA
        LDI     LOW (DTIM)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (EBT)
        PHI     RA
        LDI     LOW (EBT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (OSX)
        PHI     RA
        LDI     LOW (OSX)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (SDIRTY)
        PHI     RA
        LDI     LOW (SDIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MTIM)
        PHI     RA
        LDI     LOW (MTIM)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    STATUS
        SEP     R4
        WORD    SHIP
        SEP     R4
        WORD    SHOW
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TQ5)
        PHI     RB
        LDI     LOW (TQ5)
        PLO     RB
        LDI     15
        PHI     RE
        LDI     15
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     15
        PHI     RE
        LDI     21
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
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
        LDI     70
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    CLRMSG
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
        LDI     HIGH (SCENERUNS)
        PHI     RB
        LDI     LOW (SCENERUNS)
        PLO     RB
        SEP     R4
        WORD    RUNS
        LDI     HIGH (TQ6)
        PHI     RB
        LDI     LOW (TQ6)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ7)
        PHI     RB
        LDI     LOW (TQ7)
        PLO     RB
        LDI     3
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ8)
        PHI     RB
        LDI     LOW (TQ8)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ9)
        PHI     RB
        LDI     LOW (TQ9)
        PLO     RB
        LDI     6
        PHI     RE
        LDI     16
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ10)
        PHI     RB
        LDI     LOW (TQ10)
        PLO     RB
        LDI     8
        PHI     RE
        LDI     16
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ11)
        PHI     RB
        LDI     LOW (TQ11)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     16
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ12)
        PHI     RB
        LDI     LOW (TQ12)
        PLO     RB
        LDI     12
        PHI     RE
        LDI     16
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ13)
        PHI     RB
        LDI     LOW (TQ13)
        PLO     RB
        LDI     14
        PHI     RE
        LDI     16
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ14)
        PHI     RB
        LDI     LOW (TQ14)
        PLO     RB
        LDI     16
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ15)
        PHI     RB
        LDI     LOW (TQ15)
        PLO     RB
        LDI     18
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ16)
        PHI     RB
        LDI     LOW (TQ16)
        PLO     RB
        LDI     19
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ17)
        PHI     RB
        LDI     LOW (TQ17)
        PLO     RB
        LDI     20
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ18)
        PHI     RB
        LDI     LOW (TQ18)
        PLO     RB
        LDI     21
        PHI     RE
        LDI     14
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ19)
        PHI     RB
        LDI     LOW (TQ19)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     15
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (HI)
        PHI     RA
        LDI     LOW (HI)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     22
        PHI     RE
        LDI     18
        PLO     RE
        LDI     HIGH (POW5+0)
        PHI     RB
        LDI     LOW (POW5+0)
        PLO     RB
        LDI     5
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     22
        PHI     RE
        LDI     23
        PLO     RE
        LDI     176
        SEP     R1
        LDI     HIGH (ALT)
        PHI     RB
        LDI     LOW (ALT)
        PLO     RB
        LDI     6
        PHI     RE
        LDI     12
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (ALT+4)
        PHI     RB
        LDI     LOW (ALT+4)
        PLO     RB
        LDI     8
        PHI     RE
        LDI     12
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (ALT+8)
        PHI     RB
        LDI     LOW (ALT+8)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     12
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (ALT+12)
        PHI     RB
        LDI     LOW (ALT+12)
        PLO     RB
        LDI     12
        PHI     RE
        LDI     12
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (COMT)
        PHI     RB
        LDI     LOW (COMT)
        PLO     RB
        LDI     14
        PHI     RE
        LDI     12
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
        SEP     R4
        WORD    SHOW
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
        LDI     HIGH (SCORE)
        PHI     RA
        LDI     LOW (SCORE)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        STR     RA
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BONUSF)
        PHI     RA
        LDI     LOW (BONUSF)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDI     19
        STR     RA
NEXTW
        SEP     R4
        WORD    NEWWAVE
MAIN
        LDI     HIGH (LOOPS)
        PHI     RA
        LDI     LOW (LOOPS)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    INPUT
        SEP     R4
        WORD    SHIP
        SEP     R4
        WORD    PBUL
        SEP     R4
        WORD    FORM
        SEP     R4
        WORD    DIVERS
        SEP     R4
        WORD    EBUL
        SEP     R4
        WORD    COMET
        SEP     R4
        WORD    EXPL
        SEP     R4
        WORD    SHIPHIT
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDN     RA
        LBNZ    MA2
        LDI     HIGH (NA)
        PHI     RA
        LDI     LOW (NA)
        PLO     RA
        LDN     RA
        LBNZ    MAIN
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDI     30
        STR     RA
MA1
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    EXPL
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MA1
        SEP     R4
        WORD    SILENCE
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
        LDI     20
        PHI     RC
        LDI     8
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
        LDI     16
        PHI     RC
        LDI     8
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
        LDI     12
        PHI     RC
        LDI     16
        PLO     RC
        LDI     16
        SEP     R4
        WORD    SOUND
        LDI     18
        SEP     R4
        WORD    WAITF
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        SMI     99
        LBDF    NEXTW
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     NEXTW
MA2     XRI     9
        LBZ     TITLE
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDI     21
        STR     RA
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     21
        PHI     RE
        LDI     0
        PLO     RE
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     2
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     4
        STR     RA
DIE1
        LDI     0
        ADI     LOW (XAT)
        PLO     RB
        LDI     HIGH (XAT)
        ADCI    0
        PHI     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     1
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     15
        PHI     RC
        LDI     136
        PLO     RC
        LDI     8
        SEP     R4
        WORD    NOISE
        LDI     8
        SEP     R4
        WORD    WAITF
        LDI     0
        ADI     LOW (XBT)
        PLO     RB
        LDI     HIGH (XBT)
        ADCI    0
        PHI     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     1
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     8
        SEP     R4
        WORD    WAITF
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    DIE1
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     40
        SEP     R4
        WORD    WAITF
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
DIE2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EON)
        PLO     RB
        LDI     HIGH (EON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     DIE3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EON)
        PLO     RB
        LDI     HIGH (EON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EOH)
        PLO     RB
        LDI     HIGH (EOH)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0FFH
        LBZ     DIE3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EOH)
        PLO     RB
        LDI     HIGH (EOH)
        ADCI    0
        PHI     RB
        LDN     RB
        SHR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (EC)
        PLO     RB
        LDI     HIGH (EC)
        ADCI    0
        PHI     RB
        LDN     RB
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
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
DIE3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    DIE2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
DIE4
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     DIE5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DON)
        PLO     RB
        LDI     HIGH (DON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (DSL)
        PLO     RB
        LDI     HIGH (DSL)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (GRID)
        PLO     RB
        LDI     HIGH (GRID)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODR)
        PLO     RB
        LDI     HIGH (ODR)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0FFH
        LBZ     DIE5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODR)
        PLO     RB
        LDI     HIGH (ODR)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (ODC)
        PLO     RB
        LDI     HIGH (ODC)
        ADCI    0
        PHI     RB
        LDN     RB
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
        LDN     RA
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     2
        PHI     R9
        LDI     1
        PHI     R8
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
DIE5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     3
        LBNZ    DIE4
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDN     RA
        LBZ     DIE6
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OBH)
        PHI     RA
        LDI     LOW (OBH)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     DIE6
        LDI     HIGH (OBH)
        PHI     RA
        LDI     LOW (OBH)
        PLO     RA
        LDN     RA
        SHR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
DIE6
        LDI     HIGH (NDIV)
        PHI     RA
        LDI     LOW (NDIV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FDIRTY)
        PHI     RA
        LDI     LOW (FDIRTY)
        PLO     RA
        LDI     31
        STR     RA
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    STATUS
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        LBZ     GAMEOVER
        LDI     HIGH (SX)
        PHI     RA
        LDI     LOW (SX)
        PLO     RA
        LDI     19
        STR     RA
        LDI     HIGH (OSX)
        PHI     RA
        LDI     LOW (OSX)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (SDIRTY)
        PHI     RA
        LDI     LOW (SDIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DDB)
        PHI     RA
        LDI     LOW (DDB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     40
        SEP     R4
        WORD    WAITF
        LBR     MAIN
GAMEOVER
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     96
        PHI     RC
        LDI     32
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
        LDI     HIGH (TQ20)
        PHI     RB
        LDI     LOW (TQ20)
        PLO     RB
        LDI     15
        PHI     RE
        LDI     15
        PLO     RE
        LDI     150
        SEP     R4
        WORD    MSG
        LDI     HIGH (HI)
        PHI     RA
        LDI     LOW (HI)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (SCORE+1)
        PHI     RA
        LDI     LOW (SCORE+1)
        PLO     RA
        GLO     R8
        SD
        DEC     RA
        GHI     R8
        SDB
        LBNF    GO_9
        LDI     HIGH (SCORE)
        PHI     RC
        LDI     LOW (SCORE)
        PLO     RC
        LDI     HIGH (HI)
        PHI     RD
        LDI     LOW (HI)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     2
        PLO     RE
        SEP     R4
        WORD    COPYMEM
GO_9    LBR     TITLE
TUNE    BYTE    0
ALT     BYTE    081H, 082H, 083H, 084H, 085H, 086H, 087H, 088H, 009H, 00AH, 00BH, 00CH, 08DH, 08EH, 08FH, 090H
SHIPT   BYTE    091H, 092H, 093H, 094H
XAT     BYTE    099H, 09AH
XBT     BYTE    09BH, 09CH
COMT    BYTE    09DH, 09EH
TROWT   BYTE    000H, 001H, 002H, 003H, 003H
ROWPT   BYTE    005H, 004H, 003H, 002H, 002H
ROWPT2  BYTE    00AH, 008H, 006H, 004H
DIV3T   BYTE    000H, 000H, 000H, 001H, 001H, 001H, 002H, 002H, 002H, 003H, 003H, 003H, 004H, 004H, 004H, 005H
        BYTE    005H, 005H, 006H, 006H, 006H, 007H, 007H, 007H
MOD3T   BYTE    000H, 001H, 002H, 000H, 001H, 002H, 000H, 001H, 002H, 000H, 001H, 002H, 000H, 001H, 002H, 000H
        BYTE    001H, 002H, 000H, 001H, 002H, 000H, 001H, 002H
BITT    BYTE    001H, 002H, 004H, 008H, 010H
SCENERUNS
        BYTE    016H, 022H, 001H, 0DCH, 0DCH
        BYTE    00DH, 020H, 001H, 0DCH, 0DCH
        BYTE    009H, 027H, 001H, 01FH, 01FH
        BYTE    013H, 018H, 001H, 01FH, 01FH
        BYTE    002H, 01FH, 001H, 01FH, 01FH
        BYTE    002H, 020H, 001H, 01FH, 01FH
        BYTE    012H, 013H, 001H, 0DCH, 0DCH
        BYTE    001H, 008H, 001H, 01FH, 01FH
        BYTE    00CH, 001H, 001H, 0DCH, 0DCH
        BYTE    002H, 01EH, 001H, 01FH, 01FH
        BYTE    010H, 015H, 001H, 01FH, 01FH
        BYTE    00DH, 005H, 001H, 01FH, 01FH
        BYTE    013H, 008H, 001H, 05BH, 05BH
        BYTE    011H, 021H, 001H, 01FH, 01FH
        BYTE    00FH, 025H, 001H, 01FH, 01FH
        BYTE    003H, 006H, 001H, 01FH, 01FH
        BYTE    011H, 00EH, 001H, 0DCH, 0DCH
        BYTE    016H, 019H, 001H, 01FH, 01FH
        BYTE    00DH, 000H, 001H, 01FH, 01FH
        BYTE    014H, 009H, 001H, 01FH, 01FH
        BYTE    012H, 027H, 001H, 05BH, 05BH
        BYTE    007H, 012H, 001H, 05BH, 05BH
        BYTE    014H, 012H, 001H, 0DCH, 0DCH
        BYTE    011H, 01FH, 001H, 01FH, 01FH
        BYTE    00FH, 01BH, 001H, 0DCH, 0DCH
        BYTE    002H, 004H, 001H, 05BH, 05BH
        BYTE    006H, 003H, 001H, 01FH, 01FH
        BYTE    016H, 018H, 001H, 01FH, 01FH
        BYTE    009H, 007H, 001H, 01FH, 01FH
        BYTE    00BH, 013H, 001H, 01FH, 01FH
        BYTE    013H, 003H, 001H, 05BH, 05BH
        BYTE    015H, 003H, 001H, 01FH, 01FH
        BYTE    012H, 00CH, 001H, 0DCH, 0DCH
        BYTE    00EH, 01FH, 001H, 0DCH, 0DCH
        BYTE    00AH, 008H, 001H, 0DCH, 0DCH
        BYTE    015H, 01EH, 001H, 01FH, 01FH
        BYTE    011H, 01EH, 001H, 0DCH, 0DCH
        BYTE    016H, 01EH, 001H, 0DCH, 0DCH
        BYTE    014H, 00AH, 001H, 01FH, 01FH
        BYTE    004H, 023H, 001H, 01FH, 01FH
        BYTE    008H, 01EH, 001H, 01FH, 01FH
        BYTE    00AH, 007H, 001H, 05BH, 05BH
        BYTE    003H, 01CH, 001H, 01FH, 01FH
        BYTE    00DH, 00EH, 001H, 01FH, 01FH
        BYTE    003H, 003H, 001H, 01FH, 01FH
        BYTE    013H, 00BH, 001H, 01FH, 01FH
        BYTE    009H, 00FH, 001H, 01FH, 01FH
        BYTE    013H, 01CH, 001H, 01FH, 01FH
        BYTE    00EH, 00DH, 001H, 0DCH, 0DCH
        BYTE    014H, 002H, 001H, 0DCH, 0DCH
        BYTE    012H, 00FH, 001H, 0DCH, 0DCH
        BYTE    003H, 002H, 001H, 01FH, 01FH
        BYTE    00FH, 013H, 001H, 01FH, 01FH
        BYTE    011H, 018H, 001H, 05BH, 05BH
        BYTE    001H, 023H, 001H, 01FH, 01FH
        BYTE    003H, 007H, 001H, 0DCH, 0DCH
        BYTE    00BH, 009H, 001H, 0DCH, 0DCH
        BYTE    004H, 010H, 001H, 0DCH, 0DCH
        BYTE    014H, 008H, 001H, 01FH, 01FH
        BYTE    012H, 020H, 001H, 01FH, 01FH
        BYTE    00FH, 020H, 001H, 01FH, 01FH
        BYTE    006H, 012H, 001H, 01FH, 01FH
        BYTE    002H, 00BH, 001H, 05BH, 05BH
        BYTE    003H, 021H, 001H, 01FH, 01FH
        BYTE    006H, 002H, 001H, 0DCH, 0DCH
        BYTE    012H, 01FH, 001H, 01FH, 01FH
        BYTE    015H, 00DH, 001H, 01FH, 01FH
        BYTE    010H, 022H, 001H, 01FH, 01FH
        BYTE    00DH, 023H, 001H, 05BH, 05BH
        BYTE    012H, 016H, 001H, 0DCH, 0DCH
        BYTE    017H, 000H, 028H, 05DH, 05DH, 0FFH
POW5    WORD    10000, 1000, 100, 10, 1
TQ0      TEXT    "   PAUSED    "
        BYTE    0
TQ1      TEXT    "SCORE"
        BYTE    0
TQ2      TEXT    "SHIPS"
        BYTE    0
TQ3      TEXT    "WAVE"
        BYTE    0
TQ4      TEXT    "HI"
        BYTE    0
TQ5      TEXT    " WAVE    "
        BYTE    0
TQ6      TEXT    "STARFALL"
        BYTE    0
TQ7      TEXT    "THE SWARM IS FALLING ON YOUR PLANET."
        BYTE    0
TQ8      TEXT    "HOLD THE LINE AS LONG AS YOU CAN."
        BYTE    0
TQ9      TEXT    "50 POINTS"
        BYTE    0
TQ10     TEXT    "40 POINTS"
        BYTE    0
TQ11     TEXT    "30 POINTS"
        BYTE    0
TQ12     TEXT    "20 POINTS"
        BYTE    0
TQ13     TEXT    "300 POINTS"
        BYTE    0
TQ14     TEXT    "DIVING ALIENS SCORE DOUBLE"
        BYTE    0
TQ15     TEXT    "LEFT RIGHT  MOVE    SPACE / UP  FIRE"
        BYTE    0
TQ16     TEXT    "P  PAUSE    M  SOUND    ESC  QUIT"
        BYTE    0
TQ17     TEXT    "EXTRA SHIP AT 10000 POINTS"
        BYTE    0
TQ18     TEXT    "SPACE  START"
        BYTE    0
TQ19     TEXT    "HI"
        BYTE    0
TQ20     TEXT    " GAME OVER "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C3H, 0CCH, 0D3H, 0E6H, 0E6H, 0D3H, 0CCH, 0C3H
        BYTE    0F0H, 0CCH, 0F2H, 0D9H, 0D9H, 0F2H, 0CCH, 0F0H, 0C3H, 0CCH, 0D3H, 0E4H, 0E4H, 0D3H, 0CCH, 0C3H
        BYTE    0F0H, 0CCH, 0F2H, 0F1H, 0F1H, 0F2H, 0CCH, 0F0H, 061H, 053H, 04FH, 046H, 04FH, 053H, 061H, 040H
        BYTE    061H, 072H, 07CH, 058H, 07CH, 072H, 061H, 040H, 049H, 04BH, 04FH, 046H, 04FH, 04BH, 049H, 040H
        BYTE    064H, 074H, 07CH, 058H, 07CH, 074H, 064H, 040H, 087H, 08BH, 09FH, 0AFH, 0A7H, 092H, 08CH, 080H
        BYTE    0B8H, 0B4H, 0BEH, 0BDH, 0B9H, 092H, 08CH, 080H, 087H, 08BH, 09FH, 0AFH, 0A7H, 08AH, 091H, 080H
        BYTE    0B8H, 0B4H, 0BEH, 0BDH, 0B9H, 094H, 0A2H, 080H, 098H, 0BCH, 0BFH, 0ADH, 0BFH, 089H, 091H, 080H
        BYTE    086H, 08FH, 0BFH, 0ADH, 0BFH, 0A4H, 0A2H, 080H, 098H, 0BCH, 0BFH, 0ADH, 0BFH, 093H, 0A1H, 080H
        BYTE    086H, 08FH, 0BFH, 0ADH, 0BFH, 0B2H, 0A1H, 080H, 0C1H, 0C1H, 0C3H, 0C2H, 0C7H, 0C6H, 0CFH, 0DBH
        BYTE    0E0H, 0E0H, 0F0H, 0D0H, 0F8H, 0D8H, 0FCH, 0F6H, 0FFH, 0EFH, 0E7H, 0C6H, 004H, 004H, 000H, 000H
        BYTE    0FFH, 0FDH, 0F9H, 0D8H, 008H, 008H, 000H, 000H, 083H, 083H, 083H, 083H, 080H, 080H, 080H, 080H
        BYTE    080H, 080H, 080H, 080H, 083H, 083H, 083H, 083H, 008H, 01CH, 008H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 008H, 01CH, 008H, 000H, 080H, 088H, 085H, 08BH, 085H, 088H, 080H, 080H
        BYTE    080H, 088H, 090H, 0A8H, 090H, 088H, 080H, 080H, 021H, 011H, 000H, 038H, 000H, 011H, 021H, 000H
        BYTE    002H, 004H, 000H, 00EH, 000H, 004H, 002H, 000H, 080H, 080H, 0BCH, 08FH, 0BCH, 080H, 080H, 080H
        BYTE    080H, 081H, 087H, 0BFH, 087H, 081H, 080H, 080H, 040H, 040H, 040H, 042H, 040H, 040H, 040H, 040H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0D0H, 0C0H
        BYTE    0C0H, 0C0H, 0E0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0BFH, 0AFH, 0BFH, 09BH, 0BFH, 0B7H, 0BFH, 0BFH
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
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        END

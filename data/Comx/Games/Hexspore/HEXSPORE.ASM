;=====================================================================
; HEXSPORE.ASM - HEXSPORE for the COMX-35 (1802 machine code, A18 syntax)
; An original hex-board strategy game: code, graphics and sound all new.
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
HL      EQU     0AB3DH
CUR     EQU     0AB7AH
SEL     EQU     0AB7BH
TURN    EQU     0AB7CH
MODE    EQU     0AB7DH
LEVEL   EQU     0AB7EH
BRD     EQU     0AB7FH
CNT1    EQU     0AB80H
CNT2    EQU     0AB81H
CNTE    EQU     0AB82H
FTIM    EQU     0AB83H
FLT     EQU     0AB84H
BS      EQU     0AB85H
BD      EQU     0AB86H
BSC     EQU     0AB87H
AS      EQU     0AB88H
AK      EQU     0AB89H
AT      EQU     0AB8AH
SC      EQU     0AB8BH
CV      EQU     0AB8CH
MS      EQU     0AB8DH
MD      EQU     0AB8EH
CLONE   EQU     0AB8FH
TI      EQU     0AB90H
TT      EQU     0AB91H
OC      EQU     0AB92H
LOOPI   EQU     0AB93H
LOOPJ   EQU     0AB94H
TA      EQU     0AB95H
TB      EQU     0AB96H
TC      EQU     0AB97H
TD      EQU     0AB98H
TE      EQU     0AB99H
TF      EQU     0AB9AH
HCUR    EQU     0AB9BH
SCORE   EQU     0AB9CH
PHASE   EQU     0AB9EH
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
        LDI     HIGH (BRD)
        PHI     RA
        LDI     LOW (BRD)
        PLO     RA
        LDI     0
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
NADR    PLO     RF
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    NA2
        GLO     RF
        SHL
        ADI     LOW (N1P)
        PLO     RB
        LDI     HIGH (N1P)
        ADCI    0
        PHI     RB
        LDA     RB
        PHI     RC
        LDN     RB
        PLO     RC
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RC
        ADD
        PLO     RC
        GHI     RC
        ADCI    0
        PHI     RC
        LDN     RC
        SEP     R5
NA2     PLO     R9
        GLO     RF
        SHL
        ADI     LOW (N2P)
        PLO     RB
        LDI     HIGH (N2P)
        ADCI    0
        PHI     RB
        LDA     RB
        PHI     RC
        LDN     RB
        PLO     RC
        GLO     R9
        STR     R2
        GLO     RC
        ADD
        PLO     RC
        GHI     RC
        ADCI    0
        PHI     RC
        LDN     RC
        SEP     R5
BAT     PLO     RF
        XRI     0FFH
        LBNZ    BA1
        LDI     3
        SEP     R5
BA1     GLO     RF
        ADI     LOW (B)
        PLO     RC
        LDI     HIGH (B)
        ADCI    0
        PHI     RC
        LDN     RC
        SEP     R5
HASMOVE
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDI     0
        STR     RA
HM1
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NADR
        SEP     R4
        WORD    BAT
        LBZ     HM2
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     18
        LBNZ    HM1
        LDI     0
        SEP     R5
HM2     LDI     1
        SEP     R5
CANMOVE
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
CM1
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    CM2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    HASMOVE
        LBNZ    CM3
CM2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     61
        LBNZ    CM1
        LDI     0
        SEP     R5
CM3     LDI     1
        SEP     R5
ADJCNT
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDI     0
        STR     RA
AJ1
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NADR
        SEP     R4
        WORD    BAT
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    AJ2
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
AJ2
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    AJ1
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SEP     R5
COUNT
        LDI     HIGH (CNT1)
        PHI     RA
        LDI     LOW (CNT1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CNT2)
        PHI     RA
        LDI     LOW (CNT2)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CNTE)
        PHI     RA
        LDI     LOW (CNTE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
CO1
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        LBNZ    CO2
        LDI     HIGH (CNTE)
        PHI     RA
        LDI     LOW (CNTE)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     CO4
CO2     XRI     1
        LBNZ    CO3
        LDI     HIGH (CNT1)
        PHI     RA
        LDI     LOW (CNT1)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     CO4
CO3
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     2
        LBNZ    CO4
        LDI     HIGH (CNT2)
        PHI     RA
        LDI     LOW (CNT2)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
CO4
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     61
        LBNZ    CO1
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
        XRI     3
        LBNZ    DW1
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDI     7
        STR     RA
        LBR     DW9
DW1
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DW2
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDI     4
        STR     RA
        LBR     DW9
DW2
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDN     RA
        LBZ     DW3
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DW3
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDI     3
        STR     RA
        LBR     DW9
DW3
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (HL)
        PLO     RB
        LDI     HIGH (HL)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     DW4
        ADI     4
        PLO     R7
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     DW9
DW4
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
DW9
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (HXROW)
        PLO     RB
        LDI     HIGH (HXROW)
        ADCI    0
        PHI     RB
        LDN     RB
        PHI     RE
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (HXCOL)
        PLO     RB
        LDI     HIGH (HXCOL)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     RE
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW (TILET)
        PLO     RB
        LDI     HIGH (TILET)
        ADCI    0
        PHI     RB
        LDI     4
        PHI     R9
        LDI     2
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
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
        XRI     61
        LBNZ    DA1
        SEP     R5
MARK
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDI     0
        STR     RA
MK1
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NADR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    BAT
        LBNZ    MK2
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    MK1B
        LDI     1
        LBR     MK1C
MK1B    LDI     2
MK1C
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        ADI     LOW (HL)
        PLO     RB
        LDI     HIGH (HL)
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
        SEP     R4
        WORD    DRAWC
MK2
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     18
        LBNZ    MK1
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        SEP     R5
CLRSEL
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    CLS0
        SEP     R5
CLS0
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDI     0
        STR     RA
CLS1
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NADR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        XRI     0FFH
        LBZ     CLS2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        ADI     LOW (HL)
        PLO     RB
        LDI     HIGH (HL)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     CLS2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        ADI     LOW (HL)
        PLO     RB
        LDI     HIGH (HL)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
CLS2
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     18
        LBNZ    CLS1
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        SEP     R5
STATUS
        SEP     R4
        WORD    COUNT
        LDI     0
        PHI     RE
        LDI     1
        PLO     RE
        LDI     222
        SEP     R1
        LDI     HIGH (TQ0)
        PHI     RB
        LDI     LOW (TQ0)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     0
        PHI     RE
        LDI     36
        PLO     RE
        LDI     95
        SEP     R1
        LDI     HIGH (TQ1)
        PHI     RB
        LDI     LOW (TQ1)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (CNT1)
        PHI     RA
        LDI     LOW (CNT1)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     0
        PHI     RE
        LDI     7
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     HIGH (CNT2)
        PHI     RA
        LDI     LOW (CNT2)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     0
        PHI     RE
        LDI     27
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     HIGH (TQ2)
        PHI     RB
        LDI     LOW (TQ2)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     15
        PLO     RE
        LDI     128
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
        LDI     HIGH (TQ3)
        PHI     RB
        LDI     LOW (TQ3)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     9
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
TM2
        LDI     HIGH (TQ4)
        PHI     RB
        LDI     LOW (TQ4)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     9
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
DOMOVE
        LDI     HIGH (CLONE)
        PHI     RA
        LDI     LOW (CLONE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDI     0
        STR     RA
DM1
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NADR
        STR     R2
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DM2
        LDI     HIGH (CLONE)
        PHI     RA
        LDI     LOW (CLONE)
        PLO     RA
        LDI     1
        STR     RA
DM2
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    DM1
        LDI     HIGH (CLONE)
        PHI     RA
        LDI     LOW (CLONE)
        PLO     RA
        LDN     RA
        LBNZ    DM3
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     12
        PHI     RC
        LDI     4
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LBR     DM4
DM3
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     24
        PHI     RC
        LDI     6
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
DM4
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
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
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
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     8
        SEP     R4
        WORD    WAITF
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     3
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDI     0
        STR     RA
DM5
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NADR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    BAT
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DM6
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
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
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
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     6
        PHI     RC
        LDI     136
        PLO     RC
        LDI     3
        SEP     R4
        WORD    NOISE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     16
        PHI     RC
        LDI     3
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        LDI     6
        SEP     R4
        WORD    WAITF
DM6
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    DM5
        SEP     R4
        WORD    STATUS
        SEP     R5
AI
        LDI     HIGH (BSC)
        PHI     RA
        LDI     LOW (BSC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BS)
        PHI     RA
        LDI     LOW (BS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (AS)
        PHI     RA
        LDI     LOW (AS)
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
AI1
        LDI     HIGH (AS)
        PHI     RA
        LDI     LOW (AS)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    AI9
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDI     0
        STR     RA
AI2
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (AS)
        PHI     RA
        LDI     LOW (AS)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NADR
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    BAT
        LBNZ    AI8
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     3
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
        SEP     R4
        WORD    ADJCNT
        PLO     R7
        LDI     HIGH (CV)
        PHI     RA
        LDI     LOW (CV)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    AI3
        SEP     R4
        WORD    RAND
        ANI     7
        ADI     64
        STR     R2
        LDI     HIGH (CV)
        PHI     RA
        LDI     LOW (CV)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     AI7
AI3
        LDI     HIGH (CV)
        PHI     RA
        LDI     LOW (CV)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     64
        PLO     R7
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    AI4
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        ADI     3
        STR     RA
AI4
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
        LBNZ    AI7
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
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
        SEP     R4
        WORD    ADJCNT
        STR     R2
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        SMI     6
        LBNF    AI7
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (AS)
        PHI     RA
        LDI     LOW (AS)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    ADJCNT
        SHL
        STR     R2
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        SM
        STR     RA
AI7
        LDI     HIGH (BSC)
        PHI     RA
        LDI     LOW (BSC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        SM
        LBZ     AI8
        LBNF    AI8
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BSC)
        PHI     RA
        LDI     LOW (BSC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (AS)
        PHI     RA
        LDI     LOW (AS)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BS)
        PHI     RA
        LDI     LOW (BS)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BD)
        PHI     RA
        LDI     LOW (BD)
        PLO     RA
        GLO     R7
        STR     RA
AI8
        LDI     HIGH (AT)
        PHI     RA
        LDI     LOW (AT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     18
        LBNZ    AI2
AI9
        LDI     HIGH (AS)
        PHI     RA
        LDI     LOW (AS)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     61
        LBNZ    AI1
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
        LDI     190
        SEP     R1
        LBR     OP2
OP1
        LDI     11
        PHI     RE
        LDI     4
        PLO     RE
        LDI     190
        SEP     R1
OP2
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    OP3
        LDI     HIGH (TQ5)
        PHI     RB
        LDI     LOW (TQ5)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     OP5
OP3
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    OP4
        LDI     HIGH (TQ6)
        PHI     RB
        LDI     LOW (TQ6)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     OP5
OP4
        LDI     HIGH (TQ7)
        PHI     RB
        LDI     LOW (TQ7)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
OP5
        LDI     HIGH (BRD)
        PHI     RA
        LDI     LOW (BRD)
        PLO     RA
        LDN     RA
        ADI     0B1H
        PLO     R7
        LDI     14
        PHI     RE
        LDI     16
        PLO     RE
        LDI     0
        PHI     R7
        GLO     R7
        SEP     R1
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
        LDI     HIGH (TQ8)
        PHI     RB
        LDI     LOW (TQ8)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ9)
        PHI     RB
        LDI     LOW (TQ9)
        PLO     RB
        LDI     3
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ10)
        PHI     RB
        LDI     LOW (TQ10)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ11)
        PHI     RB
        LDI     LOW (TQ11)
        PLO     RB
        LDI     5
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ12)
        PHI     RB
        LDI     LOW (TQ12)
        PLO     RB
        LDI     6
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ13)
        PHI     RB
        LDI     LOW (TQ13)
        PLO     RB
        LDI     7
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ14)
        PHI     RB
        LDI     LOW (TQ14)
        PLO     RB
        LDI     8
        PHI     RE
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ15)
        PHI     RB
        LDI     LOW (TQ15)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ16)
        PHI     RB
        LDI     LOW (TQ16)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ17)
        PHI     RB
        LDI     LOW (TQ17)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ18)
        PHI     RB
        LDI     LOW (TQ18)
        PLO     RB
        LDI     14
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ19)
        PHI     RB
        LDI     LOW (TQ19)
        PLO     RB
        LDI     17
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
        LDI     18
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
        LDI     19
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ22)
        PHI     RB
        LDI     LOW (TQ22)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     14
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     1
        PHI     RE
        LDI     13
        PLO     RE
        LDI     222
        SEP     R1
        LDI     1
        PHI     RE
        LDI     25
        PLO     RE
        LDI     95
        SEP     R1
        SEP     R4
        WORD    OPTIONS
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
        XRI     'B'
        LBNZ    TW5
        LDI     HIGH (BRD)
        PHI     RA
        LDI     LOW (BRD)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     3
        LBNZ    TW9
        LDI     HIGH (BRD)
        PHI     RA
        LDI     LOW (BRD)
        PLO     RA
        LDI     0
        STR     RA
        LBR     TW9
TW5     GLO     R9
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
NEWGAME
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    BEGIN
        LDI     20H
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (BRD)
        PHI     RA
        LDI     LOW (BRD)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW (BRDP)
        PLO     RB
        LDI     HIGH (BRDP)
        ADCI    0
        PHI     RB
        LDA     RB
        PHI     RC
        LDN     RB
        PLO     RC
        LDI     HIGH (B)
        PHI     RD
        LDI     LOW (B)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     61
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (HL)
        PHI     RD
        LDI     LOW (HL)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     61
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDI     30
        STR     RA
        LDI     HIGH (HCUR)
        PHI     RA
        LDI     LOW (HCUR)
        PLO     RA
        LDI     30
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDI     12
        STR     RA
        SEP     R4
        WORD    DRAWALL
        SEP     R4
        WORD    STATUS
        LDI     HIGH (TQ23)
        PHI     RB
        LDI     LOW (TQ23)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    TURNMSG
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
        LDI     12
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
        WORD    FRAME
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    HU1
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDI     12
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
HU1
        SEP     R4
        WORD    GETKEY
        LBZ     HUMAN
        PLO     R9
        GLO     R9
        XRI     K_UP
        LBNZ    L1
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     LOW (UPT)
        PLO     RB
        LDI     HIGH (UPT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDI     12
        STR     RA
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LBR     HUMAN
L1
        GLO     R9
        XRI     K_DOWN
        LBNZ    L2
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     LOW (DNT)
        PLO     RB
        LDI     HIGH (DNT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDI     12
        STR     RA
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LBR     HUMAN
L2
        GLO     R9
        XRI     K_LEFT
        LBNZ    L3
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     LOW (LFT)
        PLO     RB
        LDI     HIGH (LFT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDI     12
        STR     RA
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LBR     HUMAN
L3
        GLO     R9
        XRI     K_RIGHT
        LBNZ    L4
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     LOW (RTT)
        PLO     RB
        LDI     HIGH (RTT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDI     12
        STR     RA
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LBR     HUMAN
L4
        GLO     R9
        XRI     K_ESC
        LBNZ    HU3
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     TITLE
        SEP     R4
        WORD    CLRSEL
        LBR     HUMAN
HU3     GLO     R9
        XRI     'M'
        LBNZ    HU4
        SEP     R4
        WORD    TOGSND
        LBR     HUMAN
HU4     GLO     R9
        XRI     20H
        LBZ     ACTION
        GLO     R9
        XRI     5FH
        LBZ     ACTION
        GLO     R9
        XRI     K_CR
        LBZ     ACTION
        LBR     HUMAN
ACTION
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    AC3
AC1
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    BUZZ
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    HASMOVE
        LBZ     BUZZ
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MARK
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     32
        PHI     RC
        LDI     3
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LBR     HUMAN
AC3
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    AC4
        SEP     R4
        WORD    CLRSEL
        LBR     HUMAN
AC4
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     LOW (HL)
        PLO     RB
        LDI     HIGH (HL)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     AC5
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CLRSEL
        SEP     R4
        WORD    DOMOVE
        LBR     AFTER
AC5
        SEP     R4
        WORD    CLRSEL
        LBR     AC1
BUZZ
        LDI     15
        PHI     RC
        LDI     136
        PLO     RC
        LDI     6
        SEP     R4
        WORD    NOISE
        LBR     HUMAN
COMPUTER
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (TQ24)
        PHI     RB
        LDI     LOW (TQ24)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     9
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     20
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    AI
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (HCUR)
        PHI     RA
        LDI     LOW (HCUR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BS)
        PHI     RA
        LDI     LOW (BS)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BS)
        PHI     RA
        LDI     LOW (BS)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        SEP     R4
        WORD    MARK
        LDI     40
        SEP     R4
        WORD    WAITF
        LDI     HIGH (BS)
        PHI     RA
        LDI     LOW (BS)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BD)
        PHI     RA
        LDI     LOW (BD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CLRSEL
        LDI     HIGH (HCUR)
        PHI     RA
        LDI     LOW (HCUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    DOMOVE
AFTER
        SEP     R4
        WORD    COUNT
        LDI     HIGH (CNTE)
        PHI     RA
        LDI     LOW (CNTE)
        PLO     RA
        LDN     RA
        LBZ     GAMEEND
        LDI     HIGH (CNT1)
        PHI     RA
        LDI     LOW (CNT1)
        PLO     RA
        LDN     RA
        LBZ     GAMEEND
        LDI     HIGH (CNT2)
        PHI     RA
        LDI     LOW (CNT2)
        PLO     RA
        LDN     RA
        LBZ     GAMEEND
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     3
        SEP     R4
        WORD    CANMOVE
        LBZ     AF2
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
AF2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
AF3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        LBNZ    AF4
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
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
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
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     20
        PHI     RC
        LDI     2
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LDI     3
        SEP     R4
        WORD    WAITF
AF4
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     61
        LBNZ    AF3
        SEP     R4
        WORD    STATUS
GAMEEND
        SEP     R4
        WORD    COUNT
        SEP     R4
        WORD    STATUS
        LDI     HIGH (FLT)
        PHI     RA
        LDI     LOW (FLT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (CNT1)
        PHI     RA
        LDI     LOW (CNT1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CNT2)
        PHI     RA
        LDI     LOW (CNT2)
        PLO     RA
        LDN     RA
        SM
        LBZ     GE3
        LBDF    GE2
        LDI     HIGH (TQ25)
        PHI     RB
        LDI     LOW (TQ25)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     9
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     GE4
GE2
        LDI     HIGH (TQ26)
        PHI     RB
        LDI     LOW (TQ26)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     9
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     GE4
GE3
        LDI     HIGH (TQ27)
        PHI     RB
        LDI     LOW (TQ27)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     9
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
GE4
        LDI     HIGH (TQ28)
        PHI     RB
        LDI     LOW (TQ28)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     3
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
GE5
        LDI     HIGH (PHASE)
        PHI     RA
        LDI     LOW (PHASE)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     GE5
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        XRI     20H
        LBZ     NEWGAME
        GLO     R9
        XRI     5FH
        LBZ     NEWGAME
        GLO     R9
        XRI     K_CR
        LBZ     NEWGAME
        LBR     GE5
TUNE    BYTE    0
TILET   BYTE    001H, 002H, 002H, 003H, 004H, 005H, 005H, 006H, 087H, 088H, 089H, 08AH, 08BH, 08CH, 08DH, 08EH
        BYTE    00FH, 010H, 011H, 012H, 013H, 014H, 015H, 016H, 097H, 098H, 098H, 099H, 09AH, 09BH, 09BH, 09CH
        BYTE    08FH, 090H, 091H, 092H, 093H, 094H, 095H, 096H, 017H, 018H, 018H, 019H, 01AH, 01BH, 01BH, 01CH
        BYTE    01DH, 01EH, 01EH, 01FH, 05BH, 05CH, 05CH, 05DH, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H
HXROW   BYTE    003H, 003H, 003H, 003H, 003H, 005H, 005H, 005H, 005H, 005H, 005H, 007H, 007H, 007H, 007H, 007H
        BYTE    007H, 007H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 00BH, 00BH, 00BH, 00BH, 00BH, 00BH
        BYTE    00BH, 00BH, 00BH, 00DH, 00DH, 00DH, 00DH, 00DH, 00DH, 00DH, 00DH, 00FH, 00FH, 00FH, 00FH, 00FH
        BYTE    00FH, 00FH, 011H, 011H, 011H, 011H, 011H, 011H, 013H, 013H, 013H, 013H, 013H
HXCOL   BYTE    00AH, 00EH, 012H, 016H, 01AH, 008H, 00CH, 010H, 014H, 018H, 01CH, 006H, 00AH, 00EH, 012H, 016H
        BYTE    01AH, 01EH, 004H, 008H, 00CH, 010H, 014H, 018H, 01CH, 020H, 002H, 006H, 00AH, 00EH, 012H, 016H
        BYTE    01AH, 01EH, 022H, 004H, 008H, 00CH, 010H, 014H, 018H, 01CH, 020H, 006H, 00AH, 00EH, 012H, 016H
        BYTE    01AH, 01EH, 008H, 00CH, 010H, 014H, 018H, 01CH, 00AH, 00EH, 012H, 016H, 01AH
UPT     BYTE    000H, 001H, 002H, 003H, 004H, 000H, 000H, 001H, 002H, 003H, 004H, 005H, 005H, 006H, 007H, 008H
        BYTE    009H, 00AH, 00BH, 00BH, 00CH, 00DH, 00EH, 00FH, 010H, 011H, 012H, 012H, 013H, 014H, 015H, 016H
        BYTE    017H, 018H, 019H, 01AH, 01BH, 01CH, 01DH, 01EH, 01FH, 020H, 021H, 023H, 024H, 025H, 026H, 027H
        BYTE    028H, 029H, 02BH, 02CH, 02DH, 02EH, 02FH, 030H, 032H, 033H, 034H, 035H, 036H
DNT     BYTE    005H, 006H, 007H, 008H, 009H, 00BH, 00CH, 00DH, 00EH, 00FH, 010H, 012H, 013H, 014H, 015H, 016H
        BYTE    017H, 018H, 01AH, 01BH, 01CH, 01DH, 01EH, 01FH, 020H, 021H, 023H, 023H, 024H, 025H, 026H, 027H
        BYTE    028H, 029H, 02AH, 02BH, 02BH, 02CH, 02DH, 02EH, 02FH, 030H, 031H, 032H, 032H, 033H, 034H, 035H
        BYTE    036H, 037H, 038H, 038H, 039H, 03AH, 03BH, 03CH, 038H, 039H, 03AH, 03BH, 03CH
LFT     BYTE    000H, 000H, 001H, 002H, 003H, 005H, 005H, 006H, 007H, 008H, 009H, 00BH, 00BH, 00CH, 00DH, 00EH
        BYTE    00FH, 010H, 012H, 012H, 013H, 014H, 015H, 016H, 017H, 018H, 01AH, 01AH, 01BH, 01CH, 01DH, 01EH
        BYTE    01FH, 020H, 021H, 023H, 023H, 024H, 025H, 026H, 027H, 028H, 029H, 02BH, 02BH, 02CH, 02DH, 02EH
        BYTE    02FH, 030H, 032H, 032H, 033H, 034H, 035H, 036H, 038H, 038H, 039H, 03AH, 03BH
RTT     BYTE    001H, 002H, 003H, 004H, 004H, 006H, 007H, 008H, 009H, 00AH, 00AH, 00CH, 00DH, 00EH, 00FH, 010H
        BYTE    011H, 011H, 013H, 014H, 015H, 016H, 017H, 018H, 019H, 019H, 01BH, 01CH, 01DH, 01EH, 01FH, 020H
        BYTE    021H, 022H, 022H, 024H, 025H, 026H, 027H, 028H, 029H, 02AH, 02AH, 02CH, 02DH, 02EH, 02FH, 030H
        BYTE    031H, 031H, 033H, 034H, 035H, 036H, 037H, 037H, 039H, 03AH, 03BH, 03CH, 03CH
N1T     BYTE    001H, 0FFH, 006H, 0FFH, 0FFH, 005H, 002H, 000H, 007H, 0FFH, 0FFH, 006H, 003H, 001H, 008H, 0FFH
        BYTE    0FFH, 007H, 004H, 002H, 009H, 0FFH, 0FFH, 008H, 0FFH, 003H, 00AH, 0FFH, 0FFH, 009H, 006H, 0FFH
        BYTE    00CH, 0FFH, 000H, 00BH, 007H, 005H, 00DH, 000H, 001H, 00CH, 008H, 006H, 00EH, 001H, 002H, 00DH
        BYTE    009H, 007H, 00FH, 002H, 003H, 00EH, 00AH, 008H, 010H, 003H, 004H, 00FH, 0FFH, 009H, 011H, 004H
        BYTE    0FFH, 010H, 00CH, 0FFH, 013H, 0FFH, 005H, 012H, 00DH, 00BH, 014H, 005H, 006H, 013H, 00EH, 00CH
        BYTE    015H, 006H, 007H, 014H, 00FH, 00DH, 016H, 007H, 008H, 015H, 010H, 00EH, 017H, 008H, 009H, 016H
        BYTE    011H, 00FH, 018H, 009H, 00AH, 017H, 0FFH, 010H, 019H, 00AH, 0FFH, 018H, 013H, 0FFH, 01BH, 0FFH
        BYTE    00BH, 01AH, 014H, 012H, 01CH, 00BH, 00CH, 01BH, 015H, 013H, 01DH, 00CH, 00DH, 01CH, 016H, 014H
        BYTE    01EH, 00DH, 00EH, 01DH, 017H, 015H, 01FH, 00EH, 00FH, 01EH, 018H, 016H, 020H, 00FH, 010H, 01FH
        BYTE    019H, 017H, 021H, 010H, 011H, 020H, 0FFH, 018H, 022H, 011H, 0FFH, 021H, 01BH, 0FFH, 023H, 0FFH
        BYTE    012H, 0FFH, 01CH, 01AH, 024H, 012H, 013H, 023H, 01DH, 01BH, 025H, 013H, 014H, 024H, 01EH, 01CH
        BYTE    026H, 014H, 015H, 025H, 01FH, 01DH, 027H, 015H, 016H, 026H, 020H, 01EH, 028H, 016H, 017H, 027H
        BYTE    021H, 01FH, 029H, 017H, 018H, 028H, 022H, 020H, 02AH, 018H, 019H, 029H, 0FFH, 021H, 0FFH, 019H
        BYTE    0FFH, 02AH, 024H, 0FFH, 02BH, 01AH, 01BH, 0FFH, 025H, 023H, 02CH, 01BH, 01CH, 02BH, 026H, 024H
        BYTE    02DH, 01CH, 01DH, 02CH, 027H, 025H, 02EH, 01DH, 01EH, 02DH, 028H, 026H, 02FH, 01EH, 01FH, 02EH
        BYTE    029H, 027H, 030H, 01FH, 020H, 02FH, 02AH, 028H, 031H, 020H, 021H, 030H, 0FFH, 029H, 0FFH, 021H
        BYTE    022H, 031H, 02CH, 0FFH, 032H, 023H, 024H, 0FFH, 02DH, 02BH, 033H, 024H, 025H, 032H, 02EH, 02CH
        BYTE    034H, 025H, 026H, 033H, 02FH, 02DH, 035H, 026H, 027H, 034H, 030H, 02EH, 036H, 027H, 028H, 035H
        BYTE    031H, 02FH, 037H, 028H, 029H, 036H, 0FFH, 030H, 0FFH, 029H, 02AH, 037H, 033H, 0FFH, 038H, 02BH
        BYTE    02CH, 0FFH, 034H, 032H, 039H, 02CH, 02DH, 038H, 035H, 033H, 03AH, 02DH, 02EH, 039H, 036H, 034H
        BYTE    03BH, 02EH, 02FH, 03AH, 037H, 035H, 03CH, 02FH, 030H, 03BH, 0FFH, 036H, 0FFH, 030H, 031H, 03CH
        BYTE    039H, 0FFH, 0FFH, 032H, 033H, 0FFH, 03AH, 038H, 0FFH, 033H, 034H, 0FFH, 03BH, 039H, 0FFH, 034H
        BYTE    035H, 0FFH, 03CH, 03AH, 0FFH, 035H, 036H, 0FFH, 0FFH, 03BH, 0FFH, 036H, 037H, 0FFH
N2T     BYTE    002H, 007H, 00BH, 00CH, 00DH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 003H, 005H, 008H, 00CH
        BYTE    00DH, 00EH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 000H, 004H, 006H, 009H, 00DH, 00EH, 00FH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 001H, 007H, 00AH, 00EH, 00FH, 010H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    002H, 008H, 00FH, 010H, 011H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 001H, 007H, 00DH, 012H
        BYTE    013H, 014H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 002H, 008H, 00BH, 00EH, 013H, 014H, 015H, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 000H, 003H, 005H, 009H, 00CH, 00FH, 014H, 015H, 016H, 0FFH, 0FFH, 0FFH
        BYTE    001H, 004H, 006H, 00AH, 00DH, 010H, 015H, 016H, 017H, 0FFH, 0FFH, 0FFH, 002H, 007H, 00EH, 011H
        BYTE    016H, 017H, 018H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 003H, 008H, 00FH, 017H, 018H, 019H, 0FFH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 000H, 006H, 00DH, 014H, 01AH, 01BH, 01CH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    000H, 001H, 007H, 00EH, 012H, 015H, 01BH, 01CH, 01DH, 0FFH, 0FFH, 0FFH, 000H, 001H, 002H, 005H
        BYTE    008H, 00BH, 00FH, 013H, 016H, 01CH, 01DH, 01EH, 001H, 002H, 003H, 006H, 009H, 00CH, 010H, 014H
        BYTE    017H, 01DH, 01EH, 01FH, 002H, 003H, 004H, 007H, 00AH, 00DH, 011H, 015H, 018H, 01EH, 01FH, 020H
        BYTE    003H, 004H, 008H, 00EH, 016H, 019H, 01FH, 020H, 021H, 0FFH, 0FFH, 0FFH, 004H, 009H, 00FH, 017H
        BYTE    020H, 021H, 022H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 005H, 00CH, 014H, 01CH, 023H, 024H, 0FFH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 005H, 006H, 00DH, 015H, 01AH, 01DH, 023H, 024H, 025H, 0FFH, 0FFH, 0FFH
        BYTE    005H, 006H, 007H, 00BH, 00EH, 012H, 016H, 01BH, 01EH, 024H, 025H, 026H, 006H, 007H, 008H, 00CH
        BYTE    00FH, 013H, 017H, 01CH, 01FH, 025H, 026H, 027H, 007H, 008H, 009H, 00DH, 010H, 014H, 018H, 01DH
        BYTE    020H, 026H, 027H, 028H, 008H, 009H, 00AH, 00EH, 011H, 015H, 019H, 01EH, 021H, 027H, 028H, 029H
        BYTE    009H, 00AH, 00FH, 016H, 01FH, 022H, 028H, 029H, 02AH, 0FFH, 0FFH, 0FFH, 00AH, 010H, 017H, 020H
        BYTE    029H, 02AH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 00BH, 013H, 01CH, 024H, 02BH, 0FFH, 0FFH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 00BH, 00CH, 014H, 01DH, 025H, 02BH, 02CH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    00BH, 00CH, 00DH, 012H, 015H, 01AH, 01EH, 023H, 026H, 02BH, 02CH, 02DH, 00CH, 00DH, 00EH, 013H
        BYTE    016H, 01BH, 01FH, 024H, 027H, 02CH, 02DH, 02EH, 00DH, 00EH, 00FH, 014H, 017H, 01CH, 020H, 025H
        BYTE    028H, 02DH, 02EH, 02FH, 00EH, 00FH, 010H, 015H, 018H, 01DH, 021H, 026H, 029H, 02EH, 02FH, 030H
        BYTE    00FH, 010H, 011H, 016H, 019H, 01EH, 022H, 027H, 02AH, 02FH, 030H, 031H, 010H, 011H, 017H, 01FH
        BYTE    028H, 030H, 031H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 011H, 018H, 020H, 029H, 031H, 0FFH, 0FFH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 012H, 013H, 01CH, 025H, 02CH, 032H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    012H, 013H, 014H, 01AH, 01DH, 026H, 02DH, 032H, 033H, 0FFH, 0FFH, 0FFH, 013H, 014H, 015H, 01BH
        BYTE    01EH, 023H, 027H, 02BH, 02EH, 032H, 033H, 034H, 014H, 015H, 016H, 01CH, 01FH, 024H, 028H, 02CH
        BYTE    02FH, 033H, 034H, 035H, 015H, 016H, 017H, 01DH, 020H, 025H, 029H, 02DH, 030H, 034H, 035H, 036H
        BYTE    016H, 017H, 018H, 01EH, 021H, 026H, 02AH, 02EH, 031H, 035H, 036H, 037H, 017H, 018H, 019H, 01FH
        BYTE    022H, 027H, 02FH, 036H, 037H, 0FFH, 0FFH, 0FFH, 018H, 019H, 020H, 028H, 030H, 037H, 0FFH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 01AH, 01BH, 01CH, 025H, 02DH, 033H, 038H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    01BH, 01CH, 01DH, 023H, 026H, 02EH, 034H, 038H, 039H, 0FFH, 0FFH, 0FFH, 01CH, 01DH, 01EH, 024H
        BYTE    027H, 02BH, 02FH, 032H, 035H, 038H, 039H, 03AH, 01DH, 01EH, 01FH, 025H, 028H, 02CH, 030H, 033H
        BYTE    036H, 039H, 03AH, 03BH, 01EH, 01FH, 020H, 026H, 029H, 02DH, 031H, 034H, 037H, 03AH, 03BH, 03CH
        BYTE    01FH, 020H, 021H, 027H, 02AH, 02EH, 035H, 03BH, 03CH, 0FFH, 0FFH, 0FFH, 020H, 021H, 022H, 028H
        BYTE    02FH, 036H, 03CH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 023H, 024H, 025H, 02DH, 034H, 039H, 0FFH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 024H, 025H, 026H, 02BH, 02EH, 035H, 03AH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    025H, 026H, 027H, 02CH, 02FH, 032H, 036H, 038H, 03BH, 0FFH, 0FFH, 0FFH, 026H, 027H, 028H, 02DH
        BYTE    030H, 033H, 037H, 039H, 03CH, 0FFH, 0FFH, 0FFH, 027H, 028H, 029H, 02EH, 031H, 034H, 03AH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 028H, 029H, 02AH, 02FH, 035H, 03BH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    02BH, 02CH, 02DH, 034H, 03AH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 02CH, 02DH, 02EH, 032H
        BYTE    035H, 03BH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 02DH, 02EH, 02FH, 033H, 036H, 038H, 03CH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 02EH, 02FH, 030H, 034H, 037H, 039H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    02FH, 030H, 031H, 035H, 03AH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
N1P
        WORD    N1T+0
        WORD    N1T+6
        WORD    N1T+12
        WORD    N1T+18
        WORD    N1T+24
        WORD    N1T+30
        WORD    N1T+36
        WORD    N1T+42
        WORD    N1T+48
        WORD    N1T+54
        WORD    N1T+60
        WORD    N1T+66
        WORD    N1T+72
        WORD    N1T+78
        WORD    N1T+84
        WORD    N1T+90
        WORD    N1T+96
        WORD    N1T+102
        WORD    N1T+108
        WORD    N1T+114
        WORD    N1T+120
        WORD    N1T+126
        WORD    N1T+132
        WORD    N1T+138
        WORD    N1T+144
        WORD    N1T+150
        WORD    N1T+156
        WORD    N1T+162
        WORD    N1T+168
        WORD    N1T+174
        WORD    N1T+180
        WORD    N1T+186
        WORD    N1T+192
        WORD    N1T+198
        WORD    N1T+204
        WORD    N1T+210
        WORD    N1T+216
        WORD    N1T+222
        WORD    N1T+228
        WORD    N1T+234
        WORD    N1T+240
        WORD    N1T+246
        WORD    N1T+252
        WORD    N1T+258
        WORD    N1T+264
        WORD    N1T+270
        WORD    N1T+276
        WORD    N1T+282
        WORD    N1T+288
        WORD    N1T+294
        WORD    N1T+300
        WORD    N1T+306
        WORD    N1T+312
        WORD    N1T+318
        WORD    N1T+324
        WORD    N1T+330
        WORD    N1T+336
        WORD    N1T+342
        WORD    N1T+348
        WORD    N1T+354
        WORD    N1T+360
N2P
        WORD    N2T+0
        WORD    N2T+12
        WORD    N2T+24
        WORD    N2T+36
        WORD    N2T+48
        WORD    N2T+60
        WORD    N2T+72
        WORD    N2T+84
        WORD    N2T+96
        WORD    N2T+108
        WORD    N2T+120
        WORD    N2T+132
        WORD    N2T+144
        WORD    N2T+156
        WORD    N2T+168
        WORD    N2T+180
        WORD    N2T+192
        WORD    N2T+204
        WORD    N2T+216
        WORD    N2T+228
        WORD    N2T+240
        WORD    N2T+252
        WORD    N2T+264
        WORD    N2T+276
        WORD    N2T+288
        WORD    N2T+300
        WORD    N2T+312
        WORD    N2T+324
        WORD    N2T+336
        WORD    N2T+348
        WORD    N2T+360
        WORD    N2T+372
        WORD    N2T+384
        WORD    N2T+396
        WORD    N2T+408
        WORD    N2T+420
        WORD    N2T+432
        WORD    N2T+444
        WORD    N2T+456
        WORD    N2T+468
        WORD    N2T+480
        WORD    N2T+492
        WORD    N2T+504
        WORD    N2T+516
        WORD    N2T+528
        WORD    N2T+540
        WORD    N2T+552
        WORD    N2T+564
        WORD    N2T+576
        WORD    N2T+588
        WORD    N2T+600
        WORD    N2T+612
        WORD    N2T+624
        WORD    N2T+636
        WORD    N2T+648
        WORD    N2T+660
        WORD    N2T+672
        WORD    N2T+684
        WORD    N2T+696
        WORD    N2T+708
        WORD    N2T+720
BRD0    BYTE    001H, 000H, 000H, 000H, 002H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 002H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 000H, 000H, 000H, 002H
BRD1    BYTE    001H, 000H, 000H, 000H, 002H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 003H, 000H, 000H, 003H, 000H, 000H, 002H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 003H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 000H, 000H, 000H, 002H
BRD2    BYTE    001H, 000H, 000H, 000H, 002H, 000H, 003H, 000H, 000H, 003H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 002H, 003H, 000H, 000H, 003H, 000H
        BYTE    000H, 003H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 003H, 000H, 000H, 003H, 000H, 001H, 000H, 000H, 000H, 002H
BRDP    WORD    BRD0, BRD1, BRD2
POW5    WORD    10000, 1000, 100, 10, 1
TQ0      TEXT    "RED"
        BYTE    0
TQ1      TEXT    "GREEN"
        BYTE    0
TQ2      TEXT    "HEXSPORE"
        BYTE    0
TQ3      TEXT    "     RED TO MOVE      "
        BYTE    0
TQ4      TEXT    "    GREEN TO MOVE     "
        BYTE    0
TQ5      TEXT    "EASY  "
        BYTE    0
TQ6      TEXT    "NORMAL"
        BYTE    0
TQ7      TEXT    "HARD  "
        BYTE    0
TQ8      TEXT    "HEXSPORE"
        BYTE    0
TQ9      TEXT    "TWO COLONIES OF SPORES FIGHT FOR THE"
        BYTE    0
TQ10     TEXT    "HONEYCOMB.  MOVE A SPORE ONE CELL TO"
        BYTE    0
TQ11     TEXT    "GROW A COPY, OR TWO CELLS TO LEAP."
        BYTE    0
TQ12     TEXT    "ENEMY SPORES NEXT TO WHERE YOU LAND"
        BYTE    0
TQ13     TEXT    "TURN TO YOUR COLOR.  MOST SPORES WHEN"
        BYTE    0
TQ14     TEXT    "THE BOARD IS FULL WINS."
        BYTE    0
TQ15     TEXT    "1  ONE PLAYER - YOU ARE RED"
        BYTE    0
TQ16     TEXT    "2  TWO PLAYERS"
        BYTE    0
TQ17     TEXT    "L  LEVEL"
        BYTE    0
TQ18     TEXT    "B  BOARD"
        BYTE    0
TQ19     TEXT    "ARROWS MOVE THE CURSOR.  SPACE OR"
        BYTE    0
TQ20     TEXT    "RETURN PICKS A SPORE, THEN WHERE"
        BYTE    0
TQ21     TEXT    "IT GOES.  ESC CANCELS.  M SOUND."
        BYTE    0
TQ22     TEXT    "SPACE  START"
        BYTE    0
TQ23     TEXT    "ARROWS MOVE  SPACE PICK  ESC CANCEL"
        BYTE    0
TQ24     TEXT    "  GREEN IS THINKING   "
        BYTE    0
TQ25     TEXT    "      RED WINS!       "
        BYTE    0
TQ26     TEXT    "     GREEN WINS!      "
        BYTE    0
TQ27     TEXT    "       A DRAW!        "
        BYTE    0
TQ28     TEXT    "  SPACE NEW GAME     ESC TITLE     "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 040H, 043H, 04FH, 05FH, 07FH, 07FH, 07FH, 07FH
        BYTE    040H, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 040H, 070H, 07CH, 07EH, 07FH, 07FH, 07FH, 07FH
        BYTE    07FH, 07FH, 07FH, 07FH, 05FH, 04FH, 043H, 040H, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 040H
        BYTE    07FH, 07FH, 07FH, 07FH, 07EH, 07CH, 070H, 040H, 000H, 003H, 00FH, 01FH, 03FH, 03FH, 03EH, 03EH
        BYTE    000H, 03FH, 03FH, 030H, 020H, 003H, 007H, 00FH, 000H, 03FH, 03FH, 003H, 001H, 030H, 038H, 03CH
        BYTE    000H, 030H, 03CH, 03EH, 03FH, 03FH, 01FH, 01FH, 03EH, 03EH, 03FH, 03FH, 01FH, 00FH, 003H, 000H
        BYTE    00FH, 007H, 003H, 020H, 030H, 03FH, 03FH, 000H, 03CH, 038H, 030H, 001H, 003H, 03FH, 03FH, 000H
        BYTE    01FH, 01FH, 03FH, 03FH, 03EH, 03CH, 030H, 000H, 080H, 083H, 08FH, 09FH, 0BFH, 0BFH, 0BEH, 0BEH
        BYTE    080H, 0BFH, 0BFH, 0B0H, 0A0H, 083H, 087H, 08FH, 080H, 0BFH, 0BFH, 083H, 081H, 0B0H, 0B8H, 0BCH
        BYTE    080H, 0B0H, 0BCH, 0BEH, 0BFH, 0BFH, 09FH, 09FH, 0BEH, 0BEH, 0BFH, 0BFH, 09FH, 08FH, 083H, 080H
        BYTE    08FH, 087H, 083H, 0A0H, 0B0H, 0BFH, 0BFH, 080H, 0BCH, 0B8H, 0B0H, 081H, 083H, 0BFH, 0BFH, 080H
        BYTE    09FH, 09FH, 0BFH, 0BFH, 0BEH, 0BCH, 0B0H, 080H, 0C0H, 0C3H, 0CFH, 0DFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    0C0H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0C0H, 0F0H, 0FCH, 0FEH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 0DFH, 0CFH, 0C3H, 0C0H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0C0H
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 0FEH, 0FCH, 0F0H, 0C0H, 0C0H, 0C3H, 0CFH, 0DBH, 0FFH, 0F6H, 0FFH, 0EDH
        BYTE    0C0H, 0FFH, 0FFH, 0DBH, 0FFH, 0F6H, 0FFH, 0EDH, 0C0H, 0F0H, 0FCH, 0DAH, 0FFH, 0F6H, 0FFH, 0EDH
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 0FFH, 0F6H, 0FFH, 0EDH, 0DFH, 0CFH, 0C3H, 0C0H
        BYTE    0FFH, 0F6H, 0FFH, 0EDH, 0FFH, 0FFH, 0FFH, 0C0H, 0FFH, 0F6H, 0FFH, 0EDH, 0FEH, 0FCH, 0F0H, 0C0H
        BYTE    000H, 01EH, 033H, 02DH, 02DH, 033H, 01EH, 000H, 080H, 09EH, 0B3H, 0ADH, 0ADH, 0B3H, 09EH, 080H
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

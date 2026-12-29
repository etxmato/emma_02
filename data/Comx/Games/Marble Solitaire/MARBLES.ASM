;=====================================================================
; MARBLES.ASM - MARBLE SOLITAIRE for the COMX-35 (1802 machine code, A18 syntax)
; The traditional peg-solitaire puzzle: code, graphics and sound all new.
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
HL      EQU     0AB31H
CUR     EQU     0AB62H
SEL     EQU     0AB63H
OC      EQU     0AB64H
PUZN    EQU     0AB65H
NLEFT   EQU     0AB66H
NMOV    EQU     0AB67H
GOAL    EQU     0AB68H
DONE    EQU     0AB69H
FTIM    EQU     0AB6AH
FLT     EQU     0AB6BH
TI      EQU     0AB6CH
TT      EQU     0AB6DH
AK      EQU     0AB6EH
AT      EQU     0AB6FH
TA      EQU     0AB70H
TB      EQU     0AB71H
TC      EQU     0AB72H
TD      EQU     0AB73H
TE      EQU     0AB74H
TF      EQU     0AB75H
LOOPI   EQU     0AB76H
MS      EQU     0AB77H
MD      EQU     0AB78H
MO      EQU     0AB79H
US      EQU     0AB7AH
UO      EQU     0ABBAH
UD      EQU     0ABFAH
SCORE   EQU     0AC3AH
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
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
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
JUMP    SHL
        SHL
        STR     R2
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDN     RA
        ADD
        PLO     RF
        ADI     LOW (JOT)
        PLO     RB
        LDI     HIGH (JOT)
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
        GLO     RF
        ADI     LOW (JDT)
        PLO     RB
        LDI     HIGH (JDT)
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
CANJ
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    BAT
        XRI     1
        LBNZ    CJN
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    JUMP
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    BAT
        XRI     1
        LBNZ    CJN
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    BAT
        LBNZ    CJN
        LDI     1
        SEP     R5
CJN     LDI     0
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
        SEP     R4
        WORD    CANJ
        LBNZ    HM2
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    HM1
        LDI     0
        SEP     R5
HM2     LDI     1
        SEP     R5
ANYMOVE
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
AM1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    HASMOVE
        LBNZ    AM2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     49
        LBNZ    AM1
        LDI     0
        SEP     R5
AM2     LDI     1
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
        LDI     6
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
        ADI     2
        PLO     R7
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        GLO     R7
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
        LDI     HIGH (TT)
        PHI     RA
        LDI     LOW (TT)
        PLO     RA
        LDI     5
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
        ADI     LOW (MBROW)
        PLO     RB
        LDI     HIGH (MBROW)
        ADCI    0
        PHI     RB
        LDN     RB
        PHI     RE
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW (MBCOL)
        PLO     RB
        LDI     HIGH (MBCOL)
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
        XRI     49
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
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CANJ
        LBZ     MK2
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        ADI     LOW (HL)
        PLO     RB
        LDI     HIGH (HL)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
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
        XRI     4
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
        LBNZ    CL0
        SEP     R5
CL0
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
CL1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (HL)
        PLO     RB
        LDI     HIGH (HL)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     CL2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (HL)
        PLO     RB
        LDI     HIGH (HL)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
CL2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     49
        LBNZ    CL1
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        SEP     R5
PANEL
        LDI     HIGH (TQ0)
        PHI     RB
        LDI     LOW (TQ0)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     30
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
        LDI     30
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     0
        LBNZ    L1
        LDI     HIGH (TQ2)
        PHI     RB
        LDI     LOW (TQ2)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L1
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    L2
        LDI     HIGH (TQ3)
        PHI     RB
        LDI     LOW (TQ3)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L2
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    L3
        LDI     HIGH (TQ4)
        PHI     RB
        LDI     LOW (TQ4)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L3
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    L4
        LDI     HIGH (TQ5)
        PHI     RB
        LDI     LOW (TQ5)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L4
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     4
        LBNZ    L5
        LDI     HIGH (TQ6)
        PHI     RB
        LDI     LOW (TQ6)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L5
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     5
        LBNZ    L6
        LDI     HIGH (TQ7)
        PHI     RB
        LDI     LOW (TQ7)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L6
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     6
        LBNZ    L7
        LDI     HIGH (TQ8)
        PHI     RB
        LDI     LOW (TQ8)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L7
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     7
        LBNZ    L8
        LDI     HIGH (TQ9)
        PHI     RB
        LDI     LOW (TQ9)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L8
        LDI     HIGH (TQ10)
        PHI     RB
        LDI     LOW (TQ10)
        PLO     RB
        LDI     6
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (NLEFT)
        PHI     RA
        LDI     LOW (NLEFT)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     7
        PHI     RE
        LDI     31
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     HIGH (TQ11)
        PHI     RB
        LDI     LOW (TQ11)
        PLO     RB
        LDI     9
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     10
        PHI     RE
        LDI     31
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     HIGH (TQ12)
        PHI     RB
        LDI     LOW (TQ12)
        PLO     RB
        LDI     12
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ13)
        PHI     RB
        LDI     LOW (TQ13)
        PLO     RB
        LDI     13
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ14)
        PHI     RB
        LDI     LOW (TQ14)
        PLO     RB
        LDI     14
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ15)
        PHI     RB
        LDI     LOW (TQ15)
        PLO     RB
        LDI     15
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ16)
        PHI     RB
        LDI     LOW (TQ16)
        PLO     RB
        LDI     16
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ17)
        PHI     RB
        LDI     LOW (TQ17)
        PLO     RB
        LDI     17
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ18)
        PHI     RB
        LDI     LOW (TQ18)
        PLO     RB
        LDI     18
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ19)
        PHI     RB
        LDI     LOW (TQ19)
        PLO     RB
        LDI     19
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
GOALMSG
        LDI     HIGH (GOAL)
        PHI     RA
        LDI     LOW (GOAL)
        PLO     RA
        LDN     RA
        LBZ     GM1
        LDI     HIGH (TQ20)
        PHI     RB
        LDI     LOW (TQ20)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     GM2
GM1
        LDI     HIGH (TQ21)
        PHI     RB
        LDI     LOW (TQ21)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
GM2
        LDI     HIGH (TQ22)
        PHI     RB
        LDI     LOW (TQ22)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
DOJUMP
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDI     0
        STR     RA
DJ1
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CANJ
        LBZ     DJ2
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        LDN     RA
        XOR
        LBZ     DJ3
DJ2
        LDI     HIGH (AK)
        PHI     RA
        LDI     LOW (AK)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    DJ1
        SEP     R5
DJ3
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MO)
        PHI     RA
        LDI     LOW (MO)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        SMI     64
        LBDF    DJ4
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        ADI     LOW (US)
        PLO     RB
        LDI     HIGH (US)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (MO)
        PHI     RA
        LDI     LOW (MO)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        ADI     LOW (UO)
        PLO     RB
        LDI     HIGH (UO)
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
        PLO     R7
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        ADI     LOW (UD)
        PLO     RB
        LDI     HIGH (UD)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
DJ4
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
        LDI     1
        STR     RB
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     24
        PHI     RC
        LDI     4
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     6
        SEP     R4
        WORD    WAITF
        LDI     HIGH (MO)
        PHI     RA
        LDI     LOW (MO)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (MO)
        PHI     RA
        LDI     LOW (MO)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     5
        PHI     RC
        LDI     136
        PLO     RC
        LDI     4
        SEP     R4
        WORD    NOISE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     12
        PHI     RC
        LDI     3
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (NLEFT)
        PHI     RA
        LDI     LOW (NLEFT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    PANEL
        SEP     R5
UNDO
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        LBZ     UNX
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        SMI     65
        LBDF    UNX
        SEP     R4
        WORD    CLRSEL
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        ADI     LOW (US)
        PLO     RB
        LDI     HIGH (US)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        ADI     LOW (UO)
        PLO     RB
        LDI     HIGH (UO)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (MO)
        PHI     RA
        LDI     LOW (MO)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDN     RA
        ADI     LOW (UD)
        PLO     RB
        LDI     HIGH (UD)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        GLO     R7
        STR     RA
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
        LDI     1
        STR     RB
        LDI     HIGH (MO)
        PHI     RA
        LDI     LOW (MO)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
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
        LDI     0
        STR     RB
        LDI     HIGH (MS)
        PHI     RA
        LDI     LOW (MS)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (MO)
        PHI     RA
        LDI     LOW (MO)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (NLEFT)
        PHI     RA
        LDI     LOW (NLEFT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     36
        PHI     RC
        LDI     3
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    PANEL
        SEP     R4
        WORD    GOALMSG
UNX     SEP     R5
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
TPUZ
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     0
        LBNZ    L9
        LDI     HIGH (TQ23)
        PHI     RB
        LDI     LOW (TQ23)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     10
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ24)
        PHI     RB
        LDI     LOW (TQ24)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     25
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L9
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    L10
        LDI     HIGH (TQ25)
        PHI     RB
        LDI     LOW (TQ25)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     10
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ26)
        PHI     RB
        LDI     LOW (TQ26)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     25
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L10
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    L11
        LDI     HIGH (TQ27)
        PHI     RB
        LDI     LOW (TQ27)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     10
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ28)
        PHI     RB
        LDI     LOW (TQ28)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     25
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L11
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    L12
        LDI     HIGH (TQ29)
        PHI     RB
        LDI     LOW (TQ29)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     10
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ30)
        PHI     RB
        LDI     LOW (TQ30)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     25
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L12
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     4
        LBNZ    L13
        LDI     HIGH (TQ31)
        PHI     RB
        LDI     LOW (TQ31)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     10
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ32)
        PHI     RB
        LDI     LOW (TQ32)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     25
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L13
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     5
        LBNZ    L14
        LDI     HIGH (TQ33)
        PHI     RB
        LDI     LOW (TQ33)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     10
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ34)
        PHI     RB
        LDI     LOW (TQ34)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     25
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L14
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     6
        LBNZ    L15
        LDI     HIGH (TQ35)
        PHI     RB
        LDI     LOW (TQ35)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     10
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ36)
        PHI     RB
        LDI     LOW (TQ36)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     25
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L15
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        XRI     7
        LBNZ    L16
        LDI     HIGH (TQ37)
        PHI     RB
        LDI     LOW (TQ37)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     10
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ38)
        PHI     RB
        LDI     LOW (TQ38)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     25
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
L16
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
        LDI     HIGH (TQ39)
        PHI     RB
        LDI     LOW (TQ39)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     12
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ40)
        PHI     RB
        LDI     LOW (TQ40)
        PLO     RB
        LDI     3
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ41)
        PHI     RB
        LDI     LOW (TQ41)
        PLO     RB
        LDI     4
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ42)
        PHI     RB
        LDI     LOW (TQ42)
        PLO     RB
        LDI     5
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ43)
        PHI     RB
        LDI     LOW (TQ43)
        PLO     RB
        LDI     6
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ44)
        PHI     RB
        LDI     LOW (TQ44)
        PLO     RB
        LDI     7
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ45)
        PHI     RB
        LDI     LOW (TQ45)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ46)
        PHI     RB
        LDI     LOW (TQ46)
        PLO     RB
        LDI     12
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ47)
        PHI     RB
        LDI     LOW (TQ47)
        PLO     RB
        LDI     15
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ48)
        PHI     RB
        LDI     LOW (TQ48)
        PLO     RB
        LDI     16
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ49)
        PHI     RB
        LDI     LOW (TQ49)
        PLO     RB
        LDI     17
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ50)
        PHI     RB
        LDI     LOW (TQ50)
        PLO     RB
        LDI     18
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ51)
        PHI     RB
        LDI     LOW (TQ51)
        PLO     RB
        LDI     19
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ52)
        PHI     RB
        LDI     LOW (TQ52)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     14
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    TPUZ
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
        XRI     K_RIGHT
        LBNZ    TW2
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    TW9
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDI     0
        STR     RA
        LBR     TW9
TW2     GLO     R9
        XRI     K_LEFT
        LBNZ    TW3
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        LBNZ    TW2A
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDI     8
        STR     RA
TW2A
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     TW9
TW3     GLO     R9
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
        WORD    TPUZ
        LBR     TW1
NEWGAME
        SEP     R4
        WORD    BEGIN
        LDI     20H
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW (PUZP)
        PLO     RB
        LDI     HIGH (PUZP)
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
        LDI     49
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (HL)
        PHI     RD
        LDI     LOW (HL)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     49
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        ADI     LOW (PGOAL)
        PLO     RB
        LDI     HIGH (PGOAL)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (GOAL)
        PHI     RA
        LDI     LOW (GOAL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (PUZN)
        PHI     RA
        LDI     LOW (PUZN)
        PLO     RA
        LDN     RA
        ADI     LOW (PCNT)
        PLO     RB
        LDI     HIGH (PCNT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (NLEFT)
        PHI     RA
        LDI     LOW (NLEFT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NMOV)
        PHI     RA
        LDI     LOW (NMOV)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     24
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
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWALL
        SEP     R4
        WORD    PANEL
        SEP     R4
        WORD    GOALMSG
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
PLAY
        SEP     R4
        WORD    FRAME
        LDI     HIGH (FTIM)
        PHI     RA
        LDI     LOW (FTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PL1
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
PL1
        SEP     R4
        WORD    GETKEY
        LBZ     PLAY
        PLO     R9
        GLO     R9
        XRI     K_UP
        LBNZ    L17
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
L18
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     249
        SMI     49
        LBDF    L17_X
        ADI     49
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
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
        XRI     3
        LBZ     L18
L17_Y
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
        LBR     PLAY
L17_X
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     PLAY
L17
        GLO     R9
        XRI     K_DOWN
        LBNZ    L19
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
L20
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        ADI     7
        SMI     49
        LBDF    L19_X
        ADI     49
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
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
        XRI     3
        LBZ     L20
L19_Y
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
        LBR     PLAY
L19_X
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     PLAY
L19
        GLO     R9
        XRI     K_LEFT
        LBNZ    L21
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
L22
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     RF
        GLO     RF
        ADI     LOW (MCOL7)
        PLO     RB
        LDI     HIGH (MCOL7)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0
        LBZ     L21_X
        GLO     RF
        ADI     255
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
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
        XRI     3
        LBZ     L22
L21_Y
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
        LBR     PLAY
L21_X
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     PLAY
L21
        GLO     R9
        XRI     K_RIGHT
        LBNZ    L23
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
L24
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        LDN     RA
        PLO     RF
        GLO     RF
        ADI     LOW (MCOL7)
        PLO     RB
        LDI     HIGH (MCOL7)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     6
        LBZ     L23_X
        GLO     RF
        ADI     1
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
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
        XRI     3
        LBZ     L24
L23_Y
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
        LBR     PLAY
L23_X
        LDI     HIGH (OC)
        PHI     RA
        LDI     LOW (OC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CUR)
        PHI     RA
        LDI     LOW (CUR)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     PLAY
L23
        GLO     R9
        XRI     K_ESC
        LBNZ    PK1
        LDI     HIGH (SEL)
        PHI     RA
        LDI     LOW (SEL)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     TITLE
        SEP     R4
        WORD    CLRSEL
        LBR     PLAY
PK1     GLO     R9
        XRI     'M'
        LBNZ    PK2
        SEP     R4
        WORD    TOGSND
        LBR     PLAY
PK2     GLO     R9
        XRI     'U'
        LBNZ    PK3
        SEP     R4
        WORD    UNDO
        LBR     PLAY
PK3     GLO     R9
        XRI     'R'
        LBNZ    PK4
        LBR     NEWGAME
PK4     GLO     R9
        XRI     20H
        LBZ     ACTION
        GLO     R9
        XRI     5FH
        LBZ     ACTION
        GLO     R9
        XRI     K_CR
        LBZ     ACTION
        LBR     PLAY
ACTION
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDN     RA
        LBNZ    PLAY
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
        XRI     1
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
        LBR     PLAY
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
        LBR     PLAY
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
        WORD    DOJUMP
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
        LBR     PLAY
AFTER
        SEP     R4
        WORD    ANYMOVE
        LBNZ    PLAY
        LDI     HIGH (DONE)
        PHI     RA
        LDI     LOW (DONE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (NLEFT)
        PHI     RA
        LDI     LOW (NLEFT)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    AF3
        LDI     HIGH (GOAL)
        PHI     RA
        LDI     LOW (GOAL)
        PLO     RA
        LDN     RA
        LBZ     AF2
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        ADI     LOW (B)
        PLO     RB
        LDI     HIGH (B)
        ADCI    0
        PHI     RB
        LDN     RB
        LDI     HIGH (B+24)
        PHI     RA
        LDI     LOW (B+24)
        PLO     RA
        LDN     RA
        LBZ     AF2
        LDI     HIGH (TQ53)
        PHI     RB
        LDI     LOW (TQ53)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    FANFARE
        LBR     AF9
AF2
        LDI     HIGH (TQ54)
        PHI     RB
        LDI     LOW (TQ54)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    FANFARE
        LBR     AF9
AF3
        LDI     HIGH (NLEFT)
        PHI     RA
        LDI     LOW (NLEFT)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    AF4
        LDI     HIGH (TQ55)
        PHI     RB
        LDI     LOW (TQ55)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     AF8
AF4
        LDI     HIGH (NLEFT)
        PHI     RA
        LDI     LOW (NLEFT)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    AF5
        LDI     HIGH (TQ56)
        PHI     RB
        LDI     LOW (TQ56)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     AF8
AF5
        LDI     HIGH (NLEFT)
        PHI     RA
        LDI     LOW (NLEFT)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    AF6
        LDI     HIGH (TQ57)
        PHI     RB
        LDI     LOW (TQ57)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     AF8
AF6
        LDI     HIGH (TQ58)
        PHI     RB
        LDI     LOW (TQ58)
        PLO     RB
        LDI     22
        PHI     RE
        LDI     1
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
AF8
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
AF9
        LDI     HIGH (TQ59)
        PHI     RB
        LDI     LOW (TQ59)
        PLO     RB
        LDI     23
        PHI     RE
        LDI     1
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     PLAY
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
        BYTE    0,0
TILET   BYTE    001H, 002H, 003H, 001H, 004H, 001H, 001H, 005H, 001H, 006H, 007H, 001H, 088H, 089H, 08AH, 08BH
        BYTE    08CH, 08DH, 08DH, 08EH, 08FH, 090H, 091H, 092H, 081H, 093H, 094H, 081H, 095H, 081H, 081H, 096H
        BYTE    081H, 097H, 098H, 081H, 099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09EH, 09FH, 0DBH, 0DCH, 0DDH, 0DEH
        BYTE    0DFH, 0E0H, 0E1H, 0E2H, 0E3H, 0E4H, 0E4H, 0E5H, 0E6H, 0E7H, 0E8H, 0E9H, 001H, 013H, 014H, 001H
        BYTE    015H, 06AH, 06BH, 016H, 001H, 017H, 018H, 001H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H
        BYTE    020H, 020H, 020H, 020H
MBROW   BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 004H, 004H, 004H, 004H, 004H, 004H, 004H, 007H, 007H
        BYTE    007H, 007H, 007H, 007H, 007H, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00AH, 00DH, 00DH, 00DH, 00DH
        BYTE    00DH, 00DH, 00DH, 010H, 010H, 010H, 010H, 010H, 010H, 010H, 013H, 013H, 013H, 013H, 013H, 013H
        BYTE    013H
MBCOL   BYTE    001H, 005H, 009H, 00DH, 011H, 015H, 019H, 001H, 005H, 009H, 00DH, 011H, 015H, 019H, 001H, 005H
        BYTE    009H, 00DH, 011H, 015H, 019H, 001H, 005H, 009H, 00DH, 011H, 015H, 019H, 001H, 005H, 009H, 00DH
        BYTE    011H, 015H, 019H, 001H, 005H, 009H, 00DH, 011H, 015H, 019H, 001H, 005H, 009H, 00DH, 011H, 015H
        BYTE    019H
MCOL7   BYTE    000H, 001H, 002H, 003H, 004H, 005H, 006H, 000H, 001H, 002H, 003H, 004H, 005H, 006H, 000H, 001H
        BYTE    002H, 003H, 004H, 005H, 006H, 000H, 001H, 002H, 003H, 004H, 005H, 006H, 000H, 001H, 002H, 003H
        BYTE    004H, 005H, 006H, 000H, 001H, 002H, 003H, 004H, 005H, 006H, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    006H
        BYTE    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
JOT     BYTE    001H, 007H, 0FFH, 0FFH, 002H, 008H, 0FFH, 0FFH, 003H, 009H, 001H, 0FFH, 004H, 00AH, 002H, 0FFH
        BYTE    005H, 00BH, 003H, 0FFH, 0FFH, 00CH, 004H, 0FFH, 0FFH, 00DH, 005H, 0FFH, 008H, 00EH, 0FFH, 0FFH
        BYTE    009H, 00FH, 0FFH, 0FFH, 00AH, 010H, 008H, 0FFH, 00BH, 011H, 009H, 0FFH, 00CH, 012H, 00AH, 0FFH
        BYTE    0FFH, 013H, 00BH, 0FFH, 0FFH, 014H, 00CH, 0FFH, 00FH, 015H, 0FFH, 007H, 010H, 016H, 0FFH, 008H
        BYTE    011H, 017H, 00FH, 009H, 012H, 018H, 010H, 00AH, 013H, 019H, 011H, 00BH, 0FFH, 01AH, 012H, 00CH
        BYTE    0FFH, 01BH, 013H, 00DH, 016H, 01CH, 0FFH, 00EH, 017H, 01DH, 0FFH, 00FH, 018H, 01EH, 016H, 010H
        BYTE    019H, 01FH, 017H, 011H, 01AH, 020H, 018H, 012H, 0FFH, 021H, 019H, 013H, 0FFH, 022H, 01AH, 014H
        BYTE    01DH, 023H, 0FFH, 015H, 01EH, 024H, 0FFH, 016H, 01FH, 025H, 01DH, 017H, 020H, 026H, 01EH, 018H
        BYTE    021H, 027H, 01FH, 019H, 0FFH, 028H, 020H, 01AH, 0FFH, 029H, 021H, 01BH, 024H, 0FFH, 0FFH, 01CH
        BYTE    025H, 0FFH, 0FFH, 01DH, 026H, 0FFH, 024H, 01EH, 027H, 0FFH, 025H, 01FH, 028H, 0FFH, 026H, 020H
        BYTE    0FFH, 0FFH, 027H, 021H, 0FFH, 0FFH, 028H, 022H, 02BH, 0FFH, 0FFH, 023H, 02CH, 0FFH, 0FFH, 024H
        BYTE    02DH, 0FFH, 02BH, 025H, 02EH, 0FFH, 02CH, 026H, 02FH, 0FFH, 02DH, 027H, 0FFH, 0FFH, 02EH, 028H
        BYTE    0FFH, 0FFH, 02FH, 029H
        BYTE    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
JDT     BYTE    002H, 00EH, 0FFH, 0FFH, 003H, 00FH, 0FFH, 0FFH, 004H, 010H, 000H, 0FFH, 005H, 011H, 001H, 0FFH
        BYTE    006H, 012H, 002H, 0FFH, 0FFH, 013H, 003H, 0FFH, 0FFH, 014H, 004H, 0FFH, 009H, 015H, 0FFH, 0FFH
        BYTE    00AH, 016H, 0FFH, 0FFH, 00BH, 017H, 007H, 0FFH, 00CH, 018H, 008H, 0FFH, 00DH, 019H, 009H, 0FFH
        BYTE    0FFH, 01AH, 00AH, 0FFH, 0FFH, 01BH, 00BH, 0FFH, 010H, 01CH, 0FFH, 000H, 011H, 01DH, 0FFH, 001H
        BYTE    012H, 01EH, 00EH, 002H, 013H, 01FH, 00FH, 003H, 014H, 020H, 010H, 004H, 0FFH, 021H, 011H, 005H
        BYTE    0FFH, 022H, 012H, 006H, 017H, 023H, 0FFH, 007H, 018H, 024H, 0FFH, 008H, 019H, 025H, 015H, 009H
        BYTE    01AH, 026H, 016H, 00AH, 01BH, 027H, 017H, 00BH, 0FFH, 028H, 018H, 00CH, 0FFH, 029H, 019H, 00DH
        BYTE    01EH, 02AH, 0FFH, 00EH, 01FH, 02BH, 0FFH, 00FH, 020H, 02CH, 01CH, 010H, 021H, 02DH, 01DH, 011H
        BYTE    022H, 02EH, 01EH, 012H, 0FFH, 02FH, 01FH, 013H, 0FFH, 030H, 020H, 014H, 025H, 0FFH, 0FFH, 015H
        BYTE    026H, 0FFH, 0FFH, 016H, 027H, 0FFH, 023H, 017H, 028H, 0FFH, 024H, 018H, 029H, 0FFH, 025H, 019H
        BYTE    0FFH, 0FFH, 026H, 01AH, 0FFH, 0FFH, 027H, 01BH, 02CH, 0FFH, 0FFH, 01CH, 02DH, 0FFH, 0FFH, 01DH
        BYTE    02EH, 0FFH, 02AH, 01EH, 02FH, 0FFH, 02BH, 01FH, 030H, 0FFH, 02CH, 020H, 0FFH, 0FFH, 02DH, 021H
        BYTE    0FFH, 0FFH, 02EH, 022H
PZ0     BYTE    003H, 003H, 001H, 001H, 001H, 003H, 003H, 003H, 003H, 001H, 001H, 001H, 003H, 003H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 000H, 001H, 001H, 001H, 001H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 003H, 003H, 001H, 001H, 001H, 003H, 003H, 003H, 003H, 001H, 001H, 001H, 003H
        BYTE    003H
        BYTE    0,0,0,0,0,0,0,0,0,0,0
PZ1     BYTE    003H, 003H, 000H, 000H, 000H, 003H, 003H, 003H, 003H, 000H, 001H, 000H, 003H, 003H, 000H, 000H
        BYTE    001H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 001H
        BYTE    000H, 000H, 000H, 003H, 003H, 000H, 000H, 000H, 003H, 003H, 003H, 003H, 000H, 000H, 000H, 003H
        BYTE    003H
PZ2     BYTE    003H, 003H, 000H, 000H, 000H, 003H, 003H, 003H, 003H, 000H, 001H, 000H, 003H, 003H, 000H, 000H
        BYTE    000H, 001H, 000H, 000H, 000H, 000H, 001H, 001H, 001H, 001H, 001H, 000H, 000H, 000H, 000H, 001H
        BYTE    000H, 000H, 000H, 003H, 003H, 000H, 001H, 000H, 003H, 003H, 003H, 003H, 000H, 000H, 000H, 003H
        BYTE    003H
PZ3     BYTE    003H, 003H, 001H, 001H, 001H, 003H, 003H, 003H, 003H, 001H, 001H, 001H, 003H, 003H, 000H, 000H
        BYTE    001H, 001H, 001H, 000H, 000H, 000H, 000H, 001H, 000H, 001H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 003H, 003H, 000H, 000H, 000H, 003H, 003H, 003H, 003H, 000H, 000H, 000H, 003H
        BYTE    003H
PZ4     BYTE    003H, 003H, 000H, 000H, 000H, 003H, 003H, 003H, 003H, 000H, 001H, 000H, 003H, 003H, 000H, 000H
        BYTE    001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 001H, 001H, 000H, 001H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 003H, 003H, 000H, 000H, 000H, 003H, 003H, 003H, 003H, 000H, 000H, 000H, 003H
        BYTE    003H
PZ5     BYTE    003H, 003H, 000H, 001H, 000H, 003H, 003H, 003H, 003H, 001H, 001H, 001H, 003H, 003H, 000H, 001H
        BYTE    001H, 001H, 001H, 001H, 000H, 000H, 000H, 000H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 001H
        BYTE    000H, 000H, 000H, 003H, 003H, 001H, 001H, 001H, 003H, 003H, 003H, 003H, 001H, 001H, 001H, 003H
        BYTE    003H
        BYTE    0,0,0,0,0,0,0,0,0,0,0
PZ6     BYTE    003H, 003H, 000H, 001H, 000H, 003H, 003H, 003H, 003H, 001H, 001H, 001H, 003H, 003H, 000H, 001H
        BYTE    001H, 001H, 001H, 001H, 000H, 001H, 001H, 001H, 000H, 001H, 001H, 001H, 000H, 001H, 001H, 001H
        BYTE    001H, 001H, 000H, 003H, 003H, 001H, 001H, 001H, 003H, 003H, 003H, 003H, 000H, 001H, 000H, 003H
        BYTE    003H
PZ7     BYTE    003H, 003H, 000H, 001H, 001H, 003H, 003H, 003H, 001H, 001H, 001H, 001H, 001H, 003H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 003H, 001H, 001H, 001H, 001H, 001H, 003H, 003H, 003H, 001H, 001H, 001H, 003H
        BYTE    003H
PUZP    WORD    PZ0, PZ1, PZ2, PZ3, PZ4, PZ5, PZ6, PZ7
PGOAL   BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 000H
PCNT    BYTE    020H, 006H, 009H, 00BH, 010H, 011H, 018H, 024H
POW5    WORD    10000, 1000, 100, 10, 1
TQ0      TEXT    "MARBLE"
        BYTE    0
TQ1      TEXT    "SOLITAIRE"
        BYTE    0
TQ2      TEXT    "CLASSIC  "
        BYTE    0
TQ3      TEXT    "CROSS    "
        BYTE    0
TQ4      TEXT    "PLUS     "
        BYTE    0
TQ5      TEXT    "FIREPLACE"
        BYTE    0
TQ6      TEXT    "PYRAMID  "
        BYTE    0
TQ7      TEXT    "ARROW    "
        BYTE    0
TQ8      TEXT    "DIAMOND  "
        BYTE    0
TQ9      TEXT    "EUROPEAN "
        BYTE    0
TQ10     TEXT    "MARBLES"
        BYTE    0
TQ11     TEXT    "MOVES"
        BYTE    0
TQ12     TEXT    "ARROWS"
        BYTE    0
TQ13     TEXT    " MOVE"
        BYTE    0
TQ14     TEXT    "SPACE"
        BYTE    0
TQ15     TEXT    " PICK"
        BYTE    0
TQ16     TEXT    "U UNDO"
        BYTE    0
TQ17     TEXT    "R RESTART"
        BYTE    0
TQ18     TEXT    "M SOUND"
        BYTE    0
TQ19     TEXT    "ESC QUIT"
        BYTE    0
TQ20     TEXT    " GOAL: ONE MARBLE LEFT, IN THE CENTER "
        BYTE    0
TQ21     TEXT    "        GOAL: ONE MARBLE LEFT         "
        BYTE    0
TQ22     TEXT    "JUMP A MARBLE OVER ANOTHER INTO A HOLE"
        BYTE    0
TQ23     TEXT    "< CLASSIC >   "
        BYTE    0
TQ24     TEXT    "32 MARBLES"
        BYTE    0
TQ25     TEXT    "< CROSS >     "
        BYTE    0
TQ26     TEXT    " 6 MARBLES"
        BYTE    0
TQ27     TEXT    "< PLUS >      "
        BYTE    0
TQ28     TEXT    " 9 MARBLES"
        BYTE    0
TQ29     TEXT    "< FIREPLACE > "
        BYTE    0
TQ30     TEXT    "11 MARBLES"
        BYTE    0
TQ31     TEXT    "< PYRAMID >   "
        BYTE    0
TQ32     TEXT    "16 MARBLES"
        BYTE    0
TQ33     TEXT    "< ARROW >     "
        BYTE    0
TQ34     TEXT    "17 MARBLES"
        BYTE    0
TQ35     TEXT    "< DIAMOND >   "
        BYTE    0
TQ36     TEXT    "24 MARBLES"
        BYTE    0
TQ37     TEXT    "< EUROPEAN >  "
        BYTE    0
TQ38     TEXT    "36 MARBLES"
        BYTE    0
TQ39     TEXT    "MARBLE  SOLITAIRE"
        BYTE    0
TQ40     TEXT    "JUMP A MARBLE OVER ITS NEIGHBOR INTO AN"
        BYTE    0
TQ41     TEXT    "EMPTY HOLE - UP, DOWN, LEFT OR RIGHT."
        BYTE    0
TQ42     TEXT    "THE MARBLE JUMPED OVER IS TAKEN AWAY."
        BYTE    0
TQ43     TEXT    "CLEAR THE BOARD DOWN TO ONE MARBLE,"
        BYTE    0
TQ44     TEXT    "IDEALLY IN THE CENTER HOLE."
        BYTE    0
TQ45     TEXT    "PUZZLE"
        BYTE    0
TQ46     TEXT    "LEFT / RIGHT  CHOOSE THE PUZZLE"
        BYTE    0
TQ47     TEXT    "ARROWS     MOVE THE CURSOR"
        BYTE    0
TQ48     TEXT    "SPACE      PICK A MARBLE, THEN THE"
        BYTE    0
TQ49     TEXT    "           HOLE IT JUMPS INTO"
        BYTE    0
TQ50     TEXT    "U  UNDO    R  RESTART    M  SOUND"
        BYTE    0
TQ51     TEXT    "ESC        CANCEL / BACK TO TITLE"
        BYTE    0
TQ52     TEXT    "SPACE  START"
        BYTE    0
TQ53     TEXT    " PERFECT - LAST MARBLE IN THE CENTER! "
        BYTE    0
TQ54     TEXT    "  EXCELLENT - ONLY ONE MARBLE LEFT!   "
        BYTE    0
TQ55     TEXT    "     VERY GOOD - TWO MARBLES LEFT     "
        BYTE    0
TQ56     TEXT    "      GOOD - THREE MARBLES LEFT       "
        BYTE    0
TQ57     TEXT    "       NOT BAD - NO MORE MOVES        "
        BYTE    0
TQ58     TEXT    "      NO MORE MOVES - TRY AGAIN       "
        BYTE    0
TQ59     TEXT    "    U UNDO   R RESTART   ESC TITLE    "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 047H, 058H, 060H, 000H, 000H, 000H, 000H, 000H, 078H, 046H, 041H
        BYTE    041H, 041H, 042H, 042H, 042H, 042H, 041H, 041H, 060H, 060H, 050H, 050H, 050H, 050H, 060H, 060H
        BYTE    060H, 058H, 047H, 000H, 000H, 000H, 000H, 000H, 041H, 046H, 078H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 081H, 083H, 083H, 000H, 000H, 087H, 09FH, 0BFH, 0BFH, 0BFH, 0BFH
        BYTE    000H, 000H, 0B8H, 0BEH, 0BFH, 0BFH, 0BFH, 0BFH, 000H, 000H, 000H, 000H, 000H, 0A0H, 0B0H, 0B0H
        BYTE    087H, 087H, 087H, 087H, 087H, 087H, 083H, 083H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH
        BYTE    0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0B0H, 0B0H, 081H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    0BFH, 0BFH, 09FH, 087H, 000H, 000H, 000H, 000H, 0BFH, 0BFH, 0BEH, 0B8H, 000H, 000H, 000H, 000H
        BYTE    0A0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C7H, 0D8H, 0E0H
        BYTE    000H, 000H, 000H, 000H, 000H, 0F8H, 0C6H, 0C1H, 0C1H, 0C1H, 0C2H, 0C2H, 0C2H, 0C2H, 0C1H, 0C1H
        BYTE    0E0H, 0E0H, 0D0H, 0D0H, 0D0H, 0D0H, 0E0H, 0E0H, 0E0H, 0D8H, 0C7H, 000H, 000H, 000H, 000H, 000H
        BYTE    0C1H, 0C6H, 0F8H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C1H, 0C3H, 0C3H
        BYTE    000H, 000H, 0C7H, 0DFH, 0FFH, 0FFH, 0FFH, 0FFH, 000H, 000H, 0F8H, 0FEH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    000H, 000H, 000H, 000H, 000H, 0E0H, 0F0H, 0F0H, 0C7H, 0C7H, 0C7H, 0C7H, 0C7H, 0C7H, 0C3H, 0C3H
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0F8H, 0F8H, 0F8H, 0F8H, 0F8H, 0F8H, 0F0H, 0F0H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 0C1H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    0FFH, 0FFH, 0DFH, 0C7H, 000H, 000H, 000H, 000H, 0FFH, 0FFH, 0FEH, 0F8H, 000H, 000H, 000H, 000H
        BYTE    0E0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 003H, 003H
        BYTE    000H, 000H, 007H, 01FH, 03FH, 03FH, 03FH, 03FH, 000H, 000H, 038H, 03EH, 03FH, 03FH, 03FH, 03FH
        BYTE    000H, 000H, 000H, 000H, 000H, 020H, 030H, 030H, 007H, 007H, 007H, 007H, 007H, 007H, 003H, 003H
        BYTE    03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 038H, 038H, 038H, 038H, 038H, 038H, 030H, 030H
        BYTE    001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 03FH, 03FH, 01FH, 007H, 000H, 000H, 000H, 000H
        BYTE    03FH, 03FH, 03EH, 038H, 000H, 000H, 000H, 000H, 020H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    0C3H, 0C7H, 0CFH, 0DFH, 0DFH, 0CFH, 0C7H, 0C3H, 0F0H, 0F8H, 0FCH, 0FEH, 0FEH, 0FCH, 0F8H, 0F0H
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

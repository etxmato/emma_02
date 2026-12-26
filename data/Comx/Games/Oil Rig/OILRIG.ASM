;=====================================================================
; OILRIG.ASM - OIL RIG for the COMX-35 (1802 machine code, A18 syntax)
; An original oil-rig platform game: code, graphics and sound all new.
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
CX      EQU     0AB00H
CY      EQU     0AB01H
OCX     EQU     0AB02H
OCY     EQU     0AB03H
OFR     EQU     0AB04H
CDIR    EQU     0AB05H
CFR     EQU     0AB06H
JUP     EQU     0AB07H
JDX     EQU     0AB08H
HELD    EQU     0AB09H
HTIM    EQU     0AB0AH
VHELD   EQU     0AB0BH
VTIM    EQU     0AB0CH
JREQ    EQU     0AB0DH
PH      EQU     0AB0EH
DIRTY   EQU     0AB0FH
EVT     EQU     0AB10H
ONL     EQU     0AB11H
LADK    EQU     0AB12H
LIVES   EQU     0AB13H
SHIFT   EQU     0AB14H
FIXED   EQU     0AB15H
PRES    EQU     0AB16H
PTIM    EQU     0AB17H
SCORE   EQU     0AB18H
HI      EQU     0AB1AH
INV     EQU     0AB1CH
LK      EQU     0AB1DH
LDEL    EQU     0AB29H
MAXLK   EQU     0AB2AH
NLK     EQU     0AB2BH
STIM    EQU     0AB2CH
BON     EQU     0AB2DH
BX      EQU     0AB31H
BY      EQU     0AB35H
BD      EQU     0AB39H
BF      EQU     0AB3DH
OBX     EQU     0AB41H
OBY     EQU     0AB45H
BTIM    EQU     0AB49H
BSPD    EQU     0AB4AH
BDEL    EQU     0AB4BH
MAXB    EQU     0AB4CH
BFR     EQU     0AB4DH
TA      EQU     0AB4EH
TB      EQU     0AB4FH
TC      EQU     0AB50H
TD      EQU     0AB51H
TE      EQU     0AB52H
TF      EQU     0AB53H
LOOPI   EQU     0AB54H
LOOPJ   EQU     0AB55H
HITK    EQU     0AB56H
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
BGAT
        SEP     R4
        WORD    POS
        GHI     RD
        ADI     0A8H
        PHI     RD
        LDN     RD
        SEP     R5
SOLIDAT GHI     RE
        SMI     23
        LBNF    SO1
        LDI     1
        SEP     R5
SO1
        SEP     R4
        WORD    BGAT
        ANI     7FH
        ADI     LOW (SOLT)
        PLO     RD
        LDI     HIGH (SOLT)
        ADCI    0
        PHI     RD
        LDN     RD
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
        LDI     HIGH (VTIM)
        PHI     RA
        LDI     LOW (VTIM)
        PLO     RA
        LDN     RA
        LBZ     IN2
        LDI     HIGH (VTIM)
        PHI     RA
        LDI     LOW (VTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    IN2
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDI     0
        STR     RA
IN2
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDN     RA
        LBZ     IN3
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
IN3
        SEP     R4
        WORD    GETKEY
        LBNZ    IN4
        SEP     R5
IN4     PLO     R9
        XRI     K_RIGHT
        LBNZ    IN5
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
IN5     GLO     R9
        XRI     K_LEFT
        LBNZ    IN6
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
IN6     GLO     R9
        XRI     K_UP
        LBNZ    IN7
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (VTIM)
        PHI     RA
        LDI     LOW (VTIM)
        PLO     RA
        LDI     6
        STR     RA
        SEP     R5
IN7     GLO     R9
        XRI     K_DOWN
        LBNZ    IN8
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (VTIM)
        PHI     RA
        LDI     LOW (VTIM)
        PLO     RA
        LDI     6
        STR     RA
        SEP     R5
IN8     GLO     R9
        XRI     20H
        LBZ     IN8J
        GLO     R9
        XRI     5FH
        LBNZ    IN9
IN8J
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     6
        STR     RA
        SEP     R5
IN9     GLO     R9
        XRI     'M'
        LBNZ    IN10
        SEP     R4
        WORD    TOGSND
        SEP     R5
IN10    GLO     R9
        XRI     K_ESC
        LBNZ    IN11
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     9
        STR     RA
        SEP     R5
IN11    GLO     R9
        XRI     'P'
        LBNZ    IN13
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (TQ0)
        PHI     RB
        LDI     LOW (TQ0)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     14
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
IN12
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     IN12
        XRI     K_ESC
        LBNZ    IN12A
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     9
        STR     RA
IN12A
        LDI     HIGH (TQ1)
        PHI     RB
        LDI     LOW (TQ1)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     14
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
IN13    SEP     R5
SUPP
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SOLIDAT
        LBNZ    SUX
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        SEP     R4
        WORD    SOLIDAT
SUX     SEP     R5
HMOVE   LBZ     HMX
        XRI     1
        LBNZ    HM2
        LDI     HIGH (CDIR)
        PHI     RA
        LDI     LOW (CDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SMI     38
        LBDF    HMX
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     HMX
HM2
        LDI     HIGH (CDIR)
        PHI     RA
        LDI     LOW (CDIR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        LBZ     HMX
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
HMX
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
FINDLAD
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
FLD1
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        LBNZ    FLD2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LTOPT)
        PLO     RB
        LDI     HIGH (LTOPT)
        ADCI    0
        PHI     RB
        LDN     RB
        LBR     FLD3
FLD2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LBOTT)
        PLO     RB
        LDI     HIGH (LBOTT)
        ADCI    0
        PHI     RB
        LDN     RB
FLD3     STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    FLD4
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LCOLT)
        PLO     RB
        LDI     HIGH (LCOLT)
        ADCI    0
        PHI     RB
        LDN     RB
        ADI     1
        STR     R2
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SD
        SMI     3
        LBDF    FLD4
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LADK)
        PHI     RA
        LDI     LOW (LADK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LCOLT)
        PLO     RB
        LDI     HIGH (LCOLT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     1
        SEP     R5
FLD4
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    FLD1
        LDI     0
        SEP     R5
FIXAT
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
FX1
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LK)
        PLO     RB
        LDI     HIGH (LK)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     FX3
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (VSTT)
        PLO     RB
        LDI     HIGH (VSTT)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    FX3
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (VCOLT)
        PLO     RB
        LDI     HIGH (VCOLT)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SD
        SMI     2
        LBDF    FX3
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LK)
        PLO     RB
        LDI     HIGH (LK)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (NLK)
        PHI     RA
        LDI     LOW (NLK)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (VSTT)
        PLO     RB
        LDI     HIGH (VSTT)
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
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (VCOLT)
        PLO     RB
        LDI     HIGH (VCOLT)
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
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     10
        PHI     RC
        LDI     6
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     2
        PHI     RC
        LDI     136
        PLO     RC
        LDI     3
        SEP     R4
        WORD    NOISE
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (FIXED)
        PHI     RA
        LDI     LOW (FIXED)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (PRES)
        PHI     RA
        LDI     LOW (PRES)
        PLO     RA
        LDN     RA
        SMI     8
        LBDF    FX2
        LDI     0
FX2
        PLO     R7
        LDI     HIGH (PRES)
        PHI     RA
        LDI     LOW (PRES)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    STATUS
        LDI     1
        SEP     R5
FX3
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     12
        LBNZ    FX1
        LDI     0
        SEP     R5
TICK
        LDI     HIGH (ONL)
        PHI     RA
        LDI     LOW (ONL)
        PLO     RA
        LDN     RA
        LBZ     TK10
        LDI     HIGH (CFR)
        PHI     RA
        LDI     LOW (CFR)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    TK3
        LDI     HIGH (LADK)
        PHI     RA
        LDI     LOW (LADK)
        PLO     RA
        LDN     RA
        ADI     LOW (LTOPT)
        PLO     RB
        LDI     HIGH (LTOPT)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    TK2
        LDI     HIGH (ONL)
        PHI     RA
        LDI     LOW (ONL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
TK2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
TK3
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    TK5
        LDI     HIGH (LADK)
        PHI     RA
        LDI     LOW (LADK)
        PLO     RA
        LDN     RA
        ADI     LOW (LBOTT)
        PLO     RB
        LDI     HIGH (LBOTT)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    TK4
        LDI     HIGH (ONL)
        PHI     RA
        LDI     LOW (ONL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
TK4
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
TK5
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDN     RA
        LBZ     TKX
        LDI     HIGH (LADK)
        PHI     RA
        LDI     LOW (LADK)
        PLO     RA
        LDN     RA
        ADI     LOW (LTOPT)
        PLO     RB
        LDI     HIGH (LTOPT)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        XOR
        LBZ     TK6
        LDI     HIGH (LADK)
        PHI     RA
        LDI     LOW (LADK)
        PLO     RA
        LDN     RA
        ADI     LOW (LBOTT)
        PLO     RB
        LDI     HIGH (LBOTT)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    TKX
TK6
        LDI     HIGH (ONL)
        PHI     RA
        LDI     LOW (ONL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    HMOVE
TKX     SEP     R5
TK10
        LDI     HIGH (JUP)
        PHI     RA
        LDI     LOW (JUP)
        PLO     RA
        LDN     RA
        LBZ     TK12
        LDI     HIGH (JUP)
        PHI     RA
        LDI     LOW (JUP)
        PLO     RA
        LDN     RA
        SMI     4
        LBNF    TK11
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
TK11
        LDI     HIGH (JUP)
        PHI     RA
        LDI     LOW (JUP)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    HMOVE
        SEP     R5
TK12
        SEP     R4
        WORD    SUPP
        LBNZ    TK13
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    HMOVE
        SEP     R5
TK13
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    TK15
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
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
        LDI     1
        STR     RA
        SEP     R4
        WORD    FINDLAD
        LBZ     TK15
        LDI     HIGH (ONL)
        PHI     RA
        LDI     LOW (ONL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
TK15
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    TK17
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    FIXAT
        LBNZ    TKY
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    FINDLAD
        LBZ     TK17
        LDI     HIGH (ONL)
        PHI     RA
        LDI     LOW (ONL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
TK17
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDN     RA
        LBZ     TK18
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JUP)
        PHI     RA
        LDI     LOW (JUP)
        PLO     RA
        LDI     5
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     26
        PHI     RC
        LDI     4
        PLO     RC
        LDI     5
        SEP     R4
        WORD    SOUND
        SEP     R5
TK18
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDN     RA
        LBZ     TKY
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    HMOVE
        LDI     HIGH (CFR)
        PHI     RA
        LDI     LOW (CFR)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
TKY     SEP     R5
DRAWMAN
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDN     RA
        LBNZ    DM1
        SEP     R5
DM1
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OCY)
        PHI     RA
        LDI     LOW (OCY)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     DM2
        LDI     HIGH (OCY)
        PHI     RA
        LDI     LOW (OCY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (OCX)
        PHI     RA
        LDI     LOW (OCX)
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
DM2
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBZ     DM3
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     DM3
        LBR     DM4
DM3
        LDI     HIGH (ONL)
        PHI     RA
        LDI     LOW (ONL)
        PLO     RA
        LDN     RA
        LBZ     DMA
        LDI     16
        LBR     DMB
DMA
        LDI     HIGH (CDIR)
        PHI     RA
        LDI     LOW (CDIR)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        LDI     HIGH (CFR)
        PHI     RA
        LDI     LOW (CFR)
        PLO     RA
        LDN     RA
        ADD
        SHL
        SHL
DMB
        ADI     LOW (MANT)
        PLO     RB
        LDI     HIGH (MANT)
        ADCI    0
        PHI     RB
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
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
DM4
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OCX)
        PHI     RA
        LDI     LOW (OCX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OCY)
        PHI     RA
        LDI     LOW (OCY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
LEAKS
        LDI     HIGH (LDEL)
        PHI     RA
        LDI     LOW (LDEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    LE3
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SHL
        SDI     200
        LBNF    LE0
        SMI     60
        LBDF    LE0A
LE0     LDI     0
LE0A    ADI     60
        PLO     R7
        LDI     HIGH (LDEL)
        PHI     RA
        LDI     LOW (LDEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     60
        SEP     R4
        WORD    RNDN
        STR     R2
        LDI     HIGH (LDEL)
        PHI     RA
        LDI     LOW (LDEL)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        LDI     HIGH (NLK)
        PHI     RA
        LDI     LOW (NLK)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MAXLK)
        PHI     RA
        LDI     LOW (MAXLK)
        PLO     RA
        LDN     RA
        SM
        LBZ     LE3
        LBNF    LE3
        LDI     12
        SEP     R4
        WORD    RNDN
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
        ADI     LOW (LK)
        PLO     RB
        LDI     HIGH (LK)
        ADCI    0
        PHI     RB
        LDN     RB
        LBNZ    LE3
        LDI     HIGH (HITK)
        PHI     RA
        LDI     LOW (HITK)
        PLO     RA
        LDN     RA
        ADI     LOW (LK)
        PLO     RB
        LDI     HIGH (LK)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (NLK)
        PHI     RA
        LDI     LOW (NLK)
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
        LDI     48
        PHI     RC
        LDI     6
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
LE3
        LDI     HIGH (PH)
        PHI     RA
        LDI     LOW (PH)
        PLO     RA
        LDN     RA
        ANI     7
        LBZ     LE4
        LBR     LE6
LE4
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
LE5
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LK)
        PLO     RB
        LDI     HIGH (LK)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     LE5B
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (VSTT)
        PLO     RB
        LDI     HIGH (VSTT)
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
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (VCOLT)
        PLO     RB
        LDI     HIGH (VCOLT)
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
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SD
        SMI     2
        LBDF    LE5A
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SD
        SMI     2
        LBNF    LE5B
LE5A
        LDI     HIGH (PH)
        PHI     RA
        LDI     LOW (PH)
        PLO     RA
        LDN     RA
        ANI     8
        LBZ     LE5C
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
        LBR     LE5B
LE5C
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
LE5B
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     12
        LBNZ    LE5
LE6
        LDI     HIGH (PTIM)
        PHI     RA
        LDI     LOW (PTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     LE7
        SEP     R5
LE7
        LDI     HIGH (PTIM)
        PHI     RA
        LDI     LOW (PTIM)
        PLO     RA
        LDI     60
        STR     RA
        LDI     HIGH (NLK)
        PHI     RA
        LDI     LOW (NLK)
        PLO     RA
        LDN     RA
        LBZ     LE9
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        SHR
        ADI     2
        PLO     RF
        LDI     HIGH (NLK)
        PHI     RA
        LDI     LOW (NLK)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     0
LE8     STR     R2
        GLO     RF
        ADD
        DEC     R9
        PLO     RC
        GLO     R9
        LBZ     LE8A
        GLO     RC
        LBR     LE8
LE8A    GLO     RC
        STR     R2
        LDI     HIGH (PRES)
        PHI     RA
        LDI     LOW (PRES)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        SEP     R4
        WORD    GAUGE
        LDI     HIGH (PRES)
        PHI     RA
        LDI     LOW (PRES)
        PLO     RA
        LDN     RA
        SMI     100
        LBNF    LE9
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     5
        STR     RA
LE9     SEP     R5
GAUGE
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     0
        PHI     RE
        LDI     29
        PLO     RE
GA1
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        SHL
        SHL
        ADD
        ADI     5
        STR     R2
        LDI     HIGH (PRES)
        PHI     RA
        LDI     LOW (PRES)
        PLO     RA
        LDN     RA
        SM
        LBNF    GA3
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        SMI     7
        LBNF    GA2
        LDI     159
        LBR     GA4
GA2
        LDI     30
        LBR     GA4
GA3
        LDI     91
GA4     PLO     R7
        LDI     0
        PHI     R7
        GLO     R7
        SEP     R1
        INC     RE
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     10
        LBNZ    GA1
        SEP     R5
BARRELS
        LDI     HIGH (BDEL)
        PHI     RA
        LDI     LOW (BDEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    BA3
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SHL
        SDI     240
        LBNF    BA0
        SMI     70
        LBDF    BA0A
BA0     LDI     0
BA0A    ADI     70
        PLO     R7
        LDI     HIGH (BDEL)
        PHI     RA
        LDI     LOW (BDEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     60
        SEP     R4
        WORD    RNDN
        STR     R2
        LDI     HIGH (BDEL)
        PHI     RA
        LDI     LOW (BDEL)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
BA1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BON)
        PLO     RB
        LDI     HIGH (BON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     BA2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (MAXB)
        PHI     RA
        LDI     LOW (MAXB)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    BA1
        LBR     BA3
BA2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BON)
        PLO     RB
        LDI     HIGH (BON)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BX)
        PLO     RB
        LDI     HIGH (BX)
        ADCI    0
        PHI     RB
        LDI     3
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BY)
        PLO     RB
        LDI     HIGH (BY)
        ADCI    0
        PHI     RB
        LDI     4
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BD)
        PLO     RB
        LDI     HIGH (BD)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BF)
        PLO     RB
        LDI     HIGH (BF)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (OBX)
        PLO     RB
        LDI     HIGH (OBX)
        ADCI    0
        PHI     RB
        LDI     255
        STR     RB
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     32
        PHI     RC
        LDI     4
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
BA3
        LDI     HIGH (BTIM)
        PHI     RA
        LDI     LOW (BTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     BA4
        SEP     R5
BA4
        LDI     HIGH (BSPD)
        PHI     RA
        LDI     LOW (BSPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BTIM)
        PHI     RA
        LDI     LOW (BTIM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BFR)
        PHI     RA
        LDI     LOW (BFR)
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
BA5
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BON)
        PLO     RB
        LDI     HIGH (BON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     BA19
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (OBX)
        PLO     RB
        LDI     HIGH (OBX)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0FFH
        LBZ     BA6
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (OBY)
        PLO     RB
        LDI     HIGH (OBY)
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
        ADI     LOW (OBX)
        PLO     RB
        LDI     HIGH (OBX)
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
BA6
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BY)
        PLO     RB
        LDI     HIGH (BY)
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
        ADI     LOW (BX)
        PLO     RB
        LDI     HIGH (BX)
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
        ADI     1
        PHI     RE
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SOLIDAT
        LBNZ    BA8
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SMI     23
        LBNF    BA7
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BON)
        PLO     RB
        LDI     HIGH (BON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LBR     BA19
BA7
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BF)
        PLO     RB
        LDI     HIGH (BF)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LBR     BA12
BA8
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BF)
        PLO     RB
        LDI     HIGH (BF)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     BA9
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BF)
        PLO     RB
        LDI     HIGH (BF)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     3
        PHI     RC
        LDI     136
        PLO     RC
        LDI     2
        SEP     R4
        WORD    NOISE
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        XRI     9
        LBNZ    BA8A
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BD)
        PLO     RB
        LDI     HIGH (BD)
        ADCI    0
        PHI     RB
        LDI     255
        STR     RB
        LBR     BA9
BA8A
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BD)
        PLO     RB
        LDI     HIGH (BD)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
BA9
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BD)
        PLO     RB
        LDI     HIGH (BD)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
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
        SMI     40
        LBNF    BA12
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BON)
        PLO     RB
        LDI     HIGH (BON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     15
        PHI     RC
        LDI     136
        PLO     RC
        LDI     6
        SEP     R4
        WORD    NOISE
        LBR     BA19
BA12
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
        ADI     LOW (BY)
        PLO     RB
        LDI     HIGH (BY)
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
        ADI     LOW (OBY)
        PLO     RB
        LDI     HIGH (OBY)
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
        ADI     LOW (BX)
        PLO     RB
        LDI     HIGH (BX)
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
        ADI     LOW (OBX)
        PLO     RB
        LDI     HIGH (OBX)
        ADCI    0
        PHI     RB
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (BFR)
        PHI     RA
        LDI     LOW (BFR)
        PLO     RA
        LDN     RA
        LBZ     BA13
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
        LDI     143
        SEP     R1
        LBR     BA14
BA13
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
        LDI     144
        SEP     R1
BA14
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
BA19
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    BA5
        SEP     R5
HITS
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    HTX
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
HT1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BON)
        PLO     RB
        LDI     HIGH (BON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     HT2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BY)
        PLO     RB
        LDI     HIGH (BY)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SD
        SMI     2
        LBDF    HT2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BX)
        PLO     RB
        LDI     HIGH (BX)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SD
        SMI     2
        LBDF    HT2
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     4
        STR     RA
        SEP     R5
HT2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    HT1
HTX     SEP     R5
STATUS
        LDI     HIGH (TQ2)
        PHI     RB
        LDI     LOW (TQ2)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     0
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
        LDI     13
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
        LDI     21
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     0
        PHI     RE
        LDI     28
        PLO     RE
        LDI     32
        SEP     R1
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
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
        LDI     0
        PHI     RE
        LDI     27
        PLO     RE
        LDI     HIGH (POW5+8)
        PHI     RB
        LDI     LOW (POW5+8)
        PLO     RB
        LDI     1
        PLO     R9
        SEP     R4
        WORD    NUMN
        LDI     0
        PHI     RE
        LDI     12
        PLO     RE
        LDI     32
        SEP     R1
        LDI     0
        PHI     RE
        LDI     20
        PLO     RE
        LDI     32
        SEP     R1
        LDI     HIGH (TQ5)
        PHI     RB
        LDI     LOW (TQ5)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     30
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (FIXED)
        PHI     RA
        LDI     LOW (FIXED)
        PLO     RA
        LDN     RA
        SDI     10
        PLO     R8
        LDI     0
        PHI     R8
        LDI     1
        PHI     RE
        LDI     37
        PLO     RE
        LDI     HIGH (POW5+6)
        PHI     RB
        LDI     LOW (POW5+6)
        PLO     RB
        LDI     2
        PLO     R9
        SEP     R4
        WORD    NUMN
        SEP     R4
        WORD    GAUGE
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
RIGDRAW
        SEP     R4
        WORD    BEGIN
        LDI     20H
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (RIGRUNS)
        PHI     RB
        LDI     LOW (RIGRUNS)
        PLO     RB
        SEP     R4
        WORD    RUNS
        LDI     HIGH (LK)
        PHI     RD
        LDI     LOW (LK)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     12
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (BON)
        PHI     RD
        LDI     LOW (BON)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     4
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (NLK)
        PHI     RA
        LDI     LOW (NLK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PRES)
        PHI     RA
        LDI     LOW (PRES)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PTIM)
        PHI     RA
        LDI     LOW (PTIM)
        PLO     RA
        LDI     60
        STR     RA
        LDI     HIGH (FIXED)
        PHI     RA
        LDI     LOW (FIXED)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        SHR
        ADI     1
        SMI     4
        LBNF    XRD1
        LDI     0
XRD1     ADI     4
        PLO     R7
        LDI     HIGH (MAXLK)
        PHI     RA
        LDI     LOW (MAXLK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MAXLK)
        PHI     RA
        LDI     LOW (MAXLK)
        PLO     RA
        LDN     RA
        SMI     5
        LBNF    RD1A
        LDI     HIGH (MAXLK)
        PHI     RA
        LDI     LOW (MAXLK)
        PLO     RA
        LDI     4
        STR     RA
RD1A
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        SHR
        ADI     2
        PLO     R7
        LDI     HIGH (MAXB)
        PHI     RA
        LDI     LOW (MAXB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MAXB)
        PHI     RA
        LDI     LOW (MAXB)
        PLO     RA
        LDN     RA
        SMI     5
        LBNF    RD1B
        LDI     HIGH (MAXB)
        PHI     RA
        LDI     LOW (MAXB)
        PLO     RA
        LDI     4
        STR     RA
RD1B
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        SHR
        SDI     7
        LBNF    RD2
        SMI     3
        LBDF    RD3
RD2     LDI     0
RD3     ADI     3
        PLO     R7
        LDI     HIGH (BSPD)
        PHI     RA
        LDI     LOW (BSPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BSPD)
        PHI     RA
        LDI     LOW (BSPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BTIM)
        PHI     RA
        LDI     LOW (BTIM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LDEL)
        PHI     RA
        LDI     LOW (LDEL)
        PLO     RA
        LDI     90
        STR     RA
        LDI     HIGH (BDEL)
        PHI     RA
        LDI     LOW (BDEL)
        PLO     RA
        LDI     120
        STR     RA
RESPAWN
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDI     16
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (CDIR)
        PHI     RA
        LDI     LOW (CDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ONL)
        PHI     RA
        LDI     LOW (ONL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JUP)
        PHI     RA
        LDI     LOW (JUP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OCY)
        PHI     RA
        LDI     LOW (OCY)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (VHELD)
        PHI     RA
        LDI     LOW (VHELD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     2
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
        LDI     2
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ9)
        PHI     RB
        LDI     LOW (TQ9)
        PLO     RB
        LDI     5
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
        LDI     6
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
        LDI     7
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
        LDI     9
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ13)
        PHI     RB
        LDI     LOW (TQ13)
        PLO     RB
        LDI     10
        PHI     RE
        LDI     6
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ14)
        PHI     RB
        LDI     LOW (TQ14)
        PLO     RB
        LDI     12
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
        LDI     14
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
        LDI     15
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
        LDI     16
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
        LDI     18
        PHI     RE
        LDI     3
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ19)
        PHI     RB
        LDI     LOW (TQ19)
        PLO     RB
        LDI     21
        PHI     RE
        LDI     14
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ20)
        PHI     RB
        LDI     LOW (TQ20)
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
        LDI     9
        PHI     RE
        LDI     4
        PLO     RE
        LDI     150
        SEP     R1
        LDI     10
        PHI     RE
        LDI     4
        PLO     RE
        LDI     151
        SEP     R1
        LDI     12
        PHI     RE
        LDI     4
        PLO     RE
        LDI     143
        SEP     R1
        LDI     HIGH (MANT)
        PHI     RB
        LDI     LOW (MANT)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     12
        PLO     RE
        LDI     2
        PHI     R9
        LDI     2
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
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     0
        STR     RA
NEWSHIFT
        SEP     R4
        WORD    RIGDRAW
        SEP     R4
        WORD    STATUS
        SEP     R4
        WORD    SHOW
        LDI     HIGH (TQ21)
        PHI     RB
        LDI     LOW (TQ21)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     13
        PLO     RE
        LDI     60
        SEP     R4
        WORD    MSG
        SEP     R4
        WORD    CLR11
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
MAIN
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    INPUT
        LDI     HIGH (PH)
        PHI     RA
        LDI     LOW (PH)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     3
        LBNZ    MA1
        SEP     R4
        WORD    TICK
MA1
        SEP     R4
        WORD    LEAKS
        SEP     R4
        WORD    BARRELS
        SEP     R4
        WORD    DRAWMAN
        SEP     R4
        WORD    HITS
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBZ     MA2
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MA2
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
MA2
        LDI     HIGH (FIXED)
        PHI     RA
        LDI     LOW (FIXED)
        PLO     RA
        LDN     RA
        SMI     10
        LBNF    MA3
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
        LDI     HIGH (TQ22)
        PHI     RB
        LDI     LOW (TQ22)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     12
        PLO     RE
        LDI     100
        SEP     R4
        WORD    MSG
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        SHL
        SHL
        ADD
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        SMI     9
        LBDF    MA2A
        LDI     HIGH (SHIFT)
        PHI     RA
        LDI     LOW (SHIFT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
MA2A
        LBR     NEWSHIFT
MA3
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDN     RA
        LBZ     MAIN
        XRI     9
        LBZ     TITLE
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDN     RA
        XRI     5
        LBNZ    DI1
        LDI     HIGH (TQ23)
        PHI     RB
        LDI     LOW (TQ23)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     13
        PLO     RE
        LDI     10
        SEP     R4
        WORD    MSG
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     6
        STR     RA
BLW
        LDI     15
        PHI     RC
        LDI     136
        PLO     RC
        LDI     10
        SEP     R4
        WORD    NOISE
        LDI     10
        SEP     R4
        WORD    WAITF
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    BLW
        SEP     R4
        WORD    CLR11
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     0
        STR     RA
BL2
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LK)
        PLO     RB
        LDI     HIGH (LK)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     BL3
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (LK)
        PLO     RB
        LDI     HIGH (LK)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (VSTT)
        PLO     RB
        LDI     HIGH (VSTT)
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
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     LOW (VCOLT)
        PLO     RB
        LDI     HIGH (VCOLT)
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
BL3
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     12
        LBNZ    BL2
        LDI     HIGH (NLK)
        PHI     RA
        LDI     LOW (NLK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PRES)
        PHI     RA
        LDI     LOW (PRES)
        PLO     RA
        LDI     0
        STR     RA
        LBR     DI2
DI1
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDI     6
        STR     RA
DI1A
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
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
        LDI     5
        SEP     R4
        WORD    WAITF
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (OCY)
        PHI     RA
        LDI     LOW (OCY)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWMAN
        LDI     5
        SEP     R4
        WORD    WAITF
        LDI     HIGH (LOOPJ)
        PHI     RA
        LDI     LOW (LOOPJ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    DI1A
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     32
        PHI     RC
        LDI     8
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
        LDI     40
        SEP     R4
        WORD    WAITF
DI2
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
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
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
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
DI3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BON)
        PLO     RB
        LDI     HIGH (BON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     DI4
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (BON)
        PLO     RB
        LDI     HIGH (BON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (OBX)
        PLO     RB
        LDI     HIGH (OBX)
        ADCI    0
        PHI     RB
        LDN     RB
        XRI     0FFH
        LBZ     DI4
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (OBY)
        PLO     RB
        LDI     HIGH (OBY)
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
        ADI     LOW (OBX)
        PLO     RB
        LDI     HIGH (OBX)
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
DI4
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    DI3
        LDI     HIGH (BDEL)
        PHI     RA
        LDI     LOW (BDEL)
        PLO     RA
        LDI     120
        STR     RA
        SEP     R4
        WORD    RESPAWN
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     90
        STR     RA
        SEP     R4
        WORD    STATUS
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
        LDI     HIGH (TQ24)
        PHI     RB
        LDI     LOW (TQ24)
        PLO     RB
        LDI     11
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
        LDN     RA
        STR     R2
        GLO     R8
        SD
        DEC     RA
        LDN     RA
        STR     R2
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
CLR11
        LDI     11
        PHI     RE
        LDI     10
        PLO     RE
        LDI     20
        PLO     R8
CLR1     LDI     0
        PHI     R7
        LDI     0
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    CLR1
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
TUNE    BYTE    0
        BYTE    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
SOLT    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
MANT    BYTE    081H, 082H, 083H, 084H, 081H, 082H, 085H, 086H, 087H, 088H, 089H, 08AH, 087H, 088H, 085H, 086H
        BYTE    08BH, 08CH, 08DH, 08EH
VSTT    BYTE    003H, 003H, 003H, 008H, 008H, 008H, 00DH, 00DH, 00DH, 012H, 012H, 012H
VCOLT   BYTE    00AH, 014H, 01EH, 00CH, 018H, 022H, 006H, 010H, 01CH, 008H, 014H, 020H
LCOLT   BYTE    01AH, 008H, 020H, 012H
LTOPT   BYTE    003H, 008H, 008H, 00DH
LBOTT   BYTE    008H, 00DH, 00DH, 012H
RIGRUNS
        BYTE    005H, 002H, 022H, 011H, 011H
        BYTE    002H, 005H, 01FH, 015H, 015H
        BYTE    00AH, 004H, 024H, 011H, 011H
        BYTE    007H, 004H, 024H, 015H, 015H
        BYTE    00FH, 000H, 024H, 011H, 011H
        BYTE    00CH, 000H, 024H, 015H, 015H
        BYTE    014H, 000H, 028H, 011H, 011H
        BYTE    011H, 000H, 028H, 015H, 015H
        BYTE    002H, 00AH, 001H, 096H, 096H
        BYTE    002H, 014H, 001H, 096H, 096H
        BYTE    002H, 01EH, 001H, 096H, 096H
        BYTE    007H, 00CH, 001H, 096H, 096H
        BYTE    007H, 018H, 001H, 096H, 096H
        BYTE    007H, 022H, 001H, 096H, 096H
        BYTE    00CH, 006H, 001H, 096H, 096H
        BYTE    00CH, 010H, 001H, 096H, 096H
        BYTE    00CH, 01CH, 001H, 096H, 096H
        BYTE    011H, 008H, 001H, 096H, 096H
        BYTE    011H, 014H, 001H, 096H, 096H
        BYTE    011H, 020H, 001H, 096H, 096H
        BYTE    005H, 01AH, 001H, 012H, 012H
        BYTE    005H, 01BH, 001H, 012H, 012H
        BYTE    003H, 01AH, 001H, 093H, 093H
        BYTE    003H, 01BH, 001H, 094H, 094H
        BYTE    004H, 01AH, 001H, 093H, 093H
        BYTE    004H, 01BH, 001H, 094H, 094H
        BYTE    006H, 01AH, 001H, 093H, 093H
        BYTE    006H, 01BH, 001H, 094H, 094H
        BYTE    007H, 01AH, 001H, 093H, 093H
        BYTE    007H, 01BH, 001H, 094H, 094H
        BYTE    008H, 01AH, 001H, 093H, 093H
        BYTE    008H, 01BH, 001H, 094H, 094H
        BYTE    009H, 01AH, 001H, 093H, 093H
        BYTE    009H, 01BH, 001H, 094H, 094H
        BYTE    00AH, 008H, 001H, 012H, 012H
        BYTE    00AH, 009H, 001H, 012H, 012H
        BYTE    008H, 008H, 001H, 093H, 093H
        BYTE    008H, 009H, 001H, 094H, 094H
        BYTE    009H, 008H, 001H, 093H, 093H
        BYTE    009H, 009H, 001H, 094H, 094H
        BYTE    00BH, 008H, 001H, 093H, 093H
        BYTE    00BH, 009H, 001H, 094H, 094H
        BYTE    00CH, 008H, 001H, 093H, 093H
        BYTE    00CH, 009H, 001H, 094H, 094H
        BYTE    00DH, 008H, 001H, 093H, 093H
        BYTE    00DH, 009H, 001H, 094H, 094H
        BYTE    00EH, 008H, 001H, 093H, 093H
        BYTE    00EH, 009H, 001H, 094H, 094H
        BYTE    00AH, 020H, 001H, 012H, 012H
        BYTE    00AH, 021H, 001H, 012H, 012H
        BYTE    008H, 020H, 001H, 093H, 093H
        BYTE    008H, 021H, 001H, 094H, 094H
        BYTE    009H, 020H, 001H, 093H, 093H
        BYTE    009H, 021H, 001H, 094H, 094H
        BYTE    00BH, 020H, 001H, 093H, 093H
        BYTE    00BH, 021H, 001H, 094H, 094H
        BYTE    00CH, 020H, 001H, 093H, 093H
        BYTE    00CH, 021H, 001H, 094H, 094H
        BYTE    00DH, 020H, 001H, 093H, 093H
        BYTE    00DH, 021H, 001H, 094H, 094H
        BYTE    00EH, 020H, 001H, 093H, 093H
        BYTE    00EH, 021H, 001H, 094H, 094H
        BYTE    00FH, 012H, 001H, 012H, 012H
        BYTE    00FH, 013H, 001H, 012H, 012H
        BYTE    00DH, 012H, 001H, 093H, 093H
        BYTE    00DH, 013H, 001H, 094H, 094H
        BYTE    00EH, 012H, 001H, 093H, 093H
        BYTE    00EH, 013H, 001H, 094H, 094H
        BYTE    010H, 012H, 001H, 093H, 093H
        BYTE    010H, 013H, 001H, 094H, 094H
        BYTE    011H, 012H, 001H, 093H, 093H
        BYTE    011H, 013H, 001H, 094H, 094H
        BYTE    012H, 012H, 001H, 093H, 093H
        BYTE    012H, 013H, 001H, 094H, 094H
        BYTE    013H, 012H, 001H, 093H, 093H
        BYTE    013H, 013H, 001H, 094H, 094H
        BYTE    015H, 000H, 028H, 019H, 019H
        BYTE    016H, 000H, 028H, 019H, 019H
        BYTE    017H, 000H, 028H, 019H, 019H
        BYTE    015H, 003H, 001H, 01AH, 01AH
        BYTE    016H, 003H, 001H, 01AH, 01AH
        BYTE    017H, 003H, 001H, 01AH, 01AH
        BYTE    015H, 00DH, 001H, 01AH, 01AH
        BYTE    016H, 00DH, 001H, 01AH, 01AH
        BYTE    017H, 00DH, 001H, 01AH, 01AH
        BYTE    015H, 01BH, 001H, 01AH, 01AH
        BYTE    016H, 01BH, 001H, 01AH, 01AH
        BYTE    017H, 01BH, 001H, 01AH, 01AH
        BYTE    015H, 024H, 001H, 01AH, 01AH
        BYTE    016H, 024H, 001H, 01AH, 01AH
        BYTE    017H, 024H, 001H, 01AH, 01AH
        BYTE    001H, 000H, 009H, 09BH, 09BH
        BYTE    002H, 000H, 001H, 09DH, 09DH
        BYTE    003H, 000H, 001H, 09DH, 09DH
        BYTE    004H, 000H, 001H, 09DH, 09DH
        BYTE    002H, 003H, 001H, 09CH, 09CH
        BYTE    0FFH
POW5    WORD    10000, 1000, 100, 10, 1
TQ0      TEXT    "  PAUSED  "
        BYTE    0
TQ1      TEXT    "          "
        BYTE    0
TQ2      TEXT    "SCORE"
        BYTE    0
TQ3      TEXT    "LIVES"
        BYTE    0
TQ4      TEXT    "SHIFT"
        BYTE    0
TQ5      TEXT    "TO FIX"
        BYTE    0
TQ6      TEXT    "OIL RIG"
        BYTE    0
TQ7      TEXT    "YOU ARE THE NEW HAND ON AN OFFSHORE"
        BYTE    0
TQ8      TEXT    "OIL RIG.  THE VALVES KEEP SPRINGING"
        BYTE    0
TQ9      TEXT    "LEAKS - CLOSE THEM BEFORE THE"
        BYTE    0
TQ10     TEXT    "PRESSURE GAUGE HITS THE RED, AND"
        BYTE    0
TQ11     TEXT    "KEEP CLEAR OF THE ROLLING BARRELS."
        BYTE    0
TQ12     TEXT    "LEAKING VALVE    STAND UNDER IT"
        BYTE    0
TQ13     TEXT    "                 AND PRESS DOWN"
        BYTE    0
TQ14     TEXT    "BARREL           JUMP IT OR DODGE"
        BYTE    0
TQ15     TEXT    "LEFT RIGHT  WALK      SPACE  JUMP"
        BYTE    0
TQ16     TEXT    "UP DOWN     CLIMB LADDERS"
        BYTE    0
TQ17     TEXT    "P  PAUSE    M  SOUND   ESC  QUIT"
        BYTE    0
TQ18     TEXT    "CLOSE 10 LEAKS TO FINISH A SHIFT."
        BYTE    0
TQ19     TEXT    "SPACE  START"
        BYTE    0
TQ20     TEXT    "HI"
        BYTE    0
TQ21     TEXT    "  SHIFT START  "
        BYTE    0
TQ22     TEXT    " SHIFT COMPLETE! "
        BYTE    0
TQ23     TEXT    "   BLOWOUT!   "
        BYTE    0
TQ24     TEXT    " GAME OVER "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 083H, 087H, 08FH, 0BFH, 0C1H, 0C1H, 0C1H, 0C3H
        BYTE    0B0H, 0B8H, 0BCH, 0BFH, 0F8H, 0D8H, 0F8H, 0FCH, 007H, 00BH, 00BH, 003H, 006H, 006H, 00CH, 00EH
        BYTE    038H, 034H, 034H, 030H, 018H, 018H, 00CH, 00EH, 007H, 00BH, 00BH, 003H, 003H, 003H, 003H, 007H
        BYTE    038H, 034H, 034H, 030H, 030H, 030H, 030H, 038H, 083H, 087H, 08FH, 0BFH, 0C7H, 0C6H, 0C7H, 0CFH
        BYTE    0B0H, 0B8H, 0BCH, 0BFH, 0E0H, 0E0H, 0E0H, 0F0H, 007H, 00BH, 00BH, 003H, 006H, 006H, 00CH, 01CH
        BYTE    038H, 034H, 034H, 030H, 018H, 018H, 00CH, 01CH, 083H, 087H, 08FH, 0BFH, 0C3H, 0E3H, 0E7H, 0FFH
        BYTE    0B0H, 0B8H, 0BCH, 0BFH, 0F0H, 0F1H, 0F9H, 0FFH, 02FH, 027H, 007H, 007H, 006H, 00CH, 00CH, 000H
        BYTE    03DH, 039H, 038H, 038H, 018H, 00CH, 00CH, 000H, 000H, 00CH, 01EH, 03FH, 021H, 03FH, 01EH, 00CH
        BYTE    000H, 00CH, 01EH, 021H, 03FH, 021H, 01EH, 00CH, 0FFH, 0FFH, 0EAH, 0D5H, 000H, 000H, 000H, 000H
        BYTE    0E1H, 0E1H, 0EDH, 0F3H, 0E1H, 0E1H, 0E1H, 0E1H, 0A0H, 0BFH, 0A0H, 0A0H, 0A0H, 0BFH, 0A0H, 0A0H
        BYTE    081H, 0BFH, 081H, 081H, 081H, 0BFH, 081H, 081H, 000H, 000H, 0FFH, 000H, 000H, 0FFH, 000H, 000H
        BYTE    0DEH, 0EDH, 0FFH, 0F3H, 0F3H, 0FFH, 0CCH, 0CCH, 048H, 054H, 062H, 048H, 054H, 06AH, 048H, 054H
        BYTE    044H, 04AH, 051H, 044H, 04AH, 055H, 044H, 04AH, 000H, 04CH, 052H, 061H, 000H, 04CH, 052H, 061H
        BYTE    0CCH, 0CCH, 0CCH, 0CCH, 0CCH, 0CCH, 0CCH, 0CCH, 0BFH, 0ADH, 0BFH, 000H, 000H, 000H, 000H, 000H
        BYTE    0C8H, 0C8H, 0C8H, 0C8H, 0C8H, 0CCH, 0C4H, 0CCH, 0A1H, 092H, 08CH, 092H, 0A1H, 092H, 08CH, 092H
        BYTE    000H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 000H, 000H, 000H, 03FH, 03FH, 03FH, 03FH, 03FH, 000H, 000H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 000H, 07FH, 061H, 061H, 061H, 07FH, 000H, 000H
        BYTE    0DEH, 0E5H, 0E9H, 0E9H, 0E1H, 0DEH, 0CCH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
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

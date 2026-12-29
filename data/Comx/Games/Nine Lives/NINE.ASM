;=====================================================================
; NINE.ASM - NINE LIVES for the COMX-35 (1802 machine code, A18 syntax)
; An original climbing game: code, graphics, rooms and sound all new.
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
CDIR    EQU     0AB04H
CFR     EQU     0AB05H
JUP     EQU     0AB06H
JDX     EQU     0AB07H
HELD    EQU     0AB08H
HTIM    EQU     0AB09H
JREQ    EQU     0AB0AH
UPK     EQU     0AB0BH
DREQ    EQU     0AB0CH
PH      EQU     0AB0DH
DIRTY   EQU     0AB0EH
EVT     EQU     0AB0FH
SCENE   EQU     0AB10H
ROOMN   EQU     0AB11H
LIVES   EQU     0AB12H
LEVEL   EQU     0AB13H
RDONE   EQU     0AB14H
SCORE   EQU     0AB15H
HI      EQU     0AB17H
ECX     EQU     0AB19H
ECY     EQU     0AB1AH
DON     EQU     0AB1BH
DX      EQU     0AB1CH
DDIR    EQU     0AB1DH
DFR     EQU     0AB1EH
DTIM    EQU     0AB1FH
DSPD    EQU     0AB20H
ODX     EQU     0AB21H
DDEL    EQU     0AB22H
HTYPE   EQU     0AB23H
HW      EQU     0AB24H
HH      EQU     0AB25H
HROW    EQU     0AB26H
PON     EQU     0AB27H
PX      EQU     0AB28H
PY      EQU     0AB29H
PDIR    EQU     0AB2AH
PFR     EQU     0AB2BH
PTIM    EQU     0AB2CH
OPX     EQU     0AB2DH
OPY     EQU     0AB2EH
PDEL    EQU     0AB2FH
PSPD    EQU     0AB30H
GY      EQU     0AB31H
GDIR    EQU     0AB32H
GTIM    EQU     0AB33H
WIN     EQU     0AB34H
WTIM    EQU     0AB35H
WDEL    EQU     0AB36H
WMODE   EQU     0AB37H
WDUR    EQU     0AB38H
CNT     EQU     0AB39H
NEED    EQU     0AB3AH
TIME    EQU     0AB3BH
TFR     EQU     0AB3CH
LX      EQU     0AB3DH
LY      EQU     0AB3EH
LTIM    EQU     0AB3FH
LDUR    EQU     0AB40H
YTIM    EQU     0AB41H
CUPS    EQU     0AB42H
YX      EQU     0AB48H
YY      EQU     0AB4CH
YDX     EQU     0AB50H
YDY     EQU     0AB54H
YON     EQU     0AB58H
TA      EQU     0AB5CH
TB      EQU     0AB5DH
TC      EQU     0AB5EH
TD      EQU     0AB5FH
TE      EQU     0AB60H
TF      EQU     0AB61H
KEYV    EQU     0AB62H
LOOPI   EQU     0AB63H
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
OVL
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        ADI     2
        STR     R2
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        SM
        LBDF    OVN
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        ADD
        STR     R2
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SM
        LBDF    OVN
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     2
        STR     R2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        SM
        LBDF    OVN
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        ADD
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SM
        LBDF    OVN
        LDI     1
        SEP     R5
OVN     LDI     0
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
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDN     RA
        LBZ     IN2
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
IN2
        LDI     HIGH (UPK)
        PHI     RA
        LDI     LOW (UPK)
        PLO     RA
        LDN     RA
        LBZ     IN3
        LDI     HIGH (UPK)
        PHI     RA
        LDI     LOW (UPK)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
IN3
        LDI     HIGH (DREQ)
        PHI     RA
        LDI     LOW (DREQ)
        PLO     RA
        LDN     RA
        LBZ     IN4
        LDI     HIGH (DREQ)
        PHI     RA
        LDI     LOW (DREQ)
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
        LBNZ    IN8
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     6
        STR     RA
        LDI     HIGH (UPK)
        PHI     RA
        LDI     LOW (UPK)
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
        XRI     K_DOWN
        LBNZ    IN10
        LDI     HIGH (DREQ)
        PHI     RA
        LDI     LOW (DREQ)
        PLO     RA
        LDI     6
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
CATTICK
        LDI     HIGH (JUP)
        PHI     RA
        LDI     LOW (JUP)
        PLO     RA
        LDN     RA
        LBZ     CT2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    CT1
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
CT1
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
CT2
        SEP     R4
        WORD    SUPP
        LBNZ    CT3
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
CT3
        LDI     HIGH (JDX)
        PHI     RA
        LDI     LOW (JDX)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDN     RA
        LBNZ    CT5
        LDI     HIGH (UPK)
        PHI     RA
        LDI     LOW (UPK)
        PLO     RA
        LDN     RA
        LBZ     CT5
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     CT5
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDN     RA
        ADI     LOW (WRT)
        PLO     RB
        LDI     HIGH (WRT)
        ADCI    0
        PHI     RB
        LDN     RB
        ADI     1
        STR     R2
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    CT5
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDN     RA
        ADI     LOW (WCT)
        PLO     RB
        LDI     HIGH (WCT)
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
        LBDF    CT5
        LDI     HIGH (UPK)
        PHI     RA
        LDI     LOW (UPK)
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
        LDI     1
        STR     RA
        SEP     R5
CT5
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDN     RA
        LBZ     CT6
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (UPK)
        PHI     RA
        LDI     LOW (UPK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JUP)
        PHI     RA
        LDI     LOW (JUP)
        PLO     RA
        LDI     4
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
CT6
        LDI     HIGH (DREQ)
        PHI     RA
        LDI     LOW (DREQ)
        PLO     RA
        LDN     RA
        LBZ     CT7
        LDI     HIGH (DREQ)
        PHI     RA
        LDI     LOW (DREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     21
        LBDF    CT7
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
CT7
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDN     RA
        LBZ     CTX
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
CTX     SEP     R5
DRAWCAT
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDN     RA
        LBNZ    DC1
        SEP     R5
DC1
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
        LBZ     DC2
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
DC2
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
        ADI     LOW (CATT)
        PLO     RB
        LDI     HIGH (CATT)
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
HAZARD
        LDI     HIGH (DON)
        PHI     RA
        LDI     LOW (DON)
        PLO     RA
        LDN     RA
        LBNZ    HZ2
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDN     RA
        LBNZ    HZX
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    HZX
        LDI     HIGH (DON)
        PHI     RA
        LDI     LOW (DON)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (ODX)
        PHI     RA
        LDI     LOW (ODX)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     1
        PLO     R7
        LDI     HIGH (DDIR)
        PHI     RA
        LDI     LOW (DDIR)
        PLO     RA
        GLO     R7
        STR     RA
        LBZ     HZ1
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDI     38
        STR     RA
        LBR     HZ1A
HZ1
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDI     0
        STR     RA
HZ1A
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
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     48
        PHI     RC
        LDI     6
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        LBR     HZD
HZ2
        LDI     HIGH (DTIM)
        PHI     RA
        LDI     LOW (DTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    HZX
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
        LDI     HIGH (DFR)
        PHI     RA
        LDI     LOW (DFR)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LDI     HIGH (DDIR)
        PHI     RA
        LDI     LOW (DDIR)
        PLO     RA
        LDN     RA
        LBNZ    HZ4
        LDI     HIGH (HW)
        PHI     RA
        LDI     LOW (HW)
        PLO     RA
        LDN     RA
        SDI     40
        STR     R2
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDN     RA
        ADI     1
        SD
        LBDF    HZ3
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDN     RA
        LBNZ    HZ3B
        LBR     HZOFF
HZ3B
        LDI     HIGH (DDIR)
        PHI     RA
        LDI     LOW (DDIR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     HZD
HZ3
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     HZD
HZ4
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDN     RA
        LBNZ    HZ5
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDN     RA
        LBNZ    HZ4B
        LBR     HZOFF
HZ4B
        LDI     HIGH (DDIR)
        PHI     RA
        LDI     LOW (DDIR)
        PLO     RA
        LDI     0
        STR     RA
        LBR     HZD
HZ5
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
HZD
        LDI     HIGH (ODX)
        PHI     RA
        LDI     LOW (ODX)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     HZD2
        LDI     HIGH (HROW)
        PHI     RA
        LDI     LOW (HROW)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HW)
        PHI     RA
        LDI     LOW (HW)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (HH)
        PHI     RA
        LDI     LOW (HH)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (ODX)
        PHI     RA
        LDI     LOW (ODX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
HZD2
        LDI     HIGH (HTYPE)
        PHI     RA
        LDI     LOW (HTYPE)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        LDI     HIGH (DDIR)
        PHI     RA
        LDI     LOW (DDIR)
        PLO     RA
        LDN     RA
        ADD
        SHL
        STR     R2
        LDI     HIGH (DFR)
        PHI     RA
        LDI     LOW (DFR)
        PLO     RA
        LDN     RA
        ADD
        SHL
        SHL
        ADI     LOW (HZT)
        PLO     RB
        LDI     HIGH (HZT)
        ADCI    0
        PHI     RB
        LDI     HIGH (HW)
        PHI     RA
        LDI     LOW (HW)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (HH)
        PHI     RA
        LDI     LOW (HH)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (HROW)
        PHI     RA
        LDI     LOW (HROW)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     1
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ODX)
        PHI     RA
        LDI     LOW (ODX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
HZX     SEP     R5
HZOFF
        LDI     HIGH (HW)
        PHI     RA
        LDI     LOW (HW)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (HH)
        PHI     RA
        LDI     LOW (HH)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (HROW)
        PHI     RA
        LDI     LOW (HROW)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (ODX)
        PHI     RA
        LDI     LOW (ODX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (DON)
        PHI     RA
        LDI     LOW (DON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     200
        SEP     R4
        WORD    RNDN
        ADI     90
        PLO     R7
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
PIGEON
        LDI     HIGH (PON)
        PHI     RA
        LDI     LOW (PON)
        PLO     RA
        LDN     RA
        LBNZ    PG2
        LDI     HIGH (PDEL)
        PHI     RA
        LDI     LOW (PDEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PGX
        LDI     HIGH (PON)
        PHI     RA
        LDI     LOW (PON)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     7
        ADI     LOW (PROWT)
        PLO     RB
        LDI     HIGH (PROWT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     1
        PLO     R7
        LDI     HIGH (PDIR)
        PHI     RA
        LDI     LOW (PDIR)
        PLO     RA
        GLO     R7
        STR     RA
        LBZ     PG1
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDI     38
        STR     RA
        LBR     PG1A
PG1
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDI     0
        STR     RA
PG1A
        LDI     HIGH (PSPD)
        PHI     RA
        LDI     LOW (PSPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PTIM)
        PHI     RA
        LDI     LOW (PTIM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     12
        PHI     RC
        LDI     3
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LBR     PGD
PG2
        LDI     HIGH (PTIM)
        PHI     RA
        LDI     LOW (PTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PGX
        LDI     HIGH (PSPD)
        PHI     RA
        LDI     LOW (PSPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PTIM)
        PHI     RA
        LDI     LOW (PTIM)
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
        LDI     HIGH (PDIR)
        PHI     RA
        LDI     LOW (PDIR)
        PLO     RA
        LDN     RA
        LBNZ    PG4
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SMI     38
        LBDF    PGOFF
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     PGD
PG4
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        LBZ     PGOFF
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
PGD
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     PGD2
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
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
PGD2
        LDI     HIGH (PDIR)
        PHI     RA
        LDI     LOW (PDIR)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        LDI     HIGH (PFR)
        PHI     RA
        LDI     LOW (PFR)
        PLO     RA
        LDN     RA
        ADD
        SHL
        ADI     LOW (PIGT)
        PLO     RB
        LDI     HIGH (PIGT)
        ADCI    0
        PHI     RB
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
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
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
PGX     SEP     R5
PGOFF
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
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
        LDI     HIGH (PON)
        PHI     RA
        LDI     LOW (PON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     120
        SEP     R4
        WORD    RNDN
        ADI     60
        PLO     R7
        LDI     HIGH (PDEL)
        PHI     RA
        LDI     LOW (PDEL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
GROW
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     33
        PLO     RE
        LDI     6
        PLO     R8
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    RUN
        SEP     R5
RIDING
        LDI     HIGH (JUP)
        PHI     RA
        LDI     LOW (JUP)
        PLO     RA
        LDN     RA
        LBNZ    RDN
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     2
        STR     R2
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    RDN
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        SMI     32
        LBNF    RDN
        LDI     1
        SEP     R5
RDN     LDI     0
        SEP     R5
GONDOLA
        LDI     HIGH (GTIM)
        PHI     RA
        LDI     LOW (GTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     GO1
        SEP     R5
GO1
        LDI     HIGH (GTIM)
        PHI     RA
        LDI     LOW (GTIM)
        PLO     RA
        LDI     10
        STR     RA
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (GDIR)
        PHI     RA
        LDI     LOW (GDIR)
        PLO     RA
        LDN     RA
        LBNZ    GO5
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        XRI     5
        LBNZ    GO2
        LDI     HIGH (GDIR)
        PHI     RA
        LDI     LOW (GDIR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (GTIM)
        PHI     RA
        LDI     LOW (GTIM)
        PLO     RA
        LDI     90
        STR     RA
        SEP     R5
GO2
        SEP     R4
        WORD    RIDING
        LBZ     GO3
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
GO3
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDI     226
        STR     RA
        SEP     R4
        WORD    GROW
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDI     92
        STR     RA
        SEP     R4
        WORD    GROW
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R5
GO5
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        XRI     20
        LBNZ    GO6
        LDI     HIGH (GDIR)
        PHI     RA
        LDI     LOW (GDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (GTIM)
        PHI     RA
        LDI     LOW (GTIM)
        PLO     RA
        LDI     90
        STR     RA
        SEP     R5
GO6
        SEP     R4
        WORD    RIDING
        LBZ     GO7
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
GO7
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDI     226
        STR     RA
        SEP     R4
        WORD    GROW
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TF)
        PHI     RA
        LDI     LOW (TF)
        PLO     RA
        LDI     92
        STR     RA
        SEP     R4
        WORD    GROW
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     35
        PLO     RE
        LDI     227
        PLO     R7
        LDI     1
        PHI     R7
        GLO     R7
        SEP     R1
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R5
WDRAW   PLO     RF
        ADI     LOW (WRT)
        PLO     RB
        LDI     HIGH (WRT)
        ADCI    0
        PHI     RB
        LDN     RB
        PHI     RE
        GLO     RF
        ADI     LOW (WCT)
        PLO     RB
        LDI     HIGH (WCT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     RE
        LDI     HIGH (WCLT)
        PHI     RB
        LDI     LOW (WCLT)
        PLO     RB
        LDI     HIGH (WMODE)
        PHI     RA
        LDI     LOW (WMODE)
        PLO     RA
        LDN     RA
        LBZ     WD1
        LDI     HIGH (WOPT)
        PHI     RB
        LDI     LOW (WOPT)
        PLO     RB
WD1     LDI     2
        PHI     R9
        LDI     3
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
WINDOWS
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    WI3
        LDI     HIGH (WDEL)
        PHI     RA
        LDI     LOW (WDEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     WI1
        SEP     R5
WI1
        SEP     R4
        WORD    RAND
        ANI     0FH
        PLO     RF
        SMI     14
        LBNF    WI2
        LDI     HIGH (WDEL)
        PHI     RA
        LDI     LOW (WDEL)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
WI2     GLO     RF
        PLO     R7
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (WDUR)
        PHI     RA
        LDI     LOW (WDUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (WTIM)
        PHI     RA
        LDI     LOW (WTIM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (WMODE)
        PHI     RA
        LDI     LOW (WMODE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    WDRAW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     40
        PHI     RC
        LDI     2
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        SEP     R5
WI3
        LDI     HIGH (PH)
        PHI     RA
        LDI     LOW (PH)
        PLO     RA
        LDN     RA
        ANI     3
        LBZ     WI4
        SEP     R5
WI4
        LDI     HIGH (WTIM)
        PHI     RA
        LDI     LOW (WTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     WI6
        SMI     16
        LBDF    WIX
        LDI     HIGH (WTIM)
        PHI     RA
        LDI     LOW (WTIM)
        PLO     RA
        LDN     RA
        ANI     3
        LBNZ    WIX
        LDI     HIGH (WTIM)
        PHI     RA
        LDI     LOW (WTIM)
        PLO     RA
        LDN     RA
        ANI     4
        SHR
        SHR
        PLO     R7
        LDI     HIGH (WMODE)
        PHI     RA
        LDI     LOW (WMODE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    WDRAW
        SEP     R5
WI6
        LDI     HIGH (WMODE)
        PHI     RA
        LDI     LOW (WMODE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    WDRAW
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDI     255
        STR     RA
        LDI     80
        SEP     R4
        WORD    RNDN
        ADI     40
        PLO     R7
        LDI     HIGH (WDEL)
        PHI     RA
        LDI     LOW (WDEL)
        PLO     RA
        GLO     R7
        STR     RA
WIX     SEP     R5
COLLIDE
        LDI     HIGH (DON)
        PHI     RA
        LDI     LOW (DON)
        PLO     RA
        LDN     RA
        LBZ     CO2
        LDI     HIGH (HROW)
        PHI     RA
        LDI     LOW (HROW)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HW)
        PHI     RA
        LDI     LOW (HW)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HH)
        PHI     RA
        LDI     LOW (HH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    OVL
        LBZ     CO2
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     4
        STR     RA
        SEP     R5
CO2
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDN     RA
        LBNZ    COX
        LDI     HIGH (PON)
        PHI     RA
        LDI     LOW (PON)
        PLO     RA
        LDN     RA
        LBZ     COX
        LDI     HIGH (PY)
        PHI     RA
        LDI     LOW (PY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    OVL
        LBZ     COX
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     4
        STR     RA
COX     SEP     R5
KITCHEN
        LDI     HIGH (PH)
        PHI     RA
        LDI     LOW (PH)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     KI0
        SEP     R5
KI0
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
KI1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (CUPS)
        PLO     RB
        LDI     HIGH (CUPS)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     KI3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW (CUPT)
        PLO     RB
        LDI     HIGH (CUPT)
        ADCI    0
        PHI     RB
        LDA     RB
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDN     RB
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    OVL
        LBZ     KI3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (CUPS)
        PLO     RB
        LDI     HIGH (CUPS)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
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
        LDI     1
        PLO     R8
        LDI     110
        SEP     R4
        WORD    RUN
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     22
        PHI     RE
        LDI     1
        PLO     R8
        LDI     242
        SEP     R4
        WORD    RUN
        LDI     6
        PHI     RC
        LDI     16
        PLO     RC
        LDI     8
        SEP     R4
        WORD    NOISE
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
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
        SEP     R4
        WORD    STATUS
KI3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    KI1
        SEP     R5
YARN
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
YA1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YON)
        PLO     RB
        LDI     HIGH (YON)
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     YA9
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YY)
        PLO     RB
        LDI     HIGH (YY)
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
        ADI     LOW (YX)
        PLO     RB
        LDI     HIGH (YX)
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
        LDI     HIGH (YTIM)
        PHI     RA
        LDI     LOW (YTIM)
        PLO     RA
        LDN     RA
        LBNZ    YA5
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
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YDX)
        PLO     RB
        LDI     HIGH (YDX)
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
        SMI     40
        LBNF    YA2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YDX)
        PLO     RB
        LDI     HIGH (YDX)
        ADCI    0
        PHI     RB
        LDN     RB
        SDI     0
        STR     RB
YA2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YDX)
        PLO     RB
        LDI     HIGH (YDX)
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
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YX)
        PLO     RB
        LDI     HIGH (YX)
        ADCI    0
        PHI     RB
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YDY)
        PLO     RB
        LDI     HIGH (YDY)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        ADD
        SMI     2
        SMI     21
        LBNF    YA3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YDY)
        PLO     RB
        LDI     HIGH (YDY)
        ADCI    0
        PHI     RB
        LDN     RB
        SDI     0
        STR     RB
YA3
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YDY)
        PLO     RB
        LDI     HIGH (YDY)
        ADCI    0
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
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
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YY)
        PLO     RB
        LDI     HIGH (YY)
        ADCI    0
        PHI     RB
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        LDN     RA
        STR     RB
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
        LDI     243
        SEP     R1
YA5
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    OVL
        LBZ     YA9
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (YON)
        PLO     RB
        LDI     HIGH (YON)
        ADCI    0
        PHI     RB
        LDI     0
        STR     RB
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
        LDI     255
        STR     RA
        LDI     16
        PHI     RC
        LDI     3
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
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
        SEP     R4
        WORD    STATUS
YA9
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    YA1
        LDI     HIGH (YTIM)
        PHI     RA
        LDI     LOW (YTIM)
        PLO     RA
        LDN     RA
        LBNZ    YAD
        LDI     HIGH (YTIM)
        PHI     RA
        LDI     LOW (YTIM)
        PLO     RA
        LDI     7
        STR     RA
YAD
        LDI     HIGH (YTIM)
        PHI     RA
        LDI     LOW (YTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R5
LASER
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        LBZ     LA2
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     LA2
        LDI     HIGH (LY)
        PHI     RA
        LDI     LOW (LY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TA)
        PHI     RA
        LDI     LOW (TA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LX)
        PHI     RA
        LDI     LOW (LX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TB)
        PHI     RA
        LDI     LOW (TB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    OVL
        LBZ     LAX
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     14
        PHI     RC
        LDI     3
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    STATUS
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
LA2
        LDI     HIGH (LY)
        PHI     RA
        LDI     LOW (LY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (LX)
        PHI     RA
        LDI     LOW (LX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     0
        SEP     R1
        SEP     R4
        WORD    RAND
        ANI     0FH
        SHL
        ADI     LOW (SPOTT)
        PLO     RB
        LDI     HIGH (SPOTT)
        ADCI    0
        PHI     RB
        LDA     RB
        PLO     R7
        LDI     HIGH (LY)
        PHI     RA
        LDI     LOW (LY)
        PLO     RA
        GLO     R7
        STR     RA
        LDN     RB
        PLO     R7
        LDI     HIGH (LX)
        PHI     RA
        LDI     LOW (LX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LY)
        PHI     RA
        LDI     LOW (LY)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (LX)
        PHI     RA
        LDI     LOW (LX)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        PHI     R7
        LDI     244
        SEP     R1
        LDI     HIGH (LDUR)
        PHI     RA
        LDI     LOW (LDUR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     8
        PHI     RC
        LDI     2
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
LAX     SEP     R5
ROOMOBJ
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDN     RA
        LBNZ    RO1
        SEP     R4
        WORD    KITCHEN
        LBR     RO3
RO1     SMI     1
        LBNZ    RO2
        SEP     R4
        WORD    YARN
        LBR     RO3
RO2
        SEP     R4
        WORD    LASER
RO3
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    RO4
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     2
        STR     RA
RO4
        LDI     HIGH (TFR)
        PHI     RA
        LDI     LOW (TFR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    ROX
        LDI     HIGH (TFR)
        PHI     RA
        LDI     LOW (TFR)
        PLO     RA
        LDI     60
        STR     RA
        LDI     HIGH (TIME)
        PHI     RA
        LDI     LOW (TIME)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    RO5
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     3
        STR     RA
RO5
        SEP     R4
        WORD    STATUS
ROX     SEP     R5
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
        LDI     29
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
        LDI     32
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
        LDI     37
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
        LDI     0
        PHI     RE
        LDI     28
        PLO     RE
        LDI     32
        SEP     R1
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDN     RA
        LBNZ    SU2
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
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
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
        SEP     R5
SU2
        LDI     HIGH (TQ5)
        PHI     RB
        LDI     LOW (TQ5)
        PLO     RB
        LDI     0
        PHI     RE
        LDI     21
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TIME)
        PHI     RA
        LDI     LOW (TIME)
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
ALLEYDRAW
        SEP     R4
        WORD    BEGIN
        LDI     92
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (ALLEYRUNS)
        PHI     RB
        LDI     LOW (ALLEYRUNS)
        PLO     RB
        SEP     R4
        WORD    RUNS
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (WMODE)
        PHI     RA
        LDI     LOW (WMODE)
        PLO     RA
        LDI     0
        STR     RA
AD1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    WDRAW
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     14
        LBNZ    AD1
        LDI     HIGH (GY)
        PHI     RA
        LDI     LOW (GY)
        PLO     RA
        LDI     20
        STR     RA
        LDI     HIGH (GDIR)
        PHI     RA
        LDI     LOW (GDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (GTIM)
        PHI     RA
        LDI     LOW (GTIM)
        PLO     RA
        LDI     90
        STR     RA
        LDI     20
        PHI     RE
        LDI     33
        PLO     RE
        LDI     6
        PLO     R8
        LDI     226
        SEP     R4
        WORD    RUN
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     1
        STR     RA
AD2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     35
        PLO     RE
        LDI     1
        PLO     R8
        LDI     227
        SEP     R4
        WORD    RUN
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     20
        LBNZ    AD2
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (WIN)
        PHI     RA
        LDI     LOW (WIN)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (WDEL)
        PHI     RA
        LDI     LOW (WDEL)
        PLO     RA
        LDI     90
        STR     RA
        LDI     HIGH (DON)
        PHI     RA
        LDI     LOW (DON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PON)
        PHI     RA
        LDI     LOW (PON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HTYPE)
        PHI     RA
        LDI     LOW (HTYPE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HW)
        PHI     RA
        LDI     LOW (HW)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (HH)
        PHI     RA
        LDI     LOW (HH)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (HROW)
        PHI     RA
        LDI     LOW (HROW)
        PLO     RA
        LDI     21
        STR     RA
        LDI     150
        SEP     R4
        WORD    RNDN
        ADI     100
        PLO     R7
        LDI     HIGH (DDEL)
        PHI     RA
        LDI     LOW (DDEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     100
        SEP     R4
        WORD    RNDN
        ADI     80
        PLO     R7
        LDI     HIGH (PDEL)
        PHI     RA
        LDI     LOW (PDEL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHR
        SDI     6
        LBDF    AD3
        LDI     2
AD3     SMI     2
        LBDF    AD3A
        LDI     0
AD3A    ADI     2
        PLO     R7
        LDI     HIGH (DSPD)
        PHI     RA
        LDI     LOW (DSPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SDI     4
        LBDF    AD4
        LDI     2
AD4     SMI     2
        LBDF    AD4A
        LDI     0
AD4A    ADI     2
        PLO     R7
        LDI     HIGH (PSPD)
        PHI     RA
        LDI     LOW (PSPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SDI     128
        LBDF    AD5
        LDI     50
AD5     SMI     50
        LBDF    AD5A
        LDI     0
AD5A    ADI     50
        PLO     R7
        LDI     HIGH (WDUR)
        PHI     RA
        LDI     LOW (WDUR)
        PLO     RA
        GLO     R7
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
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (UPK)
        PHI     RA
        LDI     LOW (UPK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DREQ)
        PHI     RA
        LDI     LOW (DREQ)
        PLO     RA
        LDI     0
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
        WORD    SHOW
        SEP     R5
ROOMDRAW
        SEP     R4
        WORD    BEGIN
        LDI     110
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (ROOMRUNS)
        PHI     RB
        LDI     LOW (ROOMRUNS)
        PLO     RB
        SEP     R4
        WORD    RUNS
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TIME)
        PHI     RA
        LDI     LOW (TIME)
        PLO     RA
        LDI     60
        STR     RA
        LDI     HIGH (TFR)
        PHI     RA
        LDI     LOW (TFR)
        PLO     RA
        LDI     60
        STR     RA
        LDI     HIGH (DON)
        PHI     RA
        LDI     LOW (DON)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (ODX)
        PHI     RA
        LDI     LOW (ODX)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (DDIR)
        PHI     RA
        LDI     LOW (DDIR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (DX)
        PHI     RA
        LDI     LOW (DX)
        PLO     RA
        LDI     30
        STR     RA
        LDI     HIGH (PON)
        PHI     RA
        LDI     LOW (PON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDN     RA
        ADI     LOW (ROOMHT)
        PLO     RB
        LDI     HIGH (ROOMHT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (HTYPE)
        PHI     RA
        LDI     LOW (HTYPE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HTYPE)
        PHI     RA
        LDI     LOW (HTYPE)
        PLO     RA
        LDN     RA
        ADI     LOW (HWT)
        PLO     RB
        LDI     HIGH (HWT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (HW)
        PHI     RA
        LDI     LOW (HW)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HTYPE)
        PHI     RA
        LDI     LOW (HTYPE)
        PLO     RA
        LDN     RA
        ADI     LOW (HHT)
        PLO     RB
        LDI     HIGH (HHT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (HH)
        PHI     RA
        LDI     LOW (HH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HTYPE)
        PHI     RA
        LDI     LOW (HTYPE)
        PLO     RA
        LDN     RA
        ADI     LOW (HRT)
        PLO     RB
        LDI     HIGH (HRT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (HROW)
        PHI     RA
        LDI     LOW (HROW)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDN     RA
        ADI     LOW (NEEDT)
        PLO     RB
        LDI     HIGH (NEEDT)
        ADCI    0
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHR
        SDI     5
        LBDF    RM0
        LDI     2
RM0     SMI     2
        LBDF    RM0A
        LDI     0
RM0A    ADI     2
        PLO     R7
        LDI     HIGH (DSPD)
        PHI     RA
        LDI     LOW (DSPD)
        PLO     RA
        GLO     R7
        STR     RA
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
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDN     RA
        LBNZ    RM2
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     0
        STR     RA
RM1
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     LOW (CUPS)
        PLO     RB
        LDI     HIGH (CUPS)
        ADCI    0
        PHI     RB
        LDI     1
        STR     RB
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW (CUPT)
        PLO     RB
        LDI     HIGH (CUPT)
        ADCI    0
        PHI     RB
        LDA     RB
        PHI     RE
        LDN     RB
        PLO     RE
        LDI     1
        PLO     R8
        LDI     241
        SEP     R4
        WORD    RUN
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    RM1
        LBR     RM9
RM2     SMI     1
        LBNZ    RM4
        LDI     HIGH (YSTART)
        PHI     RC
        LDI     LOW (YSTART)
        PLO     RC
        LDI     HIGH (YX)
        PHI     RD
        LDI     LOW (YX)
        PLO     RD
        LDI     0
        PHI     RE
        LDI     20
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (YTIM)
        PHI     RA
        LDI     LOW (YTIM)
        PLO     RA
        LDI     1
        STR     RA
        LBR     RM9
RM4
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LY)
        PHI     RA
        LDI     LOW (LY)
        PLO     RA
        LDI     22
        STR     RA
        LDI     HIGH (LX)
        PHI     RA
        LDI     LOW (LX)
        PLO     RA
        LDI     20
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SDI     90
        LBDF    RM5
        LDI     40
RM5     SMI     40
        LBDF    RM5A
        LDI     0
RM5A    ADI     40
        PLO     R7
        LDI     HIGH (LDUR)
        PHI     RA
        LDI     LOW (LDUR)
        PLO     RA
        GLO     R7
        STR     RA
RM9
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDI     21
        STR     RA
        LDI     HIGH (CDIR)
        PHI     RA
        LDI     LOW (CDIR)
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
        LDI     HIGH (HELD)
        PHI     RA
        LDI     LOW (HELD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (UPK)
        PHI     RA
        LDI     LOW (UPK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DREQ)
        PHI     RA
        LDI     LOW (DREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDN     RA
        LBNZ    RN_1
        LDI     HIGH (TQ6)
        PHI     RB
        LDI     LOW (TQ6)
        PLO     RB
        LDI     2
        PHI     RE
        LDI     16
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     RN_3
RN_1    SMI     1
        LBNZ    RN_2
        LDI     HIGH (TQ7)
        PHI     RB
        LDI     LOW (TQ7)
        PLO     RB
        LDI     2
        PHI     RE
        LDI     17
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     RN_3
RN_2
        LDI     HIGH (TQ8)
        PHI     RB
        LDI     LOW (TQ8)
        PLO     RB
        LDI     2
        PHI     RE
        LDI     17
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
RN_3
        SEP     R4
        WORD    STATUS
        SEP     R4
        WORD    SHOW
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
TITLE   LDI     HIGH STACK
        PHI     R2
        LDI     LOW STACK
        PLO     R2
        SEP     R4
        WORD    BEGIN
        LDI     20H
        SEP     R4
        WORD    FILLBG
        LDI     HIGH (TQ9)
        PHI     RB
        LDI     LOW (TQ9)
        PLO     RB
        LDI     1
        PHI     RE
        LDI     15
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ10)
        PHI     RB
        LDI     LOW (TQ10)
        PLO     RB
        LDI     7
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
        LDI     8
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
        LDI     10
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
        LDI     11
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
        LDI     2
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
        LDI     2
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
        LDI     18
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
        LDI     19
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
        LDI     20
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
        LDI     22
        PHI     RE
        LDI     14
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TQ22)
        PHI     RB
        LDI     LOW (TQ22)
        PLO     RB
        LDI     23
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
        LDI     23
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
        LDI     23
        PHI     RE
        LDI     23
        PLO     RE
        LDI     176
        SEP     R1
        LDI     10
        PHI     RE
        LDI     4
        PLO     RE
        LDI     241
        SEP     R1
        LDI     11
        PHI     RE
        LDI     4
        PLO     RE
        LDI     243
        SEP     R1
        LDI     12
        PHI     RE
        LDI     4
        PLO     RE
        LDI     244
        SEP     R1
        LDI     5
        PHI     RE
        LDI     10
        PLO     RE
        LDI     20
        PLO     R8
        LDI     93
        SEP     R4
        WORD    RUN
        LDI     HIGH (CATT)
        PHI     RB
        LDI     LOW (CATT)
        PLO     RB
        LDI     3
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
        LDI     HIGH (HZT+4)
        PHI     RB
        LDI     LOW (HZT+4)
        PLO     RB
        LDI     3
        PHI     RE
        LDI     26
        PLO     RE
        LDI     2
        PHI     R9
        LDI     2
        PHI     R8
        LDI     2
        PLO     R9
        SEP     R4
        WORD    SPR
        LDI     HIGH (PIGT)
        PHI     RB
        LDI     LOW (PIGT)
        PLO     RB
        LDI     2
        PHI     RE
        LDI     19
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
        LDI     9
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (RDONE)
        PHI     RA
        LDI     LOW (RDONE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     21
        STR     RA
        LDI     HIGH (CDIR)
        PHI     RA
        LDI     LOW (CDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CFR)
        PHI     RA
        LDI     LOW (CFR)
        PLO     RA
        LDI     0
        STR     RA
TOALLEY
        SEP     R4
        WORD    ALLEYDRAW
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
        WORD    CATTICK
MA1
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDN     RA
        LBNZ    MA2
        SEP     R4
        WORD    GONDOLA
        SEP     R4
        WORD    WINDOWS
        SEP     R4
        WORD    PIGEON
        LBR     MA3
MA2
        SEP     R4
        WORD    ROOMOBJ
MA3
        SEP     R4
        WORD    HAZARD
        SEP     R4
        WORD    DRAWCAT
        SEP     R4
        WORD    COLLIDE
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDN     RA
        LBZ     MAIN
        XRI     9
        LBZ     TITLE
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDN     RA
        XRI     1
        LBZ     EV_IN
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     EV_CLR
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
        PLO     RA
        LDN     RA
        XRI     3
        LBZ     EV_TIME
EV_DIE
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDI     6
        STR     RA
ED1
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
        SEP     R4
        WORD    DRAWCAT
        LDI     5
        SEP     R4
        WORD    WAITF
        LDI     HIGH (LOOPI)
        PHI     RA
        LDI     LOW (LOOPI)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    ED1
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
        LDI     21
        STR     RA
        LDI     HIGH (CDIR)
        PHI     RA
        LDI     LOW (CDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCENE)
        PHI     RA
        LDI     LOW (SCENE)
        PLO     RA
        LDN     RA
        LBZ     ED3
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDN     RA
        ADI     1
        SMI     3
        LBDF    ED2
        ADI     3
ED2
        PLO     R7
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     TOALLEY
ED3
        LDI     HIGH (EVT)
        PHI     RA
        LDI     LOW (EVT)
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
        LDI     HIGH (DON)
        PHI     RA
        LDI     LOW (DON)
        PLO     RA
        LDN     RA
        LBZ     ED4
        SEP     R4
        WORD    HZOFF
ED4
        LDI     HIGH (PON)
        PHI     RA
        LDI     LOW (PON)
        PLO     RA
        LDN     RA
        LBZ     MAIN
        SEP     R4
        WORD    PGOFF
        LBR     MAIN
EV_IN
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ECX)
        PHI     RA
        LDI     LOW (ECX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ECY)
        PHI     RA
        LDI     LOW (ECY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     20
        PHI     RC
        LDI     16
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     12
        SEP     R4
        WORD    WAITF
        LDI     10
        SEP     R4
        WORD    ADDSC
        SEP     R4
        WORD    ROOMDRAW
        LDI     40
        SEP     R4
        WORD    WAITF
        LBR     MAIN
EV_CLR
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
        LDI     HIGH (TQ23)
        PHI     RB
        LDI     LOW (TQ23)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     13
        PLO     RE
        LDI     90
        SEP     R4
        WORD    MSG
        LDI     50
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (TIME)
        PHI     RA
        LDI     LOW (TIME)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (RDONE)
        PHI     RA
        LDI     LOW (RDONE)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     3
        LBNF    EC2
        LDI     HIGH (RDONE)
        PHI     RA
        LDI     LOW (RDONE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SMI     9
        LBDF    EC2
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
EC2
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDN     RA
        ADI     1
        SMI     3
        LBDF    EC3
        ADI     3
EC3
        PLO     R7
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ECX)
        PHI     RA
        LDI     LOW (ECX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ECY)
        PHI     RA
        LDI     LOW (ECY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     TOALLEY
EV_TIME
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     96
        PHI     RC
        LDI     16
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
        LDI     HIGH (TQ24)
        PHI     RB
        LDI     LOW (TQ24)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     16
        PLO     RE
        LDI     90
        SEP     R4
        WORD    MSG
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        LDN     RA
        ADI     1
        SMI     3
        LBDF    ET3
        ADI     3
ET3
        PLO     R7
        LDI     HIGH (ROOMN)
        PHI     RA
        LDI     LOW (ROOMN)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ECX)
        PHI     RA
        LDI     LOW (ECX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CX)
        PHI     RA
        LDI     LOW (CX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ECY)
        PHI     RA
        LDI     LOW (ECY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CY)
        PHI     RA
        LDI     LOW (CY)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     TOALLEY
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
        LDI     HIGH (TQ25)
        PHI     RB
        LDI     LOW (TQ25)
        PLO     RB
        LDI     11
        PHI     RE
        LDI     15
        PLO     RE
        LDI     120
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
SOLT    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 001H, 001H
        BYTE    000H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H
        BYTE    001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
CATT    BYTE    081H, 082H, 083H, 084H, 081H, 082H, 085H, 086H, 087H, 088H, 089H, 08AH, 087H, 088H, 08BH, 08CH
PIGT    BYTE    099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09FH, 0DBH
HZT     BYTE    08DH, 08EH, 08FH, 090H, 08DH, 08EH, 091H, 092H, 093H, 094H, 095H, 096H, 093H, 094H, 097H, 098H
        BYTE    0F5H, 0F6H, 000H, 000H, 0F5H, 0F6H, 000H, 000H, 0F5H, 0F6H, 000H, 000H, 0F5H, 0F6H, 000H, 000H
        BYTE    077H, 078H, 000H, 000H, 077H, 078H, 000H, 000H, 077H, 078H, 000H, 000H, 077H, 078H, 000H, 000H
HWT     BYTE    002H, 001H, 002H
HHT     BYTE    002H, 002H, 001H
HRT     BYTE    015H, 015H, 016H
NEEDT   BYTE    006H, 004H, 005H
ROOMHT  BYTE    001H, 002H, 000H
PROWT   BYTE    006H, 00AH, 00EH, 012H, 006H, 00AH, 00EH, 012H
WRT     BYTE    00CH, 00CH, 00CH, 00CH, 008H, 008H, 008H, 008H, 008H, 008H, 004H, 004H, 004H, 004H
WCT     BYTE    00AH, 00FH, 014H, 01CH, 003H, 008H, 00CH, 015H, 019H, 01DH, 008H, 00DH, 012H, 01BH
WCLT    BYTE    064H, 065H, 066H, 067H, 068H, 069H
WOPT    BYTE    0EAH, 0EAH, 0EBH, 0ECH, 0EDH, 0EDH
CUPT    BYTE    012H, 005H, 012H, 022H, 00EH, 010H, 00AH, 008H, 00AH, 01FH, 006H, 014H
SPOTT   BYTE    016H, 006H, 016H, 014H, 016H, 021H, 012H, 004H, 012H, 00AH, 012H, 01DH, 012H, 023H, 00EH, 00EH
        BYTE    00EH, 014H, 00EH, 019H, 00AH, 005H, 00AH, 00BH, 00AH, 01CH, 00AH, 022H, 006H, 010H, 006H, 017H
YSTART  BYTE    005H, 01EH, 00CH, 016H, 004H, 009H, 00EH, 003H, 001H, 0FFH, 001H, 0FFH, 001H, 001H, 0FFH, 0FFH
        BYTE    001H, 001H, 001H, 001H
ALLEYRUNS
        BYTE    000H, 000H, 028H, 020H, 020H
        BYTE    017H, 000H, 028H, 061H, 061H
        BYTE    013H, 001H, 00CH, 0DEH, 0DFH
        BYTE    014H, 003H, 003H, 060H, 060H
        BYTE    015H, 003H, 003H, 060H, 060H
        BYTE    014H, 008H, 003H, 060H, 060H
        BYTE    015H, 008H, 003H, 060H, 060H
        BYTE    012H, 005H, 001H, 044H, 044H
        BYTE    012H, 006H, 001H, 045H, 045H
        BYTE    012H, 007H, 001H, 04CH, 04CH
        BYTE    012H, 008H, 001H, 049H, 049H
        BYTE    00FH, 008H, 00FH, 05DH, 05DH
        BYTE    00FH, 01AH, 006H, 05DH, 05DH
        BYTE    00BH, 001H, 00EH, 05DH, 05DH
        BYTE    00BH, 013H, 00DH, 05DH, 05DH
        BYTE    007H, 006H, 00FH, 05DH, 05DH
        BYTE    007H, 018H, 008H, 05DH, 05DH
        BYTE    0FFH
ROOMRUNS
        BYTE    000H, 000H, 028H, 020H, 020H
        BYTE    017H, 000H, 028H, 0EFH, 0EFH
        BYTE    013H, 003H, 00AH, 0F0H, 0F0H
        BYTE    013H, 01BH, 00AH, 0F0H, 0F0H
        BYTE    00FH, 00DH, 00EH, 0F0H, 0F0H
        BYTE    00BH, 003H, 00AH, 0F0H, 0F0H
        BYTE    00BH, 01BH, 00AH, 0F0H, 0F0H
        BYTE    007H, 00EH, 00CH, 0F0H, 0F0H
        BYTE    0FFH
POW5    WORD    10000, 1000, 100, 10, 1
TQ0      TEXT    "   PAUSED    "
        BYTE    0
TQ1      TEXT    "SCORE"
        BYTE    0
TQ2      TEXT    "LIVES"
        BYTE    0
TQ3      TEXT    "HI"
        BYTE    0
TQ4      TEXT    "LEVEL"
        BYTE    0
TQ5      TEXT    "TIME "
        BYTE    0
TQ6      TEXT    "KITCHEN"
        BYTE    0
TQ7      TEXT    "YARN"
        BYTE    0
TQ8      TEXT    "LASER"
        BYTE    0
TQ9      TEXT    "NINE  LIVES"
        BYTE    0
TQ10     TEXT    "CLIMB THE FIRE ESCAPE AND SLIP IN"
        BYTE    0
TQ11     TEXT    "THROUGH A LIT WINDOW.  IN EACH ROOM:"
        BYTE    0
TQ12     TEXT    "KITCHEN  KNOCK ALL THE CUPS DOWN"
        BYTE    0
TQ13     TEXT    "YARN     CATCH THE BALLS OF YARN"
        BYTE    0
TQ14     TEXT    "LASER    POUNCE ON THE RED DOT"
        BYTE    0
TQ15     TEXT    "MIND THE DOG, THE PIGEONS AND WHAT"
        BYTE    0
TQ16     TEXT    "LURKS IN EACH ROOM. YOU HAVE 9 LIVES."
        BYTE    0
TQ17     TEXT    "LEFT RIGHT  WALK     SPACE  JUMP"
        BYTE    0
TQ18     TEXT    "UP          JUMP / GO IN A WINDOW"
        BYTE    0
TQ19     TEXT    "DOWN        DROP DOWN"
        BYTE    0
TQ20     TEXT    "P  PAUSE    M  SOUND   ESC  QUIT"
        BYTE    0
TQ21     TEXT    "SPACE  START"
        BYTE    0
TQ22     TEXT    "HI"
        BYTE    0
TQ23     TEXT    " ROOM CLEARED! "
        BYTE    0
TQ24     TEXT    " TIME UP "
        BYTE    0
TQ25     TEXT    " GAME OVER "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 080H, 080H, 080H, 080H, 0A0H, 0A0H, 097H, 08FH
        BYTE    089H, 08FH, 08BH, 08FH, 08EH, 08CH, 0BCH, 0BCH, 08AH, 08FH, 08AH, 08FH, 08CH, 08AH, 08AH, 0DBH
        BYTE    0ACH, 0BCH, 0ACH, 0BCH, 08CH, 08AH, 08AH, 0DBH, 08AH, 08FH, 08AH, 08FH, 086H, 086H, 086H, 0CCH
        BYTE    0ACH, 0BCH, 0ACH, 0BCH, 098H, 098H, 098H, 0F0H, 0A4H, 0BCH, 0B4H, 0BCH, 09CH, 08CH, 08FH, 08FH
        BYTE    080H, 080H, 080H, 080H, 081H, 081H, 0BAH, 0BCH, 08DH, 08FH, 08DH, 08FH, 08CH, 094H, 094H, 0F6H
        BYTE    094H, 0BCH, 094H, 0BCH, 08CH, 094H, 094H, 0F6H, 08DH, 08FH, 08DH, 08FH, 086H, 086H, 086H, 0C3H
        BYTE    094H, 0BCH, 094H, 0BCH, 098H, 098H, 098H, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0E0H, 0E0H, 0DFH
        BYTE    0C0H, 0C0H, 0CCH, 0DEH, 0D7H, 0DFH, 0DEH, 0FCH, 0DBH, 0DFH, 0DDH, 0DFH, 0D8H, 0D4H, 0D4H, 0F6H
        BYTE    0FCH, 0FCH, 0FCH, 0FCH, 0CCH, 0CAH, 0CAH, 0DBH, 0DBH, 0DFH, 0DDH, 0DFH, 0CCH, 0CCH, 0CCH, 0D8H
        BYTE    0FCH, 0FCH, 0FCH, 0FCH, 0D8H, 0D8H, 0D8H, 0F0H, 0C0H, 0C0H, 0CCH, 0DEH, 0FAH, 0FEH, 0DEH, 0CFH
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C1H, 0C1H, 0FEH, 0CFH, 0CFH, 0CFH, 0CFH, 0CCH, 0D4H, 0D4H, 0F6H
        BYTE    0F6H, 0FEH, 0EEH, 0FEH, 0C6H, 0CAH, 0CAH, 0DBH, 0CFH, 0CFH, 0CFH, 0CFH, 0C6H, 0C6H, 0C6H, 0C3H
        BYTE    0F6H, 0FEH, 0EEH, 0FEH, 0CCH, 0CCH, 0CCH, 0C6H, 046H, 043H, 041H, 07FH, 05FH, 047H, 040H, 040H
        BYTE    040H, 040H, 076H, 07BH, 078H, 060H, 040H, 040H, 040H, 040H, 040H, 07FH, 05FH, 043H, 046H, 04CH
        BYTE    040H, 040H, 04CH, 07BH, 07CH, 060H, 040H, 040H, 040H, 040H, 05BH, 077H, 047H, 041H, 040H, 040H
        BYTE    058H, 070H, 060H, 07FH, 07EH, 078H, 040H, 040H, 040H, 040H, 04CH, 077H, 04FH, 041H, 040H, 040H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 040H, 040H, 040H, 07FH, 07EH, 070H, 058H, 04CH
        BYTE    077H, 077H, 077H, 040H, 07EH, 07EH, 07EH, 040H, 0FFH, 0FFH, 0EAH, 0D5H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    03FH, 03FH, 03FH, 03FH, 03FH, 01EH, 00CH, 000H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0DEH, 0CCH, 0C0H
        BYTE    0FFH, 0E1H, 0E1H, 0E1H, 0E1H, 0E1H, 0FFH, 0C0H, 0FFH, 0C0H, 0E0H, 0C0H, 0C4H, 0C0H, 0E0H, 0C0H
        BYTE    0BFH, 0AAH, 0BFH, 080H, 080H, 080H, 080H, 080H, 0C8H, 0C8H, 0C8H, 0C8H, 0C8H, 0C8H, 0C8H, 0C8H
        BYTE    0C0H, 0FFH, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0C0H, 0FFH, 0C1H, 0C1H, 0C1H, 0C1H, 0C1H, 0C1H
        BYTE    0E0H, 0E0H, 0FFH, 0E0H, 0E0H, 0E0H, 0E0H, 0E0H, 0C1H, 0C1H, 0FFH, 0C1H, 0C1H, 0C1H, 0C1H, 0C1H
        BYTE    0E0H, 0E0H, 0E0H, 0E0H, 0FFH, 0FFH, 0C0H, 0C0H, 0C1H, 0C1H, 0C1H, 0C1H, 0FFH, 0FFH, 0C0H, 0C0H
        BYTE    080H, 0FFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 081H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH
        BYTE    0BFH, 0BFH, 0A0H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0FFH, 0FFH, 080H, 080H
        BYTE    080H, 080H, 084H, 080H, 080H, 080H, 0A0H, 080H, 03FH, 03FH, 024H, 03FH, 009H, 03FH, 024H, 000H
        BYTE    03FH, 03FH, 012H, 000H, 000H, 000H, 000H, 000H, 0C0H, 0C0H, 0FCH, 0FEH, 0FDH, 0FEH, 0FCH, 0FCH
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0D2H, 0EBH, 0F7H, 04CH, 05EH, 06DH, 077H, 06DH, 05EH, 04CH, 044H
        BYTE    000H, 000H, 00CH, 01EH, 01EH, 00CH, 000H, 000H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H
        BYTE    088H, 088H, 0BFH, 0BFH, 09EH, 0AAH, 0AAH, 0AAH, 0C0H, 0C0H, 0CFH, 0DFH, 0FFH, 0F7H, 0FFH, 0D0H
        BYTE    0C0H, 0C0H, 0FCH, 0FEH, 0FFH, 0FFH, 0FFH, 0C2H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        END

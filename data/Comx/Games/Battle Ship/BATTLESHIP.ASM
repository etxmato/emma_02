;=====================================================================
; BS.ASM - BATTLESHIP for the COMX-35 (1802 machine code, A18 syntax)
; Classic Battleship rules; all code, graphics and sound new.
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
GRP     EQU     09400H
GRC     EQU     09480H
SHP     EQU     09500H
SHC     EQU     09580H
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
SKILL   EQU     0AA1AH
SALVO   EQU     0AA1BH
WINP    EQU     0AA1CH
WINC    EQU     0AA1DH
SIDE    EQU     0AA1EH
SHIP    EQU     0AA1FH
CR      EQU     0AA20H
CC      EQU     0AA21H
ORI     EQU     0AA22H
OK      EQU     0AA23H
GR      EQU     0AA24H
GC      EQU     0AA25H
HITP    EQU     0AA26H
HITC    EQU     0AA2CH
AFLP    EQU     0AA32H
AFLC    EQU     0AA33H
SHOTS   EQU     0AA34H
NSHOT   EQU     0AA35H
NHIT    EQU     0AA37H
BLINK   EQU     0AA39H
BLON    EQU     0AA3AH
REVEAL  EQU     0AA3BH
TR      EQU     0AA3CH
TC      EQU     0AA3DH
LEN     EQU     0AA3EH
CNT     EQU     0AA3FH
AIX     EQU     0AA40H
DIRN    EQU     0AA41H
PICK    EQU     0AA42H
RES     EQU     0AA43H
SUNK    EQU     0AA44H
KEY     EQU     0AA45H
TRY     EQU     0AA46H
OCR     EQU     0AA47H
OCC     EQU     0AA48H
OORI    EQU     0AA49H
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
GIDX
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        SHL
        SHL
        ADD
        STR     R2
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        LDN     RA
        ADD
        SEP     R5
GADDR
        SEP     R4
        WORD    GIDX
        PLO     RC
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     GA1
        LDI     80H
GA1     STR     R2
        GLO     RC
        ADD
        PLO     RA
        LDI     HIGH GRP
        PHI     RA
        SEP     R5
CELLPOS
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        LDN     RA
        ADI     4
        PHI     RE
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     CP1
        LDI     21
CP1     ADI     4
        STR     R2
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        LDN     RA
        ADD
        PLO     RE
        SEP     R5
CELLCH
        SEP     R4
        WORD    GADDR
        GHI     RA
        ADI     1
        PHI     RB
        GLO     RA
        PLO     RB
        LDN     RA
        PLO     R8
        ANI     80H
        LBNZ    CC3
        GLO     R8
        ANI     7
        LBZ     CCW
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     CCS
        LDI     HIGH (REVEAL)
        PHI     RA
        LDI     LOW (REVEAL)
        PLO     RA
        LDN     RA
        LBZ     CCW
CCS     LDN     RB
        SEP     R5
CCW     LDI     1
        SEP     R5
CC3     GLO     R8
        ANI     7
        LBNZ    CC4
        LDI     136
        SEP     R5
CC4
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     CCF
        GLO     R8
        ANI     7
        PLO     R9
        GLO     R9
        ADI     LOW HITC
        PLO     RA
        LDI     HIGH HITC
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R9
        ADI     LOW LENS
        PLO     RA
        LDI     HIGH LENS
        ADCI    0
        PHI     RA
        LDN     RA
        SM
        LBNZ    CCF
        LDI     138
        SEP     R5
CCF     LDI     137
        SEP     R5
DRAWCELL
        SEP     R4
        WORD    CELLCH
        PLO     RF
        SEP     R4
        WORD    CELLPOS
        GLO     RF
        SEP     R1
        SEP     R5
DRAWGRID
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        LDI     0
        STR     RA
DG1
        SEP     R4
        WORD    ROOM
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        LDI     0
        STR     RA
DG2
        SEP     R4
        WORD    DRAWCELL
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     10
        LBNZ    DG2
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     10
        LBNZ    DG1
        SEP     R5
SHIPCELL
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        LDN     RA
        LBZ     SC1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
SC1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
FITS
        LDI     HIGH (OK)
        PHI     RA
        LDI     LOW (OK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
FT1
        SEP     R4
        WORD    SHIPCELL
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        LDN     RA
        SMI     10
        LBDF    FTX
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        LDN     RA
        SMI     10
        LBDF    FTX
        SEP     R4
        WORD    GADDR
        LDN     RA
        ANI     7
        LBNZ    FTX
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        LDN     RA
        SM
        LBNZ    FT1
        LDI     HIGH (OK)
        PHI     RA
        LDI     LOW (OK)
        PLO     RA
        LDI     1
        STR     RA
FTX     SEP     R5
PLACE
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
PL1
        SEP     R4
        WORD    SHIPCELL
        SEP     R4
        WORD    GADDR
        GHI     RA
        PHI     RB
        GLO     RA
        PLO     RB
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        STR     RB
        GHI     RB
        ADI     1
        PHI     RB
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        LDN     RA
        SHL
        SHL
        PLO     R9
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        LBZ     PL2
        ADI     1
        STR     R2
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        LDN     RA
        SM
        LBZ     PL3
        INC     R9
PL3     INC     R9
PL2
        GLO     R9
        ADI     LOW TILES
        PLO     RA
        LDI     HIGH TILES
        ADCI    0
        PHI     RA
        LDN     RA
        STR     RB
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        LDN     RA
        SM
        LBNZ    PL1
        SEP     R5
RND10
        SEP     R4
        WORD    RAND
        ANI     0FH
        SMI     10
        LBDF    RND10
        ADI     10
        SEP     R5
AUTOPL
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW LENS
        PLO     RA
        LDI     HIGH LENS
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        GLO     R7
        STR     RA
AU1
        SEP     R4
        WORD    RAND
        ANI     1
        PLO     R7
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RND10
        PLO     R7
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RND10
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    FITS
        LDI     HIGH (OK)
        PHI     RA
        LDI     LOW (OK)
        PLO     RA
        LDN     RA
        LBZ     AU1
        SEP     R4
        WORD    PLACE
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    AUTOPL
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
        WORD    ROOM
        IRX
        LDX
        STXD
        PHI     RE
        LDI     0
        PLO     RE
        LDI     HIGH (BLANK)
        PHI     RB
        LDI     LOW (BLANK)
        PLO     RB
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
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
FLEET
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDI     1
        STR     RA
FL1x
        SEP     R4
        WORD    ROOM
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        ADI     14
        PHI     RE
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     FL2
        LDI     21
FL2     ADI     1
        PLO     RE
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW NAMES
        PLO     RA
        LDI     HIGH NAMES
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        ADI     14
        PHI     RE
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     FL3
        LDI     21
FL3     ADI     12
        PLO     RE
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW LENS
        PLO     RA
        LDI     HIGH LENS
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     FL4
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW HITC
        PLO     RA
        LDI     HIGH HITC
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        LDN     RA
        SM
        LBZ     FLSUNK
        LDI     0
        LBR     FL5
FL4
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW HITP
        PLO     RA
        LDI     HIGH HITP
        ADCI    0
        PHI     RA
        LDN     RA
FL5
        PLO     R7
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        GLO     R7
        STR     RA
FL6
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        LBZ     FL7
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     143
        LBR     FL8
FL7     LDI     14
FL8     SEP     R1
        INC     RE
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    FL6
        LBR     FL9
FLSUNK
        LDI     HIGH (TSUNK)
        PHI     RB
        LDI     LOW (TSUNK)
        PLO     RB
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
FL9
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    FL1x
        SEP     R5
BOARD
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
        LDI     HIGH (10)
        PHI     RE
        LDI     LOW (10)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (516)
        PHI     RE
        LDI     LOW (516)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (537)
        PHI     RE
        LDI     LOW (537)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (772)
        PHI     RE
        LDI     LOW (772)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (793)
        PHI     RE
        LDI     LOW (793)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (1026)
        PHI     RE
        LDI     LOW (1026)
        PLO     RE
        LDI     193
        SEP     R1
        LDI     HIGH (1047)
        PHI     RE
        LDI     LOW (1047)
        PLO     RE
        LDI     193
        SEP     R1
        LDI     HIGH (1282)
        PHI     RE
        LDI     LOW (1282)
        PLO     RE
        LDI     194
        SEP     R1
        LDI     HIGH (1303)
        PHI     RE
        LDI     LOW (1303)
        PLO     RE
        LDI     194
        SEP     R1
        LDI     HIGH (1538)
        PHI     RE
        LDI     LOW (1538)
        PLO     RE
        LDI     195
        SEP     R1
        LDI     HIGH (1559)
        PHI     RE
        LDI     LOW (1559)
        PLO     RE
        LDI     195
        SEP     R1
        LDI     HIGH (1794)
        PHI     RE
        LDI     LOW (1794)
        PLO     RE
        LDI     196
        SEP     R1
        LDI     HIGH (1815)
        PHI     RE
        LDI     LOW (1815)
        PLO     RE
        LDI     196
        SEP     R1
        LDI     HIGH (2050)
        PHI     RE
        LDI     LOW (2050)
        PLO     RE
        LDI     197
        SEP     R1
        LDI     HIGH (2071)
        PHI     RE
        LDI     LOW (2071)
        PLO     RE
        LDI     197
        SEP     R1
        LDI     HIGH (2306)
        PHI     RE
        LDI     LOW (2306)
        PLO     RE
        LDI     198
        SEP     R1
        LDI     HIGH (2327)
        PHI     RE
        LDI     LOW (2327)
        PLO     RE
        LDI     198
        SEP     R1
        LDI     HIGH (2562)
        PHI     RE
        LDI     LOW (2562)
        PLO     RE
        LDI     199
        SEP     R1
        LDI     HIGH (2583)
        PHI     RE
        LDI     LOW (2583)
        PLO     RE
        LDI     199
        SEP     R1
        LDI     HIGH (2818)
        PHI     RE
        LDI     LOW (2818)
        PLO     RE
        LDI     200
        SEP     R1
        LDI     HIGH (2839)
        PHI     RE
        LDI     LOW (2839)
        PLO     RE
        LDI     200
        SEP     R1
        LDI     HIGH (3074)
        PHI     RE
        LDI     LOW (3074)
        PLO     RE
        LDI     201
        SEP     R1
        LDI     HIGH (3095)
        PHI     RE
        LDI     LOW (3095)
        PLO     RE
        LDI     201
        SEP     R1
        LDI     HIGH (3330)
        PHI     RE
        LDI     LOW (3330)
        PLO     RE
        LDI     202
        SEP     R1
        LDI     HIGH (3351)
        PHI     RE
        LDI     LOW (3351)
        PLO     RE
        LDI     202
        SEP     R1
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWGRID
        SEP     R4
        WORD    FLEET
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    DRAWGRID
        SEP     R4
        WORD    FLEET
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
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
        LDI     HIGH (SKILL)
        PHI     RA
        LDI     LOW (SKILL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (WINP)
        PHI     RA
        LDI     LOW (WINP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (WINC)
        PHI     RA
        LDI     LOW (WINC)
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
        WORD    CLRSCR
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (266)
        PHI     RE
        LDI     LOW (266)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (787)
        PHI     RE
        LDI     LOW (787)
        PLO     RE
        LDI     144
        SEP     R1
        LDI     HIGH (1039)
        PHI     RE
        LDI     LOW (1039)
        PLO     RE
        LDI     145
        SEP     R1
        LDI     HIGH (1043)
        PHI     RE
        LDI     LOW (1043)
        PLO     RE
        LDI     144
        SEP     R1
        LDI     HIGH (1047)
        PHI     RE
        LDI     LOW (1047)
        PLO     RE
        LDI     145
        SEP     R1
        LDI     HIGH (1292)
        PHI     RE
        LDI     LOW (1292)
        PLO     RE
        LDI     147
        SEP     R1
        LDI     HIGH (1293)
        PHI     RE
        LDI     LOW (1293)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1294)
        PHI     RE
        LDI     LOW (1294)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1295)
        PHI     RE
        LDI     LOW (1295)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1296)
        PHI     RE
        LDI     LOW (1296)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1297)
        PHI     RE
        LDI     LOW (1297)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1298)
        PHI     RE
        LDI     LOW (1298)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1299)
        PHI     RE
        LDI     LOW (1299)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1300)
        PHI     RE
        LDI     LOW (1300)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1301)
        PHI     RE
        LDI     LOW (1301)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1302)
        PHI     RE
        LDI     LOW (1302)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1303)
        PHI     RE
        LDI     LOW (1303)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1304)
        PHI     RE
        LDI     LOW (1304)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1305)
        PHI     RE
        LDI     LOW (1305)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1306)
        PHI     RE
        LDI     LOW (1306)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (1307)
        PHI     RE
        LDI     LOW (1307)
        PLO     RE
        LDI     148
        SEP     R1
        LDI     HIGH (1542)
        PHI     RE
        LDI     LOW (1542)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1543)
        PHI     RE
        LDI     LOW (1543)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1544)
        PHI     RE
        LDI     LOW (1544)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1545)
        PHI     RE
        LDI     LOW (1545)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1547)
        PHI     RE
        LDI     LOW (1547)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1548)
        PHI     RE
        LDI     LOW (1548)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1549)
        PHI     RE
        LDI     LOW (1549)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1550)
        PHI     RE
        LDI     LOW (1550)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1551)
        PHI     RE
        LDI     LOW (1551)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1552)
        PHI     RE
        LDI     LOW (1552)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1553)
        PHI     RE
        LDI     LOW (1553)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1554)
        PHI     RE
        LDI     LOW (1554)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1555)
        PHI     RE
        LDI     LOW (1555)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1556)
        PHI     RE
        LDI     LOW (1556)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1557)
        PHI     RE
        LDI     LOW (1557)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1558)
        PHI     RE
        LDI     LOW (1558)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1559)
        PHI     RE
        LDI     LOW (1559)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1560)
        PHI     RE
        LDI     LOW (1560)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1561)
        PHI     RE
        LDI     LOW (1561)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1562)
        PHI     RE
        LDI     LOW (1562)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1563)
        PHI     RE
        LDI     LOW (1563)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1564)
        PHI     RE
        LDI     LOW (1564)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1565)
        PHI     RE
        LDI     LOW (1565)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1566)
        PHI     RE
        LDI     LOW (1566)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1567)
        PHI     RE
        LDI     LOW (1567)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1568)
        PHI     RE
        LDI     LOW (1568)
        PLO     RE
        LDI     21
        SEP     R1
        LDI     HIGH (1569)
        PHI     RE
        LDI     LOW (1569)
        PLO     RE
        LDI     21
        SEP     R1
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
        LDI     HIGH (2563)
        PHI     RE
        LDI     LOW (2563)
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
        LDI     HIGH (3587)
        PHI     RE
        LDI     LOW (3587)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (4359)
        PHI     RE
        LDI     LOW (4359)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (4374)
        PHI     RE
        LDI     LOW (4374)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (5129)
        PHI     RE
        LDI     LOW (5129)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (5632)
        PHI     RE
        LDI     LOW (5632)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (WINP)
        PHI     RA
        LDI     LOW (WINP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TWODIG
        LDI     HIGH (4370)
        PHI     RE
        LDI     LOW (4370)
        PLO     RE
        SEP     R4
        WORD    PR2
        LDI     HIGH (WINC)
        PHI     RA
        LDI     LOW (WINC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TWODIG
        LDI     HIGH (4383)
        PHI     RE
        LDI     LOW (4383)
        PLO     RE
        SEP     R4
        WORD    PR2
        SEP     R4
        WORD    SHOWSK
        SEP     R4
        WORD    SHOWSND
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
        XRI     49
        LBZ     TT2
        GLO     R9
        XRI     50
        LBZ     TT3
        GLO     R9
        XRI     83
        LBZ     TT4
        GLO     R9
        XRI     77
        LBZ     TT5
        LBR     TT1
TT2
        LDI     HIGH (SALVO)
        PHI     RA
        LDI     LOW (SALVO)
        PLO     RA
        LDI     0
        STR     RA
        LBR     NEWGAME
TT3
        LDI     HIGH (SALVO)
        PHI     RA
        LDI     LOW (SALVO)
        PLO     RA
        LDI     1
        STR     RA
        LBR     NEWGAME
TT4
        LDI     HIGH (SKILL)
        PHI     RA
        LDI     LOW (SKILL)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SHOWSK
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2004H)
        PHI     RC
        LDI     LOW (2004H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
        LBR     TT1
TT5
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
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (3345)
        PHI     RE
        LDI     LOW (3345)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
SS1
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (3345)
        PHI     RE
        LDI     LOW (3345)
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
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        SEP     R5
GS1
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        SEP     R5
SHOWSK
        LDI     HIGH (SKILL)
        PHI     RA
        LDI     LOW (SKILL)
        PLO     RA
        LDN     RA
        LBZ     SK1
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (3089)
        PHI     RE
        LDI     LOW (3089)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
SK1
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (3089)
        PHI     RE
        LDI     LOW (3089)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
PR2     GHI     R8
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     R8
        ADI     0B0H
        SEP     R1
        SEP     R5
NEWGAME
        LDI     HIGH (GRP)
        PHI     RD
        LDI     LOW (GRP)
        PLO     RD
        LDI     HIGH (512)
        PHI     RE
        LDI     LOW (512)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (HITP)
        PHI     RD
        LDI     LOW (HITP)
        PLO     RD
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (AFLP)
        PHI     RA
        LDI     LOW (AFLP)
        PLO     RA
        LDI     5
        STR     RA
        LDI     HIGH (AFLC)
        PHI     RA
        LDI     LOW (AFLC)
        PLO     RA
        LDI     5
        STR     RA
        LDI     HIGH (NSHOT)
        PHI     RA
        LDI     LOW (NSHOT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NHIT)
        PHI     RA
        LDI     LOW (NHIT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (REVEAL)
        PHI     RA
        LDI     LOW (REVEAL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    AUTOPL
        SEP     R4
        WORD    BOARD
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (5888)
        PHI     RE
        LDI     LOW (5888)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        LDI     0
        STR     RA
PH1
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW LENS
        PLO     RA
        LDI     HIGH LENS
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CLAMP
        SEP     R4
        WORD    GHOSTON
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SUNK)
        PHI     RA
        LDI     LOW (SUNK)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (SUNK)
        PHI     RA
        LDI     LOW (SUNK)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW NAMES
        PLO     RA
        LDI     HIGH NAMES
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
PH2
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     PH2
        PLO     R9
        GLO     R9
        XRI     129
        LBZ     TITLE
        GLO     R9
        XRI     130
        LBZ     PHU
        GLO     R9
        XRI     133
        LBZ     PHD
        GLO     R9
        XRI     132
        LBZ     PHL
        GLO     R9
        XRI     131
        LBZ     PHR
        GLO     R9
        XRI     82
        LBZ     PHT
        GLO     R9
        XRI     65
        LBZ     PHA
        GLO     R9
        XRI     32
        LBZ     PHS
        GLO     R9
        XRI     95
        LBZ     PHS
        GLO     R9
        XRI     128
        LBZ     PHS
        GLO     R9
        XRI     77
        LBZ     PHM
        LBR     PH2
PHM
        SEP     R4
        WORD    GSND
        LBR     PH2
PHU
        SEP     R4
        WORD    GHOSTOFF
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        LBZ     PHX
        SMI     1
        STR     RA
        LBR     PHX
PHD
        SEP     R4
        WORD    GHOSTOFF
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     10
        LBNZ    PHX
        LDI     9
        STR     RA
        LBR     PHX
PHL
        SEP     R4
        WORD    GHOSTOFF
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        LBZ     PHX
        SMI     1
        STR     RA
        LBR     PHX
PHR
        SEP     R4
        WORD    GHOSTOFF
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     10
        LBNZ    PHX
        LDI     9
        STR     RA
        LBR     PHX
PHT
        SEP     R4
        WORD    GHOSTOFF
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
PHX
        SEP     R4
        WORD    CLAMP
        SEP     R4
        WORD    GHOSTON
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
        LDI     1
        SEP     R4
        WORD    SOUND
        LBR     PH2
PHS
        SEP     R4
        WORD    FITS
        LDI     HIGH (OK)
        PHI     RA
        LDI     LOW (OK)
        PLO     RA
        LDN     RA
        LBNZ    PHS1
        SEP     R4
        WORD    BUZZ
        LBR     PH2
PHS1
        SEP     R4
        WORD    PLACE
        SEP     R4
        WORD    GHOSTOFF
        SEP     R4
        WORD    FLEETS
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1804H)
        PHI     RC
        LDI     LOW (1804H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    PH1
        LBR     BATTLE
PHA
        SEP     R4
        WORD    GHOSTOFF
        SEP     R4
        WORD    AUTOPL
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWGRID
        SEP     R4
        WORD    FLEET
        LBR     BATTLE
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
        LDI     8
        SEP     R4
        WORD    SOUND
        SEP     R5
CLAMP
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        LDN     RA
        SDI     10
        STR     R2
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        LDN     RA
        LBNZ    CL2
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        SD
        LBDF    CLX
        LDN     R2
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
CL2
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        SD
        LBDF    CLX
        LDN     R2
        PLO     R7
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        GLO     R7
        STR     RA
CLX     SEP     R5
GHOSTON
        SEP     R4
        WORD    FITS
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OCR)
        PHI     RA
        LDI     LOW (OCR)
        PLO     RA
        GLO     R7
        STR     RA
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
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OORI)
        PHI     RA
        LDI     LOW (OORI)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
GO1
        SEP     R4
        WORD    SHIPCELL
        SEP     R4
        WORD    CELLPOS
        LDI     HIGH (OK)
        PHI     RA
        LDI     LOW (OK)
        PLO     RA
        LDN     RA
        LBZ     GO2
        LDI     140
        LBR     GO3
GO2     LDI     141
GO3     SEP     R1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        LDN     RA
        SM
        LBNZ    GO1
        SEP     R5
GHOSTOFF
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        STXD
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        STXD
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        LDN     RA
        STXD
        LDI     HIGH (OCR)
        PHI     RA
        LDI     LOW (OCR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (OCC)
        PHI     RA
        LDI     LOW (OCC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (OORI)
        PHI     RA
        LDI     LOW (OORI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
GF1
        SEP     R4
        WORD    SHIPCELL
        SEP     R4
        WORD    DRAWCELL
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (LEN)
        PHI     RA
        LDI     LOW (LEN)
        PLO     RA
        LDN     RA
        SM
        LBNZ    GF1
        IRX
        LDXA
        PLO     R7
        LDI     HIGH (ORI)
        PHI     RA
        LDI     LOW (ORI)
        PLO     RA
        GLO     R7
        STR     RA
        LDXA
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        LDX
        PLO     R7
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
BATTLE
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (5888)
        PHI     RE
        LDI     LOW (5888)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDI     4
        STR     RA
PTURN
        LDI     HIGH (SHOTS)
        PHI     RA
        LDI     LOW (SHOTS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SALVO)
        PHI     RA
        LDI     LOW (SALVO)
        PLO     RA
        LDN     RA
        LBZ     PT1
        LDI     HIGH (AFLP)
        PHI     RA
        LDI     LOW (AFLP)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SHOTS)
        PHI     RA
        LDI     LOW (SHOTS)
        PLO     RA
        GLO     R7
        STR     RA
PT1
        LDI     HIGH (SALVO)
        PHI     RA
        LDI     LOW (SALVO)
        PLO     RA
        LDN     RA
        LBZ     PT1A
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (SHOTS)
        PHI     RA
        LDI     LOW (SHOTS)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R4
        WORD    MCH
        LDI     21
        SEP     R4
        WORD    MSHOW
        LBR     PT1B
PT1A
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
PT1B
        LDI     HIGH (BLINK)
        PHI     RA
        LDI     LOW (BLINK)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
PT2
        SEP     R4
        WORD    FRAME
        LDI     HIGH (BLINK)
        PHI     RA
        LDI     LOW (BLINK)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PT3
        LDI     HIGH (BLINK)
        PHI     RA
        LDI     LOW (BLINK)
        PLO     RA
        LDI     12
        STR     RA
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    CURS
PT3
        SEP     R4
        WORD    GETKEY
        LBZ     PT2
        PLO     R9
        GLO     R9
        XRI     129
        LBZ     TITLE
        GLO     R9
        XRI     130
        LBZ     PTU
        GLO     R9
        XRI     133
        LBZ     PTD
        GLO     R9
        XRI     132
        LBZ     PTL
        GLO     R9
        XRI     131
        LBZ     PTR
        GLO     R9
        XRI     32
        LBZ     PTS
        GLO     R9
        XRI     95
        LBZ     PTS
        GLO     R9
        XRI     128
        LBZ     PTS
        GLO     R9
        XRI     77
        LBZ     PTM
        LBR     PT2
PTM
        SEP     R4
        WORD    GSND
        LBR     PT2
PTU
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CURS
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        LBZ     PTMV
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     PTMV
PTD
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CURS
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        XRI     9
        LBZ     PTMV
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     PTMV
PTL
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CURS
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        LBZ     PTMV
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     PTMV
PTR
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CURS
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        XRI     9
        LBZ     PTMV
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     PTMV
PTMV
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BLINK)
        PHI     RA
        LDI     LOW (BLINK)
        PLO     RA
        LDI     12
        STR     RA
        SEP     R4
        WORD    CURS
        LBR     PT2
PTS
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CURS
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    GADDR
        LDN     RA
        ANI     80H
        LBZ     PTS1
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
        SEP     R4
        WORD    BUZZ
        LBR     PT2
PTS1
        LDI     HIGH (NSHOT)
        PHI     RA
        LDI     LOW (NSHOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    SHOOT
        LDI     HIGH (RES)
        PHI     RA
        LDI     LOW (RES)
        PLO     RA
        LDN     RA
        LBZ     PTMISS
        LDI     HIGH (NHIT)
        PHI     RA
        LDI     LOW (NHIT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (RES)
        PHI     RA
        LDI     LOW (RES)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     PTSUNK
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LBR     PTNX
PTMISS
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LBR     PTNX
PTSUNK
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (SUNK)
        PHI     RA
        LDI     LOW (SUNK)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW NAMES
        PLO     RA
        LDI     HIGH NAMES
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (TX31)
        PHI     RB
        LDI     LOW (TX31)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (AFLC)
        PHI     RA
        LDI     LOW (AFLC)
        PLO     RA
        LDN     RA
        LBZ     WIN
PTNX     LDI     30
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SHOTS)
        PHI     RA
        LDI     LOW (SHOTS)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PT1
CTURN
        LDI     HIGH (SHOTS)
        PHI     RA
        LDI     LOW (SHOTS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SALVO)
        PHI     RA
        LDI     LOW (SALVO)
        PLO     RA
        LDN     RA
        LBZ     CT0
        LDI     HIGH (AFLC)
        PHI     RA
        LDI     LOW (AFLC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SHOTS)
        PHI     RA
        LDI     LOW (SHOTS)
        PLO     RA
        GLO     R7
        STR     RA
CT0
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX32)
        PHI     RB
        LDI     LOW (TX32)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
CT1     LDI     30
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    AIPICK
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    SHOOT
        LDI     HIGH (RES)
        PHI     RA
        LDI     LOW (RES)
        PLO     RA
        LDN     RA
        LBZ     CTMISS
        XRI     2
        LBZ     CTSUNK
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX33)
        PHI     RB
        LDI     LOW (TX33)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        LDN     RA
        ADI     0C1H
        SEP     R4
        WORD    MCH
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        ADI     1
        SEP     R4
        WORD    TWODIG
        GHI     R8
        LBZ     MC34
        ADI     0B0H
        SEP     R4
        WORD    MCH
MC34    GLO     R8
        ADI     0B0H
        SEP     R4
        WORD    MCH
        LDI     HIGH (TX35)
        PHI     RB
        LDI     LOW (TX35)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LBR     CTNX
CTMISS
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX36)
        PHI     RB
        LDI     LOW (TX36)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        LDN     RA
        ADI     0C1H
        SEP     R4
        WORD    MCH
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        ADI     1
        SEP     R4
        WORD    TWODIG
        GHI     R8
        LBZ     MC37
        ADI     0B0H
        SEP     R4
        WORD    MCH
MC37    GLO     R8
        ADI     0B0H
        SEP     R4
        WORD    MCH
        LDI     HIGH (TX38)
        PHI     RB
        LDI     LOW (TX38)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LBR     CTNX
CTSUNK
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX39)
        PHI     RB
        LDI     LOW (TX39)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (SUNK)
        PHI     RA
        LDI     LOW (SUNK)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW NAMES
        PLO     RA
        LDI     HIGH NAMES
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (TX40)
        PHI     RB
        LDI     LOW (TX40)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     22
        SEP     R4
        WORD    MSHOW
        LDI     HIGH (AFLP)
        PHI     RA
        LDI     LOW (AFLP)
        PLO     RA
        LDN     RA
        LBZ     LOSE
CTNX     LDI     45
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SHOTS)
        PHI     RA
        LDI     LOW (SHOTS)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    CT1
        LBR     PTURN
CURS
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDN     RA
        LBZ     CU1
        SEP     R4
        WORD    CELLPOS
        LDI     139
        SEP     R1
        SEP     R5
CU1
        SEP     R4
        WORD    DRAWCELL
        SEP     R5
SHOOT
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (0806H)
        PHI     RC
        LDI     LOW (0806H)
        PLO     RC
        LDI     18
        SEP     R4
        WORD    SOUND
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     8
        STR     RA
SH1
        SEP     R4
        WORD    CELLPOS
        LDI     139
        SEP     R1
        LDI     2
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    DRAWCELL
        LDI     2
        SEP     R4
        WORD    WAITF
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    SH1
        SEP     R4
        WORD    GADDR
        LDN     RA
        ORI     80H
        STR     RA
        ANI     7
        PLO     R7
        LDI     HIGH (SUNK)
        PHI     RA
        LDI     LOW (SUNK)
        PLO     RA
        GLO     R7
        STR     RA
        LBNZ    SH2
        LDI     HIGH (RES)
        PHI     RA
        LDI     LOW (RES)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWCELL
        LDI     HIGH (0A88H)
        PHI     RC
        LDI     LOW (0A88H)
        PLO     RC
        LDI     12
        SEP     R4
        WORD    NOISE
        SEP     R5
SH2
        LDI     HIGH (RES)
        PHI     RA
        LDI     LOW (RES)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     24
        SEP     R4
        WORD    NOISE
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     SH3
        LDI     HIGH (SUNK)
        PHI     RA
        LDI     LOW (SUNK)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW HITC
        PLO     RA
        LDI     HIGH HITC
        ADCI    0
        PHI     RA
        LBR     SH4
SH3
        LDI     HIGH (SUNK)
        PHI     RA
        LDI     LOW (SUNK)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW HITP
        PLO     RA
        LDI     HIGH HITP
        ADCI    0
        PHI     RA
SH4     LDN     RA
        ADI     1
        STR     RA
        STR     R2
        GLO     R9
        ADI     LOW LENS
        PLO     RA
        LDI     HIGH LENS
        ADCI    0
        PHI     RA
        LDN     RA
        SM
        LBZ     SH5
        SEP     R4
        WORD    DRAWCELL
        SEP     R4
        WORD    FLEETS
        SEP     R5
SH5
        LDI     HIGH (RES)
        PHI     RA
        LDI     LOW (RES)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDN     RA
        LBZ     SH6
        LDI     HIGH (AFLC)
        PHI     RA
        LDI     LOW (AFLC)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     SH7
SH6
        LDI     HIGH (AFLP)
        PHI     RA
        LDI     LOW (AFLP)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
SH7
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        LDN     RA
        STXD
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        LDN     RA
        STXD
        SEP     R4
        WORD    DRAWGRID
        IRX
        LDXA
        PLO     R7
        LDI     HIGH (GC)
        PHI     RA
        LDI     LOW (GC)
        PLO     RA
        GLO     R7
        STR     RA
        LDX
        PLO     R7
        LDI     HIGH (GR)
        PHI     RA
        LDI     LOW (GR)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    FLEETS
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
        LDI     5
        SEP     R4
        WORD    SOUND
        LDI     6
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
        LDI     5
        SEP     R4
        WORD    SOUND
        LDI     6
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
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     11
        SEP     R4
        WORD    WAITF
        SEP     R5
FLEETS
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        LDN     RA
        STXD
        SEP     R4
        WORD    FLEET
        IRX
        LDX
        PLO     R7
        LDI     HIGH (SHIP)
        PHI     RA
        LDI     LOW (SHIP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
UHIT    PLO     R9
        GLO     R9
        ADI     LOW GRP
        PLO     RA
        LDI     HIGH GRP
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R8
        ANI     80H
        LBZ     UHN
        GLO     R8
        ANI     7
        LBZ     UHN
        PLO     R9
        GLO     R9
        ADI     LOW HITP
        PLO     RA
        LDI     HIGH HITP
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R9
        ADI     LOW LENS
        PLO     RA
        LDI     HIGH LENS
        ADCI    0
        PHI     RA
        LDN     RA
        SM
        SEP     R5
UHN     LDI     0
        SEP     R5
UNKN    PLO     R9
        GLO     R9
        ADI     LOW GRP
        PLO     RA
        LDI     HIGH GRP
        ADCI    0
        PHI     RA
        LDN     RA
        ANI     80H
        XRI     80H
        SEP     R5
NBR     PLO     R8
        LDI     HIGH (AIX)
        PHI     RA
        LDI     LOW (AIX)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW DIV10
        PLO     RA
        LDI     HIGH DIV10
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R8
        GLO     R9
        ADI     LOW MOD10
        PLO     RA
        LDI     HIGH MOD10
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     RF
        GLO     R8
        LBNZ    NB1
        GHI     R8
        LBZ     NBX
        GLO     R9
        SMI     10
        SEP     R5
NB1     XRI     1
        LBNZ    NB2
        GHI     R8
        XRI     9
        LBZ     NBX
        GLO     R9
        ADI     10
        SEP     R5
NB2     XRI     3
        LBNZ    NB3
        GHI     RF
        LBZ     NBX
        GLO     R9
        SMI     1
        SEP     R5
NB3     GHI     RF
        XRI     9
        LBZ     NBX
        GLO     R9
        ADI     1
        SEP     R5
NBX     LDI     0FFH
        SEP     R5
AIPICK
        LDI     HIGH (SKILL)
        PHI     RA
        LDI     LOW (SKILL)
        PLO     RA
        LDN     RA
        LBZ     AIB
        LDI     HIGH (AIX)
        PHI     RA
        LDI     LOW (AIX)
        PLO     RA
        LDI     0
        STR     RA
AA1
        LDI     HIGH (AIX)
        PHI     RA
        LDI     LOW (AIX)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    UHIT
        LBZ     AA4
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDI     0
        STR     RA
AA2
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        XRI     1
        SEP     R4
        WORD    NBR
        XRI     0FFH
        LBZ     AA3
        XRI     0FFH
        SEP     R4
        WORD    UHIT
        LBZ     AA3
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NBR
        XRI     0FFH
        LBZ     AA3
        XRI     0FFH
        PLO     R7
        LDI     HIGH (PICK)
        PHI     RA
        LDI     LOW (PICK)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    UNKN
        LBNZ    AIGO
AA3
        LDI     HIGH (DIRN)
        PHI     RA
        LDI     LOW (DIRN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    AA2
AA4
        LDI     HIGH (AIX)
        PHI     RA
        LDI     LOW (AIX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     100
        LBNZ    AA1
AIB
        LDI     HIGH (AIX)
        PHI     RA
        LDI     LOW (AIX)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     3
        PLO     R7
        LDI     HIGH (TRY)
        PHI     RA
        LDI     LOW (TRY)
        PLO     RA
        GLO     R7
        STR     RA
AB1
        LDI     HIGH (AIX)
        PHI     RA
        LDI     LOW (AIX)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    UHIT
        LBZ     AB4
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     4
        STR     RA
AB2
        LDI     HIGH (TRY)
        PHI     RA
        LDI     LOW (TRY)
        PLO     RA
        LDN     RA
        ADI     1
        ANI     3
        STR     RA
        SEP     R4
        WORD    NBR
        XRI     0FFH
        LBZ     AB3
        XRI     0FFH
        PLO     R7
        LDI     HIGH (PICK)
        PHI     RA
        LDI     LOW (PICK)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    UNKN
        LBNZ    AIGO
AB3
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    AB2
AB4
        LDI     HIGH (AIX)
        PHI     RA
        LDI     LOW (AIX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     100
        LBNZ    AB1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
AC1
        SEP     R4
        WORD    RAND
        ANI     7FH
        SMI     100
        LBDF    AC1
        ADI     100
        PLO     R7
        LDI     HIGH (PICK)
        PHI     RA
        LDI     LOW (PICK)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    UNKN
        LBZ     AC1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     120
        LBDF    AIGO
        LDI     HIGH (SKILL)
        PHI     RA
        LDI     LOW (SKILL)
        PLO     RA
        LDN     RA
        LBZ     AIGO
        LDI     HIGH (PICK)
        PHI     RA
        LDI     LOW (PICK)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW DIV10
        PLO     RA
        LDI     HIGH DIV10
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (PICK)
        PHI     RA
        LDI     LOW (PICK)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW MOD10
        PLO     RA
        LDI     HIGH MOD10
        ADCI    0
        PHI     RA
        LDN     RA
        ADD
        ANI     1
        LBNZ    AC1
AIGO
        LDI     HIGH (PICK)
        PHI     RA
        LDI     LOW (PICK)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW DIV10
        PLO     RA
        LDI     HIGH DIV10
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (PICK)
        PHI     RA
        LDI     LOW (PICK)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW MOD10
        PLO     RA
        LDI     HIGH MOD10
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
MNUM    PLO     RF
        SMI     100
        LBNF    MN1
        PLO     RF
        LDI     0B1H
        SEP     R4
        WORD    MCH
MN1     GLO     RF
        SEP     R4
        WORD    TWODIG
        GHI     R8
        ADI     0B0H
        SEP     R4
        WORD    MCH
        GLO     R8
        ADI     0B0H
        SEP     R4
        WORD    MCH
        SEP     R5
WIN
        LDI     HIGH (WINP)
        PHI     RA
        LDI     LOW (WINP)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     40
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX41)
        PHI     RB
        LDI     LOW (TX41)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX42)
        PHI     RB
        LDI     LOW (TX42)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (NSHOT)
        PHI     RA
        LDI     LOW (NSHOT)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    MNUM
        LDI     HIGH (TX43)
        PHI     RB
        LDI     LOW (TX43)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (NHIT)
        PHI     RA
        LDI     LOW (NHIT)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    MNUM
        LDI     HIGH (TX44)
        PHI     RB
        LDI     LOW (TX44)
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
        LDI     HIGH (1006H)
        PHI     RC
        LDI     LOW (1006H)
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
        LDI     HIGH (0C06H)
        PHI     RC
        LDI     LOW (0C06H)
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
        LDI     HIGH (1006H)
        PHI     RC
        LDI     LOW (1006H)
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
        LDI     HIGH (0C06H)
        PHI     RC
        LDI     LOW (0C06H)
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
        LDI     HIGH (0A06H)
        PHI     RC
        LDI     LOW (0A06H)
        PLO     RC
        LDI     24
        SEP     R4
        WORD    SOUND
        LDI     26
        SEP     R4
        WORD    WAITF
        LBR     ENDKEY
LOSE
        LDI     HIGH (WINC)
        PHI     RA
        LDI     LOW (WINC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (REVEAL)
        PHI     RA
        LDI     LOW (REVEAL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SIDE)
        PHI     RA
        LDI     LOW (SIDE)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    DRAWGRID
        LDI     40
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX45)
        PHI     RB
        LDI     LOW (TX45)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     21
        SEP     R4
        WORD    MSHOW
        SEP     R4
        WORD    MCLR
        LDI     HIGH (TX46)
        PHI     RB
        LDI     LOW (TX46)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (NSHOT)
        PHI     RA
        LDI     LOW (NSHOT)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    MNUM
        LDI     HIGH (TX47)
        PHI     RB
        LDI     LOW (TX47)
        PLO     RB
        SEP     R4
        WORD    MADD
        LDI     HIGH (NHIT)
        PHI     RA
        LDI     LOW (NHIT)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    MNUM
        LDI     HIGH (TX48)
        PHI     RB
        LDI     LOW (TX48)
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
        LDI     14
        SEP     R4
        WORD    SOUND
        LDI     16
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2406H)
        PHI     RC
        LDI     LOW (2406H)
        PLO     RC
        LDI     14
        SEP     R4
        WORD    SOUND
        LDI     16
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
        LDI     14
        SEP     R4
        WORD    SOUND
        LDI     16
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (3006H)
        PHI     RC
        LDI     LOW (3006H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
        LDI     32
        SEP     R4
        WORD    WAITF
ENDKEY
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     ENDKEY
        LBR     TITLE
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
LENS    BYTE    000H, 005H, 004H, 003H, 003H, 002H
TILES   BYTE    002H, 004H, 003H, 000H, 005H, 007H, 006H, 000H
DIV10   BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 001H, 001H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 002H, 002H, 002H, 002H, 002H, 002H, 002H, 002H, 002H, 002H, 003H, 003H
        BYTE    003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 004H, 004H, 004H, 004H, 004H, 004H, 004H, 004H
        BYTE    004H, 004H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 006H, 006H, 006H, 006H
        BYTE    006H, 006H, 006H, 006H, 006H, 006H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 009H, 009H, 009H, 009H, 009H, 009H
        BYTE    009H, 009H, 009H, 009H
MOD10   BYTE    000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    006H, 007H, 008H, 009H, 000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 000H, 001H
        BYTE    002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H
        BYTE    008H, 009H, 000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 000H, 001H, 002H, 003H
        BYTE    004H, 005H, 006H, 007H, 008H, 009H, 000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H
        BYTE    000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    006H, 007H, 008H, 009H
NAMES   WORD    0
        WORD    SN1
        WORD    SN2
        WORD    SN3
        WORD    SN4
        WORD    SN5
SN1      TEXT    "CARRIER"
        BYTE    0
SN2      TEXT    "BATTLESHIP"
        BYTE    0
SN3      TEXT    "CRUISER"
        BYTE    0
SN4      TEXT    "SUBMARINE"
        BYTE    0
SN5      TEXT    "DESTROYER"
        BYTE    0
BLANK    TEXT    "                                        "
        BYTE    0
TSUNK    TEXT    "SUNK "
        BYTE    0
TX1      TEXT    "B A T T L E S H I P"
        BYTE    0
TX2      TEXT    "YOUR FLEET"
        BYTE    0
TX3      TEXT    "ENEMY WATERS"
        BYTE    0
TX4      TEXT    "1234567890"
        BYTE    0
TX5      TEXT    "1234567890"
        BYTE    0
TX6      TEXT    "B A T T L E S H I P"
        BYTE    0
TX7      TEXT    "1   CLASSIC   ONE SHOT A TURN"
        BYTE    0
TX8      TEXT    "2   SALVO     ONE SHOT PER SHIP LEFT"
        BYTE    0
TX9      TEXT    "S   SKILL"
        BYTE    0
TX10     TEXT    "M   SOUND"
        BYTE    0
TX11     TEXT    "ESC BACK TO BASIC"
        BYTE    0
TX12     TEXT    "WINS   YOU"
        BYTE    0
TX13     TEXT    "COMPUTER"
        BYTE    0
TX14     TEXT    "PRESS 1 OR 2 TO START"
        BYTE    0
TX15     TEXT    "SINK THEIR FLEET BEFORE THEY SINK YOURS"
        BYTE    0
TX16     TEXT    "ON "
        BYTE    0
TX17     TEXT    "OFF"
        BYTE    0
TX18     TEXT    "SOUND ON"
        BYTE    0
TX19     TEXT    "SOUND OFF"
        BYTE    0
TX20     TEXT    "HARD"
        BYTE    0
TX21     TEXT    "EASY"
        BYTE    0
TX22     TEXT    "ARROWS MOVE  R TURN  SPACE PLACE  A AUTO"
        BYTE    0
TX23     TEXT    "PLACE YOUR "
        BYTE    0
TX24     TEXT    "ARROWS AIM  SPACE FIRE  M SOUND ESC QUIT"
        BYTE    0
TX25     TEXT    "YOUR TURN - SHOTS LEFT "
        BYTE    0
TX26     TEXT    "YOUR TURN - TAKE AIM AND FIRE"
        BYTE    0
TX27     TEXT    "YOU HAVE ALREADY FIRED THERE"
        BYTE    0
TX28     TEXT    "A HIT!"
        BYTE    0
TX29     TEXT    "MISS."
        BYTE    0
TX30     TEXT    "YOU SANK THEIR "
        BYTE    0
TX31     TEXT    "!"
        BYTE    0
TX32     TEXT    "ENEMY TURN"
        BYTE    0
TX33     TEXT    "ENEMY FIRES AT "
        BYTE    0
TX35     TEXT    " - A HIT!"
        BYTE    0
TX36     TEXT    "ENEMY FIRES AT "
        BYTE    0
TX38     TEXT    " - MISS."
        BYTE    0
TX39     TEXT    "THEY SANK YOUR "
        BYTE    0
TX40     TEXT    "!"
        BYTE    0
TX41     TEXT    "VICTORY! THE ENEMY FLEET IS SUNK"
        BYTE    0
TX42     TEXT    "SHOTS "
        BYTE    0
TX43     TEXT    "   HITS "
        BYTE    0
TX44     TEXT    "   PRESS A KEY"
        BYTE    0
TX45     TEXT    "DEFEAT - YOUR FLEET IS SUNK"
        BYTE    0
TX46     TEXT    "SHOTS "
        BYTE    0
TX47     TEXT    "   HITS "
        BYTE    0
TX48     TEXT    "   PRESS A KEY"
        BYTE    0
MSGB    BYTE    0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
        BYTE    0,0,0,0,0,0,0,0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 060H, 040H, 04CH, 052H, 040H, 040H, 043H, 040H
        BYTE    060H, 040H, 087H, 0DFH, 0FFH, 0DFH, 0CFH, 040H, 060H, 088H, 0BFH, 0FFH, 0FFH, 0FFH, 0FFH, 040H
        BYTE    060H, 0A0H, 0BCH, 0FEH, 0FFH, 0FEH, 0FCH, 040H, 06CH, 0DEH, 0DEH, 092H, 0DEH, 0DEH, 0DEH, 0DEH
        BYTE    0FEH, 0DEH, 0DEH, 0DEH, 092H, 0DEH, 0DEH, 0DEH, 0DEH, 0DEH, 0DEH, 0DEH, 0DEH, 0DEH, 0CCH, 000H
        BYTE    000H, 0CCH, 0D2H, 0E1H, 0E1H, 0D2H, 0CCH, 000H, 0D2H, 0EDH, 0D2H, 088H, 09CH, 03EH, 03FH, 01EH
        BYTE    021H, 012H, 00CH, 07FH, 07FH, 00CH, 012H, 021H, 0BFH, 0A1H, 0A1H, 0A1H, 0A1H, 0A1H, 0A1H, 0BFH
        BYTE    080H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 080H, 000H, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 000H
        BYTE    0C0H, 0C0H, 0FEH, 0FEH, 0FEH, 0FEH, 0C0H, 0C0H, 000H, 000H, 03EH, 02AH, 014H, 03EH, 000H, 000H
        BYTE    0C8H, 0C8H, 0DCH, 0D4H, 0DCH, 0FEH, 0FFH, 0FFH, 000H, 000H, 000H, 0DFH, 0F8H, 0FFH, 0FFH, 0FFH
        BYTE    0FFH, 0FFH, 0DFH, 0CFH, 000H, 000H, 000H, 000H, 0FFH, 0DFH, 0CFH, 0C7H, 000H, 000H, 000H, 000H
        BYTE    0FFH, 0FEH, 0FCH, 0F8H, 000H, 000H, 000H, 000H, 04CH, 052H, 061H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0DFH, 0C0H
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

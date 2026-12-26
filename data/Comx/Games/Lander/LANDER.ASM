;=====================================================================
; LANDER.ASM - LANDER for the COMX-35 (1802 machine code, A18 syntax)
; An original landing game.  Start: CALL(@4500).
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
SHADOW  EQU     09000H
NEWMAP  EQU     09400H
NEWL    EQU     09800H
OLDL    EQU     09900H
HTAB    EQU     08000H
PADT    EQU     08028H
TOPPX   EQU     08050H
TOPCH   EQU     08078H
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
GOVER   EQU     0AA12H
SCORE   EQU     0AA13H
HISC    EQU     0AA19H
FRM     EQU     0AA1FH
LASTD   EQU     0AA21H
FCNT    EQU     0AA22H
FRESH   EQU     0AA23H
VCAP    EQU     0AA24H
DIRECT  EQU     0AA25H
TMPA    EQU     0AA26H
TMPB    EQU     0AA27H
TMPC    EQU     0AA28H
NN      EQU     0AA29H
ON      EQU     0AA2AH
SCD     EQU     0AA2BH
KEY     EQU     0AA2CH
SPH     EQU     0AA2DH
XH      EQU     0AA2EH
XL      EQU     0AA2FH
YH      EQU     0AA30H
YL      EQU     0AA31H
VX      EQU     0AA32H
VY      EQU     0AA34H
FUEL    EQU     0AA36H
THRM    EQU     0AA38H
THRS    EQU     0AA39H
STATE   EQU     0AA3AH
STT     EQU     0AA3BH
LIVES   EQU     0AA3CH
LEVEL   EQU     0AA3DH
GRAV    EQU     0AA3EH
LAY     EQU     0AA3FH
FLK     EQU     0AA40H
GPREV   EQU     0AA41H
FBAR    EQU     0AA42H
LOWF    EQU     0AA43H
TX      EQU     0AA44H
TY      EQU     0AA45H
TS      EQU     0AA46H
TI      EQU     0AA47H
TJ      EQU     0AA48H
PTS     EQU     0AA49H
PMUL    EQU     0AA4AH
EXTRA   EQU     0AA4BH
ANIM    EQU     0AA4CH
CNT     EQU     0AA4DH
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
        LDI     5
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
QP2     GHI     RD
        ADI     98H
        PHI     RC
        GLO     RD
        PLO     RC
        GLO     R7
        STR     RC
        LDI     HIGH DIRECT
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
SPUT    PLO     R7
        GHI     RE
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
        ADI     9CH
        PHI     RC
        GLO     RD
        PLO     RC
        GLO     R7
        STR     RC
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDN     RA
        SMI     80
        LBDF    SPX
        LDN     RA
        ADI     1
        STR     RA
        SMI     1
        PLO     RC
        SHL
        STR     R2
        GLO     RC
        ADD
        ADI     LOW NEWL
        PLO     RC
        LDI     HIGH NEWL
        PHI     RC
        GHI     RD
        STR     RC
        INC     RC
        GLO     RD
        STR     RC
        INC     RC
        GLO     R7
        STR     RC
SPX     SEP     R5
SYNC
        LDI     HIGH (ON)
        PHI     RA
        LDI     LOW (ON)
        PLO     RA
        LDN     RA
        LBZ     SY3
        PLO     R8
        LDI     HIGH (OLDL)
        PHI     RB
        LDI     LOW (OLDL)
        PLO     RB
SY1     LDA     RB
        PHI     RD
        LDA     RB
        PLO     RD
        INC     RB
        GHI     RD
        ADI     9CH
        PHI     RC
        GLO     RD
        PLO     RC
        LDN     RC
        LBNZ    SY2
        GHI     RD
        ADI     0A8H
        PHI     RC
        LDN     RC
        PLO     R7
        GHI     RD
        ADI     98H
        PHI     RC
        LDN     RC
        STR     R2
        GLO     R7
        XOR
        LBZ     SY2
        LDI     HIGH (QP2)
        PHI     R1
        LDI     LOW (QP2)
        PLO     R1
        SEP     R1
SY2
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD1
        LDN     RA
        LBZ     TKX1
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX1
TKD1    LDI     1
        STR     RA
TKX1
        DEC     R8
        GLO     R8
        LBNZ    SY1
SY3
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDN     RA
        LBZ     SY6
        PLO     R8
        LDI     HIGH (NEWL)
        PHI     RB
        LDI     LOW (NEWL)
        PLO     RB
SY4     LDA     RB
        PHI     RD
        LDA     RB
        PLO     RD
        INC     RB
        GHI     RD
        ADI     9CH
        PHI     RC
        GLO     RD
        PLO     RC
        LDN     RC
        LBZ     SY5
        PLO     R7
        LDI     0
        STR     RC
        GHI     RD
        ADI     98H
        PHI     RC
        LDN     RC
        STR     R2
        GLO     R7
        XOR
        LBZ     SY5
        LDI     HIGH (QP2)
        PHI     R1
        LDI     LOW (QP2)
        PLO     R1
        SEP     R1
SY5
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD2
        LDN     RA
        LBZ     TKX2
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX2
TKD2    LDI     1
        STR     RA
TKX2
        DEC     R8
        GLO     R8
        LBNZ    SY4
SY6
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ON)
        PHI     RA
        LDI     LOW (ON)
        PLO     RA
        GLO     R7
        STR     RA
        LBZ     SY8
        PLO     R8
        LDI     HIGH (NEWL)
        PHI     RB
        LDI     LOW (NEWL)
        PLO     RB
        LDI     HIGH (OLDL)
        PHI     RC
        LDI     LOW (OLDL)
        PLO     RC
SY7     LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        DEC     R8
        GLO     R8
        LBNZ    SY7
SY8
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
ADDSC   STR     R2
        LDN     RB
        ADD
        STR     RB
AS1     SMI     10
        LBNF    ASX
        STR     RB
        DEC     RB
        GLO     RB
        XRI     LOW (SCORE-1)
        LBZ     ASX
        LDN     RB
        ADI     1
        STR     RB
        LBR     AS1
ASX
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
ICONS   GLO     R8
        LBZ     IC2
        DEC     R8
        GLO     R9
        LBR     IC3
IC2     LDI     20H
IC3     SEP     R1
        INC     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    ICONS
        SEP     R5
PRQB    LDA     RB
        LBZ     PRQX2
        STR     R2
        LDI     1
        PHI     R7
        GLO     R8
        OR
        SEP     R1
        INC     RE
        LBR     PRQB
PRQX2   SEP     R5
MSGCLR
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        SEP     R5
SCORED
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDN     RA
        LBZ     SDX
        LDI     0
        STR     RA
        LDI     HIGH (SCORE)
        PHI     RB
        LDI     LOW (SCORE)
        PLO     RB
        LDI     HIGH (0)
        PHI     RE
        LDI     LOW (0)
        PLO     RE
SD1     LDA     RB
        ADI     0B0H
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        GLO     RE
        XRI     6
        LBNZ    SD1
SDX     SEP     R5
LIVESD
        LDI     HIGH (8)
        PHI     RE
        LDI     LOW (8)
        PLO     RE
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     3
        PHI     R8
LV1     GLO     R8
        LBZ     LV2
        DEC     R8
        LDI     224
        LBR     LV3
LV2     LDI     20H
LV3     STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    LV1
        SEP     R5
FUELN
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        LDI     HIGH (FUEL+1)
        PHI     RA
        LDI     LOW (FUEL+1)
        PLO     RA
        LDN     RA
        SHL
        GLO     R9
        ADCI    0
        PLO     R9
        SMI     21
        LBNF    FN1
        LDI     20
        PLO     R9
FN1     GLO     R9
        SEP     R5
FUELD
        SEP     R4
        WORD    FUELN
        PLO     R7
        LDI     HIGH (FBAR)
        PHI     RA
        LDI     LOW (FBAR)
        PLO     RA
        GLO     R7
        STR     RA
        PLO     R8
        LDI     HIGH (17)
        PHI     RE
        LDI     LOW (17)
        PLO     RE
FD1     GLO     R8
        LBZ     FD2
        DEC     R8
        LDI     222
        LBR     FD3
FD2     LDI     95
FD3     STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        GLO     RE
        XRI     37
        LBNZ    FD1
        SEP     R5
FUELU
        SEP     R4
        WORD    FUELN
        STR     R2
        LDI     HIGH (FBAR)
        PHI     RA
        LDI     LOW (FBAR)
        PLO     RA
        LDN     RA
        SM
        LBZ     FUX
        LBNF    FUX
        LDN     R2
        STR     RA
        ADI     17
        PLO     RE
        LDI     0
        PHI     RE
        LDI     1
        PHI     R7
        LDI     95
        SEP     R1
FUX     SEP     R5
GAUGED
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R9
        ANI     80H
        LBZ     GA1
        LDI     0
        LBR     GA3
GA1     GLO     R9
        SHL
        PLO     R9
        LDI     HIGH (VY+1)
        PHI     RA
        LDI     LOW (VY+1)
        PLO     RA
        LDN     RA
        SHL
        GLO     R9
        ADCI    0
        SMI     9
        LBNF    GA2
        LDI     8
        LBR     GA3
GA2     ADI     9
GA3     PLO     R9
        LDI     HIGH (GPREV)
        PHI     RA
        LDI     LOW (GPREV)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R9
        XOR
        LBZ     GAX
        LDI     HIGH (GPREV)
        PHI     RA
        LDI     LOW (GPREV)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     38
        PLO     RE
        LDI     1
        PHI     R7
        LDI     20H
        SEP     R1
        GLO     R9
        PLO     R7
        LDI     HIGH (GPREV)
        PHI     RA
        LDI     LOW (GPREV)
        PLO     RA
        GLO     R7
        STR     RA
        ADI     2
        PHI     RE
        LDI     38
        PLO     RE
        LDI     1
        PHI     R7
        LDI     221
        SEP     R1
GAX     SEP     R5
HUD
        SEP     R4
        WORD    SCORED
        SEP     R4
        WORD    LIVESD
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    FUELD
        LDI     HIGH (551)
        PHI     RE
        LDI     LOW (551)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     31
        SEP     R1
        LDI     HIGH (807)
        PHI     RE
        LDI     LOW (807)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     31
        SEP     R1
        LDI     HIGH (1063)
        PHI     RE
        LDI     LOW (1063)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     219
        SEP     R1
        LDI     HIGH (1319)
        PHI     RE
        LDI     LOW (1319)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     219
        SEP     R1
        LDI     HIGH (1575)
        PHI     RE
        LDI     LOW (1575)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     220
        SEP     R1
        LDI     HIGH (1831)
        PHI     RE
        LDI     LOW (1831)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     220
        SEP     R1
        LDI     HIGH (2087)
        PHI     RE
        LDI     LOW (2087)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     220
        SEP     R1
        LDI     HIGH (2343)
        PHI     RE
        LDI     LOW (2343)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     220
        SEP     R1
        LDI     HIGH (2599)
        PHI     RE
        LDI     LOW (2599)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     220
        SEP     R1
        LDI     HIGH (GPREV)
        PHI     RA
        LDI     LOW (GPREV)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
DRAWLV
        LDI     HIGH (LAY)
        PHI     RA
        LDI     LOW (LAY)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW LAYTAB
        PLO     RA
        LDI     HIGH LAYTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RC
        LDN     RA
        PLO     RC
        GLO     RC
        STXD
        GHI     RC
        STXD
        LDI     HIGH (HTAB)
        PHI     RD
        LDI     LOW (HTAB)
        PLO     RD
        LDI     HIGH (160)
        PHI     RE
        LDI     LOW (160)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        IRX
        LDXA
        PHI     RB
        LDX
        PLO     RB
        GLO     RB
        ADI     160
        PLO     RB
        GHI     RB
        ADCI    0
        PHI     RB
        LDI     0
        PLO     R8
DL1     GLO     R8
        ADI     LOW HTAB
        PLO     RA
        LDI     HIGH HTAB
        PHI     RA
        LDN     RA
        PHI     R8
        GLO     R8
        ADI     LOW TOPCH
        PLO     RA
        LDN     RA
        PLO     R9
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        GLO     R9
        SEP     R1
DL2     GHI     RE
        ADI     1
        PHI     RE
        SMI     24
        LBDF    DL3
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        LDI     151
        SEP     R1
        LBR     DL2
DL3     INC     R8
        GLO     R8
        XRI     40
        LBNZ    DL1
DL4     LDA     RB
        XRI     0FFH
        LBZ     DL5
        XRI     0FFH
        PHI     RE
        LDA     RB
        PLO     RE
        LDI     1
        PHI     R7
        LDA     RB
        SEP     R1
        LBR     DL4
DL5     SEP     R5
SPAWN
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDI     3
        STR     RA
        INC     RA
        LDI     128
        STR     RA
        LDI     HIGH (YH)
        PHI     RA
        LDI     LOW (YH)
        PLO     RA
        LDI     14
        STR     RA
        INC     RA
        LDI     0
        STR     RA
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDI     20
        STR     RA
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDI     0
        STR     RA
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (THRM)
        PHI     RA
        LDI     LOW (THRM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LOWF)
        PHI     RA
        LDI     LOW (LOWF)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
FLY
        LDI     HIGH (THRM)
        PHI     RA
        LDI     LOW (THRM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDI     0
        STR     RA
        B2      FI1
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
        LBR     FI5
FI1
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FUEL+1)
        PHI     RA
        LDI     LOW (FUEL+1)
        PLO     RA
        LDN     RA
        OR
        LBZ     FI5
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDN     RA
        LBNZ    FI2
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_UP
        LBZ     FI2
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_LEFT
        LBZ     FI3
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_RIGHT
        LBZ     FI4
        LBR     FI5
FI2
        LDI     HIGH (THRM)
        PHI     RA
        LDI     LOW (THRM)
        PLO     RA
        LDI     1
        STR     RA
        LBR     FI5
FI3
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDI     1
        STR     RA
        LBR     FI5
FI4
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDI     2
        STR     RA
FI5
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDN     RA
        LBNZ    FI5A
        LDI     HIGH (GRAV)
        PHI     RA
        LDI     LOW (GRAV)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (VY+1)
        PHI     RC
        LDI     LOW (VY+1)
        PLO     RC
        LDN     RC
        ADD
        STR     RC
        DEC     RC
        LDN     RC
        ADCI    0
        STR     RC
FI5A
        LDI     HIGH (THRM)
        PHI     RA
        LDI     LOW (THRM)
        PLO     RA
        LDN     RA
        LBZ     FI6
        LDI     HIGH (VY+1)
        PHI     RC
        LDI     LOW (VY+1)
        PLO     RC
        LDN     RC
        ADI     248
        STR     RC
        DEC     RC
        LDN     RC
        ADCI    255
        STR     RC
        LDI     HIGH (FUEL+1)
        PHI     RC
        LDI     LOW (FUEL+1)
        PLO     RC
        LDN     RC
        ADI     255
        STR     RC
        DEC     RC
        LDN     RC
        ADCI    255
        STR     RC
        LDI     HIGH (0388H)
        PHI     RC
        LDI     LOW (0388H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    NOISE
FI6
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDN     RA
        LBNZ    FI6D
        LDI     HIGH (FLK)
        PHI     RA
        LDI     LOW (FLK)
        PLO     RA
        LDN     RA
        LBZ     FI8
        LDI     HIGH (VX+1)
        PHI     RA
        LDI     LOW (VX+1)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDN     RA
        LBZ     FI6P
        GLO     R9
        ADI     2
        PLO     R9
        LDI     0FFH
        ADCI    0
        STR     RA
        INC     RA
        GLO     R9
        STR     RA
        LBR     FI8
FI6P    GLO     R9
        LBZ     FI8
        SMI     2
        LBDF    FI6Q
        LDI     0
FI6Q
        PLO     R7
        LDI     HIGH (VX+1)
        PHI     RA
        LDI     LOW (VX+1)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     FI8
FI6D
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    FI7
        LDI     HIGH (VX+1)
        PHI     RC
        LDI     LOW (VX+1)
        PLO     RC
        LDN     RC
        ADI     254
        STR     RC
        DEC     RC
        LDN     RC
        ADCI    255
        STR     RC
        LBR     FI7A
FI7
        LDI     HIGH (VX+1)
        PHI     RC
        LDI     LOW (VX+1)
        PLO     RC
        LDN     RC
        ADI     2
        STR     RC
        DEC     RC
        LDN     RC
        ADCI    0
        STR     RC
FI7A
        LDI     HIGH (0788H)
        PHI     RC
        LDI     LOW (0788H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    NOISE
        LDI     HIGH (FLK)
        PHI     RA
        LDI     LOW (FLK)
        PLO     RA
        LDN     RA
        LBZ     FI8
        LDI     HIGH (FUEL+1)
        PHI     RC
        LDI     LOW (FUEL+1)
        PLO     RC
        LDN     RC
        ADI     255
        STR     RC
        DEC     RC
        LDN     RC
        ADCI    255
        STR     RC
FI8
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        ANI     80H
        LBZ     FI9
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDI     0
        STR     RA
FI9
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        LBNZ    FI10
        LDI     HIGH (FUEL+1)
        PHI     RA
        LDI     LOW (FUEL+1)
        PLO     RA
        LDN     RA
        SMI     200
        LBDF    FI10
        LDI     HIGH (LOWF)
        PHI     RA
        LDI     LOW (LOWF)
        PLO     RA
        LDN     RA
        LBNZ    FI10
        LDI     HIGH (LOWF)
        PHI     RA
        LDI     LOW (LOWF)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2028H)
        PHI     RC
        LDI     LOW (2028H)
        PLO     RC
        LDI     25
        SEP     R4
        WORD    SOUND
FI10
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FUEL+1)
        PHI     RA
        LDI     LOW (FUEL+1)
        PLO     RA
        LDN     RA
        OR
        LBNZ    FI11
        LDI     HIGH (LOWF)
        PHI     RA
        LDI     LOW (LOWF)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     FI11
        LDI     HIGH (LOWF)
        PHI     RA
        LDI     LOW (LOWF)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (3028H)
        PHI     RC
        LDI     LOW (3028H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
FI11
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    FI12
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    FI13
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDI     2
        STR     RA
        INC     RA
        LDI     0
        STR     RA
        LBR     FI13
FI12
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDN     RA
        SMI     0FEH
        LBDF    FI13
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDI     254
        STR     RA
        INC     RA
        LDI     0
        STR     RA
FI13
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    FI14
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDN     RA
        LBNZ    FI13A
        LDI     HIGH (VX+1)
        PHI     RA
        LDI     LOW (VX+1)
        PLO     RA
        LDN     RA
        SMI     33
        LBNF    FI15
FI13A
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDI     32
        STR     RA
        LBR     FI15
FI14
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    FI14A
        LDI     HIGH (VX+1)
        PHI     RA
        LDI     LOW (VX+1)
        PLO     RA
        LDN     RA
        SMI     224
        LBDF    FI15
FI14A
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDI     255
        STR     RA
        INC     RA
        LDI     224
        STR     RA
FI15
        LDI     HIGH (VX+1)
        PHI     RA
        LDI     LOW (VX+1)
        PLO     RA
        LDI     HIGH (XH+1)
        PHI     RC
        LDI     LOW (XH+1)
        PLO     RC
        LDN     RA
        STR     R2
        LDN     RC
        ADD
        STR     RC
        DEC     RA
        DEC     RC
        LDN     RA
        STR     R2
        LDN     RC
        ADC
        STR     RC
        LDI     HIGH (VY+1)
        PHI     RA
        LDI     LOW (VY+1)
        PLO     RA
        LDI     HIGH (YH+1)
        PHI     RC
        LDI     LOW (YH+1)
        PLO     RC
        LDN     RA
        STR     R2
        LDN     RC
        ADD
        STR     RC
        DEC     RA
        DEC     RC
        LDN     RA
        STR     R2
        LDN     RC
        ADC
        STR     RC
        LDI     HIGH (YH)
        PHI     RA
        LDI     LOW (YH)
        PLO     RA
        LDN     RA
        SMI     8
        LBNF    OUTSKY
        LDI     HIGH (YH)
        PHI     RA
        LDI     LOW (YH)
        PLO     RA
        LDN     RA
        SMI     200
        LBDF    OUTSKY
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDN     RA
        SMI     39
        LBDF    OUTSKY
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDN     RA
        ADI     LOW TOPPX
        PLO     RA
        LDI     HIGH TOPPX
        PHI     RA
        LDN     RA
        PLO     R9
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDN     RA
        ADI     LOW TOPPX+1
        PLO     RA
        LDI     HIGH TOPPX
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R9
        SM
        LBNF    FI16
        LDN     R2
        PLO     R9
FI16
        LDI     HIGH (YH)
        PHI     RA
        LDI     LOW (YH)
        PLO     RA
        LDN     RA
        ADI     12
        STR     R2
        GLO     R9
        SD
        LBNF    FIX
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDN     RA
        ADI     LOW PADT
        PLO     RA
        LDI     HIGH PADT
        PHI     RA
        LDN     RA
        LBZ     CRASH
        PLO     R8
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDN     RA
        ADI     LOW PADT+1
        PLO     RA
        LDI     HIGH PADT
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R8
        XOR
        LBNZ    CRASH
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDN     RA
        LBNZ    CRASH
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDN     RA
        LBZ     FI17
        XRI     0FFH
        LBNZ    CRASH
        LDI     HIGH (VX+1)
        PHI     RA
        LDI     LOW (VX+1)
        PLO     RA
        LDN     RA
        SMI     240
        LBNF    CRASH
        LBR     LANDED
FI17
        LDI     HIGH (VX+1)
        PHI     RA
        LDI     LOW (VX+1)
        PLO     RA
        LDN     RA
        SMI     16
        LBDF    CRASH
        LBR     LANDED
FIX     SEP     R5
OUTSKY
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (STT)
        PHI     RA
        LDI     LOW (STT)
        PLO     RA
        LDI     50
        STR     RA
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (6028H)
        PHI     RC
        LDI     LOW (6028H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
        SEP     R5
CRASH
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (STT)
        PHI     RA
        LDI     LOW (STT)
        PLO     RA
        LDI     50
        STR     RA
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    NOISE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (3028H)
        PHI     RC
        LDI     LOW (3028H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
        SEP     R5
LANDED
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDN     RA
        ADI     LOW TOPPX
        PLO     RA
        LDI     HIGH TOPPX
        PHI     RA
        LDN     RA
        SMI     12
        PLO     R7
        LDI     HIGH (YH)
        PHI     RA
        LDI     LOW (YH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (YL)
        PHI     RA
        LDI     LOW (YL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (STT)
        PHI     RA
        LDI     LOW (STT)
        PLO     RA
        LDI     90
        STR     RA
        LDI     HIGH (VY+1)
        PHI     RA
        LDI     LOW (VY+1)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SHR
        SHR
        SHR
        SDI     8
        PLO     R7
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDN     RA
        ADI     LOW PADT
        PLO     RA
        LDI     HIGH PADT
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PMUL)
        PHI     RA
        LDI     LOW (PMUL)
        PLO     RA
        GLO     R7
        STR     RA
LD1
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (PMUL)
        PHI     RA
        LDI     LOW (PMUL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    LD1
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        LDN     RA
        XRI     8
        LBNZ    LD2
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LBR     LD3
LD2
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
LD3
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (1434H)
        PHI     RC
        LDI     LOW (1434H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
        SEP     R5
DRAW
        LDI     HIGH (XH)
        PHI     RA
        LDI     LOW (XH)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (YH)
        PHI     RA
        LDI     LOW (YH)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     DRB
        XRI     1
        LBZ     DRX
        LDI     HIGH (YH)
        PHI     RA
        LDI     LOW (YH)
        PLO     RA
        LDN     RA
        ANI     4
        LBNZ    DR4
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     129
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     130
        SEP     R4
        WORD    SPUT
        LDI     HIGH (THRM)
        PHI     RA
        LDI     LOW (THRM)
        PLO     RA
        LDN     RA
        LBZ     DR1
        LDI     HIGH (FLK)
        PHI     RA
        LDI     LOW (FLK)
        PLO     RA
        LDN     RA
        LBNZ    DR0A
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     137
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     138
        SEP     R4
        WORD    SPUT
        LBR     DR2
DR0A
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     139
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     140
        SEP     R4
        WORD    SPUT
        LBR     DR2
DR1
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     131
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     132
        SEP     R4
        WORD    SPUT
DR2
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDI     0
        STR     RA
        LBR     DR6
DR4
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     133
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     134
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     135
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     136
        SEP     R4
        WORD    SPUT
        LDI     HIGH (THRM)
        PHI     RA
        LDI     LOW (THRM)
        PLO     RA
        LDN     RA
        LBZ     DR5
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SMI     22
        LBDF    DR5
        LDI     HIGH (FLK)
        PHI     RA
        LDI     LOW (FLK)
        PLO     RA
        LDN     RA
        LBNZ    DR4A
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     141
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     142
        SEP     R4
        WORD    SPUT
        LBR     DR5
DR4A
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     143
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     144
        SEP     R4
        WORD    SPUT
DR5
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDI     1
        STR     RA
DR6
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDN     RA
        LBZ     DRX
        XRI     2
        LBNZ    DR7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        LBZ     DRX
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     255
        PLO     RE
        GHI     RE
        PLO     R7
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     RE
        ADD
        PHI     RE
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        LBNZ    DR6A
        LDI     145
        LBR     DR6B
DR6A    LDI     146
DR6B
        SEP     R4
        WORD    SPUT
        LBR     DRX
DR7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        SMI     38
        LBDF    DRX
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     2
        PLO     RE
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     RE
        ADD
        PHI     RE
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        LBNZ    DR7A
        LDI     147
        LBR     DR7B
DR7A    LDI     148
DR7B
        SEP     R4
        WORD    SPUT
        LBR     DRX
DRB
        LDI     HIGH (STT)
        PHI     RA
        LDI     LOW (STT)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     DRB1
        LDI     149
        LBR     DRB2
DRB1    LDI     150
DRB2
        PLO     R7
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    SPUT
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    SPUT
DRX
        SEP     R4
        WORD    SYNC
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
        LDI     HIGH (HISC)
        PHI     RD
        LDI     LOW (HISC)
        PLO     RD
        LDI     HIGH (6)
        PHI     RE
        LDI     LOW (6)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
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
        LDI     40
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
        LDI     HIGH (NEWMAP)
        PHI     RD
        LDI     LOW (NEWMAP)
        PLO     RD
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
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
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ON)
        PHI     RA
        LDI     LOW (ON)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CLRSCR
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (529)
        PHI     RE
        LDI     LOW (529)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (1030)
        PHI     RE
        LDI     LOW (1030)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (1286)
        PHI     RE
        LDI     LOW (1286)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (2054)
        PHI     RE
        LDI     LOW (2054)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (2310)
        PHI     RE
        LDI     LOW (2310)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (2566)
        PHI     RE
        LDI     LOW (2566)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (2822)
        PHI     RE
        LDI     LOW (2822)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (3331)
        PHI     RE
        LDI     LOW (3331)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (3587)
        PHI     RE
        LDI     LOW (3587)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (3843)
        PHI     RE
        LDI     LOW (3843)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (4099)
        PHI     RE
        LDI     LOW (4099)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (4355)
        PHI     RE
        LDI     LOW (4355)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (5131)
        PHI     RE
        LDI     LOW (5131)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (5645)
        PHI     RE
        LDI     LOW (5645)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (263)
        PHI     RE
        LDI     LOW (263)
        PLO     RE
        LDI     129
        SEP     R1
        LDI     HIGH (287)
        PHI     RE
        LDI     LOW (287)
        PLO     RE
        LDI     133
        SEP     R1
        LDI     HIGH (264)
        PHI     RE
        LDI     LOW (264)
        PLO     RE
        LDI     130
        SEP     R1
        LDI     HIGH (288)
        PHI     RE
        LDI     LOW (288)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (519)
        PHI     RE
        LDI     LOW (519)
        PLO     RE
        LDI     131
        SEP     R1
        LDI     HIGH (543)
        PHI     RE
        LDI     LOW (543)
        PLO     RE
        LDI     135
        SEP     R1
        LDI     HIGH (520)
        PHI     RE
        LDI     LOW (520)
        PLO     RE
        LDI     132
        SEP     R1
        LDI     HIGH (544)
        PHI     RE
        LDI     LOW (544)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (5650)
        PHI     RE
        LDI     LOW (5650)
        PLO     RE
TI1     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     24
        LBNZ    TI1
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
        WORD    WAITVB
        SEP     R4
        WORD    VBDRAW
        SEP     R4
        WORD    SNDTICK
        SEP     R4
        WORD    RAND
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
        ANI     0DFH
        XRI     'M'
        LBNZ    TW1
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        LBR     TW1
NEWGAME
        LDI     HIGH (SCORE)
        PHI     RD
        LDI     LOW (SCORE)
        PLO     RD
        LDI     HIGH (6)
        PHI     RE
        LDI     LOW (6)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LAY)
        PHI     RA
        LDI     LOW (LAY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
NEWLV
        SEP     R4
        WORD    SILENCE
        SEP     R4
        WORD    VIDOFF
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
        LDI     HIGH (BGBUF)
        PHI     RD
        LDI     LOW (BGBUF)
        PLO     RD
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
        LDI     20H
        SEP     R4
        WORD    FILL
        LDI     HIGH (SHADOW)
        PHI     RD
        LDI     LOW (SHADOW)
        PLO     RD
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
        LDI     20H
        SEP     R4
        WORD    FILL
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDI     10
        STR     RA
        INC     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    DRAWLV
        SEP     R4
        WORD    HUD
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHR
        ADI     3
        SMI     7
        LBNF    NL1
        LDI     0
NL1     ADI     7
        PLO     R7
        LDI     HIGH (GRAV)
        PHI     RA
        LDI     LOW (GRAV)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    SPAWN
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (STT)
        PHI     RA
        LDI     LOW (STT)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ON)
        PHI     RA
        LDI     LOW (ON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NN)
        PHI     RA
        LDI     LOW (NN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
MAIN
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDI     0
        STR     RA
MAINW
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD3
        LDN     RA
        LBZ     TKX3
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX3
TKD3    LDI     1
        STR     RA
TKX3
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDN     RA
        XOR
        LBZ     MAINW
        SEP     R4
        WORD    VBDRAW
        SEP     R4
        WORD    SNDTICK
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD4
        LDN     RA
        LBZ     TKX4
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX4
TKD4    LDI     1
        STR     RA
TKX4
        SEP     R4
        WORD    GETKEY
        LBZ     MN1
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        XRI     20H
        LBZ     MK2
        GLO     R9
        XRI     5FH
        LBNZ    MK3
MK2
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     1
        STR     RA
        LBR     MN1
MK3     GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    MK4
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        LBR     MN1
MK4
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
MN1
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    MAINW
        STR     RA
        SMI     2
        LBNF    MN1C
        LDI     1
        STR     RA
MN1C
        LDI     HIGH (FLK)
        PHI     RA
        LDI     LOW (FLK)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    MN2
        SEP     R4
        WORD    FLY
        SEP     R4
        WORD    GAUGED
        SEP     R4
        WORD    FUELU
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    MN2
        SEP     R4
        WORD    DRAW
        LBR     MAINW
MN2
        LDI     HIGH (THRM)
        PHI     RA
        LDI     LOW (THRM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (THRS)
        PHI     RA
        LDI     LOW (THRS)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAW
        SEP     R4
        WORD    SCORED
        LDI     HIGH (STT)
        PHI     RA
        LDI     LOW (STT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MAINW
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        XRI     4
        LBNZ    MN3
        SEP     R4
        WORD    MSGCLR
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     0
        STR     RA
        LBR     MAINW
MN3
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    MN4
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (LAY)
        PHI     RA
        LDI     LOW (LAY)
        PLO     RA
        LDN     RA
        ADI     1
        SMI     3
        LBNF    MN3A
        LDI     0
        STR     RA
        LBR     NEWLV
MN3A    ADI     3
        STR     RA
        LBR     NEWLV
MN4
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    LIVESD
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        LBZ     GAMEOVER
        SEP     R4
        WORD    MSGCLR
        SEP     R4
        WORD    SPAWN
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDI     10
        STR     RA
        INC     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    FUELD
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (STT)
        PHI     RA
        LDI     LOW (STT)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LBR     MAINW
GAMEOVER
        SEP     R4
        WORD    DRAW
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        SEP     R4
        WORD    QFLUSHW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (4028H)
        PHI     RC
        LDI     LOW (4028H)
        PLO     RC
        LDI     60
        SEP     R4
        WORD    SOUND
        LDI     HIGH (SCORE)
        PHI     RB
        LDI     LOW (SCORE)
        PLO     RB
        LDI     HIGH (HISC)
        PHI     RC
        LDI     LOW (HISC)
        PLO     RC
        LDI     6
        PLO     R9
GO1     LDA     RC
        STR     R2
        LDA     RB
        SM
        LBNF    GO3
        LBNZ    GO2
        DEC     R9
        GLO     R9
        LBNZ    GO1
        LBR     GO3
GO2
        LDI     HIGH (SCORE)
        PHI     RC
        LDI     LOW (SCORE)
        PLO     RC
        LDI     HIGH (HISC)
        PHI     RD
        LDI     LOW (HISC)
        PLO     RD
        LDI     HIGH (6)
        PHI     RE
        LDI     LOW (6)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
GO3     LDI     200
        SEP     R4
        WORD    WAITN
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
LAYTAB
        WORD    LAY0
        WORD    LAY1
        WORD    LAY2
LAY0    BYTE    010H, 010H, 00FH, 00EH, 00EH, 00FH, 00FH, 00FH, 013H, 013H, 013H, 013H, 00EH, 00FH, 011H, 011H
        BYTE    010H, 00FH, 00FH, 00FH, 00FH, 00EH, 00EH, 00DH, 00EH, 00FH, 010H, 011H, 011H, 012H, 014H, 014H
        BYTE    014H, 016H, 016H, 015H, 015H, 015H, 014H, 014H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    002H, 002H, 002H, 002H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 00AH, 00AH, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 005H, 005H, 005H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    080H, 080H, 07AH, 072H, 072H, 078H, 078H, 07AH, 098H, 098H, 098H, 098H, 070H, 07AH, 088H, 088H
        BYTE    082H, 07AH, 078H, 078H, 078H, 070H, 070H, 068H, 072H, 07AH, 082H, 088H, 08AH, 092H, 0A0H, 0A0H
        BYTE    0A0H, 0B0H, 0B0H, 0AAH, 0A8H, 0A8H, 0A2H, 0A0H, 098H, 098H, 098H, 099H, 09AH, 098H, 098H, 09AH
        BYTE    09CH, 09CH, 09CH, 09CH, 09BH, 098H, 098H, 098H, 098H, 099H, 098H, 098H, 098H, 09CH, 09CH, 09BH
        BYTE    098H, 098H, 098H, 098H, 09AH, 098H, 09CH, 09CH, 09CH, 098H, 098H, 099H, 098H, 098H, 099H, 098H
        BYTE    014H, 009H, 0D8H, 014H, 00AH, 0B2H, 00FH, 014H, 0D8H, 00FH, 015H, 0B1H, 00FH, 016H, 0B0H, 015H
        BYTE    01EH, 0D8H, 015H, 01FH, 0B5H, 003H, 01DH, 01EH, 008H, 00BH, 01DH, 007H, 020H, 01DH, 002H, 022H
        BYTE    01DH, 002H, 005H, 01DH, 008H, 010H, 01EH, 001H, 00DH, 01DH, 003H, 009H, 01DH, 004H, 016H, 01DH
        BYTE    004H, 019H, 01DH, 008H, 023H, 01EH, 003H, 007H, 01DH, 003H, 000H, 01DH, 00AH, 019H, 01DH, 003H
        BYTE    024H, 01DH, 003H, 00CH, 01EH, 003H, 001H, 01DH, 00BH, 00FH, 01DH, 008H, 018H, 01DH, 003H, 023H
        BYTE    01DH, 001H, 00FH, 01EH, 00AH, 020H, 01DH, 009H, 015H, 01DH, 009H, 017H, 01DH, 008H, 019H, 01DH
        BYTE    001H, 006H, 01EH, 0FFH
LAY1    BYTE    00FH, 00EH, 00DH, 00EH, 015H, 015H, 015H, 011H, 011H, 011H, 011H, 011H, 011H, 011H, 011H, 012H
        BYTE    011H, 011H, 011H, 011H, 010H, 011H, 012H, 013H, 013H, 013H, 015H, 016H, 016H, 015H, 014H, 013H
        BYTE    012H, 00FH, 00FH, 010H, 011H, 011H, 011H, 012H, 000H, 000H, 000H, 000H, 005H, 005H, 005H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 002H, 002H, 002H, 002H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 00AH, 00AH, 000H, 000H, 000H, 000H, 000H
        BYTE    078H, 072H, 068H, 072H, 0A8H, 0A8H, 0A8H, 08AH, 088H, 088H, 088H, 088H, 088H, 088H, 08AH, 090H
        BYTE    088H, 088H, 088H, 088H, 080H, 08AH, 092H, 098H, 098H, 09AH, 0AAH, 0B0H, 0B0H, 0AAH, 0A2H, 09AH
        BYTE    092H, 078H, 078H, 082H, 088H, 088H, 08AH, 090H, 098H, 098H, 09BH, 098H, 09CH, 09CH, 09CH, 099H
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 09AH, 098H, 09CH, 09CH, 09CH, 09CH, 09BH, 098H, 098H, 098H
        BYTE    098H, 09AH, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 09CH, 09CH, 098H, 098H, 098H, 09AH, 098H
        BYTE    016H, 004H, 0D8H, 016H, 005H, 0B5H, 012H, 011H, 0D8H, 012H, 012H, 0B2H, 010H, 020H, 0D8H, 010H
        BYTE    021H, 0B1H, 010H, 022H, 0B0H, 00AH, 00CH, 01EH, 009H, 016H, 01DH, 008H, 003H, 01DH, 00BH, 020H
        BYTE    01DH, 004H, 00EH, 01DH, 004H, 015H, 01EH, 008H, 004H, 01DH, 003H, 005H, 01DH, 008H, 022H, 01DH
        BYTE    008H, 014H, 01DH, 004H, 019H, 01EH, 002H, 01BH, 01DH, 008H, 013H, 01DH, 004H, 007H, 01DH, 00BH
        BYTE    015H, 01DH, 00BH, 011H, 01EH, 004H, 01BH, 01DH, 002H, 019H, 01DH, 00BH, 01AH, 01DH, 001H, 01DH
        BYTE    01DH, 004H, 022H, 01EH, 002H, 016H, 01DH, 001H, 017H, 01DH, 006H, 000H, 01DH, 005H, 024H, 01DH
        BYTE    003H, 002H, 01EH, 0FFH
LAY2    BYTE    012H, 013H, 014H, 014H, 014H, 014H, 015H, 015H, 015H, 016H, 016H, 00EH, 00EH, 014H, 014H, 015H
        BYTE    015H, 015H, 015H, 015H, 015H, 016H, 016H, 013H, 013H, 013H, 011H, 010H, 016H, 016H, 016H, 016H
        BYTE    010H, 011H, 012H, 013H, 014H, 014H, 014H, 015H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 00AH, 00AH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 005H
        BYTE    005H, 005H, 000H, 000H, 002H, 002H, 002H, 002H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    092H, 09AH, 0A0H, 0A0H, 0A0H, 0A2H, 0A8H, 0A8H, 0AAH, 0B0H, 0B0H, 070H, 070H, 0A0H, 0A2H, 0A8H
        BYTE    0A8H, 0A8H, 0A8H, 0A8H, 0AAH, 0B0H, 0B0H, 098H, 098H, 098H, 08AH, 080H, 0B0H, 0B0H, 0B0H, 0B0H
        BYTE    080H, 08AH, 092H, 09AH, 0A0H, 0A0H, 0A2H, 0A8H, 09AH, 098H, 098H, 098H, 098H, 09AH, 098H, 098H
        BYTE    09AH, 098H, 098H, 09CH, 09CH, 098H, 09AH, 098H, 098H, 098H, 098H, 098H, 09AH, 098H, 098H, 09CH
        BYTE    09CH, 09CH, 098H, 09BH, 09CH, 09CH, 09CH, 09CH, 09BH, 098H, 098H, 098H, 098H, 098H, 09AH, 098H
        BYTE    00FH, 00AH, 0D8H, 00FH, 00BH, 0B1H, 00FH, 00CH, 0B0H, 014H, 017H, 0D8H, 014H, 018H, 0B5H, 017H
        BYTE    01DH, 0D8H, 017H, 01EH, 0B2H, 003H, 016H, 01EH, 003H, 023H, 01DH, 00BH, 00BH, 01DH, 00AH, 01BH
        BYTE    01DH, 00AH, 002H, 01DH, 009H, 022H, 01EH, 00AH, 021H, 01DH, 003H, 018H, 01DH, 008H, 00EH, 01DH
        BYTE    009H, 008H, 01DH, 002H, 003H, 01EH, 003H, 024H, 01DH, 008H, 020H, 01DH, 004H, 021H, 01DH, 009H
        BYTE    009H, 01DH, 008H, 01AH, 01EH, 00BH, 01EH, 01DH, 00BH, 004H, 01DH, 004H, 005H, 01DH, 004H, 020H
        BYTE    01DH, 003H, 017H, 01EH, 004H, 004H, 01DH, 00AH, 00FH, 01DH, 00BH, 012H, 01DH, 009H, 01CH, 01DH
        BYTE    00BH, 011H, 01EH, 0FFH
TUNE    BYTE    0
TX1      TEXT    "                    "
        BYTE    0
TX2      TEXT    "FUEL"
        BYTE    0
TX3      TEXT    "      LOW FUEL      "
        BYTE    0
TX4      TEXT    "    OUT OF FUEL     "
        BYTE    0
TX5      TEXT    " LOST IN THE STORM  "
        BYTE    0
TX6      TEXT    "      CRASHED       "
        BYTE    0
TX7      TEXT    "  PERFECT LANDING   "
        BYTE    0
TX8      TEXT    "    GOOD LANDING    "
        BYTE    0
TX9      TEXT    "LANDER"
        BYTE    0
TX10     TEXT    "SET YOUR LANDER DOWN ON A PAD"
        BYTE    0
TX11     TEXT    "IN THE GIANT PLANET'S STORMS"
        BYTE    0
TX12     TEXT    "UP OR SPACE  MAIN ENGINE"
        BYTE    0
TX13     TEXT    "LEFT RIGHT   SIDE JETS"
        BYTE    0
TX14     TEXT    "M            SOUND ON/OFF"
        BYTE    0
TX15     TEXT    "ESC          QUIT"
        BYTE    0
TX16     TEXT    "COME DOWN SLOWLY: THE SPEED MARKER"
        BYTE    0
TX17     TEXT    "ON THE RIGHT MUST BE IN THE YELLOW."
        BYTE    0
TX18     TEXT    "SLOWER LANDINGS SCORE MORE, TIMES"
        BYTE    0
TX19     TEXT    "THE NUMBER UNDER THE PAD."
        BYTE    0
TX20     TEXT    "A GOOD LANDING REFUELS THE LANDER."
        BYTE    0
TX21     TEXT    "SPACE  TO  START"
        BYTE    0
TX22     TEXT    "HIGH"
        BYTE    0
TX23     TEXT    "     GET READY      "
        BYTE    0
TX24     TEXT    "     GET READY      "
        BYTE    0
TX25     TEXT    "     GAME OVER      "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C3H, 0C4H, 0CBH, 0CBH, 0C4H, 09FH, 094H, 09FH
        BYTE    0F0H, 0C8H, 0C4H, 0C4H, 0C8H, 0BEH, 08AH, 0BEH, 088H, 090H, 090H, 0B8H, 000H, 000H, 000H, 000H
        BYTE    084H, 082H, 082H, 087H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C3H, 0C4H, 0CBH, 0CBH
        BYTE    000H, 000H, 000H, 000H, 0F0H, 0C8H, 0C4H, 0C4H, 0C4H, 09FH, 094H, 09FH, 088H, 090H, 090H, 0B8H
        BYTE    0C8H, 0BEH, 08AH, 0BEH, 084H, 082H, 082H, 087H, 088H, 090H, 090H, 0B8H, 001H, 003H, 001H, 000H
        BYTE    084H, 082H, 082H, 087H, 020H, 030H, 020H, 000H, 088H, 090H, 090H, 0B8H, 003H, 001H, 003H, 001H
        BYTE    084H, 082H, 082H, 087H, 030H, 020H, 030H, 020H, 001H, 003H, 001H, 000H, 000H, 000H, 000H, 000H
        BYTE    020H, 030H, 020H, 000H, 000H, 000H, 000H, 000H, 003H, 001H, 003H, 001H, 000H, 000H, 000H, 000H
        BYTE    030H, 020H, 030H, 020H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 032H, 00DH, 032H
        BYTE    000H, 032H, 00DH, 032H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 013H, 02CH, 013H
        BYTE    000H, 013H, 02CH, 013H, 000H, 000H, 000H, 000H, 0A9H, 092H, 0A4H, 08AH, 011H, 024H, 015H, 000H
        BYTE    021H, 004H, 010H, 001H, 0A0H, 084H, 089H, 080H, 02AH, 015H, 02AH, 015H, 02AH, 015H, 02AH, 015H
        BYTE    0BFH, 0ABH, 035H, 02AH, 015H, 02AH, 015H, 02AH, 081H, 083H, 087H, 08DH, 01AH, 035H, 02AH, 015H
        BYTE    0A0H, 0B0H, 0B8H, 0ACH, 016H, 02BH, 02AH, 015H, 08CH, 09EH, 0B5H, 02BH, 015H, 02AH, 015H, 02AH
        BYTE    0FFH, 0FFH, 000H, 02AH, 015H, 02AH, 015H, 02AH, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 040H
        BYTE    0C0H, 0C8H, 0DCH, 0C8H, 0C0H, 0C0H, 0C0H, 0C0H, 07FH, 061H, 061H, 061H, 061H, 061H, 061H, 07FH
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH
        BYTE    03FH, 021H, 021H, 021H, 021H, 021H, 021H, 03FH, 0C0H, 0E0H, 0F8H, 0FFH, 0F8H, 0E0H, 0C0H, 0C0H
        BYTE    080H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 080H, 080H, 040H, 061H, 040H, 040H, 040H, 061H, 040H, 040H
        BYTE    0DEH, 0E1H, 09EH, 0BFH, 092H, 0A1H, 080H, 080H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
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

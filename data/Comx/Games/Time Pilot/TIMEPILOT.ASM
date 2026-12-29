;=====================================================================
; TP.ASM - TIME PILOT for the COMX-35 (1802 machine code, A18 syntax)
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
SHADOW  EQU     09000H
NEWMAP  EQU     09400H
NEWL    EQU     09800H
OLDL    EQU     09900H
OBJ     EQU     08000H
OT      EQU     08100H
EDIR    EQU     08120H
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
FIREQ   EQU     0AA2DH
AUTOF   EQU     0AA2EH
SPH     EQU     0AA2FH
SDIR    EQU     0AA30H
DEAD    EQU     0AA31H
INV     EQU     0AA32H
LIVES   EQU     0AA33H
ANIM    EQU     0AA34H
FIRET   EQU     0AA35H
EXTRA   EQU     0AA36H
TX      EQU     0AA37H
TY      EQU     0AA38H
TS      EQU     0AA39H
TI      EQU     0AA3AH
TJ      EQU     0AA3BH
PVEL    EQU     0AA3CH
ERA     EQU     0AA40H
LOOPN   EQU     0AA41H
KILLS   EQU     0AA42H
BOSSDN  EQU     0AA43H
WARPT   EQU     0AA44H
SPAWNT  EQU     0AA45H
TURNC   EQU     0AA46H
NEN     EQU     0AA47H
PARAT   EQU     0AA48H
DXV     EQU     0AA49H
DYV     EQU     0AA4AH
WANT    EQU     0AA4BH
SKYV    EQU     0AA4CH
ENGT    EQU     0AA4DH
BOSSF   EQU     0AA4EH
ESP     EQU     0AA4FH
TURNR   EQU     0AA50H
MAXEN   EQU     0AA51H
FMASK   EQU     0AA52H
BARD    EQU     0AA53H
BXL     EQU     0AA54H
BXW     EQU     0AA55H
BYL     EQU     0AA56H
BYW     EQU     0AA57H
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
        LDI     56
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
MOVEOBJ
        GLO     RB
        ADI     5
        PLO     RC
        GHI     RB
        PHI     RC
        LDN     RC
        STR     R2
        GLO     RB
        ADI     1
        PLO     RD
        GHI     RB
        PHI     RD
        LDN     RD
        ADD
        STR     RD
        DEC     RC
        LDN     RC
        STR     R2
        DEC     RD
        LDN     RD
        ADC
        STR     RD
        ANI     80H
        LBZ     MO1A
        LDN     RD
        ADI     40
        STR     RD
        LBR     MO1X
MO1A    LDN     RD
        SMI     40
        LBNF    MO1X
        STR     RD
MO1X
        GLO     RB
        ADI     7
        PLO     RC
        GHI     RB
        PHI     RC
        LDN     RC
        STR     R2
        GLO     RB
        ADI     3
        PLO     RD
        GHI     RB
        PHI     RD
        LDN     RD
        ADD
        STR     RD
        DEC     RC
        LDN     RC
        STR     R2
        DEC     RD
        LDN     RD
        ADC
        STR     RD
        ANI     80H
        LBZ     MO2A
        LDN     RD
        ADI     23
        STR     RD
        LBR     MO2X
MO2A    LDN     RD
        SMI     23
        LBNF    MO2X
        STR     RD
MO2X
        SEP     R5
SCROLLOBJ
        LDI     HIGH (PVEL+1)
        PHI     RC
        LDI     LOW (PVEL+1)
        PLO     RC
        LDN     RC
        STR     R2
        GLO     RB
        ADI     1
        PLO     RD
        GHI     RB
        PHI     RD
        LDN     RD
        ADD
        STR     RD
        DEC     RC
        LDN     RC
        STR     R2
        DEC     RD
        LDN     RD
        ADC
        STR     RD
        ANI     80H
        LBZ     MO3A
        LDN     RD
        ADI     40
        STR     RD
        LBR     MO3X
MO3A    LDN     RD
        SMI     40
        LBNF    MO3X
        STR     RD
MO3X
        LDI     HIGH (PVEL+3)
        PHI     RC
        LDI     LOW (PVEL+3)
        PLO     RC
        LDN     RC
        STR     R2
        GLO     RB
        ADI     3
        PLO     RD
        GHI     RB
        PHI     RD
        LDN     RD
        ADD
        STR     RD
        DEC     RC
        LDN     RC
        STR     R2
        DEC     RD
        LDN     RD
        ADC
        STR     RD
        ANI     80H
        LBZ     MO4A
        LDN     RD
        ADI     23
        STR     RD
        LBR     MO4X
MO4A    LDN     RD
        SMI     23
        LBNF    MO4X
        STR     RD
MO4X
        SEP     R5
RLIM
        SEP     R4
        WORD    RAND
        ANI     3FH
        PLO     R9
RL1
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R9
        SM
        LBNF    RL2
        PLO     R9
        LBR     RL1
RL2     GLO     R9
        SEP     R5
DIR8
        LDI     HIGH (DXV)
        PHI     RA
        LDI     LOW (DXV)
        PLO     RA
        LDN     RA
        ANI     80H
        LBZ     D8A
        LDI     HIGH (DXV)
        PHI     RA
        LDI     LOW (DXV)
        PLO     RA
        LDN     RA
        SDI     0
        LBR     D8B
D8A
        LDI     HIGH (DXV)
        PHI     RA
        LDI     LOW (DXV)
        PLO     RA
        LDN     RA
D8B     STR     R2
        SHL
        ADD
        PLO     R9
        LDI     HIGH (DYV)
        PHI     RA
        LDI     LOW (DYV)
        PLO     RA
        LDN     RA
        ANI     80H
        LBZ     D8C
        LDI     HIGH (DYV)
        PHI     RA
        LDI     LOW (DYV)
        PLO     RA
        LDN     RA
        SDI     0
        LBR     D8D
D8C
        LDI     HIGH (DYV)
        PHI     RA
        LDI     LOW (DYV)
        PLO     RA
        LDN     RA
D8D     SHL
        SHL
        PHI     R9
        SHL
        STR     R2
        GLO     R9
        SM
        LBNF    D8V
        LBZ     D8V
        LDI     HIGH (DXV)
        PHI     RA
        LDI     LOW (DXV)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    D8W
        LDI     2
        SEP     R5
D8W     LDI     6
        SEP     R5
D8V     GLO     R9
        SHL
        STR     R2
        GHI     R9
        SM
        LBNF    D8G
        LBZ     D8G
        LDI     HIGH (DYV)
        PHI     RA
        LDI     LOW (DYV)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    D8U
        LDI     4
        SEP     R5
D8U     LDI     0
        SEP     R5
D8G
        LDI     HIGH (DXV)
        PHI     RA
        LDI     LOW (DXV)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    D8L
        LDI     HIGH (DYV)
        PHI     RA
        LDI     LOW (DYV)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    D8G1
        LDI     3
        SEP     R5
D8G1    LDI     1
        SEP     R5
D8L
        LDI     HIGH (DYV)
        PHI     RA
        LDI     LOW (DYV)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    D8L1
        LDI     5
        SEP     R5
D8L1    LDI     7
        SEP     R5
AIMAT   LDN     RB
        SDI     19
        PLO     R7
        LDI     HIGH (DXV)
        PHI     RA
        LDI     LOW (DXV)
        PLO     RA
        GLO     R7
        STR     RA
        INC     RB
        INC     RB
        LDN     RB
        SDI     10
        PLO     R7
        LDI     HIGH (DYV)
        PHI     RA
        LDI     LOW (DYV)
        PLO     RA
        GLO     R7
        STR     RA
        DEC     RB
        DEC     RB
        SEP     R4
        WORD    DIR8
        SEP     R5
NEWFX   LDI     24
        PLO     R9
NF1     GLO     R9
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     NF2
        INC     R9
        GLO     R9
        XRI     30
        LBNZ    NF1
        SEP     R5
NF2     LDI     6
        STR     RA
        GLO     R9
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        SEP     R5
SETVEL  GLO     RB
        ADI     4
        PLO     RD
        GHI     RB
        PHI     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDN     RC
        STR     RD
        SEP     R5
PLACEAT
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     80H
        STR     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     80H
        STR     RB
        DEC     RB
        DEC     RB
        DEC     RB
        SEP     R5
SHIPDIE
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    SDDX
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    SDDX
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDI     19
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     10
        STR     RA
        SEP     R4
        WORD    NEWFX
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
        LDI     HIGH (2828H)
        PHI     RC
        LDI     LOW (2828H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
SDDX    SEP     R5
SHIPRUN
        LDI     30
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     19
        STR     RB
        INC     RB
        INC     RB
        LDI     10
        STR     RB
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     LOW NPVT
        PLO     RC
        LDI     HIGH NPVT
        ADCI    0
        PHI     RC
        LDI     HIGH (PVEL)
        PHI     RD
        LDI     LOW (PVEL)
        PLO     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDA     RC
        STR     RD
        INC     RD
        LDN     RC
        STR     RD
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    SRX
        B2      SRK
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
SRK
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
        XRI     K_LEFT
        LBNZ    SR2
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        SMI     1
        ANI     7
        STR     RA
        LBR     SR4
SR2     GLO     R9
        XRI     K_RIGHT
        LBNZ    SR4
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        ADI     1
        ANI     7
        STR     RA
SR4
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDN     RA
        LBZ     SR5
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDN     RA
        LBNZ    SR5
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    FIRE
SR5
        LDI     HIGH (AUTOF)
        PHI     RA
        LDI     LOW (AUTOF)
        PLO     RA
        LDN     RA
        LBNZ    SR5H
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDN     RA
        LBZ     SR6
SR5H
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDN     RA
        LBNZ    SR6
        SEP     R4
        WORD    FIRE
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDI     4
        STR     RA
SR6
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDN     RA
        LBZ     SRX
        SMI     1
        STR     RA
SRX     SEP     R5
FIRE    LDI     8
        PLO     R9
FI1     GLO     R9
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     FI2
        INC     R9
        GLO     R9
        XRI     12
        LBNZ    FI1
        SEP     R5
FI2     LDI     14
        STR     RA
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDI     3
        STR     RA
        GLO     R9
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        SHL
        SHL
        STR     R2
        ADI     LOW SHOTP
        PLO     RC
        LDI     HIGH SHOTP
        ADCI    0
        PHI     RC
        LDA     RC
        STR     RB
        INC     RB
        LDA     RC
        STR     RB
        INC     RB
        LDA     RC
        STR     RB
        INC     RB
        LDN     RC
        STR     RB
        DEC     RB
        DEC     RB
        DEC     RB
        LDN     R2
        ADI     LOW SHOTT
        PLO     RC
        LDI     HIGH SHOTT
        ADCI    0
        PHI     RC
        SEP     R4
        WORD    SETVEL
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (0634H)
        PHI     RC
        LDI     LOW (0634H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        SEP     R5
SPAWN
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    SPNX
        LDI     HIGH (WARPT)
        PHI     RA
        LDI     LOW (WARPT)
        PLO     RA
        LDN     RA
        LBNZ    SPNX
        LDI     HIGH (MAXEN)
        PHI     RA
        LDI     LOW (MAXEN)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (NEN)
        PHI     RA
        LDI     LOW (NEN)
        PLO     RA
        LDN     RA
        SM
        LBDF    SPNX
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    SPNX
        SEP     R4
        WORD    RAND
        ANI     15
        ADI     6
        PLO     R7
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     0
        PLO     R9
SP1     GLO     R9
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     SP2
        INC     R9
        GLO     R9
        XRI     8
        LBNZ    SP1
SPNX    SEP     R5
SP2     LDI     1
        STR     RA
        GLO     R9
        STXD
        LDI     HIGH (NEN)
        PHI     RA
        LDI     LOW (NEN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     3
        PLO     R8
        LBZ     SP3
        SMI     1
        LBZ     SP4
        SMI     1
        LBZ     SP5
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDI     39
        STR     RA
        LBR     SP6
SP5
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDI     0
        STR     RA
SP6
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     23
        STR     RA
        SEP     R4
        WORD    RLIM
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     SP7
SP4
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     22
        STR     RA
        LBR     SP3A
SP3
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     0
        STR     RA
SP3A
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     40
        STR     RA
        SEP     R4
        WORD    RLIM
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
SP7     IRX
        LDX
        PLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    PLACEAT
        SEP     R4
        WORD    AIMAT
        PLO     R9
        GLO     R8
        ADI     LOW EDIR
        PLO     RA
        LDI     HIGH EDIR
        PHI     RA
        GLO     R9
        STR     RA
        SEP     R5
FIREE   LDI     12
        PLO     R9
FE1     GLO     R9
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     FE2
        INC     R9
        GLO     R9
        XRI     16
        LBNZ    FE1
        SEP     R5
FE2     LDI     30
        STR     RA
        GLO     R9
        PLO     R7
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        GLO     R7
        STR     RA
        LDN     RB
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        INC     RB
        INC     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        DEC     RB
        DEC     RB
        SEP     R4
        WORD    AIMAT
        SHL
        SHL
        ADI     LOW BVT
        PLO     RC
        LDI     HIGH BVT
        ADCI    0
        PHI     RC
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     40
        LBNZ    FE3
        STR     RA
FE3
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     23
        LBNZ    FE4
        STR     RA
FE4
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    PLACEAT
        INC     RB
        LDI     0
        STR     RB
        INC     RB
        INC     RB
        STR     RB
        DEC     RB
        DEC     RB
        DEC     RB
        SEP     R4
        WORD    SETVEL
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (1A34H)
        PHI     RC
        LDI     LOW (1A34H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R5
KILLE
        GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        LDI     HIGH (NEN)
        PHI     RA
        LDI     LOW (NEN)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        INC     RB
        INC     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    NEWFX
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (0D88H)
        PHI     RC
        LDI     LOW (0D88H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    NOISE
        LDI     HIGH (KILLS)
        PHI     RA
        LDI     LOW (KILLS)
        PLO     RA
        LDN     RA
        SMI     32
        LBDF    KEX
        LDI     HIGH (KILLS)
        PHI     RA
        LDI     LOW (KILLS)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (BARD)
        PHI     RA
        LDI     LOW (BARD)
        PLO     RA
        LDI     1
        STR     RA
KEX     SEP     R5
ENEMIES
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TURNC)
        PHI     RA
        LDI     LOW (TURNC)
        PLO     RA
        LDN     RA
        LBZ     EN0
        SMI     1
        STR     RA
        LBZ     EN0
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     0
        STR     RA
        LBR     EN0A
EN0
        LDI     HIGH (TURNR)
        PHI     RA
        LDI     LOW (TURNR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TURNC)
        PHI     RA
        LDI     LOW (TURNC)
        PLO     RA
        GLO     R7
        STR     RA
EN0A    LDI     0
        PLO     R8
EN1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     EN9
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        LBZ     EN3
        SEP     R4
        WORD    AIMAT
        PLO     R7
        LDI     HIGH (WANT)
        PHI     RA
        LDI     LOW (WANT)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        ADI     LOW EDIR
        PLO     RA
        LDI     HIGH EDIR
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (WANT)
        PHI     RA
        LDI     LOW (WANT)
        PLO     RA
        LDN     RA
        SM
        ANI     7
        LBZ     EN3
        SMI     4
        LBNF    EN2
        LBZ     EN2
        GLO     R8
        ADI     LOW EDIR
        PLO     RA
        LDI     HIGH EDIR
        PHI     RA
        LDN     RA
        SMI     1
        ANI     7
        STR     RA
        LBR     EN3
EN2     GLO     R8
        ADI     LOW EDIR
        PLO     RA
        LDI     HIGH EDIR
        PHI     RA
        LDN     RA
        ADI     1
        ANI     7
        STR     RA
EN3     GLO     R8
        ADI     LOW EDIR
        PLO     RA
        LDI     HIGH EDIR
        PHI     RA
        LDN     RA
        SHL
        SHL
        STR     R2
        LDI     HIGH (ESP)
        PHI     RA
        LDI     LOW (ESP)
        PLO     RA
        LDN     RA
        ADD
        ADI     LOW EVT
        PLO     RC
        LDI     HIGH EVT
        ADCI    0
        PHI     RC
        SEP     R4
        WORD    SETVEL
        SEP     R4
        WORD    MOVEOBJ
        LDI     HIGH (WARPT)
        PHI     RA
        LDI     LOW (WARPT)
        PLO     RA
        LDN     RA
        LBNZ    EN9
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    EN9
        SEP     R4
        WORD    RAND
        STR     R2
        LDI     HIGH (FMASK)
        PHI     RA
        LDI     LOW (FMASK)
        PLO     RA
        LDN     RA
        AND
        LBNZ    EN9
        SEP     R4
        WORD    FIREE
EN9     INC     R8
        GLO     R8
        XRI     8
        LBNZ    EN1
        SEP     R5
BOSSRUN
        LDI     16
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBNZ    BR5
        LDI     HIGH (BOSSDN)
        PHI     RA
        LDI     LOW (BOSSDN)
        PLO     RA
        LDN     RA
        LBNZ    BRX
        LDI     HIGH (KILLS)
        PHI     RA
        LDI     LOW (KILLS)
        PLO     RA
        LDN     RA
        SMI     32
        LBNF    BRX
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    BRX
        LDI     16
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     8
        STR     RA
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     17
        STR     RA
        SEP     R4
        WORD    RLIM
        ADI     3
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     16
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    PLACEAT
        LDI     HIGH (BOSSV)
        PHI     RC
        LDI     LOW (BOSSV)
        PLO     RC
        SEP     R4
        WORD    SETVEL
        LDI     HIGH (BOSSF)
        PHI     RA
        LDI     LOW (BOSSF)
        PLO     RA
        LDI     20
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (2010H)
        PHI     RC
        LDI     LOW (2010H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
BRX     SEP     R5
BR5
        LDI     16
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    MOVEOBJ
        LDI     HIGH (BOSSF)
        PHI     RA
        LDI     LOW (BOSSF)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    BRX
        LDI     HIGH (BOSSF)
        PHI     RA
        LDI     LOW (BOSSF)
        PLO     RA
        LDI     14
        STR     RA
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    BRX
        LDI     16
        PLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    FIREE
        SEP     R5
BOSSHIT
        LDI     HIGH (0688H)
        PHI     RC
        LDI     LOW (0688H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    NOISE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (3008H)
        PHI     RC
        LDI     LOW (3008H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        LDI     16
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     BH1
        SEP     R5
BH1
        LDI     16
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        INC     RB
        INC     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    NEWFX
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    NEWFX
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     3
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (BOSSDN)
        PHI     RA
        LDI     LOW (BOSSDN)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (WARPT)
        PHI     RA
        LDI     LOW (WARPT)
        PLO     RA
        LDI     36
        STR     RA
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     45
        SEP     R4
        WORD    NOISE
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (0808H)
        PHI     RC
        LDI     LOW (0808H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
        LDI     0
        PLO     R8
BH2     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     BH3
        SEP     R4
        WORD    KILLE
BH3     INC     R8
        GLO     R8
        XRI     8
        LBNZ    BH2
        LDI     HIGH (OT+12)
        PHI     RD
        LDI     LOW (OT+12)
        PLO     RD
        LDI     HIGH (4)
        PHI     RE
        LDI     LOW (4)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        SEP     R5
PARARUN
        LDI     17
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBNZ    PA5
        LDI     HIGH (WARPT)
        PHI     RA
        LDI     LOW (WARPT)
        PLO     RA
        LDN     RA
        LBNZ    PAX
        LDI     HIGH (PARAT)
        PHI     RA
        LDI     LOW (PARAT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PAX
        SEP     R4
        WORD    RAND
        ANI     63
        ADI     200
        PLO     R7
        LDI     HIGH (PARAT)
        PHI     RA
        LDI     LOW (PARAT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     17
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     220
        STR     RA
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     40
        STR     RA
        SEP     R4
        WORD    RLIM
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     17
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    PLACEAT
        LDI     HIGH (PARAV)
        PHI     RC
        LDI     LOW (PARAV)
        PLO     RC
        SEP     R4
        WORD    SETVEL
PAX     SEP     R5
PA5     SMI     1
        STR     RA
        LDI     17
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    MOVEOBJ
        SEP     R5
BOXHIT  LDN     RC
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        SM
        LBDF    BX1
        ADI     40
BX1     STR     R2
        LDI     HIGH (BXL)
        PHI     RA
        LDI     LOW (BXL)
        PLO     RA
        LDN     RA
        ADD
        SMI     40
        LBDF    BX2
        ADI     40
BX2     STR     R2
        LDI     HIGH (BXW)
        PHI     RA
        LDI     LOW (BXW)
        PLO     RA
        LDN     RA
        SD
        LBDF    BXN
        INC     RC
        INC     RC
        LDN     RC
        DEC     RC
        DEC     RC
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SM
        LBDF    BX3
        ADI     23
BX3     STR     R2
        LDI     HIGH (BYL)
        PHI     RA
        LDI     LOW (BYL)
        PLO     RA
        LDN     RA
        ADD
        SMI     23
        LBDF    BX4
        ADI     23
BX4     STR     R2
        LDI     HIGH (BYW)
        PHI     RA
        LDI     LOW (BYW)
        PLO     RA
        LDN     RA
        SD
        LBDF    BXN
        LDI     1
        SEP     R5
BXN     LDI     0
        SEP     R5
HITBOSS
        LDI     16
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     HBN
        LDI     16
        SHL
        SHL
        SHL
        PLO     RC
        LDI     HIGH OBJ
        PHI     RC
        SEP     R4
        WORD    BOXHIT
        SEP     R5
HBN     LDI     0
        SEP     R5
WORLD
        SEP     R4
        WORD    ENEMIES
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
        SEP     R4
        WORD    BOSSRUN
        SEP     R4
        WORD    PARARUN
        LDI     12
        PLO     R8
WD1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD2
        SMI     1
        STR     RA
        LBZ     WD2
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    MOVEOBJ
WD2     INC     R8
        GLO     R8
        XRI     16
        LBNZ    WD1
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
        LDI     0
        PLO     R8
WD3     GLO     R8
        XRI     8
        LBNZ    WD3A
        LDI     12
        PLO     R8
WD3A    GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD4
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    SCROLLOBJ
WD4     INC     R8
        GLO     R8
        XRI     30
        LBNZ    WD3
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD5
        LDN     RA
        LBZ     TKX5
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX5
TKD5    LDI     1
        STR     RA
TKX5
        LDI     8
        PLO     R8
WD5     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD8
        SMI     1
        STR     RA
        LBZ     WD8
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    MOVEOBJ
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        INC     RB
        INC     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        PHI     R8
        LDI     HIGH (BXL)
        PHI     RA
        LDI     LOW (BXL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BXW)
        PHI     RA
        LDI     LOW (BXW)
        PLO     RA
        LDI     6
        STR     RA
        LDI     HIGH (BYL)
        PHI     RA
        LDI     LOW (BYL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BYW)
        PHI     RA
        LDI     LOW (BYW)
        PLO     RA
        LDI     4
        STR     RA
        SEP     R4
        WORD    HITBOSS
        LBZ     WD5B
        SEP     R4
        WORD    BOSSHIT
        LBR     WD7
WD5B    LDI     0
        PLO     R8
WD6     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD6N
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RC
        LDI     HIGH OBJ
        PHI     RC
        LDI     HIGH (BXL)
        PHI     RA
        LDI     LOW (BXL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BXW)
        PHI     RA
        LDI     LOW (BXW)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (BYL)
        PHI     RA
        LDI     LOW (BYL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BYW)
        PHI     RA
        LDI     LOW (BYW)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R4
        WORD    BOXHIT
        LBNZ    WD6H
        LDI     HIGH (BXL)
        PHI     RA
        LDI     LOW (BXL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BXW)
        PHI     RA
        LDI     LOW (BXW)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (BYL)
        PHI     RA
        LDI     LOW (BYL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BYW)
        PHI     RA
        LDI     LOW (BYW)
        PLO     RA
        LDI     4
        STR     RA
        SEP     R4
        WORD    BOXHIT
        LBZ     WD6N
WD6H
        SEP     R4
        WORD    KILLE
        LBR     WD7
WD6N    INC     R8
        GLO     R8
        XRI     8
        LBNZ    WD6
        LBR     WD7Z
WD7     GHI     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
WD7Z    GHI     R8
        PLO     R8
WD8     INC     R8
        GLO     R8
        XRI     12
        LBNZ    WD5
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD6
        LDN     RA
        LBZ     TKX6
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX6
TKD6    LDI     1
        STR     RA
TKX6
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    WD12
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDI     19
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     10
        STR     RA
        LDI     17
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD9
        LDI     17
        SHL
        SHL
        SHL
        PLO     RC
        LDI     HIGH OBJ
        PHI     RC
        LDI     HIGH (BXL)
        PHI     RA
        LDI     LOW (BXL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BXW)
        PHI     RA
        LDI     LOW (BXW)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (BYL)
        PHI     RA
        LDI     LOW (BYL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BYW)
        PHI     RA
        LDI     LOW (BYW)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    BOXHIT
        LBZ     WD9
        LDI     17
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (0418H)
        PHI     RC
        LDI     LOW (0418H)
        PLO     RC
        LDI     25
        SEP     R4
        WORD    SOUND
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (20)
        PHI     RE
        LDI     LOW (20)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (BARD)
        PHI     RA
        LDI     LOW (BARD)
        PLO     RA
        LDI     40
        STR     RA
WD9
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    WD12
        LDI     HIGH (BXL)
        PHI     RA
        LDI     LOW (BXL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BXW)
        PHI     RA
        LDI     LOW (BXW)
        PLO     RA
        LDI     5
        STR     RA
        LDI     HIGH (BYL)
        PHI     RA
        LDI     LOW (BYL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BYW)
        PHI     RA
        LDI     LOW (BYW)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    HITBOSS
        LBZ     WD9A
        SEP     R4
        WORD    SHIPDIE
        LBR     WD12
WD9A    LDI     0
        PLO     R8
        LDI     HIGH (BXL)
        PHI     RA
        LDI     LOW (BXL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BXW)
        PHI     RA
        LDI     LOW (BXW)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (BYL)
        PHI     RA
        LDI     LOW (BYL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (BYW)
        PHI     RA
        LDI     LOW (BYW)
        PLO     RA
        LDI     3
        STR     RA
WD10    GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD11
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RC
        LDI     HIGH OBJ
        PHI     RC
        SEP     R4
        WORD    BOXHIT
        LBZ     WD11
        SEP     R4
        WORD    KILLE
        SEP     R4
        WORD    SHIPDIE
        LBR     WD12
WD11    INC     R8
        GLO     R8
        XRI     8
        LBNZ    WD10
        LDI     HIGH (BXL)
        PHI     RA
        LDI     LOW (BXL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BXW)
        PHI     RA
        LDI     LOW (BXW)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (BYL)
        PHI     RA
        LDI     LOW (BYL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BYW)
        PHI     RA
        LDI     LOW (BYW)
        PLO     RA
        LDI     2
        STR     RA
        LDI     12
        PLO     R8
WD10E   GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD11E
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        INC     RB
        INC     RB
        LDN     RB
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     30
        SHL
        SHL
        SHL
        PLO     RC
        LDI     HIGH OBJ
        PHI     RC
        SEP     R4
        WORD    BOXHIT
        LBZ     WD11E
        GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SHIPDIE
        LBR     WD12
WD11E   INC     R8
        GLO     R8
        XRI     16
        LBNZ    WD10E
WD12
        LDI     24
        PLO     R8
WD13    GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD14
        SMI     1
        STR     RA
WD14    INC     R8
        GLO     R8
        XRI     30
        LBNZ    WD13
        SEP     R5
D22     LDA     RB
        PLO     R7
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
        LBDF    SI6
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
SI6
        GLO     RE
        ADI     1
        PLO     RE
        XRI     40
        LBNZ    WQR7
        PLO     RE
WQR7
        LDA     RB
        PLO     R7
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
        LBDF    SI8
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
SI8
        GLO     RE
        LBNZ    WQL9A
        LDI     39
        PLO     RE
        LBR     WQL9
WQL9A    DEC     RE
WQL9
        GHI     RE
        ADI     1
        PHI     RE
        XRI     24
        LBNZ    WQD10
        LDI     1
        PHI     RE
WQD10
        LDA     RB
        PLO     R7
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
        LBDF    SI11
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
SI11
        GLO     RE
        ADI     1
        PLO     RE
        XRI     40
        LBNZ    WQR12
        PLO     RE
WQR12
        LDN     RB
        PLO     R7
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
        LBDF    SI13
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
SI13
        SEP     R5
D4      LDI     4
        PHI     R9
D4A     LDA     RB
        PLO     R7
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
        LBDF    SI14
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
SI14
        GLO     RE
        ADI     1
        PLO     RE
        XRI     40
        LBNZ    WQR15
        PLO     RE
WQR15
        GHI     R9
        SMI     1
        PHI     R9
        LBNZ    D4A
        SEP     R5
DRAW
        LDI     18
        PLO     R8
DC1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DC2
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     RE
        INC     RB
        INC     RB
        LDN     RB
        ADI     1
        PHI     RE
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        ADD
        ADI     LOW CLCH
        PLO     RB
        LDI     HIGH CLCH
        ADCI    0
        PHI     RB
        LDA     RB
        PLO     R7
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
        LBDF    SI16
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
SI16
        GLO     RE
        ADI     1
        PLO     RE
        XRI     40
        LBNZ    WQR17
        PLO     RE
WQR17
        LDA     RB
        PLO     R7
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
        LBDF    SI18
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
SI18
        GLO     RE
        ADI     1
        PLO     RE
        XRI     40
        LBNZ    WQR19
        PLO     RE
WQR19
        LDN     RB
        PLO     R7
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
        LBDF    SI20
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
SI20
DC2     INC     R8
        GLO     R8
        XRI     24
        LBNZ    DC1
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD7
        LDN     RA
        LBZ     TKX7
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX7
TKD7    LDI     1
        STR     RA
TKX7
        LDI     17
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DP1
        LDI     17
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     RE
        INC     RB
        INC     RB
        LDN     RB
        ADI     1
        PHI     RE
        LDI     243
        SEP     R4
        WORD    SPUT
        SEP     R4
        WORD    WRAPD
        LDI     244
        SEP     R4
        WORD    SPUT
DP1
        LDI     16
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DB1
        LDI     16
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     RE
        INC     RB
        INC     RB
        LDN     RB
        ADI     1
        PHI     RE
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW BOSSCH
        PLO     RB
        LDI     HIGH BOSSCH
        ADCI    0
        PHI     RB
        GLO     RE
        PLO     R9
        SEP     R4
        WORD    D4
        GLO     R9
        PLO     RE
        SEP     R4
        WORD    WRAPD
        SEP     R4
        WORD    D4
DB1     LDI     0
        PLO     R8
DE1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DE2
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     RE
        INC     RB
        INC     RB
        LDN     RB
        ADI     1
        PHI     RE
        GLO     R8
        ADI     LOW EDIR
        PLO     RA
        LDI     HIGH EDIR
        PHI     RA
        LDN     RA
        SHL
        SHL
        STR     R2
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SHL
        SHL
        ADD
        ADI     LOW ENCH
        PLO     RB
        LDI     HIGH ENCH
        ADCI    0
        PHI     RB
        SEP     R4
        WORD    D22
DE2     INC     R8
        GLO     R8
        XRI     8
        LBNZ    DE1
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD8
        LDN     RA
        LBZ     TKX8
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX8
TKD8    LDI     1
        STR     RA
TKX8
        LDI     8
        PLO     R8
DS1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DS2
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     RE
        INC     RB
        INC     RB
        LDN     RB
        ADI     1
        PHI     RE
        INC     RB
        LDN     RB
        SHL
        LDI     0
        SHLC
        SHL
        PLO     R9
        DEC     RB
        DEC     RB
        LDN     RB
        SHL
        GLO     R9
        ADCI    0
        PLO     R9
        GLO     R8
        SMI     12
        LBDF    DS1A
        GLO     R9
        ADI     LOW SHOTQ
        PLO     RA
        LDI     HIGH SHOTQ
        ADCI    0
        PHI     RA
        LBR     DS1B
DS1A    GLO     R9
        ADI     LOW EBULQ
        PLO     RA
        LDI     HIGH EBULQ
        ADCI    0
        PHI     RA
DS1B    LDN     RA
        SEP     R4
        WORD    SPUT
DS2     INC     R8
        GLO     R8
        XRI     16
        LBNZ    DS1
        LDI     24
        PLO     R8
DX1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DX2
        ANI     2
        PLO     R9
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     RE
        INC     RB
        INC     RB
        LDN     RB
        ADI     1
        PHI     RE
        GLO     R9
        LBZ     DX1A
        LDI     HIGH (BOOMA)
        PHI     RB
        LDI     LOW (BOOMA)
        PLO     RB
        LBR     DX1B
DX1A
        LDI     HIGH (BOOMB)
        PHI     RB
        LDI     LOW (BOOMB)
        PLO     RB
DX1B
        SEP     R4
        WORD    D22
DX2     INC     R8
        GLO     R8
        XRI     30
        LBNZ    DX1
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    DY1
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        ANI     2
        LBNZ    DY1
        LDI     HIGH (2835)
        PHI     RE
        LDI     LOW (2835)
        PLO     RE
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     LOW SHIPCH
        PLO     RB
        LDI     HIGH SHIPCH
        ADCI    0
        PHI     RB
        SEP     R4
        WORD    D22
DY1
        SEP     R4
        WORD    SYNC
        SEP     R5
WRAPR   GLO     RE
        ADI     1
        PLO     RE
        XRI     40
        LBNZ    WPX
        PLO     RE
WPX     SEP     R5
WRAPL   GLO     RE
        LBNZ    WL1
        LDI     39
        PLO     RE
        SEP     R5
WL1     DEC     RE
        SEP     R5
WRAPD   GHI     RE
        ADI     1
        PHI     RE
        XRI     24
        LBNZ    WPX
        LDI     1
        PHI     RE
        SEP     R5
LIVESD
        LDI     HIGH (12)
        PHI     RE
        LDI     LOW (12)
        PLO     RE
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     R8
        LDI     6
        PHI     R8
        LDI     216
        PLO     R9
        LBR     ICONS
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
        SEP     R1
        INC     RE
        GLO     RE
        XRI     6
        LBNZ    SD1
        LDI     HIGH (SCORE+1)
        PHI     RA
        LDI     LOW (SCORE+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (EXTRA)
        PHI     RA
        LDI     LOW (EXTRA)
        PLO     RA
        LDN     RA
        XOR
        LBZ     SDX
        LDI     HIGH (SCORE+1)
        PHI     RA
        LDI     LOW (SCORE+1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (EXTRA)
        PHI     RA
        LDI     LOW (EXTRA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    SDX
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    LIVESD
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0828H)
        PHI     RC
        LDI     LOW (0828H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
SDX     SEP     R5
BARDR
        LDI     HIGH (BARD)
        PHI     RA
        LDI     LOW (BARD)
        PLO     RA
        LDN     RA
        LBZ     BDX
        SMI     1
        STR     RA
        LBNZ    BDX
        LDI     HIGH (KILLS)
        PHI     RA
        LDI     LOW (KILLS)
        PLO     RA
        LDN     RA
        SHR
        SHR
        PLO     R8
        LDI     8
        PHI     R8
        LDI     245
        PLO     R9
        LDI     HIGH (20)
        PHI     RE
        LDI     LOW (20)
        PLO     RE
BD1     GLO     R8
        LBZ     BD2
        DEC     R8
        GLO     R9
        LBR     BD3
BD2     LDI     246
BD3     SEP     R1
        INC     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    BD1
BDX     SEP     R5
YEARD
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     LOW YEARS
        PLO     RB
        LDI     HIGH YEARS
        ADCI    0
        PHI     RB
        LDI     HIGH (7)
        PHI     RE
        LDI     LOW (7)
        PLO     RE
        LDI     4
        PLO     R8
YD1     LDA     RB
        ORI     80H
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    YD1
        SEP     R5
HUD
        SEP     R4
        WORD    SCORED
        SEP     R4
        WORD    LIVESD
        SEP     R4
        WORD    YEARD
        LDI     HIGH (BARD)
        PHI     RA
        LDI     LOW (BARD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    BARDR
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (30)
        PHI     RE
        LDI     LOW (30)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (32)
        PHI     RE
        LDI     LOW (32)
        PLO     RE
HU1     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     38
        LBNZ    HU1
        SEP     R5
SETSKY
        LDI     HIGH (SKYV)
        PHI     RA
        LDI     LOW (SKYV)
        PLO     RA
        SEX     RA
        OUT     3
        SEX     R2
        SEP     R5
ERASET
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW ERAT
        PLO     RB
        LDI     HIGH ERAT
        ADCI    0
        PHI     RB
        LDA     RB
        PLO     R7
        LDI     HIGH (SKYV)
        PHI     RA
        LDI     LOW (SKYV)
        PLO     RA
        GLO     R7
        STR     RA
        LDA     RB
        PLO     R7
        LDI     HIGH (ESP)
        PHI     RA
        LDI     LOW (ESP)
        PLO     RA
        GLO     R7
        STR     RA
        LDA     RB
        PLO     R7
        LDI     HIGH (TURNR)
        PHI     RA
        LDI     LOW (TURNR)
        PLO     RA
        GLO     R7
        STR     RA
        LDA     RB
        PLO     R7
        LDI     HIGH (MAXEN)
        PHI     RA
        LDI     LOW (MAXEN)
        PLO     RA
        GLO     R7
        STR     RA
        LDA     RB
        PLO     R7
        LDI     HIGH (FMASK)
        PHI     RA
        LDI     LOW (FMASK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LOOPN)
        PHI     RA
        LDI     LOW (LOOPN)
        PLO     RA
        LDN     RA
        LBZ     ES0
        LDI     HIGH (FMASK)
        PHI     RA
        LDI     LOW (FMASK)
        PLO     RA
        LDN     RA
        SHR
        ORI     7
        PLO     R7
        LDI     HIGH (FMASK)
        PHI     RA
        LDI     LOW (FMASK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MAXEN)
        PHI     RA
        LDI     LOW (MAXEN)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R7
        LDI     HIGH (MAXEN)
        PHI     RA
        LDI     LOW (MAXEN)
        PLO     RA
        GLO     R7
        STR     RA
ES0
        LDI     HIGH (KILLS)
        PHI     RA
        LDI     LOW (KILLS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BOSSDN)
        PHI     RA
        LDI     LOW (BOSSDN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NEN)
        PHI     RA
        LDI     LOW (NEN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        LDI     30
        STR     RA
        LDI     HIGH (TURNC)
        PHI     RA
        LDI     LOW (TURNC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PARAT)
        PHI     RA
        LDI     LOW (PARAT)
        PLO     RA
        LDI     150
        STR     RA
        LDI     HIGH (OT)
        PHI     RD
        LDI     LOW (OT)
        PLO     RD
        LDI     HIGH (30)
        PHI     RE
        LDI     LOW (30)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     18
        PLO     R8
ES1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     1
        STR     RA
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     40
        STR     RA
        SEP     R4
        WORD    RLIM
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        SMI     18
        SHL
        SHL
        ADI     1
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    PLACEAT
        INC     R8
        GLO     R8
        XRI     24
        LBNZ    ES1
        SEP     R5
WARP
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (OT)
        PHI     RD
        LDI     LOW (OT)
        PLO     RD
        LDI     HIGH (30)
        PHI     RE
        LDI     LOW (30)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        SEP     R4
        WORD    DRAW
        SEP     R4
        WORD    QFLUSHW
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDI     48
        STR     RA
WP1
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ANI     7
        ORI     0C0H
        PLO     R7
        LDI     HIGH (SKYV)
        PHI     RA
        LDI     LOW (SKYV)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    SETSKY
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ANI     7
        LBNZ    WP2
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     248
        STR     RA
        LDI     HIGH (5010H)
        PHI     RC
        LDI     LOW (5010H)
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
WP2
        SEP     R4
        WORD    WAITVB
        SEP     R4
        WORD    SNDTICK
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    WP1
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     5
        LBNZ    WP3
        STR     RA
        LDI     HIGH (LOOPN)
        PHI     RA
        LDI     LOW (LOOPN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
WP3
        SEP     R4
        WORD    VIDOFF
        SEP     R4
        WORD    ERALOAD
        SEP     R4
        WORD    ERASET
        SEP     R4
        WORD    VIDON
        SEP     R4
        WORD    SETSKY
        SEP     R4
        WORD    YEARD
        LDI     HIGH (BARD)
        PHI     RA
        LDI     LOW (BARD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    BARDR
BANNER
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     LOW YEARS
        PLO     RB
        LDI     HIGH YEARS
        ADCI    0
        PHI     RB
        LDI     HIGH (2580)
        PHI     RE
        LDI     LOW (2580)
        PLO     RE
        LDI     4
        PLO     R8
BN1     LDA     RB
        ORI     80H
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    BN1
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (2575)
        PHI     RE
        LDI     LOW (2575)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (3087)
        PHI     RE
        LDI     LOW (3087)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    QFLUSHW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (2010H)
        PHI     RC
        LDI     LOW (2010H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
        LDI     90
        SEP     R4
        WORD    WAITN
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (2575)
        PHI     RE
        LDI     LOW (2575)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (3087)
        PHI     RE
        LDI     LOW (3087)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    QFLUSHW
        SEP     R5
ENGINE
        LDI     HIGH (ENGT)
        PHI     RA
        LDI     LOW (ENGT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    ENX
        LDI     HIGH (ENGT)
        PHI     RA
        LDI     LOW (ENGT)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    ENX
        LDI     HIGH (SNDT)
        PHI     RA
        LDI     LOW (SNDT)
        PLO     RA
        LDN     RA
        LBNZ    ENX
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW ENGW
        PLO     RB
        LDI     HIGH ENGW
        ADCI    0
        PHI     RB
        LDA     RB
        PHI     RC
        LDN     RB
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
ENX     SEP     R5
ERALOAD
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW ERAPT
        PLO     RB
        LDI     HIGH ERAPT
        ADCI    0
        PHI     RB
        LDA     RB
        PHI     RC
        LDN     RB
        PLO     RC
        LDI     1
        PLO     RE
        LDI     31
        PLO     R8
        SEP     R4
        WORD    CHPART
        LDI     5BH
        PLO     RE
        LDI     9
        PLO     R8
        SEP     R4
        WORD    CHPART
        SEP     R5
CHPART
        SEP     R4
        WORD    CMEMON
        LDI     8
        PHI     RE
CHP2    LDA     RC
        STR     RB
        INC     RB
        GHI     RE
        SMI     1
        PHI     RE
        LBNZ    CHP2
        SEP     R4
        WORD    CMEMOFF
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    CHPART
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
        LDI     HIGH (TITLETAB)
        PHI     RC
        LDI     LOW (TITLETAB)
        PLO     RC
        SEP     R4
        WORD    CHWR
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
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        LDI     HIGH (270)
        PHI     RE
        LDI     LOW (270)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (771)
        PHI     RE
        LDI     LOW (771)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        LDI     HIGH (1028)
        PHI     RE
        LDI     LOW (1028)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        LDI     HIGH (1283)
        PHI     RE
        LDI     LOW (1283)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        LDI     HIGH (3080)
        PHI     RE
        LDI     LOW (3080)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX31)
        PHI     RB
        LDI     LOW (TX31)
        PLO     RB
        LDI     HIGH (3336)
        PHI     RE
        LDI     LOW (3336)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX32)
        PHI     RB
        LDI     LOW (TX32)
        PLO     RB
        LDI     HIGH (3592)
        PHI     RE
        LDI     LOW (3592)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX33)
        PHI     RB
        LDI     LOW (TX33)
        PLO     RB
        LDI     HIGH (3848)
        PHI     RE
        LDI     LOW (3848)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX34)
        PHI     RB
        LDI     LOW (TX34)
        PLO     RB
        LDI     HIGH (4104)
        PHI     RE
        LDI     LOW (4104)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX35)
        PHI     RB
        LDI     LOW (TX35)
        PLO     RB
        LDI     HIGH (4616)
        PHI     RE
        LDI     LOW (4616)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX36)
        PHI     RB
        LDI     LOW (TX36)
        PLO     RB
        LDI     HIGH (5122)
        PHI     RE
        LDI     LOW (5122)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX37)
        PHI     RB
        LDI     LOW (TX37)
        PLO     RB
        LDI     HIGH (5384)
        PHI     RE
        LDI     LOW (5384)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX38)
        PHI     RB
        LDI     LOW (TX38)
        PLO     RB
        LDI     HIGH (5899)
        PHI     RE
        LDI     LOW (5899)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX39)
        PHI     RB
        LDI     LOW (TX39)
        PLO     RB
        LDI     HIGH (2564)
        PHI     RE
        LDI     LOW (2564)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (1797)
        PHI     RE
        LDI     LOW (1797)
        PLO     RE
        LDI     5
        SEP     R1
        LDI     HIGH (1798)
        PHI     RE
        LDI     LOW (1798)
        PLO     RE
        LDI     6
        SEP     R1
        LDI     HIGH (2053)
        PHI     RE
        LDI     LOW (2053)
        PLO     RE
        LDI     7
        SEP     R1
        LDI     HIGH (2054)
        PHI     RE
        LDI     LOW (2054)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (TX40)
        PHI     RB
        LDI     LOW (TX40)
        PLO     RB
        LDI     HIGH (2571)
        PHI     RE
        LDI     LOW (2571)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (1804)
        PHI     RE
        LDI     LOW (1804)
        PLO     RE
        LDI     137
        SEP     R1
        LDI     HIGH (1805)
        PHI     RE
        LDI     LOW (1805)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (2060)
        PHI     RE
        LDI     LOW (2060)
        PLO     RE
        LDI     139
        SEP     R1
        LDI     HIGH (2061)
        PHI     RE
        LDI     LOW (2061)
        PLO     RE
        LDI     140
        SEP     R1
        LDI     HIGH (TX41)
        PHI     RB
        LDI     LOW (TX41)
        PLO     RB
        LDI     HIGH (2578)
        PHI     RE
        LDI     LOW (2578)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (1811)
        PHI     RE
        LDI     LOW (1811)
        PLO     RE
        LDI     13
        SEP     R1
        LDI     HIGH (1812)
        PHI     RE
        LDI     LOW (1812)
        PLO     RE
        LDI     14
        SEP     R1
        LDI     HIGH (2067)
        PHI     RE
        LDI     LOW (2067)
        PLO     RE
        LDI     15
        SEP     R1
        LDI     HIGH (2068)
        PHI     RE
        LDI     LOW (2068)
        PLO     RE
        LDI     16
        SEP     R1
        LDI     HIGH (TX42)
        PHI     RB
        LDI     LOW (TX42)
        PLO     RB
        LDI     HIGH (2585)
        PHI     RE
        LDI     LOW (2585)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (1818)
        PHI     RE
        LDI     LOW (1818)
        PLO     RE
        LDI     145
        SEP     R1
        LDI     HIGH (1819)
        PHI     RE
        LDI     LOW (1819)
        PLO     RE
        LDI     146
        SEP     R1
        LDI     HIGH (2074)
        PHI     RE
        LDI     LOW (2074)
        PLO     RE
        LDI     147
        SEP     R1
        LDI     HIGH (2075)
        PHI     RE
        LDI     LOW (2075)
        PLO     RE
        LDI     148
        SEP     R1
        LDI     HIGH (TX43)
        PHI     RB
        LDI     LOW (TX43)
        PLO     RB
        LDI     HIGH (2592)
        PHI     RE
        LDI     LOW (2592)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (1825)
        PHI     RE
        LDI     LOW (1825)
        PLO     RE
        LDI     149
        SEP     R1
        LDI     HIGH (1826)
        PHI     RE
        LDI     LOW (1826)
        PLO     RE
        LDI     150
        SEP     R1
        LDI     HIGH (2081)
        PHI     RE
        LDI     LOW (2081)
        PLO     RE
        LDI     151
        SEP     R1
        LDI     HIGH (2082)
        PHI     RE
        LDI     LOW (2082)
        PLO     RE
        LDI     152
        SEP     R1
        LDI     HIGH (1792)
        PHI     RE
        LDI     LOW (1792)
        PLO     RE
        LDI     129
        SEP     R1
        LDI     HIGH (1793)
        PHI     RE
        LDI     LOW (1793)
        PLO     RE
        LDI     130
        SEP     R1
        LDI     HIGH (2048)
        PHI     RE
        LDI     LOW (2048)
        PLO     RE
        LDI     131
        SEP     R1
        LDI     HIGH (2049)
        PHI     RE
        LDI     LOW (2049)
        PLO     RE
        LDI     132
        SEP     R1
        LDI     HIGH (4639)
        PHI     RE
        LDI     LOW (4639)
        PLO     RE
        LDI     153
        SEP     R1
        LDI     HIGH (4640)
        PHI     RE
        LDI     LOW (4640)
        PLO     RE
        LDI     154
        SEP     R1
        LDI     HIGH (4641)
        PHI     RE
        LDI     LOW (4641)
        PLO     RE
        LDI     154
        SEP     R1
        LDI     HIGH (4642)
        PHI     RE
        LDI     LOW (4642)
        PLO     RE
        LDI     155
        SEP     R1
        LDI     HIGH (4895)
        PHI     RE
        LDI     LOW (4895)
        PLO     RE
        LDI     156
        SEP     R1
        LDI     HIGH (4896)
        PHI     RE
        LDI     LOW (4896)
        PLO     RE
        LDI     157
        SEP     R1
        LDI     HIGH (4897)
        PHI     RE
        LDI     LOW (4897)
        PLO     RE
        LDI     158
        SEP     R1
        LDI     HIGH (4898)
        PHI     RE
        LDI     LOW (4898)
        PLO     RE
        LDI     159
        SEP     R1
        LDI     HIGH (4388)
        PHI     RE
        LDI     LOW (4388)
        PLO     RE
        LDI     164
        SEP     R1
        LDI     HIGH (4644)
        PHI     RE
        LDI     LOW (4644)
        PLO     RE
        LDI     166
        SEP     R1
        LDI     HIGH (1566)
        PHI     RE
        LDI     LOW (1566)
        PLO     RE
        LDI     219
        SEP     R1
        LDI     HIGH (1542)
        PHI     RE
        LDI     LOW (1542)
        PLO     RE
        LDI     219
        SEP     R1
        LDI     HIGH (1567)
        PHI     RE
        LDI     LOW (1567)
        PLO     RE
        LDI     220
        SEP     R1
        LDI     HIGH (1543)
        PHI     RE
        LDI     LOW (1543)
        PLO     RE
        LDI     220
        SEP     R1
        LDI     HIGH (1568)
        PHI     RE
        LDI     LOW (1568)
        PLO     RE
        LDI     221
        SEP     R1
        LDI     HIGH (1544)
        PHI     RE
        LDI     LOW (1544)
        PLO     RE
        LDI     221
        SEP     R1
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (5904)
        PHI     RE
        LDI     LOW (5904)
        PLO     RE
TI1     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     22
        LBNZ    TI1
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
        LDI     HIGH (SKYV)
        PHI     RA
        LDI     LOW (SKYV)
        PLO     RA
        LDI     192
        STR     RA
        SEP     R4
        WORD    SETSKY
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
        SEP     R4
        WORD    SILENCE
        SEP     R4
        WORD    VIDOFF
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
        LDI     HIGH (ERA)
        PHI     RA
        LDI     LOW (ERA)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LOOPN)
        PHI     RA
        LDI     LOW (LOOPN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (EXTRA)
        PHI     RA
        LDI     LOW (EXTRA)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (AUTOF)
        PHI     RA
        LDI     LOW (AUTOF)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (WARPT)
        PHI     RA
        LDI     LOW (WARPT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ENGT)
        PHI     RA
        LDI     LOW (ENGT)
        PLO     RA
        LDI     3
        STR     RA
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
        LDI     HIGH (GAMETAB)
        PHI     RC
        LDI     LOW (GAMETAB)
        PLO     RC
        SEP     R4
        WORD    CHWR
        SEP     R4
        WORD    ERALOAD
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
        SEP     R4
        WORD    ERASET
        SEP     R4
        WORD    HUD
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
        SEP     R4
        WORD    SETSKY
        SEP     R4
        WORD    BANNER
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
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD9
        LDN     RA
        LBZ     TKX9
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX9
TKD9    LDI     1
        STR     RA
TKX9
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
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
        B1      TKD10
        LDN     RA
        LBZ     TKX10
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX10
TKD10    LDI     1
        STR     RA
TKX10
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
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     1
        STR     RA
        LBR     MN1
MK3     GLO     R9
        ANI     0DFH
        XRI     'A'
        LBNZ    MK4
        LDI     HIGH (AUTOF)
        PHI     RA
        LDI     LOW (AUTOF)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LBR     MN1
MK4     GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    MN0A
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
MN0A    GLO     R9
        PLO     R7
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        GLO     R7
        STR     RA
MN1
        LDI     HIGH (FCNT)
        PHI     RA
        LDI     LOW (FCNT)
        PLO     RA
        LDN     RA
        SMI     4
        LBNF    MAINW
        STR     RA
        SMI     4
        LBNF    MN1C
        LDI     3
        STR     RA
MN1C
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBZ     MN2
        SMI     1
        STR     RA
MN2
        SEP     R4
        WORD    SHIPRUN
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD11
        LDN     RA
        LBZ     TKX11
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX11
TKD11    LDI     1
        STR     RA
TKX11
        SEP     R4
        WORD    SPAWN
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD12
        LDN     RA
        LBZ     TKX12
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX12
TKD12    LDI     1
        STR     RA
TKX12
        SEP     R4
        WORD    WORLD
        LDI     HIGH (LASTD)
        PHI     RA
        LDI     LOW (LASTD)
        PLO     RA
        B1      TKD13
        LDN     RA
        LBZ     TKX13
        LDI     0
        STR     RA
        INC     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     TKX13
TKD13    LDI     1
        STR     RA
TKX13
        SEP     R4
        WORD    DRAW
        SEP     R4
        WORD    SCORED
        SEP     R4
        WORD    BARDR
        SEP     R4
        WORD    ENGINE
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBZ     MN5
        SMI     1
        STR     RA
        LBNZ    MN5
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
        LDI     HIGH (OT)
        PHI     RD
        LDI     LOW (OT)
        PLO     RD
        LDI     HIGH (18)
        PHI     RE
        LDI     LOW (18)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (NEN)
        PHI     RA
        LDI     LOW (NEN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPAWNT)
        PHI     RA
        LDI     LOW (SPAWNT)
        PLO     RA
        LDI     25
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     30
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (1028H)
        PHI     RC
        LDI     LOW (1028H)
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
MN5
        LDI     HIGH (WARPT)
        PHI     RA
        LDI     LOW (WARPT)
        PLO     RA
        LDN     RA
        LBZ     MAINW
        SMI     1
        STR     RA
        LBNZ    MAINW
        SEP     R4
        WORD    WARP
        LBR     MAIN
GAMEOVER
        LDI     HIGH (TX44)
        PHI     RB
        LDI     LOW (TX44)
        PLO     RB
        LDI     HIGH (2831)
        PHI     RE
        LDI     LOW (2831)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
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
SHIPCH  BYTE    0A2H, 0A3H, 0A4H, 0A5H, 0A6H, 0A7H, 0A8H, 0A9H, 0AAH, 0ABH, 0ACH, 0ADH, 0AFH, 0BAH, 0BBH, 0BCH
        BYTE    0BDH, 0BEH, 0BFH, 0C0H, 0C2H, 0C3H, 0C6H, 0CAH, 0CBH, 0CCH, 0CEH, 0D0H, 0D1H, 0D3H, 0D5H, 0D7H
ENCH    BYTE    001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 00AH, 00BH, 00CH, 00DH, 00EH, 00FH, 010H
        BYTE    011H, 012H, 013H, 014H, 015H, 016H, 017H, 018H, 019H, 01AH, 01BH, 01CH, 01DH, 01EH, 01FH, 05BH
        BYTE    081H, 082H, 083H, 084H, 085H, 086H, 087H, 088H, 089H, 08AH, 08BH, 08CH, 08DH, 08EH, 08FH, 090H
        BYTE    091H, 092H, 093H, 094H, 095H, 096H, 097H, 098H, 099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09FH, 0DBH
        BYTE    001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 00AH, 00BH, 00CH, 00DH, 00EH, 00FH, 010H
        BYTE    011H, 012H, 013H, 014H, 015H, 016H, 017H, 018H, 019H, 01AH, 01BH, 01CH, 01DH, 01EH, 01FH, 05BH
        BYTE    081H, 082H, 083H, 084H, 085H, 086H, 087H, 088H, 089H, 08AH, 08BH, 08CH, 08DH, 08EH, 08FH, 090H
        BYTE    091H, 092H, 093H, 094H, 095H, 096H, 097H, 098H, 099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09FH, 0DBH
        BYTE    081H, 082H, 083H, 084H, 085H, 086H, 087H, 088H, 089H, 08AH, 08BH, 08CH, 08DH, 08EH, 08FH, 090H
        BYTE    091H, 092H, 093H, 094H, 095H, 096H, 097H, 098H, 099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09FH, 0DBH
SHOTQ   BYTE    0DAH, 0E4H, 0E5H, 0E6H
EBULQ   BYTE    0E7H, 0E8H, 0E9H, 0EAH
BOOMA   BYTE    0EBH, 0ECH, 0EDH, 0EEH
BOOMB   BYTE    0EFH, 0F0H, 0F1H, 0F2H
SHOTP   BYTE    013H, 0FAH, 009H, 0FAH, 014H, 0C2H, 00AH, 045H, 015H, 014H, 00AH, 0FAH, 014H, 0C2H, 00BH, 0AFH
        BYTE    013H, 0FAH, 00BH, 0FAH, 013H, 033H, 00BH, 0AFH, 012H, 0E1H, 00AH, 0FAH, 013H, 033H, 00AH, 045H
ERAPT
        WORD    ERACH+0
        WORD    ERACH+320
        WORD    ERACH+640
        WORD    ERACH+960
        WORD    ERACH+1280
ERACH
        BYTE    080H, 083H, 083H, 081H, 0BFH, 0BFH, 081H, 081H, 080H, 0B0H, 0B0H, 0A0H, 0BFH, 0BFH, 0A0H, 0A0H
        BYTE    09FH, 09FH, 081H, 081H, 087H, 083H, 080H, 080H, 0BEH, 0BEH, 0A0H, 0A0H, 0B8H, 0B0H, 080H, 080H
        BYTE    080H, 080H, 086H, 083H, 081H, 098H, 08CH, 087H, 080H, 080H, 08CH, 086H, 0BFH, 0BDH, 0BCH, 0BCH
        BYTE    083H, 097H, 09EH, 08CH, 086H, 080H, 080H, 080H, 0A6H, 0A3H, 0B1H, 098H, 088H, 080H, 080H, 080H
        BYTE    080H, 080H, 080H, 083H, 083H, 093H, 0B3H, 0BFH, 080H, 080H, 08CH, 08CH, 08CH, 08CH, 08DH, 0BFH
        BYTE    0BFH, 0B3H, 093H, 083H, 083H, 080H, 080H, 080H, 0BFH, 08DH, 08CH, 08CH, 08CH, 08CH, 080H, 080H
        BYTE    080H, 080H, 080H, 086H, 08CH, 09EH, 097H, 083H, 080H, 080H, 080H, 088H, 098H, 0B1H, 0A3H, 0A6H
        BYTE    087H, 08CH, 098H, 081H, 083H, 086H, 080H, 080H, 0BCH, 0BCH, 0BDH, 0BFH, 086H, 08CH, 080H, 080H
        BYTE    080H, 080H, 083H, 087H, 081H, 081H, 09FH, 09FH, 080H, 080H, 0B0H, 0B8H, 0A0H, 0A0H, 0BEH, 0BEH
        BYTE    081H, 081H, 0BFH, 0BFH, 081H, 083H, 083H, 080H, 0A0H, 0A0H, 0BFH, 0BFH, 0A0H, 0B0H, 0B0H, 080H
        BYTE    080H, 080H, 080H, 084H, 086H, 0A3H, 0B1H, 099H, 080H, 080H, 080H, 098H, 08CH, 09EH, 0BAH, 0B0H
        BYTE    08FH, 08FH, 0AFH, 0BFH, 098H, 08CH, 080H, 080H, 0B8H, 08CH, 086H, 0A0H, 0B0H, 098H, 080H, 080H
        BYTE    080H, 080H, 08CH, 08CH, 08CH, 08CH, 0ACH, 0BFH, 080H, 080H, 080H, 0B0H, 0B0H, 0B2H, 0B3H, 0BFH
        BYTE    0BFH, 0ACH, 08CH, 08CH, 08CH, 08CH, 080H, 080H, 0BFH, 0B3H, 0B2H, 0B0H, 0B0H, 080H, 080H, 080H
        BYTE    080H, 080H, 08CH, 098H, 0BFH, 0AFH, 08FH, 08FH, 080H, 080H, 098H, 0B0H, 0A0H, 086H, 08CH, 0B8H
        BYTE    099H, 0B1H, 0A3H, 086H, 084H, 080H, 080H, 080H, 0B0H, 0BAH, 09EH, 08CH, 098H, 080H, 080H, 080H
        BYTE    000H, 000H, 000H, 080H, 0A3H, 0B7H, 0BFH, 037H, 000H, 000H, 000H, 0BFH, 0BFH, 0BFH, 0BFH, 03FH
        BYTE    000H, 000H, 000H, 0BFH, 0BFH, 0BFH, 0BFH, 03FH, 000H, 000H, 000H, 0B0H, 0BEH, 0BFH, 0BFH, 03FH
        BYTE    0A3H, 080H, 080H, 080H, 080H, 0C0H, 0C0H, 0C0H, 0BFH, 0BFH, 083H, 082H, 083H, 0C0H, 0C0H, 0C0H
        BYTE    0BFH, 0BFH, 0BCH, 084H, 0BCH, 0C0H, 0C0H, 0C0H, 0BEH, 0B0H, 080H, 080H, 080H, 0C0H, 0C0H, 0C0H
        BYTE    000H, 000H, 001H, 001H, 001H, 003H, 003H, 03FH, 000H, 000H, 020H, 020H, 020H, 030H, 030H, 03FH
        BYTE    03FH, 03FH, 001H, 001H, 007H, 003H, 000H, 000H, 03FH, 03EH, 020H, 020H, 038H, 030H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 018H, 01CH, 00FH, 007H, 000H, 000H, 000H, 004H, 00EH, 03CH, 038H, 038H
        BYTE    007H, 03FH, 01FH, 01EH, 00EH, 002H, 000H, 000H, 030H, 030H, 038H, 01CH, 00CH, 000H, 000H, 000H
        BYTE    000H, 000H, 003H, 003H, 003H, 013H, 033H, 03FH, 000H, 000H, 020H, 020H, 020H, 020H, 038H, 03FH
        BYTE    03FH, 033H, 013H, 003H, 003H, 001H, 000H, 000H, 03FH, 038H, 020H, 020H, 020H, 020H, 000H, 000H
        BYTE    000H, 000H, 002H, 00EH, 01EH, 01FH, 03FH, 007H, 000H, 000H, 000H, 00CH, 01CH, 038H, 030H, 030H
        BYTE    007H, 00FH, 01CH, 018H, 000H, 000H, 000H, 000H, 038H, 038H, 03CH, 00EH, 004H, 000H, 000H, 000H
        BYTE    000H, 000H, 003H, 007H, 001H, 001H, 01FH, 03FH, 000H, 000H, 030H, 038H, 020H, 020H, 03FH, 03FH
        BYTE    03FH, 003H, 003H, 001H, 001H, 001H, 000H, 000H, 03FH, 030H, 030H, 020H, 020H, 020H, 000H, 000H
        BYTE    000H, 000H, 000H, 00CH, 00EH, 007H, 003H, 003H, 000H, 000H, 010H, 01CH, 01EH, 03EH, 03FH, 038H
        BYTE    007H, 007H, 00FH, 01CH, 008H, 000H, 000H, 000H, 038H, 03CH, 00EH, 006H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 001H, 001H, 001H, 001H, 007H, 03FH, 000H, 000H, 020H, 030H, 030H, 032H, 033H, 03FH
        BYTE    03FH, 007H, 001H, 001H, 001H, 001H, 000H, 000H, 03FH, 033H, 032H, 030H, 030H, 030H, 000H, 000H
        BYTE    000H, 000H, 000H, 008H, 01CH, 00FH, 007H, 007H, 000H, 000H, 000H, 000H, 006H, 00EH, 03CH, 038H
        BYTE    003H, 003H, 007H, 00EH, 00CH, 000H, 000H, 000H, 038H, 03FH, 03EH, 01EH, 01CH, 010H, 000H, 000H
        BYTE    000H, 000H, 000H, 058H, 05CH, 05EH, 05FH, 07FH, 000H, 000H, 000H, 040H, 040H, 040H, 07FH, 07FH
        BYTE    000H, 000H, 000H, 040H, 040H, 040H, 07FH, 07FH, 000H, 000H, 000H, 040H, 040H, 07CH, 07EH, 07FH
        BYTE    05FH, 040H, 040H, 040H, 040H, 040H, 040H, 040H, 07FH, 043H, 040H, 040H, 040H, 040H, 040H, 040H
        BYTE    07FH, 07FH, 04FH, 046H, 040H, 040H, 040H, 040H, 07EH, 070H, 040H, 040H, 040H, 040H, 040H, 040H
        BYTE    040H, 040H, 058H, 04DH, 047H, 043H, 043H, 043H, 040H, 040H, 046H, 06CH, 078H, 070H, 070H, 070H
        BYTE    047H, 04DH, 059H, 041H, 041H, 043H, 040H, 040H, 078H, 06CH, 066H, 060H, 060H, 070H, 040H, 040H
        BYTE    040H, 040H, 040H, 040H, 040H, 041H, 05FH, 05FH, 050H, 070H, 070H, 070H, 078H, 07CH, 07FH, 07FH
        BYTE    043H, 043H, 044H, 058H, 048H, 040H, 040H, 040H, 078H, 070H, 070H, 070H, 070H, 040H, 040H, 040H
        BYTE    040H, 040H, 040H, 044H, 046H, 043H, 061H, 07FH, 040H, 040H, 040H, 041H, 043H, 046H, 07CH, 07EH
        BYTE    07FH, 061H, 043H, 046H, 044H, 040H, 040H, 040H, 07EH, 07CH, 046H, 043H, 041H, 040H, 040H, 040H
        BYTE    040H, 040H, 040H, 048H, 058H, 044H, 043H, 043H, 040H, 040H, 040H, 070H, 070H, 070H, 070H, 078H
        BYTE    05FH, 05FH, 041H, 040H, 040H, 040H, 040H, 040H, 07FH, 07FH, 07CH, 078H, 070H, 070H, 070H, 050H
        BYTE    040H, 040H, 043H, 041H, 041H, 059H, 04DH, 047H, 040H, 040H, 070H, 060H, 060H, 066H, 06CH, 078H
        BYTE    043H, 043H, 043H, 047H, 04DH, 058H, 040H, 040H, 070H, 070H, 070H, 078H, 06CH, 046H, 040H, 040H
        BYTE    040H, 040H, 040H, 043H, 043H, 043H, 043H, 047H, 040H, 040H, 040H, 044H, 046H, 048H, 070H, 070H
        BYTE    07FH, 07FH, 04FH, 047H, 043H, 043H, 043H, 042H, 07EH, 07EH, 060H, 040H, 040H, 040H, 040H, 040H
        BYTE    040H, 040H, 040H, 060H, 070H, 058H, 04FH, 05FH, 040H, 040H, 040H, 048H, 058H, 070H, 061H, 07FH
        BYTE    05FH, 04FH, 058H, 070H, 060H, 040H, 040H, 040H, 07FH, 061H, 070H, 058H, 048H, 040H, 040H, 040H
        BYTE    042H, 043H, 043H, 043H, 047H, 04FH, 07FH, 07FH, 040H, 040H, 040H, 040H, 040H, 060H, 07EH, 07EH
        BYTE    047H, 043H, 043H, 043H, 043H, 040H, 040H, 040H, 070H, 070H, 048H, 046H, 044H, 040H, 040H, 040H
        BYTE    000H, 000H, 000H, 000H, 0FFH, 043H, 04FH, 05FH, 000H, 000H, 000H, 000H, 0F0H, 040H, 07FH, 07FH
        BYTE    000H, 000H, 000H, 000H, 0C7H, 040H, 07FH, 07FH, 000H, 000H, 000H, 000H, 0FFH, 070H, 07CH, 07EH
        BYTE    07FH, 05EH, 04CH, 05EH, 040H, 040H, 040H, 040H, 07FH, 05FH, 040H, 040H, 040H, 040H, 040H, 040H
        BYTE    07FH, 07EH, 040H, 041H, 040H, 040H, 040H, 040H, 07FH, 05EH, 070H, 078H, 040H, 040H, 040H, 040H
        BYTE    0C0H, 0C0H, 0C0H, 0C1H, 0C1H, 0C3H, 0C3H, 0C7H, 0C0H, 0C0H, 0C0H, 0E0H, 0E0H, 0F0H, 0F0H, 0F8H
        BYTE    0CFH, 0DFH, 0FFH, 0FFH, 0C3H, 0C7H, 0C0H, 0C0H, 0FCH, 0FEH, 0FFH, 0FFH, 0F0H, 0F8H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CFH, 0FFH, 0FFH, 0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0FCH, 0F8H, 0F8H
        BYTE    0DFH, 0CFH, 0FFH, 0DFH, 0CDH, 0C4H, 0C0H, 0C0H, 0F8H, 0F8H, 0F8H, 0F8H, 0F0H, 0F0H, 0F0H, 0C0H
        BYTE    0C0H, 0C0H, 0CCH, 0CEH, 0CFH, 0EFH, 0FFH, 0FFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0E0H, 0F8H, 0FEH
        BYTE    0FFH, 0FFH, 0EFH, 0CFH, 0CEH, 0CCH, 0C0H, 0C0H, 0FEH, 0F8H, 0E0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C4H, 0CDH, 0DFH, 0FFH, 0CFH, 0DFH, 0C0H, 0F0H, 0F0H, 0F0H, 0F8H, 0F8H, 0F8H, 0F8H
        BYTE    0FFH, 0FFH, 0CFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0F8H, 0F8H, 0FCH, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C7H, 0C3H, 0FFH, 0FFH, 0DFH, 0CFH, 0C0H, 0C0H, 0F8H, 0F0H, 0FFH, 0FFH, 0FEH, 0FCH
        BYTE    0C7H, 0C3H, 0C3H, 0C1H, 0C1H, 0C0H, 0C0H, 0C0H, 0F8H, 0F0H, 0F0H, 0E0H, 0E0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C3H, 0C3H, 0C3H, 0C7H, 0C7H, 0C7H, 0C7H, 0C0H, 0C0H, 0C8H, 0ECH, 0FEH, 0FFH, 0FCH, 0FEH
        BYTE    0C7H, 0C7H, 0CFH, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H, 0FFH, 0FFH, 0FCH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C1H, 0C7H, 0DFH, 0C0H, 0C0H, 0CCH, 0DCH, 0FCH, 0FDH, 0FFH, 0FFH
        BYTE    0DFH, 0C7H, 0C1H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FFH, 0FFH, 0FDH, 0FCH, 0DCH, 0CCH, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0CFH, 0C7H, 0C7H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FCH, 0FFH, 0FFH
        BYTE    0C7H, 0C7H, 0C7H, 0C7H, 0C3H, 0C3H, 0C3H, 0C0H, 0FEH, 0FCH, 0FFH, 0FEH, 0ECH, 0C8H, 0C0H, 0C0H
        BYTE    000H, 000H, 000H, 000H, 0CCH, 0DCH, 0FEH, 0FFH, 000H, 000H, 000H, 000H, 0C0H, 0C0H, 0C0H, 0FFH
        BYTE    000H, 000H, 000H, 000H, 0C0H, 0C0H, 0C0H, 0FFH, 000H, 000H, 000H, 000H, 0C0H, 0C0H, 0C0H, 0FFH
        BYTE    0FFH, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FFH, 0DFH, 0F1H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0FFH, 0E3H, 0E0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    040H, 040H, 043H, 04FH, 05FH, 058H, 079H, 07BH, 040H, 040H, 070H, 07CH, 07EH, 046H, 067H, 077H
        BYTE    07BH, 079H, 058H, 05FH, 04FH, 043H, 040H, 040H, 077H, 067H, 046H, 07EH, 07CH, 070H, 040H, 040H
        BYTE    040H, 040H, 043H, 04FH, 05FH, 05CH, 079H, 07BH, 040H, 040H, 070H, 07CH, 07EH, 04EH, 067H, 077H
        BYTE    07BH, 079H, 05CH, 05FH, 04FH, 043H, 040H, 040H, 077H, 067H, 04EH, 07EH, 07CH, 070H, 040H, 040H
        BYTE    040H, 040H, 043H, 04FH, 05FH, 058H, 079H, 07BH, 040H, 040H, 070H, 07CH, 07EH, 046H, 067H, 077H
        BYTE    07BH, 079H, 058H, 05FH, 04FH, 043H, 040H, 040H, 077H, 067H, 046H, 07EH, 07CH, 070H, 040H, 040H
        BYTE    040H, 040H, 043H, 04FH, 05FH, 05CH, 079H, 07BH, 040H, 040H, 070H, 07CH, 07EH, 04EH, 067H, 077H
        BYTE    07BH, 079H, 05CH, 05FH, 04FH, 043H, 040H, 040H, 077H, 067H, 04EH, 07EH, 07CH, 070H, 040H, 040H
        BYTE    040H, 040H, 043H, 04FH, 05FH, 058H, 079H, 07BH, 040H, 040H, 070H, 07CH, 07EH, 046H, 067H, 077H
        BYTE    07BH, 079H, 058H, 05FH, 04FH, 043H, 040H, 040H, 077H, 067H, 046H, 07EH, 07CH, 070H, 040H, 040H
        BYTE    040H, 040H, 043H, 04FH, 05FH, 05CH, 079H, 07BH, 040H, 040H, 070H, 07CH, 07EH, 04EH, 067H, 077H
        BYTE    07BH, 079H, 05CH, 05FH, 04FH, 043H, 040H, 040H, 077H, 067H, 04EH, 07EH, 07CH, 070H, 040H, 040H
        BYTE    040H, 040H, 043H, 04FH, 05FH, 058H, 079H, 07BH, 040H, 040H, 070H, 07CH, 07EH, 046H, 067H, 077H
        BYTE    07BH, 079H, 058H, 05FH, 04FH, 043H, 040H, 040H, 077H, 067H, 046H, 07EH, 07CH, 070H, 040H, 040H
        BYTE    040H, 040H, 043H, 04FH, 05FH, 05CH, 079H, 07BH, 040H, 040H, 070H, 07CH, 07EH, 04EH, 067H, 077H
        BYTE    07BH, 079H, 05CH, 05FH, 04FH, 043H, 040H, 040H, 077H, 067H, 04EH, 07EH, 07CH, 070H, 040H, 040H
        BYTE    000H, 000H, 000H, 000H, 0C0H, 0C1H, 0C7H, 0BFH, 000H, 000H, 000H, 000H, 0CFH, 0FFH, 0FFH, 0BFH
        BYTE    000H, 000H, 000H, 000H, 0FCH, 0FFH, 0FFH, 0BFH, 000H, 000H, 000H, 000H, 0C0H, 0E0H, 0F8H, 0BFH
        BYTE    02DH, 0BFH, 0C7H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 02DH, 0BFH, 0FFH, 0F1H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    02DH, 0BFH, 0FFH, 0E3H, 0C0H, 0C0H, 0C0H, 0C0H, 02DH, 0BFH, 0F8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
BOSSCH  BYTE    0DCH, 0DDH, 0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H, 05CH, 05DH, 05EH, 05FH, 060H, 061H, 062H, 063H
        BYTE    0DCH, 0DDH, 0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H, 05CH, 05DH, 05EH, 05FH, 060H, 061H, 062H, 063H
        BYTE    0DCH, 0DDH, 0DEH, 0DFH, 0E0H, 0E1H, 0E2H, 0E3H
CLCH    BYTE    0F7H, 0F8H, 0F9H, 0F7H, 0F8H, 0F9H, 0F7H, 0F8H, 0F9H, 07AH, 07BH, 07CH, 0FDH, 07EH, 0FFH
NPVT    BYTE    000H, 000H, 000H, 034H, 0FFH, 0CFH, 000H, 025H, 0FFH, 0BAH, 000H, 000H, 0FFH, 0CFH, 0FFH, 0DBH
        BYTE    000H, 000H, 0FFH, 0CCH, 000H, 031H, 0FFH, 0DBH, 000H, 046H, 000H, 000H, 000H, 031H, 000H, 025H
SHOTT   BYTE    000H, 000H, 0FFH, 044H, 000H, 0B1H, 0FFH, 07BH, 000H, 0FAH, 000H, 000H, 000H, 0B1H, 000H, 085H
        BYTE    000H, 000H, 000H, 0BCH, 0FFH, 04FH, 000H, 085H, 0FFH, 006H, 000H, 000H, 0FFH, 04FH, 0FFH, 07BH
BVT     BYTE    000H, 000H, 0FFH, 0AEH, 000H, 04EH, 0FFH, 0C6H, 000H, 06EH, 000H, 000H, 000H, 04EH, 000H, 03AH
        BYTE    000H, 000H, 000H, 052H, 0FFH, 0B2H, 000H, 03AH, 0FFH, 092H, 000H, 000H, 0FFH, 0B2H, 0FFH, 0C6H
EVT     BYTE    000H, 000H, 0FFH, 0C6H, 000H, 037H, 0FFH, 0D7H, 000H, 04EH, 000H, 000H, 000H, 037H, 000H, 029H
        BYTE    000H, 000H, 000H, 03AH, 0FFH, 0C9H, 000H, 029H, 0FFH, 0B2H, 000H, 000H, 0FFH, 0C9H, 0FFH, 0D7H
        BYTE    000H, 000H, 0FFH, 0BEH, 000H, 03EH, 0FFH, 0D1H, 000H, 058H, 000H, 000H, 000H, 03EH, 000H, 02FH
        BYTE    000H, 000H, 000H, 042H, 0FFH, 0C2H, 000H, 02FH, 0FFH, 0A8H, 000H, 000H, 0FFH, 0C2H, 0FFH, 0D1H
        BYTE    000H, 000H, 0FFH, 0B6H, 000H, 045H, 0FFH, 0CCH, 000H, 062H, 000H, 000H, 000H, 045H, 000H, 034H
        BYTE    000H, 000H, 000H, 04AH, 0FFH, 0BBH, 000H, 034H, 0FFH, 09EH, 000H, 000H, 0FFH, 0BBH, 0FFH, 0CCH
        BYTE    000H, 000H, 0FFH, 0AFH, 000H, 04CH, 0FFH, 0C7H, 000H, 06CH, 000H, 000H, 000H, 04CH, 000H, 039H
        BYTE    000H, 000H, 000H, 051H, 0FFH, 0B4H, 000H, 039H, 0FFH, 094H, 000H, 000H, 0FFH, 0B4H, 0FFH, 0C7H
        BYTE    000H, 000H, 0FFH, 0A8H, 000H, 053H, 0FFH, 0C1H, 000H, 076H, 000H, 000H, 000H, 053H, 000H, 03FH
        BYTE    000H, 000H, 000H, 058H, 0FFH, 0ADH, 000H, 03FH, 0FFH, 08AH, 000H, 000H, 0FFH, 0ADH, 0FFH, 0C1H
BOSSV   BYTE    000H, 02DH, 000H, 000H
PARAV   BYTE    000H, 000H, 000H, 016H
ERAT    BYTE    0C2H, 000H, 007H, 004H, 07FH, 000H, 000H, 000H, 0C3H, 020H, 006H, 005H, 03FH, 000H, 000H, 000H
        BYTE    0C1H, 040H, 005H, 005H, 03FH, 000H, 000H, 000H, 0C0H, 060H, 005H, 006H, 01FH, 000H, 000H, 000H
        BYTE    0C0H, 080H, 004H, 006H, 01FH, 000H, 000H, 000H
YEARS   BYTE    031H, 039H, 031H, 030H, 031H, 039H, 034H, 030H, 031H, 039H, 037H, 030H, 031H, 039H, 038H, 033H
        BYTE    032H, 030H, 030H, 031H
ENGW    BYTE    07EH, 028H, 070H, 028H, 064H, 028H, 050H, 028H, 038H, 028H
TUNE    BYTE    0
TX5      TEXT    "  1000  "
        BYTE    0
TX21     TEXT    "HI"
        BYTE    0
TX22     TEXT    "A.D."
        BYTE    0
TX23     TEXT    "GET READY"
        BYTE    0
TX24     TEXT    "         "
        BYTE    0
TX25     TEXT    "         "
        BYTE    0
TX26     TEXT    "TIME  PILOT"
        BYTE    0
TX27     TEXT    "FLY THROUGH TIME FROM 1910 TO 2001"
        BYTE    0
TX28     TEXT    "DOWN 32 PLANES TO CALL THE BOSS"
        BYTE    0
TX29     TEXT    "DESTROY THE BOSS TO JUMP IN TIME"
        BYTE    0
TX30     TEXT    "LEFT RIGHT  TURN"
        BYTE    0
TX31     TEXT    "SPACE       FIRE"
        BYTE    0
TX32     TEXT    "A           AUTO FIRE ON/OFF"
        BYTE    0
TX33     TEXT    "M           SOUND ON/OFF"
        BYTE    0
TX34     TEXT    "ESC         QUIT"
        BYTE    0
TX35     TEXT    "SPACE       START"
        BYTE    0
TX36     TEXT    "PLANE 100  BOSS 3000  PARACHUTE 1000"
        BYTE    0
TX37     TEXT    "EXTRA PLANE EVERY 10000"
        BYTE    0
TX38     TEXT    "HIGH"
        BYTE    0
TX39     TEXT    "1910"
        BYTE    0
TX40     TEXT    "1940"
        BYTE    0
TX41     TEXT    "1970"
        BYTE    0
TX42     TEXT    "1983"
        BYTE    0
TX43     TEXT    "2001"
        BYTE    0
TX44     TEXT    "GAME  OVER"
        BYTE    0
CHTAB
TITLETAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 080H, 080H, 081H, 081H, 081H, 099H, 09FH, 0BFH
        BYTE    080H, 080H, 0B0H, 0B0H, 0B0H, 0B0H, 0B8H, 0BFH, 0BFH, 09FH, 099H, 081H, 081H, 081H, 080H, 080H
        BYTE    0BFH, 0B8H, 0B0H, 0B0H, 0B0H, 0B0H, 080H, 080H, 080H, 080H, 08CH, 08CH, 08CH, 08CH, 0ACH, 0BFH
        BYTE    080H, 080H, 080H, 0B0H, 0B0H, 0B2H, 0B3H, 0BFH, 0BFH, 0ACH, 08CH, 08CH, 08CH, 08CH, 080H, 080H
        BYTE    0BFH, 0B3H, 0B2H, 0B0H, 0B0H, 080H, 080H, 080H, 000H, 000H, 001H, 001H, 001H, 001H, 007H, 03FH
        BYTE    000H, 000H, 020H, 030H, 030H, 032H, 033H, 03FH, 03FH, 007H, 001H, 001H, 001H, 001H, 000H, 000H
        BYTE    03FH, 033H, 032H, 030H, 030H, 030H, 000H, 000H, 040H, 040H, 040H, 060H, 070H, 058H, 04FH, 05FH
        BYTE    040H, 040H, 040H, 048H, 058H, 070H, 061H, 07FH, 05FH, 04FH, 058H, 070H, 060H, 040H, 040H, 040H
        BYTE    07FH, 061H, 070H, 058H, 048H, 040H, 040H, 040H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C1H, 0C7H, 0DFH
        BYTE    0C0H, 0C0H, 0CCH, 0DCH, 0FCH, 0FDH, 0FFH, 0FFH, 0DFH, 0C7H, 0C1H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0FFH, 0FFH, 0FDH, 0FCH, 0DCH, 0CCH, 0C0H, 0C0H, 040H, 040H, 043H, 04FH, 05FH, 058H, 079H, 07BH
        BYTE    040H, 040H, 070H, 07CH, 07EH, 046H, 067H, 077H, 07BH, 079H, 058H, 05FH, 04FH, 043H, 040H, 040H
        BYTE    077H, 067H, 046H, 07EH, 07CH, 070H, 040H, 040H, 000H, 000H, 000H, 080H, 0A3H, 0B7H, 0BFH, 037H
        BYTE    000H, 000H, 000H, 0BFH, 0BFH, 0BFH, 0BFH, 03FH, 000H, 000H, 000H, 0B0H, 0BEH, 0BFH, 0BFH, 03FH
        BYTE    0A3H, 080H, 080H, 080H, 080H, 0C0H, 0C0H, 0C0H, 0BFH, 0BFH, 083H, 082H, 083H, 0C0H, 0C0H, 0C0H
        BYTE    0BFH, 0BFH, 0BCH, 084H, 0BCH, 0C0H, 0C0H, 0C0H, 0BEH, 0B0H, 080H, 080H, 080H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    0CAH, 0CAH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CAH, 0CAH, 0DFH, 0CAH, 0DFH, 0CAH, 0CAH, 0C0H
        BYTE    0DEH, 0FFH, 0E1H, 0E1H, 0D2H, 0CCH, 0CCH, 0C0H, 0D8H, 0D9H, 0C2H, 0C4H, 0C8H, 0D3H, 0C3H, 0C0H
        BYTE    08CH, 09EH, 0ADH, 08CH, 092H, 092H, 080H, 080H, 0C4H, 0C4H, 0C8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 0C3H, 0CFH, 0DFH, 0FFH, 0DFH, 0C7H, 0C0H, 0C0H
        BYTE    0F8H, 0FEH, 0FFH, 0FFH, 0FFH, 0FFH, 0C0H, 0C0H, 0C0H, 0DCH, 0FEH, 0FFH, 0FEH, 0F0H, 0C0H, 0C0H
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
GAMETAB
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
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    080H, 083H, 081H, 081H, 081H, 083H, 0BFH, 0BFH, 080H, 0B0H, 0A0H, 0A0H, 0A0H, 0B0H, 0BFH, 0BFH
        BYTE    0BFH, 083H, 083H, 087H, 087H, 081H, 080H, 080H, 0BFH, 0B0H, 0B0H, 0B8H, 0B8H, 0A0H, 080H, 080H
        BYTE    080H, 080H, 080H, 08CH, 08EH, 08FH, 087H, 083H, 080H, 080H, 084H, 086H, 08FH, 0BCH, 0B8H, 0B8H
        BYTE    083H, 0BFH, 09EH, 09EH, 08EH, 082H, 080H, 080H, 0B8H, 0BCH, 09EH, 08EH, 080H, 080H, 080H, 080H
        BYTE    080H, 080H, 081H, 081H, 081H, 099H, 09FH, 0BFH, 080H, 080H, 0B0H, 0B0H, 0B0H, 0B0H, 0B8H, 0BFH
        BYTE    0BFH, 09FH, 099H, 081H, 081H, 081H, 080H, 080H, 0BFH, 0B8H, 0B0H, 0B0H, 0B0H, 0B0H, 080H, 080H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0CCH, 0C0H, 080H, 080H, 082H, 08EH, 09EH, 09EH, 0BFH, 083H
        BYTE    0CEH, 0D1H, 0D3H, 0D5H, 0D9H, 0D1H, 0CEH, 0C0H, 0C4H, 0CCH, 0C4H, 0C4H, 0C4H, 0C4H, 0CEH, 0C0H
        BYTE    0CEH, 0D1H, 0C1H, 0C2H, 0C4H, 0C8H, 0DFH, 0C0H, 0DFH, 0C2H, 0C4H, 0C2H, 0C1H, 0D1H, 0CEH, 0C0H
        BYTE    0C2H, 0C6H, 0CAH, 0D2H, 0DFH, 0C2H, 0C2H, 0C0H, 0DFH, 0D0H, 0DEH, 0C1H, 0C1H, 0D1H, 0CEH, 0C0H
        BYTE    0C6H, 0C8H, 0D0H, 0DEH, 0D1H, 0D1H, 0CEH, 0C0H, 0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0C8H, 0C8H, 0C0H
        BYTE    0CEH, 0D1H, 0D1H, 0CEH, 0D1H, 0D1H, 0CEH, 0C0H, 0CEH, 0D1H, 0D1H, 0CFH, 0C1H, 0C2H, 0CCH, 0C0H
        BYTE    080H, 080H, 080H, 080H, 08EH, 09EH, 0BCH, 0B8H, 083H, 087H, 08FH, 08EH, 08CH, 080H, 080H, 080H
        BYTE    0B8H, 0B8H, 0BCH, 08FH, 086H, 084H, 080H, 080H, 080H, 080H, 081H, 087H, 087H, 083H, 083H, 0BFH
        BYTE    080H, 080H, 0A0H, 0B8H, 0B8H, 0B0H, 0B0H, 0BFH, 0BFH, 0BFH, 083H, 081H, 081H, 081H, 083H, 080H
        BYTE    0BFH, 0BFH, 0B0H, 0A0H, 0A0H, 0A0H, 0B0H, 080H, 0CEH, 0D1H, 0D1H, 0DFH, 0D1H, 0D1H, 0D1H, 0C0H
        BYTE    080H, 080H, 080H, 080H, 09CH, 09EH, 08FH, 087H, 080H, 080H, 090H, 09CH, 09EH, 09EH, 0BFH, 0B0H
        BYTE    0DEH, 0D1H, 0D1H, 0D1H, 0D1H, 0D1H, 0DEH, 0C0H, 0DFH, 0D0H, 0D0H, 0DEH, 0D0H, 0D0H, 0DFH, 0C0H
        BYTE    087H, 087H, 08FH, 0BCH, 098H, 088H, 080H, 080H, 0CEH, 0D1H, 0D0H, 0D7H, 0D1H, 0D1H, 0CFH, 0C0H
        BYTE    0D1H, 0D1H, 0D1H, 0DFH, 0D1H, 0D1H, 0D1H, 0C0H, 0CEH, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0CEH, 0C0H
        BYTE    0B0H, 0B8H, 0BCH, 09CH, 08CH, 080H, 080H, 080H, 080H, 080H, 083H, 083H, 083H, 083H, 087H, 0BFH
        BYTE    080H, 080H, 0A0H, 0A0H, 0A0H, 0A6H, 0BEH, 0BFH, 0D1H, 0DBH, 0D5H, 0D5H, 0D1H, 0D1H, 0D1H, 0C0H
        BYTE    0BFH, 087H, 083H, 083H, 083H, 083H, 080H, 080H, 0CEH, 0D1H, 0D1H, 0D1H, 0D1H, 0D1H, 0CEH, 0C0H
        BYTE    0BFH, 0BEH, 0A6H, 0A0H, 0A0H, 0A0H, 080H, 080H, 080H, 080H, 088H, 098H, 0BCH, 08FH, 087H, 087H
        BYTE    0DEH, 0D1H, 0D1H, 0DEH, 0D4H, 0D2H, 0D1H, 0C0H, 080H, 080H, 080H, 08CH, 09CH, 0BCH, 0B8H, 0B0H
        BYTE    0DFH, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 087H, 08FH, 09EH, 09CH, 080H, 080H, 080H, 080H
        BYTE    0D1H, 0D1H, 0D1H, 0D1H, 0D1H, 0CAH, 0C4H, 0C0H, 0B0H, 0BFH, 09EH, 09EH, 09CH, 090H, 080H, 080H
        BYTE    080H, 08CH, 0BFH, 09EH, 08CH, 09EH, 080H, 080H, 0D1H, 0D1H, 0CAH, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H
        BYTE    080H, 098H, 098H, 098H, 080H, 080H, 080H, 080H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    080H, 083H, 083H, 083H, 080H, 080H, 080H, 080H, 080H, 080H, 080H, 080H, 080H, 098H, 098H, 098H
        BYTE    080H, 080H, 080H, 080H, 080H, 083H, 083H, 083H, 000H, 018H, 018H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 003H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 018H, 018H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 003H, 003H, 000H, 084H, 0A3H, 00BH, 01BH, 00FH, 0AFH, 09FH, 0BFH
        BYTE    0A0H, 084H, 034H, 03AH, 03EH, 0BFH, 0BEH, 0BFH, 09FH, 00FH, 02DH, 084H, 090H, 001H, 000H, 000H
        BYTE    0BDH, 03CH, 032H, 0B0H, 084H, 000H, 000H, 000H, 021H, 004H, 010H, 002H, 0A4H, 089H, 092H, 0A3H
        BYTE    002H, 008H, 021H, 008H, 0A2H, 0A4H, 092H, 088H, 009H, 011H, 024H, 004H, 010H, 022H, 000H, 000H
        BYTE    009H, 010H, 004H, 022H, 010H, 004H, 000H, 000H, 0DEH, 0FFH, 0E1H, 0E1H, 0D2H, 0CCH, 0CCH, 0C0H
        BYTE    08CH, 09EH, 0ADH, 08CH, 092H, 092H, 080H, 080H, 080H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 080H, 080H
        BYTE    0C0H, 0FFH, 0E1H, 0E1H, 0E1H, 0FFH, 0C0H, 0C0H, 0C3H, 0CFH, 0DFH, 0FFH, 0DFH, 0C7H, 0C0H, 0C0H
        BYTE    0F8H, 0FEH, 0FFH, 0FFH, 0FFH, 0FFH, 0C0H, 0C0H, 0C0H, 0DCH, 0FEH, 0FFH, 0FEH, 0F0H, 0C0H, 0C0H
        BYTE    043H, 04FH, 05FH, 07FH, 05FH, 047H, 040H, 040H, 078H, 07EH, 07FH, 07FH, 07FH, 07FH, 040H, 040H
        BYTE    040H, 05CH, 07EH, 07FH, 07EH, 070H, 040H, 040H, 0C0H, 0C0H, 0C8H, 0C0H, 0C0H, 0C0H, 0C1H, 0C0H
        BYTE    060H, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 0C0H, 0C2H, 0C0H, 0C0H, 0C0H, 0E0H, 0C0H, 0C0H
        END

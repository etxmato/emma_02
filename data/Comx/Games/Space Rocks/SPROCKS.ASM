;=====================================================================
; SPROCKS.ASM - SPACE ROCKS for the COMX-35 (1802 machine code, A18 syntax)
; An original rock-blasting game.  Start: CALL(@4500).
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
HELD    EQU     0AA2DH
THRL    EQU     0AA2EH
FIREQ   EQU     0AA2FH
AUTOF   EQU     0AA30H
SPH     EQU     0AA31H
SDIR    EQU     0AA32H
DEAD    EQU     0AA33H
INV     EQU     0AA34H
LIVES   EQU     0AA35H
WAVE    EQU     0AA36H
NROCK   EQU     0AA37H
ANIM    EQU     0AA38H
BEAT    EQU     0AA39H
BEATT   EQU     0AA3AH
UTIME   EQU     0AA3BH
UFIRE   EQU     0AA3CH
FIRET   EQU     0AA3DH
EXTRA   EQU     0AA3EH
THR     EQU     0AA3FH
OA0     EQU     0AA40H
OA1     EQU     0AA41H
OA2     EQU     0AA42H
OA3     EQU     0AA43H
TX      EQU     0AA44H
TY      EQU     0AA45H
TS      EQU     0AA46H
TI      EQU     0AA47H
TJ      EQU     0AA48H
RV      EQU     0AA49H
SPLX    EQU     0AA4BH
SPLY    EQU     0AA4CH
SPLS    EQU     0AA4DH
HYP     EQU     0AA4EH
NEXTL   EQU     0AA4FH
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
RVEL
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        INC     RB
        INC     RB
        INC     RB
        INC     RB
        SEP     R4
        WORD    RAND
        ANI     3FH
        PLO     R9
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        XRI     3
        LBZ     RV3B
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     RV3M
        GLO     R9
        ADI     70
        LBR     RV3S
RV3M    GLO     R9
        SHR
        ADI     48
        LBR     RV3S
RV3B    GLO     R9
        SHR
        SHR
        ADI     30
RV3S    PLO     R9
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     RV3P
        GLO     R9
        SDI     0
        STR     RB


        LDI     0FFH
        STR     RB
        INC     RB
        GLO     R9
        SDI     0
        STR     RB
        INC     RB
        LBR     RV3X
RV3P    LDI     0
        STR     RB
        INC     RB
        GLO     R9
        STR     RB
        INC     RB
RV3X
        SEP     R4
        WORD    RAND
        ANI     3FH
        PLO     R9
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        XRI     3
        LBZ     RV4B
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     RV4M
        GLO     R9
        ADI     70
        LBR     RV4S
RV4M    GLO     R9
        SHR
        ADI     48
        LBR     RV4S
RV4B    GLO     R9
        SHR
        SHR
        ADI     30
RV4S    PLO     R9
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     RV4P
        GLO     R9
        SDI     0
        STR     RB


        LDI     0FFH
        STR     RB
        INC     RB
        GLO     R9
        SDI     0
        STR     RB
        INC     RB
        LBR     RV4X
RV4P    LDI     0
        STR     RB
        INC     RB
        GLO     R9
        STR     RB
        INC     RB
RV4X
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
HITROCK
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RC
        LDI     HIGH OBJ
        PHI     RC
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     R2
        LDN     RC
        SD
        LBDF    HR1
        ADI     40
HR1     PLO     R9
        INC     RC
        INC     RC
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     R2
        LDN     RC
        SD
        LBDF    HR2
        ADI     23
HR2     PHI     R9
        GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        XRI     3
        LBNZ    HR5
        GLO     R9
        SMI     2
        LBDF    HRN
        GHI     R9
        SMI     2
        LBDF    HRN
        LDI     1
        SEP     R5
HR5     GLO     R9
        LBNZ    HRN
        GHI     R9
        LBNZ    HRN
        LDI     1
        SEP     R5
HRN     LDI     0
        SEP     R5
FREEROCK LDI    0
        PLO     R9
FRK1    GLO     R9
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     FRK2
        INC     R9
        GLO     R9
        XRI     16
        LBNZ    FRK1
        LDI     0FFH
        SEP     R5
FRK2    GLO     R9
        SEP     R5
NEWROCK
        SEP     R4
        WORD    FREEROCK
        XRI     0FFH
        LBZ     NRX
        XRI     0FFH
        PLO     R7
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        GLO     R9
        STR     RA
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
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    RVEL
        LDI     HIGH (NROCK)
        PHI     RA
        LDI     LOW (NROCK)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
NRX     SEP     R5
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
BREAK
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
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        LDI     HIGH (NROCK)
        PHI     RA
        LDI     LOW (NROCK)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        GLO     R8
        STXD
        SEP     R4
        WORD    NEWFX
        IRX
        LDX
        PLO     R8
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    BK2
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     2
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (0D88H)
        PHI     RC
        LDI     LOW (0D88H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    NOISE
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R4
        WORD    NEWROCK
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     40
        LBNZ    BK1
        STR     RA
BK1
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     23
        LBNZ    BK1A
        STR     RA
BK1A
        SEP     R4
        WORD    NEWROCK
        SEP     R5
BK2
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    BK3
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (0A88H)
        PHI     RC
        LDI     LOW (0A88H)
        PLO     RC
        LDI     7
        SEP     R4
        WORD    NOISE
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    NEWROCK
        SEP     R4
        WORD    NEWROCK
        SEP     R5
BK3
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (0788H)
        PHI     RC
        LDI     LOW (0788H)
        PLO     RC
        LDI     5
        SEP     R4
        WORD    NOISE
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
        LDI     36
        STR     RA
        LDI     22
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
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    SRX
        LDI     HIGH (THR)
        PHI     RA
        LDI     LOW (THR)
        PLO     RA
        LDI     0
        STR     RA
        B2      SRK
        LDI     HIGH (THRL)
        PHI     RA
        LDI     LOW (THRL)
        PLO     RA
        LDI     0
        STR     RA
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
        LBNZ    SR3
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        ADI     1
        ANI     7
        STR     RA
        LBR     SR4
SR3     GLO     R9
        XRI     K_DOWN
        LBNZ    SR4
        SEP     R4
        WORD    HYPER
        LDI     HIGH (THRL)
        PHI     RA
        LDI     LOW (THRL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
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
        LBZ     SR5A
SR5H
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDN     RA
        LBNZ    SR5A
        SEP     R4
        WORD    FIRE
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDI     5
        STR     RA
SR5A
        LDI     HIGH (THRL)
        PHI     RA
        LDI     LOW (THRL)
        PLO     RA
        LDN     RA
        LBZ     SR6
        LDI     HIGH (THR)
        PHI     RA
        LDI     LOW (THR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     SR3T
SR6
        LDI     HIGH (FIRET)
        PHI     RA
        LDI     LOW (FIRET)
        PLO     RA
        LDN     RA
        LBZ     SR7
        SMI     1
        STR     RA
SR7
        LDI     22
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    DRAG
        LDI     22
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    MOVEOBJ
SRX     SEP     R5
SR3T
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW THRT
        PLO     RC
        LDI     HIGH THRT
        ADCI    0
        PHI     RC
        LDI     22
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        GLO     RB
        ADI     4
        PLO     RD
        GHI     RB
        PHI     RD
        INC     RD
        LDA     RC
        PHI     R9
        STR     R2
        LDN     RD
        ADD
        STR     RD
        DEC     RD
        GHI     R9
        ANI     80H
        LBZ     TH5P
        LDI     0FFH
        LBR     TH5Q
TH5P    LDI     0
TH5Q    STR     R2
        LDN     RD
        ADC
        STR     RD
        LDN     RD
        LBZ     TH5X
        XRI     0FFH
        LBZ     TH5X
        XRI     0FFH
        ANI     80H
        LBZ     TH5H
        LDI     0FFH
        STR     RD
        INC     RD
        LDI     01H
        STR     RD
        LBR     TH5X
TH5H    LDI     0
        STR     RD
        INC     RD
        LDI     0FFH
        STR     RD
TH5X
        GLO     RB
        ADI     6
        PLO     RD
        GHI     RB
        PHI     RD
        INC     RD
        LDA     RC
        PHI     R9
        STR     R2
        LDN     RD
        ADD
        STR     RD
        DEC     RD
        GHI     R9
        ANI     80H
        LBZ     TH6P
        LDI     0FFH
        LBR     TH6Q
TH6P    LDI     0
TH6Q    STR     R2
        LDN     RD
        ADC
        STR     RD
        LDN     RD
        LBZ     TH6X
        XRI     0FFH
        LBZ     TH6X
        XRI     0FFH
        ANI     80H
        LBZ     TH6H
        LDI     0FFH
        STR     RD
        INC     RD
        LDI     01H
        STR     RD
        LBR     TH6X
TH6H    LDI     0
        STR     RD
        INC     RD
        LDI     0FFH
        STR     RD
TH6X
        LDI     HIGH (0388H)
        PHI     RC
        LDI     LOW (0388H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    NOISE
        LBR     SR6
DRAG
        GLO     RB
        ADI     4
        PLO     RD
        GHI     RB
        PHI     RD
        LDA     RD
        PHI     R9
        LDN     RD
        PLO     R9
        DEC     RD
        LDI     4
        PLO     RC
DG7     GHI     R9
        SHL
        GHI     R9
        SHRC
        PHI     R9
        GLO     R9
        SHRC
        PLO     R9
        DEC     RC
        GLO     RC
        LBNZ    DG7
        GHI     R9
        LBNZ    DG7N
        GLO     R9
        LBZ     DG7Z
        LBR     DG7S
DG7N    XRI     0FFH
        LBNZ    DG7S
        GLO     R9
        XRI     0FFH
        LBNZ    DG7S
DG7Z
        LDI     HIGH (THR)
        PHI     RA
        LDI     LOW (THR)
        PLO     RA
        LDN     RA
        LBNZ    DG7X
        LDI     0
        STR     RD
        INC     RD
        STR     RD
        LBR     DG7X
DG7S    INC     RD
        GLO     R9
        STR     R2
        LDN     RD
        SM
        STR     RD
        DEC     RD
        GHI     R9
        STR     R2
        LDN     RD
        SMB
        STR     RD
DG7X
        GLO     RB
        ADI     6
        PLO     RD
        GHI     RB
        PHI     RD
        LDA     RD
        PHI     R9
        LDN     RD
        PLO     R9
        DEC     RD
        LDI     4
        PLO     RC
DG8     GHI     R9
        SHL
        GHI     R9
        SHRC
        PHI     R9
        GLO     R9
        SHRC
        PLO     R9
        DEC     RC
        GLO     RC
        LBNZ    DG8
        GHI     R9
        LBNZ    DG8N
        GLO     R9
        LBZ     DG8Z
        LBR     DG8S
DG8N    XRI     0FFH
        LBNZ    DG8S
        GLO     R9
        XRI     0FFH
        LBNZ    DG8S
DG8Z
        LDI     HIGH (THR)
        PHI     RA
        LDI     LOW (THR)
        PLO     RA
        LDN     RA
        LBNZ    DG8X
        LDI     0
        STR     RD
        INC     RD
        STR     RD
        LBR     DG8X
DG8S    INC     RD
        GLO     R9
        STR     R2
        LDN     RD
        SM
        STR     RD
        DEC     RD
        GHI     R9
        STR     R2
        LDN     RD
        SMB
        STR     RD
DG8X
        SEP     R5
FIRE    LDI     16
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
        XRI     20
        LBNZ    FI1
        SEP     R5
FI2     LDI     20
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
        PLO     RC
        LDI     HIGH OBJ
        PHI     RC
        LDI     22
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        SHL
        SHL
        ADI     LOW SHOTT
        PLO     RD
        LDI     HIGH SHOTT
        ADCI    0
        PHI     RD
        LDA     RD
        STR     RC
        INC     RC
        LDA     RD
        STR     RC
        INC     RC
        LDA     RD
        STR     RC
        INC     RC
        LDA     RD
        STR     RC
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
        LDI     5
        SEP     R4
        WORD    SOUND
        SEP     R5
HYPER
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
        LDI     22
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
        INC     RB
        INC     RB
        LDI     0
        STR     RB
        INC     RB
        STR     RB
        INC     RB
        STR     RB
        INC     RB
        STR     RB
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (1834H)
        PHI     RC
        LDI     LOW (1834H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     6
        STR     RA
        SEP     R5
SAUCER
        LDI     23
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBNZ    UF5
        LDI     HIGH (UTIME)
        PHI     RA
        LDI     LOW (UTIME)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    UFX
        LDI     HIGH (UTIME)
        PHI     RA
        LDI     LOW (UTIME)
        PLO     RA
        LDI     220
        STR     RA
        LDI     23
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
        LDI     21
        STR     RA
        SEP     R4
        WORD    RLIM
        ADI     1
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     23
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     UF1
        LDI     0
        STR     RB
        INC     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        INC     RB
        LDI     0
        STR     RB
        INC     RB
        LDI     90
        STR     RB
        LBR     UF2
UF1     LDI     38
        STR     RB
        INC     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        INC     RB
        LDI     0FFH
        STR     RB
        INC     RB
        LDI     166
        STR     RB
UF2     INC     RB
        LDI     0
        STR     RB
        INC     RB
        STR     RB
        LDI     HIGH (UFIRE)
        PHI     RA
        LDI     LOW (UFIRE)
        PLO     RA
        LDI     20
        STR     RA
UFX     SEP     R5
UF5     LDI     23
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        PLO     R9
        SEP     R4
        WORD    MOVEOBJ
        GLO     R9
        STR     R2
        LDN     RB
        SM
        ANI     80H
        LBZ     UF5A
        GLO     R9
        STR     R2
        LDN     RB
        SD
        LBR     UF5B
UF5A    GLO     R9
        STR     R2
        LDN     RB
        SM
UF5B    SMI     20
        LBDF    UFGONE
UF6
        SEP     R4
        WORD    RAND
        ANI     31
        LBNZ    UF7
        LDI     23
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        GLO     RB
        ADI     6
        PLO     RB
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     UF6A
        LDI     0FFH
        STR     RB
        INC     RB
        LDI     0C0H
        STR     RB
        LBR     UF7
UF6A    LDI     0
        STR     RB
        INC     RB
        LDI     40H
        STR     RB
UF7
        LDI     HIGH (UFIRE)
        PHI     RA
        LDI     LOW (UFIRE)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    UFX
        LDI     HIGH (UFIRE)
        PHI     RA
        LDI     LOW (UFIRE)
        PLO     RA
        LDI     18
        STR     RA
        SEP     R4
        WORD    UFIREIT
        SEP     R5
UFGONE
        LDI     23
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        SEP     R5
UFIREIT LDI     20
        PLO     R9
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     UI1
        LDI     21
        PLO     R9
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBNZ    UIX
UI1     LDI     24
        STR     RA
        LDI     23
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        GLO     R9
        SHL
        SHL
        SHL
        PLO     RC
        LDI     HIGH OBJ
        PHI     RC
        LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        LDA     RB
        STR     RC
        INC     RC
        LDI     22
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     23
        SHL
        SHL
        SHL
        PLO     RD
        LDI     HIGH OBJ
        PHI     RD
        LDN     RD
        STR     R2
        LDN     RB
        SM
        PLO     R8
        INC     RB
        INC     RB
        INC     RD
        INC     RD
        LDN     RD
        STR     R2
        LDN     RB
        SM
        PHI     R8
        LDI     0
        PLO     RF
        GLO     R8
        ANI     80H
        LBZ     UI2
        LDI     2
        PLO     RF
UI2     GLO     R8
        LBZ     UI2A
        GLO     RF
        ADI     1
        PLO     RF
UI2A    GHI     R8
        ANI     80H
        LBZ     UI3
        GLO     RF
        ADI     8
        PLO     RF
UI3     GHI     R8
        LBZ     UI4
        GLO     RF
        ADI     4
        PLO     RF
UI4     GLO     RF
        ANI     15
        ADI     LOW AIMT
        PLO     RD
        LDI     HIGH AIMT
        ADCI    0
        PHI     RD
        LDN     RD
        SHL
        SHL
        ADI     LOW SHOTT
        PLO     RD
        LDI     HIGH SHOTT
        ADCI    0
        PHI     RD
        LDA     RD
        STR     RC
        INC     RC
        LDA     RD
        STR     RC
        INC     RC
        LDA     RD
        STR     RC
        INC     RC
        LDA     RD
        STR     RC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (1034H)
        PHI     RC
        LDI     LOW (1034H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
UIX     SEP     R5
WORLD
        LDI     0
        PLO     R8
WD1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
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
        LDI     16
        PLO     R8
WD3     GLO     R8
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
        SMI     20
        LBDF    WD6
        LDI     0
        PLO     R8
WD4     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD5
        SEP     R4
        WORD    HITROCK
        LBZ     WD5
        SEP     R4
        WORD    BREAK
        GHI     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        LBR     WD7
WD5     INC     R8
        GLO     R8
        XRI     16
        LBNZ    WD4
        LDI     23
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD7
        LDI     23
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        SM
        LBNF    WD7
        SMI     2
        LBDF    WD7
        INC     RB
        INC     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    WD7
        LDI     23
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        GHI     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    NEWFX
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     2
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (0E88H)
        PHI     RC
        LDI     LOW (0E88H)
        PLO     RC
        LDI     16
        SEP     R4
        WORD    NOISE
        LBR     WD7
WD6
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    WD7
        LDI     22
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    WD7
        INC     RB
        INC     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    WD7
        GHI     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SHIPDIE
WD7     GHI     R8
        PLO     R8
WD8     INC     R8
        GLO     R8
        XRI     22
        LBNZ    WD3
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
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    WD12
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    WD12
        LDI     22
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
        LDI     0
        PLO     R8
WD9     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD10
        SEP     R4
        WORD    HITROCK
        LBZ     WD10
        SEP     R4
        WORD    BREAK
        SEP     R4
        WORD    SHIPDIE
        LBR     WD12
WD10    INC     R8
        GLO     R8
        XRI     16
        LBNZ    WD9
        LDI     23
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     WD12
        LDI     23
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        SM
        LBNF    WD12
        SMI     2
        LBDF    WD12
        INC     RB
        INC     RB
        LDN     RB
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    WD12
        LDI     23
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SHIPDIE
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
DRAW
        LDI     0
        PLO     R8
DR1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DR5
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
        XRI     3
        LBNZ    DR3
        GLO     R8
        ANI     1
        LBZ     DR2
        LDI     HIGH (BIGB)
        PHI     RB
        LDI     LOW (BIGB)
        PLO     RB
        LBR     DR2A
DR2
        LDI     HIGH (BIGA)
        PHI     RB
        LDI     LOW (BIGA)
        PLO     RB
DR2A    LDA     RB
        SEP     R4
        WORD    SPUT
        SEP     R4
        WORD    WRAPR
        LDA     RB
        SEP     R4
        WORD    SPUT
        SEP     R4
        WORD    WRAPL
        SEP     R4
        WORD    WRAPD
        LDA     RB
        SEP     R4
        WORD    SPUT
        SEP     R4
        WORD    WRAPR
        LDA     RB
        SEP     R4
        WORD    SPUT
        LBR     DR5
DR3     GLO     R8
        ANI     1
        STR     R2
        GLO     R9
        SHL
        ADD
        ADI     LOW (ROCKCH-2)
        PLO     RA
        LDI     HIGH (ROCKCH-2)
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R4
        WORD    SPUT
DR5     INC     R8
        GLO     R8
        XRI     16
        LBNZ    DR1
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
        LDI     16
        PLO     R8
DR6     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DR7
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
        SMI     20
        LBDF    DR6A
        LDI     149
        LBR     DR6B
DR6A    LDI     150
DR6B
        SEP     R4
        WORD    SPUT
DR7     INC     R8
        GLO     R8
        XRI     22
        LBNZ    DR6
        LDI     24
        PLO     R8
DR8     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DR9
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
        LBZ     DR8A
        LDI     153
        LBR     DR8B
DR8A    LDI     154
DR8B
        SEP     R4
        WORD    SPUT
DR9     INC     R8
        GLO     R8
        XRI     30
        LBNZ    DR8
        LDI     23
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     DR10
        LDI     23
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
        LDI     151
        SEP     R4
        WORD    SPUT
        SEP     R4
        WORD    WRAPR
        LDI     152
        SEP     R4
        WORD    SPUT
DR10
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    DR12
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    DR12
        LDI     22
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
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDN     RA
        ADI     LOW SHIPCH
        PLO     RA
        LDI     HIGH SHIPCH
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R4
        WORD    SPUT
DR12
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
        LDI     HIGH (9)
        PHI     RE
        LDI     LOW (9)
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
        LDI     129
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
        SMI     7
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
WAVED
        LDI     HIGH (17)
        PHI     RE
        LDI     LOW (17)
        PLO     RE
        LDI     'W'
        SEP     R1
        INC     RE
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     0
        PHI     R9
WVA0     GLO     R9
        SMI     10
        LBNF    WVA1
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     WVA0
WVA1     GHI     R9
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     R9
        ADI     0B0H
        SEP     R1
        SEP     R5
AUTOD
        LDI     HIGH (AUTOF)
        PHI     RA
        LDI     LOW (AUTOF)
        PLO     RA
        LDN     RA
        LBZ     AUD1
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (21)
        PHI     RE
        LDI     LOW (21)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
AUD1
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (21)
        PHI     RE
        LDI     LOW (21)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
HUD
        SEP     R4
        WORD    AUTOD
        SEP     R4
        WORD    SCORED
        SEP     R4
        WORD    LIVESD
        SEP     R4
        WORD    WAVED
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (27)
        PHI     RE
        LDI     LOW (27)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (30)
        PHI     RE
        LDI     LOW (30)
        PLO     RE
HU1     LDA     RB
        ADI     30H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     36
        LBNZ    HU1
        SEP     R5
NEWWAVE
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    WAVED
        LDI     HIGH (WAVE)
        PHI     RA
        LDI     LOW (WAVE)
        PLO     RA
        LDN     RA
        ADI     3
        SMI     9
        LBNF    NW0
        LDI     0
NW0     ADI     9
        PLO     R7
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     3
        STR     RA
NW1
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     NW2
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
        LBR     NW3
NW2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDI     0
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
NW3
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    NEWROCK
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    NW1
        SEP     R5
PLACE   LDI     22
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     19
        STR     RB
        INC     RB
        LDI     80H
        STR     RB
        INC     RB
        LDI     11
        STR     RB
        INC     RB
        LDI     80H
        STR     RB
        INC     RB
        LDI     0
        STR     RB
        INC     RB
        STR     RB
        INC     RB
        STR     RB
        INC     RB
        STR     RB
        LDI     HIGH (SDIR)
        PHI     RA
        LDI     LOW (SDIR)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
CLEARMID LDI    0
        PLO     R8
CM1     GLO     R8
        ADI     LOW OT
        PLO     RA
        LDI     HIGH OT
        PHI     RA
        LDN     RA
        LBZ     CM2
        GLO     R8
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        SMI     14
        LBNF    CM2
        SMI     12
        LBDF    CM2
        INC     RB
        INC     RB
        LDN     RB
        SMI     7
        LBNF    CM2
        SMI     9
        LBDF    CM2
        LDI     0
        SEP     R5
CM2     INC     R8
        GLO     R8
        XRI     16
        LBNZ    CM1
        LDI     1
        SEP     R5
STARS
        LDI     HIGH (BGBUF+40)
        PHI     RD
        LDI     LOW (BGBUF+40)
        PLO     RD
        LDI     HIGH (920)
        PHI     RE
        LDI     LOW (920)
        PLO     RE
        LDI     20H
        SEP     R4
        WORD    FILL
        LDI     40
        PLO     R8
ST1
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     23
        STR     RA
        SEP     R4
        WORD    RLIM
        ADI     1
        SHL
        ADI     LOW ROWTAB
        PLO     RA
        LDI     HIGH ROWTAB
        ADCI    0
        PHI     RA
        LDA     RA
        ADI     0A8H
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     40
        STR     RA
        SEP     R4
        WORD    RLIM
        STR     R2
        GLO     RD
        ADD
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        LDI     29
        STR     RD
        DEC     R8
        GLO     R8
        LBNZ    ST1
        LDI     HIGH (BGBUF+40)
        PHI     RC
        LDI     LOW (BGBUF+40)
        PLO     RC
        LDI     HIGH (PAGE+40)
        PHI     RD
        LDI     LOW (PAGE+40)
        PLO     RD
        LDI     HIGH (920)
        PHI     RE
        LDI     LOW (920)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (BGBUF+40)
        PHI     RC
        LDI     LOW (BGBUF+40)
        PLO     RC
        LDI     HIGH (SHADOW+40)
        PHI     RD
        LDI     LOW (SHADOW+40)
        PLO     RD
        LDI     HIGH (920)
        PHI     RE
        LDI     LOW (920)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        SEP     R5
BEATS
        LDI     HIGH (BEATT)
        PHI     RA
        LDI     LOW (BEATT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    BTX
        LDI     HIGH (NROCK)
        PHI     RA
        LDI     LOW (NROCK)
        PLO     RA
        LDN     RA
        SHR
        ADI     5
        PLO     R7
        LDI     HIGH (BEATT)
        PHI     RA
        LDI     LOW (BEATT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BEAT)
        PHI     RA
        LDI     LOW (BEAT)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LBZ     BT1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (7024H)
        PHI     RC
        LDI     LOW (7024H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R5
BT1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (7E24H)
        PHI     RC
        LDI     LOW (7E24H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
BTX     SEP     R5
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
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (526)
        PHI     RE
        LDI     LOW (526)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (1033)
        PHI     RE
        LDI     LOW (1033)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (1289)
        PHI     RE
        LDI     LOW (1289)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (3079)
        PHI     RE
        LDI     LOW (3079)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (3335)
        PHI     RE
        LDI     LOW (3335)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (3591)
        PHI     RE
        LDI     LOW (3591)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (3847)
        PHI     RE
        LDI     LOW (3847)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (4103)
        PHI     RE
        LDI     LOW (4103)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (4359)
        PHI     RE
        LDI     LOW (4359)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (4615)
        PHI     RE
        LDI     LOW (4615)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (4871)
        PHI     RE
        LDI     LOW (4871)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (5383)
        PHI     RE
        LDI     LOW (5383)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (5639)
        PHI     RE
        LDI     LOW (5639)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (5895)
        PHI     RE
        LDI     LOW (5895)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (2058)
        PHI     RE
        LDI     LOW (2058)
        PLO     RE
        LDI     131
        SEP     R1
        LDI     HIGH (2062)
        PHI     RE
        LDI     LOW (2062)
        PLO     RE
        LDI     149
        SEP     R1
        LDI     HIGH (2070)
        PHI     RE
        LDI     LOW (2070)
        PLO     RE
        LDI     145
        SEP     R1
        LDI     HIGH (2074)
        PHI     RE
        LDI     LOW (2074)
        PLO     RE
        LDI     147
        SEP     R1
        LDI     HIGH (2078)
        PHI     RE
        LDI     LOW (2078)
        PLO     RE
        LDI     151
        SEP     R1
        LDI     HIGH (2079)
        PHI     RE
        LDI     LOW (2079)
        PLO     RE
        LDI     152
        SEP     R1
        LDI     HIGH (1809)
        PHI     RE
        LDI     LOW (1809)
        PLO     RE
        LDI     137
        SEP     R1
        LDI     HIGH (1810)
        PHI     RE
        LDI     LOW (1810)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (2065)
        PHI     RE
        LDI     LOW (2065)
        PLO     RE
        LDI     139
        SEP     R1
        LDI     HIGH (2066)
        PHI     RE
        LDI     LOW (2066)
        PLO     RE
        LDI     140
        SEP     R1
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (5900)
        PHI     RE
        LDI     LOW (5900)
        PLO     RE
TI1     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     18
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
        LDI     0
        STR     RA
        LDI     HIGH (EXTRA)
        PHI     RA
        LDI     LOW (EXTRA)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NROCK)
        PHI     RA
        LDI     LOW (NROCK)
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
        LDI     HIGH (THRL)
        PHI     RA
        LDI     LOW (THRL)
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
        LDI     HIGH (UTIME)
        PHI     RA
        LDI     LOW (UTIME)
        PLO     RA
        LDI     250
        STR     RA
        LDI     HIGH (BEATT)
        PHI     RA
        LDI     LOW (BEATT)
        PLO     RA
        LDI     10
        STR     RA
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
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
        SEP     R4
        WORD    CLRSCR
        SEP     R4
        WORD    STARS
        SEP     R4
        WORD    HUD
        SEP     R4
        WORD    PLACE
        SEP     R4
        WORD    NEWWAVE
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
        SEP     R4
        WORD    GETKEY
        LBZ     MN1
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        XRI     K_UP
        LBNZ    MK1
        LDI     HIGH (THRL)
        PHI     RA
        LDI     LOW (THRL)
        PLO     RA
        LDI     1
        STR     RA
        LBR     MN1
MK1
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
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
        SEP     R4
        WORD    AUTOD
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
        SEP     R4
        WORD    SAUCER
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
        SEP     R4
        WORD    WORLD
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
        WORD    DRAW
        SEP     R4
        WORD    SCORED
        SEP     R4
        WORD    BEATS
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBZ     MN5
        SMI     1
        LBZ     MN3
        STR     RA
        XRI     1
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
        LBR     MN5
MN3
        SEP     R4
        WORD    CLEARMID
        LBZ     MN5
        SEP     R4
        WORD    PLACE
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
        LDI     HIGH (NROCK)
        PHI     RA
        LDI     LOW (NROCK)
        PLO     RA
        LDN     RA
        LBNZ    MAINW
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    MAINW
        SEP     R4
        WORD    NEWWAVE
        LDI     HIGH (UTIME)
        PHI     RA
        LDI     LOW (UTIME)
        PLO     RA
        LDI     250
        STR     RA
        LBR     MAINW
GAMEOVER
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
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
SHIPCH  BYTE    081H, 082H, 083H, 084H, 085H, 086H, 087H, 088H
ROCKCH  BYTE    093H, 094H, 091H, 092H
BIGA    BYTE    089H, 08AH, 08BH, 08CH
BIGB    BYTE    08DH, 08EH, 08FH, 090H
THRT    BYTE    000H, 0F0H, 010H, 0F4H, 016H, 000H, 010H, 00CH, 000H, 010H, 0F0H, 00CH, 0EAH, 000H, 0F0H, 0F4H
SHOTT   BYTE    000H, 000H, 0FFH, 003H, 000H, 0B3H, 0FFH, 04DH, 000H, 0FDH, 000H, 000H, 000H, 0B3H, 000H, 0B3H
        BYTE    000H, 000H, 000H, 0FDH, 0FFH, 04DH, 000H, 0B3H, 0FFH, 003H, 000H, 000H, 0FFH, 04DH, 0FFH, 04DH
AIMT    BYTE    000H, 002H, 000H, 006H, 004H, 003H, 000H, 005H, 000H, 000H, 000H, 000H, 000H, 001H, 000H, 007H
TUNE    BYTE    0
TX9      TEXT    "AUTO"
        BYTE    0
TX10     TEXT    "    "
        BYTE    0
TX11     TEXT    "HI"
        BYTE    0
TX12     TEXT    "SPACE  ROCKS"
        BYTE    0
TX13     TEXT    "BLAST THE ROCKS AND"
        BYTE    0
TX14     TEXT    "WATCH FOR THE SAUCER"
        BYTE    0
TX15     TEXT    "LEFT RIGHT  TURN"
        BYTE    0
TX16     TEXT    "UP          THRUST"
        BYTE    0
TX17     TEXT    "SPACE       FIRE"
        BYTE    0
TX18     TEXT    "DOWN        HYPERSPACE"
        BYTE    0
TX19     TEXT    "M           SOUND ON/OFF"
        BYTE    0
TX20     TEXT    "ESC         QUIT"
        BYTE    0
TX21     TEXT    "A           AUTO FIRE ON/OFF"
        BYTE    0
TX22     TEXT    "SPACE       START"
        BYTE    0
TX23     TEXT    "BIG 20  MEDIUM 50  SMALL 100"
        BYTE    0
TX24     TEXT    "SAUCER 200  EXTRA SHIP 10000"
        BYTE    0
TX25     TEXT    "HIGH"
        BYTE    0
TX26     TEXT    "GAME  OVER"
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 080H, 08CH, 08CH, 09EH, 09EH, 0BFH, 0B3H, 080H
        BYTE    080H, 083H, 08FH, 0BEH, 0BEH, 08CH, 08CH, 080H, 080H, 0B0H, 0BCH, 09FH, 09FH, 0BCH, 0B0H, 080H
        BYTE    080H, 08CH, 08CH, 0BEH, 0BEH, 08FH, 083H, 080H, 080H, 0B3H, 0BFH, 09EH, 09EH, 08CH, 08CH, 080H
        BYTE    080H, 08CH, 08CH, 09FH, 09FH, 0BCH, 0B0H, 080H, 080H, 083H, 08FH, 0BEH, 0BEH, 08FH, 083H, 080H
        BYTE    080H, 0B0H, 0BCH, 09FH, 09FH, 08CH, 08CH, 080H, 0C7H, 0C8H, 0D0H, 0E0H, 0E0H, 0F0H, 0C8H, 0C8H
        BYTE    0F8H, 0C6H, 0C1H, 0C1H, 0C2H, 0C4H, 0C2H, 0C1H, 0D0H, 0E0H, 0E0H, 0D0H, 0C9H, 0CAH, 0C4H, 0C0H
        BYTE    0C1H, 0C1H, 0C2H, 0C4H, 0F2H, 0CEH, 0C0H, 0C0H, 0C3H, 0CCH, 0D0H, 0E0H, 0D0H, 0D0H, 0E0H, 0E0H
        BYTE    0F0H, 0CCH, 0C2H, 0C1H, 0C1H, 0C1H, 0C1H, 0C2H, 0E0H, 0D0H, 0D0H, 0C8H, 0CCH, 0C3H, 0C0H, 0C0H
        BYTE    0C2H, 0C1H, 0C1H, 0C2H, 0D4H, 0E8H, 0C0H, 0C0H, 0DEH, 0E1H, 0E1H, 0E2H, 0D2H, 0E1H, 0DEH, 0C0H
        BYTE    0CEH, 0D1H, 0E1H, 0E2H, 0E1H, 0D2H, 0CCH, 0C0H, 0C0H, 0C0H, 0CCH, 0D2H, 0D2H, 0CCH, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0DCH, 0E2H, 0D2H, 0CCH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0CCH, 0CCH, 0C0H, 0C0H, 0C0H
        BYTE    000H, 000H, 000H, 00CH, 00CH, 000H, 000H, 000H, 040H, 043H, 044H, 05FH, 060H, 05FH, 047H, 040H
        BYTE    040H, 070H, 048H, 07EH, 041H, 07EH, 078H, 040H, 0A9H, 092H, 0A4H, 08AH, 091H, 0A4H, 095H, 080H
        BYTE    021H, 004H, 010H, 001H, 020H, 004H, 009H, 000H, 0A1H, 088H, 084H, 090H, 081H, 088H, 0A1H, 080H
        BYTE    088H, 080H, 0A1H, 080H, 088H, 081H, 0A0H, 080H, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 040H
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

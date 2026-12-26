;=====================================================================
; ROTOR.ASM - ROTOR RESCUE for the COMX-35 (1802 machine code, A18 syntax)
; An original helicopter rescue game.  Start: CALL(@4500).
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
MAP     EQU     08800H
OBJ     EQU     08C00H
LNC     EQU     08C40H
SHOT    EQU     08C50H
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
HX      EQU     0AA2EH
HY      EQU     0AA2FH
HDIR    EQU     0AA30H
HST     EQU     0AA31H
HT      EQU     0AA32H
MVT     EQU     0AA33H
ROOM    EQU     0AA34H
MISSION EQU     0AA35H
LIVES   EQU     0AA36H
FUEL    EQU     0AA37H
FSUB    EQU     0AA38H
ENTX    EQU     0AA39H
ENTY    EQU     0AA3AH
INV     EQU     0AA3BH
MEN     EQU     0AA3CH
SCIM    EQU     0AA3DH
LPH     EQU     0AA3EH
LPT     EQU     0AA3FH
SLOT    EQU     0AA40H
TX      EQU     0AA41H
TY      EQU     0AA42H
TS      EQU     0AA43H
TI      EQU     0AA44H
TJ      EQU     0AA45H
TK      EQU     0AA46H
CNT     EQU     0AA47H
ANIM    EQU     0AA48H
LTIM    EQU     0AA49H
MSGT    EQU     0AA4AH
FIREQ   EQU     0AA4BH
AUTO    EQU     0AA4CH
DEAD    EQU     0AA4DH
TMOV    EQU     0AA4EH
CRYM    EQU     0AA4FH
COFF    EQU     0AA58H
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
TURRET  EQU     1
DRONEH  EQU     2
DRONEV  EQU     3
SCI     EQU     4
BOOM    EQU     8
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
MSGCLR  LDI     6
        PHI     R8
        LDI     8
        PLO     R8
MC1
        SEP     R4
        WORD    GETC
        GLO     R9
        ADI     LOW TCHR
        PLO     RA
        LDI     HIGH TCHR
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     R8
        GLO     R8
        XRI     32
        LBNZ    MC1
        SEP     R5
GETC    GHI     R8
        LBZ     GCE
        SMI     24
        LBDF    GCE
        GLO     R8
        SMI     40
        LBDF    GCS
        GHI     R8
        SHL
        ADI     LOW (MROW-2)
        PLO     RA
        LDI     HIGH (MROW-2)
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     R9
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     RA
        GHI     R9
        ADCI    0
        PHI     RA
        PHI     RD
        GLO     RA
        PLO     RD
        LDN     RA
        PLO     R9
        ADI     LOW TCLS
        PLO     RA
        LDI     HIGH TCLS
        ADCI    0
        PHI     RA
        LDN     RA
        XRI     6
        LBZ     GCL
        XRI     6
        SEP     R5
GCL
        LDI     HIGH (LPH)
        PHI     RA
        LDI     LOW (LPH)
        PLO     RA
        LDN     RA
        LBZ     GCE2
        LDI     5
        SEP     R5
GCE2    LDI     0
        SEP     R5
GCE     LDI     0
        PLO     R9
        SEP     R5
GCS     LDI     1
        PLO     R9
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
        LDI     HIGH (7)
        PHI     RE
        LDI     LOW (7)
        PLO     RE
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     R8
        LDI     4
        PHI     R8
LV1     GLO     R8
        LBZ     LV2
        DEC     R8
        LDI     155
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
NUM3    PLO     R9
        LDI     0
        PHI     R9
        STXD
N31     GLO     R9
        SMI     100
        LBNF    N32
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     N31
N32     GHI     R9
        ADI     0B0H
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        LDI     0
        PHI     R9
N33     GLO     R9
        SMI     10
        LBNF    N34
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     N33
N34     GHI     R9
        ADI     0B0H
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        INC     RE
        GLO     R9
        ADI     0B0H
        STR     R2
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
        IRX
        SEP     R5
FIREAT
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
        LDI     3
        PLO     RF
FA1     LDN     RB
        LBZ     FA2
        GLO     RB
        ADI     8
        PLO     RB
        DEC     RF
        GLO     RF
        LBNZ    FA1
        SEP     R5
FA2     LDI     1
        STR     RB
        INC     RB
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        SD
        LBZ     FA4
        LDI     1
        LBDF    FA4
        LDI     0FFH
FA4     STR     RB
        INC     RB
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SD
        LBZ     FA5
        LDI     1
        LBDF    FA5
        LDI     0FFH
FA5     STR     RB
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
        LDI     5
        SEP     R4
        WORD    SOUND
        SEP     R5
SHOTS
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    SHX
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
SH1     LDN     RB
        LBZ     SH3
        INC     RB
        LDN     RB
        STR     R2
        INC     RB
        INC     RB
        LDN     RB
        DEC     RB
        DEC     RB
        ADD
        STR     RB
        PLO     R8
        SMI     40
        LBDF    SH2
        INC     RB
        LDN     RB
        STR     R2
        INC     RB
        INC     RB
        LDN     RB
        DEC     RB
        DEC     RB
        ADD
        STR     RB
        PHI     R8
        LBZ     SH2
        SMI     24
        LBDF    SH2
        DEC     RB
        DEC     RB
        SEP     R4
        WORD    GETC
        XRI     1
        LBNZ    SH3
SH2     GLO     RB
        ANI     0F8H
        PLO     RB
        LDI     0
        STR     RB
SH3     GLO     RB
        ANI     0F8H
        ADI     8
        PLO     RB
        XRI     LOW (SHOT+24)
        LBNZ    SH1
SHX     SEP     R5
HITAT   LDI     0
        PLO     R7
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        GLO     R7
        STR     RA
HA1
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        LBZ     HA3
        SMI     6
        LBDF    HA3
        LDN     RB
        ADI     LOW (OSIZE-1)
        PLO     RA
        LDI     HIGH (OSIZE-1)
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R9
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R8
        SM
        LBNF    HA3
        STR     R2
        GHI     R9
        SHR
        SHR
        SHR
        SHR
        SM
        LBZ     HA3
        LBNF    HA3
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R8
        SM
        LBNF    HA3
        STR     R2
        GHI     R9
        ANI     0FH
        SM
        LBZ     HA3
        LBNF    HA3
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        SEP     R5
HA3
        LDI     HIGH (TI)
        PHI     RA
        LDI     LOW (TI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    HA1
        LDI     0FFH
        SEP     R5
SPUTC   STR     R2
        GHI     RE
        LBZ     SCX
        SMI     24
        LBDF    SCX
        GLO     RE
        SMI     40
        LBDF    SCX
        LDN     R2
        LBR     SPUT
SCX     SEP     R5
DRAW2   GHI     RC
        PHI     RB
        GLO     RC
        PLO     RB
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
D21
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ANI     2
        SHR
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADD
        PHI     RE
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ANI     1
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADD
        PLO     RE
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDN     RA
        STR     R2
        LDA     RB
        XOR
        SEP     R4
        WORD    SPUTC
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    D21
        SEP     R5
LOADSCR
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
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW SCRTAB
        PLO     RA
        LDI     HIGH SCRTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDI     HIGH (MAP)
        PHI     RD
        LDI     LOW (MAP)
        PLO     RD
LS1     LDA     RB
        PLO     R9
        ANI     7
        ADI     1
        PLO     R8
        GLO     R9
        SHR
        SHR
        SHR
        PHI     R9
LS2     GHI     R9
        STR     RD
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    LS2
        GLO     RD
        XRI     LOW (MAP+920)
        LBNZ    LS1
        GHI     RD
        XRI     HIGH (MAP+920)
        LBNZ    LS1
        GHI     RB
        STXD
        GLO     RB
        STXD
        SEP     R4
        WORD    CRYAPPLY
        LDI     HIGH (MAP)
        PHI     RA
        LDI     LOW (MAP)
        PLO     RA
        LDI     HIGH (PAGE+40)
        PHI     RD
        LDI     LOW (PAGE+40)
        PLO     RD
        LDI     HIGH (BGBUF+40)
        PHI     RC
        LDI     LOW (BGBUF+40)
        PLO     RC
        LDI     HIGH (SHADOW+40)
        PHI     RB
        LDI     LOW (SHADOW+40)
        PLO     RB
LS3     LDA     RA
        ADI     LOW TCHR
        PLO     R8
        LDI     HIGH TCHR
        ADCI    0
        PHI     R8
        LDN     R8
        STR     RD
        INC     RD
        STR     RC
        INC     RC
        STR     RB
        INC     RB
        GLO     RD
        XRI     LOW (PAGE+960)
        LBNZ    LS3
        GHI     RD
        XRI     HIGH (PAGE+960)
        LBNZ    LS3
        SEP     R4
        WORD    LASDRAW
        LDI     HIGH (OBJ)
        PHI     RD
        LDI     LOW (OBJ)
        PLO     RD
        LDI     HIGH (104)
        PHI     RE
        LDI     LOW (104)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDI     0
        STR     RA
        IRX
        LDXA
        PLO     RC
        LDX
        PHI     RC
LS6     LDA     RC
        XRI     0FFH
        LBZ     LS7
        XRI     0FFH
        PLO     R7
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        GLO     R7
        STR     RA
        LDA     RC
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDA     RC
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        SMI     10
        LBNF    LS6A
        PLO     R7
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        GLO     R7
        STR     RA
        ADI     LOW BITS
        PLO     RA
        LDI     HIGH BITS
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SCIM)
        PHI     RA
        LDI     LOW (SCIM)
        PLO     RA
        LDN     RA
        AND
        LBNZ    LS6
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDI     4
        STR     RA
LS6A
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     HIGH (TS)
        PHI     RA
        LDI     LOW (TS)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        STR     RB
        DEC     RB
        DEC     RB
        GHI     RC
        STXD
        GLO     RC
        STXD
        SEP     R4
        WORD    INITOBJ
        IRX
        LDXA
        PLO     RC
        LDX
        PHI     RC
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDN     RA
        PLO     R7
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     LS6
LS7
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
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
        SEP     R5
INITOBJ
        LDI     0
        PLO     R7
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     0
        PLO     R7
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     1
        PLO     R7
        GLO     RB
        ADI     6
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     1
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     31
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     TURRET
        LBNZ    IO1
        LDI     3
        PLO     R7
        GLO     RB
        ADI     6
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SM
        LDI     0FFH
        LBDF    IO0
        LDI     1
IO0
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
IO1     SEP     R5
CRYPTR
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW CRYTAB
        PLO     RA
        LDI     HIGH CRYTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RC
        LDN     RA
        PLO     RC
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDN     RA
        ADI     LOW CRYM
        PLO     RA
        LDI     HIGH CRYM
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R9
        SEP     R5
CRYAPPLY
        SEP     R4
        WORD    CRYPTR
        LDA     RC
        PLO     R8
        LDI     1
        PLO     R9
CA1     GLO     R8
        LBZ     CAX
        DEC     R8
        GHI     R9
        STR     R2
        GLO     R9
        AND
        LBZ     CA2
        LDA     RC
        ADI     LOW MAP
        PLO     RA
        LDA     RC
        ADCI    HIGH MAP
        PHI     RA
        LDI     0
        STR     RA
        LBR     CA3
CA2     INC     RC
        INC     RC
CA3     GLO     R9
        SHL
        PLO     R9
        LBR     CA1
CAX     SEP     R5
COLLECT
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
CO1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     LOW OFF3
        PLO     RA
        LDI     HIGH OFF3
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        SHR
        SHR
        SHR
        SHR
        STR     R2
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        ADD
        PHI     R8
        GLO     R9
        ANI     0FH
        STR     R2
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        ADD
        PLO     R8
        SEP     R4
        WORD    GETC
        GLO     R9
        XRI     10
        LBNZ    CO5
        STR     RD
        GLO     RD
        SMI     LOW MAP
        PLO     R7
        LDI     HIGH (COFF+1)
        PHI     RA
        LDI     LOW (COFF+1)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     RD
        SMBI    HIGH MAP
        PLO     R7
        LDI     HIGH (COFF)
        PHI     RA
        LDI     LOW (COFF)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        LDI     20H
        SEP     R1
        SEP     R4
        WORD    CRYPTR
        LDA     RC
        PLO     R8
        LDI     1
        PLO     R9
CO2     GLO     R8
        LBZ     CO4
        DEC     R8
        LDI     HIGH (COFF+1)
        PHI     RA
        LDI     LOW (COFF+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDA     RC
        XOR
        LBNZ    CO3
        LDI     HIGH (COFF)
        PHI     RA
        LDI     LOW (COFF)
        PLO     RA
        LDN     RA
        STR     R2
        LDN     RC
        XOR
        LBNZ    CO3
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDN     RA
        ADI     LOW CRYM
        PLO     RA
        LDI     HIGH CRYM
        ADCI    0
        PHI     RA
        GLO     R9
        STR     R2
        LDN     RA
        OR
        STR     RA
        LBR     CO4
CO3     INC     RC
        GLO     R9
        SHL
        PLO     R9
        LBR     CO2
CO4
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     5
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (0434H)
        PHI     RC
        LDI     LOW (0434H)
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
CO5
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    CO1
        SEP     R5
LASDRAW
        LDI     HIGH (MAP)
        PHI     RB
        LDI     LOW (MAP)
        PLO     RB
        LDI     1
        PHI     R8
        LDI     0
        PLO     R8
LD1     LDA     RB
        PLO     R9
        SMI     7
        LBNF    LD3
        SMI     2
        LBDF    LD3
        LDI     HIGH (LPH)
        PHI     RA
        LDI     LOW (LPH)
        PLO     RA
        LDN     RA
        LBZ     LD2
        GLO     R9
        ADI     LOW TCHR
        PLO     RA
        LDI     HIGH TCHR
        ADCI    0
        PHI     RA
        LDN     RA
        LBR     LD2A
LD2     LDI     20H
LD2A    STR     R2
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
LD3     INC     R8
        GLO     R8
        XRI     40
        LBNZ    LD1
        PLO     R8
        GHI     R8
        ADI     1
        PHI     R8
        XRI     24
        LBNZ    LD1
        SEP     R5
LASERS
        LDI     HIGH (LPT)
        PHI     RA
        LDI     LOW (LPT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    LSX
        LDI     HIGH (MISSION)
        PHI     RA
        LDI     LOW (MISSION)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SDI     44
        SMI     20
        LBDF    LSA
        LDI     0
LSA     ADI     20
        PLO     R7
        LDI     HIGH (LPT)
        PHI     RA
        LDI     LOW (LPT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (LPH)
        PHI     RA
        LDI     LOW (LPH)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    LASDRAW
        LDI     HIGH (LPH)
        PHI     RA
        LDI     LOW (LPH)
        PLO     RA
        LDN     RA
        LBZ     LSX
        LDI     HIGH (0488H)
        PHI     RC
        LDI     LOW (0488H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    NOISE
LSX     SEP     R5
FUELD
        LDI     HIGH (17)
        PHI     RE
        LDI     LOW (17)
        PLO     RE
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        LBR     NUM3
MEND
        LDI     HIGH (26)
        PHI     RE
        LDI     LOW (26)
        PLO     RE
        LDI     HIGH (MEN)
        PHI     RA
        LDI     LOW (MEN)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R1
        SEP     R5
AUTOD
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDN     RA
        LBZ     AU1
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (35)
        PHI     RE
        LDI     LOW (35)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
AU1
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (35)
        PHI     RE
        LDI     LOW (35)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
HUD
        SEP     R4
        WORD    AUTOD
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    SCORED
        SEP     R4
        WORD    LIVESD
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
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
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (22)
        PHI     RE
        LDI     LOW (22)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (27)
        PHI     RE
        LDI     LOW (27)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    MEND
        SEP     R5
BOXC    LDI     0
        PLO     R7
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
BX1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     LOW OFF3
        PLO     RA
        LDI     HIGH OFF3
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        SHR
        SHR
        SHR
        SHR
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADD
        PHI     R8
        GLO     R9
        ANI     0FH
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADD
        PLO     R8
        SEP     R4
        WORD    GETC
        XRI     5
        LBZ     BX3
        XRI     4
        LBNZ    BX2
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDI     1
        STR     RA
BX2
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    BX1
        LDI     HIGH (TK)
        PHI     RA
        LDI     LOW (TK)
        PLO     RA
        LDN     RA
        SEP     R5
BX3     LDI     2
        SEP     R5
MOVEH
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     MVL
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        XRI     38
        LBZ     MVR
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        LBZ     MVU
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        XRI     23
        LBZ     MVD
        SEP     R4
        WORD    BOXC
        LBZ     MV1
        XRI     2
        LBZ     CRASH
        SEP     R5
MV1
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
MVL
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDN     RA
        ADI     LOW RLEFT
        PLO     RA
        LDI     HIGH RLEFT
        ADCI    0
        PHI     RA
        LDN     RA
        XRI     0FFH
        LBNZ    MVLA
        SEP     R5
MVLA    XRI     0FFH
        PLO     R7
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDI     37
        STR     RA
        LBR     MVNEW
MVR
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDN     RA
        ADI     LOW RRIGHT
        PLO     RA
        LDI     HIGH RRIGHT
        ADCI    0
        PHI     RA
        LDN     RA
        XRI     0FFH
        LBNZ    MVRA
        SEP     R5
MVRA    XRI     0FFH
        PLO     R7
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDI     0
        STR     RA
        LBR     MVNEW
MVU
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDN     RA
        ADI     LOW RUP
        PLO     RA
        LDI     HIGH RUP
        ADCI    0
        PHI     RA
        LDN     RA
        XRI     0FFH
        LBNZ    MVUA
        SEP     R5
MVUA    XRI     0FFH
        PLO     R7
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDI     21
        STR     RA
        LBR     MVNEW
MVD
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDN     RA
        ADI     LOW RDOWN
        PLO     RA
        LDI     HIGH RDOWN
        ADCI    0
        PHI     RA
        LDN     RA
        XRI     0FFH
        LBNZ    MVDA
        SEP     R5
MVDA    XRI     0FFH
        PLO     R7
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDI     1
        STR     RA
        LBR     MVNEW
MVNEW
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ENTX)
        PHI     RA
        LDI     LOW (ENTX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (ENTY)
        PHI     RA
        LDI     LOW (ENTY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    LOADSCR
        SEP     R5
CRASH
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBNZ    CRX
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    CRX
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     35
        SEP     R4
        WORD    NOISE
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
        LDI     35
        SEP     R4
        WORD    SOUND
CRX     SEP     R5
HELI
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        LBZ     HE0
        SMI     1
        STR     RA
HE0
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        LBZ     HE0A
        SMI     1
        STR     RA
HE0A
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBZ     HE1
        SMI     1
        STR     RA
        LBNZ    HEX
        SEP     R4
        WORD    LOSELIFE
HEX     SEP     R5
HE1     B2      HE1A
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
HE1A
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDN     RA
        LBZ     HE1B
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
HE1B
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDN     RA
        LBZ     HE1C
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
HE1C
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDN     RA
        LBZ     HE1D
        SEP     R4
        WORD    SHOOT
HE1D
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        LBZ     HE2
        PLO     R9
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MVT)
        PHI     RA
        LDI     LOW (MVT)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
        LBR     HE3
HE2     B2      HE2A
        LBR     HE6
HE2A
        LDI     HIGH (MVT)
        PHI     RA
        LDI     LOW (MVT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     1
        LBNZ    HE6
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
HE3     PLO     R9
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R9
        XRI     K_LEFT
        LBNZ    HE4
        LDI     HIGH (HDIR)
        PHI     RA
        LDI     LOW (HDIR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     HE5
HE4     GLO     R9
        XRI     K_RIGHT
        LBNZ    HE4A
        LDI     HIGH (HDIR)
        PHI     RA
        LDI     LOW (HDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     HE5
HE4A    GLO     R9
        XRI     K_UP
        LBNZ    HE4B
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     HE5
HE4B    GLO     R9
        XRI     K_DOWN
        LBNZ    HE6
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
HE5
        SEP     R4
        WORD    MOVEH
HE6
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    HE7
        SEP     R4
        WORD    COLLECT
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    BOXC
        XRI     2
        LBNZ    HE7
        SEP     R4
        WORD    CRASH
HE7
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     R8
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R8
        SEP     R4
        WORD    GETC
        GLO     R9
        XRI     9
        LBNZ    HE9
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        XRI     250
        LBZ     HE8
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDI     250
        STR     RA
        SEP     R4
        WORD    FUELD
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (1034H)
        PHI     RC
        LDI     LOW (1034H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
HE8
        LDI     HIGH (MEN)
        PHI     RA
        LDI     LOW (MEN)
        PLO     RA
        LDN     RA
        XRI     5
        LBNZ    HE9
        SEP     R4
        WORD    MISSDONE
HE9     SEP     R5
MISSDONE
        LDI     HIGH (MISSION)
        PHI     RA
        LDI     LOW (MISSION)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (MEN)
        PHI     RA
        LDI     LOW (MEN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCIM)
        PHI     RA
        LDI     LOW (SCIM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CRYM)
        PHI     RD
        LDI     LOW (CRYM)
        PLO     RD
        LDI     HIGH (9)
        PHI     RE
        LDI     LOW (9)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (SCORE+1)
        PHI     RB
        LDI     LOW (SCORE+1)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (ENTX)
        PHI     RA
        LDI     LOW (ENTX)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (ENTY)
        PHI     RA
        LDI     LOW (ENTY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDI     250
        STR     RA
        SEP     R4
        WORD    LOADSCR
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
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     60
        STR     RA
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
        LDI     50
        SEP     R4
        WORD    SOUND
        SEP     R5
SHOOT
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDN     RA
        LBNZ    SHX_
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    SHX_
        LDI     HIGH (LNC)
        PHI     RB
        LDI     LOW (LNC)
        PLO     RB
SO0     LDN     RB
        LBZ     SO1
        INC     RB
        INC     RB
        INC     RB
        INC     RB
        GLO     RB
        XRI     LOW (LNC+12)
        LBNZ    SO0
        SEP     R5
SO1     LDI     12
        STR     RB
        INC     RB
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HDIR)
        PHI     RA
        LDI     LOW (HDIR)
        PLO     RA
        LDN     RA
        LBNZ    SO2
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        ADI     3
        LBR     SO3
SO2
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        SMI     1
SO3     STR     RB
        INC     RB
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (HDIR)
        PHI     RA
        LDI     LOW (HDIR)
        PLO     RA
        LDN     RA
        LBZ     SO4
        LDI     0FEH
SO4     ADI     1
        STR     RB
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     5
        STR     RA
        LDI     HIGH (0634H)
        PHI     RC
        LDI     LOW (0634H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
SHX_    SEP     R5
LOSELIFE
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
        LDI     HIGH (ENTX)
        PHI     RA
        LDI     LOW (ENTX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (ENTY)
        PHI     RA
        LDI     LOW (ENTY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDI     250
        STR     RA
        SEP     R4
        WORD    LOADSCR
        SEP     R5
SHELLS
        LDI     HIGH (LNC)
        PHI     RC
        LDI     LOW (LNC)
        PLO     RC
LN1     LDN     RC
        LBZ     LN5
        SMI     1
        STR     RC
        LBZ     LN5
        LDI     2
        PLO     RF
LN2     INC     RC
        LDN     RC
        STR     R2
        INC     RC
        INC     RC
        LDN     RC
        ADD
        DEC     RC
        DEC     RC
        STR     RC
        PLO     R8
        SMI     40
        LBDF    LN4
        INC     RC
        LDN     RC
        PHI     R8
        DEC     RC
        DEC     RC
        GHI     RC
        STXD
        GLO     RC
        STXD
        GLO     RF
        STXD
        SEP     R4
        WORD    GETC
        XRI     1
        LBZ     LN3C
        SEP     R4
        WORD    HITAT
        XRI     0FFH
        LBNZ    LN3B
        IRX
        LDXA
        PLO     RF
        LDXA
        PLO     RC
        LDX
        PHI     RC
        DEC     RF
        GLO     RF
        LBNZ    LN2
        LBR     LN5
LN3B    XRI     0FFH
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    HITOBJ
        LBR     LN3A
LN3C    GLO     R9
        SMI     3
        LBNF    LN3A
        SMI     3
        LBDF    LN3A
        GLO     R9
        ADI     1
        XRI     6
        LBNZ    LN3D
        LDI     6
LN3D    XRI     6
        STR     RD
        PLO     R9
        LDI     HIGH (0588H)
        PHI     RC
        LDI     LOW (0588H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    NOISE
        GLO     R9
        LBNZ    LN3E
        LDI     HIGH (SCORE+4)
        PHI     RB
        LDI     LOW (SCORE+4)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
LN3E    GLO     R9
        ADI     LOW TCHR
        PLO     RA
        LDI     HIGH TCHR
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GHI     R8
        PHI     RE
        GLO     R8
        PLO     RE
        LDI     1
        PHI     R7
        LDN     R2
        SEP     R1
LN3A    IRX
        LDXA
        PLO     RF
        LDXA
        PLO     RC
        LDX
        PHI     RC
LN4     GLO     RC
        ANI     0FCH
        PLO     RC
        LDI     0
        STR     RC
LN5     GLO     RC
        ANI     0FCH
        ADI     4
        PLO     RC
        XRI     LOW (LNC+12)
        LBNZ    LN1
        SEP     R5
HITOBJ
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     SCI
        LBZ     HOX
        GLO     RB
        ADI     6
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBZ     HO1
        LDI     HIGH (0688H)
        PHI     RC
        LDI     LOW (0688H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    NOISE
        SEP     R5
HO1
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     8
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     8
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LDI     HIGH (0A88H)
        PHI     RC
        LDI     LOW (0A88H)
        PLO     RC
        LDI     8
        SEP     R4
        WORD    NOISE
        LDI     HIGH (TJ)
        PHI     RA
        LDI     LOW (TJ)
        PLO     RA
        LDN     RA
        XRI     TURRET
        LBNZ    HO2
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     2
        SEP     R4
        WORD    ADDSC
        LBR     HO3
HO2
        LDI     HIGH (SCORE+3)
        PHI     RB
        LDI     LOW (SCORE+3)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
HO3
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
HOX     SEP     R5
OBJS    LDI     0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
OB1
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        LBZ     OB9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     1
        LBNZ    XO7
        SEP     R4
        WORD    OTUR
        LBR     OB9
XO7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     2
        LBNZ    XO8
        SEP     R4
        WORD    ODRH
        LBR     OB9
XO8
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     3
        LBNZ    XO9
        SEP     R4
        WORD    ODRV
        LBR     OB9
XO9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     4
        LBNZ    XO10
        SEP     R4
        WORD    TOUCH
        LBR     OB9
XO10
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        XRI     8
        LBNZ    XO11
        SEP     R4
        WORD    OBOOM
        LBR     OB9
XO11
OB9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    OB1
        SEP     R5
OTUR
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (MISSION)
        PHI     RA
        LDI     LOW (MISSION)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SDI     60
        SMI     24
        LBDF    OT1
        LDI     0
OT1     ADI     24
        SD
        LBDF    TOUCH
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    FIREAT
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LBR     TOUCH
ODRH
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     3
        LBNF    TOUCH
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R9
        PLO     R8
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     R8
        GLO     R9
        SMI     1
        SMI     38
        LBDF    ODRHR
        SEP     R4
        WORD    GETC
        LBNZ    ODRHR
        GLO     R9
        PLO     R7
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     TOUCH
ODRHR
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SDI     0
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     TOUCH
ODRV
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     3
        LBNF    TOUCH
        LDI     0
        PLO     R7
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADD
        PLO     R9
        PHI     R8
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R8
        GLO     R9
        SMI     1
        SMI     22
        LBDF    ODRVR
        SEP     R4
        WORD    GETC
        LBNZ    ODRVR
        GLO     R9
        PLO     R7
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     TOUCH
ODRVR
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SDI     0
        PLO     R7
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        LBR     TOUCH
OBOOM
        GLO     RB
        ADI     5
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    OBMX
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
OBMX    SEP     R5
TOUCH
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    TCX
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        SD
        LBNF    TCX
        SMI     3
        LBDF    TCX
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        SD
        LBNF    TCX
        SMI     2
        LBDF    TCX
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     SCI
        LBZ     TC1
        SEP     R4
        WORD    CRASH
TCX     SEP     R5
TC1
        LDI     0
        PLO     R7
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        GLO     R7
        STR     RA
        GLO     RB
        ADI     7
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        ADI     LOW BITS
        PLO     RA
        LDI     HIGH BITS
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (SCIM)
        PHI     RA
        LDI     LOW (SCIM)
        PLO     RA
        LDN     RA
        OR
        STR     RA
        LDI     HIGH (MEN)
        PHI     RA
        LDI     LOW (MEN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    MEND
        LDI     HIGH (SCORE+2)
        PHI     RB
        LDI     LOW (SCORE+2)
        PLO     RB
        LDI     1
        SEP     R4
        WORD    ADDSC
        LDI     HIGH (SCD)
        PHI     RA
        LDI     LOW (SCD)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (0C34H)
        PHI     RC
        LDI     LOW (0C34H)
        PLO     RC
        LDI     25
        SEP     R4
        WORD    SOUND
        LDI     HIGH (MEN)
        PHI     RA
        LDI     LOW (MEN)
        PLO     RA
        LDN     RA
        XRI     5
        LBZ     TC2
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     40
        STR     RA
        SEP     R5
TC2
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     60
        STR     RA
        SEP     R5
SHTOUCH
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    STX
        LDI     HIGH (SHOT)
        PHI     RC
        LDI     LOW (SHOT)
        PLO     RC
ST_1    LDN     RC
        LBZ     ST_3
        INC     RC
        LDN     RC
        DEC     RC
        STR     R2
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        SD
        LBNF    ST_3
        SMI     3
        LBDF    ST_3
        INC     RC
        INC     RC
        LDN     RC
        DEC     RC
        DEC     RC
        STR     R2
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        SD
        LBNF    ST_3
        SMI     2
        LBDF    ST_3
        LDI     0
        STR     RC
        SEP     R4
        WORD    CRASH
        SEP     R5
ST_3    GLO     RC
        ADI     8
        PLO     RC
        XRI     LOW (SHOT+24)
        LBNZ    ST_1
STX     SEP     R5
DRAW3   GHI     RC
        PHI     RB
        GLO     RC
        PLO     RB
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDI     0
        STR     RA
DR31
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     LOW OFF3
        PLO     RA
        LDI     HIGH OFF3
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        SHR
        SHR
        SHR
        SHR
        STR     R2
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        LDN     RA
        ADD
        PHI     RE
        GLO     R9
        ANI     0FH
        STR     R2
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        LDN     RA
        ADD
        PLO     RE
        LDA     RB
        SEP     R4
        WORD    SPUTC
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     6
        LBNZ    DR31
        SEP     R5
DRAW
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TX)
        PHI     RA
        LDI     LOW (TX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TY)
        PHI     RA
        LDI     LOW (TY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBZ     DW1
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     DW0
        LDI     HIGH (BOOMT)
        PHI     RC
        LDI     LOW (BOOMT)
        PLO     RC
        LBR     DW4
DW0
        LDI     HIGH (BOOMT+6)
        PHI     RC
        LDI     LOW (BOOMT+6)
        PLO     RC
        LBR     DW4
DW1
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDN     RA
        ANI     2
        LBNZ    DW5
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     1
        SHL
        STR     R2
        LDI     HIGH (HDIR)
        PHI     RA
        LDI     LOW (HDIR)
        PLO     RA
        LDN     RA
        ADD
        STR     R2
        SHL
        ADD
        SHL
        ADI     LOW HELIT
        PLO     RC
        LDI     HIGH HELIT
        ADCI    0
        PHI     RC
DW4
        SEP     R4
        WORD    DRAW3
DW5     LDI     0
        PLO     R7
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        GLO     R7
        STR     RA
DW6
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW OBJ
        PLO     RB
        LDI     HIGH OBJ
        PHI     RB
        LDN     RB
        LBZ     DW9
        GLO     RB
        ADI     1
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     RE
        GLO     RB
        ADI     2
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PHI     RE
        GLO     RB
        ADI     0
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        PLO     R9
        GLO     R9
        XRI     1
        LBNZ    XD14
        GLO     RB
        ADI     3
        PLO     RA
        GHI     RB
        PHI     RA
        LDN     RA
        XRI     1
        LBZ     XD14A
        LDI     147
        LBR     DWP
XD14A    LDI     148
        LBR     DWP
XD14
        GLO     R9
        XRI     2
        LBNZ    XD15
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     XD15A
        LDI     150
        LBR     DWP
XD15A    LDI     149
        LBR     DWP
XD15
        GLO     R9
        XRI     3
        LBNZ    XD16
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     XD16A
        LDI     150
        LBR     DWP
XD16A    LDI     149
        LBR     DWP
XD16
        GLO     R9
        XRI     4
        LBNZ    XD17
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     XD17A
        LDI     144
        LBR     DWP
XD17A    LDI     143
        LBR     DWP
XD17
        GLO     R9
        XRI     8
        LBNZ    XD18
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     XD18A
        LDI     154
        LBR     DWP
XD18A    LDI     153
        LBR     DWP
XD18
        LBR     DW9
DWP
        SEP     R4
        WORD    SPUTC
DW9
        LDI     HIGH (SLOT)
        PHI     RA
        LDI     LOW (SLOT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    DW6
        LDI     HIGH (LNC)
        PHI     RB
        LDI     LOW (LNC)
        PLO     RB
DW10    LDN     RB
        LBZ     DW11
        INC     RB
        LDN     RB
        PLO     RE
        INC     RB
        LDN     RB
        PHI     RE
        DEC     RB
        DEC     RB
        LDI     151
        SEP     R4
        WORD    SPUTC
DW11    GLO     RB
        ANI     0FCH
        ADI     4
        PLO     RB
        XRI     LOW (LNC+12)
        LBNZ    DW10
        LDI     HIGH (SHOT)
        PHI     RB
        LDI     LOW (SHOT)
        PLO     RB
DW12    LDN     RB
        LBZ     DW13
        INC     RB
        LDN     RB
        PLO     RE
        INC     RB
        LDN     RB
        PHI     RE
        DEC     RB
        DEC     RB
        LDI     152
        SEP     R4
        WORD    SPUTC
DW13    GLO     RB
        ANI     0F8H
        ADI     8
        PLO     RB
        XRI     LOW (SHOT+24)
        LBNZ    DW12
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
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (526)
        PHI     RE
        LDI     LOW (526)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (1028)
        PHI     RE
        LDI     LOW (1028)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (1284)
        PHI     RE
        LDI     LOW (1284)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (1540)
        PHI     RE
        LDI     LOW (1540)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (2054)
        PHI     RE
        LDI     LOW (2054)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (2310)
        PHI     RE
        LDI     LOW (2310)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (2566)
        PHI     RE
        LDI     LOW (2566)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        LDI     HIGH (2822)
        PHI     RE
        LDI     LOW (2822)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (3078)
        PHI     RE
        LDI     LOW (3078)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        LDI     HIGH (3587)
        PHI     RE
        LDI     LOW (3587)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        LDI     HIGH (3843)
        PHI     RE
        LDI     LOW (3843)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        LDI     HIGH (4099)
        PHI     RE
        LDI     LOW (4099)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX31)
        PHI     RB
        LDI     LOW (TX31)
        PLO     RB
        LDI     HIGH (4355)
        PHI     RE
        LDI     LOW (4355)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX32)
        PHI     RB
        LDI     LOW (TX32)
        PLO     RB
        LDI     HIGH (4611)
        PHI     RE
        LDI     LOW (4611)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX33)
        PHI     RB
        LDI     LOW (TX33)
        PLO     RB
        LDI     HIGH (4867)
        PHI     RE
        LDI     LOW (4867)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX34)
        PHI     RB
        LDI     LOW (TX34)
        PLO     RB
        LDI     HIGH (5387)
        PHI     RE
        LDI     LOW (5387)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX35)
        PHI     RB
        LDI     LOW (TX35)
        PLO     RB
        LDI     HIGH (5901)
        PHI     RE
        LDI     LOW (5901)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (261)
        PHI     RE
        LDI     LOW (261)
        PLO     RE
        LDI     129
        SEP     R1
        LDI     HIGH (288)
        PHI     RE
        LDI     LOW (288)
        PLO     RE
        LDI     142
        SEP     R1
        LDI     HIGH (262)
        PHI     RE
        LDI     LOW (262)
        PLO     RE
        LDI     130
        SEP     R1
        LDI     HIGH (289)
        PHI     RE
        LDI     LOW (289)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (263)
        PHI     RE
        LDI     LOW (263)
        PLO     RE
        LDI     131
        SEP     R1
        LDI     HIGH (290)
        PHI     RE
        LDI     LOW (290)
        PLO     RE
        LDI     32
        SEP     R1
        LDI     HIGH (517)
        PHI     RE
        LDI     LOW (517)
        PLO     RE
        LDI     132
        SEP     R1
        LDI     HIGH (544)
        PHI     RE
        LDI     LOW (544)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (518)
        PHI     RE
        LDI     LOW (518)
        PLO     RE
        LDI     133
        SEP     R1
        LDI     HIGH (545)
        PHI     RE
        LDI     LOW (545)
        PLO     RE
        LDI     139
        SEP     R1
        LDI     HIGH (519)
        PHI     RE
        LDI     LOW (519)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (546)
        PHI     RE
        LDI     LOW (546)
        PLO     RE
        LDI     140
        SEP     R1
        LDI     HIGH (HISC)
        PHI     RB
        LDI     LOW (HISC)
        PLO     RB
        LDI     HIGH (5906)
        PHI     RE
        LDI     LOW (5906)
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
        SEP     R4
        WORD    MUSINIT
TW1
        SEP     R4
        WORD    WAITVB
        SEP     R4
        WORD    VBDRAW
        SEP     R4
        WORD    SNDTICK
        SEP     R4
        WORD    GMUSIC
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
GMUSIC
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    GMX
        LDI     HIGH (MUST)
        PHI     RA
        LDI     LOW (MUST)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    GMX
        LDI     HIGH (MUSP)
        PHI     RA
        LDI     LOW (MUSP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDA     RB
        LBNZ    GM1
        LDI     HIGH (TUNE)
        PHI     RB
        LDI     LOW (TUNE)
        PLO     RB
        LDA     RB
GM1     PHI     RC
        LDI     25H
        PLO     RC
        LDA     RB
        PLO     R7
        LDI     HIGH (MUST)
        PHI     RA
        LDI     LOW (MUST)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     2
        PLO     R9
        LDI     HIGH (MUSP)
        PHI     RA
        LDI     LOW (MUSP)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        GHI     RC
        XRI     7FH
        LBZ     GMX
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
        SEP     R4
        WORD    SOUND
GMX     SEP     R5
MUSINIT
        LDI     HIGH (TUNE)
        PHI     RC
        LDI     LOW (TUNE)
        PLO     RC
        LDI     HIGH (MUSP)
        PHI     RA
        LDI     LOW (MUSP)
        PLO     RA
        GHI     RC
        STR     RA
        INC     RA
        GLO     RC
        STR     RA
        LDI     HIGH (MUST)
        PHI     RA
        LDI     LOW (MUST)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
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
        LDI     HIGH (MISSION)
        PHI     RA
        LDI     LOW (MISSION)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROOM)
        PHI     RA
        LDI     LOW (ROOM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MEN)
        PHI     RA
        LDI     LOW (MEN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SCIM)
        PHI     RA
        LDI     LOW (SCIM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (ENTX)
        PHI     RA
        LDI     LOW (ENTX)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (ENTY)
        PHI     RA
        LDI     LOW (ENTY)
        PLO     RA
        LDI     18
        STR     RA
        LDI     HIGH (HDIR)
        PHI     RA
        LDI     LOW (HDIR)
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
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDI     250
        STR     RA
        LDI     HIGH (FSUB)
        PHI     RA
        LDI     LOW (FSUB)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LTIM)
        PHI     RA
        LDI     LOW (LTIM)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LPH)
        PHI     RA
        LDI     LOW (LPH)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LPT)
        PHI     RA
        LDI     LOW (LPT)
        PLO     RA
        LDI     40
        STR     RA
        LDI     HIGH (CRYM)
        PHI     RD
        LDI     LOW (CRYM)
        PLO     RD
        LDI     HIGH (9)
        PHI     RE
        LDI     LOW (9)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        SEP     R4
        WORD    SILENCE
        SEP     R4
        WORD    LOADSCR
        LDI     HIGH (TX36)
        PHI     RB
        LDI     LOW (TX36)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     60
        STR     RA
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
MK4     GLO     R9
        XRI     20H
        LBZ     MK5
        GLO     R9
        XRI     5FH
        LBNZ    MK6
MK5
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (FIREQ)
        PHI     RA
        LDI     LOW (FIREQ)
        PLO     RA
        LDI     1
        STR     RA
        LBR     MN1
MK6     GLO     R9
        ANI     0DFH
        XRI     'A'
        LBNZ    MK7
        LDI     HIGH (AUTO)
        PHI     RA
        LDI     LOW (AUTO)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    AUTOD
        LBR     MN1
MK7
        LDI     HIGH (SPH)
        PHI     RA
        LDI     LOW (SPH)
        PLO     RA
        LDI     0
        STR     RA
        GLO     R9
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
        SMI     3
        LBNF    MAINW
        STR     RA
        SMI     3
        LBNF    MN1C
        LDI     2
        STR     RA
MN1C
        LDI     HIGH (ANIM)
        PHI     RA
        LDI     LOW (ANIM)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    HELI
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
        SEP     R4
        WORD    SHELLS
        SEP     R4
        WORD    OBJS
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
        SEP     R4
        WORD    SHOTS
        SEP     R4
        WORD    SHTOUCH
        SEP     R4
        WORD    LASERS
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    MN2
        LDI     HIGH (FSUB)
        PHI     RA
        LDI     LOW (FSUB)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     20
        LBNF    MN2
        LDI     0
        STR     RA
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    FUELD
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        XRI     30
        LBNZ    MN1D
        LDI     HIGH (TX37)
        PHI     RB
        LDI     LOW (TX37)
        PLO     RB
        LDI     HIGH (1546)
        PHI     RE
        LDI     LOW (1546)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQB
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDI     40
        STR     RA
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
        LDI     20
        SEP     R4
        WORD    SOUND
MN1D
        LDI     HIGH (FUEL)
        PHI     RA
        LDI     LOW (FUEL)
        PLO     RA
        LDN     RA
        LBNZ    MN2
        LDI     HIGH (INV)
        PHI     RA
        LDI     LOW (INV)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    CRASH
MN2
        LDI     HIGH (MSGT)
        PHI     RA
        LDI     LOW (MSGT)
        PLO     RA
        LDN     RA
        LBZ     MN3
        SMI     1
        STR     RA
        LBNZ    MN3
        SEP     R4
        WORD    MSGCLR
MN3
        SEP     R4
        WORD    DRAW
        SEP     R4
        WORD    SCORED
        LBR     MAINW
GAMEOVER
        LDI     HIGH (TX38)
        PHI     RB
        LDI     LOW (TX38)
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
HELIT   BYTE    081H, 082H, 083H, 084H, 085H, 086H, 087H, 088H, 089H, 08AH, 08BH, 08CH, 020H, 082H, 08DH, 084H
        BYTE    085H, 086H, 08EH, 088H, 020H, 08AH, 08BH, 08CH
BOOMT   BYTE    099H, 09AH, 099H, 09AH, 099H, 09AH, 09AH, 099H, 09AH, 099H, 09AH, 099H
OFF3    BYTE    000H, 001H, 002H, 010H, 011H, 012H
BITS    BYTE    001H, 002H, 004H, 008H, 010H
OSIZE   BYTE    011H, 011H, 011H, 011H, 011H, 011H, 011H, 011H
TCHR    BYTE    020H, 01CH, 01DH, 09EH, 09FH, 0DBH, 0DCH, 0DDH, 0DEH, 0DFH, 060H
TCLS    BYTE    000H, 001H, 001H, 001H, 001H, 001H, 001H, 006H, 006H, 001H, 000H
MROW
        WORD    MAP+0
        WORD    MAP+40
        WORD    MAP+80
        WORD    MAP+120
        WORD    MAP+160
        WORD    MAP+200
        WORD    MAP+240
        WORD    MAP+280
        WORD    MAP+320
        WORD    MAP+360
        WORD    MAP+400
        WORD    MAP+440
        WORD    MAP+480
        WORD    MAP+520
        WORD    MAP+560
        WORD    MAP+600
        WORD    MAP+640
        WORD    MAP+680
        WORD    MAP+720
        WORD    MAP+760
        WORD    MAP+800
        WORD    MAP+840
        WORD    MAP+880
RLEFT   BYTE    0FFH, 000H, 001H, 0FFH, 003H, 004H, 0FFH, 006H, 007H
RRIGHT  BYTE    001H, 002H, 0FFH, 004H, 005H, 0FFH, 007H, 008H, 0FFH
RUP     BYTE    0FFH, 0FFH, 0FFH, 000H, 001H, 002H, 003H, 004H, 005H
RDOWN   BYTE    003H, 004H, 005H, 006H, 007H, 008H, 0FFH, 0FFH, 0FFH
CRYTAB
        WORD    CRY0
        WORD    CRY1
        WORD    CRY2
        WORD    CRY3
        WORD    CRY4
        WORD    CRY5
        WORD    CRY6
        WORD    CRY7
        WORD    CRY8
CRY0    BYTE    004H, 050H, 002H, 0AFH, 002H, 0D7H, 002H, 053H, 003H
CRY1    BYTE    003H, 05DH, 002H, 061H, 002H, 06FH, 002H
CRY2    BYTE    003H, 066H, 001H, 0F2H, 001H, 0FFH, 001H
CRY3    BYTE    003H, 08DH, 002H, 099H, 002H, 0A4H, 002H
CRY4    BYTE    003H, 086H, 001H, 08CH, 002H, 0A4H, 002H
CRY5    BYTE    005H, 046H, 001H, 069H, 001H, 06EH, 001H, 0EDH, 001H, 0F9H, 001H
CRY6    BYTE    005H, 0E7H, 001H, 0D8H, 002H, 0FCH, 002H, 000H, 003H, 005H, 003H
CRY7    BYTE    004H, 02DH, 002H, 04FH, 002H, 055H, 002H, 04AH, 003H
CRY8    BYTE    004H, 036H, 002H, 05EH, 002H, 070H, 002H, 074H, 002H
SCRTAB
        WORD    SCR0
        WORD    SCR1
        WORD    SCR2
        WORD    SCR3
        WORD    SCR4
        WORD    SCR5
        WORD    SCR6
        WORD    SCR7
        WORD    SCR8
SCR0    BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 006H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 002H, 00AH, 010H, 00AH, 006H
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 009H, 002H, 00BH, 010H, 009H, 006H, 008H
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 002H, 010H, 00BH, 011H, 007H, 007H
        BYTE    007H, 007H, 000H, 008H, 010H, 00CH, 007H, 007H, 007H, 007H, 000H, 009H, 010H, 00BH, 007H, 007H
        BYTE    007H, 007H, 000H, 00AH, 010H, 00AH, 007H, 007H, 007H, 007H, 005H, 009H, 007H, 007H, 007H, 007H
        BYTE    005H, 011H, 007H, 007H, 007H, 007H, 006H, 008H, 007H, 007H, 007H, 007H, 006H, 008H, 007H, 007H
        BYTE    007H, 007H, 006H, 008H, 007H, 007H, 007H, 007H, 006H, 008H, 007H, 007H, 007H, 007H, 006H, 010H
        BYTE    007H, 007H, 007H, 006H, 050H, 006H, 008H, 007H, 007H, 006H, 009H, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 007H, 007H, 006H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 005H, 050H, 007H, 007H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 009H, 005H, 050H, 007H, 007H, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    011H, 001H, 04DH, 007H, 006H, 008H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 000H, 00BH, 010H, 00BH
        BYTE    007H, 004H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 000H, 010H, 00BH, 010H, 00AH, 050H, 007H
        BYTE    003H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 005H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 008H, 0FFH
SCR1    BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 007H, 000H, 009H, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H, 005H, 009H, 007H, 000H, 00AH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 008H, 007H, 005H, 009H, 007H, 000H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 007H, 005H, 011H, 007H, 000H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 005H, 009H, 007H
        BYTE    000H, 008H, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 005H, 009H, 007H, 007H, 002H, 019H, 007H
        BYTE    007H, 000H, 009H, 007H, 007H, 002H, 019H, 007H, 007H, 001H, 008H, 007H, 007H, 002H, 019H, 007H
        BYTE    007H, 007H, 007H, 005H, 019H, 007H, 007H, 007H, 007H, 005H, 019H, 007H, 007H, 007H, 007H, 005H
        BYTE    019H, 007H, 007H, 007H, 007H, 005H, 019H, 007H, 007H, 007H, 007H, 007H, 007H, 005H, 00AH, 010H
        BYTE    007H, 007H, 007H, 007H, 003H, 00CH, 003H, 050H, 002H, 050H, 007H, 004H, 050H, 002H, 00AH, 005H
        BYTE    010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 000H, 008H, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 000H, 009H, 010H, 00CH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H, 000H, 00AH, 011H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 007H, 000H, 00CH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H, 000H, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 007H, 000H, 008H, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 008H, 005H, 009H, 010H, 008H, 001H, 011H, 007H, 003H, 01EH, 005H
        BYTE    0FFH
SCR2    BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 011H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H
        BYTE    007H, 007H, 019H, 007H, 003H, 008H, 007H, 007H, 007H, 000H, 019H, 007H, 003H, 008H, 007H, 007H
        BYTE    007H, 000H, 019H, 007H, 002H, 050H, 010H, 007H, 007H, 007H, 000H, 019H, 004H, 00AH, 010H, 00BH
        BYTE    007H, 007H, 007H, 000H, 019H, 004H, 00BH, 010H, 00AH, 007H, 007H, 007H, 000H, 019H, 004H, 010H
        BYTE    00BH, 010H, 009H, 007H, 007H, 001H, 050H, 005H, 019H, 003H, 050H, 008H, 010H, 00BH, 010H, 00CH
        BYTE    007H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 011H, 00AH, 007H, 00AH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 009H, 007H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 008H, 007H, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 007H, 008H, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00CH, 007H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 011H, 00AH, 007H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH
        BYTE    010H, 009H, 007H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 008H
        BYTE    007H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 008H, 005H
        BYTE    009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 00AH, 023H, 009H
        BYTE    002H, 00EH, 00AH, 0FFH
SCR3    BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 005H, 009H, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00AH, 007H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 009H, 007H, 00BH, 010H, 00BH, 010H, 00BH, 011H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    008H, 007H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H
        BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 009H, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 00AH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H, 00BH, 010H, 00BH, 010H, 00BH, 011H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 007H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 009H
        BYTE    007H, 007H, 030H, 007H, 007H, 001H, 009H, 007H, 007H, 002H, 038H, 007H, 007H, 002H, 008H, 007H
        BYTE    007H, 002H, 038H, 007H, 007H, 002H, 008H, 007H, 007H, 002H, 038H, 007H, 007H, 002H, 010H, 007H
        BYTE    007H, 002H, 038H, 007H, 007H, 002H, 008H, 007H, 007H, 002H, 038H, 007H, 007H, 002H, 008H, 007H
        BYTE    003H, 050H, 005H, 030H, 003H, 050H, 007H, 001H, 050H, 002H, 008H, 007H, 001H, 009H, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H, 001H, 00AH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 011H, 007H, 001H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00CH, 007H, 001H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 007H, 001H, 008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 00CH, 010H, 005H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    008H, 00BH, 002H, 010H, 001H, 018H, 00BH, 0FFH
SCR4    BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 005H, 010H, 00CH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 007H, 010H, 00CH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H, 008H, 010H, 00CH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 009H, 011H, 007H, 007H, 007H, 007H, 006H
        BYTE    008H, 007H, 007H, 007H, 007H, 006H, 008H, 007H, 007H, 007H, 007H, 006H, 008H, 007H, 007H, 007H
        BYTE    007H, 006H, 008H, 007H, 007H, 007H, 007H, 006H, 010H, 007H, 007H, 007H, 004H, 050H, 007H, 000H
        BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 006H, 019H, 006H, 008H, 007H, 007H, 007H, 005H
        BYTE    019H, 006H, 008H, 007H, 007H, 007H, 005H, 019H, 006H, 008H, 007H, 007H, 007H, 005H, 019H, 006H
        BYTE    010H, 007H, 007H, 007H, 005H, 019H, 006H, 008H, 007H, 007H, 007H, 005H, 019H, 006H, 008H, 007H
        BYTE    003H, 050H, 007H, 007H, 006H, 050H, 001H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 00AH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 011H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 007H, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H, 008H, 010H, 00BH, 010H, 00BH, 010H, 00CH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 005H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 00CH, 024H, 00FH, 001H
        BYTE    00DH, 00AH, 001H, 011H, 011H, 002H, 016H, 008H, 0FFH
SCR5    BYTE    008H, 010H, 00AH, 005H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH
        BYTE    010H, 009H, 005H, 008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH
        BYTE    010H, 008H, 005H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH
        BYTE    010H, 005H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H, 007H
        BYTE    007H, 007H, 006H, 008H, 007H, 007H, 007H, 007H, 006H, 008H, 007H, 007H, 007H, 007H, 006H, 008H
        BYTE    007H, 007H, 007H, 007H, 006H, 008H, 005H, 050H, 007H, 007H, 007H, 007H, 010H, 000H, 050H, 003H
        BYTE    050H, 007H, 007H, 006H, 030H, 046H, 030H, 009H, 010H, 00BH, 010H, 007H, 008H, 010H, 00BH, 010H
        BYTE    008H, 007H, 007H, 00AH, 010H, 00BH, 007H, 009H, 010H, 00BH, 010H, 007H, 007H, 00BH, 010H, 00AH
        BYTE    005H, 050H, 000H, 00AH, 010H, 00BH, 001H, 050H, 007H, 004H, 00CH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 007H, 001H, 011H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00AH, 007H, 001H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 009H, 007H, 001H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    008H, 007H, 001H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H
        BYTE    001H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 001H, 011H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 001H, 009H, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H, 001H, 00AH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 007H, 001H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 005H, 009H, 010H, 008H, 003H, 00CH, 007H, 002H, 019H
        BYTE    008H, 001H, 018H, 00DH, 0FFH
SCR6    BYTE    008H, 010H, 009H, 005H, 008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 007H, 000H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00AH
        BYTE    007H, 000H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H
        BYTE    000H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 011H, 007H, 000H, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 007H, 000H, 008H, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 000H, 009H, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 000H, 00AH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H, 004H, 019H, 007H, 005H, 00BH, 010H, 00BH
        BYTE    011H, 00AH, 007H, 001H, 019H, 007H, 005H, 010H, 00BH, 010H, 00CH, 010H, 009H, 007H, 001H, 019H
        BYTE    007H, 005H, 008H, 010H, 00BH, 010H, 00CH, 010H, 008H, 007H, 001H, 019H, 007H, 005H, 009H, 010H
        BYTE    00BH, 010H, 00CH, 010H, 002H, 050H, 005H, 019H, 007H, 005H, 00AH, 010H, 00BH, 010H, 00CH, 01FH
        BYTE    018H, 000H, 019H, 007H, 007H, 006H, 011H, 00AH, 007H, 001H, 019H, 007H, 007H, 007H, 008H, 010H
        BYTE    009H, 007H, 001H, 019H, 007H, 007H, 007H, 009H, 010H, 008H, 007H, 001H, 019H, 007H, 007H, 007H
        BYTE    00AH, 010H, 007H, 001H, 019H, 007H, 007H, 007H, 00BH, 003H, 050H, 004H, 019H, 007H, 007H, 007H
        BYTE    010H, 00AH, 050H, 002H, 050H, 003H, 050H, 019H, 007H, 007H, 007H, 008H, 010H, 00BH, 010H, 00BH
        BYTE    010H, 009H, 019H, 007H, 007H, 006H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 008H, 019H, 007H, 007H
        BYTE    006H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 008H, 00DH, 006H, 013H, 003H, 009H, 00FH, 0FFH
SCR7    BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 005H, 009H, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00AH, 007H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 009H, 007H, 00BH, 010H, 00BH, 010H, 00BH, 011H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    008H, 007H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H
        BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 009H, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 00AH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 009H, 004H, 030H, 007H, 007H, 011H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 008H, 004H, 038H, 007H, 007H, 000H, 008H, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 004H, 038H, 007H, 007H, 000H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 004H, 038H
        BYTE    007H, 007H, 000H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 004H, 038H, 007H, 007H, 000H, 008H
        BYTE    007H, 007H, 004H, 038H, 007H, 005H, 050H, 007H, 007H, 007H, 038H, 007H, 050H, 004H, 050H, 007H
        BYTE    007H, 007H, 038H, 001H, 008H, 010H, 00BH, 010H, 00BH, 010H, 00AH, 007H, 007H, 005H, 038H, 001H
        BYTE    009H, 010H, 00BH, 010H, 00BH, 010H, 009H, 007H, 007H, 005H, 038H, 001H, 00AH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 008H, 007H, 007H, 005H, 038H, 001H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H, 007H
        BYTE    005H, 038H, 001H, 010H, 00BH, 010H, 00BH, 010H, 00CH, 007H, 007H, 004H, 030H, 001H, 008H, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 000H, 050H, 007H, 007H, 005H, 009H, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    008H, 001H, 018H, 009H, 001H, 018H, 00FH, 003H, 020H, 00BH, 0FFH
SCR8    BYTE    008H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00AH, 005H, 010H, 00CH
        BYTE    010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 008H, 007H, 001H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 007H, 001H, 00CH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 007H, 001H, 011H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00BH, 010H, 00AH, 007H, 001H, 009H, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 00BH, 010H, 009H, 007H, 001H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 008H, 007H, 001H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH
        BYTE    010H, 007H, 001H, 009H, 007H, 007H, 004H, 009H, 010H, 008H, 030H, 007H, 003H, 010H, 007H, 007H
        BYTE    003H, 019H, 003H, 038H, 007H, 003H, 008H, 007H, 007H, 003H, 019H, 003H, 038H, 007H, 003H, 008H
        BYTE    007H, 007H, 003H, 019H, 003H, 038H, 007H, 003H, 008H, 007H, 007H, 003H, 019H, 003H, 038H, 007H
        BYTE    003H, 008H, 007H, 007H, 003H, 019H, 003H, 038H, 007H, 003H, 010H, 005H, 050H, 007H, 004H, 019H
        BYTE    003H, 038H, 007H, 003H, 009H, 004H, 050H, 007H, 004H, 019H, 001H, 050H, 000H, 030H, 000H, 050H
        BYTE    007H, 001H, 00AH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 010H, 00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00BH, 011H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    00CH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H, 00BH, 010H
        BYTE    008H, 00EH, 023H, 00FH, 001H, 011H, 010H, 002H, 00AH, 00CH, 0FFH
TUNE    BYTE    031H, 007H, 031H, 007H, 021H, 007H, 031H, 007H, 025H, 007H, 031H, 007H, 029H, 007H, 02CH, 007H
        BYTE    031H, 007H, 031H, 007H, 021H, 007H, 031H, 007H, 025H, 007H, 031H, 007H, 029H, 007H, 02CH, 007H
        BYTE    03EH, 007H, 03EH, 007H, 029H, 007H, 03EH, 007H, 021H, 007H, 03EH, 007H, 025H, 007H, 029H, 007H
        BYTE    038H, 007H, 038H, 007H, 025H, 007H, 038H, 007H, 02CH, 007H, 025H, 007H, 01BH, 007H, 01FH, 007H
        BYTE    021H, 015H, 018H, 007H, 018H, 00EH, 01BH, 00EH, 01FH, 015H, 021H, 007H, 025H, 01CH, 029H, 00EH
        BYTE    025H, 00EH, 021H, 00EH, 031H, 00EH, 02CH, 02AH, 07FH, 00EH, 021H, 015H, 018H, 007H, 018H, 00EH
        BYTE    015H, 00EH, 014H, 015H, 015H, 007H, 018H, 01CH, 01BH, 00EH, 01FH, 00EH, 021H, 00EH, 025H, 00EH
        BYTE    021H, 02AH, 07FH, 00EH, 031H, 007H, 031H, 007H, 021H, 007H, 031H, 007H, 025H, 007H, 031H, 007H
        BYTE    029H, 007H, 02CH, 007H, 031H, 007H, 031H, 007H, 021H, 007H, 031H, 007H, 025H, 007H, 031H, 007H
        BYTE    029H, 007H, 02CH, 007H, 03EH, 007H, 03EH, 007H, 029H, 007H, 03EH, 007H, 021H, 007H, 03EH, 007H
        BYTE    025H, 007H, 029H, 007H, 03EH, 007H, 03EH, 007H, 029H, 007H, 03EH, 007H, 021H, 007H, 03EH, 007H
        BYTE    025H, 007H, 029H, 007H, 01FH, 00EH, 01BH, 00EH, 018H, 01CH, 01BH, 00EH, 01FH, 00EH, 021H, 01CH
        BYTE    025H, 00EH, 021H, 00EH, 01FH, 00EH, 025H, 00EH, 021H, 01CH, 034H, 01CH, 031H, 00EH, 029H, 00EH
        BYTE    021H, 00EH, 018H, 00EH, 01AH, 015H, 021H, 007H, 02CH, 01CH, 029H, 00EH, 02CH, 00EH, 031H, 00EH
        BYTE    034H, 00EH, 031H, 02AH, 07FH, 00EH, 038H, 007H, 038H, 007H, 025H, 007H, 038H, 007H, 02CH, 007H
        BYTE    025H, 007H, 01BH, 007H, 01FH, 007H, 031H, 007H, 031H, 007H, 021H, 007H, 031H, 007H, 025H, 007H
        BYTE    031H, 007H, 029H, 007H, 02CH, 007H, 031H, 007H, 031H, 007H, 021H, 007H, 031H, 007H, 025H, 007H
        BYTE    031H, 007H, 029H, 007H, 02CH, 007H, 000H
TX1      TEXT    "AUTO"
        BYTE    0
TX2      TEXT    "    "
        BYTE    0
TX3      TEXT    "FUEL"
        BYTE    0
TX4      TEXT    "MEN"
        BYTE    0
TX5      TEXT    "/5"
        BYTE    0
TX6      TEXT    "  MISSION COMPLETE  "
        BYTE    0
TX12     TEXT    "    MAN RESCUED     "
        BYTE    0
TX13     TEXT    "ALL ABOARD - TO BASE"
        BYTE    0
TX19     TEXT    "ROTOR  RESCUE"
        BYTE    0
TX20     TEXT    "FIVE SCIENTISTS ARE TRAPPED IN THE"
        BYTE    0
TX21     TEXT    "CAVES UNDER THE MOUNTAIN. FLY IN,"
        BYTE    0
TX22     TEXT    "PICK THEM UP AND BRING THEM BACK."
        BYTE    0
TX23     TEXT    "ARROWS       FLY"
        BYTE    0
TX24     TEXT    "SPACE        FIRE, HOLD TO REPEAT"
        BYTE    0
TX25     TEXT    "A            AUTO FIRE ON/OFF"
        BYTE    0
TX26     TEXT    "M            SOUND ON/OFF"
        BYTE    0
TX27     TEXT    "ESC          QUIT"
        BYTE    0
TX28     TEXT    "SHOOT THROUGH THE PINK BLOCKS. WAIT"
        BYTE    0
TX29     TEXT    "FOR THE RED BEAMS TO SWITCH OFF."
        BYTE    0
TX30     TEXT    "TOUCH A SCIENTIST TO PICK HIM UP AND"
        BYTE    0
TX31     TEXT    "FLY THROUGH CRYSTALS FOR 50 POINTS."
        BYTE    0
TX32     TEXT    "LAND ON THE YELLOW PAD TO REFUEL,"
        BYTE    0
TX33     TEXT    "AND WITH ALL FIVE ABOARD TO FINISH."
        BYTE    0
TX34     TEXT    "SPACE  TO  START"
        BYTE    0
TX35     TEXT    "HIGH"
        BYTE    0
TX36     TEXT    "FIND FIVE SCIENTISTS"
        BYTE    0
TX37     TEXT    "      LOW FUEL      "
        BYTE    0
TX38     TEXT    "     GAME OVER      "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0DFH, 080H, 080H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FFH, 086H, 0BFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FEH, 080H, 0A0H
        BYTE    0B1H, 0BFH, 0BFH, 0B1H, 080H, 080H, 0C1H, 080H, 0B3H, 0B3H, 0BFH, 0BFH, 0BFH, 090H, 0FFH, 080H
        BYTE    0B8H, 0BCH, 0BEH, 0BCH, 0B0H, 0A0H, 0F8H, 080H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0DFH, 080H, 081H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FFH, 098H, 0BFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0FEH, 080H, 080H
        BYTE    087H, 08FH, 09FH, 08FH, 083H, 081H, 0C7H, 080H, 0B3H, 0B3H, 0BFH, 0BFH, 0BFH, 082H, 0FFH, 080H
        BYTE    0A3H, 0BFH, 0BFH, 0A3H, 080H, 080H, 0E0H, 080H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 080H, 0A0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 080H, 081H, 0CCH, 0CCH, 0FFH, 0CCH, 05EH, 052H, 052H, 040H
        BYTE    0EDH, 0DEH, 0CCH, 0CCH, 05EH, 052H, 061H, 040H, 000H, 01EH, 0FFH, 0FFH, 01EH, 03FH, 0FFH, 0C0H
        BYTE    000H, 01EH, 0FFH, 0FFH, 01EH, 03FH, 0FFH, 0C0H, 080H, 08EH, 0BFH, 0BEH, 09CH, 08EH, 09FH, 080H
        BYTE    080H, 09CH, 0BFH, 09FH, 08EH, 09CH, 0BEH, 080H, 021H, 01EH, 012H, 012H, 01EH, 021H, 000H, 000H
        BYTE    00CH, 01EH, 033H, 033H, 01EH, 00CH, 000H, 000H, 080H, 080H, 080H, 0BFH, 080H, 080H, 080H, 080H
        BYTE    000H, 00CH, 09EH, 0BFH, 03FH, 01EH, 00CH, 000H, 0A4H, 092H, 00CH, 03FH, 00CH, 012H, 0A1H, 080H
        BYTE    012H, 021H, 080H, 0A1H, 080H, 0A1H, 012H, 000H, 0FFH, 0CCH, 09EH, 0BFH, 09EH, 092H, 080H, 080H
        BYTE    077H, 07FH, 07DH, 07FH, 06FH, 07FH, 07BH, 07FH, 07FH, 06FH, 07FH, 07BH, 07FH, 077H, 07FH, 07DH
        BYTE    07FH, 065H, 07FH, 069H, 07FH, 065H, 07FH, 040H, 077H, 065H, 066H, 069H, 07BH, 065H, 077H, 040H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 062H, 045H, 060H, 049H, 068H, 044H, 065H, 040H
        BYTE    0FFH, 0E1H, 0EDH, 0EDH, 0EDH, 0EDH, 0E1H, 0FFH, 00CH, 008H, 00CH, 004H, 00CH, 008H, 00CH, 004H
        BYTE    000H, 000H, 02AH, 015H, 000H, 000H, 000H, 000H, 0BFH, 0ADH, 0BFH, 080H, 080H, 080H, 080H, 080H
        BYTE    0C0H, 0C0H, 0C4H, 0CEH, 0DBH, 0CEH, 0C4H, 0C0H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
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

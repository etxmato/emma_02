;=====================================================================
; GAMMON.ASM - GAMMON for the COMX-35 (1802 machine code, A18 syntax)
; An original backgammon game.  Start: CALL(@4500).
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
BRD     EQU     08000H
UST     EQU     08100H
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
OB      EQU     0AA29H
OO      EQU     0AA2AH
USP     EQU     0AA2BH
MK      EQU     0AA2CH
MD      EQU     0AA2DH
MQ      EQU     0AA2EH
MB      EQU     0AA2FH
RET     EQU     0AA30H
DN      EQU     0AA31H
DV1     EQU     0AA32H
DV2     EQU     0AA33H
DBL     EQU     0AA34H
NEED    EQU     0AA35H
EV      EQU     0AA36H
BV      EQU     0AA38H
PN      EQU     0AA3AH
PLAN    EQU     0AA3BH
BP      EQU     0AA43H
BPN     EQU     0AA4BH
STEP    EQU     0AA4CH
REM     EQU     0AA4DH
TURN    EQU     0AA4EH
PLAYERS EQU     0AA4FH
CURP    EQU     0AA50H
SELP    EQU     0AA51H
DIE1    EQU     0AA52H
DIE2    EQU     0AA53H
KEY     EQU     0AA54H
TMPD    EQU     0AA55H
TMPE    EQU     0AA56H
DRP     EQU     0AA57H
WINS    EQU     0AA58H
PTS     EQU     0AA5AH
LMOVES  EQU     0AA5BH
LMN     EQU     0AA63H
FIRST   EQU     0AA64H
TQ      EQU     0AA65H
TD      EQU     0AA66H
XA      EQU     0AA67H
XB      EQU     0AA68H
YA      EQU     0AA69H
YB      EQU     0AA6AH
UDN     EQU     0AA6BH
UDL     EQU     0AA6CH
CURR    EQU     0AA70H
CURI    EQU     0AA71H
SELR    EQU     0AA72H
NMASK   EQU     0AA73H
CTI     EQU     0AA74H
DIST    EQU     0AA75H
CUBE    EQU     0AA76H
CUBEOWN EQU     0AA77H
MP      EQU     0AA78H
OP      EQU     0AA7AH
NYEL    EQU     0AA7CH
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
CANMOVE
        LDI     HIGH BRD
        PHI     RD
        GLO     R9
        PLO     RD
        LDN     RD
        LBZ     CMN
        LDI     25
        PLO     RD
        LDN     RD
        LBZ     CM1
        GLO     R9
        XRI     25
        LBNZ    CMN
CM1     GHI     R9
        STR     R2
        GLO     R9
        SM
        LBNF    CM3
        LBZ     CM3
        ADI     20H
        PLO     RD
        LDN     RD
        SMI     2
        LBDF    CMN
CMY     LDI     1
        SEP     R5
CM3     LDI     7
        PLO     RD
CM4     LDN     RD
        LBNZ    CMN
        INC     RD
        GLO     RD
        XRI     26
        LBNZ    CM4
        GHI     R9
        STR     R2
        GLO     R9
        XOR
        LBZ     CMY
        GLO     R9
        PLO     RD
CM5     INC     RD
        GLO     RD
        XRI     7
        LBZ     CMY
        LDN     RD
        LBZ     CM5
CMN     LDI     0
        SEP     R5
MOVE
        LDI     HIGH BRD
        PHI     RD
        LDI     HIGH (USP)
        PHI     RA
        LDI     LOW (USP)
        PLO     RA
        LDN     RA
        PLO     RC
        LDI     HIGH UST
        PHI     RC
        GLO     R9
        STR     RC
        INC     RC
        PLO     RD
        LDN     RD
        SMI     1
        STR     RD
        GHI     R9
        STR     R2
        GLO     R9
        SM
        LBNF    MV3
        LBZ     MV3
        STR     RC
        INC     RC
        PLO     RD
        LDN     RD
        ADI     1
        STR     RD
        GLO     RD
        ADI     20H
        PLO     RD
        LDN     RD
        XRI     1
        LBNZ    MV2
        STR     RD
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     1
        LBR     MV4
MV2     LDI     0
        LBR     MV4
MV3     LDI     0
        STR     RC
        INC     RC
        PLO     RD
        LDN     RD
        ADI     1
        STR     RD
        LDI     0
MV4     STR     RC
        INC     RC
        GLO     RC
        PLO     R7
        LDI     HIGH (USP)
        PHI     RA
        LDI     LOW (USP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
UNDO1
        LDI     HIGH BRD
        PHI     RD
        LDI     HIGH (USP)
        PHI     RA
        LDI     LOW (USP)
        PLO     RA
        LDN     RA
        SMI     3
        STR     RA
        PLO     RC
        LDI     HIGH UST
        PHI     RC
        LDA     RC
        PLO     RD
        LDN     RD
        ADI     1
        STR     RD
        LDA     RC
        PLO     RD
        LDN     RD
        SMI     1
        STR     RD
        LDN     RC
        LBZ     UN1
        GLO     RD
        ADI     20H
        PLO     RD
        LDI     1
        STR     RD
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
UN1     SEP     R5
MUD
        LDI     HIGH (MB)
        PHI     RA
        LDI     LOW (MB)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MQ)
        PHI     RA
        LDI     LOW (MQ)
        PLO     RA
        LDI     25
        STR     RA
MZ1
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (MQ)
        PHI     RA
        LDI     LOW (MQ)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    CANMOVE
        LBZ     MZ5
        SEP     R4
        WORD    MOVE
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        LDN     RA
        SMI     1
        LBZ     MZ2
        LDI     HIGH (MB)
        PHI     RA
        LDI     LOW (MB)
        PLO     RA
        LDN     RA
        STXD
        DEC     RA
        LDN     RA
        STXD
        DEC     RA
        LDN     RA
        STXD
        DEC     RA
        LDN     RA
        STXD
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    MUD
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        IRX
        LDXA
        STR     RA
        INC     RA
        LDXA
        STR     RA
        INC     RA
        LDXA
        STR     RA
        INC     RA
        LDX
        STR     RA
        LDI     HIGH (RET)
        PHI     RA
        LDI     LOW (RET)
        PLO     RA
        LDN     RA
        ADI     1
        LBR     MZ3
MZ2     LDI     1
MZ3     PLO     R8
        SEP     R4
        WORD    UNDO1
        LDI     HIGH (MB)
        PHI     RA
        LDI     LOW (MB)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R8
        SM
        LBNF    MZ5
        LBZ     MZ5
        GLO     R8
        PLO     R7
        LDI     HIGH (MB)
        PHI     RA
        LDI     LOW (MB)
        PLO     RA
        GLO     R7
        STR     RA
        STR     R2
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        LDN     RA
        XOR
        LBZ     MZ9
MZ5
        LDI     HIGH (MQ)
        PHI     RA
        LDI     LOW (MQ)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MZ1
MZ9
        LDI     HIGH (MB)
        PHI     RA
        LDI     LOW (MB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (RET)
        PHI     RA
        LDI     LOW (RET)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
MAXUSE
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        LBZ     MX0
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBNZ    MX1
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     MX2
MX1
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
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
        WORD    MUD
        LDI     HIGH (RET)
        PHI     RA
        LDI     LOW (RET)
        PLO     RA
        LDN     RA
        SEP     R5
MX0
        LDI     HIGH (RET)
        PHI     RA
        LDI     LOW (RET)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
MX2
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (XA)
        PHI     RA
        LDI     LOW (XA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (XB)
        PHI     RA
        LDI     LOW (XB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MX2A
        XRI     2
        LBZ     MX2X
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (XA)
        PHI     RA
        LDI     LOW (XA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (XB)
        PHI     RA
        LDI     LOW (XB)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    MX2A
MX2X
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (RET)
        PHI     RA
        LDI     LOW (RET)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
MX2A    LDI     25
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
MA1
        LDI     HIGH (XA)
        PHI     RA
        LDI     LOW (XA)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    CANMOVE
        LBZ     MA5
        SEP     R4
        WORD    MOVE
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (XB)
        PHI     RA
        LDI     LOW (XB)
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
        WORD    MUD
        SEP     R4
        WORD    UNDO1
        LDI     HIGH (RET)
        PHI     RA
        LDI     LOW (RET)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R8
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R8
        SM
        LBNF    MA5
        LBZ     MA5
        GLO     R8
        PLO     R7
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        GLO     R7
        STR     RA
        XRI     2
        LBZ     MAX
MA5
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MA1
MAX
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        SEP     R5
LEGAL1
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    CANMOVE
        LBZ     LGN
        SEP     R4
        WORD    MAXUSE
        PLO     R7
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        SMI     1
        LBZ     LG3
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBZ     LG2
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     R7
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     LG2A
LG2
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        XOR
        LBZ     LG2B
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     LG2A
LG2B
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MD)
        PHI     RA
        LDI     LOW (MD)
        PLO     RA
        GLO     R7
        STR     RA
LG2A
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    MOVE
        SEP     R4
        WORD    MUD
        SEP     R4
        WORD    UNDO1
        LDI     HIGH (RET)
        PHI     RA
        LDI     LOW (RET)
        PLO     RA
        LDN     RA
        ADI     1
        LBR     LG4
LG3     LDI     1
LG4     STR     R2
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        LDN     RA
        SD
        LBNF    LGN
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    LGY
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    LGY
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBNZ    LGY
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        SM
        LBDF    LG5
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        LBR     LG6
LG5
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
LG6
        PLO     R7
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        GLO     R7
        STR     RA
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        XOR
        LBZ     LGY
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    ANYMOVE
        LBNZ    LGN
LGY     LDI     1
        SEP     R5
LGN     LDI     0
        SEP     R5
ANYMOVE PHI     R9
        LDI     25
        PLO     R9
AM1
        SEP     R4
        WORD    CANMOVE
        LBNZ    AMY
        DEC     R9
        GLO     R9
        LBNZ    AM1
        LDI     0
        SEP     R5
AMY     LDI     1
        SEP     R5
MULADD  LDI     0
        PHI     R7
        PLO     R7
        GHI     R8
        PHI     RC
        LBZ     ML2
ML1     GLO     R8
        STR     R2
        GLO     R7
        ADD
        PLO     R7
        GHI     R7
        ADCI    0
        PHI     R7
        GHI     RC
        SMI     1
        PHI     RC
        LBNZ    ML1
ML2     GLO     RF
        LBNZ    ML3
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        SEX     RA
        GLO     R7
        ADD
        STR     RA
        DEC     RA
        GHI     R7
        ADC
        STR     RA
        SEX     R2
        LBR     ML4
ML3
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        SEX     RA
        GLO     R7
        SD
        STR     RA
        DEC     RA
        GHI     R7
        SDB
        STR     RA
        SEX     R2
ML4     LDI     0
        PHI     R7
        SEP     R5
EVAL
        LDI     HIGH BRD
        PHI     RD
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     1
        PLO     R9
EV1     GLO     R9
        PLO     RD
        LDN     RD
        PHI     R8
        GLO     R9
        PLO     R8
        LDI     1
        PLO     RF
        SEP     R4
        WORD    MULADD
        SEP     R4
        WORD    MULADD
        GLO     R9
        XRI     25
        LBZ     EV2
        GLO     R9
        ADI     20H
        PLO     RD
        LDN     RD
        PHI     R8
        GLO     R9
        SDI     25
        PLO     R8
        LDI     0
        PLO     RF
        SEP     R4
        WORD    MULADD
        SEP     R4
        WORD    MULADD
EV2     INC     R9
        GLO     R9
        XRI     26
        LBNZ    EV1
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     50
        PLO     R8
        LDI     0
        PLO     RF
        SEP     R4
        WORD    MULADD
        LDI     HIGH BRD
        PHI     RD
        LDI     0
        PLO     RD
        LDN     RD
        PHI     R8
        LDI     3
        PLO     R8
        LDI     0
        PLO     RF
        SEP     R4
        WORD    MULADD
        LDI     HIGH BRD
        PHI     RD
        LDI     25
        PLO     RD
EV3     LDN     RD
        LBNZ    EV4
        DEC     RD
        GLO     RD
        LBNZ    EV3
EV4     GLO     RD
        PLO     R9
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        LBNZ    EV6
        LDI     HIGH BRD
        PHI     RD
        LDI     21H
        PLO     RD
EV5     LDN     RD
        LBNZ    EV5A
        INC     RD
        GLO     RD
        XRI     39H
        LBNZ    EV5
EV5A    GLO     RD
        SMI     20H
        LBR     EV6A
EV6     LDI     0
EV6A    STR     R2
        GLO     R9
        SM
        LBNF    EVX
        LBZ     EVX
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     12
        PLO     R8
        LDI     0
        PLO     RF
        SEP     R4
        WORD    MULADD
        LDI     HIGH BRD
        PHI     RD
        LDI     25
        PLO     RD
        LDN     RD
        PHI     R8
        LDI     10
        PLO     R8
        LDI     1
        PLO     RF
        SEP     R4
        WORD    MULADD
        LDI     1
        PLO     R9
EV7
        LDI     HIGH BRD
        PHI     RD
        GLO     R9
        PLO     RD
        LDN     RD
        LBZ     EV9
        SMI     2
        LBNF    EVB
        GLO     R9
        SMI     7
        LBDF    EV7A
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        SEX     RA
        LDI     6
        ADD
        STR     RA
        DEC     RA
        LDI     0
        ADC
        STR     RA
        SEX     R2
        LBR     EV7B
EV7A    GLO     R9
        SMI     12
        LBDF    EV7B
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        SEX     RA
        LDI     3
        ADD
        STR     RA
        DEC     RA
        LDI     0
        ADC
        STR     RA
        SEX     R2
EV7B
        LDI     HIGH BRD
        PHI     RD
        GLO     R9
        PLO     RD
        LDN     RD
        SMI     4
        LBNF    EV9
        ADI     1
        PHI     R8
        LDI     1
        PLO     R8
        PLO     RF
        SEP     R4
        WORD    MULADD
        LBR     EV9
EVB     LDI     0
        PLO     RE
        PHI     RE
        LDI     1
        PLO     RC
EVB1    GLO     RC
        STR     R2
        GLO     R9
        SM
        LBNF    EVB5
        LBNZ    EVB2
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        LBR     EVB3
EVB2    ADI     20H
        PLO     RD
        LDI     HIGH BRD
        PHI     RD
        LDN     RD
EVB3    STR     R2
        GLO     RC
        SMI     7
        LBDF    EVB4
        GLO     RE
        ADD
        PLO     RE
        LBR     EVB5
EVB4    GHI     RE
        ADD
        PHI     RE
EVB5    INC     RC
        GLO     RC
        XRI     13
        LBNZ    EVB1
        GLO     RE
        SHL
        SHL
        STR     R2
        GHI     RE
        ADD
        PLO     R8
        GLO     R9
        SHR
        SHR
        SHR
        ADI     2
        PHI     R8
        LDI     1
        PLO     RF
        SEP     R4
        WORD    MULADD
EV9     INC     R9
        GLO     R9
        XRI     25
        LBNZ    EV7
EVX     SEP     R5
FLIP
        LDI     HIGH BRD
        PHI     RD
        LDI     1
        PLO     R9
FP1     GLO     R9
        SDI     25
        ADI     20H
        PLO     RD
        LDN     RD
        PLO     R8
        GLO     R9
        SDI     25
        PLO     RD
        LDN     RD
        PHI     R8
        GLO     R9
        ADI     40H
        PLO     RD
        GLO     R8
        STR     RD
        GLO     R9
        ADI     60H
        PLO     RD
        GHI     R8
        STR     RD
        INC     R9
        GLO     R9
        XRI     25
        LBNZ    FP1
        LDI     1
        PLO     R9
FP2     GLO     R9
        ADI     40H
        PLO     RD
        LDN     RD
        PLO     R8
        GLO     R9
        ADI     60H
        PLO     RD
        LDN     RD
        PHI     R8
        GLO     R9
        PLO     RD
        GLO     R8
        STR     RD
        GLO     R9
        ADI     20H
        PLO     RD
        GHI     R8
        STR     RD
        INC     R9
        GLO     R9
        XRI     25
        LBNZ    FP2
        LDI     25
        PLO     RD
        LDN     RD
        PLO     R8
        LDI     0
        PLO     RD
        LDN     RD
        PHI     R8
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (OO)
        PHI     RA
        LDI     LOW (OO)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH BRD
        PHI     RD
        LDI     25
        PLO     RD
        GLO     RE
        STR     RD
        LDI     0
        PLO     RD
        GHI     RE
        STR     RD
        GLO     R8
        PLO     R7
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     R8
        PLO     R7
        LDI     HIGH (OO)
        PHI     RA
        LDI     LOW (OO)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
COMPUTE
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BPN)
        PHI     RA
        LDI     LOW (BPN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        GLO     R7
        STR     RA
        STR     R2
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        XOR
        LBZ     SD1
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDI     2
        STR     RA
        LBR     SD1X
SD1
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDI     4
        STR     RA
SD1X
        SEP     R4
        WORD    MAXUSE
        PLO     R7
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        GLO     R7
        STR     RA
        LBZ     CPX
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBNZ    CPD
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        LDI     128
        STR     RA
        LDI     HIGH (BV+1)
        PHI     RA
        LDI     LOW (BV+1)
        PLO     RA
        LDI     0
        STR     RA
CPO0
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDI     25
        STR     RA
CPA0
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    CANMOVE
        LBZ     CPN0
        SEP     R4
        WORD    MOVE
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    CPS0
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDI     25
        STR     RA
CPB0
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    CANMOVE
        LBZ     CPC0
        SEP     R4
        WORD    MOVE
        SEP     R4
        WORD    EVAL
        SEP     R4
        WORD    UNDO1
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BV+1)
        PHI     RA
        LDI     LOW (BV+1)
        PLO     RA
        LDN     RA
        SM
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDN     RA
        XRI     80H
        STR     R2
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        LDN     RA
        XRI     80H
        SMB
        LBNF    CPG0
        LBR     CPC0
CPG0
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (BP)
        PHI     RA
        LDI     LOW (BP)
        PLO     RA
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BP)
        PHI     RA
        LDI     LOW (BP)
        PLO     RA
        LDN     R2
        STR     RA
        INC     RA
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP+1)
        PHI     RA
        LDI     LOW (BP+1)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP+2)
        PHI     RA
        LDI     LOW (BP+2)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP+3)
        PHI     RA
        LDI     LOW (BP+3)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BPN)
        PHI     RA
        LDI     LOW (BPN)
        PLO     RA
        LDI     2
        STR     RA
CPC0
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    CPB0
        LBR     CPU0
CPS0
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        SM
        LBNF    CPT0
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    ANYMOVE
        LBNZ    CPU0
CPT0
        SEP     R4
        WORD    EVAL
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BV+1)
        PHI     RA
        LDI     LOW (BV+1)
        PLO     RA
        LDN     RA
        SM
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDN     RA
        XRI     80H
        STR     R2
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        LDN     RA
        XRI     80H
        SMB
        LBNF    CPH0
        LBR     CPU0
CPH0
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP)
        PHI     RA
        LDI     LOW (BP)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP+1)
        PHI     RA
        LDI     LOW (BP+1)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BPN)
        PHI     RA
        LDI     LOW (BPN)
        PLO     RA
        LDI     1
        STR     RA
CPU0
        SEP     R4
        WORD    UNDO1
CPN0
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    CPA0
CPO1
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDI     25
        STR     RA
CPA1
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    CANMOVE
        LBZ     CPN1
        SEP     R4
        WORD    MOVE
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    CPS1
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDI     25
        STR     RA
CPB1
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    CANMOVE
        LBZ     CPC1
        SEP     R4
        WORD    MOVE
        SEP     R4
        WORD    EVAL
        SEP     R4
        WORD    UNDO1
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BV+1)
        PHI     RA
        LDI     LOW (BV+1)
        PLO     RA
        LDN     RA
        SM
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDN     RA
        XRI     80H
        STR     R2
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        LDN     RA
        XRI     80H
        SMB
        LBNF    CPG1
        LBR     CPC1
CPG1
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (BP)
        PHI     RA
        LDI     LOW (BP)
        PLO     RA
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BP)
        PHI     RA
        LDI     LOW (BP)
        PLO     RA
        LDN     R2
        STR     RA
        INC     RA
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP+1)
        PHI     RA
        LDI     LOW (BP+1)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP+2)
        PHI     RA
        LDI     LOW (BP+2)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP+3)
        PHI     RA
        LDI     LOW (BP+3)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BPN)
        PHI     RA
        LDI     LOW (BPN)
        PLO     RA
        LDI     2
        STR     RA
CPC1
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    CPB1
        LBR     CPU1
CPS1
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        SM
        LBNF    CPT1
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    ANYMOVE
        LBNZ    CPU1
CPT1
        SEP     R4
        WORD    EVAL
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BV+1)
        PHI     RA
        LDI     LOW (BV+1)
        PLO     RA
        LDN     RA
        SM
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDN     RA
        XRI     80H
        STR     R2
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        LDN     RA
        XRI     80H
        SMB
        LBNF    CPH1
        LBR     CPU1
CPH1
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP)
        PHI     RA
        LDI     LOW (BP)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BP+1)
        PHI     RA
        LDI     LOW (BP+1)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BPN)
        PHI     RA
        LDI     LOW (BPN)
        PLO     RA
        LDI     1
        STR     RA
CPU1
        SEP     R4
        WORD    UNDO1
CPN1
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    CPA1
        LDI     HIGH (BP)
        PHI     RC
        LDI     LOW (BP)
        PLO     RC
        LDI     HIGH (PLAN)
        PHI     RD
        LDI     LOW (PLAN)
        PLO     RD
        LDI     HIGH (8)
        PHI     RE
        LDI     LOW (8)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (BPN)
        PHI     RA
        LDI     LOW (BPN)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        GLO     R7
        STR     RA
CPX     SEP     R5
CPD
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDI     0
        STR     RA
CPD1
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        LDN     RA
        XOR
        LBZ     CPD9
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        LDI     128
        STR     RA
        LDI     HIGH (BV+1)
        PHI     RA
        LDI     LOW (BV+1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDI     25
        STR     RA
CPD2
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    CANMOVE
        LBZ     CPD5
        SEP     R4
        WORD    MOVE
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        SDI     3
        LBZ     CPD3
        STR     R2
        LDI     HIGH (NEED)
        PHI     RA
        LDI     LOW (NEED)
        PLO     RA
        LDN     RA
        SMI     1
        STR     R2
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        SD
        LBZ     CPD3
        PLO     R7
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        SDI     3
        PLO     R7
        LDI     HIGH (MK)
        PHI     RA
        LDI     LOW (MK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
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
        WORD    MUD
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (RET)
        PHI     RA
        LDI     LOW (RET)
        PLO     RA
        LDN     RA
        SM
        LBNF    CPD4
CPD3
        SEP     R4
        WORD    EVAL
        LDI     HIGH (EV+1)
        PHI     RA
        LDI     LOW (EV+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BV+1)
        PHI     RA
        LDI     LOW (BV+1)
        PLO     RA
        LDN     RA
        SM
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDN     RA
        XRI     80H
        STR     R2
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        LDN     RA
        XRI     80H
        SMB
        LBNF    CPD3A
        LBR     CPD4
CPD3A
        LDI     HIGH (EV)
        PHI     RA
        LDI     LOW (EV)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (BV)
        PHI     RA
        LDI     LOW (BV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        GLO     R7
        STR     RA
CPD4
        SEP     R4
        WORD    UNDO1
CPD5
        LDI     HIGH (REM)
        PHI     RA
        LDI     LOW (REM)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    CPD2
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW PLAN
        PLO     RA
        LDI     HIGH PLAN
        ADCI    0
        PHI     RA
        GHI     RA
        PHI     RB
        GLO     RA
        PLO     RB
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        PLO     R9
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        STR     RB
        PHI     R9
        SEP     R4
        WORD    MOVE
        LDI     HIGH (STEP)
        PHI     RA
        LDI     LOW (STEP)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        PLO     R7
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     CPD1
CPD9
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDN     RA
        LBZ     CPX
        PLO     RF
CPD10
        SEP     R4
        WORD    UNDO1
        DEC     RF
        GLO     RF
        LBNZ    CPD10
        SEP     R5
TCOMP
        SEP     R4
        WORD    COMPUTE
HALT    BR      HALT
TEVAL
        SEP     R4
        WORD    EVAL
        BR      HALT
TMAX
        SEP     R4
        WORD    MAXUSE
        BR      HALT
TFLIP
        SEP     R4
        WORD    FLIP
        BR      HALT
ABSPT
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH BRD
        PHI     RD
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBNZ    AB2
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        LDN     RA
        PLO     RD
        LDN     RD
        LBNZ    ABX
        GLO     RD
        ADI     20H
        PLO     RD
        LDN     RD
        LBZ     ABX
        PLO     R9
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     1
        STR     RA
        GLO     R9
        SEP     R5
AB2
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        LDN     RA
        SDI     25
        PLO     R9
        ADI     20H
        PLO     RD
        LDN     RD
        LBNZ    ABX
        GLO     R9
        PLO     RD
        LDN     RD
        LBZ     ABX
        PLO     R9
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     1
        STR     RA
        GLO     R9
ABX     SEP     R5
ABSBAR
        LDI     HIGH BRD
        PHI     RD
        LDI     25
        PLO     RD
        LDN     RD
        PLO     R8
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBZ     AS2
        GLO     R8
        PLO     R9
        GHI     R8
        PLO     R8
        GLO     R9
        PHI     R8
AS2    SEP     R5
ABSOFF
        LDI     HIGH BRD
        PHI     RD
        LDI     0
        PLO     RD
        LDN     RD
        PLO     R8
        LDI     HIGH (OO)
        PHI     RA
        LDI     LOW (OO)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBZ     AS3
        GLO     R8
        PLO     R9
        GHI     R8
        PLO     R8
        GLO     R9
        PHI     R8
AS3    SEP     R5
NUM2    PLO     R9
        LDI     0
        PHI     R9
NM0     GLO     R9
        SMI     10
        LBNF    NM1
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     NM0
NM1     GHI     R9
        LBZ     NM2
        SEP     R4
        WORD    NDIG
        LBR     NM3
NM2     LDI     20H
NM3     SEP     R1
        INC     RE
        GLO     R9
        SEP     R4
        WORD    NDIG
        SEP     R1
        DEC     RE
        SEP     R5
NDIG    PLO     R7
        LDI     HIGH (NYEL)
        PHI     RA
        LDI     LOW (NYEL)
        PLO     RA
        LDN     RA
        LBNZ    ND1
        GLO     R7
        ADI     30H
        STR     R2
        LDI     HIGH (NMASK)
        PHI     RA
        LDI     LOW (NMASK)
        PLO     RA
        LDN     RA
        OR
        SEP     R5
ND1     GLO     R7
        ADI     LOW YDIG
        PLO     RA
        LDI     HIGH YDIG
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
DRAWPT
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        LDN     RA
        ADI     LOW PCOL
        PLO     RA
        LDI     HIGH PCOL
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        LDN     RA
        SMI     13
        LBDF    DP1
        LDI     20
        LBR     DP2
DP1     LDI     0
DP2     STR     R2
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     DP3
        LDI     10
DP3     ADD
        ADI     LOW TRIT
        PLO     RB
        LDI     HIGH TRIT
        ADCI    0
        PHI     RB
        SEP     R4
        WORD    ABSPT
        PLO     R8
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     0
        PLO     RF
DP4
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        LDN     RA
        SMI     13
        LBDF    DP5
        GLO     RF
        SDI     22
        LBR     DP6
DP5     GLO     RF
        ADI     1
DP6     PHI     RE
        GLO     RF
        STR     R2
        GLO     R8
        SM
        LBNF    DPT
        LBZ     DPT
        GLO     RF
        XRI     4
        LBNZ    DP7
        GLO     R8
        SMI     6
        LBNF    DP7
        GLO     R8
        STXD
        LDI     HIGH (NYEL)
        PHI     RA
        LDI     LOW (NYEL)
        PLO     RA
        LDI     1
        STR     RA
        IRX
        LDX
        SEP     R4
        WORD    NUM2
        LDI     HIGH (NYEL)
        PHI     RA
        LDI     LOW (NYEL)
        PLO     RA
        LDI     0
        STR     RA
        INC     RB
        INC     RB
        LBR     DP9
DP7     GHI     R8
        LBNZ    DP8
        LDI     228
        SEP     R1
        INC     RE
        LDI     229
        SEP     R1
        DEC     RE
        INC     RB
        INC     RB
        LBR     DP9
DP8     LDI     230
        SEP     R1
        INC     RE
        LDI     231
        SEP     R1
        DEC     RE
        INC     RB
        INC     RB
        LBR     DP9
DPT     LDA     RB
        SEP     R1
        INC     RE
        LDA     RB
        SEP     R1
        DEC     RE
DP9     INC     RF
        GLO     RF
        XRI     5
        LBNZ    DP4
        SEP     R5
DRAWBAR
        LDI     HIGH (269)
        PHI     RE
        LDI     LOW (269)
        PLO     RE
        LDI     22
        PLO     RF
DB1
        LDI     121
        SEP     R1
        INC     RE
        SEP     R1
        DEC     RE
        GHI     RE
        ADI     1
        PHI     RE
        DEC     RF
        GLO     RF
        LBNZ    DB1
        SEP     R4
        WORD    ABSBAR
        GLO     R8
        LBZ     DB4X
        PLO     RB
        LDI     HIGH (4109)
        PHI     RE
        LDI     LOW (4109)
        PLO     RE
        LDI     4
        PHI     RB
DB4     GLO     RB
        LBZ     DB4X
        GHI     RB
        XRI     1
        LBNZ    DB4A
        GLO     RB
        SMI     2
        LBNF    DB4A
        GLO     RB
        ADI     3
        STXD
        LDI     HIGH (NYEL)
        PHI     RA
        LDI     LOW (NYEL)
        PLO     RA
        LDI     1
        STR     RA
        IRX
        LDX
        SEP     R4
        WORD    NUM2
        LDI     HIGH (NYEL)
        PHI     RA
        LDI     LOW (NYEL)
        PLO     RA
        LDI     0
        STR     RA
        LBR     DB4X
DB4A
        LDI     228
        SEP     R1
        INC     RE
        LDI     229
        SEP     R1
        DEC     RE
        GHI     RE
        ADI     255
        PHI     RE
        DEC     RB
        GHI     RB
        SMI     1
        PHI     RB
        LBNZ    DB4
DB4X
        SEP     R4
        WORD    ABSBAR
        GHI     R8
        LBZ     DB5X
        PLO     RB
        LDI     HIGH (1805)
        PHI     RE
        LDI     LOW (1805)
        PLO     RE
        LDI     4
        PHI     RB
DB5     GLO     RB
        LBZ     DB5X
        GHI     RB
        XRI     1
        LBNZ    DB5A
        GLO     RB
        SMI     2
        LBNF    DB5A
        GLO     RB
        ADI     3
        STXD
        LDI     HIGH (NYEL)
        PHI     RA
        LDI     LOW (NYEL)
        PLO     RA
        LDI     1
        STR     RA
        IRX
        LDX
        SEP     R4
        WORD    NUM2
        LDI     HIGH (NYEL)
        PHI     RA
        LDI     LOW (NYEL)
        PLO     RA
        LDI     0
        STR     RA
        LBR     DB5X
DB5A
        LDI     230
        SEP     R1
        INC     RE
        LDI     231
        SEP     R1
        DEC     RE
        GHI     RE
        ADI     1
        PHI     RE
        DEC     RB
        GHI     RB
        SMI     1
        PHI     RB
        LBNZ    DB5
DB5X
        SEP     R5
DRAWOFF
        SEP     R4
        WORD    ABSOFF
        GLO     R8
        LBZ     DO6
        LDI     HIGH (5148)
        PHI     RE
        LDI     LOW (5148)
        PLO     RE
        LDI     228
        SEP     R1
        INC     RE
        LDI     229
        SEP     R1
        LDI     HIGH (5404)
        PHI     RE
        LDI     LOW (5404)
        PLO     RE
        GLO     R8
        SEP     R4
        WORD    NUM2
        LBR     DO6X
DO6
        LDI     HIGH (5148)
        PHI     RE
        LDI     LOW (5148)
        PLO     RE
        LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
        LDI     HIGH (5404)
        PHI     RE
        LDI     LOW (5404)
        PLO     RE
        LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
DO6X
        GHI     R8
        LBZ     DO7
        LDI     HIGH (540)
        PHI     RE
        LDI     LOW (540)
        PLO     RE
        LDI     230
        SEP     R1
        INC     RE
        LDI     231
        SEP     R1
        LDI     HIGH (796)
        PHI     RE
        LDI     LOW (796)
        PLO     RE
        GHI     R8
        SEP     R4
        WORD    NUM2
        LBR     DO7X
DO7
        LDI     HIGH (540)
        PHI     RE
        LDI     LOW (540)
        PLO     RE
        LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
        LDI     HIGH (796)
        PHI     RE
        LDI     LOW (796)
        PLO     RE
        LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
DO7X
        SEP     R5
LABEL   PLO     R9
        ADI     LOW PCOL
        PLO     RA
        LDI     HIGH PCOL
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RE
        GLO     R9
        LBZ     LB1
        XRI     25
        LBZ     LB1
        GLO     R9
        ANI     1
        LBZ     LB0
        LDI     HIGH (NMASK)
        PHI     RA
        LDI     LOW (NMASK)
        PLO     RA
        LDI     128
        STR     RA
        LBR     LB0A
LB0
        LDI     HIGH (NMASK)
        PHI     RA
        LDI     LOW (NMASK)
        PLO     RA
        LDI     0
        STR     RA
LB0A    GLO     R9
        SEP     R4
        WORD    NUM2
        LDI     HIGH (NMASK)
        PHI     RA
        LDI     LOW (NMASK)
        PLO     RA
        LDI     128
        STR     RA
        SEP     R5
LB1     LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
        SEP     R5
LABELS
        LDI     1
        PLO     RB
LS1
        LDI     HIGH (5888)
        PHI     RE
        LDI     LOW (5888)
        PLO     RE
        GLO     RB
        SMI     13
        LBNF    LS2
        LDI     HIGH (0)
        PHI     RE
        LDI     LOW (0)
        PLO     RE
LS2     GLO     RB
        SEP     R4
        WORD    LABEL
        INC     RB
        GLO     RB
        XRI     25
        LBNZ    LS1
        SEP     R5
SHOWCUR
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        LBZ     CR8
        LDI     0
        LBR     CR8X
CR8    LDI     23
CR8X    PHI     RE
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDN     RA
        ADI     LOW PCOL
        PLO     RA
        LDI     HIGH PCOL
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        LBZ     SC1
        LDI     246
        LBR     SC2
SC1     LDI     245
SC2     SEP     R1
        INC     RE
        SEP     R1
        SEP     R5
CLRSEL
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     CSL9
        LDI     HIGH (SELR)
        PHI     RA
        LDI     LOW (SELR)
        PLO     RA
        LDN     RA
        LBZ     CSL1
        LDI     0
        LBR     CSL2
CSL1    LDI     23
CSL2    PHI     RE
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    LABEL
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
CSL9    SEP     R5
HIDECUR
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        LBZ     CR9
        LDI     0
        LBR     CR9X
CR9    LDI     23
CR9X    PHI     RE
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    LABEL
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     HC9
        LDI     HIGH (SELR)
        PHI     RA
        LDI     LOW (SELR)
        PLO     RA
        LDN     RA
        LBZ     HC1
        LDI     0
        LBR     HC2
HC1     LDI     23
HC2     PHI     RE
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        ADI     LOW PCOL
        PLO     RA
        LDI     HIGH PCOL
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (SELR)
        PHI     RA
        LDI     LOW (SELR)
        PLO     RA
        LDN     RA
        LBZ     HC3
        LDI     248
        LBR     HC4
HC3     LDI     247
HC4     SEP     R1
        INC     RE
        SEP     R1
HC9     SEP     R5
DRAWDICE
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        LBZ     DD10B
        SHL
        SHL
        ADI     LOW (DIEC-4)
        PLO     RB
        LDI     HIGH (DIEC-4)
        ADCI    0
        PHI     RB
        LDI     HIGH (1312)
        PHI     RE
        LDI     LOW (1312)
        PLO     RE
        LDA     RB
        SEP     R1
        INC     RE
        LDA     RB
        SEP     R1
        DEC     RE
        GHI     RE
        ADI     1
        PHI     RE
        LDA     RB
        SEP     R1
        INC     RE
        LDA     RB
        SEP     R1
        LBR     DD10X
DD10B
        LDI     HIGH (1312)
        PHI     RE
        LDI     LOW (1312)
        PLO     RE
        LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
        LDI     HIGH (1568)
        PHI     RE
        LDI     LOW (1568)
        PLO     RE
        LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
DD10X
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        LBZ     DD11B
        SHL
        SHL
        ADI     LOW (DIEC-4)
        PLO     RB
        LDI     HIGH (DIEC-4)
        ADCI    0
        PHI     RB
        LDI     HIGH (1315)
        PHI     RE
        LDI     LOW (1315)
        PLO     RE
        LDA     RB
        SEP     R1
        INC     RE
        LDA     RB
        SEP     R1
        DEC     RE
        GHI     RE
        ADI     1
        PHI     RE
        LDA     RB
        SEP     R1
        INC     RE
        LDA     RB
        SEP     R1
        LBR     DD11X
DD11B
        LDI     HIGH (1315)
        PHI     RE
        LDI     LOW (1315)
        PLO     RE
        LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
        LDI     HIGH (1571)
        PHI     RE
        LDI     LOW (1571)
        PLO     RE
        LDI     20H
        SEP     R1
        INC     RE
        SEP     R1
DD11X
        SEP     R5
SHOWLEFT
        LDI     HIGH (TXLEFT)
        PHI     RB
        LDI     LOW (TXLEFT)
        PLO     RB
        LDI     HIGH (2079)
        PHI     RE
        LDI     LOW (2079)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (2079)
        PHI     RE
        LDI     LOW (2079)
        PLO     RE
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        LBZ     SLX
        PLO     RB
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBZ     SL1
SL0
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R1
        INC     RE
        INC     RE
        DEC     RB
        GLO     RB
        LBNZ    SL0
        SEP     R5
SL1
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R1
        INC     RE
        INC     RE
        GLO     RB
        XRI     2
        LBNZ    SLX
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R1
SLX     SEP     R5
SHOWSIDE
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBNZ    SS1
        LDI     HIGH (TXWHITE)
        PHI     RB
        LDI     LOW (TXWHITE)
        PLO     RB
        LDI     HIGH (543)
        PHI     RE
        LDI     LOW (543)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
SS1
        LDI     HIGH (TXRED)
        PHI     RB
        LDI     LOW (TXRED)
        PLO     RB
        LDI     HIGH (543)
        PHI     RE
        LDI     LOW (543)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
SHOWSCORE
        LDI     HIGH (TXSCORE)
        PHI     RB
        LDI     LOW (TXSCORE)
        PLO     RB
        LDI     HIGH (4383)
        PHI     RE
        LDI     LOW (4383)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (4639)
        PHI     RE
        LDI     LOW (4639)
        PLO     RE
        LDI     'W'
        SEP     R1
        INC     RE
        LDI     HIGH (WINS)
        PHI     RA
        LDI     LOW (WINS)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NUM2
        LDI     HIGH (4643)
        PHI     RE
        LDI     LOW (4643)
        PLO     RE
        LDI     'R'
        SEP     R1
        INC     RE
        LDI     HIGH (WINS+1)
        PHI     RA
        LDI     LOW (WINS+1)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NUM2
        SEP     R5
FULLDRAW
        SEP     R4
        WORD    VIDOFF
        SEP     R4
        WORD    QFLUSH
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    CLRSCR
        LDI     1
        PLO     RB
FD1     GLO     RB
        PHI     RE
        LDI     0
        PLO     RE
        LDI     122
        SEP     R1
        LDI     27
        PLO     RE
        LDI     122
        SEP     R1
        INC     RB
        GLO     RB
        XRI     23
        LBNZ    FD1
        SEP     R4
        WORD    ALLPTS
        SEP     R4
        WORD    DRAWBAR
        SEP     R4
        WORD    DRAWOFF
        SEP     R4
        WORD    LABELS
        SEP     R4
        WORD    PANEL
        SEP     R4
        WORD    DRAWDICE
        SEP     R4
        WORD    SHOWSIDE
        SEP     R4
        WORD    SHOWSCORE
        SEP     R4
        WORD    SHOWCUBE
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
        SEP     R4
        WORD    VIDON
        SEP     R5
ALLPTS
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        LDI     1
        STR     RA
AP1
        SEP     R4
        WORD    DRAWPT
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     25
        LBNZ    AP1
        SEP     R5
PANEL
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (31)
        PHI     RE
        LDI     LOW (31)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (5151)
        PHI     RE
        LDI     LOW (5151)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (5407)
        PHI     RE
        LDI     LOW (5407)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (5663)
        PHI     RE
        LDI     LOW (5663)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (5919)
        PHI     RE
        LDI     LOW (5919)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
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
GETK
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     GETK
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    GKM2
        SEP     R4
        WORD    TOGSND
        LBR     GETK
GKM2     GLO     R9
        XRI     5FH
        LBNZ    GKM3
        LDI     20H
        SEP     R5
GKM3    GLO     R9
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
RDIE
        SEP     R4
        WORD    RAND
        ANI     7
        LBZ     RDIE
        XRI     7
        LBZ     RDIE
        XRI     7
        SEP     R5
ROLL
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDI     14
        STR     RA
RL1
        SEP     R4
        WORD    RDIE
        PLO     R7
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    RDIE
        PLO     R7
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    DRAWDICE
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    RL2
        SEP     R4
        WORD    RAND
        ANI     1FH
        ADI     10H
        PHI     RC
        LDI     34H
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
RL2     LDI     3
        SEP     R4
        WORD    WAITF
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    RL1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (3026H)
        PHI     RC
        LDI     LOW (3026H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     8
        SEP     R4
        WORD    WAITF
        SEP     R5
REDRAWQ LBZ     RQ9
        PLO     R9
        XRI     25
        LBZ     RQ9
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBZ     RQ1
        GLO     R9
        SDI     25
        PLO     R9
RQ1     GLO     R9
        PLO     R7
        LDI     HIGH (DRP)
        PHI     RA
        LDI     LOW (DRP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    DRAWPT
RQ9     SEP     R5
DOMOVE
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        PHI     R9
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    MOVE
        LDI     HIGH (UDN)
        PHI     RA
        LDI     LOW (UDN)
        PLO     RA
        LDN     RA
        ADI     LOW UDL
        PLO     RA
        LDI     HIGH UDL
        ADCI    0
        PHI     RA
        GHI     RA
        PHI     RB
        GLO     RA
        PLO     RB
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        STR     RB
        LDI     HIGH (UDN)
        PHI     RA
        LDI     LOW (UDN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBNZ    DM2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DM2
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        GLO     R7
        STR     RA
DM2
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    SHOWMV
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
SHOWMV
        LDI     HIGH (USP)
        PHI     RA
        LDI     LOW (USP)
        PLO     RA
        LDN     RA
        SMI     3
        PLO     RB
        LDI     HIGH UST
        PHI     RB
        LDA     RB
        PLO     R7
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        GLO     R7
        STR     RA
        LDN     RB
        SEP     R4
        WORD    REDRAWQ
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    REDRAWQ
        SEP     R4
        WORD    DRAWBAR
        SEP     R4
        WORD    DRAWOFF
        SEP     R4
        WORD    SHOWLEFT
        SEP     R4
        WORD    QFLUSHW
        SEP     R5
UNDOMV
        LDI     HIGH (UDN)
        PHI     RA
        LDI     LOW (UDN)
        PLO     RA
        LDN     RA
        LBZ     UMX
        SEP     R4
        WORD    UNDO1
        LDI     HIGH (UDN)
        PHI     RA
        LDI     LOW (UDN)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (UDN)
        PHI     RA
        LDI     LOW (UDN)
        PLO     RA
        LDN     RA
        ADI     LOW UDL
        PLO     RA
        LDI     HIGH UDL
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBNZ    UM2
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    UM1
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        GLO     R7
        STR     RA
UM1     GLO     R9
        PLO     R7
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        GLO     R7
        STR     RA
UM2
        LDI     HIGH (USP)
        PHI     RA
        LDI     LOW (USP)
        PLO     RA
        LDN     RA
        PLO     RB
        LDI     HIGH UST
        PHI     RB
        LDA     RB
        PLO     R7
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        GLO     R7
        STR     RA
        LDN     RB
        SEP     R4
        WORD    REDRAWQ
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    REDRAWQ
        SEP     R4
        WORD    DRAWBAR
        SEP     R4
        WORD    DRAWOFF
        SEP     R4
        WORD    SHOWLEFT
        SEP     R4
        WORD    QFLUSHW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2044H)
        PHI     RC
        LDI     LOW (2044H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
UMX     SEP     R5
TOQ     PLO     R9
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBZ     TQ1
        GLO     R9
        LBZ     TQ1
        XRI     25
        LBZ     TQ1
        GLO     R9
        SDI     25
        SEP     R5
TQ1     GLO     R9
        SEP     R5
TRYSTEP
        SEP     R4
        WORD    LEGAL1
        LBZ     TSX
        SEP     R4
        WORD    DOMOVE
        LDI     1
TSX     SEP     R5
HUMAN
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        GLO     R7
        STR     RA
        STR     R2
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        XOR
        LBZ     SD17
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDI     2
        STR     RA
        LBR     SD17X
SD17
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDI     4
        STR     RA
SD17X
        LDI     HIGH (UDN)
        PHI     RA
        LDI     LOW (UDN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    SHOWLEFT
HM0
        SEP     R4
        WORD    MAXUSE
        LBNZ    HM1
        LDI     HIGH (UDN)
        PHI     RA
        LDI     LOW (UDN)
        PLO     RA
        LDN     RA
        LBNZ    HMD
        LDI     HIGH (TXNOMOVE)
        PHI     RB
        LDI     LOW (TXNOMOVE)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (4826H)
        PHI     RC
        LDI     LOW (4826H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
        LDI     90
        SEP     R4
        WORD    WAITF
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
HMD
        LDI     HIGH (TXDONE)
        PHI     RB
        LDI     LOW (TXDONE)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWCUR
HMD1
        SEP     R4
        WORD    GETK
        XRI     20H
        LBZ     HMD2
        GLO     R9
        ANI     0DFH
        XRI     'U'
        LBNZ    HMD1
        SEP     R4
        WORD    UNDOMV
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     HM0
HMD2
        SEP     R4
        WORD    HIDECUR
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
HM1
        LDI     HIGH (TXYOURGO)
        PHI     RB
        LDI     LOW (TXYOURGO)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWCUR
        SEP     R4
        WORD    QFLUSHW
HM2
        SEP     R4
        WORD    GETK
        PLO     R9
        XRI     20H
        LBZ     HSPC
        GLO     R9
        XRI     K_CR
        LBZ     HSPC
        GLO     R9
        ANI     0DFH
        XRI     'U'
        LBNZ    HM3
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     HM2U
        SEP     R4
        WORD    CLRSEL
        SEP     R4
        WORD    HIDECUR
        SEP     R4
        WORD    SHOWCUR
        LBR     HM2
HM2U
        SEP     R4
        WORD    HIDECUR
        SEP     R4
        WORD    UNDOMV
        LBR     HM0
HM3     GLO     R9
        PLO     R7
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    HIDECUR
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        XRI     K_LEFT
        LBZ     HCL
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        XRI     K_RIGHT
        LBZ     HCR
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        XRI     K_UP
        LBZ     HCU
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        XRI     K_DOWN
        LBZ     HCD
HM4
        SEP     R4
        WORD    SHOWCUR
        LBR     HM2
HCL
        LDI     HIGH (CURI)
        PHI     RA
        LDI     LOW (CURI)
        PLO     RA
        LDN     RA
        LBZ     HM4
        SMI     1
        STR     RA
        LBR     HCSET
HCR
        LDI     HIGH (CURI)
        PHI     RA
        LDI     LOW (CURI)
        PLO     RA
        LDN     RA
        XRI     13
        LBZ     HM4
        LDI     HIGH (CURI)
        PHI     RA
        LDI     LOW (CURI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     HCSET
HCU
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     HCSET
HCD
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDI     0
        STR     RA
HCSET
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        LBZ     HCS1
        LDI     14
HCS1    STR     R2
        LDI     HIGH (CURI)
        PHI     RA
        LDI     LOW (CURI)
        PLO     RA
        LDN     RA
        ADD
        ADI     LOW CURSEQ
        PLO     RA
        LDI     HIGH CURSEQ
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1543H)
        PHI     RC
        LDI     LOW (1543H)
        PLO     RC
        LDI     1
        SEP     R4
        WORD    SOUND
        LBR     HM4
HSPC
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    HPUT
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDN     RA
        LBZ     HBAD
        SEP     R4
        WORD    TOQ
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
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
        WORD    LEGAL1
        LBNZ    HPK1
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBNZ    HBAD
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    HBAD
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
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
        WORD    LEGAL1
        LBZ     HBAD
HPK1
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (SELR)
        PHI     RA
        LDI     LOW (SELR)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    HIDECUR
        SEP     R4
        WORD    SHOWCUR
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1044H)
        PHI     RC
        LDI     LOW (1044H)
        PLO     RC
        LDI     1
        SEP     R4
        WORD    SOUND
        LBR     HM2
HBAD
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (5826H)
        PHI     RC
        LDI     LOW (5826H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    SOUND
        LBR     HM2
HPUT
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    HPU1
        SEP     R4
        WORD    CLRSEL
        SEP     R4
        WORD    HIDECUR
        SEP     R4
        WORD    SHOWCUR
        LBR     HM2
HPU1
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOQ
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDN     RA
        XRI     25
        LBZ     HBAD
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TOQ
        PLO     R7
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        LBZ     HOFF
        STR     R2
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        SM
        LBNF    HBAD
        LBZ     HBAD
        PLO     R7
        LDI     HIGH (DIST)
        PHI     RA
        LDI     LOW (DIST)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIST)
        PHI     RA
        LDI     LOW (DIST)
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
        WORD    ISDIE
        LBZ     HPU2
        SEP     R4
        WORD    TRYSTEP
        LBNZ    HDONE1
HPU2
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBNZ    HPD
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    HBAD
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        ADD
        STR     R2
        LDI     HIGH (DIST)
        PHI     RA
        LDI     LOW (DIST)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    HBAD
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (YB)
        PHI     RA
        LDI     LOW (YB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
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
        WORD    TRYSTEP
        LBZ     HP2N0
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        SD
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (YB)
        PHI     RA
        LDI     LOW (YB)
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
        WORD    TRYSTEP
        LBNZ    HDONE1
        SEP     R4
        WORD    UNDOMV
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
HP2N0
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (YB)
        PHI     RA
        LDI     LOW (YB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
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
        WORD    TRYSTEP
        LBZ     HP2N1
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        SD
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (YB)
        PHI     RA
        LDI     LOW (YB)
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
        WORD    TRYSTEP
        LBNZ    HDONE1
        SEP     R4
        WORD    UNDOMV
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
HP2N1
        LBR     HBAD
HPD
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDI     0
        STR     RA
HPD1
        LDI     HIGH (DIST)
        PHI     RA
        LDI     LOW (DIST)
        PLO     RA
        LDN     RA
        LBZ     HDONE1
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        LBZ     HPDF
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        STR     R2
        LDI     HIGH (DIST)
        PHI     RA
        LDI     LOW (DIST)
        PLO     RA
        LDN     RA
        SM
        LBNF    HPDF
        PLO     R7
        LDI     HIGH (DIST)
        PHI     RA
        LDI     LOW (DIST)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    TRYSTEP
        LBZ     HPDF
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        SD
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     HPD1
HPDF
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        LBZ     HBAD
        SEP     R4
        WORD    UNDOMV
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     HPDF
HOFF
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDI     1
        STR     RA
HOF1
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        STR     R2
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        SD
        LBNF    HOF2
        SEP     R4
        WORD    ISDIE
        LBZ     HOF2
        SEP     R4
        WORD    TRYSTEP
        LBNZ    HDONE1
HOF2
        LDI     HIGH (YA)
        PHI     RA
        LDI     LOW (YA)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     7
        LBNZ    HOF1
        LBR     HBAD
HDONE1
        SEP     R4
        WORD    CLRSEL
        SEP     R4
        WORD    HIDECUR
        LBR     HM0
ISDIE
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        LBZ     IDN
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        XOR
        LBZ     IDY
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDN     RA
        LBNZ    IDN
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    IDN
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        LDN     RA
        XOR
        LBZ     IDY
IDN     LDI     0
        SEP     R5
IDY     LDI     1
        SEP     R5
CPUTURN
        LDI     HIGH (TXTHINK)
        PHI     RB
        LDI     LOW (TXTHINK)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    QFLUSHW
        SEP     R4
        WORD    COMPUTE
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXMOVES)
        PHI     RB
        LDI     LOW (TXMOVES)
        PLO     RB
        LDI     HIGH (3103)
        PHI     RE
        LDI     LOW (3103)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (3359)
        PHI     RE
        LDI     LOW (3359)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (3615)
        PHI     RE
        LDI     LOW (3615)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (3871)
        PHI     RE
        LDI     LOW (3871)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (4127)
        PHI     RE
        LDI     LOW (4127)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DV2)
        PHI     RA
        LDI     LOW (DV2)
        PLO     RA
        GLO     R7
        STR     RA
        STR     R2
        LDI     HIGH (DV1)
        PHI     RA
        LDI     LOW (DV1)
        PLO     RA
        LDN     RA
        XOR
        LBZ     SD18
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDI     2
        STR     RA
        LBR     SD18X
SD18
        LDI     HIGH (DBL)
        PHI     RA
        LDI     LOW (DBL)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDI     4
        STR     RA
SD18X
        LDI     HIGH (UDN)
        PHI     RA
        LDI     LOW (UDN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDN     RA
        LBNZ    CT1
        LDI     HIGH (TXNOMOVE)
        PHI     RB
        LDI     LOW (TXNOMOVE)
        PLO     RB
        LDI     HIGH (3359)
        PHI     RE
        LDI     LOW (3359)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (4826H)
        PHI     RC
        LDI     LOW (4826H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
        LDI     60
        SEP     R4
        WORD    WAITF
        SEP     R5
CT1
        LDI     HIGH (CTI)
        PHI     RA
        LDI     LOW (CTI)
        PLO     RA
        LDI     0
        STR     RA
CT2
        LDI     HIGH (CTI)
        PHI     RA
        LDI     LOW (CTI)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW PLAN
        PLO     RA
        LDI     HIGH PLAN
        ADCI    0
        PHI     RA
        LDA     RA
        PLO     R9
        LDN     RA
        PLO     R7
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R9
        PLO     R7
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CTI)
        PHI     RA
        LDI     LOW (CTI)
        PLO     RA
        LDN     RA
        ADI     13
        PHI     RE
        LDI     32
        PLO     RE
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    ABSP
        SEP     R4
        WORD    NUM2
        INC     RE
        INC     RE
        LDI     '/'
        SEP     R1
        INC     RE
        LDI     HIGH (TQ)
        PHI     RA
        LDI     LOW (TQ)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TD)
        PHI     RA
        LDI     LOW (TD)
        PLO     RA
        LDN     RA
        SD
        LBDF    CT4
        LDI     0
CT4
        SEP     R4
        WORD    ABSP
        SEP     R4
        WORD    NUM2
        SEP     R4
        WORD    DOMOVE
        LDI     40
        SEP     R4
        WORD    WAITF
        LDI     HIGH (CTI)
        PHI     RA
        LDI     LOW (CTI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        STR     R2
        LDI     HIGH (PN)
        PHI     RA
        LDI     LOW (PN)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    CT2
        SEP     R5
ABSP    PLO     R9
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBZ     AP9
        GLO     R9
        LBZ     AP9
        XRI     25
        LBZ     AP9
        GLO     R9
        SDI     25
        SEP     R5
AP9     GLO     R9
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
        LDI     HIGH (PLAYERS)
        PHI     RA
        LDI     LOW (PLAYERS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (NMASK)
        PHI     RA
        LDI     LOW (NMASK)
        PLO     RA
        LDI     128
        STR     RA
        LDI     HIGH (NYEL)
        PHI     RA
        LDI     LOW (NYEL)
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
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (273)
        PHI     RE
        LDI     LOW (273)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (775)
        PHI     RE
        LDI     LOW (775)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (3079)
        PHI     RE
        LDI     LOW (3079)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (3335)
        PHI     RE
        LDI     LOW (3335)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (3591)
        PHI     RE
        LDI     LOW (3591)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (3847)
        PHI     RE
        LDI     LOW (3847)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (4359)
        PHI     RE
        LDI     LOW (4359)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        LDI     HIGH (4871)
        PHI     RE
        LDI     LOW (4871)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (5127)
        PHI     RE
        LDI     LOW (5127)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        LDI     HIGH (5639)
        PHI     RE
        LDI     LOW (5639)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (1803)
        PHI     RE
        LDI     LOW (1803)
        PLO     RE
        LDI     228
        SEP     R1
        LDI     HIGH (1804)
        PHI     RE
        LDI     LOW (1804)
        PLO     RE
        LDI     229
        SEP     R1
        LDI     HIGH (1806)
        PHI     RE
        LDI     LOW (1806)
        PLO     RE
        LDI     230
        SEP     R1
        LDI     HIGH (1807)
        PHI     RE
        LDI     LOW (1807)
        PLO     RE
        LDI     231
        SEP     R1
        LDI     HIGH (1809)
        PHI     RE
        LDI     LOW (1809)
        PLO     RE
        LDI     228
        SEP     R1
        LDI     HIGH (1810)
        PHI     RE
        LDI     LOW (1810)
        PLO     RE
        LDI     229
        SEP     R1
        LDI     HIGH (1812)
        PHI     RE
        LDI     LOW (1812)
        PLO     RE
        LDI     230
        SEP     R1
        LDI     HIGH (1813)
        PHI     RE
        LDI     LOW (1813)
        PLO     RE
        LDI     231
        SEP     R1
        LDI     HIGH (1560)
        PHI     RE
        LDI     LOW (1560)
        PLO     RE
        LDI     239
        SEP     R1
        LDI     HIGH (1563)
        PHI     RE
        LDI     LOW (1563)
        PLO     RE
        LDI     239
        SEP     R1
        LDI     HIGH (1561)
        PHI     RE
        LDI     LOW (1561)
        PLO     RE
        LDI     242
        SEP     R1
        LDI     HIGH (1564)
        PHI     RE
        LDI     LOW (1564)
        PLO     RE
        LDI     233
        SEP     R1
        LDI     HIGH (1816)
        PHI     RE
        LDI     LOW (1816)
        PLO     RE
        LDI     241
        SEP     R1
        LDI     HIGH (1819)
        PHI     RE
        LDI     LOW (1819)
        PLO     RE
        LDI     234
        SEP     R1
        LDI     HIGH (1817)
        PHI     RE
        LDI     LOW (1817)
        PLO     RE
        LDI     238
        SEP     R1
        LDI     HIGH (1820)
        PHI     RE
        LDI     LOW (1820)
        PLO     RE
        LDI     238
        SEP     R1
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
TT0
        LDI     HIGH (5647)
        PHI     RE
        LDI     LOW (5647)
        PLO     RE
        LDI     HIGH (PLAYERS)
        PHI     RA
        LDI     LOW (PLAYERS)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R1
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    TT0A
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        LDI     HIGH (5895)
        PHI     RE
        LDI     LOW (5895)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     TT1
TT0A
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        LDI     HIGH (5895)
        PHI     RE
        LDI     LOW (5895)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
TT1
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     TT1
        PLO     R9
        XRI     K_ESC
        LBZ     EXIT
        GLO     R9
        XRI     20H
        LBZ     MATCH
        GLO     R9
        XRI     5FH
        LBZ     MATCH
        GLO     R9
        XRI     K_CR
        LBZ     MATCH
        GLO     R9
        XRI     '1'
        LBNZ    TT2
        LDI     HIGH (PLAYERS)
        PHI     RA
        LDI     LOW (PLAYERS)
        PLO     RA
        LDI     1
        STR     RA
        LBR     TT0
TT2     GLO     R9
        XRI     '2'
        LBNZ    TT3
        LDI     HIGH (PLAYERS)
        PHI     RA
        LDI     LOW (PLAYERS)
        PLO     RA
        LDI     2
        STR     RA
        LBR     TT0
TT3     GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    TT1
        SEP     R4
        WORD    TOGSND
        LBR     TT0
MATCH
        LDI     HIGH (WINS)
        PHI     RA
        LDI     LOW (WINS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (WINS+1)
        PHI     RA
        LDI     LOW (WINS+1)
        PLO     RA
        LDI     0
        STR     RA
NEWGAME
        SEP     R4
        WORD    SILENCE
        LDI     HIGH (BRD)
        PHI     RD
        LDI     LOW (BRD)
        PLO     RD
        LDI     HIGH (64)
        PHI     RE
        LDI     LOW (64)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (STARTA)
        PHI     RA
        LDI     LOW (STARTA)
        PLO     RA
        LDI     HIGH (BRD)
        PHI     RD
        LDI     LOW (BRD)
        PLO     RD
        LDI     4
        PLO     R8
NG1     LDA     RA
        PLO     RD
        LDA     RA
        STR     RD
        GLO     RD
        SDI     39H
        PLO     RD
        DEC     RA
        LDA     RA
        STR     RD
        DEC     R8
        GLO     R8
        LBNZ    NG1
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OO)
        PHI     RA
        LDI     LOW (OO)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CUBE)
        PHI     RA
        LDI     LOW (CUBE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CUBEOWN)
        PHI     RA
        LDI     LOW (CUBEOWN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (USP)
        PHI     RA
        LDI     LOW (USP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CURI)
        PHI     RA
        LDI     LOW (CURI)
        PLO     RA
        LDI     8
        STR     RA
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDI     6
        STR     RA
        LDI     HIGH (SELP)
        PHI     RA
        LDI     LOW (SELP)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (DN)
        PHI     RA
        LDI     LOW (DN)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    FULLDRAW
OPEN
        LDI     HIGH (TXOPEN)
        PHI     RB
        LDI     LOW (TXOPEN)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXWR)
        PHI     RB
        LDI     LOW (TXWR)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    ROLL
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        XOR
        LBZ     OPEN
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDN     RA
        SM
        LBNF    OP1
        SEP     R4
        WORD    FLIP
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDI     1
        STR     RA
OP1
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWSIDE
        LDI     40
        SEP     R4
        WORD    WAITF
        LBR     PLAY
TURNS
        SEP     R4
        WORD    SHOWSIDE
        LDI     HIGH (DIE1)
        PHI     RA
        LDI     LOW (DIE1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIE2)
        PHI     RA
        LDI     LOW (DIE2)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWDICE
        SEP     R4
        WORD    ISCPU
        LBZ     TU0
        SEP     R4
        WORD    CPUOFFER
        LBZ     TU2
        SEP     R4
        WORD    OFFER
        LBZ     DROPPED
        LBR     TU2
TU0
        LDI     HIGH (TXROLL)
        PHI     RB
        LDI     LOW (TXROLL)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    CANDBL
        LBZ     TU1
        LDI     HIGH (TXDOFFER)
        PHI     RB
        LDI     LOW (TXDOFFER)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
TU1
        SEP     R4
        WORD    GETK
        XRI     20H
        LBZ     TU1A
        GLO     R9
        ANI     0DFH
        XRI     'D'
        LBNZ    TU1
        SEP     R4
        WORD    CANDBL
        LBZ     TU1
        SEP     R4
        WORD    OFFER
        LBZ     DROPPED
        LBR     TU0
TU1A
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
TU2
        SEP     R4
        WORD    ROLL
PLAY
        SEP     R4
        WORD    ISCPU
        LBZ     PL1
        SEP     R4
        WORD    CPUTURN
        LBR     PL2
PL1
        SEP     R4
        WORD    HUMAN
PL2
        LDI     HIGH BRD
        PHI     RD
        LDI     0
        PLO     RD
        LDN     RD
        XRI     15
        LBZ     WON
        SEP     R4
        WORD    FLIP
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LBR     TURNS
ISCPU
        LDI     HIGH (PLAYERS)
        PHI     RA
        LDI     LOW (PLAYERS)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    IC0
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        SEP     R5
IC0     LDI     0
        SEP     R5
WON
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (OO)
        PHI     RA
        LDI     LOW (OO)
        PLO     RA
        LDN     RA
        LBNZ    WQ2
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        LBNZ    WQ1
        LDI     HIGH BRD
        PHI     RD
        LDI     21H
        PLO     RD
WQ0     LDN     RD
        LBNZ    WQ1
        INC     RD
        GLO     RD
        XRI     27H
        LBNZ    WQ0
        LBR     WQ2
WQ1
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        LDI     3
        STR     RA
WQ2
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        ADI     LOW WINS
        PLO     RA
        LDI     HIGH WINS
        ADCI    0
        PHI     RA
        SEX     RA
        GHI     RA
        PHI     RB
        GLO     RA
        PLO     RB
        SEX     R2
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        LDN     RA
        PLO     R8
WQC
        LDI     HIGH (CUBE)
        PHI     RA
        LDI     LOW (CUBE)
        PLO     RA
        LDN     RA
        STR     R2
        LDN     RB
        ADD
        STR     RB
        DEC     R8
        GLO     R8
        LBNZ    WQC
        SEP     R4
        WORD    SHOWSCORE
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBNZ    WQ3
        LDI     HIGH (TXWWIN)
        PHI     RB
        LDI     LOW (TXWWIN)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     WQ4
WQ3
        LDI     HIGH (TXRWIN)
        PHI     RB
        LDI     LOW (TXRWIN)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
WQ4
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        LDN     RA
        XRI     1
        LBZ     WQ6
        XRI     1
        XRI     2
        LBNZ    WQ5
        LDI     HIGH (TXGAMMON)
        PHI     RB
        LDI     LOW (TXGAMMON)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     WQ7
WQ5
        LDI     HIGH (TXBACKG)
        PHI     RB
        LDI     LOW (TXBACKG)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     WQ7
WQ6
        LDI     HIGH (TXSINGLE)
        PHI     RB
        LDI     LOW (TXSINGLE)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
WQ7
        LDI     HIGH (TXAGAIN)
        PHI     RB
        LDI     LOW (TXAGAIN)
        PLO     RB
        LDI     HIGH (3103)
        PHI     RE
        LDI     LOW (3103)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1844H)
        PHI     RC
        LDI     LOW (1844H)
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
        LDI     HIGH (1444H)
        PHI     RC
        LDI     LOW (1444H)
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
        LDI     HIGH (1044H)
        PHI     RC
        LDI     LOW (1044H)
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
        LDI     HIGH (0C44H)
        PHI     RC
        LDI     LOW (0C44H)
        PLO     RC
        LDI     24
        SEP     R4
        WORD    SOUND
        LDI     26
        SEP     R4
        WORD    WAITF
WQ8
        SEP     R4
        WORD    GETK
        XRI     20H
        LBNZ    WQ8
        LBR     NEWGAME
DROPPED
        LDI     HIGH (PTS)
        PHI     RA
        LDI     LOW (PTS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        ADI     LOW WINS
        PLO     RB
        LDI     HIGH WINS
        ADCI    0
        PHI     RB
        LDI     HIGH (CUBE)
        PHI     RA
        LDI     LOW (CUBE)
        PLO     RA
        LDN     RA
        STR     R2
        LDN     RB
        ADD
        STR     RB
        SEP     R4
        WORD    SHOWSCORE
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBNZ    DRP1
        LDI     HIGH (TXWWIN)
        PHI     RB
        LDI     LOW (TXWWIN)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     DRP2
DRP1
        LDI     HIGH (TXRWIN)
        PHI     RB
        LDI     LOW (TXRWIN)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
DRP2
        LDI     HIGH (TXDROP)
        PHI     RB
        LDI     LOW (TXDROP)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXAGAIN)
        PHI     RB
        LDI     LOW (TXAGAIN)
        PLO     RB
        LDI     HIGH (3103)
        PHI     RE
        LDI     LOW (3103)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     WQ8
CANDBL
        LDI     HIGH (CUBE)
        PHI     RA
        LDI     LOW (CUBE)
        PLO     RA
        LDN     RA
        XRI     64
        LBZ     CDN
        LDI     HIGH (CUBEOWN)
        PHI     RA
        LDI     LOW (CUBEOWN)
        PLO     RA
        LDN     RA
        LBZ     CDY
        SMI     1
        STR     R2
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    CDN
CDY     LDI     1
        SEP     R5
CDN     LDI     0
        SEP     R5
PIPS
        LDI     HIGH (MP)
        PHI     RA
        LDI     LOW (MP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MP+1)
        PHI     RA
        LDI     LOW (MP+1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OP)
        PHI     RA
        LDI     LOW (OP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OP+1)
        PHI     RA
        LDI     LOW (OP+1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     1
        PLO     R9
PP1     LDI     HIGH BRD
        PHI     RD
        GLO     R9
        PLO     RD
        LDN     RD
        PHI     R8
        GLO     R9
        PLO     R8
        SEP     R4
        WORD    PADD
        LDI     HIGH (MP+1)
        PHI     RA
        LDI     LOW (MP+1)
        PLO     RA
        SEP     R4
        WORD    PSTORE
        GLO     R9
        XRI     25
        LBZ     PP2
        LDI     HIGH BRD
        PHI     RD
        GLO     R9
        ADI     20H
        PLO     RD
        LDN     RD
        PHI     R8
        GLO     R9
        SDI     25
        PLO     R8
        SEP     R4
        WORD    PADD
        LDI     HIGH (OP+1)
        PHI     RA
        LDI     LOW (OP+1)
        PLO     RA
        SEP     R4
        WORD    PSTORE
PP2     INC     R9
        GLO     R9
        XRI     26
        LBNZ    PP1
        LDI     HIGH (OB)
        PHI     RA
        LDI     LOW (OB)
        PLO     RA
        LDN     RA
        PHI     R8
        LDI     25
        PLO     R8
        SEP     R4
        WORD    PADD
        LDI     HIGH (OP+1)
        PHI     RA
        LDI     LOW (OP+1)
        PLO     RA
        SEP     R4
        WORD    PSTORE
        SEP     R5
PADD    LDI     0
        PHI     R7
        PLO     R7
        GHI     R8
        LBZ     PA2
PA1     GLO     R8
        STR     R2
        GLO     R7
        ADD
        PLO     R7
        GHI     R7
        ADCI    0
        PHI     R7
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    PA1
PA2     SEP     R5
PSTORE  SEX     RA
        GLO     R7
        ADD
        STR     RA
        DEC     RA
        GHI     R7
        ADC
        STR     RA
        SEX     R2
        LDI     0
        PHI     R7
        SEP     R5
LEADX   PLO     R9
        LDI     HIGH (MP+1)
        PHI     RA
        LDI     LOW (MP+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (OP+1)
        PHI     RA
        LDI     LOW (OP+1)
        PLO     RA
        LDN     RA
        SM
        PLO     RB
        LDI     HIGH (MP)
        PHI     RA
        LDI     LOW (MP)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (OP)
        PHI     RA
        LDI     LOW (OP)
        PLO     RA
        LDN     RA
        SMB
        PHI     RB
        LBNF    LXN
        GLO     RB
        LBZ     LXZ
LXZ0    LDI     0
        PHI     R7
        PLO     R7
LX1     GLO     RB
        STR     R2
        GLO     R7
        ADD
        PLO     R7
        GHI     RB
        STR     R2
        GHI     R7
        ADC
        PHI     R7
        DEC     R9
        GLO     R9
        LBNZ    LX1
        LDI     HIGH (MP+1)
        PHI     RA
        LDI     LOW (MP+1)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R7
        SM
        LDI     HIGH (MP)
        PHI     RA
        LDI     LOW (MP)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R7
        SMB
        LDI     0
        PHI     R7
        LBNF    LXN
        LDI     1
        SEP     R5
LXZ     GHI     RB
        LBNZ    LXZ0
LXN     LDI     0
        PHI     R7
        SEP     R5
CPUOFFER
        SEP     R4
        WORD    CANDBL
        LBZ     COX
        LDI     HIGH BRD
        PHI     RD
        LDI     25
        PLO     RD
        LDN     RD
        LBNZ    COX
        SEP     R4
        WORD    PIPS
        LDI     8
        SEP     R4
        WORD    LEADX
        SEP     R5
COX     LDI     0
        SEP     R5
CPUTAKE
        SEP     R4
        WORD    PIPS
        LDI     6
        SEP     R4
        WORD    LEADX
        XRI     1
        SEP     R5
OFFER
        LDI     HIGH (TXDBL)
        PHI     RB
        LDI     LOW (TXDBL)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (CUBE)
        PHI     RA
        LDI     LOW (CUBE)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        LDI     HIGH (2598)
        PHI     RE
        LDI     LOW (2598)
        PLO     RE
        GLO     R9
        SEP     R4
        WORD    NUM2
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2026H)
        PHI     RC
        LDI     LOW (2026H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     20
        SEP     R4
        WORD    WAITF
        LDI     HIGH (PLAYERS)
        PHI     RA
        LDI     LOW (PLAYERS)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    OF2
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        LBNZ    OF2
        LDI     HIGH (TXTHINK)
        PHI     RB
        LDI     LOW (TXTHINK)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     30
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    CPUTAKE
        LBR     OF4
OF2
        LDI     HIGH (TXTAKE)
        PHI     RB
        LDI     LOW (TXTAKE)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
OF3
        SEP     R4
        WORD    GETK
        ANI     0DFH
        XRI     'Y'
        LBZ     OF3Y
        GLO     R9
        ANI     0DFH
        XRI     'N'
        LBNZ    OF3
        LDI     0
        LBR     OF4
OF3Y    LDI     1
OF4     LBZ     OF5
        LDI     HIGH (CUBE)
        PHI     RA
        LDI     LOW (CUBE)
        PLO     RA
        LDN     RA
        SHL
        STR     RA
        LDI     HIGH (TURN)
        PHI     RA
        LDI     LOW (TURN)
        PLO     RA
        LDN     RA
        XRI     1
        ADI     1
        PLO     R7
        LDI     HIGH (CUBEOWN)
        PHI     RA
        LDI     LOW (CUBEOWN)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TXTAKEN)
        PHI     RB
        LDI     LOW (TXTAKEN)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWCUBE
        LDI     40
        SEP     R4
        WORD    WAITF
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     1
        SEP     R5
OF5
        LDI     HIGH (TXBLANK)
        PHI     RB
        LDI     LOW (TXBLANK)
        PLO     RB
        LDI     HIGH (2847)
        PHI     RE
        LDI     LOW (2847)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     0
        SEP     R5
SHOWCUBE
        LDI     HIGH (TXCUBE)
        PHI     RB
        LDI     LOW (TXCUBE)
        PLO     RB
        LDI     HIGH (4895)
        PHI     RE
        LDI     LOW (4895)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (4899)
        PHI     RE
        LDI     LOW (4899)
        PLO     RE
        LDI     HIGH (CUBE)
        PHI     RA
        LDI     LOW (CUBE)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    NUM2
        LDI     HIGH (4902)
        PHI     RE
        LDI     LOW (4902)
        PLO     RE
        LDI     HIGH (CUBEOWN)
        PHI     RA
        LDI     LOW (CUBEOWN)
        PLO     RA
        LDN     RA
        LBZ     SCB9
        XRI     1
        LBZ     SCB1
        LDI     'R'
        LBR     SCB2
SCB1    LDI     'W'
SCB2    SEP     R1
SCB9    SEP     R5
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
PCOL    BYTE    01CH, 019H, 017H, 015H, 013H, 011H, 00FH, 00BH, 009H, 007H, 005H, 003H, 001H, 001H, 003H, 005H
        BYTE    007H, 009H, 00BH, 00FH, 011H, 013H, 015H, 017H, 019H, 00DH
YDIG    BYTE    0FBH, 0FCH, 0FDH, 0FEH, 0FFH, 0A2H, 0A3H, 0A4H, 0A5H, 0A6H
CURSEQ  BYTE    00CH, 00BH, 00AH, 009H, 008H, 007H, 019H, 006H, 005H, 004H, 003H, 002H, 001H, 000H, 00DH, 00EH
        BYTE    00FH, 010H, 011H, 012H, 019H, 013H, 014H, 015H, 016H, 017H, 018H, 000H
TRIT    BYTE    001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 00AH, 00BH, 00CH, 00DH, 00EH, 00FH, 010H
        BYTE    011H, 012H, 013H, 014H, 01DH, 01EH, 01BH, 01CH, 019H, 01AH, 017H, 018H, 015H, 016H, 062H, 063H
        BYTE    060H, 061H, 05EH, 05FH, 05CH, 05DH, 01FH, 05BH
DIEC    BYTE    0E8H, 0E9H, 0EAH, 0EBH, 0ECH, 0EDH, 0EAH, 0EEH, 0EFH, 0E9H, 0EAH, 0EEH, 0ECH, 0F0H, 0F1H, 0EEH
        BYTE    0EFH, 0F2H, 0F1H, 0EEH, 0F3H, 0F4H, 0F1H, 0EEH
STARTA  BYTE    018H, 002H, 00DH, 005H, 008H, 003H, 006H, 005H
TXWHITE  TEXT    "WHITE    "
        BYTE    0
TXRED    TEXT    "RED      "
        BYTE    0
TXLEFT   TEXT    "         "
        BYTE    0
TXNOMOVE TEXT    "NO MOVE  "
        BYTE    0
TXDONE   TEXT    "SPC=DONE "
        BYTE    0
TXYOURGO TEXT    "YOUR MOVE"
        BYTE    0
TXBLANK  TEXT    "         "
        BYTE    0
TXTHINK  TEXT    "THINKING "
        BYTE    0
TXMOVES  TEXT    "MOVED:   "
        BYTE    0
TXOPEN   TEXT    "OPENING  "
        BYTE    0
TXWR     TEXT    "  W  R   "
        BYTE    0
TXROLL   TEXT    "SPC=ROLL "
        BYTE    0
TXSCORE  TEXT    "SCORE    "
        BYTE    0
TXWWIN   TEXT    "WHITE WON"
        BYTE    0
TXRWIN   TEXT    "RED WON  "
        BYTE    0
TXSINGLE TEXT    "1 POINT  "
        BYTE    0
TXGAMMON TEXT    "GAMMON 2 "
        BYTE    0
TXBACKG  TEXT    "BACKGAM 3"
        BYTE    0
TXAGAIN  TEXT    "SPC=NEXT "
        BYTE    0
TXDBL    TEXT    "DOUBLE  "
        BYTE    0
TXTAKE   TEXT    "TAKE? Y/N"
        BYTE    0
TXTAKEN  TEXT    "TAKEN    "
        BYTE    0
TXDROP   TEXT    "DROPPED  "
        BYTE    0
TXCUBE   TEXT    "CUBE     "
        BYTE    0
TXDOFFER TEXT    "D=DOUBLE "
        BYTE    0
TX12     TEXT    " GAMMON"
        BYTE    0
TX13     TEXT    "D=DOUBLE"
        BYTE    0
TX14     TEXT    "U=UNDO"
        BYTE    0
TX15     TEXT    "M=SOUND"
        BYTE    0
TX16     TEXT    "ESC=QUIT"
        BYTE    0
TX19     TEXT    "GAMMON"
        BYTE    0
TX20     TEXT    "BACKGAMMON FOR THE COMX-35"
        BYTE    0
TX21     TEXT    "1     ONE PLAYER"
        BYTE    0
TX22     TEXT    "2     TWO PLAYERS"
        BYTE    0
TX23     TEXT    "M     SOUND ON/OFF"
        BYTE    0
TX24     TEXT    "ESC   QUIT"
        BYTE    0
TX25     TEXT    "SPACE START"
        BYTE    0
TX26     TEXT    "YOU PLAY WHITE (BOTTOM)"
        BYTE    0
TX27     TEXT    "AND MOVE FROM 24 TO 1"
        BYTE    0
TX28     TEXT    "PLAYERS"
        BYTE    0
TX29     TEXT    "SOUND ON "
        BYTE    0
TX30     TEXT    "SOUND OFF"
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 07FH, 07FH, 07FH, 07FH, 05FH, 05FH, 05FH, 05FH
        BYTE    07FH, 07FH, 07FH, 07FH, 07EH, 07EH, 07EH, 07EH, 05FH, 05FH, 04FH, 04FH, 04FH, 04FH, 04FH, 04FH
        BYTE    07EH, 07EH, 07CH, 07CH, 07CH, 07CH, 07CH, 07CH, 04FH, 047H, 047H, 047H, 047H, 047H, 047H, 047H
        BYTE    07CH, 078H, 078H, 078H, 078H, 078H, 078H, 078H, 043H, 043H, 043H, 043H, 043H, 043H, 041H, 041H
        BYTE    070H, 070H, 070H, 070H, 070H, 070H, 060H, 060H, 041H, 041H, 041H, 041H, 041H, 040H, 040H, 040H
        BYTE    060H, 060H, 060H, 060H, 060H, 040H, 040H, 040H, 0BFH, 0BFH, 0BFH, 0BFH, 09FH, 09FH, 09FH, 09FH
        BYTE    0BFH, 0BFH, 0BFH, 0BFH, 0BEH, 0BEH, 0BEH, 0BEH, 09FH, 09FH, 08FH, 08FH, 08FH, 08FH, 08FH, 08FH
        BYTE    0BEH, 0BEH, 0BCH, 0BCH, 0BCH, 0BCH, 0BCH, 0BCH, 08FH, 087H, 087H, 087H, 087H, 087H, 087H, 087H
        BYTE    0BCH, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 083H, 083H, 083H, 083H, 083H, 083H, 081H, 081H
        BYTE    0B0H, 0B0H, 0B0H, 0B0H, 0B0H, 0B0H, 0A0H, 0A0H, 081H, 081H, 081H, 081H, 081H, 080H, 080H, 080H
        BYTE    0A0H, 0A0H, 0A0H, 0A0H, 0A0H, 080H, 080H, 080H, 040H, 040H, 040H, 041H, 041H, 041H, 041H, 041H
        BYTE    040H, 040H, 040H, 060H, 060H, 060H, 060H, 060H, 041H, 041H, 043H, 043H, 043H, 043H, 043H, 043H
        BYTE    060H, 060H, 070H, 070H, 070H, 070H, 070H, 070H, 047H, 047H, 047H, 047H, 047H, 047H, 047H, 04FH
        BYTE    078H, 078H, 078H, 078H, 078H, 078H, 078H, 07CH, 04FH, 04FH, 04FH, 04FH, 04FH, 04FH, 05FH, 05FH
        BYTE    07CH, 07CH, 07CH, 07CH, 07CH, 07CH, 07EH, 07EH, 05FH, 05FH, 05FH, 05FH, 07FH, 07FH, 07FH, 07FH
        BYTE    07EH, 07EH, 07EH, 07EH, 07FH, 07FH, 07FH, 07FH, 080H, 080H, 080H, 081H, 081H, 081H, 081H, 081H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    09FH, 090H, 09EH, 081H, 081H, 091H, 08EH, 080H, 086H, 088H, 090H, 09EH, 091H, 091H, 08EH, 080H
        BYTE    09FH, 081H, 082H, 084H, 088H, 088H, 088H, 080H, 08EH, 091H, 091H, 08EH, 091H, 091H, 08EH, 080H
        BYTE    08EH, 091H, 091H, 08FH, 081H, 082H, 08CH, 080H, 0C4H, 0C4H, 0C8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 080H, 080H, 080H, 0A0H, 0A0H, 0A0H, 0A0H, 0A0H
        BYTE    081H, 081H, 083H, 083H, 083H, 083H, 083H, 083H, 0A0H, 0A0H, 0B0H, 0B0H, 0B0H, 0B0H, 0B0H, 0B0H
        BYTE    087H, 087H, 087H, 087H, 087H, 087H, 087H, 08FH, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0B8H, 0BCH
        BYTE    08FH, 08FH, 08FH, 08FH, 08FH, 08FH, 09FH, 09FH, 0BCH, 0BCH, 0BCH, 0BCH, 0BCH, 0BCH, 0BEH, 0BEH
        BYTE    09FH, 09FH, 09FH, 09FH, 0BFH, 0BFH, 0BFH, 0BFH, 0BEH, 0BEH, 0BEH, 0BEH, 0BFH, 0BFH, 0BFH, 0BFH
        BYTE    0C3H, 0CFH, 0DFH, 0DFH, 0DFH, 0CFH, 0C3H, 0C0H, 0F0H, 0FCH, 0FEH, 0FEH, 0FEH, 0FCH, 0F0H, 0C0H
        BYTE    003H, 00FH, 01FH, 01FH, 01FH, 00FH, 003H, 000H, 030H, 03CH, 03EH, 03EH, 03EH, 03CH, 030H, 000H
        BYTE    0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DEH, 0DEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0DEH, 0DEH
        BYTE    0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0C0H, 0C0H, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0C0H, 0C0H
        BYTE    0DFH, 0DFH, 0D3H, 0D3H, 0DFH, 0DFH, 0DFH, 0DFH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH
        BYTE    0FEH, 0FEH, 0F2H, 0F2H, 0FEH, 0FEH, 0C0H, 0C0H, 0DFH, 0DFH, 0D3H, 0D3H, 0DFH, 0DFH, 0DEH, 0DEH
        BYTE    0FEH, 0FEH, 0F2H, 0F2H, 0FEH, 0FEH, 0FEH, 0FEH, 0DFH, 0DFH, 0D3H, 0D3H, 0DFH, 0DFH, 0C0H, 0C0H
        BYTE    0FEH, 0FEH, 0F2H, 0F2H, 0FEH, 0FEH, 0DEH, 0DEH, 0DFH, 0DFH, 0D3H, 0D3H, 0DFH, 0DFH, 0D3H, 0D3H
        BYTE    0FEH, 0FEH, 0F2H, 0F2H, 0FEH, 0FEH, 0F2H, 0F2H, 08CH, 09EH, 0BFH, 08CH, 08CH, 08CH, 080H, 080H
        BYTE    08CH, 08CH, 08CH, 0BFH, 09EH, 08CH, 080H, 080H, 04CH, 05EH, 07FH, 04CH, 04CH, 04CH, 040H, 040H
        BYTE    04CH, 04CH, 04CH, 07FH, 05EH, 04CH, 040H, 040H, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH
        BYTE    04CH, 04CH, 04CH, 04CH, 04CH, 04CH, 04CH, 04CH, 08EH, 091H, 093H, 095H, 099H, 091H, 08EH, 080H
        BYTE    084H, 08CH, 084H, 084H, 084H, 084H, 08EH, 080H, 08EH, 091H, 081H, 082H, 084H, 088H, 09FH, 080H
        BYTE    09FH, 082H, 084H, 082H, 081H, 091H, 08EH, 080H, 082H, 086H, 08AH, 092H, 09FH, 082H, 082H, 080H
        END

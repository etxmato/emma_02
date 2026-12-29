;=====================================================================
; RC.ASM - RICOCHET for the COMX-35 (1802 machine code, A18 syntax)
; An original brick-breaker: code, graphics, rounds and sound.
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
BMAP    EQU     09400H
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
X       EQU     0AA1AH
Y       EQU     0AA1CH
VX      EQU     0AA1EH
VY      EQU     0AA20H
NX      EQU     0AA22H
NY      EQU     0AA24H
CC      EQU     0AA26H
CR      EQU     0AA27H
NC      EQU     0AA28H
NR      EQU     0AA29H
HX      EQU     0AA2AH
HY      EQU     0AA2BH
BR      EQU     0AA2CH
BC      EQU     0AA2DH
BCH     EQU     0AA2EH
STATE   EQU     0AA2FH
KEY     EQU     0AA30H
PX      EQU     0AA31H
PW      EQU     0AA32H
OPX     EQU     0AA33H
OPW     EQU     0AA34H
SPD     EQU     0AA35H
HITS    EQU     0AA36H
LIVES   EQU     0AA37H
ROUND   EQU     0AA38H
LEFTN   EQU     0AA39H
CAPT    EQU     0AA3AH
CAPC    EQU     0AA3BH
CAPY    EQU     0AA3CH
CAPR    EQU     0AA3DH
SLOWT   EQU     0AA3EH
WIDE    EQU     0AA3FH
SC      EQU     0AA40H
HI      EQU     0AA46H
EXTRA   EQU     0AA4CH
AUTOL   EQU     0AA4DH
TCOL    EQU     0AA4EH
TROW    EQU     0AA4FH
DIRTY   EQU     0AA50H
PAUSE   EQU     0AA51H
BIDX    EQU     0AA52H
LVL     EQU     0AA53H
ZONE    EQU     0AA54H
FORCE   EQU     0AA55H
BN      EQU     0AA56H
BL      EQU     0AA57H
BKEY    EQU     0AA5FH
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
PIX     GLO     RD
        SHR
        SHR
        SHR
        SHR
        STR     R2
        GHI     RD
        SHL
        SHL
        SHL
        SHL
        OR
        SEP     R5
INCD    LDN     RA
        ADI     1
        STR     RA
        SMI     10
        LBNF    IDX
        STR     RA
        GLO     RA
        XRI     LOW SC
        LBZ     IDX
        DEC     RA
        LBR     INCD
IDX     SEP     R5
ADDS    ADI     LOW SC
        PLO     RB
        LDI     HIGH SC
        ADCI    0
        PHI     RB
AS1     GLO     RB
        PLO     RA
        GHI     RB
        PHI     RA
        SEP     R4
        WORD    INCD
        DEC     R8
        GLO     R8
        LBNZ    AS1
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
BGCH    GHI     RE
        ANI     1
        LBNZ    BGS
        GLO     RE
        ANI     3
        XRI     1
        LBNZ    BGS
        LDI     5
        SEP     R5
BGS     LDI     20H
        SEP     R5
PUTBG   PLO     RF
        LDI     1
        PHI     R7
        GLO     RF
        SEP     R1
        SEP     R5
TILE    GHI     RE
        LBZ     TIW
        SMI     24
        LBDF    TIO
        GLO     RE
        LBZ     TIW
        SMI     25
        LBDF    TIW
        GHI     RE
        SMI     3
        LBNF    TIO
        SMI     8
        LBDF    TIO
        SEP     R4
        WORD    BIDXRE
        LDN     RA
        SEP     R5
TIW     LDI     0FFH
        SEP     R5
TIO     LDI     0
        SEP     R5
BIDXRE  GHI     RE
        SMI     3
        SHL
        SHL
        STR     R2
        SHL
        ADD
        STR     R2
        GLO     RE
        SMI     1
        SHR
        ADD
        PLO     R7
        LDI     HIGH (BIDX)
        PHI     RA
        LDI     LOW (BIDX)
        PLO     RA
        GLO     R7
        STR     RA
        ADI     LOW BMAP
        PLO     RA
        LDI     HIGH BMAP
        ADCI    0
        PHI     RA
        SEP     R5
BDRAW
        LDI     HIGH (BIDX)
        PHI     RA
        LDI     LOW (BIDX)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     3
        PHI     RE
BD1     GLO     R9
        SMI     12
        LBNF    BD2
        PLO     R9
        GHI     RE
        ADI     1
        PHI     RE
        LBR     BD1
BD2     GLO     R9
        SHL
        ADI     1
        PLO     RE
        LDI     HIGH (BIDX)
        PHI     RA
        LDI     LOW (BIDX)
        PLO     RA
        LDN     RA
        ADI     LOW BMAP
        PLO     RA
        LDI     HIGH BMAP
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        LBNZ    BD3
        SEP     R4
        WORD    BGCH
        SEP     R4
        WORD    PUTBG
        INC     RE
        SEP     R4
        WORD    BGCH
        SEP     R4
        WORD    PUTBG
        SEP     R5
BD3     GLO     R9
        ADI     LOW BRLT
        PLO     RA
        LDI     HIGH BRLT
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R4
        WORD    PUTBG
        INC     RE
        GLO     R9
        ADI     LOW BRRT
        PLO     RA
        LDI     HIGH BRRT
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R4
        WORD    PUTBG
        SEP     R5
DRAWFIELD
        LDI     HIGH (0)
        PHI     RE
        LDI     LOW (0)
        PLO     RE
        LDI     3
        SEP     R4
        WORD    PUTBG
DF1     INC     RE
        GLO     RE
        XRI     25
        LBZ     DF2
        LDI     2
        SEP     R4
        WORD    PUTBG
        LBR     DF1
DF2     LDI     4
        SEP     R4
        WORD    PUTBG
        LDI     1
        PHI     RE
DF3     LDI     0
        PLO     RE
        LDI     1
        SEP     R4
        WORD    PUTBG
DF4     INC     RE
        SEP     R4
        WORD    BGCH
        SEP     R4
        WORD    PUTBG
        GLO     RE
        XRI     24
        LBNZ    DF4
        INC     RE
        LDI     1
        SEP     R4
        WORD    PUTBG
        GHI     RE
        ADI     1
        PHI     RE
        XRI     24
        LBNZ    DF3
        LDI     0
        PLO     R8
DF5     GLO     R8
        PLO     R7
        LDI     HIGH (BIDX)
        PHI     RA
        LDI     LOW (BIDX)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    BDRAW
        INC     R8
        GLO     R8
        XRI     96
        LBNZ    DF5
        SEP     R5
LOADLV
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     0
        PHI     R9
        GLO     R9
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     R9
        LDI     0
        SHLC
        PHI     R9
        GLO     R9
        STR     R2
        SHL
        PLO     RC
        GHI     R9
        SHLC
        PHI     RC
        GLO     RC
        ADD
        PLO     RC
        GHI     RC
        ADCI    0
        PHI     RC
        GHI     R9
        STR     R2
        GHI     RC
        ADD
        PHI     RC
        GLO     RC
        ADI     LOW LEVELS
        PLO     RC
        GHI     RC
        ADCI    HIGH LEVELS
        PHI     RC
        LDI     HIGH (BMAP)
        PHI     RD
        LDI     LOW (BMAP)
        PLO     RD
        LDI     HIGH (LEFTN)
        PHI     RA
        LDI     LOW (LEFTN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     96
        PLO     R8
LL1     LDA     RC
        STR     RD
        INC     RD
        LBZ     LL2
        SMI     10
        LBZ     LL2
        LDI     HIGH (LEFTN)
        PHI     RA
        LDI     LOW (LEFTN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
LL2     DEC     R8
        GLO     R8
        LBNZ    LL1
        SEP     R5
HIT
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    TILE
        XRI     0FFH
        LBNZ    HT1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1C03H)
        PHI     RC
        LDI     LOW (1C03H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        LDI     HIGH (ZONE)
        PHI     RA
        LDI     LOW (ZONE)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     7
        LBNF    HTW
        LDI     HIGH (ZONE)
        PHI     RA
        LDI     LOW (ZONE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     HTW1
        GLO     RD
        ADI     3
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        LBR     HTW2
HTW1    GLO     RD
        SMI     3
        PLO     RD
        GHI     RD
        SMBI    0
        PHI     RD
HTW2
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
HTW     SEP     R5
HT1
        LDI     HIGH (ZONE)
        PHI     RA
        LDI     LOW (ZONE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    BIDXRE
        LDN     RA
        XRI     10
        LBNZ    HT2
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0702H)
        PHI     RC
        LDI     LOW (0702H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        SEP     R5
HT2     LDN     RA
        XRI     8
        LBNZ    HT3
        LDI     9
        STR     RA
        SEP     R4
        WORD    BDRAW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0904H)
        PHI     RC
        LDI     LOW (0904H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     5
        PLO     R8
        LDI     4
        SEP     R4
        WORD    ADDS
        SEP     R5
HT3     LDN     RA
        PLO     R9
        LDI     0
        STR     RA
        GLO     R9
        XRI     9
        LBNZ    HT4
        LDI     10
        PLO     R9
HT4     GLO     R9
        ADI     4
        PLO     R8
        LDI     4
        SEP     R4
        WORD    ADDS
        SEP     R4
        WORD    BDRAW
        LDI     HIGH (LEFTN)
        PHI     RA
        LDI     LOW (LEFTN)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (0D06H)
        PHI     RC
        LDI     LOW (0D06H)
        PLO     RC
        LDI     5
        SEP     R4
        WORD    SOUND
        LDI     HIGH (HITS)
        PHI     RA
        LDI     LOW (HITS)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     10
        LBNF    HT5
        LDI     HIGH (HITS)
        PHI     RA
        LDI     LOW (HITS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        LDN     RA
        SMI     3
        LBDF    HT5
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
HT5
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        LBNZ    HTX
        SEP     R4
        WORD    RAND
        ANI     7
        LBNZ    HTX
        SEP     R4
        WORD    RAND
        ANI     15
        SMI     8
        LBNF    HT6
        SMI     5
        LBNF    HT7
        LDI     3
        LBR     HT8
HT6     LDI     1
        LBR     HT8
HT7     LDI     2
HT8
        PLO     R7
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CAPC)
        PHI     RA
        LDI     LOW (CAPC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        PLO     R7
        LDI     HIGH (CAPY)
        PHI     RA
        LDI     LOW (CAPY)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDI     255
        STR     RA
HTX     SEP     R5
MOVE
        LDI     HIGH (X)
        PHI     RA
        LDI     LOW (X)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDA     RA
        PHI     RC
        LDN     RA
        PLO     RC
        GLO     RC
        STR     R2
        GLO     RD
        ADD
        PLO     RD
        GHI     RC
        STR     R2
        GHI     RD
        ADC
        PHI     RD
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        SEP     R4
        WORD    PIX
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDA     RA
        PHI     RC
        LDN     RA
        PLO     RC
        GLO     RC
        STR     R2
        GLO     RD
        ADD
        PLO     RD
        GHI     RC
        STR     R2
        GHI     RD
        ADC
        PHI     RD
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        SEP     R4
        WORD    PIX
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (NR)
        PHI     RA
        LDI     LOW (NR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        XOR
        LBZ     MV1
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    TILE
        LBZ     MV1
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    HIT
MV1
        LDI     HIGH (NR)
        PHI     RA
        LDI     LOW (NR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        XOR
        LBZ     MV2
        LDI     HIGH (NR)
        PHI     RA
        LDI     LOW (NR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    TILE
        LBZ     MV2
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NR)
        PHI     RA
        LDI     LOW (NR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    HIT
MV2
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        LBNZ    MV3
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        LBNZ    MV3
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        XOR
        LBZ     MV3
        LDI     HIGH (NR)
        PHI     RA
        LDI     LOW (NR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        XOR
        LBZ     MV3
        LDI     HIGH (NR)
        PHI     RA
        LDI     LOW (NR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    TILE
        LBZ     MV3
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (NR)
        PHI     RA
        LDI     LOW (NR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    HIT
MV3
        LDI     HIGH (HX)
        PHI     RA
        LDI     LOW (HX)
        PLO     RA
        LDN     RA
        LBZ     MV4
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        SDI     0
        PLO     RD
        GHI     RD
        SDBI    0
        PHI     RD
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LBR     MV5
MV4
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (X)
        PHI     RA
        LDI     LOW (X)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
MV5
        LDI     HIGH (HY)
        PHI     RA
        LDI     LOW (HY)
        PLO     RA
        LDN     RA
        LBZ     MV6
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        SDI     0
        PLO     RD
        GHI     RD
        SDBI    0
        PHI     RD
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LBR     MV7
MV6
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    MV6N
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        SMI     166
        LBDF    MV6N
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        SMI     166
        LBNF    MV6N
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        ADI     2
        STR     R2
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SD
        LBNF    MV6N
        PLO     R9
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        ADI     4
        STR     R2
        GLO     R9
        SM
        LBDF    MV6N
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        XRI     24
        LBZ     MVZ1
        GLO     R9
        ADI     LOW ZT36
        PLO     RA
        LDI     HIGH ZT36
        ADCI    0
        PHI     RA
        LDN     RA
        LBR     MVZ2
MVZ1    GLO     R9
        ADI     LOW ZT24
        PLO     RA
        LDI     HIGH ZT24
        ADCI    0
        PHI     RA
        LDN     RA
MVZ2
        SEP     R4
        WORD    SETVZ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2803H)
        PHI     RC
        LDI     LOW (2803H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        LBR     MV7
MV6N
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
MV7
        LDI     HIGH (X)
        PHI     RA
        LDI     LOW (X)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R5
SETVZ   STR     R2
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADD
        SHL
        SHL
        ADI     LOW VT
        PLO     RA
        LDI     HIGH VT
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     RF
        LDI     HIGH (VX)
        PHI     RB
        LDI     LOW (VX)
        PLO     RB
        GHI     RF
        STR     RB
        INC     RB
        INC     RA
        LDA     RA
        STR     RB
        INC     RB
        LDA     RA
        STR     RB
        INC     RB
        LDN     RA
        STR     RB
        SEP     R5
DRAWBALL
        LDI     HIGH (X)
        PHI     RA
        LDI     LOW (X)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        SMI     2
        PLO     R9
        GLO     R9
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R9
        ADI     LOW MOD6
        PLO     RA
        LDI     HIGH MOD6
        ADCI    0
        PHI     RA
        LDN     RA
        SHR
        PLO     R7
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        SMI     2
        PLO     R9
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     R9
        ANI     7
        SHR
        PLO     R7
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BKEY)
        PHI     RB
        LDI     LOW (BKEY)
        PLO     RB
        LDI     HIGH (TMPA)
        PHI     RC
        LDI     LOW (TMPA)
        PLO     RC
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        STR     R2
        LDA     RB
        XOR
        LBNZ    DBN
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        STR     R2
        LDA     RB
        XOR
        LBNZ    DBN
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        STR     R2
        LDA     RB
        XOR
        LBNZ    DBN
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        STR     R2
        LDA     RB
        XOR
        LBNZ    DBN
        SEP     R5
DBN
        SEP     R4
        WORD    ERASEB
        LDI     HIGH (BKEY)
        PHI     RB
        LDI     LOW (BKEY)
        PLO     RB
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        STR     RB
        INC     RB
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    DP1A
        LDI     2
        LBR     DP1B
DP1A
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
DP1B    PLO     R9
        SHL
        SHL
        STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    DP1C
        LDI     3
        LBR     DP1D
DP1C
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
DP1D    STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        GHI     RE
        SMI     24
        LBDF    DP1
        GHI     RE
        LBZ     DP1
        SEP     R4
        WORD    TILE
        LBNZ    DP1
        GLO     R9
        ADI     LOW BALLC
        PLO     RA
        LDI     HIGH BALLC
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R1
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        LDN     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RF
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        GLO     RF
        STR     RA
        INC     RA
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RF
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL+1
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        GLO     RF
        STR     RA
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
DP1
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    DP2
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    DP2A
        LDI     3
        LBR     DP2B
DP2A
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
DP2B    PLO     R9
        SHL
        SHL
        STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    DP2C
        LDI     3
        LBR     DP2D
DP2C
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
DP2D    STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ADI     0
        PHI     RE
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        GHI     RE
        SMI     24
        LBDF    DP2
        GHI     RE
        LBZ     DP2
        SEP     R4
        WORD    TILE
        LBNZ    DP2
        GLO     R9
        ADI     LOW BALLC
        PLO     RA
        LDI     HIGH BALLC
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R1
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        LDN     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RF
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        GLO     RF
        STR     RA
        INC     RA
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RF
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL+1
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        GLO     RF
        STR     RA
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
DP2
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    DP3
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    DP3A
        LDI     2
        LBR     DP3B
DP3A
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
DP3B    PLO     R9
        SHL
        SHL
        STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    DP3C
        LDI     4
        LBR     DP3D
DP3C
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
DP3D    STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RE
        GHI     RE
        SMI     24
        LBDF    DP3
        GHI     RE
        LBZ     DP3
        SEP     R4
        WORD    TILE
        LBNZ    DP3
        GLO     R9
        ADI     LOW BALLC
        PLO     RA
        LDI     HIGH BALLC
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R1
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        LDN     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RF
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        GLO     RF
        STR     RA
        INC     RA
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        ADI     0
        PLO     RF
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL+1
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        GLO     RF
        STR     RA
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
DP3
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    DP4
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    DP4
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    DP4A
        LDI     3
        LBR     DP4B
DP4A
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
DP4B    PLO     R9
        SHL
        SHL
        STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    DP4C
        LDI     4
        LBR     DP4D
DP4C
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
DP4D    STR     R2
        GLO     R9
        ADD
        PLO     R9
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        GHI     RE
        SMI     24
        LBDF    DP4
        GHI     RE
        LBZ     DP4
        SEP     R4
        WORD    TILE
        LBNZ    DP4
        GLO     R9
        ADI     LOW BALLC
        PLO     RA
        LDI     HIGH BALLC
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R1
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        LDN     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RF
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        GLO     RF
        STR     RA
        INC     RA
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RF
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        SHL
        ADI     LOW BL+1
        PLO     RA
        LDI     HIGH BL
        ADCI    0
        PHI     RA
        GLO     RF
        STR     RA
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
DP4
        SEP     R5
ERASEB
        LDI     HIGH (BL)
        PHI     RB
        LDI     LOW (BL)
        PLO     RB
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDN     RA
        LBZ     EB2
        PLO     R8
EB1     LDA     RB
        PHI     RE
        LDA     RB
        PLO     RE
        LDI     0
        SEP     R1
        DEC     R8
        GLO     R8
        LBNZ    EB1
EB2
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BKEY)
        PHI     RA
        LDI     LOW (BKEY)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R5
PADDRAW
        LDI     HIGH (FORCE)
        PHI     RA
        LDI     LOW (FORCE)
        PLO     RA
        LDN     RA
        LBNZ    PD1
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    PD1
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (OPW)
        PHI     RA
        LDI     LOW (OPW)
        PLO     RA
        LDN     RA
        XOR
        LBZ     PDX
PD1
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     PD3
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
        PLO     RA
        LDN     RA
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RE
        LDI     21
        PHI     RE
        LDI     HIGH (OPW)
        PHI     RA
        LDI     LOW (OPW)
        PLO     RA
        LDN     RA
        ADI     11
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R8
PD2     LDI     0
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    PD2
PD3
        LDI     HIGH (FORCE)
        PHI     RA
        LDI     LOW (FORCE)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OPW)
        PHI     RA
        LDI     LOW (OPW)
        PLO     RA
        GLO     R7
        STR     RA
        XRI     24
        LBZ     PD4
        LDI     16
PD4     PLO     R9
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     LOW MOD6
        PLO     RA
        LDI     HIGH MOD6
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     PD5
        GLO     R9
        ADI     8
        PLO     R9
PD5     GLO     R9
        ADI     LOW PSEQ
        PLO     RA
        LDI     HIGH PSEQ
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R8
        INC     RA
        GLO     RA
        PLO     RB
        GHI     RA
        PHI     RB
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RE
        LDI     21
        PHI     RE
PD6     LDA     RB
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    PD6
PDX     SEP     R5
PADMOVE
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_LEFT
        LBNZ    PM2
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SMI     9
        LBNF    PMX
        ADI     6
        STR     RA
        LBR     PMX
PM2
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_RIGHT
        LBNZ    PMX
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        SDI     150
        STR     R2
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     3
        SD
        LBNF    PMX
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     3
        STR     RA
PMX     SEP     R5
CAPRUN
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        LBZ     CRX
        LDI     HIGH (CAPY)
        PHI     RA
        LDI     LOW (CAPY)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SHR
        SHR
        SHR
        STR     R2
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDN     RA
        XOR
        LBZ     CRX
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     CR1
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CAPC)
        PHI     RA
        LDI     LOW (CAPC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        SEP     R1
CR1
        LDI     HIGH (CAPY)
        PHI     RA
        LDI     LOW (CAPY)
        PLO     RA
        LDN     RA
        SHR
        SHR
        SHR
        PLO     R7
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        GLO     R7
        STR     RA
        XRI     21
        LBNZ    CR3
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (CAPC)
        PHI     RA
        LDI     LOW (CAPC)
        PLO     RA
        LDN     RA
        SM
        LBNF    CR3
        PLO     R9
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        SMI     1
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        ADI     1
        STR     R2
        GLO     R9
        SM
        LBDF    CR3
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (FORCE)
        PHI     RA
        LDI     LOW (FORCE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (1010H)
        PHI     RC
        LDI     LOW (1010H)
        PLO     RC
        LDI     24
        SEP     R4
        WORD    SOUND
        LDI     10
        PLO     R8
        LDI     4
        SEP     R4
        WORD    ADDS
        GLO     R9
        XRI     1
        LBNZ    CC2
        LDI     HIGH (WIDE)
        PHI     RA
        LDI     LOW (WIDE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDI     36
        STR     RA
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        SMI     115
        LBNF    CC1
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDI     114
        STR     RA
CC1
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (3868)
        PHI     RE
        LDI     LOW (3868)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
CC2     GLO     R9
        XRI     2
        LBNZ    CC3
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (HITS)
        PHI     RA
        LDI     LOW (HITS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (3868)
        PHI     RE
        LDI     LOW (3868)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
CC3
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    CRX
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    SHOWLIV
        SEP     R5
CR3
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDN     RA
        SMI     23
        LBNF    CR4
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R5
CR4
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CAPC)
        PHI     RA
        LDI     LOW (CAPC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDN     RA
        ADI     LOW CAPCH
        PLO     RA
        LDI     HIGH CAPCH
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R1
CRX     SEP     R5
SHOWSC
        LDI     HIGH (SC)
        PHI     RB
        LDI     LOW (SC)
        PLO     RB
        LDI     HIGH (1053)
        PHI     RE
        LDI     LOW (1053)
        PLO     RE
SS1     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     35
        LBNZ    SS1
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SC+1)
        PHI     RA
        LDI     LOW (SC+1)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (EXTRA)
        PHI     RA
        LDI     LOW (EXTRA)
        PLO     RA
        LDN     RA
        XOR
        LBZ     SSX
        LDI     HIGH (SC+1)
        PHI     RA
        LDI     LOW (SC+1)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (EXTRA)
        PHI     RA
        LDI     LOW (EXTRA)
        PLO     RA
        GLO     R7
        STR     RA
        ANI     1
        LBNZ    SSX
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     6
        LBDF    SSX
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    SHOWLIV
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
SSX     SEP     R5
SHOWHI
        LDI     HIGH (HI)
        PHI     RB
        LDI     LOW (HI)
        PLO     RB
        LDI     HIGH (1821)
        PHI     RE
        LDI     LOW (1821)
        PLO     RE
SH1     LDA     RB
        ADI     30H
        SEP     R1
        INC     RE
        GLO     RE
        XRI     35
        LBNZ    SH1
        SEP     R5
SHOWRND
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     0
        PHI     R9
SR1     GLO     R9
        SMI     10
        LBNF    SR2
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     SR1
SR2
        LDI     HIGH (2591)
        PHI     RE
        LDI     LOW (2591)
        PLO     RE
        GHI     R9
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     R9
        ADI     0B0H
        SEP     R1
        SEP     R5
SHOWLIV
        LDI     HIGH (3357)
        PHI     RE
        LDI     LOW (3357)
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
SL1     GLO     R8
        LBZ     SL2
        DEC     R8
        LDI     235
        LBR     SL3
SL2     LDI     20H
SL3     SEP     R1
        INC     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    SL1
        SEP     R5
SHOWSND
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        LBNZ    SN1
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (5404)
        PHI     RE
        LDI     LOW (5404)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
SN1
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (5404)
        PHI     RE
        LDI     LOW (5404)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
PANEL
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (284)
        PHI     RE
        LDI     LOW (284)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (797)
        PHI     RE
        LDI     LOW (797)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (1565)
        PHI     RE
        LDI     LOW (1565)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (2333)
        PHI     RE
        LDI     LOW (2333)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (3101)
        PHI     RE
        LDI     LOW (3101)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (4636)
        PHI     RE
        LDI     LOW (4636)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (4892)
        PHI     RE
        LDI     LOW (4892)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (5148)
        PHI     RE
        LDI     LOW (5148)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (5660)
        PHI     RE
        LDI     LOW (5660)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWSC
        SEP     R4
        WORD    SHOWHI
        SEP     R4
        WORD    SHOWRND
        SEP     R4
        WORD    SHOWLIV
        SEP     R4
        WORD    SHOWSND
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
        LDI     HIGH (HI)
        PHI     RD
        LDI     LOW (HI)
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
        LDI     60
        STR     RA
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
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
        LDI     HIGH (259)
        PHI     RE
        LDI     LOW (259)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (260)
        PHI     RE
        LDI     LOW (260)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (261)
        PHI     RE
        LDI     LOW (261)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (264)
        PHI     RE
        LDI     LOW (264)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (267)
        PHI     RE
        LDI     LOW (267)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (268)
        PHI     RE
        LDI     LOW (268)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (272)
        PHI     RE
        LDI     LOW (272)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (273)
        PHI     RE
        LDI     LOW (273)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (277)
        PHI     RE
        LDI     LOW (277)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (278)
        PHI     RE
        LDI     LOW (278)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (281)
        PHI     RE
        LDI     LOW (281)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (284)
        PHI     RE
        LDI     LOW (284)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (286)
        PHI     RE
        LDI     LOW (286)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (287)
        PHI     RE
        LDI     LOW (287)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (288)
        PHI     RE
        LDI     LOW (288)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (290)
        PHI     RE
        LDI     LOW (290)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (291)
        PHI     RE
        LDI     LOW (291)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (292)
        PHI     RE
        LDI     LOW (292)
        PLO     RE
        LDI     134
        SEP     R1
        LDI     HIGH (515)
        PHI     RE
        LDI     LOW (515)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (518)
        PHI     RE
        LDI     LOW (518)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (520)
        PHI     RE
        LDI     LOW (520)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (522)
        PHI     RE
        LDI     LOW (522)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (527)
        PHI     RE
        LDI     LOW (527)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (530)
        PHI     RE
        LDI     LOW (530)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (532)
        PHI     RE
        LDI     LOW (532)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (537)
        PHI     RE
        LDI     LOW (537)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (540)
        PHI     RE
        LDI     LOW (540)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (542)
        PHI     RE
        LDI     LOW (542)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (547)
        PHI     RE
        LDI     LOW (547)
        PLO     RE
        LDI     136
        SEP     R1
        LDI     HIGH (771)
        PHI     RE
        LDI     LOW (771)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (772)
        PHI     RE
        LDI     LOW (772)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (773)
        PHI     RE
        LDI     LOW (773)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (776)
        PHI     RE
        LDI     LOW (776)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (778)
        PHI     RE
        LDI     LOW (778)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (783)
        PHI     RE
        LDI     LOW (783)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (786)
        PHI     RE
        LDI     LOW (786)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (788)
        PHI     RE
        LDI     LOW (788)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (793)
        PHI     RE
        LDI     LOW (793)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (794)
        PHI     RE
        LDI     LOW (794)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (795)
        PHI     RE
        LDI     LOW (795)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (796)
        PHI     RE
        LDI     LOW (796)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (798)
        PHI     RE
        LDI     LOW (798)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (799)
        PHI     RE
        LDI     LOW (799)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (803)
        PHI     RE
        LDI     LOW (803)
        PLO     RE
        LDI     138
        SEP     R1
        LDI     HIGH (1027)
        PHI     RE
        LDI     LOW (1027)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1030)
        PHI     RE
        LDI     LOW (1030)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1032)
        PHI     RE
        LDI     LOW (1032)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1034)
        PHI     RE
        LDI     LOW (1034)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1039)
        PHI     RE
        LDI     LOW (1039)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1042)
        PHI     RE
        LDI     LOW (1042)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1044)
        PHI     RE
        LDI     LOW (1044)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1049)
        PHI     RE
        LDI     LOW (1049)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1052)
        PHI     RE
        LDI     LOW (1052)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1054)
        PHI     RE
        LDI     LOW (1054)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1059)
        PHI     RE
        LDI     LOW (1059)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (1283)
        PHI     RE
        LDI     LOW (1283)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1286)
        PHI     RE
        LDI     LOW (1286)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1288)
        PHI     RE
        LDI     LOW (1288)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1291)
        PHI     RE
        LDI     LOW (1291)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1292)
        PHI     RE
        LDI     LOW (1292)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1296)
        PHI     RE
        LDI     LOW (1296)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1297)
        PHI     RE
        LDI     LOW (1297)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1301)
        PHI     RE
        LDI     LOW (1301)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1302)
        PHI     RE
        LDI     LOW (1302)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1305)
        PHI     RE
        LDI     LOW (1305)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1308)
        PHI     RE
        LDI     LOW (1308)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1310)
        PHI     RE
        LDI     LOW (1310)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1311)
        PHI     RE
        LDI     LOW (1311)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1312)
        PHI     RE
        LDI     LOW (1312)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (1315)
        PHI     RE
        LDI     LOW (1315)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (1794)
        PHI     RE
        LDI     LOW (1794)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (2308)
        PHI     RE
        LDI     LOW (2308)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (2564)
        PHI     RE
        LDI     LOW (2564)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (2820)
        PHI     RE
        LDI     LOW (2820)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (2329)
        PHI     RE
        LDI     LOW (2329)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (2585)
        PHI     RE
        LDI     LOW (2585)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (3338)
        PHI     RE
        LDI     LOW (3338)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (3594)
        PHI     RE
        LDI     LOW (3594)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        LDI     HIGH (3850)
        PHI     RE
        LDI     LOW (3850)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (4106)
        PHI     RE
        LDI     LOW (4106)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        LDI     HIGH (4362)
        PHI     RE
        LDI     LOW (4362)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        LDI     HIGH (4874)
        PHI     RE
        LDI     LOW (4874)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        LDI     HIGH (5385)
        PHI     RE
        LDI     LOW (5385)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX31)
        PHI     RB
        LDI     LOW (TX31)
        PLO     RB
        LDI     HIGH (5901)
        PHI     RE
        LDI     LOW (5901)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (2306)
        PHI     RE
        LDI     LOW (2306)
        PLO     RE
        LDI     232
        SEP     R1
        LDI     HIGH (2562)
        PHI     RE
        LDI     LOW (2562)
        PLO     RE
        LDI     233
        SEP     R1
        LDI     HIGH (2818)
        PHI     RE
        LDI     LOW (2818)
        PLO     RE
        LDI     234
        SEP     R1
        LDI     HIGH (2326)
        PHI     RE
        LDI     LOW (2326)
        PLO     RE
        LDI     142
        SEP     R1
        LDI     HIGH (2327)
        PHI     RE
        LDI     LOW (2327)
        PLO     RE
        LDI     143
        SEP     R1
        LDI     HIGH (2582)
        PHI     RE
        LDI     LOW (2582)
        PLO     RE
        LDI     18
        SEP     R1
        LDI     HIGH (2583)
        PHI     RE
        LDI     LOW (2583)
        PLO     RE
        LDI     19
        SEP     R1
        LDI     HIGH (HI)
        PHI     RB
        LDI     LOW (HI)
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
        LDI     HIGH (SC)
        PHI     RD
        LDI     LOW (SC)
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
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (EXTRA)
        PHI     RA
        LDI     LOW (EXTRA)
        PLO     RA
        LDI     0
        STR     RA
NEWROUND
        LDI     HIGH (OPX)
        PHI     RA
        LDI     LOW (OPX)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        SMI     1
        ANI     7
        PLO     R7
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    LOADLV
        SEP     R4
        WORD    DRAWFIELD
        SEP     R4
        WORD    PANEL
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
SERVE
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDI     24
        STR     RA
        LDI     HIGH (WIDE)
        PHI     RA
        LDI     LOW (WIDE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDI     66
        STR     RA
        LDI     HIGH (CAPT)
        PHI     RA
        LDI     LOW (CAPT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (HITS)
        PHI     RA
        LDI     LOW (HITS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BN)
        PHI     RA
        LDI     LOW (BN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BKEY)
        PHI     RA
        LDI     LOW (BKEY)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (FORCE)
        PHI     RA
        LDI     LOW (FORCE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (AUTOL)
        PHI     RA
        LDI     LOW (AUTOL)
        PLO     RA
        LDI     180
        STR     RA
        LDI     HIGH (PAUSE)
        PHI     RA
        LDI     LOW (PAUSE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        SMI     9
        LBNF    SV1
        LDI     1
        LBR     SV2
SV1     LDI     0
SV2
        PLO     R7
        LDI     HIGH (SPD)
        PHI     RA
        LDI     LOW (SPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TX32)
        PHI     RB
        LDI     LOW (TX32)
        PLO     RB
        LDI     HIGH (3868)
        PHI     RE
        LDI     LOW (3868)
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
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWRND2
        LDI     HIGH (TX34)
        PHI     RB
        LDI     LOW (TX34)
        PLO     RB
        LDI     HIGH (4105)
        PHI     RE
        LDI     LOW (4105)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
LOOP
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     LP2
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    LP1
        LDI     HIGH (MUTE)
        PHI     RA
        LDI     LOW (MUTE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        SEP     R4
        WORD    SHOWSND
        LBR     LP2
LP1     GLO     R9
        ANI     0DFH
        XRI     'P'
        LBNZ    LP1A
        LDI     HIGH (PAUSE)
        PHI     RA
        LDI     LOW (PAUSE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        LBR     LP2
LP1A    GLO     R9
        XRI     20H
        LBZ     LPSP
        GLO     R9
        XRI     5FH
        LBNZ    LP2
LPSP
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    LP2
        SEP     R4
        WORD    LAUNCH
LP2
        LDI     HIGH (PAUSE)
        PHI     RA
        LDI     LOW (PAUSE)
        PLO     RA
        LDN     RA
        LBNZ    LOOP
        SEP     R4
        WORD    PADMOVE
        SEP     R4
        WORD    PADDRAW
        SEP     R4
        WORD    CAPRUN
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDN     RA
        LBZ     LP3
        SEP     R4
        WORD    SHOWSC
LP3
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    LP4
        LDI     HIGH (PX)
        PHI     RA
        LDI     LOW (PX)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (PW)
        PHI     RA
        LDI     LOW (PW)
        PLO     RA
        LDN     RA
        SHR
        ADD
        PLO     RD
        LDI     0
        PHI     RD
        GLO     RD
        SHL
        PLO     RD
        GHI     RD
        SHLC
        PHI     RD
        GLO     RD
        SHL
        PLO     RD
        GHI     RD
        SHLC
        PHI     RD
        GLO     RD
        SHL
        PLO     RD
        GHI     RD
        SHLC
        PHI     RD
        GLO     RD
        SHL
        PLO     RD
        GHI     RD
        SHLC
        PHI     RD
        LDI     HIGH (X)
        PHI     RA
        LDI     LOW (X)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDI     10
        STR     RA
        INC     RA
        LDI     48
        STR     RA
        LDI     HIGH (X)
        PHI     RA
        LDI     LOW (X)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        ADI     LOW DIV6
        PLO     RA
        LDI     HIGH DIV6
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDI     20
        STR     RA
        SEP     R4
        WORD    DRAWBALL
        LDI     HIGH (AUTOL)
        PHI     RA
        LDI     LOW (AUTOL)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    LOOP
        SEP     R4
        WORD    LAUNCH
        LBR     LOOP
LP4
        SEP     R4
        WORD    MOVE
        SEP     R4
        WORD    DRAWBALL
        LDI     HIGH (LEFTN)
        PHI     RA
        LDI     LOW (LEFTN)
        PLO     RA
        LDN     RA
        LBZ     CLEAR
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    PIX
        SMI     186
        LBDF    LOST
        LBR     LOOP
LAUNCH
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TX35)
        PHI     RB
        LDI     LOW (TX35)
        PLO     RB
        LDI     HIGH (3848)
        PHI     RE
        LDI     LOW (3848)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX36)
        PHI     RB
        LDI     LOW (TX36)
        PLO     RB
        LDI     HIGH (4104)
        PHI     RE
        LDI     LOW (4104)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    RAND
        ANI     1
        ADI     3
        SEP     R4
        WORD    SETVZ
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (3003H)
        PHI     RC
        LDI     LOW (3003H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        SEP     R5
SHOWRND2
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     0
        PHI     R9
SQ1     GLO     R9
        SMI     10
        LBNF    SQ2
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
        LBR     SQ1
SQ2
        LDI     HIGH (3854)
        PHI     RE
        LDI     LOW (3854)
        PLO     RE
        GHI     R9
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     R9
        ADI     0B0H
        SEP     R1
        SEP     R5
LOST
        SEP     R4
        WORD    ERASEB
        LDI     HIGH (FORCE)
        PHI     RA
        LDI     LOW (FORCE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (5008H)
        PHI     RC
        LDI     LOW (5008H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
        LDI     60
        SEP     R4
        WORD    WAITF
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBZ     LS1
        LDI     HIGH (CAPR)
        PHI     RA
        LDI     LOW (CAPR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (CAPC)
        PHI     RA
        LDI     LOW (CAPC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        SEP     R1
LS1
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    SHOWLIV
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        LBZ     GAMEOVER
        LDI     HIGH (TX37)
        PHI     RB
        LDI     LOW (TX37)
        PLO     RB
        LDI     HIGH (3868)
        PHI     RE
        LDI     LOW (3868)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     SERVE
CLEAR
        SEP     R4
        WORD    ERASEB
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
        LDI     50
        SEP     R4
        WORD    SOUND
        LDI     HIGH (TX38)
        PHI     RB
        LDI     LOW (TX38)
        PLO     RB
        LDI     HIGH (3848)
        PHI     RE
        LDI     LOW (3848)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     120
        SEP     R4
        WORD    WAITF
        LDI     HIGH (ROUND)
        PHI     RA
        LDI     LOW (ROUND)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     NEWROUND
GAMEOVER
        LDI     HIGH (TX39)
        PHI     RB
        LDI     LOW (TX39)
        PLO     RB
        LDI     HIGH (3847)
        PHI     RE
        LDI     LOW (3847)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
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
        LDI     HIGH (SC)
        PHI     RB
        LDI     LOW (SC)
        PLO     RB
        LDI     HIGH (HI)
        PHI     RC
        LDI     LOW (HI)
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
        LDI     HIGH (SC)
        PHI     RC
        LDI     LOW (SC)
        PLO     RC
        LDI     HIGH (HI)
        PHI     RD
        LDI     LOW (HI)
        PLO     RD
        LDI     HIGH (6)
        PHI     RE
        LDI     LOW (6)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        SEP     R4
        WORD    SHOWHI
GO3     LDI     200
        SEP     R4
        WORD    WAITF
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
LEVELS  BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 002H, 002H, 002H, 002H, 002H, 002H, 002H, 002H
        BYTE    002H, 002H, 002H, 002H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H, 003H
        BYTE    004H, 004H, 004H, 004H, 004H, 004H, 004H, 004H, 004H, 004H, 004H, 004H, 005H, 005H, 005H, 005H
        BYTE    005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 006H, 006H, 006H, 006H, 006H, 006H, 006H, 006H
        BYTE    006H, 006H, 006H, 006H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 001H, 001H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H
        BYTE    002H, 002H, 002H, 002H, 001H, 000H, 000H, 000H, 000H, 000H, 001H, 002H, 003H, 003H, 003H, 003H
        BYTE    002H, 001H, 000H, 000H, 000H, 001H, 002H, 003H, 004H, 004H, 004H, 004H, 003H, 002H, 001H, 000H
        BYTE    001H, 002H, 003H, 004H, 005H, 005H, 005H, 005H, 004H, 003H, 002H, 001H, 000H, 008H, 008H, 008H
        BYTE    008H, 008H, 008H, 008H, 008H, 008H, 008H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 002H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 002H, 002H, 000H, 003H, 003H, 003H, 003H, 003H, 003H
        BYTE    003H, 003H, 000H, 002H, 002H, 000H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 003H, 000H, 002H
        BYTE    002H, 000H, 003H, 000H, 004H, 004H, 004H, 004H, 000H, 003H, 000H, 002H, 002H, 000H, 003H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 003H, 000H, 002H, 002H, 000H, 003H, 003H, 003H, 003H, 003H, 003H
        BYTE    003H, 003H, 000H, 002H, 002H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 002H
        BYTE    001H, 000H, 001H, 000H, 001H, 000H, 001H, 000H, 001H, 000H, 001H, 000H, 000H, 002H, 000H, 002H
        BYTE    000H, 002H, 000H, 002H, 000H, 002H, 000H, 002H, 003H, 000H, 003H, 000H, 003H, 000H, 003H, 000H
        BYTE    003H, 000H, 003H, 000H, 000H, 004H, 000H, 004H, 000H, 004H, 000H, 004H, 000H, 004H, 000H, 004H
        BYTE    005H, 000H, 005H, 000H, 005H, 000H, 005H, 000H, 005H, 000H, 005H, 000H, 000H, 006H, 000H, 006H
        BYTE    000H, 006H, 000H, 006H, 000H, 006H, 000H, 006H, 00AH, 00AH, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 00AH, 00AH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 005H, 005H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    005H, 006H, 006H, 005H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 005H, 006H, 006H, 006H, 006H
        BYTE    005H, 000H, 000H, 000H, 000H, 000H, 005H, 006H, 006H, 001H, 001H, 006H, 006H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 005H, 006H, 006H, 006H, 006H, 005H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    005H, 006H, 006H, 005H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 005H, 005H, 000H
        BYTE    000H, 000H, 000H, 000H, 00AH, 00AH, 00AH, 000H, 000H, 000H, 000H, 000H, 000H, 00AH, 00AH, 00AH
        BYTE    006H, 006H, 000H, 008H, 008H, 000H, 008H, 008H, 000H, 006H, 006H, 000H, 005H, 005H, 000H, 003H
        BYTE    003H, 000H, 003H, 003H, 000H, 005H, 005H, 000H, 004H, 004H, 000H, 002H, 002H, 000H, 002H, 002H
        BYTE    000H, 004H, 004H, 000H, 003H, 003H, 000H, 001H, 001H, 000H, 001H, 001H, 000H, 003H, 003H, 000H
        BYTE    002H, 002H, 000H, 004H, 004H, 000H, 004H, 004H, 000H, 002H, 002H, 000H, 001H, 001H, 000H, 005H
        BYTE    005H, 000H, 005H, 005H, 000H, 001H, 001H, 000H, 008H, 008H, 000H, 006H, 006H, 000H, 006H, 006H
        BYTE    000H, 008H, 008H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    001H, 002H, 003H, 004H, 005H, 006H, 006H, 005H, 004H, 003H, 002H, 001H, 008H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 008H, 008H, 000H, 00AH, 000H, 00AH, 000H, 000H, 00AH
        BYTE    000H, 00AH, 000H, 008H, 008H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 008H
        BYTE    008H, 000H, 004H, 000H, 005H, 000H, 000H, 005H, 000H, 004H, 000H, 008H, 008H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 008H, 008H, 008H, 008H, 008H, 000H, 000H, 000H, 000H
        BYTE    008H, 008H, 008H, 008H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    00AH, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 008H, 00AH, 00AH, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 00AH, 00AH, 002H, 002H, 002H, 002H, 000H, 000H, 002H
        BYTE    002H, 002H, 002H, 00AH, 00AH, 003H, 003H, 003H, 000H, 000H, 000H, 000H, 003H, 003H, 003H, 00AH
        BYTE    00AH, 004H, 004H, 000H, 000H, 000H, 000H, 000H, 000H, 004H, 004H, 00AH, 00AH, 005H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 005H, 00AH, 00AH, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 00AH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
BRLT    BYTE    000H, 086H, 088H, 08AH, 008H, 00CH, 00AH, 000H, 08EH, 090H, 012H
BRRT    BYTE    000H, 087H, 089H, 08BH, 009H, 00DH, 00BH, 000H, 08FH, 091H, 013H
DIV6    BYTE    000H, 000H, 000H, 000H, 000H, 000H, 001H, 001H, 001H, 001H, 001H, 001H, 002H, 002H, 002H, 002H
        BYTE    002H, 002H, 003H, 003H, 003H, 003H, 003H, 003H, 004H, 004H, 004H, 004H, 004H, 004H, 005H, 005H
        BYTE    005H, 005H, 005H, 005H, 006H, 006H, 006H, 006H, 006H, 006H, 007H, 007H, 007H, 007H, 007H, 007H
        BYTE    008H, 008H, 008H, 008H, 008H, 008H, 009H, 009H, 009H, 009H, 009H, 009H, 00AH, 00AH, 00AH, 00AH
        BYTE    00AH, 00AH, 00BH, 00BH, 00BH, 00BH, 00BH, 00BH, 00CH, 00CH, 00CH, 00CH, 00CH, 00CH, 00DH, 00DH
        BYTE    00DH, 00DH, 00DH, 00DH, 00EH, 00EH, 00EH, 00EH, 00EH, 00EH, 00FH, 00FH, 00FH, 00FH, 00FH, 00FH
        BYTE    010H, 010H, 010H, 010H, 010H, 010H, 011H, 011H, 011H, 011H, 011H, 011H, 012H, 012H, 012H, 012H
        BYTE    012H, 012H, 013H, 013H, 013H, 013H, 013H, 013H, 014H, 014H, 014H, 014H, 014H, 014H, 015H, 015H
        BYTE    015H, 015H, 015H, 015H, 016H, 016H, 016H, 016H, 016H, 016H, 017H, 017H, 017H, 017H, 017H, 017H
        BYTE    018H, 018H, 018H, 018H, 018H, 018H, 019H, 019H, 019H, 019H, 019H, 019H, 01AH, 01AH, 01AH, 01AH
        BYTE    01AH, 01AH, 01BH, 01BH, 01BH, 01BH, 01BH, 01BH, 01CH, 01CH, 01CH, 01CH, 01CH, 01CH, 01DH, 01DH
        BYTE    01DH, 01DH, 01DH, 01DH, 01EH, 01EH, 01EH, 01EH, 01EH, 01EH, 01FH, 01FH, 01FH, 01FH, 01FH, 01FH
        BYTE    020H, 020H, 020H, 020H, 020H, 020H, 021H, 021H, 021H, 021H, 021H, 021H, 022H, 022H, 022H, 022H
        BYTE    022H, 022H, 023H, 023H, 023H, 023H, 023H, 023H, 024H, 024H, 024H, 024H, 024H, 024H, 025H, 025H
        BYTE    025H, 025H, 025H, 025H, 026H, 026H, 026H, 026H, 026H, 026H, 027H, 027H, 027H, 027H, 027H, 027H
        BYTE    028H, 028H, 028H, 028H, 028H, 028H, 029H, 029H, 029H, 029H, 029H, 029H, 02AH, 02AH, 02AH, 02AH
MOD6    BYTE    000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H
        BYTE    004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H
        BYTE    002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H
        BYTE    004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H
        BYTE    002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H
        BYTE    004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H
        BYTE    002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H
        BYTE    004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H
        BYTE    002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H
        BYTE    004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H
        BYTE    002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H
        BYTE    000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H, 004H, 005H, 000H, 001H, 002H, 003H
BALLC   BYTE    094H, 095H, 096H, 097H, 098H, 099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09FH, 0DBH, 0DCH, 0DDH, 0DEH
        BYTE    0DFH, 0E0H, 0E1H, 0E2H
ZT24    BYTE    000H, 000H, 000H, 000H, 001H, 001H, 001H, 002H, 002H, 002H, 002H, 003H, 003H, 003H, 004H, 004H
        BYTE    004H, 004H, 005H, 005H, 005H, 006H, 006H, 006H, 006H, 007H, 007H, 007H
ZT36    BYTE    000H, 000H, 000H, 000H, 000H, 001H, 001H, 001H, 001H, 001H, 002H, 002H, 002H, 002H, 002H, 003H
        BYTE    003H, 003H, 003H, 003H, 004H, 004H, 004H, 004H, 004H, 005H, 005H, 005H, 005H, 005H, 006H, 006H
        BYTE    006H, 006H, 006H, 007H, 007H, 007H, 007H, 007H
VT      BYTE    0FFH, 0E9H, 0FFH, 0F3H, 0FFH, 0EEH, 0FFH, 0EDH, 0FFH, 0F3H, 0FFH, 0E9H, 0FFH, 0F9H, 0FFH, 0E7H
        BYTE    000H, 007H, 0FFH, 0E7H, 000H, 00DH, 0FFH, 0E9H, 000H, 012H, 0FFH, 0EDH, 000H, 017H, 0FFH, 0F3H
        BYTE    0FFH, 0E5H, 0FFH, 0F0H, 0FFH, 0EAH, 0FFH, 0EAH, 0FFH, 0F1H, 0FFH, 0E5H, 0FFH, 0F8H, 0FFH, 0E2H
        BYTE    000H, 008H, 0FFH, 0E2H, 000H, 00FH, 0FFH, 0E5H, 000H, 016H, 0FFH, 0EAH, 000H, 01BH, 0FFH, 0F0H
        BYTE    0FFH, 0E1H, 0FFH, 0EEH, 0FFH, 0E7H, 0FFH, 0E6H, 0FFH, 0EEH, 0FFH, 0E1H, 0FFH, 0F7H, 0FFH, 0DDH
        BYTE    000H, 009H, 0FFH, 0DDH, 000H, 012H, 0FFH, 0E1H, 000H, 019H, 0FFH, 0E6H, 000H, 01FH, 0FFH, 0EEH
        BYTE    0FFH, 0DCH, 0FFH, 0EBH, 0FFH, 0E4H, 0FFH, 0E3H, 0FFH, 0ECH, 0FFH, 0DCH, 0FFH, 0F5H, 0FFH, 0D8H
        BYTE    000H, 00BH, 0FFH, 0D8H, 000H, 014H, 0FFH, 0DCH, 000H, 01CH, 0FFH, 0E3H, 000H, 024H, 0FFH, 0EBH
PSEQ    BYTE    004H, 0E3H, 0E4H, 0E4H, 0E5H, 000H, 000H, 000H, 005H, 0E6H, 0E4H, 0E4H, 0E4H, 0E7H, 000H, 000H
        BYTE    006H, 0E3H, 0E4H, 0E4H, 0E4H, 0E4H, 0E5H, 000H, 007H, 0E6H, 0E4H, 0E4H, 0E4H, 0E4H, 0E4H, 0E7H
CAPCH   BYTE    000H, 0E8H, 0E9H, 0EAH
TX5      TEXT    "  WIDE  "
        BYTE    0
TX6      TEXT    "  SLOW  "
        BYTE    0
TX7      TEXT    "M SOUND ON "
        BYTE    0
TX8      TEXT    "M SOUND OFF"
        BYTE    0
TX9      TEXT    "RICOCHET"
        BYTE    0
TX10     TEXT    "SCORE"
        BYTE    0
TX11     TEXT    "HIGH"
        BYTE    0
TX12     TEXT    "ROUND"
        BYTE    0
TX13     TEXT    "LIVES"
        BYTE    0
TX14     TEXT    "< > MOVE"
        BYTE    0
TX15     TEXT    "SPACE SERVE"
        BYTE    0
TX16     TEXT    "P PAUSE"
        BYTE    0
TX17     TEXT    "ESC QUIT"
        BYTE    0
TX18     TEXT    "BREAK EVERY BRICK TO CLEAR THE ROUND"
        BYTE    0
TX19     TEXT    "WIDER PADDLE"
        BYTE    0
TX20     TEXT    "SLOWER BALL"
        BYTE    0
TX21     TEXT    "EXTRA LIFE"
        BYTE    0
TX22     TEXT    "WHITE 2 HITS"
        BYTE    0
TX23     TEXT    "STEEL NEVER"
        BYTE    0
TX24     TEXT    "LEFT RIGHT  MOVE"
        BYTE    0
TX25     TEXT    "SPACE       SERVE"
        BYTE    0
TX26     TEXT    "P           PAUSE"
        BYTE    0
TX27     TEXT    "M           SOUND ON/OFF"
        BYTE    0
TX28     TEXT    "ESC         QUIT"
        BYTE    0
TX29     TEXT    "SPACE       START"
        BYTE    0
TX30     TEXT    "EXTRA LIFE EVERY 20000"
        BYTE    0
TX31     TEXT    "HIGH"
        BYTE    0
TX32     TEXT    "        "
        BYTE    0
TX33     TEXT    "ROUND"
        BYTE    0
TX34     TEXT    "READY"
        BYTE    0
TX35     TEXT    "        "
        BYTE    0
TX36     TEXT    "       "
        BYTE    0
TX37     TEXT    "        "
        BYTE    0
TX38     TEXT    "CLEARED!"
        BYTE    0
TX39     TEXT    "GAME  OVER"
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0DEH, 052H, 0DEH, 052H, 0DEH, 052H, 0DEH, 052H
        BYTE    000H, 0FFH, 06AH, 0FFH, 055H, 0FFH, 000H, 000H, 000H, 0DFH, 055H, 0DFH, 055H, 0DFH, 052H, 0DEH
        BYTE    000H, 0FEH, 056H, 0FEH, 06AH, 0FEH, 052H, 0DEH, 060H, 040H, 040H, 040H, 040H, 040H, 040H, 040H
        BYTE    01FH, 010H, 017H, 017H, 017H, 017H, 01FH, 000H, 03FH, 001H, 03EH, 03EH, 03EH, 03EH, 03FH, 000H
        BYTE    09FH, 090H, 097H, 097H, 097H, 097H, 09FH, 080H, 0BFH, 081H, 0BEH, 0BEH, 0BEH, 0BEH, 0BFH, 080H
        BYTE    05FH, 050H, 057H, 057H, 057H, 057H, 05FH, 040H, 07FH, 041H, 07EH, 07EH, 07EH, 07EH, 07FH, 040H
        BYTE    0DFH, 0D0H, 0D7H, 0D7H, 0D7H, 0D7H, 0DFH, 0C0H, 0FFH, 0C1H, 0FEH, 0FEH, 0FEH, 0FEH, 0FFH, 0C0H
        BYTE    0DFH, 0D5H, 0DFH, 0DBH, 0DFH, 0D5H, 0DFH, 0C0H, 0FFH, 0EAH, 0FFH, 0F6H, 0FFH, 0EAH, 0FFH, 0C0H
        BYTE    0DFH, 0D4H, 0D9H, 0D3H, 0DAH, 0D5H, 0DFH, 0C0H, 0EFH, 0D5H, 0E7H, 0F5H, 0E8H, 0F5H, 0FFH, 0C0H
        BYTE    0DFH, 0D9H, 0D6H, 0D6H, 0D9H, 0D6H, 0DFH, 0C0H, 0FFH, 0E6H, 0D9H, 0D9H, 0E6H, 0D9H, 0FFH, 0C0H
        BYTE    0D8H, 0FCH, 0FCH, 0D8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0D8H, 0FCH, 0FCH, 0D8H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0D8H, 0FCH, 0FCH, 0D8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0D8H, 0FCH
        BYTE    0FCH, 0D8H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C6H, 0CFH, 0CFH, 0C6H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C6H, 0CFH, 0CFH, 0C6H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C6H, 0CFH, 0CFH, 0C6H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C6H, 0CFH, 0CFH, 0C6H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C1H, 0C3H, 0C3H, 0C1H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C1H, 0C3H, 0C3H, 0C1H, 0C0H, 0C0H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C1H, 0C3H, 0C3H, 0C1H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C1H, 0C3H, 0C3H, 0C1H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0E0H, 0F0H, 0F0H, 0E0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0E0H, 0F0H, 0F0H, 0E0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0E0H, 0F0H, 0F0H, 0E0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0E0H, 0F0H
        BYTE    0F0H, 0E0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 000H, 01FH, 0FFH, 0FFH, 0FFH, 0FFH, 01FH, 000H
        BYTE    000H, 03FH, 0FFH, 0FFH, 0FFH, 0FFH, 03FH, 000H, 000H, 03EH, 0FFH, 0FFH, 0FFH, 0FFH, 03EH, 000H
        BYTE    000H, 003H, 0C7H, 0C7H, 0C7H, 0C7H, 003H, 000H, 000H, 030H, 0F8H, 0F8H, 0F8H, 0F8H, 030H, 000H
        BYTE    0BFH, 02BH, 02BH, 02BH, 021H, 035H, 0BFH, 000H, 0FFH, 031H, 02FH, 033H, 03DH, 023H, 0FFH, 000H
        BYTE    07FH, 0FBH, 0FBH, 0E0H, 0FBH, 0FBH, 07FH, 000H, 000H, 000H, 01EH, 0FFH, 01EH, 000H, 000H, 000H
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

;=====================================================================
; PB.ASM - PINBALL for the COMX-35 (1802 machine code, A18 syntax)
; Original table, code, graphics and sound.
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
TMAP    EQU     09400H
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
NPX     EQU     0AA26H
NPY     EQU     0AA27H
CR      EQU     0AA28H
CC      EQU     0AA29H
NR      EQU     0AA2AH
NC      EQU     0AA2BH
TILE    EQU     0AA2CH
OLDCR   EQU     0AA2DH
OLDCC   EQU     0AA2EH
BR      EQU     0AA2FH
BC      EQU     0AA30H
BCH     EQU     0AA31H
STATE   EQU     0AA32H
CHG     EQU     0AA33H
POWER   EQU     0AA34H
LUP     EQU     0AA35H
RUP     EQU     0AA36H
KEY     EQU     0AA37H
SC      EQU     0AA38H
HI      EQU     0AA3EH
BALLN   EQU     0AA44H
MULT    EQU     0AA45H
LANES   EQU     0AA46H
TARGS   EQU     0AA47H
BONC    EQU     0AA48H
BFL     EQU     0AA49H
SLFL    EQU     0AA4DH
STUCK   EQU     0AA4FH
DIRTY   EQU     0AA50H
HITA    EQU     0AA51H
HITB    EQU     0AA52H
PLAYING EQU     0AA53H
TILTV   EQU     0AA54H
TILTED  EQU     0AA55H
NUDGEC  EQU     0AA56H
TSHOW   EQU     0AA57H
TDC     EQU     0AA58H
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
TADDR   GHI     RE
        SHL
        ADI     LOW TROW
        PLO     RA
        LDI     HIGH TROW
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RC
        LDN     RA
        STR     R2
        GLO     RE
        ADD
        PLO     RA
        GHI     RC
        ADCI    0
        PHI     RA
        SEP     R5
TILEAT  GHI     RE
        SMI     24
        LBDF    TAW
        GLO     RE
        SMI     28
        LBDF    TAW
        SEP     R4
        WORD    TADDR
        LDN     RA
        SEP     R5
TAW     LDI     1
        SEP     R5
SOLID   LBZ     SOX
        SHL
        LBDF    SOZ
        SHR
        ANI     0F0H
        XRI     10H
        LBZ     SOX
        LDI     1
SOX     SEP     R5
SOZ     LDI     0
        SEP     R5
TCHAR
        SEP     R4
        WORD    TILEAT
        PLO     R8
        LBZ     TCSP
        ANI     80H
        LBZ     TCH1
        GLO     R8
        ANI     1FH
        PLO     R9
        GLO     R9
        ADI     LOW DECOCH
        PLO     RA
        LDI     HIGH DECOCH
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
TCH1    GLO     R8
        ANI     0F0H
        LBNZ    TC5
        GLO     R8
        SMI     7
        LBZ     TCFL
        SMI     1
        LBZ     TCFR
        GLO     R8
        GLO     R8
        ADI     LOW TCT
        PLO     RA
        LDI     HIGH TCT
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        GLO     R8
        XRI     5
        LBNZ    TC1
        LDI     HIGH (SLFL)
        PHI     RA
        LDI     LOW (SLFL)
        PLO     RA
        LDN     RA
        LBZ     TC1
        LDI     226
        SEP     R5
TC1     GLO     R8
        XRI     6
        LBNZ    TC2
        LDI     HIGH (SLFL+1)
        PHI     RA
        LDI     LOW (SLFL+1)
        PLO     RA
        LDN     RA
        LBZ     TC2
        LDI     227
        SEP     R5
TC2     GLO     R9
        SMI     0F0H
        LBDF    TCROW
        GLO     R9
        SEP     R5
TCROW   SHL
        SHL
        SHL
        STR     R2
        SHL
        ADD
        STR     R2
        GHI     RE
        ADD
        PLO     R9
        GLO     R9
        ADI     LOW ROWCH
        PLO     RA
        LDI     HIGH ROWCH
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
TCSP    LDI     20H
        SEP     R5
TCFL    GLO     RE
        SMI     9
        PLO     R9
        LDI     HIGH (LUP)
        PHI     RA
        LDI     LOW (LUP)
        PLO     RA
        LDN     RA
        LBZ     TCF1
        GLO     R9
        ADI     3
        PLO     R9
        LBR     TCF1
TCFR    GLO     RE
        SMI     14
        ADI     6
        PLO     R9
        LDI     HIGH (RUP)
        PHI     RA
        LDI     LOW (RUP)
        PLO     RA
        LDN     RA
        LBZ     TCF1
        GLO     R9
        ADI     3
        PLO     R9
TCF1
        GLO     R9
        ADI     LOW FLCH
        PLO     RA
        LDI     HIGH FLCH
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
TC5     XRI     10H
        LBNZ    TC6
        GLO     RE
        XRI     8
        LBZ     TCL
        GLO     RE
        XRI     12
        LBZ     TCL
        GLO     RE
        XRI     16
        LBNZ    TCSP
TCL     GLO     R8
        ANI     3
        PLO     R9
        GLO     R9
        ADI     LOW BITS
        PLO     RA
        LDI     HIGH BITS
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (LANES)
        PHI     RA
        LDI     LOW (LANES)
        PLO     RA
        LDN     RA
        AND
        LBZ     TCL0
        LDI     231
        SEP     R5
TCL0    LDI     102
        SEP     R5
TC6     XRI     30H
        LBNZ    TC7
        LDI     232
        SEP     R5
TC7     GLO     R8
        ANI     3
        PLO     R9
        GLO     R9
        ADI     LOW BFL
        PLO     RA
        LDI     HIGH BFL
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     TC8
        LDI     229
        SEP     R5
TC8     LDI     228
        SEP     R5
TDRAW
        SEP     R4
        WORD    TCHAR
        PLO     RF
        LDI     1
        PHI     R7
        GLO     RF
        SEP     R1
        SEP     R5
DRAWTAB
        LDI     HIGH (0)
        PHI     RE
        LDI     LOW (0)
        PLO     RE
DT1
        SEP     R4
        WORD    TDRAW
        INC     RE
        GLO     RE
        XRI     28
        LBNZ    DT1
        PLO     RE
        GHI     RE
        ADI     1
        PHI     RE
        XRI     24
        LBNZ    DT1
        SEP     R5
DRAWFL
        LDI     HIGH (5385)
        PHI     RE
        LDI     LOW (5385)
        PLO     RE
DF1
        SEP     R4
        WORD    TDRAW
        INC     RE
        GLO     RE
        XRI     17
        LBNZ    DF1
        SEP     R5
RESETTAB
        LDI     HIGH (TMAP0)
        PHI     RC
        LDI     LOW (TMAP0)
        PLO     RC
        LDI     HIGH (TMAP)
        PHI     RD
        LDI     LOW (TMAP)
        PLO     RD
        LDI     HIGH (672)
        PHI     RE
        LDI     LOW (672)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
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
DAMP4
        GHI     RD
        SHL
        GHI     RD
        SHRC
        PHI     R8
        GLO     RD
        SHRC
        PLO     R8
        GHI     R8
        SHL
        GHI     R8
        SHRC
        PHI     R8
        GLO     R8
        SHRC
        PLO     R8
        GLO     R8
        STR     R2
        GLO     RD
        SM
        PLO     RD
        GHI     R8
        STR     R2
        GHI     RD
        SMB
        PHI     RD
        SEP     R5
DAMP8
        GHI     RD
        SHL
        GHI     RD
        SHRC
        PHI     R8
        GLO     RD
        SHRC
        PLO     R8
        GHI     R8
        SHL
        GHI     R8
        SHRC
        PHI     R8
        GLO     R8
        SHRC
        PLO     R8
        GHI     R8
        SHL
        GHI     R8
        SHRC
        PHI     R8
        GLO     R8
        SHRC
        PLO     R8
        GLO     R8
        STR     R2
        GLO     RD
        SM
        PLO     RD
        GHI     R8
        STR     R2
        GHI     RD
        SMB
        PHI     RD
        SEP     R5
CLAMP   GHI     RD
        ANI     80H
        LBNZ    CLN
        GHI     RD
        LBNZ    CLP
        GLO     RD
        SMI     80
        LBNF    CLX
CLP
        LDI     HIGH (80)
        PHI     RD
        LDI     LOW (80)
        PLO     RD
        SEP     R5
CLN     GHI     RD
        XRI     0FFH
        LBNZ    CLM
        GLO     RD
        SMI     176
        LBDF    CLX
CLM
        LDI     HIGH (65456)
        PHI     RD
        LDI     LOW (65456)
        PLO     RD
CLX     SEP     R5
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
PHYS
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        ADI     1
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        SEP     R4
        WORD    CLAMP
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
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
        WORD    CLAMP
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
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
        PLO     R9
        GLO     R9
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
        LDI     HIGH (X)
        PHI     RA
        LDI     LOW (X)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        GHI     RD
        STR     R2
        GHI     R8
        ADC
        PHI     R8
        LDI     HIGH (NX)
        PHI     RA
        LDI     LOW (NX)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        GHI     R8
        PHI     RD
        GLO     R8
        PLO     RD
        SEP     R4
        WORD    PIX
        PLO     R7
        LDI     HIGH (NPX)
        PHI     RA
        LDI     LOW (NPX)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        GHI     RD
        STR     R2
        GHI     R8
        ADC
        PHI     R8
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        GHI     R8
        ANI     80H
        LBZ     PH0
        LDI     HIGH (NY)
        PHI     RA
        LDI     LOW (NY)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDI     144
        STR     RA
        LDI     9
        LBR     PH0A
PH0
        GHI     R8
        PHI     RD
        GLO     R8
        PLO     RD
        SEP     R4
        WORD    PIX
PH0A
        PLO     R7
        LDI     HIGH (NPY)
        PHI     RA
        LDI     LOW (NPY)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     184
        LBNF    PH1
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R5
PH1
        LDI     HIGH (NPX)
        PHI     RA
        LDI     LOW (NPX)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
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
        LDI     HIGH (NPY)
        PHI     RA
        LDI     LOW (NPY)
        PLO     RA
        LDN     RA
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
        WORD    TILEAT
        PLO     R7
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        GLO     R7
        STR     RA
        LBZ     MOVE
        ANI     80H
        LBNZ    MOVE
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        LDN     RA
        ANI     0F0H
        XRI     10H
        LBZ     MOVE
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        LDN     RA
        ANI     0F0H
        XRI     30H
        LBZ     BUMPER
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     SLASH
        XRI     1
        LBZ     BSLASH
        XRI     6
        LBZ     SLINGL
        XRI     3
        LBZ     SLINGR
        XRI     1
        LBZ     FLIPL
        XRI     15
        LBZ     FLIPR
        LBR     WALLB
MOVE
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
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        LDN     RA
        ANI     0F0H
        XRI     10H
        LBNZ    MVX
        SEP     R4
        WORD    LANEHIT
MVX     SEP     R5
WALLB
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
        WORD    TILEAT
        SEP     R4
        WORD    SOLID
        PLO     R7
        LDI     HIGH (HITA)
        PHI     RA
        LDI     LOW (HITA)
        PLO     RA
        GLO     R7
        STR     RA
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
        WORD    TILEAT
        SEP     R4
        WORD    SOLID
        PLO     R7
        LDI     HIGH (HITB)
        PHI     RA
        LDI     LOW (HITB)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (HITA)
        PHI     RA
        LDI     LOW (HITA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (HITB)
        PHI     RA
        LDI     LOW (HITB)
        PLO     RA
        LDN     RA
        OR
        LBNZ    WB1
        LDI     HIGH (HITA)
        PHI     RA
        LDI     LOW (HITA)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (HITB)
        PHI     RA
        LDI     LOW (HITB)
        PLO     RA
        LDI     1
        STR     RA
WB1
        LDI     HIGH (HITA)
        PHI     RA
        LDI     LOW (HITA)
        PLO     RA
        LDN     RA
        LBZ     WB2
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
        SEP     R4
        WORD    DAMP4
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
WB2
        LDI     HIGH (HITB)
        PHI     RA
        LDI     LOW (HITB)
        PLO     RA
        LDN     RA
        LBZ     WB3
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
        SEP     R4
        WORD    DAMP4
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
WB3
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        LDN     RA
        ANI     0F0H
        XRI     20H
        LBNZ    WBX
        SEP     R4
        WORD    TARGHIT
WBX
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (6001H)
        PHI     RC
        LDI     LOW (6001H)
        PLO     RC
        LDI     1
        SEP     R4
        WORD    SOUND
        SEP     R5
SLASH
        SEP     R4
        WORD    SWAPV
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
        SEP     R5
BSLASH
        SEP     R4
        WORD    SWAPV
        SEP     R5
SWAPV
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    DAMP8
        GHI     RD
        PHI     RB
        GLO     RD
        PLO     RB
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        SEP     R4
        WORD    DAMP8
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        SEP     R5
SLINGL
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    WALLB
        SEP     R4
        WORD    SWAPV
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        ADI     28
        PLO     RD
        GHI     RD
        ADCI    0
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
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        ADI     228
        PLO     RD
        GHI     RD
        ADCI    255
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
        LDI     HIGH (SLFL)
        PHI     RA
        LDI     LOW (SLFL)
        PLO     RA
        LDI     8
        STR     RA
        LDI     HIGH (4102)
        PHI     RE
        LDI     LOW (4102)
        PLO     RE
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (4359)
        PHI     RE
        LDI     LOW (4359)
        PLO     RE
        SEP     R4
        WORD    TDRAW
        LBR     SLX
SLINGR
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    WALLB
        SEP     R4
        WORD    SWAPV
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
        GLO     RD
        ADI     228
        PLO     RD
        GHI     RD
        ADCI    255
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
        GLO     RD
        ADI     228
        PLO     RD
        GHI     RD
        ADCI    255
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
        LDI     HIGH (SLFL+1)
        PHI     RA
        LDI     LOW (SLFL+1)
        PLO     RA
        LDI     8
        STR     RA
        LDI     HIGH (4115)
        PHI     RE
        LDI     LOW (4115)
        PLO     RE
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (4370)
        PHI     RE
        LDI     LOW (4370)
        PLO     RE
        SEP     R4
        WORD    TDRAW
SLX
        LDI     1
        PLO     R8
        LDI     4
        SEP     R4
        WORD    ADDS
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
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R5
BUMPER
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    WALLB
        LDI     HIGH (NPX)
        PHI     RA
        LDI     LOW (NPX)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW MOD6
        PLO     RA
        LDI     HIGH MOD6
        ADCI    0
        PHI     RA
        LDN     RA
        SMI     3
        LBDF    BU1
        LDI     HIGH (65492)
        PHI     RD
        LDI     LOW (65492)
        PLO     RD
        LBR     BU2
BU1
        LDI     HIGH (44)
        PHI     RD
        LDI     LOW (44)
        PLO     RD
BU2
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (NPY)
        PHI     RA
        LDI     LOW (NPY)
        PLO     RA
        LDN     RA
        ANI     7
        SMI     4
        LBDF    BU3
        LDI     HIGH (65492)
        PHI     RD
        LDI     LOW (65492)
        PLO     RD
        LBR     BU4
BU3
        LDI     HIGH (44)
        PHI     RD
        LDI     LOW (44)
        PLO     RD
BU4
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        LDN     RA
        ANI     3
        PLO     R9
        GLO     R9
        ADI     LOW BFL
        PLO     RA
        LDI     HIGH BFL
        ADCI    0
        PHI     RA
        LDI     8
        STR     RA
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
        WORD    TDRAW
        LDI     1
        PLO     R8
        LDI     3
        SEP     R4
        WORD    ADDS
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (0C06H)
        PHI     RC
        LDI     LOW (0C06H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        SEP     R5
FLIPL
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        SMI     9
        PLO     R9
        LDI     HIGH (LUP)
        PHI     RA
        LDI     LOW (LUP)
        PLO     RA
        LDN     RA
        LBZ     FLROLL
        GLO     R9
        ADI     LOW KVT
        PLO     RA
        LDI     HIGH KVT
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RD
        LDI     0
        PHI     RD
        LBR     FLKICK
FLIPR
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        SDI     16
        PLO     R9
        LDI     HIGH (RUP)
        PHI     RA
        LDI     LOW (RUP)
        PLO     RA
        LDN     RA
        LBZ     FRROLL
        GLO     R9
        ADI     LOW KVT
        PLO     RA
        LDI     HIGH KVT
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RD
        LDI     0
        PHI     RD
        GLO     RD
        SDI     0
        PLO     RD
        GHI     RD
        SDBI    0
        PHI     RD
FLKICK
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDI     255
        STR     RA
        INC     RA
        LDI     180
        STR     RA
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDI     10
        STR     RA
        INC     RA
        LDI     96
        STR     RA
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
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (3003H)
        PHI     RC
        LDI     LOW (3003H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R5
FLROLL
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDI     10
        STR     RA
        LBR     FLR1
FRROLL
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDI     255
        STR     RA
        INC     RA
        LDI     246
        STR     RA
FLR1
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDI     12
        STR     RA
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDI     10
        STR     RA
        INC     RA
        LDI     112
        STR     RA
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
        SEP     R5
LANEHIT
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    LHX
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        LDN     RA
        ANI     3
        PLO     R9
        GLO     R9
        ADI     LOW BITS
        PLO     RA
        LDI     HIGH BITS
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (LANES)
        PHI     RA
        LDI     LOW (LANES)
        PLO     RA
        LDN     RA
        AND
        LBNZ    LHX
        LDN     RA
        OR
        STR     RA
        LDI     HIGH (BONC)
        PHI     RA
        LDI     LOW (BONC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     5
        PLO     R8
        LDI     4
        SEP     R4
        WORD    ADDS
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0A04H)
        PHI     RC
        LDI     LOW (0A04H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        SEP     R4
        WORD    DRAWLN
        LDI     HIGH (LANES)
        PHI     RA
        LDI     LOW (LANES)
        PLO     RA
        LDN     RA
        XRI     7
        LBNZ    LHX
        LDI     HIGH (LANES)
        PHI     RA
        LDI     LOW (LANES)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MULT)
        PHI     RA
        LDI     LOW (MULT)
        PLO     RA
        LDN     RA
        XRI     5
        LBZ     LH1
        LDI     HIGH (MULT)
        PHI     RA
        LDI     LOW (MULT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
LH1
        SEP     R4
        WORD    SHOWMUL
        SEP     R4
        WORD    DRAWLN
        LDI     5
        PLO     R8
        LDI     3
        SEP     R4
        WORD    ADDS
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0C04H)
        PHI     RC
        LDI     LOW (0C04H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     4
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0A04H)
        PHI     RC
        LDI     LOW (0A04H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     4
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0804H)
        PHI     RC
        LDI     LOW (0804H)
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
        LDI     8
        SEP     R4
        WORD    WAITF
LHX     SEP     R5
DRAWLN
        LDI     HIGH (776)
        PHI     RE
        LDI     LOW (776)
        PLO     RE
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (780)
        PHI     RE
        LDI     LOW (780)
        PLO     RE
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (784)
        PHI     RE
        LDI     LOW (784)
        PLO     RE
        SEP     R4
        WORD    TDRAW
        SEP     R5
TARGHIT
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    THX
        LDI     HIGH (TILE)
        PHI     RA
        LDI     LOW (TILE)
        PLO     RA
        LDN     RA
        ANI     3
        PLO     R9
        GLO     R9
        ADI     LOW BITS
        PLO     RA
        LDI     HIGH BITS
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TARGS)
        PHI     RA
        LDI     LOW (TARGS)
        PLO     RA
        LDN     RA
        OR
        STR     RA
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
        WORD    TADDR
        LDI     0
        STR     RA
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (BONC)
        PHI     RA
        LDI     LOW (BONC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     2
        PLO     R8
        LDI     3
        SEP     R4
        WORD    ADDS
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0806H)
        PHI     RC
        LDI     LOW (0806H)
        PLO     RC
        LDI     5
        SEP     R4
        WORD    SOUND
        LDI     HIGH (TARGS)
        PHI     RA
        LDI     LOW (TARGS)
        PLO     RA
        LDN     RA
        XRI     0FH
        LBNZ    THX
        LDI     HIGH (TARGS)
        PHI     RA
        LDI     LOW (TARGS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     1
        PLO     R8
        LDI     2
        SEP     R4
        WORD    ADDS
        LDI     HIGH (3331)
        PHI     RE
        LDI     LOW (3331)
        PLO     RE
        SEP     R4
        WORD    TADDR
        LDI     32
        STR     RA
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (3332)
        PHI     RE
        LDI     LOW (3332)
        PLO     RE
        SEP     R4
        WORD    TADDR
        LDI     33
        STR     RA
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (3333)
        PHI     RE
        LDI     LOW (3333)
        PLO     RE
        SEP     R4
        WORD    TADDR
        LDI     34
        STR     RA
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (3334)
        PHI     RE
        LDI     LOW (3334)
        PLO     RE
        SEP     R4
        WORD    TADDR
        LDI     35
        STR     RA
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1004H)
        PHI     RC
        LDI     LOW (1004H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     4
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0C04H)
        PHI     RC
        LDI     LOW (0C04H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     4
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0804H)
        PHI     RC
        LDI     LOW (0804H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     10
        SEP     R4
        WORD    WAITF
THX     SEP     R5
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
        LDI     HIGH (BALLN)
        PHI     RA
        LDI     LOW (BALLN)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (MULT)
        PHI     RA
        LDI     LOW (MULT)
        PLO     RA
        LDI     1
        STR     RA
        LBR     TITLE
PR6     LDI     6
        PLO     R8
P61     LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    P61
        SEP     R5
SHOWSC
        LDI     HIGH (SC)
        PHI     RB
        LDI     LOW (SC)
        PLO     RB
        LDI     HIGH (1054)
        PHI     RE
        LDI     LOW (1054)
        PLO     RE
        SEP     R4
        WORD    PR6
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SHOWBON
        SEP     R5
SHOWHI
        LDI     HIGH (HI)
        PHI     RB
        LDI     LOW (HI)
        PLO     RB
        LDI     HIGH (3614)
        PHI     RE
        LDI     LOW (3614)
        PLO     RE
        SEP     R4
        WORD    PR6
        SEP     R5
SHOWBAL
        LDI     HIGH (1571)
        PHI     RE
        LDI     LOW (1571)
        PLO     RE
        LDI     HIGH (BALLN)
        PHI     RA
        LDI     LOW (BALLN)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R1
        SEP     R5
SHOWMUL
        LDI     HIGH (2852)
        PHI     RE
        LDI     LOW (2852)
        PLO     RE
        LDI     HIGH (MULT)
        PHI     RA
        LDI     LOW (MULT)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R1
        SEP     R5
SHOWBON
        LDI     HIGH (BONC)
        PHI     RA
        LDI     LOW (BONC)
        PLO     RA
        LDN     RA
        SEP     R4
        WORD    TWODIG
        LDI     HIGH (2334)
        PHI     RE
        LDI     LOW (2334)
        PLO     RE
        GHI     R8
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     R8
        ADI     0B0H
        SEP     R1
        INC     RE
        LDI     0B0H
        SEP     R1
        INC     RE
        LDI     0B0H
        SEP     R1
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
SHOWPOW
        LDI     HIGH (4382)
        PHI     RE
        LDI     LOW (4382)
        PLO     RE
        LDI     HIGH (POWER)
        PHI     RA
        LDI     LOW (POWER)
        PLO     RA
        LDN     RA
        SHR
        SHR
        PLO     R8
        LDI     8
        PHI     R8
SP1     GLO     R8
        LBZ     SP2
        DEC     R8
        LDI     254
        LBR     SP3
SP2     LDI     8
SP3     SEP     R1
        INC     RE
        GHI     R8
        SMI     1
        PHI     R8
        LBNZ    SP1
        SEP     R5
SCREEN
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
        SEP     R4
        WORD    DRAWTAB
        SEP     R4
        WORD    DRAWLN
        LDI     HIGH (5914)
        PHI     RE
        LDI     LOW (5914)
        PLO     RE
        LDI     1
        PHI     R7
        LDI     252
        SEP     R1
        LDI     HIGH (28)
        PHI     RE
        LDI     LOW (28)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (284)
        PHI     RE
        LDI     LOW (284)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (540)
        PHI     RE
        LDI     LOW (540)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (796)
        PHI     RE
        LDI     LOW (796)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1052)
        PHI     RE
        LDI     LOW (1052)
        PLO     RE
        LDI     3
        SEP     R1
        LDI     HIGH (1308)
        PHI     RE
        LDI     LOW (1308)
        PLO     RE
        LDI     3
        SEP     R1
        LDI     HIGH (1564)
        PHI     RE
        LDI     LOW (1564)
        PLO     RE
        LDI     3
        SEP     R1
        LDI     HIGH (1820)
        PHI     RE
        LDI     LOW (1820)
        PLO     RE
        LDI     3
        SEP     R1
        LDI     HIGH (2076)
        PHI     RE
        LDI     LOW (2076)
        PLO     RE
        LDI     5
        SEP     R1
        LDI     HIGH (2332)
        PHI     RE
        LDI     LOW (2332)
        PLO     RE
        LDI     5
        SEP     R1
        LDI     HIGH (2588)
        PHI     RE
        LDI     LOW (2588)
        PLO     RE
        LDI     5
        SEP     R1
        LDI     HIGH (2844)
        PHI     RE
        LDI     LOW (2844)
        PLO     RE
        LDI     5
        SEP     R1
        LDI     HIGH (3100)
        PHI     RE
        LDI     LOW (3100)
        PLO     RE
        LDI     7
        SEP     R1
        LDI     HIGH (3356)
        PHI     RE
        LDI     LOW (3356)
        PLO     RE
        LDI     7
        SEP     R1
        LDI     HIGH (3612)
        PHI     RE
        LDI     LOW (3612)
        PLO     RE
        LDI     7
        SEP     R1
        LDI     HIGH (3868)
        PHI     RE
        LDI     LOW (3868)
        PLO     RE
        LDI     7
        SEP     R1
        LDI     HIGH (4124)
        PHI     RE
        LDI     LOW (4124)
        PLO     RE
        LDI     9
        SEP     R1
        LDI     HIGH (4380)
        PHI     RE
        LDI     LOW (4380)
        PLO     RE
        LDI     9
        SEP     R1
        LDI     HIGH (4636)
        PHI     RE
        LDI     LOW (4636)
        PLO     RE
        LDI     9
        SEP     R1
        LDI     HIGH (4892)
        PHI     RE
        LDI     LOW (4892)
        PLO     RE
        LDI     9
        SEP     R1
        LDI     HIGH (5148)
        PHI     RE
        LDI     LOW (5148)
        PLO     RE
        LDI     11
        SEP     R1
        LDI     HIGH (5404)
        PHI     RE
        LDI     LOW (5404)
        PLO     RE
        LDI     11
        SEP     R1
        LDI     HIGH (5660)
        PHI     RE
        LDI     LOW (5660)
        PLO     RE
        LDI     11
        SEP     R1
        LDI     HIGH (5916)
        PHI     RE
        LDI     LOW (5916)
        PLO     RE
        LDI     11
        SEP     R1
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (286)
        PHI     RE
        LDI     LOW (286)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (541)
        PHI     RE
        LDI     LOW (541)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (797)
        PHI     RE
        LDI     LOW (797)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (1565)
        PHI     RE
        LDI     LOW (1565)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (2077)
        PHI     RE
        LDI     LOW (2077)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (2845)
        PHI     RE
        LDI     LOW (2845)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (3357)
        PHI     RE
        LDI     LOW (3357)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (4125)
        PHI     RE
        LDI     LOW (4125)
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
        WORD    SHOWBAL
        SEP     R4
        WORD    SHOWMUL
        SEP     R4
        WORD    SHOWBON
        SEP     R4
        WORD    SHOWPOW
        SEP     R5
TITLE   LDI     HIGH STACK
        PHI     R2
        LDI     LOW STACK
        PLO     R2
        LDI     HIGH (LUP)
        PHI     RA
        LDI     LOW (LUP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (RUP)
        PHI     RA
        LDI     LOW (RUP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PLAYING)
        PHI     RA
        LDI     LOW (PLAYING)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    RESETTAB
        SEP     R4
        WORD    SCREEN
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (4893)
        PHI     RE
        LDI     LOW (4893)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (5149)
        PHI     RE
        LDI     LOW (5149)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (5405)
        PHI     RE
        LDI     LOW (5405)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (5661)
        PHI     RE
        LDI     LOW (5661)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (5917)
        PHI     RE
        LDI     LOW (5917)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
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
        XRI     32
        LBZ     NEWGAME
        GLO     R9
        XRI     95
        LBZ     NEWGAME
        GLO     R9
        XRI     128
        LBZ     NEWGAME
        GLO     R9
        XRI     77
        LBZ     TT2
        LBR     TT1
TT2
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
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (5661)
        PHI     RE
        LDI     LOW (5661)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
SS1
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (5661)
        PHI     RE
        LDI     LOW (5661)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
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
        LDI     HIGH (BALLN)
        PHI     RA
        LDI     LOW (BALLN)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LANES)
        PHI     RA
        LDI     LOW (LANES)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TARGS)
        PHI     RA
        LDI     LOW (TARGS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PLAYING)
        PHI     RA
        LDI     LOW (PLAYING)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    RESETTAB
        SEP     R4
        WORD    SCREEN
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (4893)
        PHI     RE
        LDI     LOW (4893)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (5149)
        PHI     RE
        LDI     LOW (5149)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (5405)
        PHI     RE
        LDI     LOW (5405)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (5661)
        PHI     RE
        LDI     LOW (5661)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (5917)
        PHI     RE
        LDI     LOW (5917)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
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
NEWBALL
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TILTV)
        PHI     RA
        LDI     LOW (TILTV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (NUDGEC)
        PHI     RA
        LDI     LOW (NUDGEC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TSHOW)
        PHI     RA
        LDI     LOW (TSHOW)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (BONC)
        PHI     RA
        LDI     LOW (BONC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MULT)
        PHI     RA
        LDI     LOW (MULT)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    SHOWBON
        SEP     R4
        WORD    SHOWMUL
        SEP     R4
        WORD    SHOWBAL
REST
        LDI     HIGH (X)
        PHI     RA
        LDI     LOW (X)
        PLO     RA
        LDI     9
        STR     RA
        INC     RA
        LDI     240
        STR     RA
        LDI     HIGH (Y)
        PHI     RA
        LDI     LOW (Y)
        PLO     RA
        LDI     11
        STR     RA
        INC     RA
        LDI     64
        STR     RA
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDI     0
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
        LDI     HIGH (CHG)
        PHI     RA
        LDI     LOW (CHG)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (POWER)
        PHI     RA
        LDI     LOW (POWER)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (STUCK)
        PHI     RA
        LDI     LOW (STUCK)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SHOWPOW
        SEP     R4
        WORD    DRAWBALL
LOOP
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        PLO     R9
        LBZ     LP2
        GLO     R9
        XRI     129
        LBZ     TITLE
        GLO     R9
        XRI     32
        LBZ     LPSP
        GLO     R9
        XRI     95
        LBZ     LPSP
        GLO     R9
        XRI     77
        LBZ     LPM
        GLO     R9
        XRI     130
        LBZ     LPNUD
        LBR     LP2
LPM
        SEP     R4
        WORD    TOGSND
        SEP     R4
        WORD    SHOWSND
        LBR     LP2
LPNUD
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        XRI     1
        LBNZ    LP2
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    LP2
        LDI     HIGH (NUDGEC)
        PHI     RA
        LDI     LOW (NUDGEC)
        PLO     RA
        LDN     RA
        LBNZ    LP2
        LDI     HIGH (NUDGEC)
        PHI     RA
        LDI     LOW (NUDGEC)
        PLO     RA
        LDI     20
        STR     RA
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        ADI     234
        PLO     RD
        GHI     RD
        ADCI    255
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
        LBZ     NU1
        GLO     RD
        ADI     12
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        LBR     NU2
NU1
        GLO     RD
        ADI     244
        PLO     RD
        GHI     RD
        ADCI    255
        PHI     RD
NU2
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    NOISE
        LDI     HIGH (TILTV)
        PHI     RA
        LDI     LOW (TILTV)
        PLO     RA
        LDN     RA
        ADI     45
        LBNF    NU3
        LDI     0FFH
NU3     STR     RA
        SMI     100
        LBNF    LP2
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (LUP)
        PHI     RA
        LDI     LOW (LUP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (RUP)
        PHI     RA
        LDI     LOW (RUP)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    DRAWFL
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (7F06H)
        PHI     RC
        LDI     LOW (7F06H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
        LBR     LP2
LPSP
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    LP2
        LDI     HIGH (CHG)
        PHI     RA
        LDI     LOW (CHG)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (POWER)
        PHI     RA
        LDI     LOW (POWER)
        PLO     RA
        LDI     0
        STR     RA
LP2
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    LP4
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_LEFT
        LBNZ    LP3
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDI     1
        STR     RA
LP3
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        XRI     K_RIGHT
        LBNZ    LP4
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDI     1
        STR     RA
LP4
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (LUP)
        PHI     RA
        LDI     LOW (LUP)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    LP4A
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (RUP)
        PHI     RA
        LDI     LOW (RUP)
        PLO     RA
        LDN     RA
        XOR
        LBZ     LP5
LP4A
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LUP)
        PHI     RA
        LDI     LOW (LUP)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (RUP)
        PHI     RA
        LDI     LOW (RUP)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    DRAWFL
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        OR
        LBZ     LP5
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (5002H)
        PHI     RC
        LDI     LOW (5002H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    SOUND
LP5
        SEP     R4
        WORD    TIMERS
        SEP     R4
        WORD    TILTUPD
        LDI     HIGH (DIRTY)
        PHI     RA
        LDI     LOW (DIRTY)
        PLO     RA
        LDN     RA
        LBZ     LP6
        SEP     R4
        WORD    SHOWSC
LP6
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBZ     PLUNGE
        XRI     2
        LBZ     DRAIN
        SEP     R4
        WORD    PHYS
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        XRI     2
        LBZ     DRAIN
        LDI     HIGH (NC)
        PHI     RA
        LDI     LOW (NC)
        PLO     RA
        LDN     RA
        XRI     26
        LBNZ    LP7
        LDI     HIGH (NR)
        PHI     RA
        LDI     LOW (NR)
        PLO     RA
        LDN     RA
        XRI     22
        LBNZ    LP7
        SEP     R4
        WORD    ERASEB
        LBR     REST
LP7
        SEP     R4
        WORD    STUCKCHK
        SEP     R4
        WORD    DRAWBALL
        LBR     LOOP
PLUNGE
        LDI     HIGH (CHG)
        PHI     RA
        LDI     LOW (CHG)
        PLO     RA
        LDN     RA
        LBZ     LOOP
        B2      PL1
        LDI     HIGH (CHG)
        PHI     RA
        LDI     LOW (CHG)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (POWER)
        PHI     RA
        LDI     LOW (POWER)
        PLO     RA
        LDN     RA
        ADI     48
        SDI     0
        PLO     RD
        LDI     0FFH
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
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (2004H)
        PHI     RC
        LDI     LOW (2004H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     HIGH (POWER)
        PHI     RA
        LDI     LOW (POWER)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SHOWPOW
        LBR     LOOP
PL1
        LDI     HIGH (POWER)
        PHI     RA
        LDI     LOW (POWER)
        PLO     RA
        LDN     RA
        XRI     32
        LBZ     LOOP
        LDI     HIGH (POWER)
        PHI     RA
        LDI     LOW (POWER)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    SHOWPOW
        LBR     LOOP
DRAIN
        SEP     R4
        WORD    ERASEB
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (3006H)
        PHI     RC
        LDI     LOW (3006H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    SOUND
        LDI     40
        SEP     R4
        WORD    WAITF
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    DR3B
        LDI     HIGH (MULT)
        PHI     RA
        LDI     LOW (MULT)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        GLO     R7
        STR     RA
DR1
        LDI     HIGH (BONC)
        PHI     RA
        LDI     LOW (BONC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        GLO     R7
        STR     RA
DR2
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        LBZ     DR3
        LDI     1
        PLO     R8
        LDI     3
        SEP     R4
        WORD    ADDS
        SEP     R4
        WORD    SHOWSC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (0802H)
        PHI     RC
        LDI     LOW (0802H)
        PLO     RC
        LDI     1
        SEP     R4
        WORD    SOUND
        LDI     3
        SEP     R4
        WORD    WAITF
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     DR2
DR3
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    DR1
DR3B    LDI     30
        SEP     R4
        WORD    WAITF
        LDI     HIGH (BALLN)
        PHI     RA
        LDI     LOW (BALLN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    NEWBALL
        SEP     R4
        WORD    HISCORE
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (4893)
        PHI     RE
        LDI     LOW (4893)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX22)
        PHI     RB
        LDI     LOW (TX22)
        PLO     RB
        LDI     HIGH (5149)
        PHI     RE
        LDI     LOW (5149)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX23)
        PHI     RB
        LDI     LOW (TX23)
        PLO     RB
        LDI     HIGH (5405)
        PHI     RE
        LDI     LOW (5405)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (5661)
        PHI     RE
        LDI     LOW (5661)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (PLAYING)
        PHI     RA
        LDI     LOW (PLAYING)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1806H)
        PHI     RC
        LDI     LOW (1806H)
        PLO     RC
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     12
        SEP     R4
        WORD    WAITF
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
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     12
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
        LDI     24
        SEP     R4
        WORD    SOUND
        LDI     26
        SEP     R4
        WORD    WAITF
GO1
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        LBZ     GO1
        PLO     R9
        GLO     R9
        XRI     129
        LBZ     EXIT
        GLO     R9
        XRI     32
        LBZ     NEWGAME
        GLO     R9
        XRI     95
        LBZ     NEWGAME
        GLO     R9
        XRI     128
        LBZ     NEWGAME
        GLO     R9
        XRI     77
        LBZ     GO2
        LBR     GO1
GO2
        SEP     R4
        WORD    TOGSND
        SEP     R4
        WORD    SHOWSND
        LBR     GO1
HISCORE
        LDI     HIGH (SC)
        PHI     RB
        LDI     LOW (SC)
        PLO     RB
        LDI     HIGH (HI)
        PHI     RC
        LDI     LOW (HI)
        PLO     RC
        LDI     6
        PLO     R8
HS1     LDA     RC
        STR     R2
        LDA     RB
        SM
        LBNF    HSX
        LBNZ    HS2
        DEC     R8
        GLO     R8
        LBNZ    HS1
        SEP     R5
HS2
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
HSX     SEP     R5
TIMERS
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDI     0
        STR     RA
TI1
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW BFL
        PLO     RA
        LDI     HIGH BFL
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     TI2
        SMI     1
        STR     RA
        LBNZ    TI2
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW BUMPRC
        PLO     RA
        LDI     HIGH BUMPRC
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RE
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    TDRAW
TI2
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     4
        LBNZ    TI1
        LDI     HIGH (SLFL)
        PHI     RA
        LDI     LOW (SLFL)
        PLO     RA
        LDN     RA
        LBZ     TI3
        SMI     1
        STR     RA
        LBNZ    TI3
        LDI     HIGH (4102)
        PHI     RE
        LDI     LOW (4102)
        PLO     RE
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (4359)
        PHI     RE
        LDI     LOW (4359)
        PLO     RE
        SEP     R4
        WORD    TDRAW
TI3
        LDI     HIGH (SLFL+1)
        PHI     RA
        LDI     LOW (SLFL+1)
        PLO     RA
        LDN     RA
        LBZ     TI4
        SMI     1
        STR     RA
        LBNZ    TI4
        LDI     HIGH (4115)
        PHI     RE
        LDI     LOW (4115)
        PLO     RE
        SEP     R4
        WORD    TDRAW
        LDI     HIGH (4370)
        PHI     RE
        LDI     LOW (4370)
        PLO     RE
        SEP     R4
        WORD    TDRAW
TI4     SEP     R5
STUCKCHK
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (OLDCR)
        PHI     RA
        LDI     LOW (OLDCR)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    SK1
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (OLDCC)
        PHI     RA
        LDI     LOW (OLDCC)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    SK1
        LDI     HIGH (STUCK)
        PHI     RA
        LDI     LOW (STUCK)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     180
        LBNF    SKX
        LDI     HIGH (STUCK)
        PHI     RA
        LDI     LOW (STUCK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (VY)
        PHI     RA
        LDI     LOW (VY)
        PLO     RA
        LDI     255
        STR     RA
        INC     RA
        LDI     216
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     1FH
        SMI     16
        PLO     RD
        LDI     0
        LBDF    SK0
        LDI     0FFH
SK0     PHI     RD
        LDI     HIGH (VX)
        PHI     RA
        LDI     LOW (VX)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        SEP     R5
SK1
        LDI     HIGH (STUCK)
        PHI     RA
        LDI     LOW (STUCK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CR)
        PHI     RA
        LDI     LOW (CR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OLDCR)
        PHI     RA
        LDI     LOW (OLDCR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CC)
        PHI     RA
        LDI     LOW (CC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OLDCC)
        PHI     RA
        LDI     LOW (OLDCC)
        PLO     RA
        GLO     R7
        STR     RA
SKX     SEP     R5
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
        ADI     LOW BXT
        PLO     RA
        LDI     HIGH BXT
        ADCI    0
        PHI     RA
        LDN     RA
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
        PLO     R9
        GLO     R9
        ADI     LOW BYT
        PLO     RA
        LDI     HIGH BYT
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        ADD
        PLO     R9
        GLO     R9
        ADI     LOW BALLC
        PLO     RA
        LDI     HIGH BALLC
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DB1
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BR)
        PHI     RA
        LDI     LOW (BR)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DB1
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (BCH)
        PHI     RA
        LDI     LOW (BCH)
        PLO     RA
        LDN     RA
        XOR
        LBZ     DBX
        LBR     DB2
DB1
        SEP     R4
        WORD    ERASEB
DB2
        LDI     HIGH (TMPA)
        PHI     RA
        LDI     LOW (TMPA)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BR)
        PHI     RA
        LDI     LOW (BR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (BCH)
        PHI     RA
        LDI     LOW (BCH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BR)
        PHI     RA
        LDI     LOW (BR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (BCH)
        PHI     RA
        LDI     LOW (BCH)
        PLO     RA
        LDN     RA
        SEP     R1
DBX     SEP     R5
ERASEB
        LDI     HIGH (BR)
        PHI     RA
        LDI     LOW (BR)
        PLO     RA
        LDN     RA
        PHI     RE
        SMI     24
        LBDF    EBX
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        SEP     R1
        LDI     HIGH (BR)
        PHI     RA
        LDI     LOW (BR)
        PLO     RA
        LDI     255
        STR     RA
EBX     SEP     R5
TILTUPD
        LDI     HIGH (NUDGEC)
        PHI     RA
        LDI     LOW (NUDGEC)
        PLO     RA
        LDN     RA
        LBZ     TU1
        SMI     1
        STR     RA
TU1
        LDI     HIGH (TILTED)
        PHI     RA
        LDI     LOW (TILTED)
        PLO     RA
        LDN     RA
        LBNZ    TU3
        LDI     HIGH (TDC)
        PHI     RA
        LDI     LOW (TDC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     3
        LBNZ    TU2
        LDI     HIGH (TILTV)
        PHI     RA
        LDI     LOW (TILTV)
        PLO     RA
        LDN     RA
        LBZ     TU2
        SMI     1
        STR     RA
TU2
        LDI     HIGH (TILTV)
        PHI     RA
        LDI     LOW (TILTV)
        PLO     RA
        LDN     RA
        SMI     50
        LBDF    TU4
        LDI     0
        LBR     TU5
TU3     LDI     2
        LBR     TU5
TU4     LDI     1
TU5     STR     R2
        LDI     HIGH (TSHOW)
        PHI     RA
        LDI     LOW (TSHOW)
        PLO     RA
        LDN     RA
        XOR
        LBZ     TUX
        LDN     R2
        PLO     R7
        LDI     HIGH (TSHOW)
        PHI     RA
        LDI     LOW (TSHOW)
        PLO     RA
        GLO     R7
        STR     RA
        LBZ     TU6
        XRI     1
        LBZ     TU7
        LDI     HIGH (TX25)
        PHI     RB
        LDI     LOW (TX25)
        PLO     RB
        LDI     HIGH (4637)
        PHI     RE
        LDI     LOW (4637)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
TU6
        LDI     HIGH (TX26)
        PHI     RB
        LDI     LOW (TX26)
        PLO     RB
        LDI     HIGH (4637)
        PHI     RE
        LDI     LOW (4637)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R5
TU7
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (4637)
        PHI     RE
        LDI     LOW (4637)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
TUX     SEP     R5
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
TROW
        WORD    TMAP+0
        WORD    TMAP+28
        WORD    TMAP+56
        WORD    TMAP+84
        WORD    TMAP+112
        WORD    TMAP+140
        WORD    TMAP+168
        WORD    TMAP+196
        WORD    TMAP+224
        WORD    TMAP+252
        WORD    TMAP+280
        WORD    TMAP+308
        WORD    TMAP+336
        WORD    TMAP+364
        WORD    TMAP+392
        WORD    TMAP+420
        WORD    TMAP+448
        WORD    TMAP+476
        WORD    TMAP+504
        WORD    TMAP+532
        WORD    TMAP+560
        WORD    TMAP+588
        WORD    TMAP+616
        WORD    TMAP+644
TUNE    BYTE    0
TMAP0   BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H
        BYTE    001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 002H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 003H, 001H, 001H, 001H, 002H, 000H, 000H, 000H, 000H, 001H, 000H
        BYTE    000H, 000H, 001H, 000H, 000H, 000H, 001H, 000H, 000H, 000H, 001H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 003H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 001H, 010H, 010H, 010H, 001H, 011H
        BYTE    011H, 011H, 001H, 012H, 012H, 012H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H
        BYTE    001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    083H, 000H, 000H, 000H, 000H, 080H, 081H, 000H, 000H, 000H, 000H, 001H, 001H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 080H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 08FH, 090H, 000H, 000H, 000H, 000H, 001H, 001H, 000H, 081H, 000H, 083H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 083H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 001H, 000H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 030H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 031H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 000H, 001H
        BYTE    001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 08CH, 000H, 000H, 000H, 000H, 001H, 085H, 001H, 001H, 082H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 081H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 083H, 000H
        BYTE    08DH, 081H, 000H, 000H, 000H, 001H, 000H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 032H, 000H, 080H, 000H, 000H, 000H, 000H, 000H, 08EH, 033H, 000H, 000H
        BYTE    000H, 001H, 000H, 001H, 001H, 000H, 000H, 000H, 091H, 092H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 085H, 001H
        BYTE    001H, 000H, 000H, 000H, 000H, 000H, 000H, 080H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 082H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 001H, 000H, 001H, 001H, 000H, 000H, 020H
        BYTE    021H, 022H, 023H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 080H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 001H, 000H, 001H, 001H, 003H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 080H, 000H, 086H, 087H, 088H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    002H, 001H, 085H, 001H, 001H, 009H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 089H
        BYTE    08AH, 08BH, 000H, 000H, 000H, 000H, 000H, 000H, 081H, 000H, 000H, 002H, 009H, 001H, 000H, 001H
        BYTE    001H, 009H, 009H, 003H, 000H, 000H, 005H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 006H, 000H, 000H, 002H, 009H, 009H, 001H, 000H, 001H, 001H, 009H, 009H, 009H
        BYTE    003H, 000H, 009H, 005H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 006H, 009H
        BYTE    000H, 002H, 009H, 009H, 009H, 001H, 085H, 001H, 001H, 009H, 009H, 009H, 009H, 003H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 084H, 084H, 000H, 000H, 000H, 000H, 000H, 080H, 002H, 009H, 009H, 009H
        BYTE    009H, 001H, 000H, 001H, 001H, 009H, 009H, 009H, 009H, 009H, 003H, 000H, 082H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 002H, 009H, 009H, 009H, 009H, 009H, 001H, 000H, 001H
        BYTE    001H, 009H, 009H, 009H, 009H, 009H, 009H, 003H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 002H, 009H, 009H, 009H, 009H, 009H, 009H, 001H, 000H, 001H, 001H, 009H, 009H, 009H
        BYTE    009H, 009H, 009H, 009H, 003H, 007H, 007H, 007H, 000H, 000H, 008H, 008H, 008H, 002H, 009H, 009H
        BYTE    009H, 009H, 009H, 009H, 009H, 001H, 000H, 001H, 001H, 009H, 009H, 009H, 009H, 009H, 009H, 009H
        BYTE    009H, 009H, 009H, 009H, 000H, 000H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H, 009H
        BYTE    009H, 001H, 000H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H
        BYTE    000H, 000H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H, 001H
TCT     BYTE    020H, 0F0H, 0F1H, 0F2H, 020H, 0E0H, 0E1H, 020H, 020H, 0F3H
ROWCH   BYTE    001H, 001H, 001H, 001H, 003H, 003H, 003H, 003H, 005H, 005H, 005H, 005H, 007H, 007H, 007H, 007H
        BYTE    009H, 009H, 009H, 009H, 00BH, 00BH, 00BH, 00BH, 00DH, 00DH, 00DH, 00DH, 00DH, 00DH, 00DH, 00DH
        BYTE    00FH, 00FH, 00FH, 00FH, 00FH, 00FH, 00FH, 00FH, 011H, 011H, 011H, 011H, 011H, 011H, 011H, 011H
        BYTE    00EH, 00EH, 00EH, 00EH, 00EH, 00EH, 00EH, 00EH, 010H, 010H, 010H, 010H, 010H, 010H, 010H, 010H
        BYTE    012H, 012H, 012H, 012H, 012H, 012H, 012H, 012H, 002H, 002H, 002H, 002H, 004H, 004H, 004H, 004H
        BYTE    006H, 006H, 006H, 006H, 008H, 008H, 008H, 008H, 00AH, 00AH, 00AH, 00AH, 00CH, 00CH, 00CH, 00CH
DECOCH  BYTE    093H, 094H, 015H, 016H, 017H, 07BH, 098H, 099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09FH, 0DBH, 0DCH
        BYTE    0DDH, 05EH, 0DFH, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H
FLCH    BYTE    0E9H, 0EAH, 0EBH, 0EFH, 0F0H, 0F1H, 0ECH, 0EDH, 0EEH, 0F2H, 0F3H, 0F4H
BITS    BYTE    001H, 002H, 004H, 008H
KVT     BYTE    008H, 014H, 022H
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
BXT     BYTE    000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H
        BYTE    001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H
        BYTE    000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H
        BYTE    000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H
        BYTE    001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H
        BYTE    000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H
        BYTE    000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H
        BYTE    001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H
        BYTE    000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H
        BYTE    000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H
        BYTE    001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H
        BYTE    000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H
        BYTE    000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H
        BYTE    001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H
        BYTE    000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H
        BYTE    000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H, 001H, 001H, 000H, 000H, 000H, 001H
BYT     BYTE    000H, 000H, 002H, 002H, 004H, 004H, 004H, 004H
BALLC   BYTE    0F5H, 0F6H, 0F7H, 0F8H, 0F9H, 0FAH
BUMPRC  BYTE    007H, 008H, 007H, 011H, 00AH, 00CH, 00AH, 015H
TX1      TEXT    "PINBALL"
        BYTE    0
TX2      TEXT    "DEEP SPACE"
        BYTE    0
TX3      TEXT    "SCORE"
        BYTE    0
TX4      TEXT    "BALL"
        BYTE    0
TX5      TEXT    "BONUS"
        BYTE    0
TX6      TEXT    "MULT X"
        BYTE    0
TX7      TEXT    "HIGH"
        BYTE    0
TX8      TEXT    "POWER"
        BYTE    0
TX9      TEXT    "SPACE PLAY "
        BYTE    0
TX10     TEXT    "< > FLIP   "
        BYTE    0
TX11     TEXT    "UP NUDGE   "
        BYTE    0
TX12     TEXT    "           "
        BYTE    0
TX13     TEXT    "ESC BASIC  "
        BYTE    0
TX14     TEXT    "M SOUND ON "
        BYTE    0
TX15     TEXT    "M SOUND OFF"
        BYTE    0
TX16     TEXT    "< > FLIP   "
        BYTE    0
TX17     TEXT    "UP NUDGE   "
        BYTE    0
TX18     TEXT    "SPACE SHOOT"
        BYTE    0
TX19     TEXT    "           "
        BYTE    0
TX20     TEXT    "ESC QUIT   "
        BYTE    0
TX21     TEXT    "GAME OVER  "
        BYTE    0
TX22     TEXT    "SPACE PLAY "
        BYTE    0
TX23     TEXT    "           "
        BYTE    0
TX24     TEXT    "ESC BASIC  "
        BYTE    0
TX25     TEXT    "  TILT !   "
        BYTE    0
TX26     TEXT    "           "
        BYTE    0
TX27     TEXT    "  DANGER   "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0FFH, 060H, 060H, 07FH, 07FH, 044H, 044H, 07FH
        BYTE    060H, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 0FFH, 060H, 060H, 07FH, 07FH, 044H, 044H, 07FH
        BYTE    060H, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 0FFH, 060H, 060H, 07FH, 07FH, 044H, 044H, 07FH
        BYTE    060H, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 0FFH, 060H, 060H, 07FH, 07FH, 044H, 044H, 07FH
        BYTE    060H, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 0FFH, 060H, 060H, 07FH, 07FH, 044H, 044H, 07FH
        BYTE    060H, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 0FFH, 060H, 060H, 07FH, 07FH, 044H, 044H, 07FH
        BYTE    060H, 040H, 040H, 040H, 044H, 040H, 040H, 040H, 0C3H, 0C6H, 0C6H, 0CCH, 0CCH, 0D8H, 0D8H, 0F0H
        BYTE    0F0H, 0D8H, 0D8H, 0CCH, 0CCH, 0C6H, 0C6H, 0C3H, 0C3H, 0C6H, 0C6H, 0CCH, 0CCH, 0D8H, 0D8H, 0F0H
        BYTE    0F0H, 0D8H, 0D8H, 0CCH, 0CCH, 0C6H, 0C6H, 0C3H, 0C3H, 0C6H, 0C6H, 0CCH, 0CCH, 0D8H, 0D8H, 0F0H
        BYTE    0F0H, 0D8H, 0D8H, 0CCH, 0CCH, 0C6H, 0C6H, 0C3H, 0C0H, 0C0H, 0C0H, 0C8H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C8H, 0DCH, 0C8H, 0C0H, 0C0H, 0C0H, 040H, 040H, 040H, 040H, 040H, 042H, 040H, 040H
        BYTE    0C0H, 0D0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C0H, 0C0H, 0C8H, 0D4H, 0E2H, 0C8H, 0D4H, 0E2H, 0C0H
        BYTE    080H, 080H, 081H, 083H, 0DFH, 0E7H, 087H, 003H, 080H, 09EH, 0BFH, 0BFH, 0FFH, 0FFH, 0BFH, 03FH
        BYTE    080H, 080H, 0A0H, 0B0H, 0FCH, 0FBH, 0BCH, 030H, 003H, 001H, 0E0H, 0DCH, 0C3H, 000H, 000H, 000H
        BYTE    03FH, 03FH, 0FCH, 0C0H, 0FFH, 000H, 000H, 000H, 030H, 020H, 0C6H, 0DCH, 0E0H, 000H, 000H, 000H
        BYTE    008H, 01CH, 0DCH, 0D4H, 0DCH, 0DCH, 0DCH, 0DCH, 0DCH, 0DCH, 03EH, 03EH, 036H, 022H, 088H, 09CH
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 088H, 014H, 088H, 004H, 008H, 000H, 000H, 000H
        BYTE    0CFH, 0D8H, 0F0H, 0F0H, 0F0H, 0D8H, 0CFH, 0C0H, 0E0H, 0D0H, 0C0H, 0C0H, 0C0H, 0D0H, 0E0H, 0C0H
        BYTE    040H, 068H, 055H, 06AH, 055H, 068H, 040H, 040H, 0C0H, 08CH, 0DEH, 0FFH, 0DEH, 08CH, 0C0H, 0C0H
        BYTE    0B0H, 0B8H, 0BCH, 0BEH, 01FH, 00FH, 007H, 003H, 083H, 087H, 08FH, 09FH, 03EH, 03CH, 038H, 030H
        BYTE    0F0H, 0F8H, 0FCH, 0FEH, 0DFH, 0CFH, 0C7H, 0C3H, 0C3H, 0C7H, 0CFH, 0DFH, 0FEH, 0FCH, 0F8H, 0F0H
        BYTE    01EH, 03FH, 033H, 0ADH, 0ADH, 033H, 03FH, 01EH, 09EH, 0BFH, 0FFH, 0FFH, 0FFH, 0FFH, 0BFH, 09EH
        BYTE    040H, 048H, 05CH, 07EH, 048H, 048H, 040H, 040H, 080H, 088H, 09CH, 0BEH, 088H, 088H, 080H, 080H
        BYTE    07EH, 07EH, 0A2H, 02AH, 0A2H, 07EH, 07EH, 000H, 0C0H, 0FCH, 0FFH, 0FFH, 0C3H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0E0H, 0FEH, 0DFH, 0C1H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0F0H, 0FEH, 0CFH, 0C1H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C3H, 0DFH, 0FCH, 0E0H, 0C0H, 0C0H, 0C1H, 0DFH, 0FEH, 0E0H, 0C0H, 0C0H
        BYTE    0C0H, 0CFH, 0FFH, 0FFH, 0F0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C3H, 0FFH, 0FFH
        BYTE    0C0H, 0C0H, 0C0H, 0C1H, 0DFH, 0FEH, 0E0H, 0C0H, 0C0H, 0C1H, 0CFH, 0FEH, 0F0H, 0C0H, 0C0H, 0C0H
        BYTE    0C0H, 0E0H, 0FCH, 0DFH, 0C3H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0E0H, 0FEH, 0DFH, 0C1H, 0C0H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0F0H, 0FFH, 0FFH, 0D8H, 0FCH, 0FCH, 0D8H, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    0C6H, 0CFH, 0CFH, 0C6H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0D8H, 0FCH, 0FCH, 0D8H, 0C0H, 0C0H
        BYTE    0C0H, 0C0H, 0C6H, 0CFH, 0CFH, 0C6H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0D8H, 0FCH, 0FCH, 0D8H
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C6H, 0CFH, 0CFH, 0C6H, 0C8H, 0DCH, 0FEH, 0C8H, 0C8H, 0C8H, 0C0H, 0C0H
        BYTE    0DEH, 08CH, 092H, 08CH, 092H, 08CH, 092H, 08CH, 000H, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 000H
        BYTE    080H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 080H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        END

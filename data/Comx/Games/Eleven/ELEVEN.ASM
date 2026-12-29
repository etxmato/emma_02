;=====================================================================
; EL.ASM - ELEVEN for the COMX-35 (1802 machine code, A18 syntax)
; An original sliding-tile puzzle.  Start: CALL(@4500).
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
BRD     EQU     0AA18H
PREV    EQU     0AA28H
OLD     EQU     0AA38H
MRG     EQU     0AA48H
DRN     EQU     0AA58H
SC      EQU     0AA68H
PSC     EQU     0AA6BH
OSC     EQU     0AA6EH
BEST    EQU     0AA71H
UNDOK   EQU     0AA74H
WON     EQU     0AA75H
MOVED   EQU     0AA76H
SMOV    EQU     0AA77H
DIR     EQU     0AA78H
LN      EQU     0AA79H
PS      EQU     0AA7AH
TE      EQU     0AA7BH
TR      EQU     0AA7CH
TC      EQU     0AA7DH
CI      EQU     0AA7EH
NB      EQU     0AA7FH
FLASH   EQU     0AA87H
NEMP    EQU     0AA88H
STEPS   EQU     0AA89H
OVER    EQU     0AA8AH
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
WAITQ
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDN     RA
        SMI     100
        LBNF    WQX
        SEP     R4
        WORD    FRAME
        LBR     WAITQ
WQX     SEP     R5
WAITQ0
        LDI     HIGH (QN)
        PHI     RA
        LDI     LOW (QN)
        PLO     RA
        LDN     RA
        LBZ     WQ0X
        SEP     R4
        WORD    FRAME
        LBR     WAITQ0
WQ0X    SEP     R5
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
GKM2    GLO     R9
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
DT      LDI     0
        PHI     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        LBNZ    DT0
        LDI     19
        PLO     RB
        LDI     0
        PHI     RB
        LBR     DT1
DT0
        LDI     HIGH (FLASH)
        PHI     RA
        LDI     LOW (FLASH)
        PLO     RA
        LDN     RA
        LBZ     DT0A
        LDI     57
        PLO     RB
        LDI     80H
        PHI     RB
        LBR     DT1
DT0A
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SHL
        PLO     R8
        GLO     R8
        ADI     LOW TCOLT
        PLO     RA
        LDI     HIGH TCOLT
        ADCI    0
        PHI     RA
        LDA     RA
        PLO     RB
        LDN     RA
        PHI     RB
DT1     GLO     RB
        PLO     R7
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        GLO     R7
        STR     RA
        GHI     RB
        PLO     R7
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     0
        PLO     R8
        PHI     R9
        PLO     R9
DTL
        GLO     R8
        ADI     LOW KINDT
        PLO     RA
        LDI     HIGH KINDT
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RB
        GHI     R9
        XRI     1
        LBNZ    DT2
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDN     RA
        SHL
        STR     R2
        SHL
        ADD
        STR     R2
        GLO     R9
        ADD
        PLO     RC
        GLO     RC
        ADI     LOW TNUM
        PLO     RA
        LDI     HIGH TNUM
        ADCI    0
        PHI     RA
        LDN     RA
        XRI     20H
        LBZ     DT2
        LDN     RA
        SMI     27H
        PLO     RB
DT2
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        PHI     RB
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        GLO     RB
        ADI     LOW CHS
        PLO     RA
        LDI     HIGH CHS
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GHI     RB
        OR
        PLO     RB
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R9
        ADD
        PHI     RE
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R9
        ADD
        PLO     RE
        GLO     RB
        SEP     R1
        INC     R8
        INC     R9
        GLO     R9
        XRI     6
        LBNZ    DT3
        PLO     R9
        GHI     R9
        ADI     1
        PHI     R9
DT3     GLO     R8
        XRI     18
        LBNZ    DTL
        SEP     R5
DCELL
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDN     RA
        PLO     R8
        GLO     R8
        ADI     LOW BRD
        PLO     RA
        LDI     HIGH BRD
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
        GLO     R8
        ADI     LOW MRG
        PLO     RA
        LDI     HIGH MRG
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (FLASH)
        PHI     RA
        LDI     LOW (FLASH)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDN     RA
        PLO     R8
        GLO     R8
        ADI     LOW DRN
        PLO     RA
        LDI     HIGH DRN
        ADCI    0
        PHI     RA
        GLO     R9
        SEX     RA
        XOR
        SEX     R2
        LBNZ    DC1
        LDI     HIGH (FLASH)
        PHI     RA
        LDI     LOW (FLASH)
        PLO     RA
        LDN     RA
        LBZ     DCX
DC1
        LDI     HIGH (FLASH)
        PHI     RA
        LDI     LOW (FLASH)
        PLO     RA
        LDN     RA
        LBZ     DC1A
        LDI     0FFH
        LBR     DC1B
DC1A    GLO     R9
DC1B    PHI     R9
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDN     RA
        PLO     R8
        GLO     R8
        ADI     LOW DRN
        PLO     RA
        LDI     HIGH DRN
        ADCI    0
        PHI     RA
        GHI     R9
        STR     RA
        GLO     R9
        PLO     R7
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDN     RA
        SHR
        SHR
        STR     R2
        SHL
        ADD
        ADI     6
        PLO     R7
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDN     RA
        ANI     3
        SHL
        STR     R2
        SHL
        ADD
        ADI     2
        PLO     R7
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    DT
        SEP     R4
        WORD    WAITQ
DCX     SEP     R5
DRAWALL
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDI     0
        STR     RA
DA1
        SEP     R4
        WORD    DCELL
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     16
        LBNZ    DA1
        SEP     R5
ADDSC   PLO     R8
        SHL
        STR     R2
        GLO     R8
        ADD
        ADI     2
        PLO     R8
        GLO     R8
        ADI     LOW POWT
        PLO     RA
        LDI     HIGH POWT
        ADCI    0
        PHI     RA
        LDI     HIGH (SC+2)
        PHI     RB
        LDI     LOW (SC+2)
        PLO     RB
        SEX     RB
        LDN     RA
        ADD
        STR     RB
        DEC     RA
        DEC     RB
        LDN     RA
        ADC
        STR     RB
        DEC     RA
        DEC     RB
        LDN     RA
        ADC
        STR     RB
        SEX     R2
        SEP     R5
DEC7    LDA     RB
        PHI     R8
        LDA     RB
        PLO     R8
        LDN     RB
        PLO     R9
        LDI     HIGH (NB)
        PHI     RC
        LDI     LOW (NB)
        PLO     RC
        LDI     HIGH (P10T)
        PHI     RB
        LDI     LOW (P10T)
        PLO     RB
        LDI     0
        PHI     R9
        LDI     6
        PLO     RF
DC7A    LDI     0
        PLO     RE
DC7B    GLO     R9
        INC     RB
        INC     RB
        SEX     RB
        SM
        PLO     RD
        DEC     RB
        GLO     R8
        SMB
        PHI     RD
        DEC     RB
        GHI     R8
        SMB
        SEX     R2
        LBNF    DC7C
        PHI     R8
        GHI     RD
        PLO     R8
        GLO     RD
        PLO     R9
        INC     RE
        LBR     DC7B
DC7C    GLO     RE
        LBNZ    DC7D
        GHI     R9
        LBNZ    DC7D
        LDI     20H
        LBR     DC7E
DC7D    LDI     1
        PHI     R9
        GLO     RE
        ADI     30H
DC7E    STR     RC
        INC     RC
        INC     RB
        INC     RB
        INC     RB
        DEC     RF
        GLO     RF
        LBNZ    DC7A
        GLO     R9
        ADI     30H
        STR     RC
        SEP     R5
PRNB
        LDI     HIGH (NB)
        PHI     RB
        LDI     LOW (NB)
        PLO     RB
        LDI     7
        PLO     R8
PN1     LDA     RB
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    PN1
        SEP     R5
SHOWSC
        LDI     HIGH (SC)
        PHI     RB
        LDI     LOW (SC)
        PLO     RB
        SEP     R4
        WORD    DEC7
        LDI     HIGH (1820)
        PHI     RE
        LDI     LOW (1820)
        PLO     RE
        SEP     R4
        WORD    PRNB
        LDI     HIGH (SC)
        PHI     RA
        LDI     LOW (SC)
        PLO     RA
        LDI     HIGH (BEST)
        PHI     RB
        LDI     LOW (BEST)
        PLO     RB
        SEX     RB
        LDA     RA
        SM
        LBNZ    SS1
        INC     RB
        LDA     RA
        SM
        LBNZ    SS1
        INC     RB
        LDA     RA
        SM
SS1     SEX     R2
        LBNF    SS2
        LDI     HIGH (SC)
        PHI     RC
        LDI     LOW (SC)
        PLO     RC
        LDI     HIGH (BEST)
        PHI     RD
        LDI     LOW (BEST)
        PLO     RD
        LDI     HIGH (3)
        PHI     RE
        LDI     LOW (3)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
SS2
        LDI     HIGH (BEST)
        PHI     RB
        LDI     LOW (BEST)
        PLO     RB
        SEP     R4
        WORD    DEC7
        LDI     HIGH (2588)
        PHI     RE
        LDI     LOW (2588)
        PLO     RE
        SEP     R4
        WORD    PRNB
        SEP     R5
MOVE
        LDI     HIGH (BRD)
        PHI     RC
        LDI     LOW (BRD)
        PLO     RC
        LDI     HIGH (OLD)
        PHI     RD
        LDI     LOW (OLD)
        PLO     RD
        LDI     HIGH (16)
        PHI     RE
        LDI     LOW (16)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (SC)
        PHI     RC
        LDI     LOW (SC)
        PLO     RC
        LDI     HIGH (OSC)
        PHI     RD
        LDI     LOW (OSC)
        PLO     RD
        LDI     HIGH (3)
        PHI     RE
        LDI     LOW (3)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (MRG)
        PHI     RD
        LDI     LOW (MRG)
        PLO     RD
        LDI     HIGH (16)
        PHI     RE
        LDI     LOW (16)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (MOVED)
        PHI     RA
        LDI     LOW (MOVED)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (STEPS)
        PHI     RA
        LDI     LOW (STEPS)
        PLO     RA
        LDI     3
        STR     RA
MV0
        LDI     HIGH (SMOV)
        PHI     RA
        LDI     LOW (SMOV)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        SHL
        PLO     R7
        LDI     HIGH (PS)
        PHI     RA
        LDI     LOW (PS)
        PLO     RA
        GLO     R7
        STR     RA
MV1
        LDI     HIGH (PS)
        PHI     RA
        LDI     LOW (PS)
        PLO     RA
        LDN     RA
        ANI     3
        LBZ     MVN
        LDI     HIGH (PS)
        PHI     RA
        LDI     LOW (PS)
        PLO     RA
        LDN     RA
        PLO     R8
        GLO     R8
        ADI     LOW LIDX
        PLO     RA
        LDI     HIGH LIDX
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     RB
        DEC     RA
        LDN     RA
        PHI     RB
        GLO     RB
        ADI     LOW BRD
        PLO     RA
        LDI     HIGH BRD
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     MVN
        PLO     R9
        GHI     RB
        PLO     RC
        GLO     RC
        ADI     LOW BRD
        PLO     RA
        LDI     HIGH BRD
        ADCI    0
        PHI     RA
        LDN     RA
        LBNZ    MV2
        GLO     R9
        STR     RA
        GLO     RB
        ADI     LOW MRG
        PLO     RA
        LDI     HIGH MRG
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R9
        LDI     0
        STR     RA
        GLO     RC
        ADI     LOW MRG
        PLO     RA
        LDI     HIGH MRG
        ADCI    0
        PHI     RA
        GHI     R9
        STR     RA
        GLO     RB
        ADI     LOW BRD
        PLO     RA
        LDI     HIGH BRD
        ADCI    0
        PHI     RA
        LDI     0
        STR     RA
        LDI     HIGH (SMOV)
        PHI     RA
        LDI     LOW (SMOV)
        PLO     RA
        LDI     1
        STR     RA
        LBR     MVN
MV2     STR     R2
        GLO     R9
        XOR
        LBNZ    MVN
        GLO     RB
        ADI     LOW MRG
        PLO     RA
        LDI     HIGH MRG
        ADCI    0
        PHI     RA
        LDN     RA
        LBNZ    MVN
        GLO     RC
        ADI     LOW MRG
        PLO     RA
        LDI     HIGH MRG
        ADCI    0
        PHI     RA
        LDN     RA
        LBNZ    MVN
        LDI     1
        STR     RA
        GLO     RC
        ADI     LOW BRD
        PLO     RA
        LDI     HIGH BRD
        ADCI    0
        PHI     RA
        GLO     R9
        ADI     1
        STR     RA
        PLO     R9
        GLO     RB
        ADI     LOW BRD
        PLO     RA
        LDI     HIGH BRD
        ADCI    0
        PHI     RA
        LDI     0
        STR     RA
        LDI     HIGH (SMOV)
        PHI     RA
        LDI     LOW (SMOV)
        PLO     RA
        LDI     1
        STR     RA
        GLO     R9
        PLO     RE
        STXD
        GLO     RE
        SEP     R4
        WORD    ADDSC
        IRX
        LDX
        PLO     R9
        GLO     R9
        SHL
        SHL
        SDI     5CH
        PHI     RC
        LDI     26H
        PLO     RC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     5
        SEP     R4
        WORD    SOUND
MVN
        LDI     HIGH (PS)
        PHI     RA
        LDI     LOW (PS)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        ANI     0FH
        LBNZ    MV1
        LDI     HIGH (SMOV)
        PHI     RA
        LDI     LOW (SMOV)
        PLO     RA
        LDN     RA
        LBZ     MVX
        LDI     HIGH (MOVED)
        PHI     RA
        LDI     LOW (MOVED)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (2F88H)
        PHI     RC
        LDI     LOW (2F88H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    NOISE
        SEP     R4
        WORD    DRAWALL
        LDI     2
        SEP     R4
        WORD    WAITF
        LDI     HIGH (STEPS)
        PHI     RA
        LDI     LOW (STEPS)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    MV0
MVX     SEP     R5
UNFLASH
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDI     0
        STR     RA
UF1
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDN     RA
        PLO     R8
        GLO     R8
        ADI     LOW MRG
        PLO     RA
        LDI     HIGH MRG
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     UF2
        LDI     0
        STR     RA
        GLO     R8
        ADI     LOW DRN
        PLO     RA
        LDI     HIGH DRN
        ADCI    0
        PHI     RA
        LDI     0FFH
        STR     RA
        SEP     R4
        WORD    DCELL
UF2
        LDI     HIGH (CI)
        PHI     RA
        LDI     LOW (CI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     16
        LBNZ    UF1
        SEP     R5
SPAWN
        LDI     HIGH (NEMP)
        PHI     RA
        LDI     LOW (NEMP)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BRD)
        PHI     RB
        LDI     LOW (BRD)
        PLO     RB
        LDI     16
        PLO     R8
SP1     LDA     RB
        LBNZ    SP2
        LDI     HIGH (NEMP)
        PHI     RA
        LDI     LOW (NEMP)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
SP2     DEC     R8
        GLO     R8
        LBNZ    SP1
        LDI     HIGH (NEMP)
        PHI     RA
        LDI     LOW (NEMP)
        PLO     RA
        LDN     RA
        LBZ     SPX
        SEP     R4
        WORD    RAND
        PLO     R9
SP3
        LDI     HIGH (NEMP)
        PHI     RA
        LDI     LOW (NEMP)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R9
        SM
        LBNF    SP4
        PLO     R9
        LBR     SP3
SP4
        LDI     HIGH (BRD)
        PHI     RB
        LDI     LOW (BRD)
        PLO     RB
SP5     LDN     RB
        LBNZ    SP6
        GLO     R9
        LBZ     SP7
        DEC     R9
SP6     INC     RB
        LBR     SP5
SP7
        SEP     R4
        WORD    RAND
        SMI     26
        LDI     1
        LBDF    SP8
        LDI     2
SP8     STR     RB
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
        LDI     3
        SEP     R4
        WORD    SOUND
SPX     SEP     R5
CANMOVE
        LDI     HIGH (BRD)
        PHI     RB
        LDI     LOW (BRD)
        PLO     RB
        LDI     0
        PLO     R8
CM1     LDN     RB
        LBZ     CMY
        PLO     R9
        GLO     R8
        ANI     3
        XRI     3
        LBZ     CM2
        INC     RB
        LDN     RB
        DEC     RB
        STR     R2
        GLO     R9
        XOR
        LBZ     CMY
CM2     GLO     R8
        SMI     12
        LBDF    CM3
        GLO     RB
        ADI     4
        PLO     RA
        GHI     RB
        ADCI    0
        PHI     RA
        LDN     RA
        STR     R2
        GLO     R9
        XOR
        LBZ     CMY
CM3     INC     RB
        INC     R8
        GLO     R8
        XRI     16
        LBNZ    CM1
        LDI     0
        SEP     R5
CMY     LDI     1
        SEP     R5
HAS2048
        LDI     HIGH (BRD)
        PHI     RB
        LDI     LOW (BRD)
        PLO     RB
        LDI     16
        PLO     R8
H21     LDA     RB
        SMI     11
        LBDF    H2Y
        DEC     R8
        GLO     R8
        LBNZ    H21
        LDI     0
        SEP     R5
H2Y     LDI     1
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
        LDI     HIGH (BEST)
        PHI     RD
        LDI     LOW (BEST)
        PLO     RD
        LDI     HIGH (3)
        PHI     RE
        LDI     LOW (3)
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
        SEP     R4
        WORD    CLRSCR
        LDI     HIGH (FLASH)
        PHI     RA
        LDI     LOW (FLASH)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     8
        STR     RA
        SEP     R4
        WORD    DT
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     14
        STR     RA
        SEP     R4
        WORD    DT
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDI     6
        STR     RA
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     20
        STR     RA
        SEP     R4
        WORD    DT
        LDI     HIGH (TE)
        PHI     RA
        LDI     LOW (TE)
        PLO     RA
        LDI     11
        STR     RA
        LDI     HIGH (TR)
        PHI     RA
        LDI     LOW (TR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (TC)
        PHI     RA
        LDI     LOW (TC)
        PLO     RA
        LDI     26
        STR     RA
        SEP     R4
        WORD    DT
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (1294)
        PHI     RE
        LDI     LOW (1294)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (1796)
        PHI     RE
        LDI     LOW (1796)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (2052)
        PHI     RE
        LDI     LOW (2052)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (2308)
        PHI     RE
        LDI     LOW (2308)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (2822)
        PHI     RE
        LDI     LOW (2822)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (3078)
        PHI     RE
        LDI     LOW (3078)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (3334)
        PHI     RE
        LDI     LOW (3334)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (3590)
        PHI     RE
        LDI     LOW (3590)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (3846)
        PHI     RE
        LDI     LOW (3846)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (4621)
        PHI     RE
        LDI     LOW (4621)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (5389)
        PHI     RE
        LDI     LOW (5389)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (BEST)
        PHI     RB
        LDI     LOW (BEST)
        PLO     RB
        SEP     R4
        WORD    DEC7
        LDI     HIGH (5394)
        PHI     RE
        LDI     LOW (5394)
        PLO     RE
        SEP     R4
        WORD    PRNB
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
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
        LBNZ    TT1
        SEP     R4
        WORD    TOGSND
        LBR     TT1
NEWGAME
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
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (258)
        PHI     RE
        LDI     LOW (258)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (272)
        PHI     RE
        LDI     LOW (272)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (1564)
        PHI     RE
        LDI     LOW (1564)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (2332)
        PHI     RE
        LDI     LOW (2332)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (3100)
        PHI     RE
        LDI     LOW (3100)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (3356)
        PHI     RE
        LDI     LOW (3356)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (3612)
        PHI     RE
        LDI     LOW (3612)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (3868)
        PHI     RE
        LDI     LOW (3868)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (BRD)
        PHI     RD
        LDI     LOW (BRD)
        PLO     RD
        LDI     HIGH (16)
        PHI     RE
        LDI     LOW (16)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (MRG)
        PHI     RD
        LDI     LOW (MRG)
        PLO     RD
        LDI     HIGH (16)
        PHI     RE
        LDI     LOW (16)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (DRN)
        PHI     RD
        LDI     LOW (DRN)
        PLO     RD
        LDI     HIGH (16)
        PHI     RE
        LDI     LOW (16)
        PLO     RE
        LDI     0FFH
        SEP     R4
        WORD    FILL
        LDI     HIGH (SC)
        PHI     RD
        LDI     LOW (SC)
        PLO     RD
        LDI     HIGH (3)
        PHI     RE
        LDI     LOW (3)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (WON)
        PHI     RA
        LDI     LOW (WON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (OVER)
        PHI     RA
        LDI     LOW (OVER)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SPAWN
        SEP     R4
        WORD    SPAWN
        SEP     R4
        WORD    DRAWALL
        SEP     R4
        WORD    SHOWSC
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
PLAY
        SEP     R4
        WORD    GETK
        PLO     R9
        GLO     R9
        XRI     K_UP
        LBNZ    PK20
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDI     0
        STR     RA
        LBR     DOMOVE
PK20  NOP
        GLO     R9
        XRI     'W'
        LBNZ    PK21
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDI     0
        STR     RA
        LBR     DOMOVE
PK21  NOP
        GLO     R9
        XRI     K_DOWN
        LBNZ    PK22
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     DOMOVE
PK22  NOP
        GLO     R9
        XRI     'S'
        LBNZ    PK23
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     DOMOVE
PK23  NOP
        GLO     R9
        XRI     K_LEFT
        LBNZ    PK24
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDI     2
        STR     RA
        LBR     DOMOVE
PK24  NOP
        GLO     R9
        XRI     'A'
        LBNZ    PK25
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDI     2
        STR     RA
        LBR     DOMOVE
PK25  NOP
        GLO     R9
        XRI     K_RIGHT
        LBNZ    PK26
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDI     3
        STR     RA
        LBR     DOMOVE
PK26  NOP
        GLO     R9
        XRI     'D'
        LBNZ    PK27
        LDI     HIGH (DIR)
        PHI     RA
        LDI     LOW (DIR)
        PLO     RA
        LDI     3
        STR     RA
        LBR     DOMOVE
PK27  NOP
        GLO     R9
        XRI     'U'
        LBZ     UNDO
        GLO     R9
        XRI     'K'
        LBZ     TITLE
        LBR     PLAY
DOMOVE
        SEP     R4
        WORD    MOVE
        LDI     HIGH (MOVED)
        PHI     RA
        LDI     LOW (MOVED)
        PLO     RA
        LDN     RA
        LBNZ    DM1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (6826H)
        PHI     RC
        LDI     LOW (6826H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LBR     PLAY
DM1
        LDI     HIGH (OLD)
        PHI     RC
        LDI     LOW (OLD)
        PLO     RC
        LDI     HIGH (PREV)
        PHI     RD
        LDI     LOW (PREV)
        PLO     RD
        LDI     HIGH (16)
        PHI     RE
        LDI     LOW (16)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (OSC)
        PHI     RC
        LDI     LOW (OSC)
        PLO     RC
        LDI     HIGH (PSC)
        PHI     RD
        LDI     LOW (PSC)
        PLO     RD
        LDI     HIGH (3)
        PHI     RE
        LDI     LOW (3)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDI     1
        STR     RA
        LDI     4
        SEP     R4
        WORD    WAITF
        SEP     R4
        WORD    UNFLASH
        SEP     R4
        WORD    SPAWN
        SEP     R4
        WORD    DRAWALL
        SEP     R4
        WORD    SHOWSC
        LDI     HIGH (WON)
        PHI     RA
        LDI     LOW (WON)
        PLO     RA
        LDN     RA
        LBNZ    DM2
        SEP     R4
        WORD    HAS2048
        LBZ     DM2
        LDI     HIGH (WON)
        PHI     RA
        LDI     LOW (WON)
        PLO     RA
        LDI     1
        STR     RA
        LBR     WIN
DM2
        SEP     R4
        WORD    CANMOVE
        LBNZ    PLAY
        LBR     GAMEOVER
UNDO
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDN     RA
        LBNZ    UN1
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (6826H)
        PHI     RC
        LDI     LOW (6826H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LBR     PLAY
UN1
        LDI     HIGH (PREV)
        PHI     RC
        LDI     LOW (PREV)
        PLO     RC
        LDI     HIGH (BRD)
        PHI     RD
        LDI     LOW (BRD)
        PLO     RD
        LDI     HIGH (16)
        PHI     RE
        LDI     LOW (16)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (PSC)
        PHI     RC
        LDI     LOW (PSC)
        PLO     RC
        LDI     HIGH (SC)
        PHI     RD
        LDI     LOW (SC)
        PLO     RD
        LDI     HIGH (3)
        PHI     RE
        LDI     LOW (3)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MRG)
        PHI     RD
        LDI     LOW (MRG)
        PLO     RD
        LDI     HIGH (16)
        PHI     RE
        LDI     LOW (16)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (4026H)
        PHI     RC
        LDI     LOW (4026H)
        PLO     RC
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R4
        WORD    DRAWALL
        SEP     R4
        WORD    SHOWSC
        LDI     HIGH (TX28)
        PHI     RB
        LDI     LOW (TX28)
        PLO     RB
        LDI     HIGH (4380)
        PHI     RE
        LDI     LOW (4380)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     PLAY
WIN
        LDI     HIGH (TX29)
        PHI     RB
        LDI     LOW (TX29)
        PLO     RB
        LDI     HIGH (4380)
        PHI     RE
        LDI     LOW (4380)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX30)
        PHI     RB
        LDI     LOW (TX30)
        PLO     RB
        LDI     HIGH (4636)
        PHI     RE
        LDI     LOW (4636)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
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
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     7
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (2826H)
        PHI     RC
        LDI     LOW (2826H)
        PLO     RC
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     7
        SEP     R4
        WORD    WAITF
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
        LDI     6
        SEP     R4
        WORD    SOUND
        LDI     7
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (1826H)
        PHI     RC
        LDI     LOW (1826H)
        PLO     RC
        LDI     14
        SEP     R4
        WORD    SOUND
        LDI     15
        SEP     R4
        WORD    WAITF
WI1
        SEP     R4
        WORD    GETK
        XRI     20H
        LBNZ    WI1
        LDI     HIGH (TX31)
        PHI     RB
        LDI     LOW (TX31)
        PLO     RB
        LDI     HIGH (4380)
        PHI     RE
        LDI     LOW (4380)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX32)
        PHI     RB
        LDI     LOW (TX32)
        PLO     RB
        LDI     HIGH (4636)
        PHI     RE
        LDI     LOW (4636)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     DM2
GAMEOVER
        SEP     R4
        WORD    WAITQ0
        LDI     HIGH (TX33)
        PHI     RB
        LDI     LOW (TX33)
        PLO     RB
        LDI     HIGH (4380)
        PHI     RE
        LDI     LOW (4380)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX34)
        PHI     RB
        LDI     LOW (TX34)
        PLO     RB
        LDI     HIGH (4636)
        PHI     RE
        LDI     LOW (4636)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX35)
        PHI     RB
        LDI     LOW (TX35)
        PLO     RB
        LDI     HIGH (4892)
        PHI     RE
        LDI     LOW (4892)
        PLO     RE
        LDI     0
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
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     11
        SEP     R4
        WORD    WAITF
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
        LDI     10
        SEP     R4
        WORD    SOUND
        LDI     11
        SEP     R4
        WORD    WAITF
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (7026H)
        PHI     RC
        LDI     LOW (7026H)
        PLO     RC
        LDI     24
        SEP     R4
        WORD    SOUND
        LDI     25
        SEP     R4
        WORD    WAITF
GO1
        SEP     R4
        WORD    GETK
        PLO     R9
        XRI     20H
        LBZ     NEWGAME
        GLO     R9
        XRI     'K'
        LBZ     TITLE
        GLO     R9
        XRI     'U'
        LBNZ    GO1
        LDI     HIGH (UNDOK)
        PHI     RA
        LDI     LOW (UNDOK)
        PLO     RA
        LDN     RA
        LBZ     GO1
        LDI     HIGH (TX36)
        PHI     RB
        LDI     LOW (TX36)
        PLO     RB
        LDI     HIGH (4636)
        PHI     RE
        LDI     LOW (4636)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX37)
        PHI     RB
        LDI     LOW (TX37)
        PLO     RB
        LDI     HIGH (4892)
        PHI     RE
        LDI     LOW (4892)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     UN1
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
CHS     BYTE    001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 00AH, 00BH, 00CH, 00DH, 00EH, 00FH, 010H
        BYTE    011H, 012H, 013H, 014H, 015H, 016H, 017H, 018H, 019H, 01AH, 01BH, 01CH, 01DH, 01EH, 01FH, 05BH
        BYTE    05CH, 05DH, 05EH, 05FH, 060H, 061H, 062H, 063H, 064H, 065H, 066H, 067H, 068H, 069H, 06AH, 06BH
        BYTE    06CH, 06DH, 06EH, 06FH, 070H, 071H, 072H, 073H, 074H, 075H, 076H, 077H, 078H, 079H, 07AH, 07BH
        BYTE    07CH, 07DH, 07EH, 07FH, 022H, 023H, 024H, 025H, 026H, 027H, 02AH, 02BH
TCOLT   BYTE    000H, 000H, 039H, 000H, 026H, 000H, 026H, 080H, 000H, 080H, 013H, 080H, 039H, 080H, 039H, 000H
        BYTE    026H, 000H, 026H, 080H, 000H, 080H, 013H, 080H, 039H, 080H, 039H, 000H, 026H, 000H, 026H, 080H
        BYTE    000H, 080H, 013H, 080H
KINDT   BYTE    000H, 001H, 001H, 001H, 001H, 002H, 003H, 004H, 004H, 004H, 004H, 005H, 006H, 007H, 007H, 007H
        BYTE    007H, 008H
TNUM    BYTE    020H, 020H, 020H, 020H, 020H, 020H, 020H, 020H, 032H, 020H, 020H, 020H, 020H, 020H, 034H, 020H
        BYTE    020H, 020H, 020H, 020H, 038H, 020H, 020H, 020H, 020H, 020H, 031H, 036H, 020H, 020H, 020H, 020H
        BYTE    033H, 032H, 020H, 020H, 020H, 020H, 036H, 034H, 020H, 020H, 020H, 031H, 032H, 038H, 020H, 020H
        BYTE    020H, 032H, 035H, 036H, 020H, 020H, 020H, 035H, 031H, 032H, 020H, 020H, 020H, 031H, 030H, 032H
        BYTE    034H, 020H, 020H, 032H, 030H, 034H, 038H, 020H, 020H, 034H, 030H, 039H, 036H, 020H, 020H, 038H
        BYTE    031H, 039H, 032H, 020H, 031H, 036H, 033H, 038H, 034H, 020H, 033H, 032H, 037H, 036H, 038H, 020H
        BYTE    036H, 035H, 035H, 033H, 036H, 020H, 020H, 020H, 020H, 020H, 020H, 020H
POWT    BYTE    000H, 000H, 000H, 000H, 000H, 002H, 000H, 000H, 004H, 000H, 000H, 008H, 000H, 000H, 010H, 000H
        BYTE    000H, 020H, 000H, 000H, 040H, 000H, 000H, 080H, 000H, 001H, 000H, 000H, 002H, 000H, 000H, 004H
        BYTE    000H, 000H, 008H, 000H, 000H, 010H, 000H, 000H, 020H, 000H, 000H, 040H, 000H, 000H, 080H, 000H
        BYTE    001H, 000H, 000H, 002H, 000H, 000H
P10T    BYTE    00FH, 042H, 040H, 001H, 086H, 0A0H, 000H, 027H, 010H, 000H, 003H, 0E8H, 000H, 000H, 064H, 000H
        BYTE    000H, 00AH, 000H
LIDX    BYTE    000H, 004H, 008H, 00CH, 001H, 005H, 009H, 00DH, 002H, 006H, 00AH, 00EH, 003H, 007H, 00BH, 00FH
        BYTE    00CH, 008H, 004H, 000H, 00DH, 009H, 005H, 001H, 00EH, 00AH, 006H, 002H, 00FH, 00BH, 007H, 003H
        BYTE    000H, 001H, 002H, 003H, 004H, 005H, 006H, 007H, 008H, 009H, 00AH, 00BH, 00CH, 00DH, 00EH, 00FH
        BYTE    003H, 002H, 001H, 000H, 007H, 006H, 005H, 004H, 00BH, 00AH, 009H, 008H, 00FH, 00EH, 00DH, 00CH
TX1      TEXT    "E L E V E N"
        BYTE    0
TX2      TEXT    "SLIDE THE TILES. TWO EQUAL TILES"
        BYTE    0
TX3      TEXT    "THAT MEET JOIN INTO ONE. BUILD"
        BYTE    0
TX4      TEXT    "THE 2048 TILE: 2 TO THE POWER 11."
        BYTE    0
TX5      TEXT    "ARROWS OR W A S D  SLIDE"
        BYTE    0
TX6      TEXT    "U    UNDO THE LAST MOVE"
        BYTE    0
TX7      TEXT    "K    QUIT THE GAME"
        BYTE    0
TX8      TEXT    "M    SOUND ON/OFF"
        BYTE    0
TX9      TEXT    "ESC  BACK TO BASIC"
        BYTE    0
TX10     TEXT    "SPACE  START"
        BYTE    0
TX11     TEXT    "BEST"
        BYTE    0
TX12     TEXT    "E L E V E N"
        BYTE    0
TX13     TEXT    "REACH 2048"
        BYTE    0
TX14     TEXT    "SCORE"
        BYTE    0
TX15     TEXT    "BEST"
        BYTE    0
TX16     TEXT    "ARROWS/WASD"
        BYTE    0
TX17     TEXT    "U  UNDO"
        BYTE    0
TX18     TEXT    "K  QUIT"
        BYTE    0
TX19     TEXT    "M  SOUND"
        BYTE    0
TX28     TEXT    "            "
        BYTE    0
TX29     TEXT    "2048 MADE!  "
        BYTE    0
TX30     TEXT    "SPACE GO ON "
        BYTE    0
TX31     TEXT    "            "
        BYTE    0
TX32     TEXT    "            "
        BYTE    0
TX33     TEXT    "GAME OVER   "
        BYTE    0
TX34     TEXT    "SPACE  NEW  "
        BYTE    0
TX35     TEXT    "U  UNDO     "
        BYTE    0
TX36     TEXT    "            "
        BYTE    0
TX37     TEXT    "            "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 00FH, 01FH, 01FH, 01FH, 01FH, 01FH, 01FH
        BYTE    000H, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 000H, 03CH, 03EH, 03EH, 03EH, 03EH, 03EH, 03EH
        BYTE    01FH, 01FH, 01FH, 01FH, 01FH, 01FH, 01FH, 01FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH
        BYTE    03EH, 03EH, 03EH, 03EH, 03EH, 03EH, 03EH, 03EH, 01FH, 01FH, 01FH, 01FH, 01FH, 01FH, 00FH, 000H
        BYTE    03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 03FH, 000H, 03EH, 03EH, 03EH, 03EH, 03EH, 03EH, 03CH, 000H
        BYTE    031H, 02EH, 02CH, 02AH, 026H, 02EH, 031H, 03FH, 03BH, 033H, 03BH, 03BH, 03BH, 03BH, 031H, 03FH
        BYTE    031H, 02EH, 03EH, 03DH, 03BH, 037H, 020H, 03FH, 020H, 03DH, 03BH, 03DH, 03EH, 02EH, 031H, 03FH
        BYTE    03DH, 039H, 035H, 02DH, 020H, 03DH, 03DH, 03FH, 020H, 02FH, 021H, 03EH, 03EH, 02EH, 031H, 03FH
        BYTE    039H, 037H, 02FH, 021H, 02EH, 02EH, 031H, 03FH, 020H, 03EH, 03DH, 03BH, 037H, 037H, 037H, 03FH
        BYTE    031H, 02EH, 02EH, 031H, 02EH, 02EH, 031H, 03FH, 031H, 02EH, 02EH, 030H, 03EH, 03DH, 033H, 03FH
        BYTE    000H, 04FH, 05FH, 05FH, 05FH, 05FH, 05FH, 05FH, 000H, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH
        BYTE    000H, 07CH, 07EH, 07EH, 07EH, 07EH, 07EH, 07EH, 05FH, 05FH, 05FH, 05FH, 05FH, 05FH, 05FH, 05FH
        BYTE    07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07EH, 07EH, 07EH, 07EH, 07EH, 07EH, 07EH, 07EH
        BYTE    05FH, 05FH, 05FH, 05FH, 05FH, 05FH, 04FH, 000H, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 07FH, 000H
        BYTE    07EH, 07EH, 07EH, 07EH, 07EH, 07EH, 07CH, 000H, 071H, 06EH, 06CH, 06AH, 066H, 06EH, 071H, 07FH
        BYTE    07BH, 073H, 07BH, 07BH, 07BH, 07BH, 071H, 07FH, 071H, 06EH, 07EH, 07DH, 07BH, 077H, 060H, 07FH
        BYTE    0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C4H, 0C0H
        BYTE    0F1H, 0EEH, 0FEH, 0FDH, 0FBH, 0F7H, 0E0H, 0FFH, 0E0H, 0FDH, 0FBH, 0FDH, 0FEH, 0EEH, 0F1H, 0FFH
        BYTE    0FDH, 0F9H, 0F5H, 0EDH, 0E0H, 0FDH, 0FDH, 0FFH, 0E0H, 0EFH, 0E1H, 0FEH, 0FEH, 0EEH, 0F1H, 0FFH
        BYTE    0F9H, 0F7H, 0EFH, 0E1H, 0EEH, 0EEH, 0F1H, 0FFH, 0E0H, 0FEH, 0FDH, 0FBH, 0F7H, 0F7H, 0F7H, 0FFH
        BYTE    0C2H, 0C4H, 0C8H, 0C8H, 0C8H, 0C4H, 0C2H, 0C0H, 0C8H, 0C4H, 0C2H, 0C2H, 0C2H, 0C4H, 0C8H, 0C0H
        BYTE    0F1H, 0EEH, 0EEH, 0F1H, 0EEH, 0EEH, 0F1H, 0FFH, 0F1H, 0EEH, 0EEH, 0F0H, 0FEH, 0FDH, 0F3H, 0FFH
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 060H, 07DH, 07BH, 07DH, 07EH, 06EH, 071H, 07FH
        BYTE    07DH, 079H, 075H, 06DH, 060H, 07DH, 07DH, 07FH, 060H, 06FH, 061H, 07EH, 07EH, 06EH, 071H, 07FH
        BYTE    079H, 077H, 06FH, 061H, 06EH, 06EH, 071H, 07FH, 060H, 07EH, 07DH, 07BH, 077H, 077H, 077H, 07FH
        BYTE    071H, 06EH, 06EH, 071H, 06EH, 06EH, 071H, 07FH, 071H, 06EH, 06EH, 070H, 07EH, 07DH, 073H, 07FH
        BYTE    000H, 08FH, 09FH, 09FH, 09FH, 09FH, 09FH, 09FH, 000H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH
        BYTE    000H, 0BCH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 09FH, 09FH, 09FH, 09FH, 09FH, 09FH, 09FH, 09FH
        BYTE    0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH
        BYTE    09FH, 09FH, 09FH, 09FH, 09FH, 09FH, 08FH, 000H, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 0BFH, 000H
        BYTE    0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 0BEH, 0BCH, 000H, 0B1H, 0AEH, 0ACH, 0AAH, 0A6H, 0AEH, 0B1H, 0BFH
        BYTE    0BBH, 0B3H, 0BBH, 0BBH, 0BBH, 0BBH, 0B1H, 0BFH, 0B1H, 0AEH, 0BEH, 0BDH, 0BBH, 0B7H, 0A0H, 0BFH
        BYTE    0A0H, 0BDH, 0BBH, 0BDH, 0BEH, 0AEH, 0B1H, 0BFH, 0BDH, 0B9H, 0B5H, 0ADH, 0A0H, 0BDH, 0BDH, 0BFH
        BYTE    0A0H, 0AFH, 0A1H, 0BEH, 0BEH, 0AEH, 0B1H, 0BFH, 0B9H, 0B7H, 0AFH, 0A1H, 0AEH, 0AEH, 0B1H, 0BFH
        BYTE    0A0H, 0BEH, 0BDH, 0BBH, 0B7H, 0B7H, 0B7H, 0BFH, 0B1H, 0AEH, 0AEH, 0B1H, 0AEH, 0AEH, 0B1H, 0BFH
        BYTE    0B1H, 0AEH, 0AEH, 0B0H, 0BEH, 0BDH, 0B3H, 0BFH, 000H, 0CFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH
        BYTE    000H, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 000H, 0FCH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH
        BYTE    0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH
        BYTE    0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0DFH, 0CFH, 000H
        BYTE    0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 0FFH, 000H, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FEH, 0FCH, 000H
        BYTE    0F1H, 0EEH, 0ECH, 0EAH, 0E6H, 0EEH, 0F1H, 0FFH, 0FBH, 0F3H, 0FBH, 0FBH, 0FBH, 0FBH, 0F1H, 0FFH
        END

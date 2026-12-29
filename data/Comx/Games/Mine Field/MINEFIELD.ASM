;=====================================================================
; MS.ASM - MINEFIELD for the COMX-35 (1802 machine code, A18 syntax)
; An original mine-clearing game.  Start: CALL(@4500).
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
BRD     EQU     08000H
STK     EQU     08300H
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
LEVEL   EQU     0AA1AH
W       EQU     0AA1BH
H       EQU     0AA1CH
NM      EQU     0AA1DH
R0      EQU     0AA1EH
C0      EQU     0AA1FH
FC      EQU     0AA20H
TIMC    EQU     0AA21H
CURR    EQU     0AA22H
CURC    EQU     0AA23H
CURP    EQU     0AA24H
FIRST   EQU     0AA26H
STATE   EQU     0AA27H
FL      EQU     0AA28H
LEFT    EQU     0AA2AH
SEC     EQU     0AA2CH
FRC     EQU     0AA2EH
BLINK   EQU     0AA2FH
BLON    EQU     0AA30H
FACE    EQU     0AA31H
BEST    EQU     0AA32H
SP      EQU     0AA38H
POP     EQU     0AA3AH
NIDX    EQU     0AA3CH
CPOS    EQU     0AA3DH
CIDX    EQU     0AA3FH
CNT     EQU     0AA40H
EXPL    EQU     0AA41H
NB      EQU     0AA43H
LEDV    EQU     0AA47H
LEDC    EQU     0AA49H
FACET   EQU     0AA4AH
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
        SMI     120
        LBNF    WQX
        SEP     R4
        WORD    FRAME
        LBR     WAITQ
WQX     SEP     R5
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
CELLCH  LDN     RB
        PLO     R9
        ANI     20H
        LBZ     CC1
        GLO     R9
        ANI     10H
        LBZ     CC0
        LDI     HIGH (EXPL)
        PHI     RA
        LDI     LOW (EXPL)
        PLO     RA
        LDA     RA
        STR     R2
        GHI     RB
        XOR
        LBNZ    CCM
        LDN     RA
        STR     R2
        GLO     RB
        XOR
        LBNZ    CCM
        LDI     142
        SEP     R5
CCM     LDI     141
        SEP     R5
CC0     GLO     R9
        ANI     0FH
        PLO     R9
        GLO     R9
        ADI     LOW NTAB
        PLO     RA
        LDI     HIGH NTAB
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
CC1
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    CC2
        GLO     R9
        ANI     50H
        XRI     10H
        LBNZ    CC1A
        LDI     141
        SEP     R5
CC1A    XRI     50H
        LBNZ    CC2
        LDI     143
        SEP     R5
CC2     GLO     R9
        ANI     40H
        LBZ     CC3
        LDI     139
        SEP     R5
CC3     GLO     R9
        ANI     80H
        LBZ     CC4
        LDI     140
        SEP     R5
CC4     LDI     1
        SEP     R5
DRAWC   GHI     RB
        ANI     3
        SHL
        SHL
        SHL
        STR     R2
        GLO     RB
        SHR
        SHR
        SHR
        SHR
        SHR
        OR
        SMI     2
        PHI     RE
        LDI     HIGH (R0)
        PHI     RA
        LDI     LOW (R0)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     RE
        ADD
        PHI     RE
        GLO     RB
        ANI     1FH
        PLO     RE
        LDI     HIGH (C0)
        PHI     RA
        LDI     LOW (C0)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RE
        ADD
        PLO     RE
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDN     RA
        LBZ     DW1
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        STR     R2
        GHI     RB
        XOR
        LBNZ    DW1
        LDN     RA
        STR     R2
        GLO     RB
        XOR
        LBNZ    DW1
        LDI     144
        LBR     DW2
DW1
        SEP     R4
        WORD    CELLCH
DW2     SEP     R1
        SEP     R5
DRAWALL
        LDI     HIGH (BRD+64)
        PHI     RB
        LDI     LOW (BRD+64)
        PLO     RB
        LDI     HIGH (H)
        PHI     RA
        LDI     LOW (H)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        GLO     R7
        STR     RA
DA1
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RB
        STXD
        GHI     RB
        STXD
DA2
        SEP     R4
        WORD    DRAWC
        INC     RB
        LDI     HIGH (TMPE)
        PHI     RA
        LDI     LOW (TMPE)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    DA2
        SEP     R4
        WORD    WAITQ
        IRX
        LDXA
        PHI     RB
        LDX
        PLO     RB
        GLO     RB
        ADI     32
        PLO     RB
        GHI     RB
        ADCI    0
        PHI     RB
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    DA1
        SEP     R5
CURPTR
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        ADI     2
        PLO     R8
        SHR
        SHR
        SHR
        ADI     HIGH BRD
        PHI     RB
        GLO     R8
        ANI     7
        SHL
        SHL
        SHL
        SHL
        SHL
        PLO     RB
        LDI     HIGH (CURC)
        PHI     RA
        LDI     LOW (CURC)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RB
        OR
        PLO     RB
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        SEP     R5
OPEN    LDN     RB
        ANI     60H
        LBNZ    OPX
        LDN     RB
        ORI     20H
        ANI     7FH
        STR     RB
        LDI     HIGH (LEFT+1)
        PHI     RA
        LDI     LOW (LEFT+1)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        DEC     RA
        LDN     RA
        SMBI    0
        STR     RA
        GLO     RB
        STXD
        GHI     RB
        STXD
        SEP     R4
        WORD    DRAWC
        IRX
        LDXA
        PHI     RB
        LDX
        PLO     RB
        LDN     RB
        ANI     10H
        LBZ     OP1
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (EXPL)
        PHI     RA
        LDI     LOW (EXPL)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        SEP     R5
OP1     LDN     RB
        ANI     0FH
        LBNZ    OPX
        LDI     HIGH (SP)
        PHI     RA
        LDI     LOW (SP)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GHI     RB
        STR     RD
        INC     RD
        GLO     RB
        STR     RD
        INC     RD
        LDI     HIGH (SP)
        PHI     RA
        LDI     LOW (SP)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
OPX     SEP     R5
REVEAL
        LDI     HIGH (STK)
        PHI     RD
        LDI     LOW (STK)
        PLO     RD
        LDI     HIGH (SP)
        PHI     RA
        LDI     LOW (SP)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        SEP     R4
        WORD    OPEN
RV1
        LDI     HIGH (SP)
        PHI     RA
        LDI     LOW (SP)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        XRI     LOW STK
        LBNZ    RV2
        GHI     RD
        XRI     HIGH STK
        LBNZ    RV2
        SEP     R5
RV2     DEC     RD
        LDN     RD
        PLO     RB
        DEC     RD
        LDN     RD
        PHI     RB
        LDI     HIGH (SP)
        PHI     RA
        LDI     LOW (SP)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (POP)
        PHI     RA
        LDI     LOW (POP)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        LDI     HIGH (NIDX)
        PHI     RA
        LDI     LOW (NIDX)
        PLO     RA
        LDI     0
        STR     RA
RV3
        LDI     HIGH (NIDX)
        PHI     RA
        LDI     LOW (NIDX)
        PLO     RA
        LDN     RA
        SHL
        PLO     R8
        GLO     R8
        ADI     LOW OFFT
        PLO     RA
        LDI     HIGH OFFT
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     R9
        LDN     RA
        PLO     R9
        LDI     HIGH (POP)
        PHI     RA
        LDI     LOW (POP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        GLO     R9
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        GHI     R9
        STR     R2
        GHI     RB
        ADC
        PHI     RB
        SEP     R4
        WORD    OPEN
        SEP     R4
        WORD    WAITQ
        LDI     HIGH (NIDX)
        PHI     RA
        LDI     LOW (NIDX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    RV3
        LBR     RV1
NBR
        LDI     HIGH (CIDX)
        PHI     RA
        LDI     LOW (CIDX)
        PLO     RA
        LDN     RA
        SHL
        PLO     R8
        GLO     R8
        ADI     LOW OFFT
        PLO     RA
        LDI     HIGH OFFT
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     R9
        LDN     RA
        PLO     R9
        LDI     HIGH (CPOS)
        PHI     RA
        LDI     LOW (CPOS)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        GLO     R9
        STR     R2
        GLO     RB
        ADD
        PLO     RB
        GHI     R9
        STR     R2
        GHI     RB
        ADC
        PHI     RB
        SEP     R5
CHORD
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDI     HIGH (CPOS)
        PHI     RA
        LDI     LOW (CPOS)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        LDN     RB
        ANI     0FH
        LBZ     CHX
        PLO     R7
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (CIDX)
        PHI     RA
        LDI     LOW (CIDX)
        PLO     RA
        LDI     0
        STR     RA
CH1
        SEP     R4
        WORD    NBR
        LDN     RB
        ANI     40H
        LBZ     CH2
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
CH2
        LDI     HIGH (CIDX)
        PHI     RA
        LDI     LOW (CIDX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    CH1
        LDI     HIGH (CNT)
        PHI     RA
        LDI     LOW (CNT)
        PLO     RA
        LDN     RA
        LBNZ    CHX
        LDI     HIGH (CIDX)
        PHI     RA
        LDI     LOW (CIDX)
        PLO     RA
        LDI     0
        STR     RA
CH3
        SEP     R4
        WORD    NBR
        LDN     RB
        ANI     60H
        LBNZ    CH4
        SEP     R4
        WORD    REVEAL
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    CHX
CH4
        LDI     HIGH (CIDX)
        PHI     RA
        LDI     LOW (CIDX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    CH3
CHX     SEP     R5
RAND8   LDI     8
        PLO     R8
R81     GLO     R8
        STXD
        SEP     R4
        WORD    RAND
        IRX
        LDX
        PLO     R8
        DEC     R8
        GLO     R8
        LBNZ    R81
        SEP     R4
        WORD    RAND
        SEP     R5
PLACE
        LDI     HIGH (NM)
        PHI     RA
        LDI     LOW (NM)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        GLO     R7
        STR     RA
PM1
        SEP     R4
        WORD    RAND8
        ANI     0FH
        PLO     R8
        LDI     HIGH (H)
        PHI     RA
        LDI     LOW (H)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R8
        SM
        LBDF    PM1
        GLO     R8
        STXD
        SEP     R4
        WORD    RAND8
        ANI     1FH
        PHI     R8
        IRX
        LDX
        PLO     R8
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     R8
        SM
        LBDF    PM1
        GLO     R8
        ADI     2
        PLO     R9
        SHR
        SHR
        SHR
        ADI     HIGH BRD
        PHI     RB
        GLO     R9
        ANI     7
        SHL
        SHL
        SHL
        SHL
        SHL
        STR     R2
        GHI     R8
        OR
        PLO     RB
        LDN     RB
        ANI     10H
        LBNZ    PM1
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        STR     R2
        GHI     RB
        XOR
        LBNZ    PM2
        LDN     RA
        STR     R2
        GLO     RB
        XOR
        LBZ     PM1
PM2     LDN     RB
        ORI     10H
        STR     RB
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PM1
        LDI     HIGH (BRD+64)
        PHI     RB
        LDI     LOW (BRD+64)
        PLO     RB
PC1     LDN     RB
        ANI     10H
        LBZ     PC3
        LDI     HIGH (CPOS)
        PHI     RA
        LDI     LOW (CPOS)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        LDI     HIGH (CIDX)
        PHI     RA
        LDI     LOW (CIDX)
        PLO     RA
        LDI     0
        STR     RA
PC2
        SEP     R4
        WORD    NBR
        LDN     RB
        ADI     1
        STR     RB
        LDI     HIGH (CIDX)
        PHI     RA
        LDI     LOW (CIDX)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     8
        LBNZ    PC2
        LDI     HIGH (CPOS)
        PHI     RA
        LDI     LOW (CPOS)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
PC3     INC     RB
        GHI     RB
        XRI     HIGH (BRD+576)
        LBNZ    PC1
        GLO     RB
        XRI     LOW (BRD+576)
        LBNZ    PC1
        SEP     R5
LED
        LDI     HIGH (LEDV)
        PHI     RA
        LDI     LOW (LEDV)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     0
        PHI     RE
        GHI     R8
        ANI     80H
        LBZ     LE1
        GLO     R8
        SDI     0
        PLO     R8
        GHI     R8
        SDBI    0
        PHI     R8
        LDI     1
        PHI     RE
LE1
        LDI     HIGH (NB)
        PHI     RA
        LDI     LOW (NB)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        STR     RA
        INC     RA
        STR     RA
LX1    GLO     R8
        SMI     100
        PLO     R9
        GHI     R8
        SMBI    0
        LBNF    LX2
        PHI     R8
        GLO     R9
        PLO     R8
        LDI     HIGH (NB+0)
        PHI     RA
        LDI     LOW (NB+0)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     LX1
LX2    NOP
LX3    GLO     R8
        SMI     10
        PLO     R9
        GHI     R8
        SMBI    0
        LBNF    LX4
        PHI     R8
        GLO     R9
        PLO     R8
        LDI     HIGH (NB+1)
        PHI     RA
        LDI     LOW (NB+1)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     LX3
LX4    NOP
        LDI     HIGH (NB+2)
        PHI     RA
        LDI     LOW (NB+2)
        PLO     RA
        GLO     R8
        STR     RA
        LDI     HIGH (NB)
        PHI     RA
        LDI     LOW (NB)
        PLO     RA
        LDN     RA
        LBNZ    LE2
        LDI     10
        STR     RA
        INC     RA
        LDN     RA
        LBNZ    LE2
        LDI     10
        STR     RA
LE2     GHI     RE
        LBZ     LE3
        LDI     HIGH (NB)
        PHI     RA
        LDI     LOW (NB)
        PLO     RA
        LDI     11
        STR     RA
LE3
        LDI     HIGH (LEDC)
        PHI     RA
        LDI     LOW (LEDC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     HIGH (NB)
        PHI     RB
        LDI     LOW (NB)
        PLO     RB
        LDI     3
        PLO     R8
LE4     LDA     RB
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW LEDT
        PLO     RA
        LDI     HIGH LEDT
        ADCI    0
        PHI     RA
        LDI     1
        PHI     RE
        LDA     RA
        SEP     R1
        LDI     2
        PHI     RE
        GLO     R9
        ADI     LOW LEDT
        PLO     RA
        LDI     HIGH LEDT
        ADCI    0
        PHI     RA
        INC     RA
        LDN     RA
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    LE4
        SEP     R5
SHOWCNT
        LDI     HIGH (NM)
        PHI     RA
        LDI     LOW (NM)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FL+1)
        PHI     RA
        LDI     LOW (FL+1)
        PLO     RA
        LDN     RA
        SD
        PLO     R8
        DEC     RA
        LDN     RA
        SDBI    0
        PHI     R8
        LDI     HIGH (LEDV)
        PHI     RA
        LDI     LOW (LEDV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (C0)
        PHI     RA
        LDI     LOW (C0)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LEDC)
        PHI     RA
        LDI     LOW (LEDC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    LED
        SEP     R5
SHOWTIM
        LDI     HIGH (SEC)
        PHI     RA
        LDI     LOW (SEC)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (LEDV)
        PHI     RA
        LDI     LOW (LEDV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (TIMC)
        PHI     RA
        LDI     LOW (TIMC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LEDC)
        PHI     RA
        LDI     LOW (LEDC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    LED
        SEP     R5
SHOWFACE
        LDI     HIGH (FACE)
        PHI     RA
        LDI     LOW (FACE)
        PLO     RA
        LDN     RA
        SHL
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW FACT
        PLO     RA
        LDI     HIGH FACT
        ADCI    0
        PHI     RA
        LDI     HIGH (FC)
        PHI     RA
        LDI     LOW (FC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     1
        PHI     RE
        GLO     R9
        ADI     LOW FACT
        PLO     RA
        LDI     HIGH FACT
        ADCI    0
        PHI     RA
        LDA     RA
        SEP     R1
        INC     RE
        GLO     R9
        ADI     LOW FACT
        PLO     RA
        LDI     HIGH FACT
        ADCI    0
        PHI     RA
        INC     RA
        LDN     RA
        SEP     R1
        LDI     2
        PHI     RE
        DEC     RE
        GLO     R9
        ADI     LOW FACT
        PLO     RA
        LDI     HIGH FACT
        ADCI    0
        PHI     RA
        INC     RA
        INC     RA
        LDN     RA
        SEP     R1
        INC     RE
        GLO     R9
        ADI     LOW FACT
        PLO     RA
        LDI     HIGH FACT
        ADCI    0
        PHI     RA
        INC     RA
        INC     RA
        INC     RA
        LDN     RA
        SEP     R1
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
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BEST)
        PHI     RD
        LDI     LOW (BEST)
        PLO     RD
        LDI     HIGH (6)
        PHI     RE
        LDI     LOW (6)
        PLO     RE
        LDI     03H
        SEP     R4
        WORD    FILL
        LDI     HIGH (BEST+1)
        PHI     RA
        LDI     LOW (BEST+1)
        PLO     RA
        LDI     0E7H
        STR     RA
        INC     RA
        INC     RA
        STR     RA
        INC     RA
        INC     RA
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
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (523)
        PHI     RE
        LDI     LOW (523)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (1793)
        PHI     RE
        LDI     LOW (1793)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (2049)
        PHI     RE
        LDI     LOW (2049)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (2305)
        PHI     RE
        LDI     LOW (2305)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (2821)
        PHI     RE
        LDI     LOW (2821)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (3077)
        PHI     RE
        LDI     LOW (3077)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (3333)
        PHI     RE
        LDI     LOW (3333)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (2589)
        PHI     RE
        LDI     LOW (2589)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (3843)
        PHI     RE
        LDI     LOW (3843)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (4099)
        PHI     RE
        LDI     LOW (4099)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (4355)
        PHI     RE
        LDI     LOW (4355)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (4611)
        PHI     RE
        LDI     LOW (4611)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (5389)
        PHI     RE
        LDI     LOW (5389)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (2595)
        PHI     RE
        LDI     LOW (2595)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (1037)
        PHI     RE
        LDI     LOW (1037)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1038)
        PHI     RE
        LDI     LOW (1038)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1039)
        PHI     RE
        LDI     LOW (1039)
        PLO     RE
        LDI     3
        SEP     R1
        LDI     HIGH (1040)
        PHI     RE
        LDI     LOW (1040)
        PLO     RE
        LDI     4
        SEP     R1
        LDI     HIGH (1041)
        PHI     RE
        LDI     LOW (1041)
        PLO     RE
        LDI     139
        SEP     R1
        LDI     HIGH (1042)
        PHI     RE
        LDI     LOW (1042)
        PLO     RE
        LDI     133
        SEP     R1
        LDI     HIGH (1043)
        PHI     RE
        LDI     LOW (1043)
        PLO     RE
        LDI     141
        SEP     R1
        LDI     HIGH (1044)
        PHI     RE
        LDI     LOW (1044)
        PLO     RE
        LDI     142
        SEP     R1
        LDI     HIGH (1045)
        PHI     RE
        LDI     LOW (1045)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (1046)
        PHI     RE
        LDI     LOW (1046)
        PLO     RE
        LDI     3
        SEP     R1
        LDI     HIGH (1047)
        PHI     RE
        LDI     LOW (1047)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1048)
        PHI     RE
        LDI     LOW (1048)
        PLO     RE
        LDI     140
        SEP     R1
        LDI     HIGH (1049)
        PHI     RE
        LDI     LOW (1049)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (BEST+0)
        PHI     RA
        LDI     LOW (BEST+0)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
        XRI     3
        LBNZ    BT19
        GLO     R8
        XRI     0E7H
        LBNZ    BT19
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (2851)
        PHI     RE
        LDI     LOW (2851)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     BT20
BT19    NOP
        LDI     HIGH (LEDV)
        PHI     RA
        LDI     LOW (LEDV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (NB)
        PHI     RB
        LDI     LOW (NB)
        PLO     RB
        SEP     R4
        WORD    DECN
        LDI     HIGH (2851)
        PHI     RE
        LDI     LOW (2851)
        PLO     RE
        LDI     HIGH (NB)
        PHI     RB
        LDI     LOW (NB)
        PLO     RB
        LDI     3
        PLO     R8
        SEP     R4
        WORD    PRS
BT20    NOP
        LDI     HIGH (BEST+2)
        PHI     RA
        LDI     LOW (BEST+2)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
        XRI     3
        LBNZ    BT22
        GLO     R8
        XRI     0E7H
        LBNZ    BT22
        LDI     HIGH (TX24)
        PHI     RB
        LDI     LOW (TX24)
        PLO     RB
        LDI     HIGH (3107)
        PHI     RE
        LDI     LOW (3107)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     BT23
BT22    NOP
        LDI     HIGH (LEDV)
        PHI     RA
        LDI     LOW (LEDV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (NB)
        PHI     RB
        LDI     LOW (NB)
        PLO     RB
        SEP     R4
        WORD    DECN
        LDI     HIGH (3107)
        PHI     RE
        LDI     LOW (3107)
        PLO     RE
        LDI     HIGH (NB)
        PHI     RB
        LDI     LOW (NB)
        PLO     RB
        LDI     3
        PLO     R8
        SEP     R4
        WORD    PRS
BT23    NOP
        LDI     HIGH (BEST+4)
        PHI     RA
        LDI     LOW (BEST+4)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
        XRI     3
        LBNZ    BT25
        GLO     R8
        XRI     0E7H
        LBNZ    BT25
        LDI     HIGH (TX27)
        PHI     RB
        LDI     LOW (TX27)
        PLO     RB
        LDI     HIGH (3363)
        PHI     RE
        LDI     LOW (3363)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     BT26
BT25    NOP
        LDI     HIGH (LEDV)
        PHI     RA
        LDI     LOW (LEDV)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        LDI     HIGH (NB)
        PHI     RB
        LDI     LOW (NB)
        PLO     RB
        SEP     R4
        WORD    DECN
        LDI     HIGH (3363)
        PHI     RE
        LDI     LOW (3363)
        PLO     RE
        LDI     HIGH (NB)
        PHI     RB
        LDI     LOW (NB)
        PLO     RB
        LDI     3
        PLO     R8
        SEP     R4
        WORD    PRS
BT26    NOP
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
TT0
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     0
        PLO     R8
TT0A    GLO     R8
        ADI     11
        PHI     RE
        LDI     3
        PLO     RE
        GLO     R8
        STR     R2
        GLO     R9
        XOR
        LBZ     TT0B
        LDI     20H
        LBR     TT0C
TT0B    LDI     0BEH
TT0C    SEP     R1
        INC     R8
        GLO     R8
        XRI     3
        LBNZ    TT0A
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
        SMI     '1'
        LBNF    TT2
        SMI     3
        LBDF    TT2
        GLO     R9
        SMI     '1'
        PLO     R7
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     TT0
TT2     GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    TT1
        SEP     R4
        WORD    TOGSND
        LBR     TT1
DECN
        LDI     HIGH (LEDV)
        PHI     RA
        LDI     LOW (LEDV)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDI     HIGH (NB)
        PHI     RC
        LDI     LOW (NB)
        PLO     RC
        LDI     0
        PHI     R9
        LDI     0
        PLO     R9
DN28    GLO     R8
        SMI     100
        PLO     RD
        GHI     R8
        SMBI    0
        LBNF    DN29
        PHI     R8
        GLO     RD
        PLO     R8
        INC     R9
        LBR     DN28
DN29    GLO     R9
        LBZ     DN30
        ADI     30H
        STR     RC
        INC     RC
        LDI     1
        PHI     R9
        LBR     DN30x
DN30    GHI     R9
        LBZ     DN30y
        LDI     30H
        STR     RC
        INC     RC
        LBR     DN30x
DN30y   LDI     20H
        STR     RC
        INC     RC
DN30x   NOP
        LDI     0
        PLO     R9
DN31    GLO     R8
        SMI     10
        PLO     RD
        GHI     R8
        SMBI    0
        LBNF    DN32
        PHI     R8
        GLO     RD
        PLO     R8
        INC     R9
        LBR     DN31
DN32    GLO     R9
        LBZ     DN33
        ADI     30H
        STR     RC
        INC     RC
        LDI     1
        PHI     R9
        LBR     DN33x
DN33    GHI     R9
        LBZ     DN33y
        LDI     30H
        STR     RC
        INC     RC
        LBR     DN33x
DN33y   LDI     20H
        STR     RC
        INC     RC
DN33x   NOP
        GLO     R8
        ADI     30H
        STR     RC
        SEP     R5
PRS     LDA     RB
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    PRS
        SEP     R5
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
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHL
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW LEVT
        PLO     RA
        LDI     HIGH LEVT
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     R9
        GLO     RA
        STXD
        GHI     RA
        STXD
        GHI     R9
        PLO     R7
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        GLO     R7
        STR     RA
        IRX
        LDXA
        PHI     RA
        LDX
        PLO     RA
        LDA     RA
        PHI     R9
        GLO     RA
        STXD
        GHI     RA
        STXD
        GHI     R9
        PLO     R7
        LDI     HIGH (H)
        PHI     RA
        LDI     LOW (H)
        PLO     RA
        GLO     R7
        STR     RA
        IRX
        LDXA
        PHI     RA
        LDX
        PLO     RA
        LDA     RA
        PHI     R9
        GLO     RA
        STXD
        GHI     RA
        STXD
        GHI     R9
        PLO     R7
        LDI     HIGH (NM)
        PHI     RA
        LDI     LOW (NM)
        PLO     RA
        GLO     R7
        STR     RA
        IRX
        LDXA
        PHI     RA
        LDX
        PLO     RA
        LDA     RA
        PHI     R9
        GLO     RA
        STXD
        GHI     RA
        STXD
        GHI     R9
        PLO     R7
        LDI     HIGH (R0)
        PHI     RA
        LDI     LOW (R0)
        PLO     RA
        GLO     R7
        STR     RA
        IRX
        LDXA
        PHI     RA
        LDX
        PLO     RA
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        SDI     40
        SHR
        PLO     R7
        LDI     HIGH (C0)
        PHI     RA
        LDI     LOW (C0)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        SHR
        STR     R2
        LDI     HIGH (C0)
        PHI     RA
        LDI     LOW (C0)
        PLO     RA
        LDN     RA
        ADD
        SMI     1
        PLO     R7
        LDI     HIGH (FC)
        PHI     RA
        LDI     LOW (FC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (C0)
        PHI     RA
        LDI     LOW (C0)
        PLO     RA
        LDN     RA
        ADD
        SMI     3
        PLO     R7
        LDI     HIGH (TIMC)
        PHI     RA
        LDI     LOW (TIMC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (BRD)
        PHI     RD
        LDI     LOW (BRD)
        PLO     RD
        LDI     HIGH (640)
        PHI     RE
        LDI     LOW (640)
        PLO     RE
        LDI     20H
        SEP     R4
        WORD    FILL
        LDI     HIGH (BRD+64)
        PHI     RB
        LDI     LOW (BRD+64)
        PLO     RB
        LDI     HIGH (H)
        PHI     RA
        LDI     LOW (H)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        GLO     R7
        STR     RA
NG1
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        PLO     R8
        GHI     RB
        PHI     RD
        GLO     RB
        PLO     RD
NG2     LDI     0
        STR     RD
        INC     RD
        DEC     R8
        GLO     R8
        LBNZ    NG2
        GLO     RB
        ADI     32
        PLO     RB
        GHI     RB
        ADCI    0
        PHI     RB
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    NG1
        LDI     HIGH (R0)
        PHI     RA
        LDI     LOW (R0)
        PLO     RA
        LDN     RA
        SMI     1
        PHI     RE
        LDI     HIGH (C0)
        PHI     RA
        LDI     LOW (C0)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     RE
        LDI     118
        SEP     R1
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        PLO     R8
NG3     INC     RE
        LDI     116
        SEP     R1
        DEC     R8
        GLO     R8
        LBNZ    NG3
        INC     RE
        LDI     119
        SEP     R1
        LDI     HIGH (H)
        PHI     RA
        LDI     LOW (H)
        PLO     RA
        LDN     RA
        PLO     R8
NG4     GHI     RE
        ADI     1
        PHI     RE
        LDI     117
        SEP     R1
        LDI     HIGH (C0)
        PHI     RA
        LDI     LOW (C0)
        PLO     RA
        LDN     RA
        SMI     1
        PLO     RE
        LDI     117
        SEP     R1
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RE
        ADD
        ADI     1
        PLO     RE
        DEC     R8
        GLO     R8
        LBNZ    NG4
        GHI     RE
        ADI     1
        PHI     RE
        LDI     121
        SEP     R1
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        PLO     R8
NG5     DEC     RE
        LDI     116
        SEP     R1
        DEC     R8
        GLO     R8
        LBNZ    NG5
        DEC     RE
        LDI     120
        SEP     R1
        LDI     HIGH (TX34)
        PHI     RB
        LDI     LOW (TX34)
        PLO     RB
        LDI     HIGH (5889)
        PHI     RE
        LDI     LOW (5889)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (H)
        PHI     RA
        LDI     LOW (H)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        PLO     R9
        LDI     0
        PHI     R9
        PHI     RD
        PLO     RD
NG6     GLO     R9
        STR     R2
        GLO     RD
        ADD
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        DEC     R8
        GLO     R8
        LBNZ    NG6
        LDI     HIGH (NM)
        PHI     RA
        LDI     LOW (NM)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RD
        SM
        PLO     RD
        GHI     RD
        SMBI    0
        PHI     RD
        LDI     HIGH (LEFT)
        PHI     RA
        LDI     LOW (LEFT)
        PLO     RA
        GHI     RD
        STR     RA
        INC     RA
        GLO     RD
        STR     RA
        LDI     HIGH (FIRST)
        PHI     RA
        LDI     LOW (FIRST)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FL)
        PHI     RA
        LDI     LOW (FL)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FL+1)
        PHI     RA
        LDI     LOW (FL+1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SEC)
        PHI     RA
        LDI     LOW (SEC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (SEC+1)
        PHI     RA
        LDI     LOW (SEC+1)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FRC)
        PHI     RA
        LDI     LOW (FRC)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FACE)
        PHI     RA
        LDI     LOW (FACE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (BLINK)
        PHI     RA
        LDI     LOW (BLINK)
        PLO     RA
        LDI     20
        STR     RA
        LDI     HIGH (H)
        PHI     RA
        LDI     LOW (H)
        PLO     RA
        LDN     RA
        SHR
        PLO     R7
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        SHR
        PLO     R7
        LDI     HIGH (CURC)
        PHI     RA
        LDI     LOW (CURC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    CURPTR
        LDI     HIGH (EXPL)
        PHI     RA
        LDI     LOW (EXPL)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        STR     RA
        SEP     R4
        WORD    DRAWALL
        SEP     R4
        WORD    SHOWCNT
        SEP     R4
        WORD    SHOWTIM
        SEP     R4
        WORD    SHOWFACE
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
        WORD    FRAME
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    PY2
        LDI     HIGH (FIRST)
        PHI     RA
        LDI     LOW (FIRST)
        PLO     RA
        LDN     RA
        LBNZ    PY2
        LDI     HIGH (FRC)
        PHI     RA
        LDI     LOW (FRC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     60
        LBNZ    PY2
        STR     RA
        LDI     HIGH (SEC)
        PHI     RA
        LDI     LOW (SEC)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
        XRI     3
        LBNZ    PY1
        GLO     R8
        XRI     0E7H
        LBZ     PY2
PY1     INC     R8
        LDI     HIGH (SEC)
        PHI     RA
        LDI     LOW (SEC)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        SEP     R4
        WORD    SHOWTIM
PY2
        LDI     HIGH (BLINK)
        PHI     RA
        LDI     LOW (BLINK)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PY3
        LDI     18
        STR     RA
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        SEP     R4
        WORD    DRAWC
PY3
        SEP     R4
        WORD    GETKEY
        LBZ     PLAY
        PLO     R9
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        XRI     'M'
        LBNZ    PK1
        SEP     R4
        WORD    TOGSND
        LBR     PLAY
PK1     GLO     R9
        XRI     'N'
        LBZ     NEWGAME
        GLO     R9
        SMI     '1'
        LBNF    PK2
        SMI     3
        LBDF    PK2
        GLO     R9
        SMI     '1'
        PLO     R7
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     NEWGAME
PK2
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    PLAY
        GLO     R9
        XRI     K_UP
        LBNZ    MV35
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        LBZ     PLAY
        SMI     1
        STR     RA
        LBR     MOVED
MV35    NOP
        GLO     R9
        XRI     K_DOWN
        LBNZ    MV36
        LDI     HIGH (H)
        PHI     RA
        LDI     LOW (H)
        PLO     RA
        LDN     RA
        SMI     1
        STR     R2
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        XOR
        LBZ     PLAY
        LDI     HIGH (CURR)
        PHI     RA
        LDI     LOW (CURR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     MOVED
MV36    NOP
        GLO     R9
        XRI     K_LEFT
        LBNZ    MV37
        LDI     HIGH (CURC)
        PHI     RA
        LDI     LOW (CURC)
        PLO     RA
        LDN     RA
        LBZ     PLAY
        SMI     1
        STR     RA
        LBR     MOVED
MV37    NOP
        GLO     R9
        XRI     K_RIGHT
        LBNZ    MV38
        LDI     HIGH (W)
        PHI     RA
        LDI     LOW (W)
        PLO     RA
        LDN     RA
        SMI     1
        STR     R2
        LDI     HIGH (CURC)
        PHI     RA
        LDI     LOW (CURC)
        PLO     RA
        LDN     RA
        XOR
        LBZ     PLAY
        LDI     HIGH (CURC)
        PHI     RA
        LDI     LOW (CURC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     MOVED
MV38    NOP
        GLO     R9
        XRI     'F'
        LBZ     FLAG
        GLO     R9
        XRI     20H
        LBZ     DIG
        GLO     R9
        XRI     5FH
        LBZ     DIG
        GLO     R9
        XRI     'D'
        LBZ     DIG
        LBR     PLAY
MOVED
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        GLO     RB
        STXD
        GHI     RB
        STXD
        SEP     R4
        WORD    CURPTR
        IRX
        LDXA
        PHI     RB
        LDX
        PLO     RB
        SEP     R4
        WORD    DRAWC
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
        LDI     18
        STR     RA
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        SEP     R4
        WORD    DRAWC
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
        LDI     1
        SEP     R4
        WORD    SOUND
        LBR     PLAY
FLAG
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDN     RB
        ANI     20H
        LBNZ    PLAY
        LDN     RB
        ANI     40H
        LBZ     FG1
        LDN     RB
        XRI     0C0H
        STR     RB
        LDI     HIGH (FL+1)
        PHI     RA
        LDI     LOW (FL+1)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        DEC     RA
        LDN     RA
        SMBI    0
        STR     RA
        LBR     FG3
FG1     LDN     RB
        ANI     80H
        LBZ     FG2
        LDN     RB
        ANI     7FH
        STR     RB
        LBR     FG3
FG2     LDN     RB
        ORI     40H
        STR     RB
        LDI     HIGH (FL+1)
        PHI     RA
        LDI     LOW (FL+1)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        DEC     RA
        LDN     RA
        ADCI    0
        STR     RA
FG3
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        SEP     R4
        WORD    DRAWC
        SEP     R4
        WORD    SHOWCNT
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
        LDI     2
        SEP     R4
        WORD    SOUND
        LBR     PLAY
DIG
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDN     RB
        ANI     40H
        LBNZ    PLAY
        LDI     HIGH (FACE)
        PHI     RA
        LDI     LOW (FACE)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    SHOWFACE
        LDI     HIGH (BLON)
        PHI     RA
        LDI     LOW (BLON)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (FIRST)
        PHI     RA
        LDI     LOW (FIRST)
        PLO     RA
        LDN     RA
        LBZ     DG1
        SEP     R4
        WORD    PLACE
        LDI     HIGH (FIRST)
        PHI     RA
        LDI     LOW (FIRST)
        PLO     RA
        LDI     0
        STR     RA
DG1
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDN     RB
        ANI     20H
        LBZ     DG2
        SEP     R4
        WORD    CHORD
        LBR     DG3
DG2
        SEP     R4
        WORD    REVEAL
DG3
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDN     RA
        LBNZ    LOST
        LDI     HIGH (LEFT)
        PHI     RA
        LDI     LOW (LEFT)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        GHI     R8
        LBNZ    DG4
        GLO     R8
        LBZ     WON
DG4
        LDI     HIGH (1F88H)
        PHI     RC
        LDI     LOW (1F88H)
        PLO     RC
        LDI     2
        SEP     R4
        WORD    NOISE
        LDI     4
        SEP     R4
        WORD    WAITF
        LDI     HIGH (FACE)
        PHI     RA
        LDI     LOW (FACE)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    SHOWFACE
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
        LDI     18
        STR     RA
        LDI     HIGH (CURP)
        PHI     RA
        LDI     LOW (CURP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        SEP     R4
        WORD    DRAWC
        LBR     PLAY
LOST
        LDI     HIGH (FACE)
        PHI     RA
        LDI     LOW (FACE)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    SHOWFACE
        LDI     HIGH (BRD+64)
        PHI     RB
        LDI     LOW (BRD+64)
        PLO     RB
LS1     LDN     RB
        ANI     70H
        XRI     10H
        LBNZ    LS2
        LDN     RB
        ORI     20H
        STR     RB
LS2     INC     RB
        GHI     RB
        XRI     HIGH (BRD+576)
        LBNZ    LS1
        GLO     RB
        XRI     LOW (BRD+576)
        LBNZ    LS1
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    NOISE
        SEP     R4
        WORD    DRAWALL
        LDI     HIGH (TX39)
        PHI     RB
        LDI     LOW (TX39)
        PLO     RB
        LDI     HIGH (5632)
        PHI     RE
        LDI     LOW (5632)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     40
        SEP     R4
        WORD    WAITF
        LDI     HIGH (2F88H)
        PHI     RC
        LDI     LOW (2F88H)
        PLO     RC
        LDI     30
        SEP     R4
        WORD    NOISE
        LBR     PLAY
WON
        LDI     HIGH (STATE)
        PHI     RA
        LDI     LOW (STATE)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (FACE)
        PHI     RA
        LDI     LOW (FACE)
        PLO     RA
        LDI     2
        STR     RA
        SEP     R4
        WORD    SHOWFACE
        LDI     HIGH (BRD+64)
        PHI     RB
        LDI     LOW (BRD+64)
        PLO     RB
WO1     LDN     RB
        ANI     70H
        XRI     10H
        LBNZ    WO2
        LDN     RB
        ORI     40H
        STR     RB
WO2     INC     RB
        GHI     RB
        XRI     HIGH (BRD+576)
        LBNZ    WO1
        GLO     RB
        XRI     LOW (BRD+576)
        LBNZ    WO1
        LDI     HIGH (NM)
        PHI     RA
        LDI     LOW (NM)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (FL)
        PHI     RA
        LDI     LOW (FL)
        PLO     RA
        LDI     0
        STR     RA
        INC     RA
        LDX
        STR     RA
        SEP     R4
        WORD    DRAWALL
        SEP     R4
        WORD    SHOWCNT
        LDI     HIGH (LEVEL)
        PHI     RA
        LDI     LOW (LEVEL)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW BEST
        PLO     RA
        LDI     HIGH BEST
        ADCI    0
        PHI     RA
        GHI     RA
        PHI     RB
        GLO     RA
        PLO     RB
        LDI     HIGH (SEC)
        PHI     RA
        LDI     LOW (SEC)
        PLO     RA
        LDA     RA
        PHI     R8
        LDN     RA
        PLO     R8
        LDA     RB
        STR     R2
        GHI     R8
        SD
        LBNZ    WO3
        LDN     RB
        STR     R2
        GLO     R8
        SD
WO3     LBNF    WO4
        LBZ     WO4
        DEC     RB
        GHI     R8
        STR     RB
        INC     RB
        GLO     R8
        STR     RB
        LDI     HIGH (TX40)
        PHI     RB
        LDI     LOW (TX40)
        PLO     RB
        LDI     HIGH (5632)
        PHI     RE
        LDI     LOW (5632)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LBR     WO5
WO4
        LDI     HIGH (TX41)
        PHI     RB
        LDI     LOW (TX41)
        PLO     RB
        LDI     HIGH (5632)
        PHI     RE
        LDI     LOW (5632)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
WO5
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
        LDI     16
        SEP     R4
        WORD    SOUND
        LDI     17
        SEP     R4
        WORD    WAITF
        LBR     PLAY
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
NTAB    BYTE    002H, 003H, 004H, 085H, 086H, 087H, 008H, 089H, 08AH
OFFT    BYTE    0FFH, 0DFH, 0FFH, 0E0H, 0FFH, 0E1H, 0FFH, 0FFH, 000H, 001H, 000H, 01FH, 000H, 020H, 000H, 021H
LEDT    BYTE    091H, 092H, 093H, 094H, 095H, 096H, 097H, 098H, 099H, 09AH, 09BH, 09CH, 09DH, 09EH, 09FH, 0DBH
        BYTE    0DCH, 0DDH, 0DEH, 0DFH, 0E2H, 0E3H, 0E0H, 0E1H
FACT    BYTE    0E4H, 0E5H, 0E6H, 0E7H, 0E8H, 0E9H, 0EAH, 0EBH, 0ECH, 0EDH, 0EEH, 0EFH, 0F0H, 0F1H, 0F2H, 0F3H
LEVT    BYTE    009H, 009H, 00AH, 008H, 010H, 010H, 028H, 005H, 01EH, 010H, 063H, 005H
TX5      TEXT    "M I N E F I E L D"
        BYTE    0
TX6      TEXT    "CLEAR THE FIELD WITHOUT SETTING OFF"
        BYTE    0
TX7      TEXT    "A MINE. EACH NUMBER TELLS HOW MANY"
        BYTE    0
TX8      TEXT    "MINES TOUCH ITS SQUARE."
        BYTE    0
TX9      TEXT    "1  BEGINNER      9 X  9  10"
        BYTE    0
TX10     TEXT    "2  INTERMEDIATE 16 X 16  40"
        BYTE    0
TX11     TEXT    "3  EXPERT       30 X 16  99"
        BYTE    0
TX12     TEXT    "MINES"
        BYTE    0
TX13     TEXT    "ARROWS  MOVE     SPACE  DIG / CLEAR"
        BYTE    0
TX14     TEXT    "F       FLAG / ?  N      NEW GAME"
        BYTE    0
TX15     TEXT    "1 2 3   LEVEL     M      SOUND"
        BYTE    0
TX16     TEXT    "ESC     TITLE / BACK TO BASIC"
        BYTE    0
TX17     TEXT    "SPACE  START"
        BYTE    0
TX18     TEXT    "BEST"
        BYTE    0
TX21     TEXT    "---"
        BYTE    0
TX24     TEXT    "---"
        BYTE    0
TX27     TEXT    "---"
        BYTE    0
TX34     TEXT    "ARROWS MOVE SPACE DIG F FLAG N NEW"
        BYTE    0
TX39     TEXT    "   BOOM!   N = NEW GAME   ESC = TITLE   "
        BYTE    0
TX40     TEXT    "CLEARED! A NEW BEST TIME.  N = NEW GAME "
        BYTE    0
TX41     TEXT    "     FIELD CLEARED!   N = NEW GAME      "
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0FEH, 07EH, 07EH, 07EH, 07EH, 07EH, 07EH, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 041H, 0C4H, 0CCH, 0C4H, 0C4H, 0C4H, 0C4H, 0CEH, 0C0H
        BYTE    08EH, 091H, 081H, 082H, 084H, 088H, 09FH, 080H, 01FH, 002H, 004H, 002H, 001H, 011H, 00EH, 000H
        BYTE    042H, 046H, 04AH, 052H, 05FH, 042H, 042H, 040H, 09FH, 090H, 09EH, 081H, 081H, 091H, 08EH, 080H
        BYTE    046H, 048H, 050H, 05EH, 051H, 051H, 04EH, 040H, 0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0C8H, 0C8H, 0C0H
        BYTE    0CEH, 0D1H, 0D1H, 0CEH, 0D1H, 0D1H, 0CEH, 0C0H, 008H, 018H, 038H, 018H, 008H, 0C8H, 0DCH, 000H
        BYTE    09CH, 0A2H, 082H, 08CH, 088H, 000H, 088H, 000H, 0C8H, 0FEH, 0DCH, 0FFH, 0DCH, 0FEH, 0C8H, 000H
        BYTE    03FH, 02BH, 037H, 023H, 037H, 02BH, 03FH, 000H, 022H, 014H, 008H, 014H, 022H, 000H, 000H, 000H
        BYTE    0BFH, 0A1H, 0A1H, 0A1H, 0A1H, 0A1H, 0BFH, 080H, 000H, 01CH, 022H, 022H, 022H, 022H, 022H, 000H
        BYTE    022H, 022H, 022H, 022H, 022H, 01CH, 000H, 000H, 000H, 000H, 002H, 002H, 002H, 002H, 002H, 000H
        BYTE    002H, 002H, 002H, 002H, 002H, 000H, 000H, 000H, 000H, 01CH, 002H, 002H, 002H, 002H, 002H, 01CH
        BYTE    020H, 020H, 020H, 020H, 020H, 01CH, 000H, 000H, 000H, 01CH, 002H, 002H, 002H, 002H, 002H, 01CH
        BYTE    002H, 002H, 002H, 002H, 002H, 01CH, 000H, 000H, 000H, 000H, 022H, 022H, 022H, 022H, 022H, 01CH
        BYTE    002H, 002H, 002H, 002H, 002H, 000H, 000H, 000H, 000H, 01CH, 020H, 020H, 020H, 020H, 020H, 01CH
        BYTE    002H, 002H, 002H, 002H, 002H, 01CH, 000H, 000H, 000H, 01CH, 020H, 020H, 020H, 020H, 020H, 01CH
        BYTE    022H, 022H, 022H, 022H, 022H, 01CH, 000H, 000H, 000H, 01CH, 002H, 002H, 002H, 002H, 002H, 000H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 002H, 002H, 002H, 002H, 002H, 000H, 000H, 000H
        BYTE    000H, 01CH, 022H, 022H, 022H, 022H, 022H, 01CH, 022H, 022H, 022H, 022H, 022H, 01CH, 000H, 000H
        BYTE    000H, 01CH, 022H, 022H, 022H, 022H, 022H, 01CH, 002H, 002H, 002H, 002H, 002H, 01CH, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 01CH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    080H, 080H, 080H, 087H, 088H, 092H, 090H, 090H, 080H, 080H, 080H, 0B8H, 084H, 092H, 082H, 082H
        BYTE    094H, 093H, 088H, 087H, 080H, 080H, 080H, 080H, 08AH, 0B2H, 084H, 0B8H, 080H, 080H, 080H, 080H
        BYTE    080H, 080H, 080H, 087H, 088H, 092H, 090H, 091H, 080H, 080H, 080H, 0B8H, 084H, 092H, 082H, 0A2H
        BYTE    092H, 091H, 088H, 087H, 080H, 080H, 080H, 080H, 092H, 0A2H, 084H, 0B8H, 080H, 080H, 080H, 080H
        BYTE    080H, 080H, 080H, 087H, 088H, 097H, 096H, 090H, 080H, 080H, 080H, 0B8H, 084H, 0BAH, 09AH, 082H
        BYTE    094H, 093H, 088H, 087H, 080H, 080H, 080H, 080H, 08AH, 0B2H, 084H, 0B8H, 080H, 080H, 080H, 080H
        BYTE    080H, 080H, 080H, 087H, 088H, 095H, 092H, 095H, 080H, 080H, 080H, 0B8H, 084H, 094H, 091H, 094H
        BYTE    090H, 093H, 08AH, 087H, 080H, 080H, 080H, 080H, 082H, 0B2H, 094H, 0B8H, 080H, 080H, 080H, 080H
        BYTE    0C0H, 0C0H, 0C0H, 0FFH, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H, 0C4H
        BYTE    0C0H, 0C0H, 0C0H, 0C7H, 0C4H, 0C4H, 0C4H, 0C4H, 0C0H, 0C0H, 0C0H, 0FCH, 0C4H, 0C4H, 0C4H, 0C4H
        BYTE    0C4H, 0C4H, 0C4H, 0C7H, 0C0H, 0C0H, 0C0H, 0C0H, 0C4H, 0C4H, 0C4H, 0FCH, 0C0H, 0C0H, 0C0H, 0C0H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
        END

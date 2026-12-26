;=====================================================================
; DF.ASM - JUMPMAN for the COMX-35 (1802 machine code, A18 syntax)
; Level layouts from the owner's C64 Jumpman disk; all code, graphics and sound new.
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
MAP     EQU     09400H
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
LVL     EQU     0AA1AH
STLV    EQU     0AA1BH
LIVES   EQU     0AA1CH
SC      EQU     0AA1DH
HI      EQU     0AA23H
BON     EQU     0AA29H
BONT    EQU     0AA2DH
BLEFT   EQU     0AA2EH
CTP     EQU     0AA2FH
TRIGP   EQU     0AA31H
DRAWNOW EQU     0AA33H
DCOL    EQU     0AA34H
SR      EQU     0AA35H
SCOL    EQU     0AA36H
B100    EQU     0AA37H
NW      EQU     0AA38H
NF      EQU     0AA39H
NFL     EQU     0AA3AH
NBUL    EQU     0AA3BH
FLAGS   EQU     0AA3CH
SPOTS   EQU     0AA3DH
MR      EQU     0AA4DH
MC      EQU     0AA4EH
MST     EQU     0AA4FH
MT      EQU     0AA50H
MDIR    EQU     0AA51H
DIRT    EQU     0AA52H
MANIM   EQU     0AA53H
JREQ    EQU     0AA54H
JI      EQU     0AA55H
JDIR    EQU     0AA56H
PEAK    EQU     0AA57H
FALLN   EQU     0AA58H
OMR     EQU     0AA59H
OMC     EQU     0AA5AH
TCOL    EQU     0AA5BH
TROW    EQU     0AA5CH
DEAD    EQU     0AA5DH
PAUSE   EQU     0AA5EH
BR      EQU     0AA5FH
BC      EQU     0AA60H
KEY     EQU     0AA61H
SLK     EQU     0AA62H
ESPD    EQU     0AA63H
E_T     EQU     0AA64H
E_R     EQU     0AA65H
E_C     EQU     0AA66H
E_DR    EQU     0AA67H
E_DC    EQU     0AA68H
E_TM    EQU     0AA69H
E_WT    EQU     0AA6AH
E_AN    EQU     0AA6BH
EOR     EQU     0AA6CH
EOC     EQU     0AA6DH
SLOTN   EQU     0AA6EH
SLOTP   EQU     0AA6FH
SLOTS   EQU     0AA71H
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
MAPADR  GHI     RE
        SHL
        ADI     LOW MAPROW
        PLO     RA
        LDI     HIGH MAPROW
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
CELL    GHI     RE
        SMI     23
        LBDF    CELZ
        GLO     RE
        SMI     40
        LBDF    CELZ
        SEP     R4
        WORD    MAPADR
        LDN     RA
        SEP     R5
CELZ    LDI     0
        SEP     R5
DRAWC   GHI     RE
        SMI     23
        LBDF    DCX
        GLO     RE
        SMI     40
        LBDF    DCX
        SEP     R4
        WORD    MAPADR
        LDN     RA
        ANI     7FH
        STR     R2
        LDI     HIGH (CTP)
        PHI     RA
        LDI     LOW (CTP)
        PLO     RA
        LDA     RA
        PHI     RD
        LDN     RA
        PLO     RD
        GLO     RD
        ADD
        PLO     RD
        GHI     RD
        ADCI    0
        PHI     RD
        LDN     RD
        PLO     RF
        LDI     1
        PHI     R7
        GLO     RF
        SEP     R1
DCX     SEP     R5
DRAWMAP
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (0)
        PHI     RE
        LDI     LOW (0)
        PLO     RE
DM1
        SEP     R4
        WORD    DRAWC
        INC     RE
        GLO     RE
        XRI     40
        LBNZ    DM1
        PLO     RE
        GHI     RE
        ADI     1
        PHI     RE
        XRI     23
        LBNZ    DM1
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
APPLY   LDA     RB
        PLO     R9
        XRI     0FFH
        LBZ     APX
        GLO     R9
        XRI     10
        LBNZ    AP1
        LDA     RB
        PHI     RE
        LDA     RB
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     40H
        LBNZ    AP0
        LDI     HIGH (BLEFT)
        PHI     RA
        LDI     LOW (BLEFT)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
AP0
        SEP     R4
        WORD    MAPADR
        LDN     RA
        ORI     40H
        STR     RA
        SEP     R4
        WORD    APDRAW
        LBR     APPLY
AP1     LDA     RB
        PLO     R8
        LDA     RB
        PHI     R8
        LDA     RB
        PLO     RF
        GLO     R9
        GLO     R9
        ADI     LOW PDY
        PLO     RA
        LDI     HIGH PDY
        ADCI    0
        PHI     RA
        LDN     RA
        PHI     R9
        XRI     0FFH
        LBNZ    AP2
        LDA     RB
        PHI     R9
AP2
        GLO     R9
        ADI     LOW PDC
        PLO     RA
        LDI     HIGH PDC
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (DCOL)
        PHI     RA
        LDI     LOW (DCOL)
        PLO     RA
        GLO     R7
        STR     RA
AP3     GHI     R8
        ADI     2
        SHR
        SHR
        SHR
        PHI     RE
        GLO     R8
        PLO     RE
        SEP     R4
        WORD    CELL
        GHI     RE
        SMI     23
        LBDF    AP9
        GLO     RE
        SMI     40
        LBDF    AP9
        GLO     R9
        SMI     4
        LBDF    AP4
        GHI     R8
        ADI     2
        ANI     7
        SHR
        STR     R2
        LDN     RA
        ANI     78H
        OR
        ORI     4
        STR     RA
        LBR     AP8
AP4     GLO     R9
        SMI     7
        LBDF    AP5
        LDN     RA
        ANI     78H
        STR     RA
        LBR     AP8
AP5     GLO     R9
        XRI     7
        LBNZ    AP6
        LDN     RA
        ORI     8
        STR     RA
        INC     RA
        GLO     RE
        XRI     39
        LBZ     AP8
        LDN     RA
        ORI     10H
        STR     RA
        LBR     AP8
AP6     GLO     R9
        XRI     8
        LBNZ    AP7
        LDN     RA
        ANI     77H
        STR     RA
        INC     RA
        GLO     RE
        XRI     39
        LBZ     AP8
        LDN     RA
        ANI     6FH
        STR     RA
        LBR     AP8
AP7     GLO     R9
        XRI     9
        LBNZ    AP7B
        LDN     RA
        ORI     20H
        STR     RA
        LBR     AP8
AP7B    LDN     RA
        ANI     5FH
        STR     RA
AP8
        SEP     R4
        WORD    APDRAW
        GLO     R9
        SMI     7
        LBNF    AP9
        SMI     2
        LBDF    AP9
        INC     RE
        GLO     RE
        XRI     40
        LBZ     AP9
        SEP     R4
        WORD    APDRAW
AP9     GHI     R9
        STR     R2
        GHI     R8
        ADD
        PHI     R8
        LDI     HIGH (DCOL)
        PHI     RA
        LDI     LOW (DCOL)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     R8
        ADD
        PLO     R8
        DEC     RF
        GLO     RF
        LBNZ    AP3
        LBR     APPLY
APX     SEP     R5
APDRAW
        LDI     HIGH (DRAWNOW)
        PHI     RA
        LDI     LOW (DRAWNOW)
        PLO     RA
        LDN     RA
        LBZ     APD1
        GLO     RF
        STXD
        SEP     R4
        WORD    DRAWC
        IRX
        LDX
        PLO     RF
APD1    SEP     R5
SKIPP   LDA     RB
        PLO     R9
        XRI     0FFH
        LBZ     SKX
        GLO     R9
        ADI     LOW PLEN
        PLO     RA
        LDI     HIGH PLEN
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R9
SK1     INC     RB
        DEC     R9
        GLO     R9
        LBNZ    SK1
        LBR     SKIPP
SKX     SEP     R5
LDBLK   LDA     RB
        STR     RD
        INC     RD
        DEC     RE
        GLO     RE
        LBNZ    LDBLK
        SEP     R5
LOADLV
        LDI     HIGH (MAP)
        PHI     RD
        LDI     LOW (MAP)
        PLO     RD
        LDI     HIGH (960)
        PHI     RE
        LDI     LOW (960)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (BLEFT)
        PHI     RA
        LDI     LOW (BLEFT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DRAWNOW)
        PHI     RA
        LDI     LOW (DRAWNOW)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW LVTAB
        PLO     RA
        LDI     HIGH LVTAB
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        LDI     HIGH (SR)
        PHI     RD
        LDI     LOW (SR)
        PLO     RD
        LDI     HIGH (8)
        PHI     RE
        LDI     LOW (8)
        PLO     RE
        SEP     R4
        WORD    LDBLK
        LDI     HIGH (NW)
        PHI     RA
        LDI     LOW (NW)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (NFL)
        PHI     RA
        LDI     LOW (NFL)
        PLO     RA
        LDN     RA
        ADD
        SHL
        LBZ     LL1
        PLO     RE
        LDI     HIGH (SPOTS)
        PHI     RD
        LDI     LOW (SPOTS)
        PLO     RD
        SEP     R4
        WORD    LDBLK
LL1
        SEP     R4
        WORD    APPLY
        LDI     HIGH (TRIGP)
        PHI     RA
        LDI     LOW (TRIGP)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        LDI     HIGH (FLAGS)
        PHI     RA
        LDI     LOW (FLAGS)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    LL2
        LDI     HIGH (CTAB0)
        PHI     RB
        LDI     LOW (CTAB0)
        PLO     RB
        LBR     LL3
LL2
        LDI     HIGH (CTAB1)
        PHI     RB
        LDI     LOW (CTAB1)
        PLO     RB
LL3
        LDI     HIGH (CTP)
        PHI     RA
        LDI     LOW (CTP)
        PLO     RA
        GHI     RB
        STR     RA
        INC     RA
        GLO     RB
        STR     RA
        LDI     HIGH (B100)
        PHI     RA
        LDI     LOW (B100)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     0
        PHI     R8
LL4     GLO     R8
        SMI     10
        LBNF    LL5
        PLO     R8
        GHI     R8
        ADI     1
        PHI     R8
        LBR     LL4
LL5
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        GHI     R8
        STR     RA
        INC     RA
        GLO     R8
        STR     RA
        INC     RA
        LDI     0
        STR     RA
        INC     RA
        STR     RA
        LDI     HIGH (BONT)
        PHI     RA
        LDI     LOW (BONT)
        PLO     RA
        LDI     30
        STR     RA
        SEP     R5
INCD    LDN     RA
        ADI     1
        STR     RA
        SMI     10
        LBNF    IDX
        STR     RA
        GLO     RA
        STR     R2
        GLO     RB
        XOR
        LBZ     IDX
        DEC     RA
        LBR     INCD
IDX     SEP     R5
ADD100
        LDI     HIGH (SC)
        PHI     RB
        LDI     LOW (SC)
        PLO     RB
        LDI     HIGH (SC+3)
        PHI     RA
        LDI     LOW (SC+3)
        PLO     RA
        SEP     R4
        WORD    INCD
        SEP     R5
ADD10
        LDI     HIGH (SC)
        PHI     RB
        LDI     LOW (SC)
        PLO     RB
        LDI     HIGH (SC+4)
        PHI     RA
        LDI     LOW (SC+4)
        PLO     RA
        SEP     R4
        WORD    INCD
        SEP     R5
DEC10
        LDI     HIGH (BON)
        PHI     RA
        LDI     LOW (BON)
        PLO     RA
        LDA     RA
        STR     R2
        LDA     RA
        OR
        STR     R2
        LDN     RA
        OR
        LBZ     DCZ
        LDN     RA
        SMI     1
        STR     RA
        LBDF    DC1
        LDI     9
        STR     RA
        DEC     RA
        LDN     RA
        SMI     1
        STR     RA
        LBDF    DC1
        LDI     9
        STR     RA
        DEC     RA
        LDN     RA
        SMI     1
        STR     RA
DC1     LDI     1
        SEP     R5
DCZ     LDI     0
        SEP     R5
PRDIG   LDA     RB
        ADI     0B0H
        SEP     R1
        INC     RE
        DEC     R8
        GLO     R8
        LBNZ    PRDIG
        SEP     R5
STATUS
        LDI     HIGH (TX1)
        PHI     RB
        LDI     LOW (TX1)
        PLO     RB
        LDI     HIGH (5888)
        PHI     RE
        LDI     LOW (5888)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX2)
        PHI     RB
        LDI     LOW (TX2)
        PLO     RB
        LDI     HIGH (5902)
        PHI     RE
        LDI     LOW (5902)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX3)
        PHI     RB
        LDI     LOW (TX3)
        PLO     RB
        LDI     HIGH (5909)
        PHI     RE
        LDI     LOW (5909)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX4)
        PHI     RB
        LDI     LOW (TX4)
        PLO     RB
        LDI     HIGH (5918)
        PHI     RE
        LDI     LOW (5918)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
SHOWSC
        LDI     HIGH (SC)
        PHI     RB
        LDI     LOW (SC)
        PLO     RB
        LDI     HIGH (5894)
        PHI     RE
        LDI     LOW (5894)
        PLO     RE
        LDI     6
        PLO     R8
        SEP     R4
        WORD    PRDIG
        SEP     R5
SHOWMEN
        LDI     HIGH (5906)
        PHI     RE
        LDI     LOW (5906)
        PLO     RE
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        ADI     0B0H
        SEP     R1
        SEP     R5
SHOWLV
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     R8
        LDI     0
        PHI     R8
SL1     GLO     R8
        SMI     10
        LBNF    SL2
        PLO     R8
        GHI     R8
        ADI     1
        PHI     R8
        LBR     SL1
SL2
        LDI     HIGH (5915)
        PHI     RE
        LDI     LOW (5915)
        PLO     RE
        GHI     R8
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     R8
        ADI     0B0H
        SEP     R1
        SEP     R5
SHOWBON
        LDI     HIGH (BON)
        PHI     RB
        LDI     LOW (BON)
        PLO     RB
        LDI     HIGH (5924)
        PHI     RE
        LDI     LOW (5924)
        PLO     RE
        LDI     4
        PLO     R8
        SEP     R4
        WORD    PRDIG
        SEP     R5
SLOTIN
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW SLOTS
        PLO     RA
        LDI     HIGH SLOTS
        ADCI    0
        PHI     RA
        GLO     RA
        PLO     RC
        GHI     RA
        PHI     RC
        LDI     HIGH (E_T)
        PHI     RD
        LDI     LOW (E_T)
        PLO     RD
        LDI     HIGH (8)
        PHI     RE
        LDI     LOW (8)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        SEP     R5
SLOTOUT
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW SLOTS
        PLO     RA
        LDI     HIGH SLOTS
        ADCI    0
        PHI     RA
        GLO     RA
        PLO     RD
        GHI     RA
        PHI     RD
        LDI     HIGH (E_T)
        PHI     RC
        LDI     LOW (E_T)
        PLO     RC
        LDI     HIGH (8)
        PHI     RE
        LDI     LOW (8)
        PLO     RE
        SEP     R4
        WORD    COPYMEM
        SEP     R5
INITOBJ
        LDI     HIGH (SLOTS)
        PHI     RD
        LDI     LOW (SLOTS)
        PLO     RD
        LDI     HIGH (72)
        PHI     RE
        LDI     LOW (72)
        PLO     RE
        LDI     0
        SEP     R4
        WORD    FILL
        LDI     HIGH (SLOTS)
        PHI     RB
        LDI     LOW (SLOTS)
        PLO     RB
        LDI     HIGH (SPOTS)
        PHI     RC
        LDI     LOW (SPOTS)
        PLO     RC
        LDI     HIGH (NW)
        PHI     RA
        LDI     LOW (NW)
        PLO     RA
        LDN     RA
        PLO     R8
        LBZ     IO2
IO1     LDI     1
        STR     RB
        INC     RB
        LDA     RC
        STR     RB
        INC     RB
        LDA     RC
        STR     RB
        INC     RB
        LDI     0
        STR     RB
        INC     RB
        GLO     R8
        ANI     1
        LBZ     IO1A
        LDI     1
        LBR     IO1B
IO1A    LDI     0FFH
IO1B    STR     RB
        INC     RB
        LDI     10
        STR     RB
        INC     RB
        LDI     60
        STR     RB
        INC     RB
        LDI     0
        STR     RB
        INC     RB
        DEC     R8
        GLO     R8
        LBNZ    IO1
IO2
        LDI     HIGH (NFL)
        PHI     RA
        LDI     LOW (NFL)
        PLO     RA
        LDN     RA
        PLO     R8
        LBZ     IO4
IO3     LDI     3
        STR     RB
        INC     RB
        LDA     RC
        STR     RB
        INC     RB
        LDA     RC
        STR     RB
        INC     RB
        GLO     R8
        ANI     1
        LBZ     IO3A
        LDI     1
        LBR     IO3B
IO3A    LDI     0FFH
IO3B    STR     RB
        INC     RB
        STR     RB
        INC     RB
        LDI     7
        STR     RB
        INC     RB
        LDI     60
        STR     RB
        INC     RB
        LDI     0
        STR     RB
        INC     RB
        DEC     R8
        GLO     R8
        LBNZ    IO3
IO4
        LDI     HIGH (NF)
        PHI     RA
        LDI     LOW (NF)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     2
        PHI     R8
        SEP     R4
        WORD    IOW
        LDI     HIGH (NBUL)
        PHI     RA
        LDI     LOW (NBUL)
        PLO     RA
        LDN     RA
        PLO     R8
        LDI     4
        PHI     R8
        SEP     R4
        WORD    IOW
        SEP     R5
IOW     GLO     R8
        LBZ     IOWX
        GHI     R8
        STR     RB
        INC     RB
        LDI     0FFH
        STR     RB
        INC     RB
        INC     RB
        INC     RB
        INC     RB
        LDI     1
        STR     RB
        INC     RB
        GLO     R8
        SHL
        SHL
        SHL
        SHL
        SHL
        ADI     40
        STR     RB
        INC     RB
        INC     RB
        DEC     R8
        LBR     IOW
IOWX    SEP     R5
ECHAR
        LDI     HIGH (E_T)
        PHI     RA
        LDI     LOW (E_T)
        PLO     RA
        LDN     RA
        SHL
        PLO     R9
        LDI     HIGH (E_AN)
        PHI     RA
        LDI     LOW (E_AN)
        PLO     RA
        LDN     RA
        ANI     1
        STR     R2
        GLO     R9
        ADD
        PLO     R9
        GLO     R9
        ADI     LOW ECHT
        PLO     RA
        LDI     HIGH ECHT
        ADCI    0
        PHI     RA
        LDN     RA
        SEP     R5
UPDOBJ
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDI     0
        STR     RA
UO1
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDN     RA
        SHL
        SHL
        SHL
        ADI     LOW SLOTS
        PLO     RA
        LDI     HIGH SLOTS
        ADCI    0
        PHI     RA
        LDN     RA
        LBZ     UONX
        GLO     RA
        ADI     6
        PLO     RB
        GHI     RA
        ADCI    0
        PHI     RB
        LDN     RB
        LBZ     UOF2
        SMI     1
        STR     RB
        LBNZ    UONX
        LBR     UOF3
UOF2    DEC     RB
        LDN     RB
        SMI     1
        STR     RB
        LBNZ    UONX
UOF3
        LDI     HIGH (TMPB)
        PHI     RA
        LDI     LOW (TMPB)
        PLO     RA
        LDN     RA
        LBZ     UOF4
        LDI     1
        STR     RB
        LBR     UONX
UOF4    LDI     1
        STR     RA
UOFULL
        SEP     R4
        WORD    SLOTIN
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        XRI     0FFH
        LBNZ    UOMOVE
        SEP     R4
        WORD    SPAWN
        LBR     UODR
UOMOVE
        LDI     HIGH (E_T)
        PHI     RA
        LDI     LOW (E_T)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW SPDT
        PLO     RA
        LDI     HIGH SPDT
        ADCI    0
        PHI     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (E_TM)
        PHI     RA
        LDI     LOW (E_TM)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (EOR)
        PHI     RA
        LDI     LOW (EOR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (EOC)
        PHI     RA
        LDI     LOW (EOC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (E_AN)
        PHI     RA
        LDI     LOW (E_AN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (E_T)
        PHI     RA
        LDI     LOW (E_T)
        PLO     RA
        LDN     RA
        XRI     1
        LBZ     WALK
        XRI     3
        LBZ     FALLO
        XRI     1
        LBZ     FLY
BULL
        LDI     HIGH (E_DR)
        PHI     RA
        LDI     LOW (E_DR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        SMI     23
        LBDF    HIDE
        LDI     HIGH (E_DC)
        PHI     RA
        LDI     LOW (E_DC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        SMI     40
        LBDF    HIDE
        LBR     UOMV
HIDE
        SEP     R4
        WORD    ERASEO
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     3FH
        ADI     30
        PLO     R7
        LDI     HIGH (E_WT)
        PHI     RA
        LDI     LOW (E_WT)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     UOST
FALLO
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     22
        LBDF    HIDE
        LBR     UOMV
FLY
        LDI     HIGH (E_DR)
        PHI     RA
        LDI     LOW (E_DR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        SMI     2
        LBNF    FY1
        LDN     RA
        SMI     21
        LBNF    FY2
FY1
        LDI     HIGH (E_DR)
        PHI     RA
        LDI     LOW (E_DR)
        PLO     RA
        LDN     RA
        SDI     0
        STR     RA
FY2
        LDI     HIGH (E_DC)
        PHI     RA
        LDI     LOW (E_DC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDN     RA
        ADD
        STR     RA
        SMI     2
        LBNF    FY3
        LDN     RA
        SMI     38
        LBNF    UOMV
FY3
        LDI     HIGH (E_DC)
        PHI     RA
        LDI     LOW (E_DC)
        PLO     RA
        LDN     RA
        SDI     0
        STR     RA
        LBR     UOMV
WALK
        LDI     HIGH (E_DC)
        PHI     RA
        LDI     LOW (E_DC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     1
        LBNF    WTURN
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        SMI     39
        LBDF    WTURN
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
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
        WORD    CELLTR
        ANI     4
        LBZ     WK2
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    CELLTR
        ANI     4
        LBNZ    WTURN
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     WKOK
WK2
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    CELLTR
        ANI     4
        LBNZ    WKOK
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    CELLTR
        ANI     4
        LBZ     WTURN
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     WKOK
WTURN
        LDI     HIGH (E_DC)
        PHI     RA
        LDI     LOW (E_DC)
        PLO     RA
        LDN     RA
        SDI     0
        STR     RA
        LBR     UOMV
WKOK
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        GLO     R7
        STR     RA
UOMV
        SEP     R4
        WORD    ERASEO
UODR
        SEP     R4
        WORD    DRAWO
        SEP     R4
        WORD    HITO
UOST
        SEP     R4
        WORD    SLOTOUT
UONX
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     9
        LBNZ    UO1
        SEP     R5
CELLTR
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
        WORD    CELL
        SEP     R5
ERASEO
        LDI     HIGH (EOR)
        PHI     RA
        LDI     LOW (EOR)
        PLO     RA
        LDN     RA
        PHI     RE
        SMI     23
        LBDF    ERX
        LDI     HIGH (EOC)
        PHI     RA
        LDI     LOW (EOC)
        PLO     RA
        LDN     RA
        PLO     RE
        SMI     40
        LBDF    ERX
        LDI     0
        SEP     R1
ERX     SEP     R5
DRAWO
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        PHI     RE
        SMI     23
        LBDF    ERX
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDN     RA
        PLO     RE
        SMI     40
        LBDF    ERX
        SEP     R4
        WORD    ECHAR
        SEP     R1
        SEP     R5
HITO
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDN     RA
        XRI     4
        LBZ     HOX
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    HOX
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    HOX
        SEP     R4
        WORD    KILL
HOX     SEP     R5
SPAWN
        LDI     HIGH (E_T)
        PHI     RA
        LDI     LOW (E_T)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    SPB
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (EOR)
        PHI     RA
        LDI     LOW (EOR)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     SPF1
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        LBR     SPF2
SPF1
        SEP     R4
        WORD    RAND
        ANI     1FH
        ADI     4
SPF2
        PLO     R7
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (E_TM)
        PHI     RA
        LDI     LOW (E_TM)
        PLO     RA
        LDI     4
        STR     RA
        SEP     R5
SPB
        LDI     HIGH (EOR)
        PHI     RA
        LDI     LOW (EOR)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (E_TM)
        PHI     RA
        LDI     LOW (E_TM)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     1
        LBZ     SPB2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (E_DR)
        PHI     RA
        LDI     LOW (E_DR)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    RAND
        ANI     2
        LBZ     SPB1
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (E_DC)
        PHI     RA
        LDI     LOW (E_DC)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R5
SPB1
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDI     39
        STR     RA
        LDI     HIGH (E_DC)
        PHI     RA
        LDI     LOW (E_DC)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R5
SPB2
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (E_DR)
        PHI     RA
        LDI     LOW (E_DR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (E_DC)
        PHI     RA
        LDI     LOW (E_DC)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
MOVED
        LDI     HIGH (MANIM)
        PHI     RA
        LDI     LOW (MANIM)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    BOMBCHK
        SEP     R4
        WORD    HITALL
        SEP     R5
MANSTEP
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDN     RA
        LBZ     MS0
        SMI     1
        STR     RA
        LBZ     MS0
        SEP     R5
MS0
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OMR)
        PHI     RA
        LDI     LOW (OMR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OMC)
        PHI     RA
        LDI     LOW (OMC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDN     RA
        LBZ     STAND
        XRI     1
        LBZ     CLIMB
        XRI     3
        LBZ     JUMP
        XRI     1
        LBZ     FALL
        SEP     R5
STAND
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBNZ    ST1
        LBR     STFALL
ST1
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDN     RA
        LBNZ    STJUMP
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        XRI     K_RIGHT
        LBZ     STR_
        XRI     7
        LBZ     STL_
        XRI     6
        LBZ     STU
        XRI     7
        LBZ     STD
        SEP     R5
STR_
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     STW
STL_
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDI     255
        STR     RA
STW
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     40
        LBDF    STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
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
        WORD    CELL
        ANI     4
        LBZ     SW2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     255
        PHI     RE
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     4
        LBNZ    STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     SWOK
SW2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBNZ    SWOK
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBZ     SW3
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     SWOK
SW3
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (FALLN)
        PHI     RA
        LDI     LOW (FALLN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    MOVED
        SEP     R5
SWOK
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     6
        STR     RA
        SEP     R4
        WORD    STEPSND
        SEP     R4
        WORD    MOVED
STNO    SEP     R5
STU
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     255
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBZ     STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBNZ    STU1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     255
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     24
        LBZ     STNO
STU1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
STCL
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     7
        STR     RA
        SEP     R4
        WORD    MOVED
        SEP     R5
STD
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBZ     STD2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     4
        LBZ     STD1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBZ     STD2
STD1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     STCL
STD2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     4
        LBZ     STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBNZ    STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     32
        LBZ     STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     STCL
STFALL
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (FALLN)
        PHI     RA
        LDI     LOW (FALLN)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R5
STJUMP
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     2
        STR     RA
        LDI     HIGH (JI)
        PHI     RA
        LDI     LOW (JI)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PEAK)
        PHI     RA
        LDI     LOW (PEAK)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (JDIR)
        PHI     RA
        LDI     LOW (JDIR)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DIRT)
        PHI     RA
        LDI     LOW (DIRT)
        PLO     RA
        LDN     RA
        LBZ     SJ1
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (JDIR)
        PHI     RA
        LDI     LOW (JDIR)
        PLO     RA
        GLO     R7
        STR     RA
SJ1
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     255
        STR     RA
        LDI     HIGH (0F06H)
        PHI     RC
        LDI     LOW (0F06H)
        PLO     RC
        LDI     14
        SEP     R4
        WORD    SOUND
        SEP     R5
CLIMB
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBNZ    CB0
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBNZ    CBST
        LBR     STFALL
CBST
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R5
CB0
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDN     RA
        LBNZ    STJUMP
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        XRI     K_RIGHT
        LBZ     CBR
        XRI     7
        LBZ     CBL
        XRI     6
        LBZ     CBU
        XRI     7
        LBZ     CBD
        SEP     R5
CBU
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     255
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBZ     CBU2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBNZ    CBU1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     255
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     24
        LBZ     CBU2
CBU1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
CBMV
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     7
        STR     RA
        SEP     R4
        WORD    MOVED
        SEP     R5
CBU2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     32
        LBZ     STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     255
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     4
        LBZ     STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     254
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     4
        LBNZ    STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     0
        STR     RA
        LBR     CBMV
CBD
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBZ     CBD2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     4
        LBZ     CBD1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBZ     CBD2
CBD1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     CBMV
CBD2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     4
        LBNZ    STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     2
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBZ     CBD3
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     0
        STR     RA
        LBR     CBMV
CBD3
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     56
        LBNZ    STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBNZ    STNO
        LBR     STFALL
CBR
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     CBW0
CBL
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDI     255
        STR     RA
CBW0
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBZ     CBW
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     0
        STR     RA
        LBR     STW
CBW
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     40
        LBDF    STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBZ     CBW2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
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
        WORD    CELL
        ANI     4
        LBNZ    CBW2
        LBR     CBW3
CBW2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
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
        WORD    CELL
        ANI     4
        LBZ     STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     255
        PHI     RE
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     4
        LBNZ    STNO
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
CBW3
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     6
        STR     RA
        SEP     R4
        WORD    MOVED
        SEP     R5
JUMP
        LDI     HIGH (JI)
        PHI     RA
        LDI     LOW (JI)
        PLO     RA
        LDN     RA
        PLO     R9
        GLO     R9
        ADI     LOW JTAB
        PLO     RA
        LDI     HIGH JTAB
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
        LDI     HIGH (JDIR)
        PHI     RA
        LDI     LOW (JDIR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        GLO     R7
        STR     RA
        SMI     40
        LBDF    JP1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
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
        WORD    CELL
        ANI     4
        LBZ     JP2
JP1
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        GLO     R7
        STR     RA
JP2
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADD
        PLO     R7
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        ANI     80H
        LBZ     JP3
        SEP     R4
        WORD    CELLTR
        ANI     4
        LBZ     JP4
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        GLO     R7
        STR     RA
        LBR     JP4
JP3
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        LBZ     JP4
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBZ     JP4
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        GLO     R7
        STR     RA
JP4
        LDI     HIGH (TROW)
        PHI     RA
        LDI     LOW (TROW)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (TCOL)
        PHI     RA
        LDI     LOW (TCOL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (PEAK)
        PHI     RA
        LDI     LOW (PEAK)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        SM
        LBDF    JP5
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (PEAK)
        PHI     RA
        LDI     LOW (PEAK)
        PLO     RA
        GLO     R7
        STR     RA
JP5
        LDI     HIGH (JI)
        PHI     RA
        LDI     LOW (JI)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     5
        STR     RA
        SEP     R4
        WORD    MOVED
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDN     RA
        XRI     2
        LBNZ    JPX
        LDI     HIGH (JI)
        PHI     RA
        LDI     LOW (JI)
        PLO     RA
        LDN     RA
        SMI     2
        LBNF    JP6
        SEP     R4
        WORD    GRAB
        LBNZ    JPX
JP6
        LDI     HIGH (TMPD)
        PHI     RA
        LDI     LOW (TMPD)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    JP7
        LDI     HIGH (JI)
        PHI     RA
        LDI     LOW (JI)
        PLO     RA
        LDN     RA
        SMI     3
        LBNF    JP7
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBZ     JP7
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R5
JP7
        LDI     HIGH (JI)
        PHI     RA
        LDI     LOW (JI)
        PLO     RA
        LDN     RA
        XRI     5
        LBNZ    JPX
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     3
        STR     RA
        LDI     HIGH (PEAK)
        PHI     RA
        LDI     LOW (PEAK)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        SM
        PLO     R7
        LDI     HIGH (FALLN)
        PHI     RA
        LDI     LOW (FALLN)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     3
        STR     RA
JPX     SEP     R5
GRAB
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     32
        LBNZ    GR1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        ADI     255
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     32
        LBZ     GR2
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBR     GR1
GR2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     32
        LBZ     GR3
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
GR1
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     7
        STR     RA
        LDI     1
        SEP     R5
GR3     LDI     0
        SEP     R5
FALL
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    SUPC
        ANI     4
        LBZ     FL2
        LDI     HIGH (FALLN)
        PHI     RA
        LDI     LOW (FALLN)
        PLO     RA
        LDN     RA
        SMI     7
        LBDF    FA1x
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     0
        STR     RA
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
        LDI     3
        SEP     R4
        WORD    SOUND
        SEP     R5
FA1x
        SEP     R4
        WORD    KILL
        SEP     R5
FL2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SMI     22
        LBDF    FA1x
        LDI     HIGH (FALLN)
        PHI     RA
        LDI     LOW (FALLN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     3
        STR     RA
        SEP     R4
        WORD    MOVED
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDN     RA
        XRI     3
        LBNZ    FLX
        SEP     R4
        WORD    GRAB
FLX     SEP     R5
BOMBCHK
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDN     RA
        XRI     4
        LBZ     BCX
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        ADI     255
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     64
        LBZ     BC1
        SEP     R4
        WORD    DEFUSE
BC1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     64
        LBZ     BC2
        SEP     R4
        WORD    DEFUSE
BC2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        ADI     1
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     64
        LBZ     BC3
        SEP     R4
        WORD    DEFUSE
BC3
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        ADI     1
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        SEP     R4
        WORD    CELL
        ANI     64
        LBZ     BCX
        SEP     R4
        WORD    DEFUSE
BCX     SEP     R5
DEFUSE  LDN     RA
        ANI     0BFH
        STR     RA
        GHI     RE
        PLO     R7
        LDI     HIGH (BR)
        PHI     RA
        LDI     LOW (BR)
        PLO     RA
        GLO     R7
        STR     RA
        GLO     RE
        PLO     R7
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    DRAWC
        LDI     HIGH (BLEFT)
        PHI     RA
        LDI     LOW (BLEFT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    ADD100
        SEP     R4
        WORD    SHOWSC
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     254
        STR     RA
        LDI     HIGH (0A0CH)
        PHI     RC
        LDI     LOW (0A0CH)
        PLO     RC
        LDI     8
        SEP     R4
        WORD    SOUND
        LDI     HIGH (TRIGP)
        PHI     RA
        LDI     LOW (TRIGP)
        PLO     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
DF1     LDA     RB
        PHI     RE
        XRI     0FEH
        LBZ     DFX
        LDA     RB
        PLO     RE
        LDI     HIGH (BR)
        PHI     RA
        LDI     LOW (BR)
        PLO     RA
        LDN     RA
        STR     R2
        GHI     RE
        XOR
        LBNZ    DF2
        LDI     HIGH (BC)
        PHI     RA
        LDI     LOW (BC)
        PLO     RA
        LDN     RA
        STR     R2
        GLO     RE
        XOR
        LBNZ    DF2
        LDI     HIGH (DRAWNOW)
        PHI     RA
        LDI     LOW (DRAWNOW)
        PLO     RA
        LDI     1
        STR     RA
        SEP     R4
        WORD    APPLY
        LDI     HIGH (DRAWNOW)
        PHI     RA
        LDI     LOW (DRAWNOW)
        PLO     RA
        LDI     0
        STR     RA
        LBR     DFX
DF2
        SEP     R4
        WORD    SKIPP
        LBR     DF1
DFX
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
        SEP     R4
        WORD    MAPADR
        SEP     R5
HITALL
        LDI     HIGH (SLOTS)
        PHI     RB
        LDI     LOW (SLOTS)
        PLO     RB
        LDI     9
        PLO     R8
HA1     LDA     RB
        LBZ     HA2
        LDN     RB
        STR     R2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    HA2
        INC     RB
        LDN     RB
        DEC     RB
        STR     R2
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    HA2
        SEP     R4
        WORD    KILL
        SEP     R5
HA2     GLO     RB
        ADI     7
        PLO     RB
        GHI     RB
        ADCI    0
        PHI     RB
        DEC     R8
        GLO     R8
        LBNZ    HA1
        SEP     R5
KILL
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDN     RA
        XRI     4
        LBZ     KLX
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     1
        STR     RA
KLX     SEP     R5
MANCH
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDN     RA
        LBNZ    MC1
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDN     RA
        ANI     80H
        LBNZ    MC0
        LDI     HIGH (MANIM)
        PHI     RA
        LDI     LOW (MANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     MCSR
        LDI     154
        SEP     R5
MCSR    LDI     153
        SEP     R5
MC0
        LDI     HIGH (MANIM)
        PHI     RA
        LDI     LOW (MANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     MCSL
        LDI     156
        SEP     R5
MCSL    LDI     155
        SEP     R5
MC1     XRI     1
        LBNZ    MC2
        LDI     HIGH (MANIM)
        PHI     RA
        LDI     LOW (MANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBZ     MCC0
        LDI     158
        SEP     R5
MCC0    LDI     157
        SEP     R5
MC2     XRI     3
        LBNZ    MC3
        LDI     159
        SEP     R5
MC3     XRI     1
        LBNZ    MC4
        LDI     219
        SEP     R5
MC4
        LDI     HIGH (MANIM)
        PHI     RA
        LDI     LOW (MANIM)
        PLO     RA
        LDN     RA
        ANI     4
        LBZ     MCX0
        LDI     221
        SEP     R5
MCX0    LDI     220
        SEP     R5
DRAWMAN
        LDI     HIGH (OMR)
        PHI     RA
        LDI     LOW (OMR)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        XOR
        LBNZ    DMN1
        LDI     HIGH (OMC)
        PHI     RA
        LDI     LOW (OMC)
        PLO     RA
        LDN     RA
        STR     R2
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        XOR
        LBZ     DMN2
DMN1
        LDI     HIGH (OMR)
        PHI     RA
        LDI     LOW (OMR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (OMC)
        PHI     RA
        LDI     LOW (OMC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        SEP     R1
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OMR)
        PHI     RA
        LDI     LOW (OMR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (OMC)
        PHI     RA
        LDI     LOW (OMC)
        PLO     RA
        GLO     R7
        STR     RA
DMN2
        SEP     R4
        WORD    MANCH
        PLO     RF
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        GLO     RF
        SEP     R1
        SEP     R5
STEPSND
        LDI     HIGH (MANIM)
        PHI     RA
        LDI     LOW (MANIM)
        PLO     RA
        LDN     RA
        ANI     1
        LBNZ    SSX
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (7F02H)
        PHI     RC
        LDI     LOW (7F02H)
        PLO     RC
        LDI     1
        SEP     R4
        WORD    SOUND
SSX     SEP     R5
SUPC
        SEP     R4
        WORD    CELL
        ANI     4
        LBNZ    SUX
        DEC     RE
        SEP     R4
        WORD    CELL
        INC     RE
        ANI     4
        LBZ     SUX
        INC     RE
        SEP     R4
        WORD    CELL
        DEC     RE
        ANI     4
SUX     SEP     R5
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
        LDI     HIGH (STLV)
        PHI     RA
        LDI     LOW (STLV)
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
        LDI     HIGH (256)
        PHI     RE
        LDI     LOW (256)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1024)
        PHI     RE
        LDI     LOW (1024)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (257)
        PHI     RE
        LDI     LOW (257)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1025)
        PHI     RE
        LDI     LOW (1025)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (258)
        PHI     RE
        LDI     LOW (258)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1026)
        PHI     RE
        LDI     LOW (1026)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (259)
        PHI     RE
        LDI     LOW (259)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1027)
        PHI     RE
        LDI     LOW (1027)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (260)
        PHI     RE
        LDI     LOW (260)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1028)
        PHI     RE
        LDI     LOW (1028)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (261)
        PHI     RE
        LDI     LOW (261)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1029)
        PHI     RE
        LDI     LOW (1029)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (262)
        PHI     RE
        LDI     LOW (262)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1030)
        PHI     RE
        LDI     LOW (1030)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (263)
        PHI     RE
        LDI     LOW (263)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1031)
        PHI     RE
        LDI     LOW (1031)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (264)
        PHI     RE
        LDI     LOW (264)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1032)
        PHI     RE
        LDI     LOW (1032)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (265)
        PHI     RE
        LDI     LOW (265)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1033)
        PHI     RE
        LDI     LOW (1033)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (266)
        PHI     RE
        LDI     LOW (266)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1034)
        PHI     RE
        LDI     LOW (1034)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (267)
        PHI     RE
        LDI     LOW (267)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1035)
        PHI     RE
        LDI     LOW (1035)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (268)
        PHI     RE
        LDI     LOW (268)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1036)
        PHI     RE
        LDI     LOW (1036)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (269)
        PHI     RE
        LDI     LOW (269)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1037)
        PHI     RE
        LDI     LOW (1037)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (270)
        PHI     RE
        LDI     LOW (270)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1038)
        PHI     RE
        LDI     LOW (1038)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (271)
        PHI     RE
        LDI     LOW (271)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1039)
        PHI     RE
        LDI     LOW (1039)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (272)
        PHI     RE
        LDI     LOW (272)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1040)
        PHI     RE
        LDI     LOW (1040)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (273)
        PHI     RE
        LDI     LOW (273)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1041)
        PHI     RE
        LDI     LOW (1041)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (274)
        PHI     RE
        LDI     LOW (274)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1042)
        PHI     RE
        LDI     LOW (1042)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (275)
        PHI     RE
        LDI     LOW (275)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1043)
        PHI     RE
        LDI     LOW (1043)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (276)
        PHI     RE
        LDI     LOW (276)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1044)
        PHI     RE
        LDI     LOW (1044)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (277)
        PHI     RE
        LDI     LOW (277)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1045)
        PHI     RE
        LDI     LOW (1045)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (278)
        PHI     RE
        LDI     LOW (278)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1046)
        PHI     RE
        LDI     LOW (1046)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (279)
        PHI     RE
        LDI     LOW (279)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1047)
        PHI     RE
        LDI     LOW (1047)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (280)
        PHI     RE
        LDI     LOW (280)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1048)
        PHI     RE
        LDI     LOW (1048)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (281)
        PHI     RE
        LDI     LOW (281)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1049)
        PHI     RE
        LDI     LOW (1049)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (282)
        PHI     RE
        LDI     LOW (282)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1050)
        PHI     RE
        LDI     LOW (1050)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (283)
        PHI     RE
        LDI     LOW (283)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1051)
        PHI     RE
        LDI     LOW (1051)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (284)
        PHI     RE
        LDI     LOW (284)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1052)
        PHI     RE
        LDI     LOW (1052)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (285)
        PHI     RE
        LDI     LOW (285)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1053)
        PHI     RE
        LDI     LOW (1053)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (286)
        PHI     RE
        LDI     LOW (286)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1054)
        PHI     RE
        LDI     LOW (1054)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (287)
        PHI     RE
        LDI     LOW (287)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1055)
        PHI     RE
        LDI     LOW (1055)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (288)
        PHI     RE
        LDI     LOW (288)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1056)
        PHI     RE
        LDI     LOW (1056)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (289)
        PHI     RE
        LDI     LOW (289)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1057)
        PHI     RE
        LDI     LOW (1057)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (290)
        PHI     RE
        LDI     LOW (290)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1058)
        PHI     RE
        LDI     LOW (1058)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (291)
        PHI     RE
        LDI     LOW (291)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1059)
        PHI     RE
        LDI     LOW (1059)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (292)
        PHI     RE
        LDI     LOW (292)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1060)
        PHI     RE
        LDI     LOW (1060)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (293)
        PHI     RE
        LDI     LOW (293)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1061)
        PHI     RE
        LDI     LOW (1061)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (294)
        PHI     RE
        LDI     LOW (294)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1062)
        PHI     RE
        LDI     LOW (1062)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (295)
        PHI     RE
        LDI     LOW (295)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (1063)
        PHI     RE
        LDI     LOW (1063)
        PLO     RE
        LDI     2
        SEP     R1
        LDI     HIGH (TX5)
        PHI     RB
        LDI     LOW (TX5)
        PLO     RB
        LDI     HIGH (525)
        PHI     RE
        LDI     LOW (525)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX6)
        PHI     RB
        LDI     LOW (TX6)
        PLO     RB
        LDI     HIGH (1538)
        PHI     RE
        LDI     LOW (1538)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX7)
        PHI     RB
        LDI     LOW (TX7)
        PLO     RB
        LDI     HIGH (1794)
        PHI     RE
        LDI     LOW (1794)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX8)
        PHI     RB
        LDI     LOW (TX8)
        PLO     RB
        LDI     HIGH (2053)
        PHI     RE
        LDI     LOW (2053)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX9)
        PHI     RB
        LDI     LOW (TX9)
        PLO     RB
        LDI     HIGH (2569)
        PHI     RE
        LDI     LOW (2569)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX10)
        PHI     RB
        LDI     LOW (TX10)
        PLO     RB
        LDI     HIGH (2818)
        PHI     RE
        LDI     LOW (2818)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX11)
        PHI     RB
        LDI     LOW (TX11)
        PLO     RB
        LDI     HIGH (3075)
        PHI     RE
        LDI     LOW (3075)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX12)
        PHI     RB
        LDI     LOW (TX12)
        PLO     RB
        LDI     HIGH (3588)
        PHI     RE
        LDI     LOW (3588)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX13)
        PHI     RB
        LDI     LOW (TX13)
        PLO     RB
        LDI     HIGH (3610)
        PHI     RE
        LDI     LOW (3610)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX14)
        PHI     RB
        LDI     LOW (TX14)
        PLO     RB
        LDI     HIGH (4367)
        PHI     RE
        LDI     LOW (4367)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (HI)
        PHI     RB
        LDI     LOW (HI)
        PLO     RB
        LDI     HIGH (4378)
        PHI     RE
        LDI     LOW (4378)
        PLO     RE
        LDI     6
        PLO     R8
        SEP     R4
        WORD    PRDIG
        LDI     HIGH (5128)
        PHI     RE
        LDI     LOW (5128)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5129)
        PHI     RE
        LDI     LOW (5129)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5130)
        PHI     RE
        LDI     LOW (5130)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5131)
        PHI     RE
        LDI     LOW (5131)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5132)
        PHI     RE
        LDI     LOW (5132)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5133)
        PHI     RE
        LDI     LOW (5133)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5134)
        PHI     RE
        LDI     LOW (5134)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5135)
        PHI     RE
        LDI     LOW (5135)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5136)
        PHI     RE
        LDI     LOW (5136)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5137)
        PHI     RE
        LDI     LOW (5137)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5138)
        PHI     RE
        LDI     LOW (5138)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5139)
        PHI     RE
        LDI     LOW (5139)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5140)
        PHI     RE
        LDI     LOW (5140)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5141)
        PHI     RE
        LDI     LOW (5141)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5142)
        PHI     RE
        LDI     LOW (5142)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5143)
        PHI     RE
        LDI     LOW (5143)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5144)
        PHI     RE
        LDI     LOW (5144)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5145)
        PHI     RE
        LDI     LOW (5145)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5146)
        PHI     RE
        LDI     LOW (5146)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5147)
        PHI     RE
        LDI     LOW (5147)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5148)
        PHI     RE
        LDI     LOW (5148)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5149)
        PHI     RE
        LDI     LOW (5149)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5150)
        PHI     RE
        LDI     LOW (5150)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (5151)
        PHI     RE
        LDI     LOW (5151)
        PLO     RE
        LDI     1
        SEP     R1
        LDI     HIGH (4620)
        PHI     RE
        LDI     LOW (4620)
        PLO     RE
        LDI     5
        SEP     R1
        LDI     HIGH (4621)
        PHI     RE
        LDI     LOW (4621)
        PLO     RE
        LDI     6
        SEP     R1
        LDI     HIGH (4876)
        PHI     RE
        LDI     LOW (4876)
        PLO     RE
        LDI     5
        SEP     R1
        LDI     HIGH (4877)
        PHI     RE
        LDI     LOW (4877)
        PLO     RE
        LDI     6
        SEP     R1
        LDI     HIGH (5132)
        PHI     RE
        LDI     LOW (5132)
        PLO     RE
        LDI     8
        SEP     R1
        LDI     HIGH (5133)
        PHI     RE
        LDI     LOW (5133)
        PLO     RE
        LDI     12
        SEP     R1
        LDI     HIGH (4884)
        PHI     RE
        LDI     LOW (4884)
        PLO     RE
        LDI     153
        SEP     R1
        LDI     HIGH (4891)
        PHI     RE
        LDI     LOW (4891)
        PLO     RE
        LDI     152
        SEP     R1
        LDI     HIGH (4894)
        PHI     RE
        LDI     LOW (4894)
        PLO     RE
        LDI     152
        SEP     R1
        LDI     HIGH (4873)
        PHI     RE
        LDI     LOW (4873)
        PLO     RE
        LDI     94
        SEP     R1
        LDI     HIGH (TX15)
        PHI     RB
        LDI     LOW (TX15)
        PLO     RB
        LDI     HIGH (5646)
        PHI     RE
        LDI     LOW (5646)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    SHOWST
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
        XRI     K_UP
        LBNZ    TT2
        LDI     HIGH (STLV)
        PHI     RA
        LDI     LOW (STLV)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     30
        LBNZ    TT3
        STR     RA
        LBR     TT3
TT2     GLO     R9
        XRI     K_DOWN
        LBNZ    TT4
        LDI     HIGH (STLV)
        PHI     RA
        LDI     LOW (STLV)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        XRI     0FFH
        LBNZ    TT3
        LDI     29
        STR     RA
TT3
        SEP     R4
        WORD    SHOWST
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
TT4     GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    TT1
        SEP     R4
        WORD    TOGSND
        LBR     TT1
SHOWST
        LDI     HIGH (STLV)
        PHI     RA
        LDI     LOW (STLV)
        PLO     RA
        LDN     RA
        ADI     1
        SEP     R4
        WORD    TWODIG
        LDI     HIGH (3603)
        PHI     RE
        LDI     LOW (3603)
        PLO     RE
        GHI     R8
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     R8
        ADI     0B0H
        SEP     R1
        LDI     HIGH (TX16)
        PHI     RB
        LDI     LOW (TX16)
        PLO     RB
        LDI     HIGH (3840)
        PHI     RE
        LDI     LOW (3840)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (STLV)
        PHI     RA
        LDI     LOW (STLV)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    NAMEPTR
        SEP     R4
        WORD    STRLEN
        SDI     40
        SHR
        PLO     RE
        LDI     15
        PHI     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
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
NAMEPTR GLO     R9
        SHL
        PLO     R9
        GLO     R9
        ADI     LOW LNAME
        PLO     RA
        LDI     HIGH LNAME
        ADCI    0
        PHI     RA
        LDA     RA
        PHI     RB
        LDN     RA
        PLO     RB
        SEP     R5
STRLEN  GLO     RB
        PLO     RC
        GHI     RB
        PHI     RC
        LDI     0
        PLO     R9
SLN1    LDA     RC
        LBZ     SLNX
        INC     R9
        LBR     SLN1
SLNX    GLO     R9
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
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDI     4
        STR     RA
        LDI     HIGH (STLV)
        PHI     RA
        LDI     LOW (STLV)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        GLO     R7
        STR     RA
STARTLV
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
        WORD    LOADLV
        SEP     R4
        WORD    DRAWMAP
        LDI     HIGH (TX17)
        PHI     RB
        LDI     LOW (TX17)
        PLO     RB
        LDI     HIGH (1)
        PHI     RE
        LDI     LOW (1)
        PLO     RE
        LDI     0
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
        ADI     1
        SEP     R4
        WORD    TWODIG
        LDI     HIGH (7)
        PHI     RE
        LDI     LOW (7)
        PLO     RE
        GHI     R8
        ADI     0B0H
        SEP     R1
        INC     RE
        GLO     R8
        ADI     0B0H
        SEP     R1
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
        PLO     R9
        SEP     R4
        WORD    NAMEPTR
        LDI     HIGH (11)
        PHI     RE
        LDI     LOW (11)
        PLO     RE
        LDI     80H
        PLO     R8
        SEP     R4
        WORD    PRQ
        SEP     R4
        WORD    STATUS
        SEP     R4
        WORD    SHOWSC
        SEP     R4
        WORD    SHOWMEN
        SEP     R4
        WORD    SHOWLV
        SEP     R4
        WORD    SHOWBON
        LDI     HIGH (DIRECT)
        PHI     RA
        LDI     LOW (DIRECT)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    VIDON
        SEP     R4
        WORD    RESPAWN
        SEP     R4
        WORD    DRAWMAN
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
        LDI     5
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
        LDI     HIGH (1806H)
        PHI     RC
        LDI     LOW (1806H)
        PLO     RC
        LDI     5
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
        LDI     HIGH (1406H)
        PHI     RC
        LDI     LOW (1406H)
        PLO     RC
        LDI     5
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
        LDI     HIGH (1006H)
        PHI     RC
        LDI     LOW (1006H)
        PLO     RC
        LDI     12
        SEP     R4
        WORD    SOUND
        LDI     14
        SEP     R4
        WORD    WAITF
        LBR     PLAY
RESPAWN
        LDI     HIGH (SR)
        PHI     RA
        LDI     LOW (SR)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        GLO     R7
        STR     RA
        PLO     R7
        LDI     HIGH (OMR)
        PHI     RA
        LDI     LOW (OMR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (SCOL)
        PHI     RA
        LDI     LOW (SCOL)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        GLO     R7
        STR     RA
        PLO     R7
        LDI     HIGH (OMC)
        PHI     RA
        LDI     LOW (OMC)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (MST)
        PHI     RA
        LDI     LOW (MST)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MT)
        PHI     RA
        LDI     LOW (MT)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (DIRT)
        PHI     RA
        LDI     LOW (DIRT)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (PAUSE)
        PHI     RA
        LDI     LOW (PAUSE)
        PLO     RA
        LDI     0
        STR     RA
        LDI     HIGH (MANIM)
        PHI     RA
        LDI     LOW (MANIM)
        PLO     RA
        LDI     0
        STR     RA
        SEP     R4
        WORD    INITOBJ
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDI     0
        STR     RA
RS1
        SEP     R4
        WORD    SLOTIN
        LDI     HIGH (E_T)
        PHI     RA
        LDI     LOW (E_T)
        PLO     RA
        LDN     RA
        LBZ     RS2
        LDI     HIGH (EOR)
        PHI     RA
        LDI     LOW (EOR)
        PLO     RA
        LDI     255
        STR     RA
        SEP     R4
        WORD    DRAWO
RS2
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     9
        LBNZ    RS1
        SEP     R5
ERASEALL
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDI     0
        STR     RA
EA1
        SEP     R4
        WORD    SLOTIN
        LDI     HIGH (E_T)
        PHI     RA
        LDI     LOW (E_T)
        PLO     RA
        LDN     RA
        LBZ     EA2
        LDI     HIGH (E_R)
        PHI     RA
        LDI     LOW (E_R)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (EOR)
        PHI     RA
        LDI     LOW (EOR)
        PLO     RA
        GLO     R7
        STR     RA
        LDI     HIGH (E_C)
        PHI     RA
        LDI     LOW (E_C)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (EOC)
        PHI     RA
        LDI     LOW (EOC)
        PLO     RA
        GLO     R7
        STR     RA
        SEP     R4
        WORD    ERASEO
EA2
        LDI     HIGH (SLOTN)
        PHI     RA
        LDI     LOW (SLOTN)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     9
        LBNZ    EA1
        SEP     R5
PLAY
        SEP     R4
        WORD    FRAME
        SEP     R4
        WORD    GETKEY
        PLO     R9
        LBZ     PL5
        XRI     K_ESC
        LBZ     TITLE
        GLO     R9
        XRI     20H
        LBZ     PLJ
        GLO     R9
        XRI     5FH
        LBZ     PLJ
        GLO     R9
        ANI     0DFH
        XRI     'M'
        LBNZ    PL2
        SEP     R4
        WORD    TOGSND
        LBR     PL5
PL2     GLO     R9
        ANI     0DFH
        XRI     'P'
        LBNZ    PL5
        LDI     HIGH (PAUSE)
        PHI     RA
        LDI     LOW (PAUSE)
        PLO     RA
        LDN     RA
        XRI     1
        STR     RA
        SEP     R4
        WORD    SILENCE
        LBR     PL5
PLJ
        LDI     HIGH (JREQ)
        PHI     RA
        LDI     LOW (JREQ)
        PLO     RA
        LDI     1
        STR     RA
PL5
        LDI     HIGH (PAUSE)
        PHI     RA
        LDI     LOW (PAUSE)
        PLO     RA
        LDN     RA
        LBNZ    PLAY
        LDI     HIGH (LASTK)
        PHI     RA
        LDI     LOW (LASTK)
        PLO     RA
        LDN     RA
        PLO     R7
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        GLO     R7
        STR     RA
        XRI     K_RIGHT
        LBNZ    PL6
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDI     1
        STR     RA
        LBR     PL7
PL6
        LDI     HIGH (KEY)
        PHI     RA
        LDI     LOW (KEY)
        PLO     RA
        LDN     RA
        XRI     K_LEFT
        LBNZ    PL8
        LDI     HIGH (MDIR)
        PHI     RA
        LDI     LOW (MDIR)
        PLO     RA
        LDI     255
        STR     RA
PL7
        LDI     HIGH (DIRT)
        PHI     RA
        LDI     LOW (DIRT)
        PLO     RA
        LDI     12
        STR     RA
        LBR     PL9
PL8
        LDI     HIGH (DIRT)
        PHI     RA
        LDI     LOW (DIRT)
        PLO     RA
        LDN     RA
        LBZ     PL9
        SMI     1
        STR     RA
PL9
        SEP     R4
        WORD    MANSTEP
        SEP     R4
        WORD    UPDOBJ
        SEP     R4
        WORD    DRAWMAN
        LDI     HIGH (BONT)
        PHI     RA
        LDI     LOW (BONT)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    PL10
        LDI     30
        STR     RA
        SEP     R4
        WORD    DEC10
        SEP     R4
        WORD    SHOWBON
PL10
        LDI     HIGH (DEAD)
        PHI     RA
        LDI     LOW (DEAD)
        PLO     RA
        LDN     RA
        LBNZ    DIED
        LDI     HIGH (BLEFT)
        PHI     RA
        LDI     LOW (BLEFT)
        PLO     RA
        LDN     RA
        LBZ     LVDONE
        LBR     PLAY
DIED
        LDI     HIGH (SNDS)
        PHI     RA
        LDI     LOW (SNDS)
        PLO     RA
        LDI     1
        STR     RA
        LDI     HIGH (1806H)
        PHI     RC
        LDI     LOW (1806H)
        PLO     RC
        LDI     40
        SEP     R4
        WORD    SOUND
        LDI     HIGH (0F88H)
        PHI     RC
        LDI     LOW (0F88H)
        PLO     RC
        LDI     20
        SEP     R4
        WORD    NOISE
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDI     48
        STR     RA
DI1
        SEP     R4
        WORD    FRAME
        LDI     HIGH (MANIM)
        PHI     RA
        LDI     LOW (MANIM)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        SEP     R4
        WORD    DRAWMAN
        LDI     HIGH (TMPC)
        PHI     RA
        LDI     LOW (TMPC)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        LBNZ    DI1
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        SMI     1
        STR     RA
        SEP     R4
        WORD    SHOWMEN
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        LBZ     GAMEOVER
        LDI     HIGH (MR)
        PHI     RA
        LDI     LOW (MR)
        PLO     RA
        LDN     RA
        PHI     RE
        LDI     HIGH (MC)
        PHI     RA
        LDI     LOW (MC)
        PLO     RA
        LDN     RA
        PLO     RE
        LDI     0
        SEP     R1
        SEP     R4
        WORD    ERASEALL
        SEP     R4
        WORD    RESPAWN
        LDI     30
        SEP     R4
        WORD    WAITF
        LBR     PLAY
LVDONE
        SEP     R4
        WORD    DRAWMAN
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
        LDI     HIGH (1006H)
        PHI     RC
        LDI     LOW (1006H)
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
        LDI     HIGH (0C06H)
        PHI     RC
        LDI     LOW (0C06H)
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
        LDI     HIGH (1006H)
        PHI     RC
        LDI     LOW (1006H)
        PLO     RC
        LDI     4
        SEP     R4
        WORD    SOUND
        LDI     5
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
        LDI     16
        SEP     R4
        WORD    SOUND
        LDI     17
        SEP     R4
        WORD    WAITF
LD1
        SEP     R4
        WORD    DEC10
        LBZ     LD2
        SEP     R4
        WORD    ADD10
        SEP     R4
        WORD    SHOWSC
        SEP     R4
        WORD    SHOWBON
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
        LDI     1
        SEP     R4
        WORD    SOUND
        SEP     R4
        WORD    FRAME
        LBR     LD1
LD2
        LDI     40
        SEP     R4
        WORD    WAITF
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        XRI     30
        LBNZ    LD3
        STR     RA
LD3
        LDI     HIGH (LVL)
        PHI     RA
        LDI     LOW (LVL)
        PLO     RA
        LDN     RA
LD4     SMI     5
        LBZ     LD5
        LBDF    LD4
        LBR     STARTLV
LD5
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        XRI     9
        LBZ     STARTLV
        LDI     HIGH (LIVES)
        PHI     RA
        LDI     LOW (LIVES)
        PLO     RA
        LDN     RA
        ADI     1
        STR     RA
        LBR     STARTLV
GAMEOVER
        SEP     R4
        WORD    ERASEALL
        LDI     HIGH (TX18)
        PHI     RB
        LDI     LOW (TX18)
        PLO     RB
        LDI     HIGH (2829)
        PHI     RE
        LDI     LOW (2829)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX19)
        PHI     RB
        LDI     LOW (TX19)
        PLO     RB
        LDI     HIGH (3085)
        PHI     RE
        LDI     LOW (3085)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
        LDI     HIGH (TX20)
        PHI     RB
        LDI     LOW (TX20)
        PLO     RB
        LDI     HIGH (3341)
        PHI     RE
        LDI     LOW (3341)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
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
GO1     LDA     RC
        STR     R2
        LDA     RB
        SM
        LBNF    GO3
        LBNZ    GO2
        DEC     R8
        GLO     R8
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
        LDI     HIGH (TX21)
        PHI     RB
        LDI     LOW (TX21)
        PLO     RB
        LDI     HIGH (3597)
        PHI     RE
        LDI     LOW (3597)
        PLO     RE
        LDI     128
        PLO     R8
        SEP     R4
        WORD    PRQ
GO3
        LDI     150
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
MAPROW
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
        WORD    MAP+920
TUNE    BYTE    0
PDY     BYTE    000H, 000H, 0FFH, 0FFH, 000H, 0FFH, 0FFH, 008H, 008H, 008H, 000H, 008H
PDC     BYTE    000H, 001H, 001H, 000H, 001H, 001H, 000H, 000H, 000H, 000H, 000H, 000H
PLEN    BYTE    000H, 003H, 004H, 004H, 003H, 004H, 004H, 003H, 003H, 003H, 002H, 003H
JTAB    BYTE    0FFH, 0FFH, 000H, 001H, 001H
SPDT    BYTE    000H, 00AH, 004H, 007H, 003H
ECHT    BYTE    020H, 020H, 05EH, 05FH, 0E0H, 0E0H, 0E1H, 0E2H, 0E3H, 0E3H
CTAB0   BYTE    020H, 020H, 020H, 020H, 001H, 002H, 003H, 004H, 005H, 005H, 005H, 005H, 008H, 009H, 00AH, 00BH
        BYTE    006H, 006H, 006H, 006H, 00CH, 00DH, 00EH, 00FH, 005H, 005H, 005H, 005H, 008H, 009H, 00AH, 00BH
        BYTE    007H, 007H, 007H, 007H, 010H, 011H, 012H, 013H, 005H, 005H, 005H, 005H, 008H, 009H, 00AH, 00BH
        BYTE    006H, 006H, 006H, 006H, 00CH, 00DH, 00EH, 00FH, 005H, 005H, 005H, 005H, 008H, 009H, 00AH, 00BH
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H
CTAB1   BYTE    020H, 020H, 020H, 020H, 014H, 015H, 016H, 017H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H
        BYTE    006H, 006H, 006H, 006H, 006H, 006H, 006H, 006H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H
        BYTE    007H, 007H, 007H, 007H, 007H, 007H, 007H, 007H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H
        BYTE    006H, 006H, 006H, 006H, 006H, 006H, 006H, 006H, 005H, 005H, 005H, 005H, 005H, 005H, 005H, 005H
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H
        BYTE    098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H, 098H
LVTAB
        WORD    LV0
        WORD    LV1
        WORD    LV2
        WORD    LV3
        WORD    LV4
        WORD    LV5
        WORD    LV6
        WORD    LV7
        WORD    LV8
        WORD    LV9
        WORD    LV10
        WORD    LV11
        WORD    LV12
        WORD    LV13
        WORD    LV14
        WORD    LV15
        WORD    LV16
        WORD    LV17
        WORD    LV18
        WORD    LV19
        WORD    LV20
        WORD    LV21
        WORD    LV22
        WORD    LV23
        WORD    LV24
        WORD    LV25
        WORD    LV26
        WORD    LV27
        WORD    LV28
        WORD    LV29
LNAME
        WORD    LN0
        WORD    LN1
        WORD    LN2
        WORD    LN3
        WORD    LN4
        WORD    LN5
        WORD    LN6
        WORD    LN7
        WORD    LN8
        WORD    LN9
        WORD    LN10
        WORD    LN11
        WORD    LN12
        WORD    LN13
        WORD    LN14
        WORD    LN15
        WORD    LN16
        WORD    LN17
        WORD    LN18
        WORD    LN19
        WORD    LN20
        WORD    LN21
        WORD    LN22
        WORD    LN23
        WORD    LN24
        WORD    LN25
        WORD    LN26
        WORD    LN27
        WORD    LN28
        WORD    LN29
LV0     BYTE    00FH, 013H, 00FH, 000H, 000H, 000H, 001H, 000H, 001H, 001H, 018H, 005H, 001H, 009H, 018H, 006H
        BYTE    001H, 019H, 018H, 006H, 001H, 022H, 018H, 005H, 001H, 00AH, 038H, 004H, 001H, 01AH, 038H, 004H
        BYTE    001H, 001H, 040H, 005H, 001H, 011H, 040H, 006H, 001H, 022H, 040H, 005H, 001H, 001H, 060H, 005H
        BYTE    001H, 009H, 060H, 002H, 001H, 00EH, 060H, 00CH, 001H, 01DH, 060H, 002H, 001H, 022H, 060H, 005H
        BYTE    001H, 00EH, 080H, 00CH, 001H, 001H, 090H, 006H, 001H, 021H, 090H, 006H, 001H, 001H, 0B0H, 026H
        BYTE    001H, 006H, 01AH, 001H, 001H, 01FH, 01AH, 001H, 001H, 012H, 0AAH, 004H, 002H, 007H, 01CH, 002H
        BYTE    0FEH, 002H, 020H, 01CH, 002H, 0FEH, 002H, 00FH, 016H, 003H, 0FEH, 002H, 017H, 03EH, 003H, 0FEH
        BYTE    002H, 007H, 08EH, 007H, 0FEH, 002H, 016H, 012H, 003H, 002H, 002H, 00EH, 03AH, 003H, 002H, 002H
        BYTE    01AH, 082H, 007H, 002H, 007H, 003H, 010H, 00BH, 007H, 003H, 088H, 005H, 007H, 00BH, 010H, 005H
        BYTE    007H, 00FH, 058H, 005H, 007H, 013H, 038H, 005H, 007H, 017H, 058H, 005H, 007H, 01BH, 010H, 005H
        BYTE    007H, 023H, 010H, 00BH, 007H, 023H, 088H, 005H, 009H, 009H, 066H, 002H, 009H, 01EH, 066H, 002H
        BYTE    00AH, 002H, 001H, 00AH, 001H, 011H, 00AH, 001H, 016H, 00AH, 002H, 026H, 00AH, 006H, 001H, 00AH
        BYTE    006H, 026H, 00AH, 00AH, 009H, 00AH, 00AH, 01EH, 00AH, 015H, 001H, 00AH, 012H, 010H, 00AH, 012H
        BYTE    017H, 00AH, 015H, 026H, 0FFH, 002H, 001H, 005H, 006H, 01AH, 001H, 0FEH, 005H, 007H, 01CH, 002H
        BYTE    0FEH, 0FFH, 002H, 026H, 005H, 01FH, 01AH, 001H, 0FEH, 005H, 020H, 01CH, 002H, 0FEH, 0FFH, 006H
        BYTE    001H, 008H, 003H, 048H, 002H, 0FFH, 006H, 026H, 008H, 023H, 048H, 002H, 0FFH, 0FEH
LV1     BYTE    015H, 023H, 00FH, 002H, 000H, 000H, 001H, 000H, 00DH, 006H, 001H, 011H, 001H, 00CH, 010H, 010H
        BYTE    001H, 001H, 024H, 006H, 001H, 022H, 022H, 005H, 001H, 00CH, 030H, 010H, 001H, 001H, 050H, 002H
        BYTE    001H, 006H, 050H, 01AH, 001H, 020H, 050H, 007H, 001H, 001H, 070H, 00DH, 001H, 01BH, 070H, 00CH
        BYTE    001H, 001H, 090H, 008H, 001H, 01AH, 090H, 00DH, 001H, 001H, 0B0H, 006H, 001H, 018H, 0B0H, 007H
        BYTE    001H, 023H, 0B0H, 004H, 002H, 01CH, 02EH, 006H, 0FEH, 002H, 013H, 080H, 008H, 0FEH, 002H, 007H
        BYTE    026H, 005H, 002H, 002H, 009H, 092H, 00FH, 002H, 007H, 001H, 01CH, 006H, 007H, 001H, 068H, 009H
        BYTE    007H, 007H, 048H, 005H, 007H, 00EH, 028H, 005H, 007H, 013H, 008H, 005H, 007H, 018H, 028H, 005H
        BYTE    007H, 01CH, 068H, 009H, 007H, 025H, 01AH, 00AH, 007H, 025H, 088H, 005H, 00AH, 002H, 006H, 00AH
        BYTE    001H, 00EH, 00AH, 001H, 019H, 00AH, 002H, 021H, 00AH, 009H, 009H, 00AH, 009H, 016H, 00AH, 009H
        BYTE    020H, 00AH, 00DH, 011H, 00AH, 00DH, 021H, 00AH, 011H, 007H, 00AH, 015H, 019H, 00AH, 015H, 006H
        BYTE    0FFH, 0FEH
LV2     BYTE    015H, 013H, 00FH, 000H, 002H, 000H, 001H, 000H, 001H, 001H, 010H, 006H, 001H, 00AH, 010H, 003H
        BYTE    001H, 010H, 010H, 008H, 001H, 01BH, 010H, 003H, 001H, 021H, 010H, 006H, 001H, 001H, 03AH, 00FH
        BYTE    001H, 018H, 03AH, 00FH, 001H, 001H, 05AH, 00FH, 001H, 018H, 05AH, 00FH, 001H, 001H, 07AH, 00FH
        BYTE    001H, 018H, 07AH, 00FH, 001H, 008H, 092H, 004H, 001H, 01CH, 092H, 004H, 001H, 001H, 0B0H, 026H
        BYTE    007H, 003H, 008H, 015H, 007H, 023H, 008H, 015H, 009H, 013H, 00CH, 013H, 00AH, 006H, 00FH, 00AH
        BYTE    006H, 018H, 00AH, 00AH, 001H, 00AH, 00AH, 00FH, 00AH, 00AH, 018H, 00AH, 00AH, 026H, 00AH, 00EH
        BYTE    00FH, 00AH, 00EH, 018H, 00AH, 011H, 009H, 00AH, 011H, 01EH, 00AH, 015H, 001H, 00AH, 015H, 026H
        BYTE    0FFH, 00AH, 001H, 004H, 007H, 03AH, 006H, 0FFH, 00AH, 026H, 004H, 01BH, 03AH, 006H, 0FFH, 011H
        BYTE    009H, 004H, 007H, 05AH, 006H, 0FFH, 011H, 01EH, 004H, 01BH, 05AH, 006H, 0FFH, 015H, 001H, 004H
        BYTE    007H, 07AH, 006H, 0FFH, 015H, 026H, 004H, 01BH, 07AH, 006H, 0FFH, 0FEH
LV3     BYTE    00BH, 013H, 00FH, 000H, 000H, 001H, 001H, 000H, 005H, 00BH, 001H, 001H, 010H, 010H, 001H, 017H
        BYTE    010H, 010H, 001H, 001H, 038H, 002H, 001H, 006H, 038H, 005H, 001H, 00FH, 038H, 00AH, 001H, 01DH
        BYTE    038H, 005H, 001H, 025H, 038H, 002H, 001H, 006H, 060H, 009H, 001H, 013H, 060H, 002H, 001H, 019H
        BYTE    060H, 009H, 001H, 00EH, 0B0H, 00CH, 001H, 006H, 088H, 01CH, 001H, 001H, 0B0H, 002H, 001H, 025H
        BYTE    0B0H, 002H, 001H, 006H, 0A8H, 002H, 001H, 020H, 0A8H, 002H, 001H, 008H, 0AAH, 002H, 001H, 01EH
        BYTE    0AAH, 002H, 001H, 00AH, 0ACH, 002H, 001H, 01CH, 0ACH, 002H, 001H, 00CH, 0AEH, 002H, 001H, 01AH
        BYTE    0AEH, 002H, 002H, 003H, 0AEH, 003H, 0FEH, 002H, 022H, 0AAH, 003H, 002H, 007H, 009H, 008H, 006H
        BYTE    007H, 01DH, 008H, 006H, 007H, 013H, 030H, 006H, 007H, 006H, 058H, 006H, 007H, 020H, 058H, 006H
        BYTE    007H, 010H, 080H, 006H, 007H, 016H, 080H, 006H, 009H, 001H, 03EH, 00DH, 009H, 026H, 03EH, 00DH
        BYTE    00AH, 001H, 001H, 00AH, 001H, 010H, 00AH, 001H, 017H, 00AH, 001H, 026H, 00AH, 006H, 001H, 00AH
        BYTE    006H, 00FH, 00AH, 006H, 018H, 00AH, 006H, 026H, 00AH, 009H, 009H, 00AH, 009H, 01EH, 00AH, 00EH
        BYTE    010H, 00AH, 00EH, 016H, 00AH, 012H, 006H, 00AH, 012H, 021H, 00AH, 015H, 001H, 00AH, 015H, 026H
        BYTE    0FFH, 0FEH
LV4     BYTE    00CH, 013H, 00FH, 000H, 000H, 002H, 001H, 000H, 003H, 020H, 006H, 01BH, 001H, 001H, 020H, 003H
        BYTE    001H, 007H, 020H, 005H, 001H, 01CH, 020H, 005H, 001H, 024H, 020H, 003H, 001H, 001H, 040H, 003H
        BYTE    001H, 024H, 040H, 003H, 001H, 007H, 048H, 006H, 001H, 011H, 048H, 006H, 001H, 01BH, 048H, 006H
        BYTE    001H, 003H, 068H, 00AH, 001H, 011H, 068H, 006H, 001H, 01BH, 068H, 00AH, 001H, 002H, 088H, 009H
        BYTE    001H, 00FH, 088H, 00AH, 001H, 01DH, 088H, 009H, 001H, 001H, 0B0H, 008H, 001H, 00DH, 0B0H, 002H
        BYTE    001H, 012H, 0A8H, 004H, 001H, 019H, 0B0H, 002H, 001H, 01FH, 0B0H, 008H, 002H, 010H, 00CH, 002H
        BYTE    0FEH, 002H, 012H, 00AH, 002H, 0FEH, 002H, 021H, 046H, 003H, 0FEH, 002H, 00FH, 0AEH, 003H, 0FEH
        BYTE    002H, 014H, 030H, 008H, 0FEH, 002H, 014H, 008H, 002H, 002H, 002H, 016H, 00AH, 002H, 002H, 002H
        BYTE    004H, 042H, 003H, 002H, 002H, 016H, 0AAH, 003H, 002H, 002H, 00CH, 022H, 008H, 002H, 009H, 001H
        BYTE    01CH, 003H, 009H, 026H, 01CH, 003H, 007H, 004H, 060H, 00AH, 007H, 009H, 018H, 00AH, 007H, 013H
        BYTE    060H, 009H, 007H, 01DH, 018H, 00AH, 007H, 022H, 060H, 00AH, 00AH, 003H, 002H, 00AH, 003H, 013H
        BYTE    00AH, 003H, 025H, 00AH, 007H, 002H, 00AH, 007H, 013H, 00AH, 007H, 025H, 00AH, 00BH, 00CH, 00AH
        BYTE    00BH, 01BH, 00AH, 00FH, 00CH, 00AH, 00FH, 01AH, 00AH, 013H, 002H, 00AH, 013H, 00CH, 00AH, 013H
        BYTE    01BH, 00AH, 013H, 025H, 0FFH, 003H, 013H, 004H, 013H, 030H, 002H, 0FFH, 00BH, 00CH, 008H, 004H
        BYTE    070H, 002H, 0FFH, 00BH, 01BH, 008H, 022H, 070H, 002H, 0FFH, 0FEH
LV5     BYTE    001H, 001H, 00FH, 001H, 000H, 000H, 001H, 000H, 015H, 006H, 001H, 001H, 010H, 026H, 001H, 011H
        BYTE    038H, 016H, 001H, 001H, 060H, 026H, 001H, 001H, 088H, 016H, 001H, 001H, 0B0H, 026H, 007H, 003H
        BYTE    058H, 00BH, 007H, 013H, 030H, 006H, 007H, 013H, 080H, 006H, 007H, 023H, 008H, 00BH, 00AH, 015H
        BYTE    026H, 00AH, 015H, 020H, 00AH, 001H, 01AH, 00AH, 015H, 00BH, 00AH, 00BH, 00DH, 00AH, 001H, 00FH
        BYTE    00AH, 001H, 006H, 00AH, 006H, 018H, 00AH, 010H, 008H, 00AH, 00BH, 020H, 00AH, 00BH, 015H, 0FFH
        BYTE    0FEH
LV6     BYTE    015H, 013H, 00FH, 002H, 000H, 000H, 001H, 000H, 00AH, 003H, 00DH, 015H, 001H, 009H, 010H, 006H
        BYTE    001H, 019H, 010H, 006H, 001H, 001H, 038H, 004H, 001H, 009H, 038H, 006H, 001H, 019H, 038H, 006H
        BYTE    001H, 023H, 038H, 004H, 001H, 001H, 058H, 005H, 001H, 011H, 070H, 006H, 001H, 022H, 058H, 005H
        BYTE    001H, 001H, 090H, 008H, 001H, 00EH, 090H, 00CH, 001H, 01FH, 090H, 008H, 001H, 001H, 0B0H, 026H
        BYTE    002H, 017H, 06EH, 00BH, 0FEH, 002H, 006H, 05AH, 00BH, 002H, 007H, 002H, 030H, 010H, 007H, 013H
        BYTE    050H, 00CH, 007H, 024H, 030H, 010H, 009H, 00BH, 00CH, 004H, 009H, 01BH, 00CH, 004H, 00AH, 001H
        BYTE    009H, 00AH, 001H, 00EH, 00AH, 001H, 019H, 00AH, 001H, 01EH, 00AH, 006H, 00EH, 00AH, 006H, 019H
        BYTE    00AH, 00AH, 001H, 00AH, 00AH, 00FH, 00AH, 00AH, 017H, 00AH, 00AH, 026H, 00AH, 011H, 006H, 00AH
        BYTE    011H, 00EH, 00AH, 011H, 019H, 00AH, 011H, 021H, 00AH, 015H, 001H, 00AH, 015H, 026H, 0FFH, 006H
        BYTE    00EH, 00BH, 00BH, 01CH, 002H, 0FFH, 006H, 019H, 00BH, 01BH, 01CH, 002H, 0FFH, 00AH, 00FH, 008H
        BYTE    013H, 030H, 001H, 0FFH, 00AH, 017H, 008H, 013H, 038H, 001H, 0FFH, 011H, 006H, 008H, 002H, 070H
        BYTE    002H, 0FFH, 011H, 021H, 008H, 024H, 070H, 002H, 0FFH, 0FEH
LV7     BYTE    003H, 013H, 00FH, 000H, 002H, 000H, 001H, 000H, 001H, 00BH, 01CH, 003H, 001H, 01AH, 01CH, 003H
        BYTE    001H, 00BH, 03CH, 003H, 001H, 01AH, 03CH, 003H, 001H, 001H, 068H, 008H, 001H, 00FH, 068H, 00AH
        BYTE    001H, 01FH, 068H, 008H, 001H, 001H, 088H, 009H, 001H, 00CH, 088H, 007H, 001H, 015H, 088H, 007H
        BYTE    001H, 01EH, 088H, 009H, 001H, 001H, 0B0H, 005H, 001H, 009H, 0A8H, 00AH, 001H, 015H, 0A8H, 00AH
        BYTE    001H, 022H, 0B0H, 005H, 001H, 013H, 024H, 001H, 002H, 006H, 0AEH, 003H, 0FEH, 002H, 018H, 040H
        BYTE    002H, 0FEH, 002H, 00EH, 01AH, 006H, 0FEH, 002H, 01FH, 0AAH, 003H, 002H, 002H, 00EH, 03EH, 002H
        BYTE    002H, 002H, 014H, 010H, 006H, 002H, 007H, 00BH, 014H, 005H, 007H, 01BH, 014H, 005H, 007H, 00FH
        BYTE    060H, 009H, 007H, 017H, 060H, 009H, 007H, 007H, 060H, 005H, 007H, 01FH, 060H, 005H, 007H, 002H
        BYTE    080H, 006H, 007H, 024H, 080H, 006H, 009H, 00BH, 042H, 005H, 009H, 01BH, 042H, 005H, 009H, 013H
        BYTE    02EH, 006H, 00AH, 001H, 013H, 00AH, 005H, 013H, 00AH, 00EH, 002H, 00AH, 00EH, 00CH, 00AH, 00EH
        BYTE    013H, 00AH, 00EH, 01BH, 00AH, 00EH, 024H, 00AH, 015H, 005H, 00AH, 012H, 00AH, 00AH, 012H, 013H
        BYTE    00AH, 012H, 01CH, 00AH, 015H, 022H, 0FFH, 001H, 013H, 009H, 013H, 008H, 006H, 0FFH, 005H, 013H
        BYTE    009H, 013H, 026H, 007H, 00AH, 002H, 005H, 00AH, 002H, 022H, 0FFH, 00EH, 002H, 001H, 021H, 018H
        BYTE    006H, 0FFH, 00EH, 00CH, 00AH, 006H, 005H, 0FFH, 00EH, 01BH, 00AH, 006H, 022H, 0FFH, 00EH, 024H
        BYTE    001H, 001H, 018H, 006H, 0FFH, 015H, 005H, 001H, 022H, 040H, 005H, 009H, 023H, 046H, 003H, 0FFH
        BYTE    015H, 022H, 001H, 001H, 040H, 005H, 009H, 004H, 046H, 003H, 0FFH, 006H, 005H, 007H, 002H, 010H
        BYTE    006H, 008H, 01BH, 024H, 002H, 0FFH, 006H, 022H, 007H, 024H, 010H, 006H, 008H, 00BH, 024H, 002H
        BYTE    0FFH, 0FEH
LV8     BYTE    011H, 001H, 00FH, 001H, 000H, 001H, 001H, 000H, 005H, 00EH, 005H, 01FH, 001H, 00BH, 010H, 012H
        BYTE    001H, 001H, 030H, 00FH, 001H, 018H, 030H, 00FH, 001H, 005H, 050H, 00DH, 001H, 016H, 050H, 00DH
        BYTE    001H, 001H, 070H, 00CH, 001H, 01BH, 070H, 00CH, 001H, 001H, 090H, 006H, 001H, 00BH, 090H, 007H
        BYTE    001H, 016H, 090H, 007H, 001H, 021H, 090H, 006H, 001H, 005H, 0B0H, 008H, 001H, 01BH, 0B0H, 008H
        BYTE    007H, 001H, 068H, 005H, 007H, 005H, 028H, 009H, 007H, 005H, 088H, 005H, 007H, 00BH, 008H, 005H
        BYTE    007H, 00BH, 088H, 005H, 007H, 010H, 048H, 009H, 007H, 016H, 048H, 009H, 007H, 01BH, 008H, 005H
        BYTE    007H, 01BH, 088H, 005H, 007H, 021H, 028H, 009H, 007H, 021H, 088H, 005H, 007H, 025H, 068H, 005H
        BYTE    00AH, 001H, 011H, 00AH, 001H, 016H, 00AH, 005H, 001H, 00AH, 005H, 00FH, 00AH, 005H, 018H, 00AH
        BYTE    005H, 026H, 00AH, 009H, 009H, 00AH, 009H, 01EH, 00AH, 00DH, 009H, 00AH, 00DH, 01EH, 00AH, 011H
        BYTE    00EH, 00AH, 011H, 019H, 00AH, 015H, 008H, 00AH, 015H, 01EH, 0FFH, 001H, 011H, 006H, 012H, 010H
        BYTE    001H, 000H, 0FFH, 001H, 016H, 006H, 015H, 010H, 001H, 000H, 0FFH, 005H, 001H, 006H, 004H, 030H
        BYTE    001H, 000H, 0FFH, 005H, 00FH, 006H, 00FH, 010H, 001H, 000H, 0FFH, 005H, 018H, 006H, 018H, 010H
        BYTE    001H, 000H, 0FFH, 005H, 026H, 006H, 023H, 030H, 001H, 000H, 0FFH, 009H, 009H, 006H, 00AH, 030H
        BYTE    001H, 000H, 0FFH, 009H, 01EH, 006H, 01DH, 030H, 001H, 000H, 0FFH, 00DH, 009H, 006H, 007H, 050H
        BYTE    001H, 000H, 0FFH, 00DH, 01EH, 006H, 020H, 050H, 001H, 000H, 0FFH, 011H, 00EH, 006H, 00FH, 050H
        BYTE    001H, 000H, 0FFH, 011H, 019H, 006H, 018H, 050H, 001H, 000H, 0FFH, 015H, 008H, 006H, 007H, 070H
        BYTE    001H, 000H, 0FFH, 015H, 01EH, 006H, 020H, 070H, 001H, 000H, 0FFH, 0FEH
LV9     BYTE    002H, 013H, 00FH, 000H, 000H, 002H, 001H, 000H, 010H, 011H, 011H, 014H, 001H, 001H, 016H, 006H
        BYTE    001H, 010H, 016H, 008H, 001H, 021H, 016H, 006H, 001H, 001H, 036H, 006H, 001H, 010H, 056H, 008H
        BYTE    001H, 021H, 036H, 006H, 001H, 001H, 076H, 006H, 001H, 021H, 076H, 006H, 001H, 001H, 0B0H, 026H
        BYTE    002H, 009H, 068H, 005H, 0FEH, 002H, 01AH, 044H, 005H, 0FEH, 002H, 009H, 03CH, 005H, 002H, 002H
        BYTE    01AH, 060H, 005H, 002H, 009H, 001H, 01CH, 002H, 009H, 026H, 01CH, 002H, 007H, 003H, 02EH, 010H
        BYTE    007H, 013H, 00EH, 014H, 007H, 023H, 02EH, 010H, 00AH, 002H, 001H, 00AH, 002H, 010H, 00AH, 002H
        BYTE    017H, 00AH, 002H, 026H, 00AH, 006H, 001H, 00AH, 006H, 026H, 00AH, 00AH, 010H, 00AH, 00AH, 017H
        BYTE    00AH, 00EH, 001H, 00AH, 00EH, 026H, 00AH, 015H, 007H, 00AH, 015H, 00EH, 00AH, 015H, 019H, 00AH
        BYTE    015H, 020H, 0FFH, 002H, 001H, 001H, 007H, 016H, 004H, 0FFH, 002H, 026H, 001H, 01DH, 016H, 004H
        BYTE    0FFH, 00AH, 010H, 003H, 011H, 06EH, 00BH, 006H, 0FFH, 00AH, 017H, 003H, 016H, 06EH, 00BH, 006H
        BYTE    0FFH, 00EH, 001H, 008H, 023H, 04EH, 002H, 003H, 006H, 0AAH, 001H, 008H, 003H, 007H, 0A8H, 001H
        BYTE    008H, 003H, 008H, 0AAH, 001H, 008H, 0FFH, 00EH, 026H, 008H, 003H, 04EH, 002H, 003H, 01FH, 0AAH
        BYTE    001H, 008H, 003H, 020H, 0A8H, 001H, 008H, 003H, 021H, 0AAH, 001H, 008H, 0FFH, 015H, 007H, 003H
        BYTE    007H, 0AEH, 001H, 000H, 0FFH, 015H, 00EH, 003H, 00EH, 0AEH, 001H, 000H, 003H, 006H, 0AAH, 001H
        BYTE    000H, 003H, 007H, 0A8H, 001H, 000H, 003H, 008H, 0AAH, 001H, 000H, 008H, 013H, 07EH, 001H, 0FFH
        BYTE    015H, 019H, 003H, 019H, 0AEH, 001H, 000H, 003H, 01FH, 0AAH, 001H, 000H, 003H, 020H, 0A8H, 001H
        BYTE    000H, 003H, 021H, 0AAH, 001H, 000H, 008H, 013H, 086H, 001H, 0FFH, 015H, 020H, 003H, 020H, 0AEH
        BYTE    001H, 000H, 0FFH, 0FEH
LV10    BYTE    001H, 013H, 00FH, 002H, 000H, 000H, 002H, 000H, 005H, 01FH, 001H, 024H, 001H, 001H, 010H, 026H
        BYTE    001H, 001H, 030H, 026H, 001H, 011H, 050H, 006H, 001H, 009H, 070H, 016H, 001H, 001H, 090H, 00EH
        BYTE    001H, 019H, 090H, 00EH, 001H, 001H, 0B0H, 026H, 007H, 003H, 008H, 015H, 007H, 00BH, 068H, 009H
        BYTE    007H, 013H, 008H, 00DH, 007H, 01BH, 068H, 009H, 007H, 023H, 008H, 015H, 00AH, 001H, 001H, 00AH
        BYTE    001H, 007H, 00AH, 001H, 01FH, 00AH, 001H, 026H, 00AH, 005H, 001H, 00AH, 005H, 00FH, 00AH, 005H
        BYTE    017H, 00AH, 005H, 026H, 00AH, 00DH, 00FH, 00AH, 00DH, 017H, 00AH, 011H, 001H, 00AH, 011H, 007H
        BYTE    00AH, 011H, 01FH, 00AH, 011H, 026H, 00AH, 015H, 001H, 00AH, 015H, 00FH, 00AH, 015H, 017H, 00AH
        BYTE    015H, 026H, 0FFH, 0FEH
LV11    BYTE    009H, 013H, 00FH, 002H, 001H, 000H, 002H, 000H, 00DH, 019H, 011H, 01EH, 001H, 001H, 010H, 003H
        BYTE    001H, 008H, 010H, 010H, 001H, 01CH, 010H, 00BH, 001H, 001H, 030H, 010H, 001H, 015H, 030H, 012H
        BYTE    001H, 001H, 050H, 018H, 001H, 01DH, 050H, 00AH, 001H, 001H, 070H, 00AH, 001H, 00FH, 070H, 018H
        BYTE    001H, 001H, 090H, 017H, 001H, 01CH, 090H, 00BH, 001H, 001H, 0B0H, 01FH, 001H, 023H, 0B0H, 004H
        BYTE    007H, 001H, 008H, 005H, 007H, 001H, 048H, 005H, 007H, 005H, 028H, 005H, 007H, 005H, 088H, 005H
        BYTE    007H, 009H, 008H, 005H, 007H, 009H, 068H, 005H, 007H, 00FH, 028H, 009H, 007H, 00FH, 088H, 005H
        BYTE    007H, 015H, 008H, 011H, 007H, 01DH, 008H, 005H, 007H, 01DH, 048H, 005H, 007H, 01DH, 088H, 005H
        BYTE    007H, 025H, 028H, 005H, 007H, 025H, 068H, 009H, 00AH, 001H, 00FH, 00AH, 001H, 021H, 00AH, 001H
        BYTE    026H, 00AH, 005H, 007H, 00AH, 005H, 019H, 00AH, 005H, 021H, 00AH, 009H, 009H, 00AH, 009H, 018H
        BYTE    00AH, 009H, 021H, 00AH, 00DH, 006H, 00AH, 00DH, 019H, 00AH, 011H, 001H, 00AH, 011H, 021H, 00AH
        BYTE    015H, 001H, 00AH, 015H, 009H, 00AH, 015H, 018H, 0FFH, 0FEH
LV12    BYTE    015H, 013H, 00FH, 000H, 000H, 002H, 002H, 000H, 007H, 00EH, 006H, 013H, 001H, 001H, 010H, 006H
        BYTE    001H, 010H, 010H, 008H, 001H, 021H, 010H, 006H, 001H, 00FH, 030H, 00AH, 001H, 00EH, 050H, 005H
        BYTE    001H, 015H, 050H, 005H, 001H, 00DH, 07CH, 006H, 001H, 015H, 07CH, 006H, 001H, 010H, 094H, 008H
        BYTE    001H, 001H, 0B0H, 026H, 007H, 002H, 008H, 015H, 007H, 024H, 008H, 015H, 007H, 013H, 008H, 006H
        BYTE    007H, 010H, 028H, 005H, 007H, 016H, 028H, 005H, 007H, 010H, 074H, 004H, 007H, 016H, 074H, 004H
        BYTE    007H, 013H, 088H, 005H, 009H, 00FH, 056H, 005H, 009H, 018H, 046H, 009H, 00AH, 001H, 006H, 00AH
        BYTE    001H, 010H, 00AH, 001H, 017H, 00AH, 001H, 021H, 00AH, 001H, 011H, 00AH, 015H, 00DH, 00AH, 005H
        BYTE    00FH, 00AH, 011H, 016H, 00AH, 00EH, 01AH, 00AH, 015H, 01DH, 0FFH, 0FEH
LV13    BYTE    001H, 025H, 00FH, 000H, 002H, 000H, 002H, 000H, 001H, 001H, 010H, 026H, 001H, 001H, 0B0H, 026H
        BYTE    001H, 002H, 038H, 019H, 001H, 022H, 038H, 004H, 001H, 002H, 060H, 00EH, 001H, 018H, 060H, 00EH
        BYTE    001H, 002H, 088H, 004H, 001H, 00DH, 088H, 019H, 002H, 01BH, 036H, 004H, 0FEH, 002H, 010H, 05EH
        BYTE    004H, 0FEH, 002H, 006H, 086H, 004H, 0FEH, 002H, 01FH, 032H, 003H, 002H, 002H, 014H, 058H, 004H
        BYTE    002H, 002H, 00AH, 082H, 003H, 002H, 009H, 001H, 016H, 013H, 009H, 026H, 016H, 013H, 007H, 002H
        BYTE    008H, 006H, 007H, 002H, 058H, 006H, 007H, 024H, 030H, 006H, 007H, 024H, 080H, 006H, 00AH, 015H
        BYTE    002H, 00AH, 015H, 025H, 00AH, 006H, 003H, 00AH, 006H, 025H, 00AH, 015H, 01AH, 00AH, 001H, 01AH
        BYTE    00AH, 00BH, 00EH, 00AH, 015H, 00CH, 00AH, 006H, 00AH, 00AH, 001H, 007H, 00AH, 010H, 004H, 0FFH
        BYTE    0FEH
LV14    BYTE    001H, 013H, 00FH, 002H, 000H, 001H, 002H, 000H, 00BH, 00FH, 010H, 01EH, 011H, 005H, 001H, 001H
        BYTE    010H, 026H, 001H, 011H, 01AH, 006H, 001H, 001H, 038H, 00AH, 001H, 00DH, 038H, 00EH, 001H, 01DH
        BYTE    038H, 00AH, 001H, 011H, 042H, 006H, 001H, 001H, 060H, 026H, 001H, 011H, 06AH, 006H, 001H, 001H
        BYTE    088H, 00AH, 001H, 00DH, 088H, 00EH, 001H, 01DH, 088H, 00AH, 001H, 011H, 092H, 006H, 001H, 001H
        BYTE    0B0H, 026H, 007H, 004H, 008H, 015H, 007H, 022H, 008H, 015H, 00AH, 001H, 002H, 00AH, 001H, 00AH
        BYTE    00AH, 001H, 01DH, 00AH, 001H, 025H, 00AH, 006H, 002H, 00AH, 006H, 025H, 00AH, 00EH, 002H, 00AH
        BYTE    00EH, 025H, 00AH, 015H, 00AH, 00AH, 015H, 01DH, 0FFH, 001H, 002H, 004H, 013H, 01AH, 002H, 009H
        BYTE    013H, 010H, 003H, 0FFH, 006H, 002H, 00BH, 013H, 020H, 001H, 0FFH, 0FEH
LV15    BYTE    011H, 013H, 00FH, 000H, 001H, 001H, 002H, 000H, 007H, 007H, 001H, 001H, 01CH, 004H, 001H, 009H
        BYTE    01CH, 005H, 001H, 011H, 024H, 006H, 001H, 01AH, 01CH, 005H, 001H, 023H, 01CH, 004H, 001H, 006H
        BYTE    044H, 007H, 001H, 01BH, 044H, 007H, 001H, 001H, 064H, 009H, 001H, 01EH, 064H, 009H, 001H, 012H
        BYTE    064H, 004H, 001H, 007H, 084H, 004H, 001H, 01DH, 084H, 004H, 001H, 001H, 090H, 004H, 001H, 023H
        BYTE    090H, 004H, 001H, 001H, 0B0H, 00AH, 001H, 01DH, 0B0H, 00AH, 001H, 011H, 090H, 006H, 002H, 017H
        BYTE    022H, 003H, 0FEH, 002H, 017H, 090H, 006H, 0FEH, 002H, 00EH, 01EH, 003H, 002H, 002H, 00BH, 086H
        BYTE    006H, 002H, 007H, 003H, 05CH, 00AH, 007H, 007H, 03CH, 00EH, 007H, 00BH, 014H, 006H, 007H, 01BH
        BYTE    014H, 006H, 007H, 01FH, 03CH, 00EH, 007H, 023H, 05CH, 00AH, 007H, 013H, 088H, 005H, 009H, 001H
        BYTE    022H, 008H, 009H, 026H, 022H, 008H, 001H, 00EH, 056H, 003H, 001H, 017H, 056H, 003H, 001H, 00EH
        BYTE    0AEH, 003H, 001H, 017H, 0AEH, 003H, 00AH, 001H, 001H, 00AH, 001H, 010H, 00AH, 001H, 017H, 00AH
        BYTE    001H, 026H, 00AH, 005H, 008H, 00AH, 005H, 01FH, 00AH, 00AH, 00FH, 00AH, 00AH, 018H, 00AH, 011H
        BYTE    001H, 00AH, 011H, 026H, 00AH, 015H, 001H, 00AH, 015H, 00FH, 00AH, 015H, 018H, 00AH, 015H, 026H
        BYTE    0FFH, 001H, 010H, 004H, 014H, 024H, 003H, 0FFH, 001H, 017H, 004H, 011H, 024H, 003H, 0FFH, 011H
        BYTE    001H, 005H, 00BH, 086H, 005H, 002H, 0FFH, 011H, 026H, 005H, 018H, 08EH, 005H, 0FEH, 0FFH, 015H
        BYTE    001H, 005H, 00BH, 086H, 005H, 002H, 0FFH, 015H, 026H, 005H, 018H, 08EH, 005H, 0FEH, 0FFH, 0FEH
LV16    BYTE    015H, 001H, 00FH, 003H, 000H, 000H, 002H, 000H, 00BH, 002H, 006H, 01CH, 003H, 024H, 001H, 001H
        BYTE    020H, 004H, 001H, 009H, 016H, 004H, 001H, 011H, 016H, 001H, 001H, 016H, 016H, 001H, 001H, 01BH
        BYTE    016H, 004H, 001H, 023H, 020H, 004H, 001H, 001H, 040H, 004H, 001H, 009H, 036H, 004H, 001H, 011H
        BYTE    036H, 006H, 001H, 01BH, 036H, 004H, 001H, 023H, 040H, 004H, 001H, 001H, 060H, 004H, 001H, 009H
        BYTE    06AH, 004H, 001H, 01BH, 06AH, 004H, 001H, 023H, 060H, 004H, 001H, 001H, 094H, 004H, 001H, 009H
        BYTE    08AH, 004H, 001H, 011H, 08AH, 006H, 001H, 01BH, 08AH, 004H, 001H, 023H, 094H, 004H, 001H, 001H
        BYTE    0B0H, 026H, 002H, 005H, 01EH, 004H, 0FEH, 002H, 005H, 03EH, 004H, 0FEH, 002H, 005H, 092H, 004H
        BYTE    0FEH, 002H, 01FH, 068H, 004H, 0FEH, 002H, 005H, 062H, 004H, 002H, 002H, 01FH, 018H, 004H, 002H
        BYTE    002H, 01FH, 038H, 004H, 002H, 002H, 01FH, 08CH, 004H, 002H, 007H, 00BH, 00EH, 005H, 007H, 001H
        BYTE    038H, 005H, 007H, 00BH, 062H, 005H, 007H, 001H, 08CH, 004H, 007H, 01BH, 00EH, 005H, 007H, 025H
        BYTE    038H, 005H, 007H, 01BH, 062H, 005H, 007H, 025H, 08CH, 004H, 007H, 011H, 02EH, 00BH, 007H, 015H
        BYTE    02EH, 00BH, 00AH, 002H, 006H, 00AH, 002H, 011H, 00AH, 002H, 016H, 00AH, 003H, 021H, 00AH, 007H
        BYTE    006H, 00AH, 007H, 021H, 00AH, 015H, 006H, 00AH, 015H, 011H, 00AH, 015H, 016H, 00AH, 015H, 021H
        BYTE    0FFH, 002H, 006H, 00AH, 015H, 026H, 0FFH, 003H, 021H, 00AH, 015H, 001H, 0FFH, 0FEH
LV17    BYTE    006H, 013H, 00FH, 000H, 001H, 002H, 002H, 000H, 00AH, 01FH, 008H, 008H, 001H, 001H, 010H, 009H
        BYTE    001H, 00EH, 010H, 004H, 001H, 016H, 010H, 004H, 001H, 01EH, 010H, 009H, 001H, 001H, 02CH, 004H
        BYTE    001H, 007H, 030H, 001H, 001H, 00AH, 038H, 004H, 001H, 011H, 038H, 006H, 001H, 01AH, 038H, 004H
        BYTE    001H, 020H, 030H, 001H, 001H, 023H, 02CH, 004H, 001H, 001H, 058H, 004H, 001H, 00AH, 058H, 004H
        BYTE    001H, 011H, 060H, 006H, 001H, 01AH, 058H, 004H, 001H, 023H, 058H, 004H, 001H, 001H, 084H, 004H
        BYTE    001H, 010H, 090H, 008H, 001H, 023H, 084H, 004H, 001H, 001H, 0B0H, 026H, 002H, 007H, 05EH, 003H
        BYTE    0FEH, 002H, 017H, 05EH, 003H, 0FEH, 002H, 020H, 05EH, 003H, 0FEH, 002H, 005H, 082H, 003H, 0FEH
        BYTE    002H, 018H, 08EH, 009H, 0FEH, 002H, 005H, 05AH, 002H, 002H, 002H, 00EH, 05AH, 003H, 002H, 002H
        BYTE    01EH, 05AH, 002H, 002H, 002H, 008H, 080H, 008H, 002H, 002H, 020H, 07EH, 003H, 002H, 009H, 004H
        BYTE    032H, 003H, 009H, 023H, 032H, 003H, 009H, 00BH, 05EH, 003H, 009H, 01BH, 05EH, 003H, 009H, 004H
        BYTE    08AH, 003H, 009H, 023H, 08AH, 003H, 009H, 00BH, 034H, 003H, 009H, 01BH, 034H, 003H, 007H, 002H
        BYTE    008H, 004H, 007H, 002H, 050H, 00CH, 007H, 011H, 088H, 005H, 007H, 015H, 088H, 005H, 007H, 013H
        BYTE    030H, 00CH, 007H, 024H, 008H, 004H, 007H, 024H, 050H, 00CH, 00AH, 001H, 007H, 00AH, 001H, 00FH
        BYTE    00AH, 001H, 017H, 00AH, 001H, 020H, 00AH, 009H, 007H, 00AH, 009H, 020H, 00AH, 00EH, 007H, 00AH
        BYTE    00EH, 00FH, 00AH, 00EH, 017H, 00AH, 00EH, 020H, 00AH, 015H, 001H, 00AH, 012H, 009H, 00AH, 012H
        BYTE    01EH, 00AH, 015H, 026H, 0FFH, 015H, 001H, 008H, 002H, 090H, 002H, 0FFH, 015H, 026H, 008H, 024H
        BYTE    090H, 002H, 0FFH, 0FEH
LV18    BYTE    015H, 013H, 00FH, 000H, 002H, 001H, 002H, 000H, 00BH, 004H, 001H, 00BH, 010H, 004H, 001H, 012H
        BYTE    010H, 004H, 001H, 019H, 010H, 004H, 001H, 001H, 01EH, 004H, 001H, 023H, 01EH, 004H, 001H, 001H
        BYTE    03EH, 003H, 001H, 024H, 03EH, 003H, 001H, 006H, 044H, 01CH, 001H, 007H, 064H, 01AH, 001H, 001H
        BYTE    06AH, 004H, 001H, 023H, 06AH, 004H, 001H, 001H, 08AH, 003H, 001H, 024H, 08AH, 003H, 001H, 006H
        BYTE    090H, 006H, 001H, 010H, 090H, 008H, 001H, 01CH, 090H, 006H, 001H, 001H, 0B0H, 026H, 002H, 005H
        BYTE    01CH, 006H, 0FEH, 002H, 005H, 068H, 002H, 0FEH, 002H, 022H, 042H, 002H, 0FEH, 002H, 022H, 08EH
        BYTE    002H, 0FEH, 002H, 01DH, 012H, 006H, 002H, 002H, 004H, 040H, 002H, 002H, 002H, 021H, 066H, 002H
        BYTE    002H, 002H, 004H, 08CH, 002H, 002H, 007H, 001H, 016H, 005H, 007H, 001H, 062H, 005H, 007H, 008H
        BYTE    03CH, 005H, 007H, 008H, 088H, 005H, 007H, 01EH, 03CH, 005H, 007H, 01EH, 088H, 005H, 007H, 025H
        BYTE    016H, 005H, 007H, 025H, 062H, 005H, 007H, 013H, 02EH, 001H, 007H, 013H, 036H, 001H, 007H, 013H
        BYTE    03EH, 001H, 007H, 013H, 046H, 001H, 007H, 013H, 04EH, 001H, 007H, 013H, 056H, 001H, 007H, 013H
        BYTE    05EH, 001H, 007H, 013H, 066H, 001H, 007H, 013H, 06EH, 001H, 007H, 013H, 076H, 001H, 007H, 013H
        BYTE    07EH, 001H, 007H, 013H, 086H, 001H, 00AH, 001H, 00EH, 00AH, 001H, 019H, 00AH, 00AH, 006H, 00AH
        BYTE    00AH, 021H, 00AH, 00EH, 012H, 00AH, 00EH, 015H, 00AH, 015H, 001H, 00AH, 015H, 00FH, 00AH, 015H
        BYTE    017H, 00AH, 015H, 026H, 0FFH, 00AH, 006H, 004H, 014H, 044H, 007H, 00AH, 006H, 015H, 0FFH, 00AH
        BYTE    021H, 004H, 00DH, 044H, 007H, 00AH, 006H, 012H, 0FFH, 015H, 001H, 004H, 014H, 064H, 007H, 00AH
        BYTE    00AH, 015H, 0FFH, 015H, 026H, 004H, 00DH, 064H, 007H, 00AH, 00AH, 012H, 0FFH, 0FEH
LV19    BYTE    015H, 003H, 00FH, 002H, 001H, 000H, 002H, 000H, 011H, 00DH, 009H, 019H, 001H, 001H, 010H, 015H
        BYTE    001H, 001H, 030H, 015H, 001H, 025H, 030H, 002H, 001H, 001H, 050H, 00BH, 001H, 014H, 050H, 013H
        BYTE    001H, 001H, 070H, 00BH, 001H, 008H, 098H, 004H, 001H, 00CH, 090H, 01BH, 001H, 001H, 0B0H, 026H
        BYTE    002H, 016H, 010H, 00FH, 002H, 007H, 003H, 068H, 009H, 007H, 00FH, 020H, 00EH, 007H, 023H, 048H
        BYTE    00DH, 009H, 01DH, 026H, 004H, 009H, 016H, 056H, 006H, 009H, 01AH, 056H, 006H, 009H, 01FH, 056H
        BYTE    006H, 009H, 019H, 046H, 009H, 009H, 01CH, 046H, 009H, 00AH, 001H, 007H, 00AH, 004H, 025H, 00AH
        BYTE    005H, 001H, 00AH, 009H, 006H, 00AH, 009H, 026H, 00AH, 009H, 017H, 00AH, 009H, 01EH, 00AH, 00DH
        BYTE    001H, 00AH, 011H, 009H, 00AH, 011H, 026H, 00AH, 015H, 001H, 00AH, 015H, 009H, 00AH, 015H, 016H
        BYTE    00AH, 015H, 01EH, 0FFH, 001H, 007H, 009H, 00BH, 008H, 004H, 0FFH, 004H, 025H, 009H, 001H, 036H
        BYTE    002H, 0FFH, 005H, 001H, 004H, 00CH, 010H, 00AH, 0FFH, 009H, 006H, 004H, 008H, 050H, 004H, 004H
        BYTE    014H, 090H, 00DH, 001H, 014H, 098H, 00DH, 0FFH, 009H, 026H, 008H, 023H, 068H, 001H, 0FFH, 009H
        BYTE    017H, 003H, 017H, 050H, 001H, 000H, 0FFH, 009H, 01EH, 003H, 01EH, 050H, 001H, 000H, 0FFH, 00DH
        BYTE    001H, 008H, 003H, 080H, 001H, 0FFH, 011H, 009H, 005H, 016H, 010H, 00FH, 002H, 004H, 025H, 030H
        BYTE    002H, 001H, 025H, 010H, 002H, 002H, 016H, 02EH, 00FH, 0FEH, 0FFH, 011H, 026H, 008H, 023H, 070H
        BYTE    001H, 0FFH, 015H, 001H, 008H, 003H, 088H, 001H, 0FFH, 015H, 009H, 004H, 008H, 098H, 004H, 0FFH
        BYTE    015H, 016H, 004H, 017H, 0B0H, 007H, 0FFH, 015H, 01EH, 004H, 017H, 0B0H, 007H, 0FFH, 0FEH
LV20    BYTE    009H, 013H, 00FH, 000H, 000H, 003H, 003H, 000H, 008H, 004H, 005H, 01CH, 012H, 00AH, 001H, 001H
        BYTE    010H, 006H, 001H, 011H, 010H, 006H, 001H, 021H, 010H, 006H, 001H, 001H, 038H, 006H, 001H, 00BH
        BYTE    042H, 004H, 001H, 011H, 04EH, 006H, 001H, 019H, 042H, 004H, 001H, 021H, 038H, 006H, 001H, 001H
        BYTE    060H, 008H, 001H, 01FH, 060H, 008H, 001H, 001H, 088H, 005H, 001H, 00BH, 088H, 012H, 001H, 022H
        BYTE    088H, 005H, 001H, 001H, 0B0H, 026H, 002H, 007H, 012H, 005H, 002H, 002H, 017H, 012H, 005H, 002H
        BYTE    002H, 007H, 03AH, 004H, 002H, 002H, 00CH, 01AH, 005H, 0FEH, 002H, 01CH, 01AH, 005H, 0FEH, 002H
        BYTE    01DH, 040H, 004H, 0FEH, 007H, 001H, 008H, 006H, 007H, 013H, 008H, 010H, 007H, 025H, 008H, 006H
        BYTE    007H, 001H, 080H, 006H, 007H, 010H, 080H, 006H, 007H, 016H, 080H, 006H, 007H, 025H, 080H, 006H
        BYTE    009H, 001H, 03EH, 004H, 009H, 00DH, 042H, 009H, 009H, 01AH, 042H, 009H, 009H, 026H, 03EH, 004H
        BYTE    009H, 00CH, 03AH, 00CH, 009H, 01BH, 03AH, 00CH, 00AH, 002H, 00BH, 00AH, 002H, 01BH, 00AH, 006H
        BYTE    004H, 00AH, 006H, 00BH, 00AH, 006H, 01BH, 00AH, 006H, 023H, 00AH, 009H, 002H, 00AH, 009H, 025H
        BYTE    00AH, 012H, 004H, 00AH, 012H, 023H, 00AH, 015H, 00BH, 00AH, 015H, 013H, 00AH, 015H, 01BH, 0FFH
        BYTE    002H, 00BH, 005H, 00DH, 018H, 004H, 0FEH, 0FFH, 002H, 01BH, 005H, 017H, 012H, 004H, 002H, 0FFH
        BYTE    006H, 00BH, 008H, 013H, 030H, 001H, 0FFH, 006H, 01BH, 008H, 013H, 038H, 001H, 0FFH, 009H, 002H
        BYTE    005H, 007H, 03AH, 004H, 002H, 0FFH, 009H, 025H, 005H, 01DH, 040H, 004H, 0FEH, 0FFH, 015H, 00BH
        BYTE    008H, 010H, 098H, 002H, 0FFH, 015H, 013H, 008H, 013H, 060H, 002H, 0FFH, 015H, 01BH, 008H, 016H
        BYTE    098H, 002H, 0FFH, 0FEH
LV21    BYTE    010H, 013H, 00FH, 002H, 001H, 000H, 003H, 000H, 006H, 01DH, 00BH, 004H, 001H, 001H, 010H, 00CH
        BYTE    001H, 01BH, 010H, 00CH, 001H, 001H, 038H, 00CH, 001H, 01BH, 038H, 00CH, 001H, 001H, 088H, 00CH
        BYTE    001H, 01BH, 088H, 00CH, 001H, 010H, 010H, 008H, 001H, 001H, 0B0H, 008H, 001H, 01FH, 0B0H, 008H
        BYTE    001H, 001H, 060H, 00FH, 001H, 018H, 060H, 00FH, 001H, 011H, 038H, 006H, 001H, 010H, 088H, 008H
        BYTE    001H, 010H, 0ACH, 008H, 001H, 00FH, 0AEH, 00AH, 001H, 00EH, 0B0H, 00CH, 007H, 006H, 008H, 00BH
        BYTE    007H, 020H, 008H, 00BH, 007H, 00BH, 058H, 006H, 007H, 01BH, 058H, 006H, 007H, 001H, 080H, 006H
        BYTE    007H, 025H, 080H, 006H, 007H, 006H, 080H, 006H, 007H, 020H, 080H, 006H, 007H, 013H, 030H, 00FH
        BYTE    00AH, 001H, 002H, 00AH, 001H, 025H, 00AH, 006H, 00AH, 00AH, 005H, 013H, 00AH, 006H, 01DH, 00AH
        BYTE    009H, 002H, 00AH, 009H, 00BH, 00AH, 009H, 01CH, 00AH, 009H, 025H, 00AH, 00EH, 004H, 00AH, 00EH
        BYTE    023H, 00AH, 015H, 004H, 00AH, 014H, 013H, 00AH, 015H, 023H, 0FFH, 001H, 002H, 001H, 005H, 060H
        BYTE    003H, 0FFH, 001H, 025H, 001H, 020H, 060H, 003H, 0FFH, 006H, 00AH, 001H, 00DH, 038H, 004H, 001H
        BYTE    017H, 038H, 004H, 0FFH, 006H, 01DH, 001H, 00DH, 038H, 004H, 001H, 017H, 038H, 004H, 0FFH, 009H
        BYTE    002H, 001H, 005H, 060H, 003H, 0FFH, 009H, 00BH, 001H, 010H, 060H, 008H, 0FFH, 009H, 01CH, 001H
        BYTE    010H, 060H, 008H, 0FFH, 009H, 025H, 001H, 020H, 060H, 003H, 0FFH, 00EH, 023H, 001H, 010H, 060H
        BYTE    008H, 0FFH, 014H, 013H, 001H, 00DH, 088H, 003H, 001H, 018H, 088H, 003H, 0FFH, 0FEH
LV22    BYTE    014H, 025H, 00FH, 000H, 003H, 000H, 003H, 000H, 001H, 010H, 010H, 017H, 001H, 00EH, 030H, 019H
        BYTE    001H, 001H, 050H, 017H, 001H, 01DH, 050H, 00AH, 001H, 001H, 070H, 00CH, 001H, 015H, 070H, 012H
        BYTE    001H, 009H, 090H, 010H, 001H, 001H, 0B0H, 013H, 002H, 001H, 016H, 00DH, 002H, 002H, 019H, 092H
        BYTE    00EH, 002H, 007H, 016H, 008H, 005H, 007H, 025H, 008H, 00DH, 007H, 010H, 028H, 005H, 007H, 01DH
        BYTE    028H, 005H, 007H, 009H, 048H, 009H, 007H, 016H, 048H, 009H, 007H, 003H, 068H, 009H, 007H, 010H
        BYTE    088H, 005H, 00AH, 002H, 001H, 00AH, 002H, 007H, 00AH, 001H, 010H, 00AH, 001H, 020H, 00AH, 005H
        BYTE    020H, 00AH, 009H, 001H, 00AH, 009H, 00EH, 00AH, 009H, 020H, 00AH, 00DH, 001H, 00AH, 00DH, 01FH
        BYTE    00AH, 011H, 020H, 00AH, 015H, 001H, 00AH, 015H, 00EH, 0FFH, 005H, 020H, 008H, 025H, 020H, 002H
        BYTE    0FFH, 009H, 00EH, 008H, 025H, 038H, 002H, 0FFH, 00DH, 001H, 008H, 012H, 058H, 002H, 0FFH, 00DH
        BYTE    01FH, 008H, 025H, 058H, 002H, 0FFH, 015H, 00EH, 008H, 003H, 090H, 002H, 0FFH, 0FEH
LV23    BYTE    009H, 013H, 00FH, 001H, 000H, 002H, 003H, 000H, 001H, 01DH, 011H, 021H, 00FH, 009H, 001H, 001H
        BYTE    010H, 00BH, 001H, 010H, 010H, 008H, 001H, 01CH, 010H, 00BH, 001H, 001H, 030H, 002H, 001H, 012H
        BYTE    030H, 004H, 001H, 025H, 030H, 002H, 001H, 011H, 050H, 006H, 001H, 005H, 070H, 006H, 001H, 01DH
        BYTE    070H, 006H, 001H, 005H, 090H, 006H, 001H, 010H, 090H, 008H, 001H, 01DH, 090H, 006H, 001H, 001H
        BYTE    0B0H, 00AH, 001H, 00FH, 0B0H, 00AH, 001H, 01DH, 0B0H, 00AH, 002H, 023H, 06EH, 004H, 0FEH, 002H
        BYTE    001H, 068H, 004H, 002H, 002H, 003H, 04EH, 002H, 002H, 002H, 006H, 032H, 002H, 002H, 002H, 009H
        BYTE    04EH, 002H, 002H, 002H, 00CH, 032H, 002H, 002H, 002H, 019H, 032H, 002H, 002H, 002H, 01CH, 04EH
        BYTE    002H, 002H, 002H, 01FH, 032H, 002H, 002H, 002H, 022H, 04EH, 002H, 002H, 002H, 005H, 04EH, 001H
        BYTE    002H, 002H, 008H, 032H, 001H, 002H, 002H, 00BH, 04EH, 001H, 002H, 002H, 00EH, 032H, 001H, 002H
        BYTE    002H, 01BH, 032H, 001H, 002H, 002H, 01EH, 04EH, 001H, 002H, 002H, 021H, 032H, 001H, 002H, 002H
        BYTE    024H, 04EH, 001H, 002H, 007H, 013H, 008H, 009H, 007H, 007H, 068H, 009H, 007H, 01FH, 068H, 009H
        BYTE    007H, 013H, 088H, 005H, 009H, 001H, 06EH, 008H, 009H, 007H, 03AH, 004H, 009H, 00AH, 016H, 004H
        BYTE    009H, 00AH, 056H, 003H, 009H, 011H, 056H, 007H, 009H, 01DH, 016H, 004H, 009H, 01DH, 056H, 003H
        BYTE    009H, 020H, 03AH, 004H, 009H, 026H, 06EH, 008H, 009H, 016H, 056H, 007H, 009H, 004H, 008H, 006H
        BYTE    009H, 001H, 028H, 007H, 009H, 00DH, 02AH, 00EH, 009H, 01AH, 02AH, 00EH, 009H, 023H, 008H, 006H
        BYTE    009H, 026H, 028H, 007H, 00AH, 001H, 001H, 00AH, 001H, 010H, 00AH, 001H, 017H, 00AH, 001H, 026H
        BYTE    00AH, 005H, 008H, 00AH, 005H, 01FH, 00AH, 00DH, 00EH, 00AH, 00DH, 019H, 00AH, 011H, 001H, 00AH
        BYTE    011H, 010H, 00AH, 011H, 017H, 00AH, 011H, 026H, 00AH, 015H, 009H, 00AH, 015H, 00FH, 00AH, 015H
        BYTE    018H, 00AH, 015H, 01EH, 0FFH, 011H, 001H, 009H, 001H, 06EH, 009H, 0FFH, 011H, 026H, 009H, 026H
        BYTE    06EH, 009H, 0FFH, 0FEH
LV24    BYTE    015H, 01EH, 00FH, 000H, 000H, 001H, 003H, 001H, 006H, 01FH, 001H, 002H, 010H, 005H, 001H, 015H
        BYTE    024H, 004H, 001H, 01FH, 010H, 008H, 001H, 00DH, 036H, 004H, 001H, 01AH, 036H, 007H, 001H, 001H
        BYTE    058H, 00AH, 001H, 011H, 072H, 00AH, 001H, 002H, 088H, 005H, 001H, 020H, 088H, 006H, 001H, 016H
        BYTE    090H, 006H, 001H, 001H, 0B0H, 006H, 001H, 011H, 0B0H, 016H, 002H, 01CH, 016H, 003H, 0FEH, 002H
        BYTE    007H, 0AEH, 00FH, 0FEH, 002H, 007H, 012H, 006H, 002H, 002H, 011H, 01CH, 004H, 002H, 007H, 003H
        BYTE    008H, 00AH, 007H, 003H, 080H, 006H, 007H, 023H, 008H, 008H, 007H, 023H, 080H, 006H, 009H, 00AH
        BYTE    05EH, 004H, 009H, 00FH, 03CH, 003H, 009H, 018H, 096H, 002H, 009H, 016H, 01CH, 00DH, 009H, 020H
        BYTE    030H, 00AH, 00AH, 001H, 016H, 00AH, 001H, 026H, 00AH, 005H, 00EH, 00AH, 005H, 021H, 00AH, 00AH
        BYTE    001H, 00AH, 00DH, 00EH, 00AH, 00DH, 01DH, 00AH, 011H, 009H, 00AH, 015H, 001H, 00AH, 015H, 011H
        BYTE    00AH, 015H, 026H, 0FFH, 0FEH
LV25    BYTE    001H, 021H, 00FH, 003H, 000H, 000H, 003H, 000H, 005H, 008H, 015H, 01CH, 011H, 024H, 001H, 001H
        BYTE    010H, 026H, 001H, 001H, 030H, 017H, 001H, 01BH, 030H, 00CH, 001H, 001H, 050H, 00DH, 001H, 011H
        BYTE    050H, 00FH, 001H, 023H, 050H, 004H, 001H, 001H, 070H, 007H, 001H, 00CH, 070H, 01BH, 001H, 001H
        BYTE    090H, 011H, 001H, 01BH, 090H, 00CH, 001H, 001H, 0B0H, 00AH, 001H, 00EH, 0B0H, 015H, 007H, 001H
        BYTE    008H, 011H, 007H, 009H, 088H, 005H, 007H, 00CH, 008H, 00DH, 007H, 010H, 068H, 009H, 007H, 016H
        BYTE    008H, 009H, 007H, 016H, 068H, 009H, 007H, 01BH, 048H, 009H, 007H, 021H, 008H, 005H, 007H, 021H
        BYTE    088H, 005H, 007H, 025H, 028H, 009H, 00AH, 015H, 001H, 00AH, 015H, 007H, 00AH, 00DH, 011H, 00AH
        BYTE    001H, 01BH, 00AH, 001H, 011H, 00AH, 00DH, 001H, 00AH, 015H, 01FH, 00AH, 00DH, 021H, 00AH, 009H
        BYTE    024H, 00AH, 009H, 01CH, 00AH, 009H, 00AH, 0FFH, 0FEH
LV26    BYTE    011H, 013H, 00FH, 002H, 002H, 000H, 003H, 000H, 001H, 01EH, 005H, 005H, 001H, 001H, 010H, 026H
        BYTE    001H, 001H, 030H, 00EH, 001H, 019H, 030H, 00EH, 001H, 003H, 050H, 006H, 001H, 00DH, 050H, 00EH
        BYTE    001H, 01FH, 050H, 006H, 001H, 001H, 070H, 010H, 001H, 017H, 070H, 010H, 001H, 001H, 090H, 00AH
        BYTE    001H, 012H, 090H, 004H, 001H, 01DH, 090H, 00AH, 001H, 001H, 0B0H, 010H, 001H, 017H, 0B0H, 010H
        BYTE    007H, 003H, 028H, 005H, 007H, 003H, 088H, 005H, 007H, 007H, 008H, 009H, 007H, 007H, 068H, 005H
        BYTE    007H, 00DH, 008H, 009H, 007H, 00DH, 068H, 009H, 007H, 013H, 048H, 009H, 007H, 019H, 008H, 009H
        BYTE    007H, 019H, 068H, 009H, 007H, 01FH, 008H, 009H, 007H, 01FH, 068H, 005H, 007H, 023H, 028H, 005H
        BYTE    007H, 023H, 088H, 005H, 009H, 00AH, 036H, 005H, 009H, 01CH, 036H, 005H, 009H, 013H, 096H, 003H
        BYTE    00AH, 001H, 001H, 00AH, 001H, 010H, 00AH, 001H, 017H, 00AH, 001H, 026H, 00AH, 005H, 001H, 00AH
        BYTE    005H, 026H, 00AH, 009H, 006H, 00AH, 009H, 010H, 00AH, 009H, 017H, 00AH, 009H, 021H, 00AH, 00DH
        BYTE    001H, 00AH, 00DH, 010H, 00AH, 00DH, 017H, 00AH, 00DH, 026H, 00AH, 011H, 009H, 00AH, 011H, 01EH
        BYTE    00AH, 015H, 007H, 00AH, 015H, 01FH, 0FFH, 009H, 010H, 007H, 00DH, 050H, 003H, 0FFH, 009H, 017H
        BYTE    007H, 019H, 050H, 003H, 0FFH, 011H, 009H, 007H, 019H, 050H, 003H, 0FFH, 011H, 01EH, 007H, 00DH
        BYTE    050H, 003H, 0FFH, 015H, 007H, 007H, 019H, 050H, 003H, 0FFH, 015H, 01FH, 007H, 00DH, 050H, 003H
        BYTE    0FFH, 0FEH
LV27    BYTE    012H, 013H, 00FH, 000H, 001H, 003H, 003H, 000H, 005H, 01FH, 00CH, 01DH, 00DH, 01DH, 001H, 001H
        BYTE    020H, 004H, 001H, 009H, 020H, 002H, 001H, 013H, 028H, 002H, 001H, 01DH, 020H, 002H, 001H, 023H
        BYTE    020H, 004H, 001H, 001H, 040H, 007H, 001H, 010H, 048H, 008H, 001H, 020H, 040H, 007H, 001H, 001H
        BYTE    068H, 00AH, 001H, 00EH, 070H, 00CH, 001H, 01DH, 068H, 00AH, 001H, 001H, 088H, 004H, 001H, 008H
        BYTE    090H, 003H, 001H, 00EH, 098H, 00CH, 001H, 01DH, 090H, 003H, 001H, 023H, 088H, 004H, 001H, 001H
        BYTE    0A8H, 006H, 001H, 00AH, 0B0H, 014H, 001H, 021H, 0A8H, 006H, 002H, 019H, 028H, 004H, 0FEH, 002H
        BYTE    01CH, 048H, 004H, 0FEH, 002H, 01AH, 06EH, 003H, 0FEH, 002H, 01AH, 096H, 003H, 0FEH, 002H, 01EH
        BYTE    0AEH, 003H, 0FEH, 002H, 020H, 08EH, 003H, 0FEH, 002H, 00BH, 022H, 004H, 002H, 002H, 008H, 042H
        BYTE    004H, 002H, 002H, 00BH, 06AH, 003H, 002H, 002H, 005H, 08AH, 003H, 002H, 002H, 00BH, 092H, 003H
        BYTE    002H, 002H, 007H, 0AAH, 003H, 002H, 007H, 002H, 038H, 00EH, 007H, 013H, 040H, 00BH, 007H, 024H
        BYTE    038H, 00EH, 009H, 013H, 02EH, 002H, 009H, 009H, 018H, 004H, 009H, 01DH, 018H, 004H, 00AH, 003H
        BYTE    001H, 00AH, 003H, 010H, 00AH, 003H, 017H, 00AH, 003H, 026H, 00AH, 007H, 007H, 00AH, 007H, 020H
        BYTE    00AH, 00CH, 007H, 00AH, 00BH, 011H, 00AH, 00BH, 016H, 00AH, 00CH, 020H, 00AH, 00FH, 009H, 00AH
        BYTE    00FH, 01EH, 00AH, 014H, 001H, 00AH, 014H, 011H, 00AH, 014H, 016H, 00AH, 014H, 026H, 0FFH, 007H
        BYTE    007H, 008H, 002H, 048H, 002H, 0FFH, 007H, 020H, 008H, 024H, 048H, 002H, 0FFH, 00BH, 011H, 005H
        BYTE    00BH, 06AH, 003H, 002H, 0FFH, 00BH, 016H, 005H, 01AH, 06EH, 003H, 0FEH, 0FFH, 00FH, 009H, 005H
        BYTE    00BH, 092H, 003H, 002H, 0FFH, 00FH, 01EH, 005H, 020H, 08EH, 003H, 0FEH, 0FFH, 014H, 001H, 008H
        BYTE    013H, 078H, 002H, 0FFH, 014H, 011H, 004H, 015H, 098H, 003H, 0FFH, 014H, 016H, 004H, 010H, 098H
        BYTE    003H, 0FFH, 014H, 026H, 008H, 013H, 078H, 002H, 0FFH, 0FEH
LV28    BYTE    001H, 00EH, 00FH, 003H, 001H, 000H, 003H, 000H, 011H, 004H, 011H, 01BH, 00DH, 00CH, 001H, 001H
        BYTE    010H, 00FH, 001H, 018H, 010H, 00FH, 001H, 001H, 030H, 00FH, 001H, 018H, 030H, 00FH, 001H, 001H
        BYTE    050H, 00FH, 001H, 018H, 050H, 00FH, 001H, 001H, 070H, 00FH, 001H, 018H, 070H, 00FH, 001H, 001H
        BYTE    090H, 00FH, 001H, 018H, 090H, 00FH, 001H, 001H, 0B0H, 011H, 001H, 016H, 0B0H, 011H, 007H, 00CH
        BYTE    008H, 005H, 007H, 00CH, 048H, 005H, 007H, 003H, 028H, 005H, 007H, 003H, 068H, 005H, 007H, 01AH
        BYTE    008H, 005H, 007H, 01AH, 048H, 005H, 007H, 023H, 028H, 005H, 007H, 023H, 068H, 005H, 009H, 001H
        BYTE    018H, 013H, 009H, 026H, 018H, 013H, 00AH, 001H, 001H, 00AH, 001H, 026H, 00AH, 005H, 007H, 00AH
        BYTE    005H, 01FH, 00AH, 009H, 007H, 00AH, 009H, 01FH, 00AH, 00DH, 007H, 00AH, 00DH, 01FH, 00AH, 011H
        BYTE    007H, 00AH, 011H, 01FH, 00AH, 015H, 006H, 00AH, 015H, 00EH, 00AH, 015H, 019H, 00AH, 015H, 021H
        BYTE    0FFH, 001H, 001H, 004H, 003H, 010H, 008H, 0FFH, 001H, 026H, 004H, 01DH, 010H, 008H, 0FFH, 005H
        BYTE    007H, 001H, 006H, 00AH, 002H, 0FFH, 005H, 01FH, 001H, 020H, 00AH, 002H, 0FFH, 009H, 007H, 008H
        BYTE    00CH, 018H, 002H, 0FFH, 009H, 01FH, 008H, 01AH, 018H, 002H, 0FFH, 00DH, 007H, 009H, 00FH, 076H
        BYTE    002H, 0FFH, 00DH, 01FH, 009H, 018H, 076H, 002H, 0FFH, 011H, 007H, 004H, 00CH, 090H, 004H, 0FFH
        BYTE    011H, 01FH, 004H, 018H, 090H, 004H, 0FFH, 0FEH
LV29    BYTE    00FH, 017H, 00FH, 002H, 001H, 002H, 003H, 000H, 001H, 009H, 001H, 024H, 007H, 010H, 00AH, 00DH
        BYTE    001H, 001H, 010H, 002H, 001H, 007H, 010H, 008H, 001H, 020H, 010H, 007H, 001H, 001H, 038H, 00CH
        BYTE    001H, 014H, 038H, 008H, 001H, 001H, 060H, 00EH, 001H, 014H, 060H, 008H, 001H, 023H, 050H, 004H
        BYTE    001H, 006H, 088H, 00BH, 001H, 014H, 080H, 008H, 001H, 01FH, 088H, 008H, 001H, 001H, 0B0H, 00CH
        BYTE    001H, 01BH, 0B0H, 00CH, 003H, 014H, 03EH, 003H, 006H, 003H, 01BH, 03EH, 003H, 006H, 002H, 00DH
        BYTE    036H, 013H, 0FEH, 002H, 01CH, 05EH, 007H, 0FEH, 002H, 011H, 086H, 003H, 0FEH, 002H, 01CH, 082H
        BYTE    003H, 002H, 007H, 003H, 030H, 010H, 007H, 009H, 008H, 006H, 007H, 009H, 080H, 006H, 007H, 017H
        BYTE    058H, 005H, 007H, 025H, 008H, 010H, 007H, 021H, 080H, 006H, 00AH, 001H, 001H, 00AH, 001H, 00EH
        BYTE    00AH, 002H, 016H, 00AH, 001H, 021H, 00AH, 006H, 006H, 00AH, 00AH, 00EH, 00AH, 009H, 017H, 00AH
        BYTE    009H, 021H, 00AH, 00EH, 00EH, 00AH, 015H, 001H, 00AH, 015H, 01DH, 00AH, 015H, 026H, 0FFH, 0FEH
LN0      TEXT    "FIRST SHIFT"
        BYTE    0
LN1      TEXT    "TIN PATROL"
        BYTE    0
LN2      TEXT    "HAILSTONES"
        BYTE    0
LN3      TEXT    "DRIFTERS"
        BYTE    0
LN4      TEXT    "NIGHT WINGS"
        BYTE    0
LN5      TEXT    "SCATTERED"
        BYTE    0
LN6      TEXT    "TIN PATROL II"
        BYTE    0
LN7      TEXT    "ROCKFALL"
        BYTE    0
LN8      TEXT    "PILLARS"
        BYTE    0
LN9      TEXT    "CROSSWINDS"
        BYTE    0
LN10     TEXT    "STAIRWELL"
        BYTE    0
LN11     TEXT    "THE WORKSHOP"
        BYTE    0
LN12     TEXT    "SPIRAL"
        BYTE    0
LN13     TEXT    "SLOPES"
        BYTE    0
LN14     TEXT    "NESTING"
        BYTE    0
LN15     TEXT    "HALFWAY HOUSE"
        BYTE    0
LN16     TEXT    "ASSEMBLY LINE"
        BYTE    0
LN17     TEXT    "ROPE MAZE"
        BYTE    0
LN18     TEXT    "THE SHAFT"
        BYTE    0
LN19     TEXT    "HANGING GARDEN"
        BYTE    0
LN20     TEXT    "TWIN SPIRES"
        BYTE    0
LN21     TEXT    "TOWER CLIMB"
        BYTE    0
LN22     TEXT    "DOWNHILL"
        BYTE    0
LN23     TEXT    "VINEYARD"
        BYTE    0
LN24     TEXT    "BLACKOUT"
        BYTE    0
LN25     TEXT    "GRIDLOCK"
        BYTE    0
LN26     TEXT    "THE ANTHILL"
        BYTE    0
LN27     TEXT    "ARCHES"
        BYTE    0
LN28     TEXT    "LADDER ALLEY"
        BYTE    0
LN29     TEXT    "LAST CALL"
        BYTE    0
TX1      TEXT    "SCORE"
        BYTE    0
TX2      TEXT    "MEN"
        BYTE    0
TX3      TEXT    "LEVEL"
        BYTE    0
TX4      TEXT    "BONUS"
        BYTE    0
TX5      TEXT    "J U M P M A N"
        BYTE    0
TX6      TEXT    "DEFUSE EVERY BOMB TO CLEAR A LEVEL."
        BYTE    0
TX7      TEXT    "BEWARE OF BULLETS, ROBOTS, ROCKS AND"
        BYTE    0
TX8      TEXT    "BATS, AND DO NOT FALL TOO FAR."
        BYTE    0
TX9      TEXT    "ARROWS   RUN AND CLIMB"
        BYTE    0
TX10     TEXT    "SPACE    JUMP (WHILE RUNNING: LONG)"
        BYTE    0
TX11     TEXT    "P  PAUSE    M  SOUND    ESC  QUIT"
        BYTE    0
TX12     TEXT    "START AT LEVEL"
        BYTE    0
TX13     TEXT    "(UP/DOWN)"
        BYTE    0
TX14     TEXT    "HIGH SCORE"
        BYTE    0
TX15     TEXT    "SPACE  START"
        BYTE    0
TX16     TEXT    "                                        "
        BYTE    0
TX17     TEXT    "LEVEL"
        BYTE    0
TX18     TEXT    "              "
        BYTE    0
TX19     TEXT    "  GAME  OVER  "
        BYTE    0
TX20     TEXT    "              "
        BYTE    0
TX21     TEXT    "NEW HIGH SCORE"
        BYTE    0
CHTAB
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0BFH, 092H, 0BFH, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 0BFH, 092H, 0BFH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 0BFH, 092H, 0BFH, 000H
        BYTE    000H, 000H, 000H, 000H, 000H, 000H, 0BFH, 092H, 050H, 050H, 05FH, 050H, 050H, 050H, 05FH, 050H
        BYTE    042H, 042H, 07EH, 042H, 042H, 042H, 07EH, 042H, 0C8H, 0C4H, 0C8H, 0C4H, 0C8H, 0C4H, 0C8H, 0C4H
        BYTE    0BFH, 092H, 0BFH, 050H, 050H, 050H, 05FH, 050H, 050H, 050H, 0BFH, 092H, 0BFH, 050H, 05FH, 050H
        BYTE    050H, 050H, 05FH, 050H, 0BFH, 092H, 0BFH, 050H, 050H, 050H, 05FH, 050H, 050H, 050H, 0BFH, 092H
        BYTE    0BFH, 092H, 0BFH, 042H, 042H, 042H, 07EH, 042H, 042H, 042H, 0BFH, 092H, 0BFH, 042H, 07EH, 042H
        BYTE    042H, 042H, 07EH, 042H, 0BFH, 092H, 0BFH, 042H, 042H, 042H, 07EH, 042H, 042H, 042H, 0BFH, 092H
        BYTE    0BFH, 092H, 0BFH, 0C4H, 0C8H, 0C4H, 0C8H, 0C4H, 0C8H, 0C4H, 0BFH, 092H, 0BFH, 0C4H, 0C8H, 0C4H
        BYTE    0C8H, 0C4H, 0C8H, 0C4H, 0BFH, 092H, 0BFH, 0C4H, 0C8H, 0C4H, 0C8H, 0C4H, 0C8H, 0C4H, 0BFH, 092H
        BYTE    064H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 064H, 000H, 000H, 000H, 000H, 000H
        BYTE    000H, 000H, 000H, 000H, 064H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 064H, 000H
        BYTE    082H, 0C4H, 01EH, 03FH, 037H, 03FH, 01EH, 000H, 0CCH, 0CEH, 01EH, 02DH, 00CH, 08CH, 0D2H, 0D2H
        BYTE    0CCH, 0CEH, 01EH, 00EH, 01AH, 08CH, 0D2H, 0E1H, 0CCH, 0DCH, 01EH, 02DH, 00CH, 08CH, 0D2H, 0D2H
        BYTE    0CCH, 0DCH, 01EH, 01CH, 016H, 08CH, 0D2H, 0E1H, 0ECH, 0ECH, 01EH, 00FH, 00CH, 08CH, 0D2H, 0D0H
        BYTE    0CDH, 0CDH, 01EH, 03CH, 00CH, 08CH, 0D2H, 0C2H, 0EDH, 01EH, 00CH, 00CH, 08CH, 0DEH, 0E1H, 000H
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
        BYTE    0DFH, 0C1H, 0C2H, 0C4H, 0C8H, 0D0H, 0DFH, 0C0H, 0E1H, 0EDH, 01EH, 00CH, 00CH, 08CH, 0D2H, 0D2H
        BYTE    000H, 0E0H, 0E9H, 03FH, 0E9H, 0E0H, 000H, 000H, 000H, 000H, 000H, 000H, 0E6H, 03FH, 0E6H, 000H
        BYTE    000H, 0DEH, 0EDH, 0FFH, 092H, 0FFH, 0A1H, 0A1H, 000H, 0DEH, 0EDH, 0FFH, 092H, 0FFH, 092H, 092H
        BYTE    092H, 08CH, 0ADH, 0DEH, 0FFH, 0D6H, 0CCH, 000H, 061H, 073H, 07FH, 0D2H, 04CH, 000H, 000H, 000H
        BYTE    000H, 000H, 04CH, 0D2H, 07FH, 073H, 061H, 000H, 000H, 000H, 0CCH, 0FFH, 0FFH, 0CCH, 000H, 000H
        BYTE    0BFH, 000H, 000H, 000H, 000H, 000H, 000H, 0BFH, 000H, 000H, 000H, 000H, 000H, 000H, 000H, 000H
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

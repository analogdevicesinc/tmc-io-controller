;*******************************************************************************
;* Copyright © 2026 Analog Devices, Inc.
;*******************************************************************************

; TMC6460 IO controller, Double SPI support

    RAM_VERSION_HH = $53 ; S 
    RAM_VERSION_HL = $50 ; P
    RAM_VERSION_LH = $49 ; I
    RAM_VERSION_LL = $06 ; v6.0 

    ; system register
    SYSTEM_CORE  = $00
    SYSTEM_TIMER = $01
    SYSTEM_CRC   = $02
	SELECT_MEM   = $00    
    
    ; system core
    SYS_CORE_MEM_SELECT_R    = $0
    SYS_CORE_MEM_SELECT_W    = $0
    SYS_CORE_INPUT_FILTER    = $1
    SYS_CORE_TIMEOUT_ADDR_L  = $2
    SYS_CORE_TIMEOUT_ADDR_H  = $3

    ; system timer unit
    SYSTIM_PRESCALER_LIMIT       = $0
    SYSTIM_COUNTER_LIMIT_WC      = $1
    SYSTIM_COUNTER_PULS_LIMIT_WC = $2
    SYSTIM_COUNTER_PULS_ACT_VALUE= $2
    SYSTIM_TIMER_LIMIT_WC        = $3
    SYSTIM_TIMER_ACT_VALUE       = $3
    SYSTIM_TIMEOUT_LIMIT_WC      = $4
    SYSTIM_TIMEOUT_ACT_VALUE     = $4
    SYSTIM_CTRL                  = $5
    SYSTIM_TIMER_LIMIT_WR_ONLY   = $7

    ; system crc unit
    SYSCRC_RESULT0 = $0
    SYSCRC_RESULT1 = $1
    SYSCRC_RESULT2 = $2
    SYSCRC_RESULT3 = $3

    SYSCRC_START   = $0
    SYSCRC_POLYNOM = $1
    SYSCRC_CTRL    = $2
    
    ; <wait_flag>
    WAIT_IN0 = 0
    WAIT_IN1 = 1
    WAIT_IN2 = 2
    WAIT_IN3 = 3
    WAIT_OVERFLOW_COUNT = 4
    WAIT_OVERFLOW_PULSE = 5
    WAIT_OVERFLOW_TIMER = 6
	NO_WAIT = 7

    ; <wait ctrl>
    WAIT_NO_ACTION = 0
    WAIT_START_TIMER = 1
    WAIT_STOP_TIMER = 2
    WAIT_IN0_INC_PULSE = 4
    WAIT_IN1_INC_PULSE = 5
    WAIT_IN2_INC_PULSE = 6
    WAIT_IN3_INC_PULSE = 7

    ; <in_flag>
    FLAG_IN0 = 0
    FLAG_IN1 = 1
    FLAG_IN2 = 2
    FLAG_IN3 = 3
    FLAG_IN0_CRC = 4
    FLAG_IN1_CRC = 5
    FLAG_IN2_CRC = 6
    FLAG_IN3_CRC = 7

    ; <out_flag>
    FLAG_OUT0 = 0
    FLAG_OUT1 = 1
    FLAG_OUT2 = 2
    FLAG_OUT3 = 3
    FLAG_OUT0_CRC = 4
    FLAG_OUT1_CRC = 5
    FLAG_OUT2_CRC = 6
    FLAG_OUT3_CRC = 7
     
    ; <sfset/clr_flag>
    SF_REG_OUT     = 0
    SF_REG_OUT_EN  = 1
    SF_REG_CRC     = 2
    SF_REG_SYS_EN  = 3
    SF_REG_SYS_RST = 4
    SF_BIT_OUT0    = 0
    SF_BIT_OUT1    = 1
    SF_BIT_OUT2    = 2
    SF_BIT_OUT3    = 3
    SF_BIT_OUT0CRC = 4
    SF_BIT_OUT1CRC = 5
    SF_BIT_OUT2CRC = 6
    SF_BIT_OUT3CRC = 7
    SF_BIT_OUT0_EN = 0
    SF_BIT_OUT1_EN = 1
    SF_BIT_OUT2_EN = 2
    SF_BIT_OUT3_EN = 3
    SF_BIT_COUNTEN = 0
    SF_BIT_TIMEREN = 1
    SF_BIT_TOUT_EN = 2
    SF_RST_COUNTER = 0
    SF_RST_PULSE   = 1
    SF_RST_TIMER   = 2
    SF_RST_TIMEOUT = 3

    ; regmap status bits
    RI_STATUS_REQ = $0
    RI_STATUS_WR  = $1
    RI_STATUS_RD  = $2
    RI_STATUS_REQ_FINISHED = $3 ; request completely done, data available
    RI_STATUS_REQ_COMPLETE = $4
    RI_STATUS_REQ_ACK      = $5

    ; reg addr
    BRAKE_CHOPPER_LIM_H  = $01
    BRAKE_CHOPPER_LIM_L  = $04

    STATUS_H         = $00
    STATUS_L         = $02
    IO_MATRIX_H      = $00
    IO_MATRIX_L      = $06
    PHI_EXT_A_ADDR_H = $02
    PHI_EXT_A_ADDR_L = $4D
    PHI_EXT_B_ADDR_H = $02
    PHI_EXT_B_ADDR_L = $4E

    IOC_COMMAND_H    = $03
    IOC_COMMAND_L    = $81

    ; reply regs (direct access)
    REPLY0_DATA_LL = $70 ; cmdReply => set to cmd input in case cmd processing is finished
    REPLY0_DATA_LH = $71 ; cmdReply => set to cmd input in case cmd processing is finished
    REPLY0_DATA_HL = $72 ; cmdReply => set to cmd input in case cmd processing is finished
    REPLY0_DATA_HH = $73 ; cmdReply => set to cmd input in case cmd processing is finished
    REPLY1_DATA_LL = $74 ; 
    REPLY1_DATA_LH = $75 ; 
    REPLY1_DATA_HL = $76 ; 
    REPLY1_DATA_HH = $77 ; 
    REPLY2_DATA_LL = $78 ; 
    REPLY2_DATA_LH = $79 ; 
    REPLY2_DATA_HL = $7A ; 
    REPLY2_DATA_HH = $7B ; 
    REPLY3_DATA_LL = $7C ; 
    REPLY3_DATA_LH = $7D ; 
    REPLY3_DATA_HL = $7E ; 
    REPLY3_DATA_HH = $7F ; 
	
	; program memory access unit
	MEM_CTRL   = $10
	MEM_DATA_L = $11
	MEM_DATA_H = $12
	MEM_ADDR_L = $13
	MEM_ADDR_H = $14

	; direct in/out access addr
    DIRECT_POL_SLCT = $20
	DIRECT_OUT_SLCT = $21
	DIRECT_IN2_SLCT = $22
	DIRECT_IN3_SLCT = $23

    GPIO_IN = $40

    ; Register interface access 
    RI_DATA_LL = $50
    RI_DATA_LH = $51
    RI_DATA_HL = $52
    RI_DATA_HH = $53
    RI_ADDR_L  = $54
    RI_ADDR_H  = $55 ; bit 7 is write_not_read, writing this register triggers regmap access
    RI_STATUS  = $56

    ; SPI encoder
    SPI_MODE        = $C0
    SPI_BIT_CNT     = $C1
    SPI_TARGET      = $C2
    SPI_OUT1_IN1_SW = $C3 ; no of bits to switch out[1] to in[1]
    SPI_BYTES_BITS  = $C4 ; [7]:>32bits [6]:25...32bits [5]:17...24bits [4]:9...16bits [3]:1...8bits
    SPI_BITS_ONLY   = $C5 ; only [2:0] of the bit no. (value stored as -1!)
    SPI_FINAL_SHIFT = $C6
    SPI_INV_ACT     = $C7
    SPI_CSN_DUR     = $C8
    SPI_PERIOD_HALF = $C9 
    SPI_STP_ACT     = $CA
    SPI_2ND_MASK    = $CB
    SPI_OUT1_ACT    = $CC
    SPI_CLK_EDGES   = $CD
    
    REPLY0_VALID_HH = $CF ; valid HH byte for spiEncController
    
    SPI_ADDR_HH     = $D0
    SPI_ADDR_HL     = $D1
    SPI_ADDR_LH     = $D2
    SPI_ADDR_LL     = $D3
    SPI_ADDR_LO     = $D4

    SPI_DATA1_HH    = $D5
    SPI_DATA1_HL    = $D6
    SPI_DATA1_LH    = $D7
    SPI_DATA1_LL    = $D8
    SPI_DATA2_HH    = $D9
    SPI_DATA2_HL    = $DA
    SPI_DATA2_LH    = $DB
    SPI_DATA2_LL    = $DC

    SPI_MASK1_LL    = $E0
    SPI_MASK1_LH    = $E1
    SPI_MASK1_HL    = $E2
    SPI_MASK1_HH    = $E3
    ; keep addr sequence from SPI_INV1_LL to SPI_MASK2_HH to not break loading sequence
    SPI_INV1_LL     = $E4
    SPI_INV1_LH     = $E5
    SPI_INV1_HL     = $E6
    SPI_INV1_HH     = $E7
    
    SPI_INV2_LL     = $E8
    SPI_INV2_LH     = $E9
    SPI_INV2_HL     = $EA
    SPI_INV2_HH     = $EB
    
    SPI_MASK2_LL    = $EC
    SPI_MASK2_LH    = $ED
    SPI_MASK2_HL    = $EE
    SPI_MASK2_HH    = $EF

    SPI_DATA_TMP0   = $F0
    SPI_DATA_TMP1   = $F1
    SPI_DATA_TMP2   = $F2
    SPI_DATA_TMP3   = $F3
    SPI_DATA_TMP4   = $F4

    SPI_DATA_TMP5   = $F6
    SPI_DATA_TMP6   = $F7
    SPI_DATA_TMP7   = $F8
    SPI_DATA_TMP8   = $F9
    SPI_DATA_TMP9   = $FA
    

BOOT_ENTRY:
    LDI $00, r0
    LDI $00, r1
    LDI $00, r2
    LDI $00, r3
    LDI $00, r4
    LDI $00, r5
    LDI $00, r6
    LDI $00, r7

NB_WAIT_CMD:
    CALL REGMAP_READ ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = READ_LL ; r3 = READ_LH ; r4 = READ_HL ; r5 = READ_HH
    LDI IOC_COMMAND_L, r0
    LDI IOC_COMMAND_H, r1

    ;Compare with prev command
    LD REPLY0_DATA_LL, r0
    LD REPLY0_DATA_LH, r1
    COMP NE r0, r2
    JC NB_NEW_COMMAND

    LD REPLY0_DATA_HL, r0
    COMP NE r1, r3
    JC NB_NEW_COMMAND

    LD REPLY0_DATA_HH, r1
    COMP NE r0, r4
    JC NB_NEW_COMMAND

    COMP NE r1, r5
    JC NB_NEW_COMMAND

    JA NB_WAIT_CMD  ; If command was already done keep waiting

NB_NEW_COMMAND:
    LDI  $80            , r0
    ST   DIRECT_OUT_SLCT, r0 ; direct_out3 = cmdVsReply flag => can be used as INTR
    LDI $AA, r0
    COMP NE  r0, r5
    JC NB_NOT_GET_VER

NB_GET_VER:
    LDI RAM_VERSION_LL, r0
    ST  REPLY1_DATA_LL, r0
    LDI RAM_VERSION_LH, r0
    ST  REPLY1_DATA_LH, r0
    LDI RAM_VERSION_HL, r0
    ST  REPLY1_DATA_HL, r0
    LDI RAM_VERSION_HH, r0
    ST  REPLY1_DATA_HH, r0
    ;Read command and copy to reply_0
    JA REGULAR_END ; switch to NB_WAIT_CMD after cmdCopy

NB_NOT_GET_VER:
    LDI  $FF, r7
    COMP  EQ  r7, r5
    CCOMP EQ  r7, r4
    CCOMP EQ  r7, r3
    CLDI $FE, r7
    CCOMP EQ  r7, r2
    JC COPY_CMD_REPLY0 ; cmd=0xFFFFFFFE switch to bootloader with r7 !=0

    ; now prep REPLY0 for cmdVsReply
    ST REPLY0_DATA_HH , r0 ; smt different!
    ST REPLY0_DATA_HL , r4
    ST REPLY0_DATA_LH , r3
    ST REPLY0_DATA_LL , r2
    ST REPLY0_VALID_HH, r5
    LDI $F0, r0 
    AND  r5, r0, r7
    COMP EQ  r0, r7
    JC SPI_ENCODER          ; if [31:27] == xF
    LDI $10, r0
    COMP EQ  r0, r7
    JC SPI_CONF             ; if [31:27] == x1
    JA NB_WAIT_CMD

; r0 = ADDR_L
; r1 = ADDR_H
; r2 = READ_LL
; r3 = READ_LH
; r4 = READ_HL
; r5 = READ_HH
REGMAP_READ:
    ST RI_ADDR_L, r0
    ST RI_ADDR_H, r1    ; trigger read
    ;CALL RI_WAIT_STATUS ; wait for read request finished
    ;NOP
    ;NOP
    LDI   RI_STATUS, r0
    WAIT1 RI_STATUS_REQ_FINISHED, r0      
    LD RI_DATA_LL, r2
    LD RI_DATA_LH, r3
    LD RI_DATA_HL, r4
    RSUB
    LD RI_DATA_HH, r5
    TEST0 $03, r4      ; WR_DONE BIT not set? (not relevant in this file)

; r0 = ADDR_L
; r1 = ADDR_H
; r2 = WRITE_LL
; r3 = WRITE_LH
; r4 = WRITE_HL
; r5 = WRITE_HH
REGMAP_WRITE:
    ST  RI_DATA_LL, r2
    ST  RI_DATA_LH, r3
    ST  RI_DATA_HL, r4
    ST  RI_DATA_HH, r5
    ST  RI_ADDR_L , r0
    LDI $80, r0
    OR  r0, r1, r1
    ST  RI_ADDR_H, r1 ;trigger write
    ; every REGMAP_WRITE with a following status check loop (check for regMap request done)
RI_WAIT_STATUS:
    RSUB 
    LDI   RI_STATUS, r0
    WAIT1 RI_STATUS_REQ_FINISHED, r0      

;RI_WAIT_STATUS:
;    LD RI_STATUS, r0
;    NOP
;    TEST0 $3, r0
;    JC RI_WAIT_STATUS
;    RSUB 
;    NOP
;    NOP

; *******************************************************************
; reply1= Addr from spiController to Client
; reply2= Mask for stream (from Control to Client) (already part of bootloader) resp. 2nd response from 2nd SPI client 
; reply3= Response from Client                     (already part of bootloader) resp. 2x SPI support configuration (refer below)
;
; further RAM code additions for reply configuration: if more than 32 bits are used,
; reply3[31:24] contains lower byte addr extension [7:0] (refer to reply1) if more than 32 bits are sent/received
; reply3[   16]: use inversion value 1
; reply3[   17]: use inversion value 2
; reply3[23:18]: Switching bit count

; *******************************************************************
; CMD:
;r5 = 0xF + 2bits [3:2] mode + 2bits [1:0] target (already part of bootloader)
;       mode  =0...3 
;       target=0 or 1 (no targ, just 1 or 2 datagrams) or 2 (PHI_EXT_A, endless stream) or 3 (PHI_EXT_B, endless stream) 
;       endless stream ends with cmd[31:24]=0x00
;         
;r4 = [7:0]= spi_csn_dur =0... 255                       (already part of bootloader)
;r3 = [5:0]= spi_bit_cnt =0... 39 (+1)=>1...40           ([4:0] already part of bootloader, but only with 32 bits max)
;r3 = [6]  = enables 2 SPI client support or 3-wire SPI  (new with this RAM code)
;r3 = [7]  = SDO out at out[1] ([7]=0) or out[2] ([7]=1) (already part of bootloader)
;r2 =        spi_half_period  =1...256 (always +1!)      (already part of bootloader)
; *******************************************************************
; if r3[6] = 1: different SDI options
;           reply3[1:0] = 00: SDI=in[0]         is  input  for only 1 SPI client (already part of bootloader)
;           reply3[1:0] = 01: SDI=in[0]         is  input  for 2 SPI clients 
;           reply3[1:0] = 10: SDI=in[1]         is  input  for 2 SPI clients
;           reply3[1:0] = 11: SDI=in[0] and [1] are inputs for 2 SPI clients
; *******************************************************************
; if r3[6] = 1: different 2x SPI client options (or 3-wire SPI activation)
;           reply3[2]=1 enables parallel   2xSPI client support (reply[1:0]==11!, nCS at out[1], SDI at out[2])
;           reply3[3]=1 enables 2nd mask for 2nd SPI client
;           reply3[4]=1 enables dynamic nCS switching for out[1]: REF_R swapped with UART_TXD 
;           reply3[5]=1 swaps first dynamic out[1] assignment from REF_R to UART_TXD, must 0 if only refr is used, must be 1 if only TXD is used!
;
;       auto assign enablement (could be also done manually before!):
;           reply3[ 6]=1: assign REF_R = out[1] 
;           reply3[ 7]=1: assign TXD   = out[1] 
;           reply3[ 8]=1: assign ENC_N = out[1] (if=1, in[1] cannot be used or ENC_N is switched between out[1] and in[1] for 3-wire SPI)
;           reply3[ 9]=1: assign ENC_A = out[0]
;           reply3[10]=1: assign TXD   = out[0]
;           reply3[11]=1: assign HALL_W= out[2]
;           reply3[12]=1: assign ENC_B =  in[0]
;           reply3[13]=1: assign REF_L =  in[0]
;           reply3[14]=1: assign ENC_N =  in[1] (only valid if 3-wire SPI or SSI, out[1] must be not activated at all!)
;           reply3[15]=1: assign PWM_IN=  in[1] (only valid if ENC_N = out[1] is NOT assigned!)
; *******************************************************************
; SPI frequency:
;               * max. SPI freq = 7.5 MHz
;               * if parallel mode (only for nCS at out[1]!) is activated: max. SPI freq = 6.0 MHz
;               * if in[1] and nCS at out[1] are activated: max. SPI freq = 5.0 MHz
; *******************************************************************
; 3-wire SPI: 
;               * out[1]-> in[1] switching only at ENC_N pin
;               * nCS at out[2], out[1] and in[1] must be assigned to ENC_N pin
;               * command[15] must be 0
;               * reply3[23:18] defines the no. of bits that are processed until out[1] is switching to in[1]
;               * if this value equals 0, no switching will occur at all
;               * max. SPI freq is slowed down (automatically) to 5.0 MHz
; *******************************************************************

; *******************************************************************
; SWAP_CSN:
; *******************************************************************
; swaps between assigning out[1] to refr or UART_TXD pin
; inactive pin set to brake output (limits too low => brake=1)
; r7 defines active pin: r7[0]=0 => refr, r7[0]=1 UART_TXD
; (but TXD/refr must be enabled r7[3:2], if not only one nCS is activated)
; r7 defines active pin: =0x10 => refr, =0x11 UART_TXD, =0x2x both nCS=high (mainFct)
; r7[5]=1 results in out[1] used as SDO only (switch between pin refr main function with pullUp rsp. TXD out (idle=1) and brake at 0) to get nCS behaviour
; activation of pullUp at refr permanently is recommended as pullUp becomes inactive as soon as pin is used as output

; refr pin = IO_MATRIX[18:17], 0=main, 2=>brake; 3=>out[1]
; TXD  pin = IO_MATRIX[29:28], 0=main, 1=>brake; 3=>out[1]

; if not enabled: pinFct of particular bit is not touched!
; instead of activation of the not enabled pin, the other pin is activated!
;
;                         REF_R          |     UART_TXD
;                     = IO_MATRIX[18:17] | = IO_MATRIX[29:28] 
; r7[5]=1:                   00          |        00           (both inactive: mainFct)
; r7[4]=1 + r7[0]=0:         10          |        00            
; r7[4]=1 + r7[0]=1:         00          |        01            
; r7[4]=0 + r7[0]=0:         11          |        01            
; r7[4]=0 + r7[0]=1:         10          |        11            
; *******************************************************************
; Permanent responses
; RESPONSE_0= COMMAND or (0x55000000 || COMMAND[23:0]) => 0x55: other responses not valid
; RESPONSE_1= spi2response[39:32] << 8 || spi1response[39:32]
; RESPONSE_2= spi2response[31: 0]
; RESPONSE_3= spi1response[31: 0] 
; *******************************************************************

SWAP_CSN:
    ; load IO matrix assignment; 
    ; define pinFct of fdbk pin 8 (REF_R) = out[1]/brake and com pin 7 (UART_TXD) = brake/out[1]
    ; keep the rest
    CALL REGMAP_READ ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = READ_LL ; r3 = READ_LH ; r4 = READ_HL ; r5 = READ_HH
    LDI IO_MATRIX_L, r0
    LDI IO_MATRIX_H, r1

    TEST0 2, r7    ; refr not enabled?
    JC ASSIGN_TXD

ASSIGN_REFR:
    TEST1  5, r7        ; refr inactive as mainFct
    JC ASSIGN_REFR_MAIN
    TEST1  4, r7        ; refr inactive as mainFct
    CTEST1 0, r7
    JC ASSIGN_REFR_MAIN
    TEST1  4, r7        ; refr active as brake
    JC ASSIGN_REFR_BRAKE
    TEST1  0, r7        ; refr inactive as brake
    JC ASSIGN_REFR_BRAKE
    ; else out[1]!

ASSIGN_REFR_OUT1:
    SET 1, r4, r4
    SET 2, r4, r4
    JA CHK_TXD     
    
ASSIGN_REFR_MAIN:
    CLR 1, r4, r4
    CLR 2, r4, r4
    JA CHK_TXD     
    
ASSIGN_REFR_BRAKE:
    CLR 1, r4, r4
    SET 2, r4, r4
    ;JA CHK_TXD     
    
CHK_TXD:
    TEST0 3, r7 ; TXD not enabled?
    JC WRITE_IO
    
ASSIGN_TXD:
    TEST1  5, r7       ; TXD inactive as mainFct
    JC ASSIGN_TXD_MAIN
    TEST1  4, r7       ; TXD inactive as mainFct
    CTEST0 0, r7
    JC ASSIGN_TXD_MAIN
    TEST1  4, r7       ; TXD active as brake
    JC ASSIGN_TXD_BRAKE
    TEST0  0, r7       ; TXD inactive as brake
    JC ASSIGN_TXD_BRAKE
    ; else out[1]!

ASSIGN_TXD_OUT1:
    SET 4, r5, r5
    SET 5, r5, r5
    JA WRITE_IO     
    
ASSIGN_TXD_MAIN:
    CLR 4, r5, r5
    CLR 5, r5, r5
    JA WRITE_IO     
    
ASSIGN_TXD_BRAKE:
    SET 4, r5, r5
    CLR 5, r5, r5
 
WRITE_IO:    
    CALL REGMAP_WRITE ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = READ_LL ; r3 = READ_LH ; r4 = READ_HL ; r5 = READ_HH
    LDI IO_MATRIX_L, r0
    LDI IO_MATRIX_H, r1
    RSUB
    NOP
    NOP

; *******************************************************************************************
SPI_START_SEQ: 
    LD  SPI_MODE   , r7     
    LDI SPI_ADDR_HH, r4  ; load addr of 1st output byte
    LDR r4, r0           ; load data from SPI_ADDR addr
    LD SPI_BITS_ONLY, r3 ; only lower 3 bits
    RSUB
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_RST, SF_RST_COUNTER ; counterReset
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_RST, SF_RST_PULSE   ; pulseCounterReset

; ****************************************************************************************************************************
; reply1[23:0]= INV1_MASK
; reply2[23:0]= INV2_MASK
; reply3      = SPI_BIT_MASK2
; ****************************************************************************************************************************
SPI_CONF:
    LDI REPLY1_DATA_LL, r4
    LDI SPI_INV1_LL   , r5
    
    REP 8, 4 ; ---
    LDR r4, r3
    INC r4, r4
    STR r5, r3
    INC r5, r5
    ; ------------

SPI_STORE_2ND_MASK:
    REP 4, 4 ; ---
    LDR r4, r3
    INC r4, r4
    STR r5, r3
    INC r5, r5
    ; ------------
    JA REGULAR_END
    ; ------------

; *******************************************************************************************
; *******************************************************************************************

SPI_ENCODER:
    LDI $00, r0
    ST  DIRECT_POL_SLCT, r0 ; resets all potential out polarities
    LDI $0C, r0
    AND  r5, r0, r0
    ROL   6, r0, r0 
    ST SPI_MODE, r0
    LDI  $10, r7
    TEST1 $1, r0            ; SPI_MODE>1 => clk inversion!
    CST DIRECT_POL_SLCT, r7 ; invert clk polarity conditionally
    LDI $81, r7
    ST  DIRECT_OUT_SLCT, r7 ; [0]=clk, [1],[2] = out, [3]=cmdVsReply
    LDI $03, r0
    AND  r5, r0, r0
    ST  SPI_TARGET, r0
    ST  SPI_CSN_DUR, r4
    
    LDI $3F, r0
    AND  r3, r0, r0
    INC  r0, r0         ; cnt is stored as -1 value: inc before double
    ST SPI_BIT_CNT, r0

    LDI $07, r7
    AND  r3, r7, r5     
    ST SPI_BITS_ONLY, r5 ; stored as value -1

    LDI $08, r6
    AND  r0, r7, r1 ; lower 3 bits are relevant for final shift
    SUB  r6, r1, r1 ; shift length is dependent on reverse of final 3bits
    CLR   3, r1, r1
    ST SPI_FINAL_SHIFT, r1
    
    LDI $08, r1
    COMP LT  r1, r0
    CROL  1, r6, r6
    LDI $10, r1
    COMP LT  r1, r0
    CROL  1, r6, r6
    LDI $18, r1
    COMP LT  r1, r0
    CROL  1, r6, r6
    LDI $20, r1
    COMP LT  r1, r0
    CROL  1, r6, r6
    ST SPI_BYTES_BITS, r6 ; [7]:>32bits [6]:25...32bits [5]:17...24bits [4]:9...16bits [3]:1...8bits 

    ADD r0, r0, r0        ; double no. of bits => no. of clkEdges
    ST SPI_CLK_EDGES, r0  ; not really needed
    STS r0, SYSTEM_TIMER, SYSTIM_COUNTER_PULS_LIMIT_WC ; (incl. reset pulse counter), countClkEdges

    LD REPLY3_DATA_HL, r6 
    LDI $03, r7
    AND  r6, r7, r7 
    ST SPI_INV_ACT, r7 ; any inversion activated?
    LDI $FC, r7
    AND  r6, r7, r7 
    ROL   6, r7, r7        ; >> 2
    DEC  r7, r7            ; stored as value -1!
    CLDI $0, r7            ; but if =0 before, keep 0
    ST SPI_OUT1_IN1_SW, r7
    
    LD REPLY3_DATA_LL , r7 ; chk 2xSPI and 3-wire SPI support config
    LDI  $04, r0           ; SPI_PERIOD_HALF < 4 => set to 4 => maxFreq= 7.5 MHz = 60M / (2*SPI_PERIOD_HALF)
    TEST1  2, r7           ; parallel mode?
    CLDI $05, r0           ; SPI_PERIOD_HALF < 5 => set to 5 => maxFreq= 6.0 MHz for parallel readout
    TEST0  7, r3           ; nCS at out[2]
    CTEST1 1, r7           ; in[1] activated?
    CLDI $06, r0           ; SPI_PERIOD_HALF < 6 => set to 6 => maxFreq= 5.0 MHz if nCS at out[2] and in[1] is activated
    
    COMP LT   r2, r0 
    CAND  r0, r0, r2
    DEC   r2, r2           ; prepare for counter 0...(SPI_PERIOD_HALF-1)
    ST SPI_PERIOD_HALF, r2
    STS r2, SYSTEM_TIMER, SYSTIM_COUNTER_LIMIT_WC ; (incl.reset counter), half clkPeriod
    
    ; SPI_STP_ACT: SPI_SeTuP
    ; [0]=1: enables nCS  at out[1] / SDO at out[2]
    ; [1]=1: enables nCS  at out[2] / SDO at out[1]
    ; [2]=1: enables SDI at  in[0]
    ; [3]=1: enables SDI at  in[1]
    ; [6:4] defines 2xSPI support: 
    ;  * for single     access: [7:4] == 0, PHI_EXT_A or _B are filled by cmd definition (which is already part of bootloader)
    ;  * for parallel   access: both are active
    ;  * for sequential access: only one is active and is swapped after transmission
    ; [4]=1: enables 2xSPI support
    ; [5]=1: enables in[0] for 2xSPI support: (loading into PHI_EXT_A) always connected to in[0] if both are selected
    ; [6]=1: enables in[1] for 2xSPI support: (loading into PHI_EXT_B) always connected to in[1] if both are selected
    ; [7]=1: enables dynamic nCS switching for out[1]: REF_R swapped with UART_TXD (or brake/mainFct swapping must be used)
    
    
    ; default: SDO at out[1], nCS = out[2], SDI at in[0] (already part of bootloader with r3[7]=0)
    TEST0  7, r3 ; chk for swap : SDO at out[2], nCS = out[1], SDI at in[0] (already part of bootloader with r3[7]=1)
    CSFSET WAIT0SF 7, 0, 2 ; 7=noWait, 0=direct_out, 2=directOut[2] => nCS=rise
    LDI  $06, r0 
    
    ; chk for swap : SDO at out[2], nCS = out[1], SDI at in[0] (already part of bootloader with r3[7]=1)
    TEST1  7, r3 
    CLDI $05, r0
    CSFSET WAIT0SF 7, 0, 1 ; 7=noWait, 0=direct_out, 2=directOut[1] => nCS=rise 

    TEST1  1, r7     ; in[1] enabled?
    CSET   3, r0, r0
    CTEST0 0, r7     ; but in[0] not enabled?
    CCLR   2, r0, r0

    LD REPLY3_DATA_LH , r6 ; load auto pin assignment for SPI_AFTER_SETUP 
    TEST0  6, r3           ; chk for 2x SPI or 3-wire SPI support 
    JC SPI_AFTER_SETUP

    LDI  $00, r2
    TEST1  3, r7 ; 2nd bit mask?
    CINC  r2, r2
    ST SPI_2ND_MASK, r2
    TEST1  2, r7 ; chk for parallel 2xSPI: SDO at out[2], SDI at in[0] and in[1], nCS at out[1] (REF_R, or UART_TXD or other out[1]: active pins must be set before) 
    CLDI $7D, r0
    JC SPI_AFTER_SETUP 
    
    ; sequential 2xSPI setup:
    ; SDO at out[2], SDI at in[0] and/or in[1], nCS at out[1] with active switching between REF_R and UART_TXD with brake support during inactive SPI phase to keep nCS at high
    LDI  $32, r0 ; add 2xSPI support and always start with PHI_EXT_A, reassign nCS/SDO pins for 2xSPI support, but remove in0/1 selection, which will be done below
    TEST1  7, r3 ; nCS at out[1]?
    CLDI $31, r0 ;
    TEST1  0, r7     ; in[0] enabled?
    CSET   2, r0, r0
    TEST1  1, r7     ; in[1] enabled?
    CSET   3, r0, r0
    
    TEST0  4, r7     ; no dynamic out[1] swapping requested?
    ;CTEST1 0, r0     ; but nCS at out[1], if not brake/mainFct swapping must be done though; todo check if this condition is NOT obsolete
    JC SPI_AFTER_SETUP
    
; **************************************************************
    ; 2 options
    ; 1) prep out[1] swapping between REF_R and UART_TXD, start with out[1] at REF_R
    ;    BRAKE=1 is used for the inactive nCS channel => setting limit to 0 to get active BRAKE output
    ; 2) or if SDO is assigned to out[1]
    ;    still swapping between REF_R and UART_TXD, but by using BRAKE=0 as active nCS channel 
    ;    and if nCS is inactive, mainFct of these pins is utilized (activate pullUp for REF_R pin is required!)

    TEST0  6, r7
    CTEST0 7, r7
    JC SPI_FAIL ; neither refr nor TXD is assigned => fail

    ; any (or both for seq swapping) nCS signals are assigned
    SET  7, r0, r0
    ST SPI_STP_ACT, r0
    ; SDO at out[1]?: refr and TXD as nCS, but only switched by switching between brake (active) and main function (inactive)
    LDI $00, r0
    TEST1 6, r7
    CSET  2, r0, r0 ; refr active
    TEST1 7, r7
    CSET  3, r0, r0 ; TXD active

    TEST0 7, r3     ; SDO at out[1] ? => refr/TXD set by brake/mainFct switching
    CSET  4, r0, r0
    CSET  5, r0, r0
    ST SPI_OUT1_ACT, r0 
    
    ; set brake limits to 0 => brake must be active then (for SDO at out[2])
    LDI  $00, r2
    ; or max => brake must be 0 (for SDO at out[1])
    TEST1  5, r0
    CLDI $FF, r2
    AND   r2, r2, r3
    AND   r2, r2, r4
    AND   r2, r2, r5
    
    CALL REGMAP_WRITE           
    LDI  BRAKE_CHOPPER_LIM_L, r0
    LDI  BRAKE_CHOPPER_LIM_H, r1

    LDI $80            , r0
    ST  DIRECT_IN2_SLCT, r0 ; direct2 = brake
    
    LD SPI_OUT1_ACT, r6
    TEST1  5, r7        ; default start with REF_R (if bit[5]=0) or with UART_TXD (if bit[5]=1)
    CTEST1 3, r6        ;
    CSET   0, r6, r6    ; start with TXD (but only if also enabled!)
    JC SPI_SEQ_CSN_ACTIVATION

    TEST0  2, r6        ; refr deactivated? => start with TXD and remain at this nCS
    CSET   0, r6, r6    ; start with TXD (but only if also enabled!)
    
SPI_SEQ_CSN_ACTIVATION:
    AND r6, r6, r7
    ST SPI_OUT1_ACT, r7 
    CALL SWAP_CSN       ; r7 defines REF_R/TXD assignment
    NOP
    NOP

    LD REPLY3_DATA_LH, r6 ; prep for auto pin assignment in next section SPI_AFTER_SETUP2
    TEST0 5, r7           ; wait for brake=1 or 0?
    CWAIT1SF $2, $0       ; wait for brake == 1 at in[2]
    JC SPI_AFTER_SETUP2   ; skip SPI_STP_ACT step as already stored
    
    WAIT0SF $2, $0        ; wait for brake == 0 at in[2]
    JA SPI_AFTER_SETUP2   ; skip SPI_STP_ACT step as already stored
    
SPI_AFTER_SETUP: ; r6 must be prepared with: LD REPLY3_DATA_LH, r6
    ST SPI_STP_ACT , r0
    
    ; **************************************************************
    ; opt. auto assignment of out[x] and in[x] pins:
    ; ENC_A  pin = IO_MATRIX[ 1: 0], 3=>out[0]
    ; ENC_B  pin = IO_MATRIX[ 3: 2], 3=> in[0]
    ; ENC_N  pin = IO_MATRIX[ 5: 4], 3=>out[1]/in[1]
    ; HALL_W pin = IO_MATRIX[14:12], 3=>out[2]
    ; REF_L  pin = IO_MATRIX[16:15], 3=> in[0]
    ; REF_R  pin = IO_MATRIX[18:17], 3=>out[1]
    ; PWM_IN pin = IO_MATRIX[25:24], 3=> in[1]
    ; TXD    pin = IO_MATRIX[29:28], 3=>out[0]/out[1]
    ; if dynamicCsn: REF_R and TXD already defined, but not for all other cases
    CALL REGMAP_READ ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = READ_LL ; r3 = READ_LH ; r4 = READ_HL ; r5 = READ_HH
    LDI IO_MATRIX_L, r0
    LDI IO_MATRIX_H, r1

    TEST1 6, r7    ; REF_R = out[1]?
    CSET  1, r4, r4  
    CSET  2, r4, r4  
    TEST1 7, r7    ; TXD   = out[1]?
    CSET  4, r5, r5  
    CSET  5, r5, r5

SPI_AFTER_SETUP2: ; r5...r2 still with IO_MATRIX value
    TEST1 0, r6    ; ENC_N = out[1]?
    CSET  4, r2, r2
    CSET  5, r2, r2
    TEST1 1, r6    ; ENC_A = out[0]?
    CSET  0, r2, r2
    CSET  1, r2, r2
    TEST1 2, r6    ; TXD   = out[0]?
    CCLR  4, r5, r5
    CSET  5, r5, r5
    TEST1 3, r6    ; HALL_W= out[2]?
    CSET  4, r3, r3
    CSET  5, r3, r3
    CCLR  6, r3, r3
    TEST1 4, r6    ; ENC_B =  in[0]?
    CSET  2, r2, r2
    CSET  3, r2, r2
    TEST1 5, r6    ; REF_L =  in[0]?
    CSET  7, r3, r3
    CSET  0, r4, r4
    TEST1 7, r6    ; PWM_IN=  in[1]?
    CSET  0, r5, r5
    CSET  1, r5, r5
    ; ENC_N = in[1]? => this option is only valid for 3-wire SPI or SSI access (out[1] must be NOT assigned!)
    ; proper operation for 3-wire SPI: nCS must be assigned to out[2] and in[1] must be activated
    TEST1  6, r6    
    CSET   4, r2, r2
    CSET   5, r2, r2
    CTEST0 0, r6     ; check if ENC_N input only ?
    CLDI $8D, r0     ; set in[1]/out[1] as input (from before: direct_out = $81 => direct_out0 = clk; direct_out3 = cmdVsReply flag => can be used as INTR)
    CST DIRECT_OUT_SLCT, r0 ; switch to in[1] from out[1]

    ; assign IO_MATRIX
    CALL REGMAP_WRITE ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = READ_LL ; r3 = READ_LH ; r4 = READ_HL ; r5 = READ_HH
    LDI IO_MATRIX_L, r0
    LDI IO_MATRIX_H, r1

    ; opt. auto assignment done
    ; **************************************************************
    
    LD SPI_2ND_MASK   , r0

    LD REPLY2_DATA_HH, r4
    LD REPLY2_DATA_HL, r5
    LD REPLY2_DATA_LH, r6
    LD REPLY2_DATA_LL, r7
    ST SPI_MASK1_HH  , r4
    ST SPI_MASK1_HL  , r5
    ST SPI_MASK1_LH  , r6
    ST SPI_MASK1_LL  , r7
    TEST0 0, r0          ; 2nd mask same as 1st ? (if not mask2 has to be set before!)
    CST SPI_MASK2_HH , r4
    CST SPI_MASK2_HL , r5
    CST SPI_MASK2_LH , r6
    CST SPI_MASK2_LL , r7

    LD REPLY1_DATA_HH, r4
    LD REPLY1_DATA_HL, r5
    LD REPLY1_DATA_LH, r6
    LD REPLY1_DATA_LL, r7
    ST SPI_ADDR_HH   , r4
    ST SPI_ADDR_HL   , r5
    ST SPI_ADDR_LH   , r6
    LD REPLY3_DATA_HH, r4
    ST SPI_ADDR_LL   , r7
    ST SPI_ADDR_LO   , r4 
    

; *********************
; *********************
SPI_MODE_SLCT:
    LD SPI_PERIOD_HALF, r6 ; prepare timer for end of datagram
    LD SPI_STP_ACT, r7    
    STS r6, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC          ; config sysTimer with SPI_PERIOD_HALF (auto reset)
    SFCLR WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_TIMEREN ; disableTimer 
    
    TEST1 1, r7          ; nCS at out[2]?
    JC SPI_CSN2_MODE_SLCT
    
; *********************
; *********************

SPI_CSN1_MODE_SLCT: ; nCS at out[1], SDO at out[0]
    LDI $55, r6
    ST REPLY0_DATA_HH, r6 ; ongoing stream (reply3 will be filled)
    
    TEST1 4, r7           ; 2x SPI client?
    JC SPI1_2X_MODE_SLCT
    TEST1 2, r7           ; in[0] active?
    JC SPI_CSN1_IN0_SLCT
    JA SPI_CSN1_IN1_SLCT  ; in[1] active!

SPI1_2X_MODE_SLCT:    
    TEST1  5, r7         ; 
    CTEST1 6, r7         ; parallel?
    JC SPI_CSN1_IN01_SLCT   
    TEST1  5, r7         ; in[0] active?
    CTEST1 2, r7         ; but in[0] also enabled
    JC SPI_CSN1_IN0_SLCT
    TEST0  3, r7         ; but in[1] not enabled, but PHI_EXT_B active => in[0] as input
    JC SPI_CSN1_IN0_SLCT
    JA SPI_CSN1_IN1_SLCT

; ************************************************************************************
; Option 1
; all SPI modes
; nCS: out[1]
; SCK: out[0]
; SDO: out[2]
; SDI: in[0]
SPI_CSN1_IN0_SLCT:  
    CALL SPI_START_SEQ
    LD  SPI_BYTES_BITS, r2 ; [7]:>32bits [6]:25...32bits [5]:17...24bits [4]:9...16bits [3]:1...8bits [2:0]: lower bit no. as -1 value!
    LDI SPI_DATA_TMP0 , r6 ; prepare 1st addr for incoming data 

; *********************
SPI_CSN1_IN0: ; all SPI modes with nCS at out[1] 
    SHLO  WAIT0SF NO_WAIT, FLAG_OUT2    , r0             ; forward msBit, shift to next bit
    SFCLR WAIT1SF NO_WAIT, SF_REG_OUT   , SF_BIT_OUT1    ; nCS=0
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_COUNTEN ; counterEnable

    TEST1 0, r7 ; SPI_MODE = 1 or 3 => wait one additional halfPeriod 
    CSHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN0 ; incoming data will be ignored
    SHLI  WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN0 ; incoming data msBit
    
    TEST1 3, r2 ; <9 bits
    JFC SPI_CSN1_IN0_BITS
    CDEC r3, r3  ; dec by 1 due to 1 bit already processed
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit

    SHLI  WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN0 ; incoming data msBit
SPI_CSN1_IN0_BYTE_LOOP:
    ; already 2 bits out and 2 bits in processed
    REP 5, 2 ; -------------------------------------
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; 
    ; -------------------------------------
    NOP           ; required due to REP bug (next command will be executed twice)
    ROL 7, r2, r2 ; shift right for next check

    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit
    INC r4, r4                                      ; next SPI_ADDR addr
    LDR r4, r0                                      ; load data from next SPI_ADDR addr byte
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; incoming data
    STR r6, r1                                      ; store received byte
    
    TEST1 3, r2 ; <17 bits (or <25, <33)
    JFC SPI_CSN1_IN0_BITS
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    INC r6, r6                                      ; next byte addr
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; incoming data

    JFA SPI_CSN1_IN0_BYTE_LOOP
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; 

SPI_CSN1_IN0_BITS:
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; incoming data
    DEC r3, r3
    JC SPI_CSN1_END
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit
    JA SPI_CSN1_IN0_BITS

SPI_CSN1_IN01_END:
    STR r7, r5     ; store last received byte (only for parallel mode)
SPI_CSN1_END:
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_TIMEREN ; enableTimer
    LD SPI_MODE, r7
    STR r6, r1     ; store last received byte

    TEST0 0, r7    ; SPI_MODE = 0 or 2 => wait one additional halfPeriod 
    CWAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION 
    
    SFSET WAIT1SF WAIT_OVERFLOW_TIMER, SF_REG_OUT, SF_BIT_OUT1  ; wait for next halfPeriod to finally set nCS=1
    JA SPI_DATA_EVAL

; ************************************************************************************
; Option 2
; all SPI modes
; nCS: out[1]
; SCK: out[0]
; SDO: out[2]
; SDI: in[1]
SPI_CSN1_IN1_SLCT:  
    CALL SPI_START_SEQ
    LD  SPI_BYTES_BITS, r2 ; [7]:>32bits [6]:25...32bits [5]:17...24bits [4]:9...16bits [3]:1...8bits [2:0]: lower bit no. as -1 value!
    LDI SPI_DATA_TMP0 , r6 ; prepare 1st addr for incoming data 

; *********************
SPI_CSN1_IN1: ; all SPI modes with nCS at out[1] 
    SHLO  WAIT0SF NO_WAIT, FLAG_OUT2    , r0             ; forward msBit, shift to next bit
    SFCLR WAIT1SF NO_WAIT, SF_REG_OUT   , SF_BIT_OUT1    ; nCS=0
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_COUNTEN ; counterEnable

    TEST1 0, r7 ; SPI_MODE = 1 or 3 => wait one additional halfPeriod 
    CSHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN1 ; incoming data will be ignored
    SHLI  WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN1 ; incoming data msBit
    
    TEST1 3, r2 ; <9 bits
    JFC SPI_CSN1_IN1_BITS
    CDEC r3, r3  ; dec by 1 due to 1 bit already processed
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit

    SHLI  WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN1 ; incoming data msBit
SPI_CSN1_IN1_BYTE_LOOP:
    ; already 2 bits out and 2 bits in processed
    REP 5, 2 ; -------------------------------------
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; 
    ; -------------------------------------
    NOP           ; required due to REP bug (next command will be executed twice)
    ROL 7, r2, r2 ; shift right for next check

    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit
    INC r4, r4                                      ; next SPI_ADDR addr
    LDR r4, r0                                      ; load data from next SPI_ADDR addr byte
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; incoming data
    STR r6, r1                                      ; store received byte
    
    TEST1 3, r2 ; <17 bits (or <25, <33)
    JFC SPI_CSN1_IN1_BITS
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    INC r6, r6                                      ; next byte addr
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; incoming data

    JFA SPI_CSN1_IN1_BYTE_LOOP
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; 

SPI_CSN1_IN1_BITS:
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; incoming data
    DEC r3, r3
    JC SPI_CSN1_END
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit
    JA SPI_CSN1_IN1_BITS

; ************************************************************************************
; Option 3
; all SPI modes
; nCS: out[1]
; SCK: out[0]
; SDO: out[2]
; SDI: in[0] and in[1]
SPI_CSN1_IN01_SLCT:  
    CALL SPI_START_SEQ
    LD  SPI_BYTES_BITS, r2 ; [7]:>32bits [6]:25...32bits [5]:17...24bits [4]:9...16bits [3]:1...8bits [2:0]: lower bit no. as -1 value!
    LDI SPI_DATA_TMP0 , r6 ; prepare 1st addr for incoming data 

; *********************
SPI_CSN1_IN01: ; all SPI modes with nCS at out[1] 
    SHLO  WAIT0SF NO_WAIT, FLAG_OUT2    , r0             ; forward msBit, shift to next bit
    SFCLR WAIT1SF NO_WAIT, SF_REG_OUT   , SF_BIT_OUT1    ; nCS=0
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_COUNTEN ; counterEnable

    TEST1 0, r7 ; SPI_MODE = 1 or 3 => wait one additional halfPeriod 
    CSHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN0 ; incoming data will be ignored
    LDI SPI_DATA_TMP5, r7 ; prepare 1st addr of for incoming data at in[1]
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT , r1, FLAG_IN0 ; incoming data msBit in[0]
    SHLI WAIT1SF NO_WAIT,              r5, FLAG_IN1 ; incoming data msBit in[1]
    
    TEST1 3, r2 ; <9 bits
    JFC SPI_CSN1_IN01_BITS
    CDEC r3, r3  ; dec by 1 due to 1 bit already processed
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit

    SHLI WAIT1SF WAIT_OVERFLOW_COUNT , r1, FLAG_IN0 ; incoming data msBit in[0]
    SHLI WAIT1SF NO_WAIT,              r5, FLAG_IN1 ; incoming data msBit in[1]
SPI_CSN1_IN01_BYTE_LOOP:
    ; already 2 bits out and 2 bits in processed
    REP 5, 3 ; -------------------------------------
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT , r1, FLAG_IN0 ; incoming data msBit in[0]
    SHLI WAIT1SF NO_WAIT,              r5, FLAG_IN1 ; incoming data msBit in[1]
    ; -------------------------------------
    NOP           ; required due to REP bug (next command will be executed twice)
    ROL 7, r2, r2 ; shift right for next check

    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit
    INC r4, r4                                      ; next SPI_ADDR addr
    LDR r4, r0                                      ; load data from next SPI_ADDR addr byte
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT , r1, FLAG_IN0 ; incoming data msBit in[0]
    SHLI WAIT1SF NO_WAIT,              r5, FLAG_IN1 ; incoming data msBit in[1]
    STR r6, r1                                      ; store received byte
    STR r7, r5                                      ; store received byte
    
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    TEST1 3, r2 ; <17 bits (or <25, <33)
    JFC SPI_CSN1_IN01_BITS
    INC r7, r7                                      ; next byte add
    INC r6, r6                                      ; next byte addr
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT , r1, FLAG_IN0 ; incoming data msBit in[0]
    SHLI WAIT1SF NO_WAIT,              r5, FLAG_IN1 ; incoming data msBit in[1]

    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; 
    JFA SPI_CSN1_IN01_BYTE_LOOP
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT , r1, FLAG_IN0 ; incoming data msBit in[0]
    SHLI WAIT1SF NO_WAIT,              r5, FLAG_IN1 ; incoming data msBit in[1]

SPI_CSN1_IN01_BITS:
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT , r1, FLAG_IN0 ; incoming data msBit in[0]
    SHLI WAIT1SF NO_WAIT,              r5, FLAG_IN1 ; incoming data msBit in[1]
    DEC r3, r3
    JC SPI_CSN1_IN01_END
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT2, r0 ; forward one bit, shift left to next bit
    JA SPI_CSN1_IN01_BITS

; ************************************************************************************
; ************************************************************************************
; nCS at out[2], SDO at out[0], SDI at in[0] or in[1]

SPI_CSN2_MODE_SLCT: 
    LDI $55, r6
    ST REPLY0_DATA_HH, r6 ; ongoing stream (reply3 will be filled)

    TEST0 7, r7           ; spiSetup still in r7, check for dyn nCS? with SDO at out[1] => manual swapping of nCS between mainFct/brakeOut
    JFC SPI_CSN2_REGULAR
    NOP
    SFSET WAIT0SF NO_WAIT, SF_REG_OUT, SF_BIT_OUT2 ; nCS=rise (if not already done?)

    ; nCS not at out[2]?, instead manual swapping between mainFct as inactive and brake as active state
    LD SPI_OUT1_ACT, r7

    CLR 5, r7, r7         ; clr inactive state for both
    CALL SWAP_CSN         ; r7 defines REF_R/TXD assignment
    NOP
    NOP
    LD SPI_STP_ACT, r7    
    NOP
    
SPI_CSN2_REGULAR:
    TEST1 3, r7          ; in[1] active?
    JC SPI_CSN2_IN1_SLCT
    ;JA SPI_CSN2_IN0_SLCT ; in[0] active!

; ************************************************************************************
; Option 4
; all SPI modes
; nCS: out[2]
; SCK: out[0]
; SDO: out[1]
; SDI: in[0]
SPI_CSN2_IN0_SLCT:  
    CALL SPI_START_SEQ
    LD  SPI_BYTES_BITS, r2 ; [7]:>32bits [6]:25...32bits [5]:17...24bits [4]:9...16bits [3]:1...8bits [2:0]: lower bit no. as -1 value!
    LDI SPI_DATA_TMP0 , r6 ; prepare 1st addr for incoming data 

; *********************
SPI_CSN2_IN0: ; all SPI modes with nCS at out[2] 
    SHLO  WAIT0SF NO_WAIT, FLAG_OUT1    , r0             ; forward msBit, shift to next bit
    SFCLR WAIT1SF NO_WAIT, SF_REG_OUT   , SF_BIT_OUT2    ; nCS=0
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_COUNTEN ; counterEnable

    TEST1 0, r7 ; SPI_MODE = 1 or 3 => wait one additional halfPeriod 
    CSHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN0 ; incoming data will be ignored
    SHLI  WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN0 ; incoming data msBit
    
    TEST1 3, r2 ; <9 bits
    JFC SPI_CSN2_IN0_BITS
    CDEC r3, r3  ; dec by 1 due to 1 bit already processed
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; forward one bit, shift left to next bit

    SHLI  WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN0 ; incoming data msBit
SPI_CSN2_IN0_BYTE_LOOP:
    ; already 2 bits out and 2 bits in processed
    REP 5, 2 ; -------------------------------------
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; 
    ; -------------------------------------
    NOP           ; required due to REP bug (next command will be executed twice)
    ROL 7, r2, r2 ; shift right for next check

    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; forward one bit, shift left to next bit
    INC r4, r4                                      ; next SPI_ADDR addr
    LDR r4, r0                                      ; load data from next SPI_ADDR addr byte
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; incoming data
    STR r6, r1                                      ; store received byte
    
    TEST1 3, r2 ; <17 bits (or <25, <33)
    JFC SPI_CSN2_IN0_BITS
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    INC r6, r6                                      ; next byte addr
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; incoming data

    JFA SPI_CSN2_IN0_BYTE_LOOP
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; 

SPI_CSN2_IN0_BITS:
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN0 ; incoming data
    DEC r3, r3
    JC SPI_CSN2_END
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; forward one bit, shift left to next bit
    JA SPI_CSN2_IN0_BITS

; ************************************************************************************
; Option 5 
; all SPI modes
; nCS: out[2]
; SCK: out[0]
; SDO: out[1]
; SDI: in[1]
SPI_CSN2_IN1_SLCT:  
    CALL SPI_START_SEQ
    LD  SPI_BYTES_BITS, r2 ; [7]:>32bits [6]:25...32bits [5]:17...24bits [4]:9...16bits [3]:1...8bits [2:0]: lower bit no. as -1 value!
    LDI SPI_DATA_TMP0 , r6 ; prepare 1st addr for incoming data 

; *********************
SPI_CSN2_IN1: ; all SPI modes with nCS at out[2] 
    LDI $81, r5            ; set out[1] instead of in[1] (keep direct_out0 = clk; direct_out3 = cmdVsReply flag)
    ST DIRECT_OUT_SLCT, r5 
    
    SHLO  WAIT0SF NO_WAIT, FLAG_OUT1    , r0             ; forward msBit, shift to next bit
    SFCLR WAIT1SF NO_WAIT, SF_REG_OUT   , SF_BIT_OUT2    ; nCS=0
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_COUNTEN ; counterEnable

    TEST1 0, r7 ; SPI_MODE = 1 or 3 => wait one additional halfPeriod 
    CSHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN1 ; incoming data will be ignored
    LD    SPI_OUT1_IN1_SW, r7                       ; if SPI_OUT1_IN1_SW ==0 => no switching will occur, else after this no. of bits (value stored as value-1!) out[1] is switched to in[1] for 3-wire SPI
    SHLI  WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN1 ; incoming data msBit
    
    DEC  r7, r7 ; if =0 defined => out[1] to in[1] switching will be ignored!
    LDI $8D, r5 ; prepare out[1] as input (from before: direct_out = $81 => direct_out0 = clk; direct_out3 = cmdVsReply flag => can be used as INTR)
    
    TEST1 3, r2 ; <9 bits
    JFC SPI_CSN2_IN1_BITS
    CDEC r3, r3  ; dec by 1 due to 1 bit already processed
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; forward one bit, shift left to next bit
    
    
    SHLI  WAIT1SF WAIT_OVERFLOW_COUNT, r1, FLAG_IN1 ; incoming data msBit
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
    
SPI_CSN2_IN1_BYTE_LOOP: ; already 2 bits out and 2 bits in processed
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; 
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
    
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; 
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
    
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; 
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
    
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; 
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
    
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; 
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
    ROL 7, r2, r2 ; >> 1 for next check

    ; last bit of current byte
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; forward one bit, shift left to next bit
    INC r4, r4                                      ; next SPI_ADDR addr
    LDR r4, r0                                      ; load data from next SPI_ADDR addr byte
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; incoming data
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
    STR r6, r1                                      ; store received byte
    
    TEST1 3, r2 ; <17 bits (or <25, <33)
    JFC SPI_CSN2_IN1_BITS
    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    INC r6, r6                                      ; next byte addr
    
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; incoming data
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]

    SHLO WAIT0SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; 
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; 
    JFA SPI_CSN2_IN1_BYTE_LOOP
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
; *********************
SPI_CSN2_IN1_BITS:
    SHLI WAIT1SF WAIT_OVERFLOW_COUNT, r1,  FLAG_IN1 ; incoming data
    DEC r7, r7
    CST DIRECT_OUT_SLCT, r5 ; switch to in[1] from out[1]
    DEC r3, r3
    JC SPI_CSN2_END
    SHLO WAIT1SF WAIT_OVERFLOW_COUNT, FLAG_OUT1, r0 ; forward one bit, shift left to next bit
    JA SPI_CSN2_IN1_BITS

; ************************************************************************************

SPI_CSN2_END:
    SFSET WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_TIMEREN ; enableTimer
    LD SPI_MODE, r7
    STR r6, r1     ; store last received byte

    TEST0 0, r7    ; SPI_MODE = 0 or 2 => wait one additional halfPeriod 
    CWAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION 
    
    SFSET WAIT1SF WAIT_OVERFLOW_TIMER, SF_REG_OUT, SF_BIT_OUT2  ; wait for next halfPeriod to finally set nCS=1

SPI_CSN2_DATAGRAM_END_SWAP:
    LD SPI_STP_ACT , r5    
    LD SPI_OUT1_ACT, r7

    TEST0 7, r5        ; check for dyn nCS? with SDO at out[1] => manual swapping of nCS between mainFct/brakeOut
    JC SPI_DATA_EVAL
    
    SET 5, r7, r7      ; set to inactive state for both
    CALL SWAP_CSN      ; r7 defines REF_R/TXD assignment
    NOP
    NOP

; ************************************************************************************
; ************************************************************************************
; data now in SPI_DATA_TMP0...SPI_DATA_TMP4,
; depending on no. of bits:
;  1... 8 bits: SPI_DATA_TMP0 (right-aligned)
;  9...16 bits: SPI_DATA_TMP0 (fully occupied) followed by SPI_DATA_TMP1 (right-aligned)
; 17...24 bits: SPI_DATA_TMP0...SPI_DATA_TMP1 (fully occupied) followed by SPI_DATA_TMP2 (right-aligned)
; 25...32 bits: SPI_DATA_TMP0...SPI_DATA_TMP2 (fully occupied) followed by SPI_DATA_TMP3 (right-aligned)
; 33...40 bits: SPI_DATA_TMP0...SPI_DATA_TMP3 (fully occupied) followed by SPI_DATA_TMP4 (right-aligned)

SPI_DATA_EVAL:
    SFCLR WAIT1SF NO_WAIT, SF_REG_SYS_EN, SF_BIT_COUNTEN ; counterDisable
    LD SPI_STP_ACT, r6 ; prepare SPI setup

SPI_DATA_SORT_TMP0:
    LD SPI_DATA_TMP0 , r4
    LD SPI_DATA_TMP1 , r3
    LD SPI_DATA_TMP2 , r2
    LD SPI_DATA_TMP3 , r1
    LD SPI_DATA_TMP4 , r0

SPI_DATA_SORT:
    LD SPI_BYTES_BITS, r7 ; [7]:>32bits [6]:25...32bits [5]:17...24bits [4]:9...16bits [3]:1...8bits
    NOP
    
SPI_SHIFT_BYTES:
    TEST1 7, r7 ; check byte limits
    JC SPI_SHIFT_BITS_LEFT
    AND r1, r1, r0
    AND r2, r2, r1
    AND r3, r3, r2
    AND r4, r4, r3
    JFA SPI_SHIFT_BYTES
    LDI $0, r4
    ROL  1, r7, r7
    
SPI_SHIFT_BITS_LEFT: ; lowest byte to the left
    LD SPI_FINAL_SHIFT, r7
    NOP
    DEC r7, r7
SPI_SHIFT_BITS_LEFT_LOOP:
    JC SPI_FINAL_SHIFT_RIGHT
    JFA SPI_SHIFT_BITS_LEFT_LOOP
    ROL 1, r0, r0
    DEC r7, r7

SPI_FINAL_SHIFT_RIGHT:
    LD SPI_FINAL_SHIFT, r7
    NOP
SPI_FINAL_SHIFT_RIGHT_LOOP:
    DEC r7, r7
    JC SPI_DATAGRAM_ASSIGN ; incoming data in {r4, r3, r2, r1, r0}
    ROL   7, r0, r0
    MOVB7 0, r1, r0 ; lsb of r1 transfer to msb of r0
    ROL   7, r1, r1
    MOVB7 0, r2, r1 ; lsb of r2 transfer to msb of r1
    ROL   7, r2, r2
    MOVB7 0, r3, r2 ; lsb of r3 transfer to msb of r2
    ROL   7, r3, r3
    MOVB7 0, r4, r3 ; lsb of r4 transfer to msb of r3
    JFA SPI_FINAL_SHIFT_RIGHT_LOOP
    ROL   7, r4, r4
    CLR   7, r4, r4 ; clr msBit

; ************************************************************************************
; data now in SPI_DATA_TMP5...SPI_DATA_TMP9,
; depending on no. of bits:
;  1... 8 bits: SPI_DATA_TMP5 (right-aligned)
;  9...16 bits: SPI_DATA_TMP5 (fully occupied) followed by SPI_DATA_TMP6 (right-aligned)
; 17...24 bits: SPI_DATA_TMP5...SPI_DATA_TMP6 (fully occupied) followed by SPI_DATA_TMP7 (right-aligned)
; 25...32 bits: SPI_DATA_TMP5...SPI_DATA_TMP7 (fully occupied) followed by SPI_DATA_TMP8 (right-aligned)
; 33...40 bits: SPI_DATA_TMP5...SPI_DATA_TMP8 (fully occupied) followed by SPI_DATA_TMP9 (right-aligned)

SPI_DATA_SORT_TMP1:
    LD SPI_DATA_TMP5 , r4
    LD SPI_DATA_TMP6 , r3
    LD SPI_DATA_TMP7 , r2
    JFA SPI_DATA_SORT
    LD SPI_DATA_TMP8 , r1
    LD SPI_DATA_TMP9 , r0

; **************************************************
; **************************************************
; DATA in r4...r0

SPI_DATAGRAM_ASSIGN: 
    TEST0  4, r6        ; 1x SPI client? => always to data1
    JC SPI_DATAGRAM1_END
    TEST1  5, r6        ; data1 active?
    JC SPI_DATAGRAM1_END
    ; else data2

SPI_DATAGRAM2_END:
    ST SPI_DATA2_HH , r3
    ST SPI_DATA2_HL , r2
    ST SPI_DATA2_LH , r1
    ST SPI_DATA2_LL , r0

    ST REPLY1_DATA_LH, r4
    ST REPLY2_DATA_HH, r3
    ST REPLY2_DATA_HL, r2
    ST REPLY2_DATA_LH, r1
    ST REPLY2_DATA_LL, r0
    JA SPI_DATAGRAM_END
    
SPI_DATAGRAM1_END:
    ST SPI_DATA1_HH , r3
    ST SPI_DATA1_HL , r2
    ST SPI_DATA1_LH , r1
    ST SPI_DATA1_LL , r0

    ST REPLY1_DATA_LL, r4
    ST REPLY3_DATA_HH, r3
    ST REPLY3_DATA_HL, r2
    ST REPLY3_DATA_LH, r1
    ST REPLY3_DATA_LL, r0

    TEST1  5, r6         ; 
    CTEST1 6, r6         ; parallel?
    CCLR   5, r6, r6     ; clr temporary data1 active bit to get out of sort loop
    JC SPI_DATA_SORT_TMP1; sort again with tmp5....9   
    ;JA SPI_DATAGRAM_END

SPI_DATAGRAM_END:
    LD SPI_TARGET , r7 ; 0=> end, 1=> just one datagram more, 2=>PHI_EXT_A, 3=>PHI_EXT_B
    LD SPI_STP_ACT, r6
    DEC r7, r7
    JC SPI_END
    LDI   $00, r5
    COMP NE    r5, r7     ; not 1st of 2 datgrams => endless stream => inc counter, else 0 remains to end SPI request with next datagram
    CINC       r7, r7
    ST SPI_TARGET, r7
    TEST0       1, r7     ; 1st of 2 datgrams (if value<2) => next datagram only, else write to register
    JC SPI_SWAP_SEQ
    CALL REGMAP_READ      ; read out cmd
    LDI  IOC_COMMAND_L, r0
    LDI  IOC_COMMAND_H, r1
    LDI  $00, r3
    COMP EQ   r3, r5
    JC   SPI_END          ; CMD[31:24] == 0x00 => finish stream, else mask

    TEST0 4, r6           ; 1xSPI client access => always mask1
    JC SPI_MASKING1
    TEST1 5, r6           ; data1 active?
    JC SPI_MASKING1
    JA SPI_MASKING2
    
SPI_MASKING1:              ; for data1
    LD REPLY0_VALID_HH, r6 ; indicate valid reply data by using cmdVsReply0
    LDI $03, r7            ; 4 bytes to cover
    ST REPLY0_DATA_HH, r6  ; indicate ongoing stream (reply3 is ready now)

    LDI $07, r1 ; 8 bits to process per byte
    LDI $00, r2
    LDI $00, r3
    LDI $00, r4
    LDI $00, r5

    LD SPI_MASK1_HH, r0
    LD SPI_DATA1_HH, r6

SPI_MASK1:
    TEST1 $7, r0     ; bit requested?
    CROL   1, r5, r5 ; if so, shift result << 1 
    CMOVB0 7, r4, r5 ;    and transfer msb r4 to lsb r5
    CROL   1, r4, r4 ;    and shift result << 1 
    CMOVB0 7, r3, r4 ;    and transfer msb r3 to lsb r4
    CROL   1, r3, r3 ;    and shift result << 1 
    CMOVB0 7, r2, r3 ;    and transfer msb r2 to lsb r3
    CROL   1, r2, r2 ;    and shift result << 1
    CMOVB0 7, r6, r2 ;    and insert bit according to relevant data bit
    ROL    1, r0, r0 ; shift mask << 1
    ROL    1, r6, r6 ; shift data << 1
    DEC r1, r1
    JC SPI_MASK1_BYTE_END
    JA SPI_MASK1

SPI_MASK1_BYTE_END:
    DEC r7, r7
    JC SPI_STREAM_OUT1
    LDI $02, r1
    COMP EQ  r1, r7 ; HL mask?
    CLD SPI_MASK1_HL, r0
    CLD SPI_DATA1_HL, r6
    DEC r1, r1
    COMP EQ r1, r7  ; LH mask?
    CLD SPI_MASK1_LH, r0
    CLD SPI_DATA1_LH, r6
    DEC r1, r1
    COMP EQ r1, r7  ; LL mask?
    CLD SPI_MASK1_LL, r0
    CLD SPI_DATA1_LL, r6
    LDI $07, r1 ; 8 bits to process per byte
    JA SPI_MASK1

; PHI_EXT_A 0x24D; PHI_EXT_B 0x24E (for 1xSPI both is possible), with 2xSPI support: data1 is loading always into PHI_EXT_A
SPI_STREAM_OUT1:
    LD SPI_STP_ACT, r6
    LD SPI_TARGET , r7 ; just required for single SPI support: 0=> end, 1=> just one datagram more, 2=>PHI_EXT_A, 3=>PHI_EXT_B
    TEST1 4, r6        ; 2xSPI client support => only PHI_EXT_A from data1
    JC SPI_STREAM_OUT_A

    LDI $03, r6
    COMP EQ  r6, r7
    JC SPI_STREAM_OUT_B
    
SPI_STREAM_OUT_A:
    LD SPI_INV_ACT, r0
    LD SPI_INV1_HH, r1
    TEST0 0, r0       ; no inversion for PHI_EXT_A?
    JC SPI_WRITE_PHI_A

SPI_INVERT_PHI_A:
    LD SPI_INV1_HL, r0
    SUB  r1, r5, r5   ; if underflow => no issue here
    LD SPI_INV1_LH, r1
    SUB  r0, r4, r4 
    CDEC r5, r5       ; if underflow => decrement higher byte

    LD SPI_INV1_LL, r0
    SUB  r1, r3, r3 
    CDEC r4, r4       ; if underflow => decrement higher byte
    CDEC r5, r5       ; if underflow => decrement higher byte

    SUB  r0, r2, r2   
    CDEC r3, r3       ; if underflow => decrement higher byte
    CDEC r4, r4       ; if underflow => decrement higher byte
    CDEC r5, r5       ; if underflow => decrement higher byte
    
SPI_WRITE_PHI_A:
    CALL REGMAP_WRITE ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = WRITE_LL ; r3 = WRITE_LH ; r4 = WRITE_HL ; r5 = WRITE_HH
    LDI PHI_EXT_A_ADDR_H, r1
    LDI PHI_EXT_A_ADDR_L, r0
    
    ; go on with data2 or stream ended?
    TEST0 6, r6 ; no parallel data2 active?
    JC SPI_SWAP_SEQ

SPI_MASKING2:              ; for data2
    LD REPLY0_VALID_HH, r6 ; indicate valid reply data by using cmdVsReply0
    LDI $03, r7            ; 4 bytes to cover
    ST REPLY0_DATA_HH, r6  ; indicate ongoing stream (reply3 is ready now)

    LDI $07, r1 ; 8 bits to process per byte
    LDI $00, r2
    LDI $00, r3
    LDI $00, r4
    LDI $00, r5

    LD SPI_MASK2_HH, r0
    LD SPI_DATA2_HH, r6

SPI_MASK2:
    TEST1 $7, r0     ; bit requested?
    CROL   1, r5, r5 ; if so, shift result << 1 
    CMOVB0 7, r4, r5 ;    and transfer msb r4 to lsb r5
    CROL   1, r4, r4 ;    and shift result << 1 
    CMOVB0 7, r3, r4 ;    and transfer msb r3 to lsb r4
    CROL   1, r3, r3 ;    and shift result << 1 
    CMOVB0 7, r2, r3 ;    and transfer msb r2 to lsb r3
    CROL   1, r2, r2 ;    and shift result << 1
    CMOVB0 7, r6, r2 ;    and insert bit according to relevant data bit
    ROL    1, r0, r0 ; shift mask << 1
    ROL    1, r6, r6 ; shift data << 1
    DEC r1, r1
    JC SPI_MASK2_BYTE_END
    JA SPI_MASK2

SPI_MASK2_BYTE_END:
    DEC r7, r7
    JC SPI_STREAM_OUT_B
    LDI $02, r1
    COMP EQ  r1, r7 ; HL mask?
    CLD SPI_MASK2_HL, r0
    CLD SPI_DATA2_HL, r6
    DEC r1, r1
    COMP EQ r1, r7  ; LH mask?
    CLD SPI_MASK2_LH, r0
    CLD SPI_DATA2_LH, r6
    DEC r1, r1
    COMP EQ r1, r7  ; LL mask?
    CLD SPI_MASK2_LL, r0
    CLD SPI_DATA2_LL, r6
    LDI $07, r1 ; 8 bits to process per byte
    JA SPI_MASK2

SPI_STREAM_OUT_B:
    LD SPI_INV_ACT, r0
    LD SPI_INV2_HH, r1
    TEST0 1, r0       ; no inversion for PHI_EXT_B?
    JC SPI_WRITE_PHI_B

SPI_INVERT_PHI_B:
    LD SPI_INV2_HL, r0
    SUB  r1, r5, r5 ; if underflow => no issue here
    LD SPI_INV2_LH, r1
    SUB  r0, r4, r4 
    CDEC r5, r5     ; if underflow => decrement higher byte

    LD SPI_INV2_LL, r0
    SUB  r1, r3, r3 
    CDEC r4, r4     ; if underflow => decrement higher byte
    CDEC r5, r5     ; if underflow => decrement higher byte

    SUB  r0, r2, r2 
    CDEC r3, r3     ; if underflow => decrement higher byte
    CDEC r4, r4     ; if underflow => decrement higher byte
    CDEC r5, r5     ; if underflow => decrement higher byte
    
SPI_WRITE_PHI_B:
    CALL REGMAP_WRITE ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = WRITE_LL ; r3 = WRITE_LH ; r4 = WRITE_HL ; r5 = WRITE_HH
    LDI PHI_EXT_B_ADDR_H, r1
    LDI PHI_EXT_B_ADDR_L, r0

SPI_SWAP_SEQ:
    LD SPI_CSN_DUR, r5 ; wait time between datagrams
    LD SPI_STP_ACT, r6 ; load to swap active data for sequential 2xSPI client support
    LD SPI_STP_ACT, r7 ; new setup var
    TEST0  5, r6
    CTEST0 6, r6       ; both=0 => single SPI access => nothing to swap
    JC CSN_WAIT
    TEST1  5, r6
    CTEST1 6, r6       ; both=1 => parralel SPI access => nothing to swap
    JC CSN_WAIT
    
    TEST1    5, r6    ; data1 active => swap to data2
    CCLR     5, r7, r7
    CSET     6, r7, r7
    TEST0    5, r6    ; data2 active => swap to data1
    CSET     5, r7, r7
    CCLR     6, r7, r7
    ST SPI_STP_ACT, r7
    
    TEST0    7, r6    ; no dynamic out[1] change ?
    JC CSN_WAIT

    LD SPI_OUT1_ACT, r7
    NOP
    
    TEST1  2, r7
    CTEST1 3, r7     ; both enabled => swap, else active pin remains
    CINC  r7, r7     ; swap between 0 and 1 for REF_R and UART_TXD swap by inc and 
    CLR    1, r7, r7 ; clr bit[1]

    TEST0  4, r7       ; SDO at out[1] => both nCS must be already inactive => no swapping required at this point 
    CCALL SWAP_CSN     ; r7 defines REF_R/TXD assignment
    ST SPI_OUT1_ACT, r7
    NOP
    
; *******************************************************************************************
; r6 contains nCS wait time
; SPI_CSN_DUR=0...255
; quadratic wait time= SPI_CSN_DUR/60M * SPI_CSN_DUR
CSN_WAIT:
    STS r5, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC ; config sysTimer with spi_csn_dur (auto reset)

CSN_WAIT_LOOP:
    DEC r5, r5
    JC  SPI_MODE_SLCT
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    JA CSN_WAIT_LOOP

; *******************************************************************************************
SPI_END:
    SFSET WAIT1SF NO_WAIT, SF_REG_OUT, SF_BIT_OUT2 ; nCS/SDO
    SFSET WAIT1SF NO_WAIT, SF_REG_OUT, SF_BIT_OUT1 ; SDO/nCS
    ; copy CMD to REPLY0 
    LDI $00, r0
    STS r0, 1, 5 ; stop sys_counter
    JA REGULAR_END ; switch to NB_WAIT_CMD after cmdCopy
   
; *******************************************************************************************
SPI_FAIL: ; if received regularly, no additional reply1 has to be set
    LDI $EE, r5 ;
    ST REPLY3_DATA_HH, r5 ; 
    ;JA REGULAR_END

; ***********************************************
REGULAR_END:     ; if received regularly, no additional reply1 has to be set
    LDI $00, r7  ; regular exit to NB_WAIT_CMD

COPY_CMD_REPLY0: ; copy CMD to REPLY0 
    CALL REGMAP_READ ; read out cmd
    LDI  IOC_COMMAND_L, r0
    LDI  IOC_COMMAND_H, r1

STORE_REPLY0:
    ST REPLY0_DATA_LL, r2 
    ST REPLY0_DATA_LH, r3
    ST REPLY0_DATA_HL, r4
    ST REPLY0_DATA_HH, r5
    LDI $00, r0
    COMP EQ  r0, r7
    JC NB_WAIT_CMD

TERMINATE_RAM_TO_ROM:
	LDI $00, r0; 
	STS r0, SYSTEM_CORE, SELECT_MEM
	JA $F7 ; bootloader return address

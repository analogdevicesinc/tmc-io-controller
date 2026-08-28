;*******************************************************************************
;* Copyright © 2026 Analog Devices, Inc.
;*******************************************************************************

; TMC6460 IOcontroller BiSS-C support

    RAM_VERSION_HH = $42 ; B
    RAM_VERSION_HL = $49 ; I
    RAM_VERSION_LH = $53 ; S
    RAM_VERSION_LL = $01 ; v1.0 (supports DIRECT_IN0 only!, but DIRECT_OUT0 and DIRECT_OUT1 are used concurrently)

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
    WAIT_OVERFLOW_COUNTER = 4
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

    ; system timer unit
    SYSTEM_TIMER_COUNTER_R              = $0
    SYSTEM_TIMER_PULS_COUNTER_R         = $1
    SYSTEM_TIMER_R                      = $2
    SYSTEM_TIMER_TIMEOUT_R              = $3

    SYSTEM_TIMER_PRESCALER_LIMIT_W      = $0
    SYSTEM_TIMER_COUNTER_LIMIT_W        = $1
    SYSTEM_TIMER_PULS_COUNTER_LIMIT_W   = $2
    SYSTEM_TIMER_LIMIT_W                = $3
    SYSTEM_TIMEOUT_LIMIT_W              = $4
    SYSTEM_TIMER_CTRL_W                 = $5
    SYSTEM_TIMER_LIMIT_NO_RESET_W       = $7
 
    ; reg addr
    IOC_COMMAND_H    = $03
    IOC_COMMAND_L    = $81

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

    ; Register interface access thing
    RI_DATA_LL = $50
    RI_DATA_LH = $51
    RI_DATA_HL = $52
    RI_DATA_HH = $53
    RI_ADDR_L  = $54
    RI_ADDR_H  = $55 ; bit 7 is write_not_read, writing this register triggers regmap access
    RI_STATUS  = $56

    ; Mult (signed): 16x16 bits = 32 bits
    ACC_MULT_IN_A_L    = $8E
    ACC_MULT_IN_A_H    = $8F
    ACC_MULT_IN_B_L    = $90
    ACC_MULT_IN_B_H    = $91
    ACC_MULT_RESULT_LL = $92
    ACC_MULT_RESULT_LH = $93
    ACC_MULT_RESULT_HL = $94
    ACC_MULT_RESULT_HH = $95

    ; reply regs (direct access)
    REPLY0_DATA_LL = $70 ; cmdReply => set to cmd input in case cmd processing is finished
    REPLY0_DATA_LH = $71 ; cmdReply => set to cmd input in case cmd processing is finished
    REPLY0_DATA_HL = $72 ; cmdReply => set to cmd input in case cmd processing is finished
    REPLY0_DATA_HH = $73 ; cmdReply => set to cmd input in case cmd processing is finished
    REPLY1_DATA_LL = $74 
    REPLY1_DATA_LH = $75 
    REPLY1_DATA_HL = $76 
    REPLY1_DATA_HH = $77 
    REPLY2_DATA_LL = $78 
    REPLY2_DATA_LH = $79 
    REPLY2_DATA_HL = $7A 
    REPLY2_DATA_HH = $7B 
    REPLY3_DATA_LL = $7C 
    REPLY3_DATA_LH = $7D 
    REPLY3_DATA_HL = $7E 
    REPLY3_DATA_HH = $7F 

    ; data mem
    ; BiSS encoder
    ; config
    BISS_CFG_MT_BITS     = $C0
    BISS_CFG_ST_BITS     = $C1 ; value -1 
    BISS_CFG_STAT_BITS   = $C2 ; value -2 
    BISS_CFG_CRC_BITS    = $C3
    BISS_CFG_TIMEOUT     = $C4 ; no. of clk cycles for BiSS timeout (0= doNotCare, else max. timeOut [s] = BISS_CFG_TIMEOUT*1024/60MHz to check timeOut value)
    BISS_CFG_PERIOD_HALF = $C5 ; =(BISS_CFG_PERIOD + 1) / 2 - 1 ; BiSS freq= 60 MHz / (BISS_CFG_PERIOD+1) => e.g. 59 for 1 MHz, 5 for 10 MHz
    BISS_CFG_PINS_MISC   = $C6 ; [6]: mt graycoded?, [5]: st graycoded?, [4]: inversion active, [3]=shortDatagram [1]=CRC reversed order? [0]=CRC inverted? 
    BISS_CFG_CDM_BITS    = $C7 ; CDS/CDM bit no. -1!
    BISS_CFG_MAX_ERR_CNT = $C8 ; how many NOT ignored fails can be experienced before BiSS is aborted
    BISS_CFG_ERRORS      = $C9 ; [7]=activeCRCerr [6]=activeNErr [5]=activeNWarn [4]=activeLifeCounterErr
                               ; [3]=activeTimeOutErr [2]=activeStopBitErr
    BISS_CFG_STARTDELAY  = $CA ; max. no. of BiSS cycles to compensate for potential lineDelay+procTime, min 3
    BISS_LINE_PROC_TIME_L= $CB ; max. no. of clk cycles to compensate for potential proceesingTime (if ecxeeded => abort as inactive)
    BISS_LINE_PROC_TIME_H= $CC ; 8 bit extension for BISS_LINE_PROC_TIME_L

    BISS_CFG_INACTIVE    = $CD ; time between BiSS datagrams, quadratic calc
    BISS_TARGET_ADDR_L   = $CE  
    BISS_TARGET_ADDR_H   = $CF
    
    ; status / crc
    BISS_CFG_CLK_EDGES     = $D0 ; 
    BISS_CFG_CRC_POLY_LL   = $D1
    BISS_CFG_CRC_POLY_LH   = $D2
    BISS_CFG_CRC_POLY_HL   = $D3
    BISS_CFG_CRC_POLY_HH   = $D4
    BISS_CFG_CRC_START_LL  = $D5
    BISS_CFG_CRC_START_LH  = $D6
    BISS_CFG_CRC_START_HL  = $D7
    BISS_CFG_NERR_MASK_LL  = $D8 ; at which idx is nErr located
    BISS_CFG_NWARN_MASK_LL = $D9 ; at which idx is nWarn located
    BISS_CFG_LC_MASK_LL    = $DA ; at which idx is LC located
    BISS_CFG_CRC_MASK_LL   = $DB
    BISS_CFG_CRC_MASK_LH   = $DC
    BISS_CFG_CRC_MASK_HL   = $DD
    ; valid HH byte for bissEncMaster to indicate valid response data with cmdVsReply0
    REPLY0_VALID_HH = $DE

    ; CDM out / CDS in
    BISS_CDS_IN     = $DF
    BISS_CDM_IDX    = $E0
    BISS_CDM_CDS_HH = $E1
    BISS_CDM_CDS_HL = $E2
    BISS_CDM_CDS_LH = $E3
    BISS_CDM_CDS_LL = $E4
    BISS_EVAL_TIME  = $E5

    ; inversion value
    BISS_CFG_INV_LL  = $E6
    BISS_CFG_INV_LH  = $E7
    BISS_CFG_INV_HL  = $E8
    BISS_CFG_INV_HH  = $E9
    
    BISS_LINEDELAY   = $EA ; lineDelay   (slo=1 until first falling edge of slo): this value + 2 clkCycles + 1/2 BiSS period clkCycles (as timeout check is started after falling maClk during first LAT bit)
    BISS_PROCTIME    = $EB ; processTime (slo=0 before START bit): this value+ 5 clkCycles

    BISS_REGULAR_EXIT     = $EC ; [0]= immediateStop, [1]=eXit (wait for CDM bit count)
    BISS_LAST_CRC_BYTE_HL = $ED
    BISS_LAST_CRC_BYTE_LH = $EE
    BISS_LAST_CRC_BYTE_LL = $EF

    ; incoming data
    BISS_MT_DATA_BYTE_HH  = $F0
    BISS_MT_DATA_BYTE_HL  = $F1
    BISS_MT_DATA_BYTE_LH  = $F2
    BISS_MT_DATA_BYTE_LL  = $F3
    BISS_ST_DATA_BYTE_HH  = $F4
    BISS_ST_DATA_BYTE_HL  = $F5
    BISS_ST_DATA_BYTE_LH  = $F6
    BISS_ST_DATA_BYTE_LL  = $F7
    BISS_STAT_DATA_BYTE   = $F8
    BISS_ERR_CNT          = $F9
    BISS_ERR_BYTE_LL      = $FA
    BISS_LC_BYTE_LL       = $FB
    BISS_CRC_DATA_BYTE_HL = $FC ; last internal CRC result
    BISS_CRC_DATA_BYTE_LH = $FD ; last internal CRC result
    BISS_CRC_DATA_BYTE_LL = $FE ; last internal CRC result
    BISS_STOP_BIT         = $FF
    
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
    ST   DIRECT_OUT_SLCT, r0 ; direct_out = $80 => direct_out3 = cmdVsReply flag => can be used as INTR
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
    LDI $FF,  r7
    COMP  EQ  r7, r5
    CCOMP EQ  r7, r4
    CCOMP EQ  r7, r3
    CLDI $FE, r7
    CCOMP EQ  r7, r2
    JC COPY_CMD_REPLY0 ; cmd=0xFFFFFFFE switch to bootloader with r7 !=0

    ; now prep REPLY0 for cmdVsReply
    ST REPLY0_DATA_LL , r2
    ST REPLY0_DATA_LH , r3
    ST REPLY0_DATA_HL , r4
    ST REPLY0_VALID_HH, r5
    
    TEST1 7, r5
    JC SHORT_CONF_START  ; if [31:24] == x80...xFF

    LDI $F0, r0 
    AND  r5, r0, r7
    LDI $20, r0 
    COMP NE  r0, r7
    JC NB_WAIT_CMD       ; if [31:28] != x2 and < 0x80 => no BiSS
    LDI $0F, r0
    AND  r5, r0, r7
    COMP EQ  r0, r7
    JC BISS_CFG_SETUP    ; if [31:24] == x2F
    DEC r0, r0
    COMP EQ r0, r7
    JC BISS_CFG_CRC_STAT ; if [31:24] == x2E
    DEC r0, r0
    COMP EQ r0, r7
    JC BISS_READ_STATUS  ; if [31:24] == x2D
    DEC r0, r0
    COMP EQ r0, r7
    JC BISS_CLR_STATUS   ; if [31:24] == x2C
    JA BISS_START        ; if [31:24] == x20

; r0 = ADDR_L
; r1 = ADDR_H
; r2 = READ_LL
; r3 = READ_LH
; r4 = READ_HL
; r5 = READ_HH
REGMAP_READ:
    ST RI_ADDR_L, r0
    ST RI_ADDR_H, r1    ; trigger read
    CALL RI_WAIT_STATUS ; wait for read request finished
    NOP
    NOP
    LD RI_DATA_LL, r2
    LD RI_DATA_LH, r3
    LD RI_DATA_HL, r4
    RSUB
    LD RI_DATA_HH, r5
    TEST0 $03, r4      ; WR_DONE BIT not set? (not relevant here)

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
    LD RI_STATUS, r0
    NOP
    TEST0 $3, r0
    JC RI_WAIT_STATUS
    RSUB 
    NOP
    NOP

; ****************************************************************************************
; BISS_CHK_INACTIVE addr is loaded as timeout addr later in the code
; ****************************************************************************************
BISS_CHK_INACTIVE: ; r0= BISS_LINE_PROC_TIME_H, if this is =0 and we are here => inactive fail, else wait another cycle of BISS_LINE_PROC_TIME_L
    DEC r0, r0
    JC BISS_FAIL_INACTIVE
    TEST0 0, r3 ; still waiting for SLO=0?
    JFC BISS_IN0_WAIT4START0
    LDI $F9, r1
    STS  r1, SYSTEM_TIMER, SYSTIM_TIMEOUT_LIMIT_WC ; define next systemtimeout value (always 0xFF minus #clkCycles for this exception handling block)
    JA  BISS_IN0_WAIT4START1

BISS_FAIL_INACTIVE:
    LD BISS_ERR_BYTE_LL, r0 ; [7]=crcErr [6]=nErr=0 [5]=nWarn=0 [4]=lcErr [3]=timeOutErr [2]=stopBitErr [1]=abortOnTooManyErr [0]=abortOnInactiveClient
    NOP
    SET 0, r0, r0           ; [0]=abortOnInactiveClient (maxDelayErr or procTimeErr)
    ST BISS_ERR_BYTE_LL, r0 
    JA BISS_FAIL_ABORT
; ****************************************************************************************

; *********************************************
; Readout status info
; COMMAND = 0x2Dxxxxxx
; RESPONSE_1[ 7: 0]= Error events since last clr (CMD=0x2Cxxxxxx)
;                   [7]=crcErr [6]=nErr=0 [5]=nWarn=0 [4]=lcErr
;                   [3]=timeOutErr [2]=stopBitErr [1]=abortOnTooManyErr [0]=abortOnInactiveClient
; RESPONSE_1[15: 8]= Last received status byte
; RESPONSE_1[23:16]= Last received LC value
; RESPONSE_1[31:24]= Last stored error count
; RESPONSE_2[ 7: 0]= Last lineDelay [maClk slopes]
; RESPONSE_2[31: 8]= Last received CRC bytes
; RESPONSE_3[ 7: 0]= Last procTime [maClk slopes]
; RESPONSE_3[31: 8]= Last calculated CRC bytes
; *********************************************
BISS_READ_STATUS:
    LD BISS_ERR_CNT       , r5
    LD BISS_LC_BYTE_LL    , r4
    LD BISS_STAT_DATA_BYTE, r3
    LD BISS_ERR_BYTE_LL   , r2
    ST REPLY1_DATA_HH, r5
    ST REPLY1_DATA_HL, r4
    ST REPLY1_DATA_LH, r3
    ST REPLY1_DATA_LL, r2
    
    LD BISS_CRC_DATA_BYTE_HL, r5
    LD BISS_CRC_DATA_BYTE_LH, r4
    LD BISS_CRC_DATA_BYTE_LL, r3
    LD BISS_LINEDELAY       , r2
    ST REPLY2_DATA_HH, r5
    ST REPLY2_DATA_HL, r4
    ST REPLY2_DATA_LH, r3
    ST REPLY2_DATA_LL, r2
    
    LD BISS_LAST_CRC_BYTE_HL, r5
    LD BISS_LAST_CRC_BYTE_LH, r4
    LD BISS_LAST_CRC_BYTE_LL, r3
    LD BISS_PROCTIME        , r2
    ST REPLY3_DATA_HH, r5
    ST REPLY3_DATA_HL, r4
    ST REPLY3_DATA_LH, r3
    ST REPLY3_DATA_LL, r2
    JA REGULAR_END

BISS_CLR_STATUS:
    LDI $00, r0
    ST BISS_ERR_BYTE_LL   , r0
    ST BISS_LC_BYTE_LL    , r0
    ST BISS_STAT_DATA_BYTE, r0
    ST BISS_ERR_BYTE_LL   , r0
    JA REGULAR_END

; *********************************************
; CRC and STATUS configuration
; COMMAND = 0x2E
; COMMAND[23:22] = crc inverted[23] / reversed[22]
; COMMAND[20:16] = CRC bit no. (0...24)
; COMMAND[15: 8] = LC bit mask
; COMMAND[ 7: 4] = LC bits: [6:4]=LCbitNo
; COMMAND[    3] = nErr/nWarn at right(=1) or left (=0) of status bits
; COMMAND[ 2: 0] = No of status bits +2! => 0...6 => 2...8
;
; RESPONSE_1[31: 0]= CRC polynomial
; RESPONSE_2[23: 0]= CRC start value
; RESPONSE_2[31:24]= LC start value
; *********************************************
BISS_CFG_CRC_STAT:
    LD BISS_CFG_PINS_MISC, r6
    LDI $03, r0 
    OR   r6, r0, r6
    TEST0 7, r4
    CCLR  0, r6, r6
    TEST0 6, r4
    CCLR  1, r6, r6
    ST BISS_CFG_PINS_MISC, r6 ; [0]=CRC inverted? [1]=CRC reversed order? 
    
    CLR   7, r4, r4
    CLR   6, r4, r4
    COMP LT  r4, r0     ; lower than 3 => always 0
    CLDI $0, r4
    ST BISS_CFG_CRC_BITS, r4
    
    LDI $00, r0
    ST  BISS_CFG_CRC_MASK_LL, r0 ; preload mask with 0x00
    ST  BISS_CFG_CRC_MASK_LH, r0 
    ST  BISS_CFG_CRC_MASK_HL, r0
    
    LDI BISS_CFG_CRC_MASK_LL, r1 ; load 1st crc mask addr
    LDI $FF, r7
    LDI $08, r0

BISS_CFG_CRC_MASK_BYTES:
    COMP LE r4, r0             ; less than 9 bits left
    JC BISS_CFG_CRC_MASK_BITS 
    STR r1, r7                 ; else bits of actual crc mask are all part of crc bits (fill with 0xFF)
    JFA BISS_CFG_CRC_MASK_BYTES
    INC r1, r1                 ; inc addr
    SUB r4, r0, r4             ; subtract 8 and chk if still more than 8 bits left

BISS_CFG_CRC_MASK_BITS:
    LDI $00, r7
    LDI $01, r0
BISS_CFG_CRC_MASK_BITS_LOOP:
    DEC r4, r4
    JC  BISS_CFG_CRC_MASK_FINAL
    JFA BISS_CFG_CRC_MASK_BITS_LOOP
    OR r7, r0, r7
    ROL 1, r0, r0

BISS_CFG_CRC_MASK_FINAL:
    STR r1, r7 ; save last crc mask byte
    
BISS_CFG_LC_MASK_CONF:
    LD REPLY2_DATA_HH     , r7 ; LC start value
    ST BISS_CFG_LC_MASK_LL, r3 ; at which idx is LC located
    AND r3, r7, r7
    ST BISS_LC_BYTE_LL, r7

    LDI $01, r0
    TEST1 3, r2
    JFC BISS_CFG_NERR_NWARN
    CLR   3, r2, r2
    ST BISS_CFG_STAT_BITS , r2 ; value stored as -2!

BISS_CFG_LEFT_LOOP: ; shift nErr/nWarn bits according to status bit count no., if right aligned bit[0] and bit[1] remain for these bits
    DEC r2, r2
    JC BISS_CFG_NERR_NWARN
    ROL 1, r0, r0
    JA BISS_CFG_LEFT_LOOP

BISS_CFG_NERR_NWARN:
    ST BISS_CFG_NWARN_MASK_LL, r0 ; at which idx is nWarn located
    ROL 1, r0, r0
    ST BISS_CFG_NERR_MASK_LL , r0 ; at which idx is nErr located (1 bit left of nWarn)

BISS_CFG_CRC_POLY_START:
    LD REPLY1_DATA_LL, r1
    LD REPLY1_DATA_LH, r2
    LD REPLY1_DATA_HL, r3
    LD REPLY1_DATA_HH, r4
    ST BISS_CFG_CRC_POLY_LL, r1
    ST BISS_CFG_CRC_POLY_LH, r2
    ST BISS_CFG_CRC_POLY_HL, r3
    ST BISS_CFG_CRC_POLY_HH, r4

    LD REPLY2_DATA_LL, r1
    LD REPLY2_DATA_LH, r2
    LD REPLY2_DATA_HL, r3
    ST BISS_CFG_CRC_START_LL, r1
    ST BISS_CFG_CRC_START_LH, r2
    ST BISS_CFG_CRC_START_HL, r3
    JA REGULAR_END

; *********************************************
; BISS_SETUP 
; COMMAND = 0x2F
; COMMAND[ 4: 0] = No. of st bits
; COMMAND[    7] = singleTurn grayCoded
; COMMAND[13: 8] = No. of mt bits
; COMMAND[   15] = multiTurn grayCoded (not implemented yet)
; COMMAND[20:16] = Max. error Count at which no abort occurs
; COMMAND[23:21] = Do NOT ignore timeOut[21] / lineDelay[22] / stopBit [23] errors
;
; RESPONSE_1[ 7: 0]= CDM-timeOut
; RESPONSE_1[15: 8]= Max. lineDelay
; RESPONSE_1[23:16]= MA-clk half period [clkCycles]
; RESPONSE_1[31:24]= BiSS inactive time between datagrams
; RESPONSE_2[31:0] = st inversion value (if ==0, no inversion)
; *********************************************
BISS_CFG_SETUP:
    ; following bits for BISS_CFG_PINS_MISC are defined here: [6] mt grayCoded (not implemented yet), [5]: st grayCoded
    ; remain untouched: [3]=shortDatagram, [1]=CRC reversed order? [0]=CRC inverted? 
    ; inversion state bit[4] is defined later in this section
    LD BISS_CFG_PINS_MISC, r6 
    LDI $1F, r7
    AND  r6, r7, r6
    TEST1 7, r2
    CSET  5, r6, r6
    TEST1 7, r3
    CSET  6, r6, r6 
    
    AND  r2, r7, r2
    LDI $01, r7
    COMP LE  r2, r7 ; st bit no. < 2 => min. 2!
    CLDI $2, r2
    ST BISS_CFG_ST_BITS, r2 ; st bit no., value -1 
    
    COMP EQ  r7, r3 ; mt bit no.= 0 or >1!
    CLDI    $00, r3
    LDI $20, r7
    COMP LT  r7, r3 ; mt bit no. must be < 33 => else clip at 32
    CAND r7, r7, r3
    ST BISS_CFG_MT_BITS, r3
    
    LDI $00, r0
    TEST1 7, r4 ; do not ignore stopBit err
    CSET  2, r0, r0
    TEST1 6, r4 ; do not ignore lineDelay err
    CSET  5, r0, r0
    TEST1 7, r4 ; do not ignore timeOut err
    CSET  3, r0, r0
    ; other errors are activated at datagram start command
    ST BISS_CFG_ERRORS, r0 ; [7]=activeCRCerr [6]=activeNErr [5]=activeNWarn [4]=activeLifeCounterErr [3]=activeTimeOutErr [2]=activeStopBitErr
    
    LDI $1F, r7
    AND  r4, r7, r4
    ST BISS_CFG_MAX_ERR_CNT, r4
    
    LD REPLY1_DATA_LL, r1
    LD REPLY1_DATA_LH, r2
    LD REPLY1_DATA_HL, r3
    LD REPLY1_DATA_HH, r4
    
    ; no. of clk cycles for BiSS timeout (0= doNotCare, else max. timeOut [s] = BISS_CFG_TIMEOUT*1024/60MHz to check timeOut value)
    ST BISS_CFG_TIMEOUT, r1 
    
    ; inactive no. of clk cycles for BiSS inactive time after a BiSS datagram after all eval steps
    ; quadratic calc: additional timeOut [s] = BISS_CFG_INACTIVE*BISS_CFG_INACTIVE/60MHz
    ST BISS_CFG_INACTIVE, r4 ; 

    ; max. no. of BiSS cycles to compensate for potential lineDelay+procTime, min 3
    LDI $03, r7
    COMP LT  r2, r7
    CAND r7, r7, r2
    ST BISS_CFG_STARTDELAY, r2 
    
    ; maClk freq
    COMP  LT r3, r7
    CAND r7, r7, r3 ; MA clk cycles < 3 => clip at 3!
    DEC  r3, r3     ; -1!
    LDI $7F, r7
    COMP LE  r7, r3 ; clip at 127
    CAND r7, r7, r3
    ST BISS_CFG_PERIOD_HALF, r3 ; (BISS_CFG_PERIOD + 1) / 2 - 1 

    LD REPLY2_DATA_LL, r1
    LD REPLY2_DATA_LH, r2
    LD REPLY2_DATA_HL, r3
    LD REPLY2_DATA_HH, r4
    ST BISS_CFG_INV_LL, r1
    ST BISS_CFG_INV_LH, r2
    ST BISS_CFG_INV_HL, r3
    ST BISS_CFG_INV_HH, r4

    LDI $00, r5
    SET   4, r6, r6 ; inversion state prepare
    COMP  EQ r1, r5
    CCOMP EQ r2, r5
    CCOMP EQ r3, r5
    CCOMP EQ r4, r5
    CCLR  4, r6, r6 ; inversion not active?
    ST BISS_CFG_PINS_MISC, r6 
    JA REGULAR_END

; *********************************************
; SHORT_CONF
; COMMAND= 0x80 ... 0xFF (except 0xAA!)
; all possible errors will be ignored, no CRC
; COMMAND[ 7: 0] = CDM-timeOut
; COMMAND[12: 8] = No. of cdm/cds bits (+1: 0...31 => 1...32)
; COMMAND[15:13] = datagram bits (how many bits are sent)
; COMMAND[23:16] = MA-clk half period [clkCycles]
; COMMAND[30:24] = BISS_CFG_INACTIVE
; *********************************************

SHORT_CONF_START:
    ; set maClk to '1
    SFSET WAIT0SF NO_WAIT, 0, 0 ; directOut[0]=1
    SFSET WAIT0SF NO_WAIT, 0, 1 ; directOut[1]=1

    CLR   7, r5, r5
    ST BISS_CFG_INACTIVE, r5

    LDI     $03, r7
    COMP  LT r4, r7
    CAND r7, r7, r4 ; MA clk cycles < 3 => clip at 3!
    DEC  r4, r4     ; -1!
    LDI $7F, r7
    COMP LE  r7, r4 ; clip at 127
    CAND r7, r7, r4
    ST BISS_CFG_PERIOD_HALF, r4 ; (BISS_CFG_PERIOD + 1) / 2 - 1 
    
    LDI $1F, r1
    AND  r3, r1, r1
    ST BISS_CFG_CDM_BITS, r1 ; CDS/CDM bit no. stored as -1!

    ROL   3, r3, r3
    LDI $07, r7
    AND  r3, r7, r3
    ADD  r3, r3, r3 ; slopes 2x bits
    DEC  r3, r3
    ST BISS_CFG_CLK_EDGES, r3
    
    DEC  r2, r2
    CLDI $0, r2
    INC  r2, r2
    ST BISS_CFG_TIMEOUT, r2 ; at least =1

    LD BISS_CFG_PINS_MISC, r5
    LDI $00, r7
    SET   3, r5, r5         ; short datagram!
    ST BISS_CFG_PINS_MISC, r5

    ; start timer
    LDI $2, r0
    STS r0, SYSTEM_TIMER, SYSTIM_CTRL ; CTRL(5): 0=counterEnable(0:reset;1=enable), 1=timerEnable(0:reset;1=enable), 2=timerPrescalerEnable
    ; clr exit byte and set target addr to 0x00 to only execute CDM bits once
    ST BISS_REGULAR_EXIT , r7 
    ST BISS_TARGET_ADDR_H, r7
    ST BISS_TARGET_ADDR_L, r7
    ST BISS_EVAL_TIME    , r7 ; prepare eval time evaluation

    ; CDM out / CDS in
    ;executed at BISS_CDM_STORE: ST BISS_CDM_IDX  , r1 ; countdown cdm bit no. 
    LD REPLY1_DATA_HH, r5
    LD REPLY1_DATA_HL, r4
    JFA BISS_CDM_STORE    ; r7 must be 0 to not end it immediately
    LD REPLY1_DATA_LH, r3
    LD REPLY1_DATA_LL, r2

SHORT_DATAGRAM:
	LD BISS_CFG_PERIOD_HALF, r4
	LD BISS_CDM_CDS_HH     , r7
	LD BISS_CFG_CLK_EDGES  , r3
    TEST1 7, r7
    CINC r3, r3 ; one slope more to reach maClk=0 for CDM=1
    LDI  $5, r0 
    ST DIRECT_OUT_SLCT, r0 ; set out[0] and out[1] as clkOut
    
    STS r4, SYSTEM_TIMER, SYSTIM_COUNTER_LIMIT_WC      ; (incl.reset counter)
    STS r3, SYSTEM_TIMER, SYSTIM_COUNTER_PULS_LIMIT_WC ; (incl.reset pulse counter)
    LDI $1, r0
    STS r0, SYSTEM_TIMER, SYSTIM_CTRL           ; CTRL(5): 0=counterEnable(0:reset;1=enable), 1=timerEnable(0:reset;1=enable), 2=timerPrescalerEnable
    STS r4, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC ; (incl.reset timer)

    WAIT1SF WAIT_OVERFLOW_PULSE, WAIT_START_TIMER ; start timer when slopes are done
    LD BISS_CFG_TIMEOUT, r1
    TEST1 0, r3            ; CDM=0->maClk=1 (r3 uneven) or CDM=1->maClk=0 (even, one more clk slope executed)
    CWAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION ; wait for another half period if maClk is not 0 

SHORT_TIMEOUT: ; quadratic calc
    DEC r1, r1
    AND r1, r1, r2
	STS r1, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC  ; (with timer reset)

SHORT_TIMEOUT_WAIT_LOOP:
    DEC r2, r2
    JC SHORT_TIMEOUT_END
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION ; wait for timerOverflow
    JA SHORT_TIMEOUT_WAIT_LOOP

SHORT_TIMEOUT_END:
    ; set maClk to '1
    LDI  $0, r0 
    ST DIRECT_OUT_SLCT, r0 ; set out[0] and out[1] as output which are '1
    LDI $FF, r0                                  ; 
    STS  r0, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC ; restart timer to prepare for eval time evaluation
    JA BISS_CHK_CMD

; *********************************************
; BISS_DATAGRAM
; COMMAND= 0x20 + targetAddr[9:8] => 0x20...0x23
; COMMAND[ 7: 0] = Add. BiSS clkCycles for (lineDleay)/procTime
; COMMAND[12: 8] = No. of cdm/cds bits (7...31 => 8...32)
; COMMAND[15:13] = ignore crcErrors [13], nErr [14], lifeCounter [15] errors
; COMMAND[25:16] = Target addr (if =0, BiSS is executed until cdm bit no. expires, else endless stream)
; *********************************************
; COMMAND = 0x0000xxxx (immediate stop)
; COMMAND = 0x0058xxxx (eXit, wait for all CDM bits to be processed)
; *********************************************

BISS_START:
    ; set maClk to '1 as default (if not maClk)
    SFSET WAIT0SF NO_WAIT, 0, 0 ; directOut[0]
    SFSET WAIT0SF NO_WAIT, 0, 1 ; directOut[1]

    ; [7]=activeCRCerr [6]=activeNErr [5]=activeNWarn 
    ; [4]=activeLifeCounterErr [3]=activeTimeOutErr [2]=activeStopBitErr
    LD BISS_CFG_ERRORS, r0 
    TEST0 5, r3     ; do not ignore crc err
    CSET  7, r0, r0
    TEST0 6, r3     ; do not ignore nErr err
    CSET  6, r0, r0
    TEST0 7, r3     ; do not ignore lifeCounter err
    CSET  4, r0, r0
    ST BISS_CFG_ERRORS, r0 
    
    LDI $1F, r1
    AND  r3, r1, r1
    ST BISS_CFG_CDM_BITS, r1 ; CDS/CDM bit no. stored as -1!
    
    ; target reg
    LDI $03, r7
    AND  r5, r7, r7
    ST BISS_TARGET_ADDR_H, r7
    ST BISS_TARGET_ADDR_L, r4

    ; r2 contains additional BiSS clkCycles for procTime/(lineDelay)
    ; how many BiSS cycles are basically required: LAT/ACK/START/CDS/MT/ST/STATUS/CRC/STOP
    LD BISS_CFG_MT_BITS  , r3
    LD BISS_CFG_ST_BITS  , r4 ; value -1 
    ADD  r2, r3, r2           ; add. BiSS cycles
    LD BISS_CFG_STAT_BITS, r3 ; value -2 
    ADD  r2, r4, r2
    LD BISS_CFG_CRC_BITS , r4
    ADD  r2, r3, r2
    ADD  r2, r4, r2
    LDI $07, r3     ; compensation for st/status value (+3) and +4 additional bit for LAT/ACK/START/CDS 
    ADD  r2, r3, r2
    ADD  r2, r2, r2 ; clk edges are double bit length (as slopes are counted)
    INC  r2, r2     ; + 1 slope for risingEdge of STOP
    ST BISS_CFG_CLK_EDGES, r2

    ; calc start timeout value
    LD BISS_CFG_PERIOD_HALF, r2
    LDI $00, r3
    ADD  r2, r2, r2
    INC  r2, r2
    INC  r2, r2 ; this could lead to overflow if (half_period = 127)
    CINC r3, r3
    ; Mult (signed): 16x16 bits = 32 bits
    ; (half_period*2+2) * BiSS-StartDelay [BiSS cycles]
    ST ACC_MULT_IN_A_L, r2
    ST ACC_MULT_IN_A_H, r3
    LD BISS_CFG_STARTDELAY, r2
    LDI $00, r3
    ST ACC_MULT_IN_B_L, r2
    ST ACC_MULT_IN_B_H, r3
    LD ACC_MULT_RESULT_LL, r2
    LD ACC_MULT_RESULT_LH, r3
    ST BISS_LINE_PROC_TIME_L, r2
    ST BISS_LINE_PROC_TIME_H, r3
    
    LD BISS_CFG_PINS_MISC, r5
    LDI $00, r7
    CLR   3, r5, r5             ; no short datagram!
    ST BISS_CFG_PINS_MISC, r5

    ; clr exit byte
    ST BISS_REGULAR_EXIT, r7 
    ; start timer
    LDI $2, r0
    STS r0, SYSTEM_TIMER, SYSTIM_CTRL ; CTRL(5): 0=counterEnable(0:reset;1=enable), 1=timerEnable(0:reset;1=enable), 2=timerPrescalerEnable

    ; CDM out / CDS in
    ;executed at BISS_CDM_STORE: ST BISS_CDM_IDX  , r1 ; countdown cdm bit no. 
    LD REPLY1_DATA_HH, r5
    LD REPLY1_DATA_HL, r4
    JFA BISS_CDM_STORE    ; r7 must be 0 to not end it immediately
    LD REPLY1_DATA_LH, r3
    LD REPLY1_DATA_LL, r2

;*****************************************************************************************************************
BISS_DATAGRAM:
    LD $55, r0
    ST REPLY0_DATA_HH, r0 ; active datagram
    
    WAIT1SF NO_WAIT, WAIT_STOP_TIMER ; stop timer
	LD BISS_CFG_PINS_MISC, r4 ; [3]=shortDatagram
    ; initialize crc block STS rx, 2, 0...2
    LDI $0, r0
	; reset CRC block by writing into CRC_CTRL_W, [0]=1: inverse CRC polynomial
    STS r0, SYSTEM_CRC, SYSCRC_CTRL ; config option reverse not practicable implemented => ignore
    TEST1 3, r4
    JC SHORT_DATAGRAM

	; initialize CRC start with start value, round robin
    LD BISS_CFG_CRC_START_LL, r1
    LD BISS_CFG_CRC_START_LH, r2
    LD BISS_CFG_CRC_START_HL, r3
	STS r1, SYSTEM_CRC, SYSCRC_START ; LSB
	STS r2, SYSTEM_CRC, SYSCRC_START ; 
	STS r3, SYSTEM_CRC, SYSCRC_START ; 
	STS r0, SYSTEM_CRC, SYSCRC_START ; MSB
	; initialize CRC polynomial, round robin, e.g. LDI %0100_0011 = CRC polynomial: x^6 + x^1 + x^0
    LD BISS_CFG_CRC_POLY_LL, r1
    LD BISS_CFG_CRC_POLY_LH, r2
    LD BISS_CFG_CRC_POLY_HL, r3
    LD BISS_CFG_CRC_POLY_HH, r5
	STS r1, SYSTEM_CRC, SYSCRC_POLYNOM ; LSB
	STS r2, SYSTEM_CRC, SYSCRC_POLYNOM ; 
	STS r3, SYSTEM_CRC, SYSCRC_POLYNOM ; 
	STS r5, SYSTEM_CRC, SYSCRC_POLYNOM ; MSB
	
    LD BISS_CDM_CDS_HH   , r7 ; check CDM msb 
    LD BISS_CFG_CLK_EDGES, r1 ; how many clkEdges 
    TEST1 7, r7               ; if cdm bit =1
    CINC r1, r1               ; one slope more to get back to 0 for cdm=1

    LD BISS_CFG_PERIOD_HALF, r7 ; toggle rate for BiSS clk gen

    LDI $08, r6 ; prep for bit evaluation (refer to MT part)
    LDI $01, r5 ; prep: r5 ==0 => start status bit sampling, else go to st bit sampling
    
    DEC  r7, r4 ; prep timer value for waiting time after START bit recognition
    DEC  r4, r4 ; subtract 2 to compensate for internal delay 
    
    ; INACTIVE jump addr
    LDI $00, r3
    LDI BISS_CHK_INACTIVE, r2 ; timeout jump to BISS_CHK_INACTIVE
    STS r3, SYSTEM_CORE, SYS_CORE_TIMEOUT_ADDR_H
    STS r2, SYSTEM_CORE, SYS_CORE_TIMEOUT_ADDR_L
    
    ; init pins => and therefore start datagram
    LDI  $5, r0 
    ST DIRECT_OUT_SLCT, r0 ; set out[0] and out[1] as clkOut
    
; ***********************************************************************************************************
; ***********************************************************************************************************

BISS_DATAGRAM_IN0: 
    ; all sysReg are involved and already preapred for following commands
    ; r2 is used to store lineDelay/procTime
    ; r0, r1, r3 are used for inactive exception handling
    ; r5 to separate between stBits and statusBits handling
    ; r6 == 8 for following calcs
    ; r7 = BISS_CFG_PERIOD_HALF   for sysCounter => clkOutput
    ; r4 = BISS_CFG_PERIOD_HALF-2 to define sampling point (compensated for two internal calc cycles)
    STS r7, SYSTEM_TIMER, SYSTIM_COUNTER_LIMIT_WC      ; (incl.reset counter)
    STS r1, SYSTEM_TIMER, SYSTIM_COUNTER_PULS_LIMIT_WC ; (incl.reset pulse counter)
    LDI $1, r0
    STS r0, SYSTEM_TIMER, SYSTIM_CTRL ; CTRL(5): 0=counterEnable(0:reset;1=enable), 1=timerEnable(0:reset;1=enable), 2=timerPrescalerEnable
    STS r4, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC ; (incl.reset timer)
    
    LD  BISS_LINE_PROC_TIME_L, r1
    LD  BISS_LINE_PROC_TIME_H, r0 

; ***********************************************************************************************************
    ; LAT Bit
    WAIT1SF WAIT_OVERFLOW_COUNTER, WAIT_NO_ACTION ; wait for 1st rising edge of maClk  (LAT) 

    ; prepare sample point to middle of the next bit after reaching middle of START bit / 1 clock cycle 
    ; by calculating BISS_CFG_PERIOD = BISS_CFG_PERIOD_HALF*2 +1
    ADD r7, r7, r7
    INC r7, r7

    ; ******************************************************************************
    WAIT1SF WAIT_OVERFLOW_COUNTER, WAIT_NO_ACTION ; wait for 1st falling edge of maClk (LAT) 
   
    ; now in middle of LAT bit and it is safe to wait for timeout
    STS r1, SYSTEM_TIMER, SYSTIM_TIMEOUT_LIMIT_WC ; define 1st systemtimeout value 

; ***********************************************************************************************************
    ; HEADER: '0' (ACK)

BISS_IN0_WAIT4START0:
    SFSET WAIT0SF WAIT_IN0, SYSTEM_TIMER, SYSTIM_TIMEOUT_LIMIT_WC ; wait for falling edge of data signal '0' (incl. timeout reset)
    LDS SYSTEM_TIMER, SYSTIM_COUNTER_PULS_ACT_VALUE, r2 ; load pulseCounter value (should be 3 or 4 without lineDelay)
    ST BISS_LINEDELAY, r2
    SET 0, r3, r3 ; now waiting for SLO=1

; ***********************************************************************************************************
    ; START 
	; '1'
    ; (prep CDM bit that will be released after datagram is received, when MA-clk is expired and particular output is changed to core output)
    
    ; wait for rising  edge of start bit '1' and start timer (with half BISS period to get middle)
BISS_IN0_WAIT4START1:
    SFSET WAIT1SF WAIT_IN0, 3, WAIT_START_TIMER         ; wait for rising edge of data signal START bit (incl. timeout reset)
    LDS SYSTEM_TIMER, SYSTIM_COUNTER_PULS_ACT_VALUE, r2 ; load pulseCounter value (should be BISS_LINEDELAY +2 without procTime)
	
    ; wait until middle of start bit and then set timer to full BiSS clock period to sample bit
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION      
	STS r7, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WR_ONLY   ; (without timer reset)
    
    ST BISS_PROCTIME, r2 ;store pulsCounter for procTime
    LDI $00, r3
    STS  r3, SYSTEM_TIMER, SYSTIM_TIMEOUT_LIMIT_WC ; disable systemtimeout 
    
; ***********************************************************************************************************
    ; CDS
    ; middle of CDS - shift CDS into CDS value register (not relevant for datagram CRC, only calculated on uC level)
    LD BISS_CFG_MT_BITS, r7      ; multiTurn bit no.
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0
    ST BISS_CDS_IN, r0

; ***********************************************************************************************************
; encoder data: MT -> ST -> STATUS(nErr/nWarn/(LC)) -> CRC
; CDS already stored 
; r7 = BISS_CFG_MT_BITS; r6 = 8; 
BISS_IN0_MT_START:
    LDI BISS_MT_DATA_BYTE_HH, r1 ; load 1st mt byte addr
    DEC r7, r7
    JFC BISS_IN0_ST_START     ; no mt bits at all
    CLD BISS_CFG_ST_BITS, r7  ; load st bit count
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC

    COMP LT r7, r6 ; cnt < 8?
    JFC BISS_IN0_LAST_BYTE
    CDEC r7, r7
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC

BISS_IN0_BYTE1: ; 2 bits already sampled
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC
    SUB r7, r6, r7 ; 
    REP 5, 1 ; ---------------------------------------
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC
    ; ------------------------------------------------
    STR r1, r0

    COMP LT r7, r6 ; cnt < 8?
    JFC BISS_IN0_LAST_BYTE
    INC r1, r1
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC

BISS_IN0_BYTE2: ; 1 bit already sampled
    SUB r7, r6, r7 ; 
    REP 7, 1 ; ---------------------------------------
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC
    ; ------------------------------------------------
    STR r1, r0

    COMP LT r7, r6 ; cnt < 8?
    JFC BISS_IN0_LAST_BYTE
    INC r1, r1
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC

BISS_IN0_BYTE3: ; 1 bit already sampled
    SUB r7, r6, r7 ; 
    REP 7, 1 ; ---------------------------------------
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC
    ; ------------------------------------------------
    STR r1, r0
    INC r1, r1
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC
    JFA BISS_IN0_BIT_LOOP
    STR r1, r0 ; store always latest value (to not miss it, if this is last bit)
    DEC r7, r7

BISS_IN0_LAST_BYTE0:
    DEC r7, r7
BISS_IN0_LAST_BYTE:
    STR r1, r0 ; store always latest value (to not miss it, if this is last bit)
    DEC r7, r7
BISS_IN0_BIT_LOOP:
    JFC  BISS_IN0_ST_START
    CLD  BISS_CFG_ST_BITS, r7   ; load st bit count
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC
    
    JFA BISS_IN0_BIT_LOOP
    STR r1, r0 ; store always latest value (to not miss it, if this is last bit)
    DEC r7, r7
    
; ***********************************************************************************************************
; encoder data: ST -> STATUS(nErr/nWarn/(LC)) -> CRC
; CDS/MT already stored 
; r7 = BISS_CFG_ST_BITS -1! ; r6 = 8
BISS_IN0_ST_START: ; one bit already sampled (right before jumping to this point)
    DEC r5, r5                 ; r5 =0 => start status bit sampling, else do st bit sampling
    JC BISS_IN0_STAT_START
    
    COMP LT r7, r6 ; cnt < 8?
    JFC BISS_IN0_LAST_BYTE0
    LDI BISS_ST_DATA_BYTE_HH, r1 ; load 1st st byte addr
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC
    
    JA BISS_IN0_BYTE1
    
; ***********************************************************************************************************
; encoder data: STATUS(nErr/nWarn/(LC)) -> CRC
; CDS/MT/ST already stored 
; r7 = BISS_CFG_STAT_BITS -2! 
BISS_IN0_STAT_START: ; one status bits already sampled (min. 2 bits are used)
    LD  BISS_CFG_STAT_BITS, r7 ; status bit count, but already decreased by 2
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC ; 2nd status bit
    
BISS_IN0_STAT_LOOP:
    DEC r7, r7
    COMP LT r7, r6 ; as long as cnt <8 (triggers the cond. jump as long as r7 is betwenn 0...7, but not anymore if 255 reached, opposite of DEC-flag-trigger)
    JFC BISS_IN0_STAT_LOOP
    ST BISS_STAT_DATA_BYTE, r0 ; store always latest value (to not miss it, if this is last bit)
    CSHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0_CRC ; opt. status bit (todo?)
    
; ***********************************************************************************************************
; encoder data: CRC
; CDS/MT/ST/STATUS already stored 
; at least wait for one cycle -> part of CRC or stop bit (if not =0, than at least CRC-3!)
; r6 still =8
BISS_IN0_CRC_START:
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0 ; 1st crc bit or stop bit
    LD  BISS_CFG_CRC_BITS    , r7
    LDI BISS_CRC_DATA_BYTE_HL, r1 ; load 1st crc byte addr
    DEC r7, r7
    JC  BISS_DATAGRAM_EVAL ; 0 CRC-bits? than waited already for stop bit 

BISS_IN0_CRC_BIT_OR_BYTE:
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0 ; 2nd crc bit (if not =0, at least 3 are required)
    COMP LT r7, r6 ; cnt < 8?
    CDEC r7, r7    ; jump to bit loop, but requires two decrements before
    COMP LT r7, r6 ; cnt < 8?
    JFC BISS_IN0_CRC_LOOP
    CDEC r7, r7
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0 ; 3rd crc bit or stop bit?

BISS_IN0_CRC_BYTE1: ; 3 bits already sampled
    SUB r7, r6, r7 ; 
    REP 5, 1 ; ---------------------------------------
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0 
    ; ------------------------------------------------
    STR r1, r0

    COMP LT r7, r6 ; cnt < 8?
    JFC BISS_IN0_CRC_LOOP
    INC r1, r1
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0

BISS_IN0_CRC_BYTE2: ; 1 bit already sampled
    SUB r7, r6, r7 ; 
    REP 7, 1 ; ---------------------------------------
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0 
    ; ------------------------------------------------
    STR r1, r0
    INC r1, r1
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0

BISS_IN0_CRC_LOOP:
    DEC r7, r7
    COMP LT r7, r6 ; as long as cnt <8 (triggers the cond. jump as long as r7 is betwenn 0...7, but not anymore if 255 reached, opposite of DEC-flag-trigger)
    JFC BISS_IN0_CRC_LOOP
    STR r1, r0     ; store always latest value (to not miss it, if this is last bit)
    CSHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0 ; opt. crc bit

; ***********************************************************************************************************
; encoder data: STOP bit 
; CDS/MT/ST/STATUS/CRC already stored 
BISS_IN0_DATAGRAM_STOP:
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_IN0 ; stop bit
    ;JA BISS_DATAGRAM_EVAL

; ***********************************************************************************************************

BISS_DATAGRAM_EVAL:
    ST BISS_STOP_BIT, r0 ; last sampled bit is STOP, basically not important to store as it is immediately evaluated
    AND  r0, r0, r7       
    LDI $FF, r0
    STS  r0, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC ; max. Timer to estimate 1st eval phase duration (with timer reset)
    LDI $00, r0           ; fail byte now, clear
    ST BISS_EVAL_TIME, r0 ; reset eval time
    TEST1 0, r7           ; last sampled bit is STOP (lsb): STOP=1 => not correct (must be 0)
    CSET  2, r0, r0

; ***********************************************************************************************************
; following data is now available:
; BISS_CDS_IN
; BISS_MT_DATA_BYTE_HH...LL contain  mt value (byte _HH always used (if not mtCnt==0), increments depends on mt value bit count)
; BISS_ST_DATA_BYTE_HH...LL contain  st value (byte _HH always used, increments depends on st value bit count)
; BISS_STAT_DATA_BYTE       contains status data
; BISS_CRC_DATA_BYTE_HL..LL contain all possible CRC bytes CRC-bits[23:0] (byte _HL always used (if not crcCnt==0, increments depends on st value bit count)
; BISS_STOP_BIT             contains stop bit at [0]
    
BISS_EVAL_CRC:
    LD BISS_CFG_PINS_MISC, r6 ; [0]=CRC inverted? [1]=CRC reversed order?
    LD BISS_CFG_CRC_BITS , r7 ; no. of crc bits 0...24
    LD BISS_CRC_DATA_BYTE_HL, r4
    LD BISS_CRC_DATA_BYTE_LH, r3
    LD BISS_CRC_DATA_BYTE_LL, r2

    COMP EQ  r0, r7
    JC BISS_EVAL_STATUS ; no CRC bits
    TEST1 1, r6         ; reversed?
    JFC BISS_EVAL_CRC_REVERSE
    LDI $18, r5         ; how many bits to shift (subtracted from max. value =24)
    SUB  r5, r7, r5

BISS_EVAL_CRC_SHIFT_BYTEWISE:
    TEST1 4, r5     ; more than 15 bits to shift => only 1 byte relevant
    CAND r4, r4, r2
    TEST1 3, r5     ; or more than 7 bits to shift => only 2 bytes relevant (exclusive to TEST1 before!)
    CAND r3, r3, r2
    CAND r4, r4, r3
    CLR   4, r5, r5
    CLR   3, r5, r5
    AND  r5, r5, r7 ; keep bit-shift value for final right-shift

    ; now shift the lower byte which is now always r2
    ; due to import process, there might be a gap between full occupied bytes and the last partly filled byte
    ; now shift all but the lowest byte(s) to the right (into lowest byte to clean the gap)
    ; therefore, 1st shift lowest byte to left to shift finally all bytes to the right!
BISS_EVAL_CRC_SHIFT_BITWISE:
    DEC r5, r5

BISS_EVAL_CRC_SHIFT_BIT_LOOP:
    JC BISS_EVAL_CRC_FINAL_SHIFT
    JFA BISS_EVAL_CRC_SHIFT_BIT_LOOP
    ROL 1, r2, r2
    DEC    r5, r5

BISS_EVAL_CRC_FINAL_SHIFT:
    DEC r7, r7
    JC BISS_INV_CRC
    ROL   7, r2, r2
    MOVB7 0, r3, r2 ; lsb of r3 transfer to msb of r2
    ROL   7, r3, r3
    JFA BISS_EVAL_CRC_FINAL_SHIFT
    MOVB7 0, r4, r3 ; lsb of r4 transfer to msb of r3
    ROL   7, r4, r4

; reverse all bytes + reverse order
BISS_EVAL_CRC_REVERSE:
    REV r2, r1     ; tmp
    REV r3, r3
    REV r4, r2
    AND r1, r1, r4
    
    TEST1 4, r5     ; more than 15 bits to shift => only 1 byte relevant
    CCLR  4, r5, r5
    JC BISS_EVAL_CRC_REV_SHIFT_BYTE0
    
    TEST1 3, r5     ; or more than 7 bits to shift => only 2 bytes relevant (exclusive to TEST1 before!)
    CCLR  3, r5, r5
    JC BISS_EVAL_CRC_REV_SHIFT_BYTE1

    ; now shift the highest possible byte which is r2 resp. r3 resp. r4
    ; due to import process, there night be a gap between full occupied bytes and the last partly filled byte
    ; now shift highest byte to the right to clean the gap (right as the byte has been reversed already)
BISS_EVAL_CRC_REV_SHIFT_BYTE2:
    DEC    r5, r5
    JC BISS_INV_CRC
    JFA BISS_EVAL_CRC_REV_SHIFT_BYTE2
    ROL 7, r4, r4
    CLR 7, r4, r4

BISS_EVAL_CRC_REV_SHIFT_BYTE1:
    DEC    r5, r5
    JC BISS_INV_CRC
    JFA BISS_EVAL_CRC_REV_SHIFT_BYTE1
    ROL 7, r3, r3
    CLR 7, r3, r3

BISS_EVAL_CRC_REV_SHIFT_BYTE0:
    DEC    r5, r5
    JC BISS_INV_CRC
    JFA BISS_EVAL_CRC_REV_SHIFT_BYTE0
    ROL 7, r2, r2
    CLR 7, r2, r2

BISS_INV_CRC: 
    TEST0 0, r6 ; non-inverted?
    JC BISS_CHK_CRC
    LDI $FF, r5
    XOR  r1, r5, r1
    XOR  r2, r5, r2
    XOR  r3, r5, r3
    
BISS_CHK_CRC: ; now check against received CRC data
    LD  BISS_CFG_CRC_MASK_HL, r7
    LDS SYSTEM_CRC, SYSCRC_RESULT2, r5
    AND r7, r4, r4
    AND r7, r5, r5
    COMP NE r5, r4 ; both are not equal? => fail
    CLDI $80, r0
    ST BISS_CRC_DATA_BYTE_HL, r5

    LD  BISS_CFG_CRC_MASK_LH, r7
    LDS SYSTEM_CRC, SYSCRC_RESULT1, r5
    AND r7, r3, r3
    AND r7, r5, r5
    COMP NE r5, r3 ; both are not equal? => fail
    CLDI $80, r0
    ST BISS_CRC_DATA_BYTE_LH, r5

    LD  BISS_CFG_CRC_MASK_LL, r7      
    LDS SYSTEM_CRC, SYSCRC_RESULT0, r5 ; this will clr crc result!
    AND r7, r2, r2
    AND r7, r5, r5
    COMP NE r5, r2 ; both are not equal? => fail
    CLDI $80, r0
    ST BISS_CRC_DATA_BYTE_LL, r5
    
    ST BISS_LAST_CRC_BYTE_HL, r4
    ST BISS_LAST_CRC_BYTE_LH, r3
    ST BISS_LAST_CRC_BYTE_LL, r2

BISS_EVAL_STATUS: 
    LD BISS_STAT_DATA_BYTE   , r7
    LD BISS_CFG_NWARN_MASK_LL, r3
    NOT r7, r7 ; nErr/nWarn are negated!
    AND r3, r7, r3
    LDI $0, r2
    COMP NE r2, r3 ; active warning!
    CSET 5, r0, r0
    LD BISS_CFG_NERR_MASK_LL, r3
    LDI $0, r5
    AND r3, r7, r3
    COMP NE r2, r3 ; active error!
    CSET 6, r0, r0

BISS_EVAL_LC_START:
    ; BISS_CFG_ERRORS
    ; [7]=activeCRCerr [6]=activeNErr [5]=activeNWarn [4]=activeLifeCounterErr
    ; [3]=activeTimeOutErr [2]=activeStopBitErr
    LD BISS_STAT_DATA_BYTE, r7
    LD BISS_CFG_ERRORS    , r6 
    LD BISS_CFG_LC_MASK_LL, r3
    TEST0 4, r6      ; ignore lifeCounter?
    JC BISS_EVAL
    COMP EQ r3, r5   ; no lc bits?
    JC BISS_EVAL
    AND r3, r7, r7
    
BISS_EVAL_LC_LOOP:
    TEST1 0, r3 ; 1 at lsb of mask => LC-bit[0] found
    JC  BISS_EVAL_LC
    JFA BISS_EVAL_LC_LOOP
    ROL 7, r3, r3 ; shift-r mask for 1bit
    ROL 7, r7, r7 ; shift-r LC for 1bit
    
BISS_EVAL_LC: 
    LD BISS_LC_BYTE_LL, r5
    ST BISS_LC_BYTE_LL, r7 ; store last LC value
    INC r5, r5     ; increment old LC value
    AND r3, r5, r5 ; mask all bits that are not part of LC bit width (r3=mask already at [x:0] located)
    COMP NE r5, r7 ; incremented lifeCounter does NOT equal new LC value 
    CSET 4, r0, r0 ; => LC fail

BISS_EVAL: 
    CALL BISS_EVAL_EVAL_TIME                     ; r7 and r6 are utilized!
    LDS SYSTEM_TIMER, SYSTIM_TIMER_ACT_VALUE, r7 ; how many clkCycles expired since STOP bit, part I
    LDI $FF, r6                                  ; max timerCnt

    LD BISS_CFG_MT_BITS    , r7
    LD BISS_MT_DATA_BYTE_HH, r5

BISS_EVAL_MT:
    LDI $20, r4                ; max. poss. mt bits
    SUB  r4, r7, r7            ; how many bits must be shifted
    LD BISS_MT_DATA_BYTE_HL, r4
    LD BISS_MT_DATA_BYTE_LH, r3
    LD BISS_MT_DATA_BYTE_LL, r2
    LDI $08, r1
    
BISS_EVAL_MT_BYTEWISE:
    COMP LT r7, r1 
    JC BISS_EVAL_MT_BITWISE
    AND r3, r3, r2
    AND r4, r4, r3
    AND r5, r5, r4
    JFA BISS_EVAL_MT_BYTEWISE
    LDI $0, r5
    SUB r7, r1, r7

; last byte is stored right-aligned => final bit shift must not shift last byte!
BISS_EVAL_MT_BITWISE:
    LDI $FF, r1 ; tmp mask for lowest byte
    LDI $00, r6 ; tmp storage for lowest byte
BISS_EVAL_MT_BIT_LOOP: 
    DEC  r7, r7
    JC BISS_REPLY_MT
    ROL   7, r1, r1
    CLR   7, r1, r1
    ROL   7, r6, r6
    MOVB7 0, r3, r6 ; lsb of r3 transfer to msb of r6
    ROL   7, r3, r3
    MOVB7 0, r4, r3 ; lsb of r4 transfer to msb of r3
    ROL   7, r4, r4
    MOVB7 0, r5, r4 ; lsb of r5 transfer to msb of r4
    JFA BISS_EVAL_MT_BIT_LOOP
    ROL   7, r5, r5
    CLR   7, r5, r5

BISS_REPLY_MT:
; RESPONSE_3[31:0] = crcErrDetect, nErr=0 detected, nWarn=0 detected, lcErr detected, mtData[27:0]
    AND r1, r2, r2
    OR  r6, r2, r2 ; lowest byte now complete
    
    LDI $0F, r7
    AND  r5, r7, r5 ; msByte
    LDI $F0, r7
    AND  r0, r7, r7 ; only upper 4 bits of errorByte to be forwarded
    OR   r5, r7, r5 ; merge err bits into HH byte
    TEST1 3, r0     ; additionally include timeOut fail at [3]
    CSET  4, r5, r5
    TEST1 2, r0     ; additionally include stopErr fail at [4]
    CSET  4, r5, r5
    ; forward always mt + err value to show always possible errors
    ST REPLY3_DATA_HH, r5
    ST REPLY3_DATA_HL, r4
    ST REPLY3_DATA_LH, r3
    ST REPLY3_DATA_LL, r2

;**********************************************************
BISS_EVAL_ST:
    LD BISS_CFG_ST_BITS    , r7 ; stored as value-1!
    LD BISS_ST_DATA_BYTE_HH, r5
    LD BISS_ST_DATA_BYTE_HL, r4
    LD BISS_ST_DATA_BYTE_LH, r3
    TEST1  4, r7
    CTEST1 3, r7 
    JFC BISS_EVAL_ST_SHIFT_LL ; more than 24 bits
    LDI $07, r1
    LD  BISS_ST_DATA_BYTE_LL, r2

    TEST1 4, r7
    JFC BISS_EVAL_ST_SHIFT_LH ; more than 16 bits
    CLR   4, r7, r7
    
    TEST1 3, r7
    JFC BISS_EVAL_ST_SHIFT_HL ; more than 8 bits
    CLR   3, r7, r7
    SUB  r1, r7, r7 ; shift remaining bits left

BISS_EVAL_ST_SHIFT_HH:
    DEC r7, r7
    
BISS_EVAL_ST_SHIFT_HH_LOOP:
    JC BISS_EVAL_ST_GRAY
    JFA BISS_EVAL_ST_SHIFT_HH_LOOP
    ROL  1, r5, r5
    DEC r7, r7

BISS_EVAL_ST_SHIFT_HL:
    DEC r7, r7
    
BISS_EVAL_ST_SHIFT_HL_LOOP:
    JC BISS_EVAL_ST_GRAY
    JFA BISS_EVAL_ST_SHIFT_HL_LOOP
    ROL  1, r4, r4
    DEC r7, r7

BISS_EVAL_ST_SHIFT_LH:
    SUB r1, r7, r7 ; shift remaining bits left
    DEC r7, r7
    
BISS_EVAL_ST_SHIFT_LH_LOOP:
    JC BISS_EVAL_ST_GRAY
    JFA BISS_EVAL_ST_SHIFT_LH_LOOP
    ROL  1, r3, r3
    DEC r7, r7

BISS_EVAL_ST_SHIFT_LL:
    CLR  4, r7, r7
    CLR  3, r7, r7
    SUB r1, r7, r7 ; shift remaining bits left
    DEC r7, r7
    
BISS_EVAL_ST_SHIFT_LL_LOOP:
    JC BISS_EVAL_ST_GRAY
    JFA BISS_EVAL_ST_SHIFT_LL_LOOP
    ROL  1, r2, r2
    DEC r7, r7

; now the st bits are shifted in order to the left
BISS_EVAL_ST_GRAY:
    CALL BISS_EVAL_EVAL_TIME                     ; r7 and r6 are utilized!
    LDS SYSTEM_TIMER, SYSTIM_TIMER_ACT_VALUE, r7 ; how many clkCycles expired since STOP bit, part II
    LDI $FF, r6                                  ; max timerCnt

    LD BISS_CFG_PINS_MISC, r6 ; [6]: mt graycoded? (not implemented!), [5]: st graycoded?
    LDI $00, r7
    TEST0 5, r6
    JC BISS_EVAL_ST_SHIFT     ; no gray code?
    
    ; msb is kept, every following bit is xored with the result bit
    REP 8, 2 ; ----- 
    XOR r5, r7, r5
    ROL  7, r5, r7
    ; --------------
    LDI $00, r7
    TEST1 0, r5
    LDI $80, r7
    REP 8, 2 ; ----- 
    XOR r4, r7, r5
    ROL  7, r4, r7
    ; --------------
    LDI $00, r7
    TEST1 0, r4
    LDI $80, r7
    REP 8, 2 ; ----- 
    XOR r3, r7, r5
    ROL  7, r3, r7
    ; --------------
    LDI $00, r7
    TEST1 0, r3
    LDI $80, r7
    REP 8, 2 ; ----- 
    XOR r2, r7, r5
    ROL  7, r2, r7
    ; --------------
    ; now gray code correctly evaluated

BISS_EVAL_ST_SHIFT:
    LD BISS_CFG_ST_BITS, r7
    LDI $20, r6
    INC  r7, r7            ; stored as value-1! => +1
    SUB  r6, r7, r7        ; how many bits must be shifted to get it correctly left-aligned
    
    LDI $08, r6
BISS_EVAL_ST_SHIFT_BYTEWISE:
    COMP LT r7, r6
    JC BISS_EVAL_ST_SHIFT_BITWISE
    AND r3, r3, r2
    AND r4, r4, r3
    AND r5, r5, r4
    JFA BISS_EVAL_ST_SHIFT_BYTEWISE
    LDI $0, r5
    SUB r7, r6, r7
    
BISS_EVAL_ST_SHIFT_BITWISE:
    DEC r7, r7
    JC BISS_CHK_ERRORS
    ROL   7, r2, r2 ; shift >> 1
    MOVB7 0, r3, r2 ; lsb of r3 transfer to msb of r2
    ROL   7, r3, r3 ; shift >> 1
    MOVB7 0, r4, r3 ; lsb of r4 transfer to msb of r3
    ROL   7, r4, r4 ; shift >> 1
    MOVB7 0, r5, r4 ; lsb of r5 transfer to msb of r4
    JFA BISS_EVAL_ST_SHIFT_BITWISE
    ROL   7, r5, r5 ; shift >> 1
    CLR   7, r5, r5 ; clr msb
    
BISS_CHK_ERRORS:
    CALL BISS_EVAL_EVAL_TIME                     ; r7 and r6 are utilized!
    LDS SYSTEM_TIMER, SYSTIM_TIMER_ACT_VALUE, r7 ; how many clkCycles expired since STOP bit, part III
    LDI $FF, r6                                  ; max timerCnt
    ; BISS_CFG_ERRORS:
    ; [7]=activeCRCerr [6]=activeNErr [5]=activeNWarn [4]=activeLifeCounterErr
    ; [3]=activeTimeOutErr [2]=activeStopBitErr
    LD BISS_ERR_BYTE_LL, r7 ; [7]=crcErr [6]=nErr=0 [5]=nWarn=0 [4]=lcErr [3]=timeOutErr [2]=stopBitErr [1]=abortOnTooManyErr [0]=abortOnInactiveClient
    LD BISS_CFG_ERRORS , r6 
    OR  r0, r7, r7
    ST BISS_ERR_BYTE_LL, r7 ; already stored errors will be kept

    LDI $00, r1
    AND  r0, r6, r0         ; check if any activated error was detected
    COMP EQ  r1, r0
    JC BISS_STREAM_OUT      ; no active fail => st/cds processing
    
    LD BISS_ERR_CNT        , r0
    LD BISS_CFG_MAX_ERR_CNT, r6
    INC     r0, r0
    ST BISS_ERR_CNT, r0 ; inc err count 
    COMP LE r6, r0 
    JC BISS_FAIL_ERR_CNT; too many fails => abort (r7 contains BISS_ERR_BYTE_LL!)
    JA BISS_CHK_CMD     ; else ignore st processing, but cdm/cds must be shifted and cmd checked for regular exit

;**********************************************************

BISS_STREAM_OUT: ; st value stored in r5...r2
    LD BISS_CFG_PINS_MISC, r0
    LD BISS_CFG_INV_HH   , r1
    TEST0 4, r0              ; no inversion of target value?
    JC BISS_WRITE_TARGET

BISS_INV_TARGET:
    LD BISS_CFG_INV_HL, r0
    SUB  r1, r5, r5       ; if underflow => no issue here
    LD BISS_CFG_INV_LH, r1
    SUB  r0, r4, r4 
    CDEC r5, r5           ; if underflow => decrement higher byte
    LD BISS_CFG_INV_LL, r0
    SUB  r1, r3, r3 
    CDEC r4, r4           ; if underflow => decrement higher byte
    CDEC r5, r5           ; if underflow => decrement higher byte
    SUB  r0, r2, r2 
    CDEC r3, r3           ; if underflow => decrement higher byte
    CDEC r4, r4           ; if underflow => decrement higher byte
    CDEC r5, r5           ; if underflow => decrement higher byte

;**********************************************************

 ; store st data to target register
BISS_WRITE_TARGET:
    CALL REGMAP_WRITE 
    LD BISS_TARGET_ADDR_H, r1
    LD BISS_TARGET_ADDR_L, r0

;**********************************************************

BISS_CHK_CMD: 
    CALL REGMAP_READ      ; read out cmd
    LDI  IOC_COMMAND_L, r0
    LDI  IOC_COMMAND_H, r1
    ; COMMAND = 0x0000xxxx (immediate stop)
    ; COMMAND = 0x0058xxxx (eXit, wait for all CDM bits to be processed)
    LD BISS_REGULAR_EXIT, r7  ; [0]= immediateStop, [1]=eXit (wait for CDM bit count)
    LDI $00, r0
    COMP NE r5, r0 
    JC BISS_SHIFT_CDM ; no stop with this command
    LDI $58, r2
    COMP NE r4, r2 
    CSET 0, r7, r7 ; immediate stop?
    SET  1, r7, r7
    ST BISS_REGULAR_EXIT, r7

;**********************************************************
    
BISS_SHIFT_CDM: ; msb already sent, but datagram not shifted yet (incl. CDS not inserted at lsb)
    LD BISS_CDM_CDS_HH, r5
    LD BISS_CDM_CDS_HL, r4
    LD BISS_CDM_CDS_LH, r3
    LD BISS_CDM_CDS_LL, r2

    ROL   1, r5, r5
    MOVB0 7, r4, r5 ; move msb of r4 to lsb of r5
    ROL   1, r4, r4
    MOVB0 7, r3, r4 ; move msb of r3 to lsb of r4
    ROL   1, r3, r3
    MOVB0 7, r2, r3 ; move msb of r2 to lsb of r3 
    ROL   1, r2, r2 
    CLR   0, r2, r2 ; clr lsb

    LD BISS_CDS_IN , r6
    LD BISS_CDM_IDX, r1
    TEST1 0, r6     ; CDS=1?
    CSET  0, r2, r2
    
    DEC r1, r1       
    JC BISS_NEXT_CDM ; cdm bit no. expired?
    JA BISS_CDM_STORE

BISS_NEXT_CDM:
    ST REPLY2_DATA_HH, r5
    ST REPLY2_DATA_HL, r4
    ST REPLY2_DATA_LH, r3
    ST REPLY2_DATA_LL, r2

    LD REPLY1_DATA_HH, r5
    LD REPLY1_DATA_HL, r4
    LD REPLY1_DATA_LH, r3
    LD REPLY1_DATA_LL, r2
    ; LD BISS_REGULAR_EXIT, r7  ; [0]= immediateSToP, [1]=eXit (wait for CDM bit count)
    ; r7 still contains BISS_REGULAR_EXIT value
    ; r0 still =0
    COMP NE r0, r7 ; exit
    JC BISS_END    ; finish stream at end of cdm bit stream

    LD BISS_TARGET_ADDR_L, r1
    LD BISS_TARGET_ADDR_H, r6
    COMP  EQ r0, r1
    CCOMP EQ r0, r6
    JC BISS_END ; endless stream or just one conf datagram => if not cyclic (addr=0x000) stop after CDM bits are forwarded
    
    LD REPLY0_VALID_HH  , r0
    LD BISS_CFG_CDM_BITS, r1
    ST REPLY0_DATA_HH   , r0

BISS_CDM_STORE:
    ST BISS_CDM_CDS_HH, r5
    ST BISS_CDM_CDS_HL, r4
    ST BISS_CDM_CDS_LH, r3
    ST BISS_CDM_CDS_LL, r2
    ST BISS_CDM_IDX   , r1

    ; LD BISS_REGULAR_EXIT, r7  ; [0]= immediateStop, [1]=eXit (wait for CDM bit count)
    ; r7 still contains BISS_REGULAR_EXIT value
    LD BISS_CFG_PINS_MISC, r4 ; [3]=shortDatagram
    TEST1 0, r7 
    JC BISS_END        ; exit? => finish stream immediately
    TEST1 3, r4
    JC BISS_WAIT_START ; short datagram? => timeout already calcualted and executed

;*************************************************************************************** 

BISS_EVAL_DONE:
    CALL BISS_EVAL_EVAL_TIME                     ; r7 and r6 are utilized!
    LDS SYSTEM_TIMER, SYSTIM_TIMER_ACT_VALUE, r7 ; how many clkCycles expired since STOP bit, part IV
    LDI $FF, r6                                  ; max timerCnt
    
    LD BISS_EVAL_TIME  , r7 ; how many clkCycles (*4) expired since start of eval phase
    LD BISS_CFG_TIMEOUT, r5 ; no. of clk cycles for BiSS timeout (0= doNotCare, else max. timeOut [s] = BISS_CFG_TIMEOUT*1024/60MHz to check timeOut value)
    
    SUB r6, r7, r6 ; how many clkCycles*4 are left until first BISS_CFG_TIMEOUT count expires
    DEC r5, r5     ; if BISS_CFG_TIMEOUT==0, we will wait very long if SLO remains =0!
    LDI $02, r7

;**********************************************************

BISS_TIMEOUT_CHK_LOOP:
    SFTEST1 SYSTEM_CORE, FLAG_IN0 
    JC BISS_TIMEOUT_DONE          ; SLO=1 => timeOut expired
    SUB r6, r7, r6                ; subtract 2 as we have 8 clkCycles for this loop
    JC BISS_TIMEOUT_COUNTDOWN
    NOP                           ; to get 8 cycles in this loop
    JA BISS_TIMEOUT_CHK_LOOP

BISS_TIMEOUT_COUNTDOWN:
    DEC r5, r5
    JC BISS_TIMEOUT_EXPIRED
    LDI $FF, r6                   ; next round with 1024 clkCycles for checking
    JA BISS_TIMEOUT_CHK_LOOP

BISS_TIMEOUT_DONE:
    ; set maClk=1
    LDI $0, r4 
    ST DIRECT_OUT_SLCT, r4 ; set out[0] and out[1] as output, both are already 1

;*************************************************************************************** 

BISS_WAIT_START:
    LD BISS_CFG_INACTIVE, r1 ; requested wait time between datagrams
    NOP
    DEC r1, r1               ; must be at least 1, else immediate restart
    JC BISS_DATAGRAM
    STS r1, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC ; (with timer reset)

BISS_WAIT_LOOP:
    DEC r1, r1
    JC BISS_DATAGRAM
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION ; wait for timerOverflow
    JA BISS_WAIT_LOOP

;*************************************************************************************** 

BISS_EVAL_EVAL_TIME: ; utilizes r6 and r7!
    STS  r6, SYSTEM_TIMER, SYSTIM_TIMER_LIMIT_WC ; restart timer
    LD BISS_EVAL_TIME, r6
    ROL  6, r7, r7 ; >> 2
    CLR  7, r7, r7
    CLR  6, r7, r7
    RSUB
    ADD r6, r7, r6
    ST BISS_EVAL_TIME, r6

;*************************************************************************************** 

BISS_TIMEOUT_EXPIRED: ; 
    LD BISS_ERR_BYTE_LL, r7
    NOP
    SET 3, r7, r7           ; [3]=timeOutErr
    JA BISS_FAIL_ABORT_STORE

BISS_FAIL_ERR_CNT: ; r7 still contains BISS_ERR_BYTE_LL from
    ; [7]=crcErr [6]=nErr=0 [5]=nWarn=0 [4]=lcErr [3]=timeOutErr [2]=stopBitErr [1]=abortOnTooManyErr [0]=abortOnInactiveClient
    SET 1, r7, r7           ; [1]=abortOnTooManyErr 
BISS_FAIL_ABORT_STORE:
    ST BISS_ERR_BYTE_LL, r7

BISS_FAIL_ABORT:
    LDI $46, r0
    ST REPLY1_DATA_HH, r0 ; F
    LDI $41, r0
    ST REPLY1_DATA_HL, r0 ; A
    LDI $49, r0
    ST REPLY1_DATA_LH, r0 ; I
    LDI $4C, r0
    ST REPLY1_DATA_LL, r0 ; L

BISS_END:
    LDI $00, r0
    STS  r0, SYSTEM_TIMER, SYSTIM_CTRL ; stop sys_counter

;*************************************************************************************** 

REGULAR_END:    ; if received regularly, no additional reply1 has to be set
    LDI $00, r7 ; regular exit to NB_WAIT_CMD

COPY_CMD_REPLY0:
    ; copy CMD to REPLY0 
    CALL REGMAP_READ ; read out cmd
    LDI  IOC_COMMAND_L, r0
    LDI  IOC_COMMAND_H, r1
    ; copy cmd to reply0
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


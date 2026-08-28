;*******************************************************************************
;* Copyright © 2026 Analog Devices, Inc.
;*******************************************************************************

; TMC6460 IO controller, stepDir input support, incl. step freq calculation

    RAM_VERSION_HH = $46 ; F
    RAM_VERSION_HL = $52 ; R
    RAM_VERSION_LH = $51 ; Q
    RAM_VERSION_LL = $01 ; v1.0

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

	; direct in/out access addr
    DIRECT_POL_SLCT = $20
	DIRECT_OUT_SLCT = $21
	DIRECT_IN2_SLCT = $22
	DIRECT_IN3_SLCT = $23

    ; Register interface access thing
    RI_DATA_LL = $50
    RI_DATA_LH = $51
    RI_DATA_HL = $52
    RI_DATA_HH = $53
    RI_ADDR_L = $54
    RI_ADDR_H = $55 ; bit 7 is write_not_read, writing this register triggers regmap access
    RI_STATUS = $56
    RI_ADC_READ_OUT = $FF
    
    ; regmap status bits
    RI_STATUS_REQ = $0
    RI_STATUS_WR  = $1
    RI_STATUS_RD  = $2
    RI_STATUS_REQ_FINISHED = $3 ; request completely done, data available
    RI_STATUS_REQ_COMPLETE = $4
    RI_STATUS_REQ_ACK      = $5

    ; IOcontroller Accelerator
    ; Divider
    ACC_DIV_NUMER_LL = $80 ; access to this addr will start division
    ACC_DIV_NUMER_LH = $81
    ACC_DIV_NUMER_HL = $82
    ACC_DIV_NUMER_HH = $83
    ; Divisor
    ACC_DIV_DENOM_L = $84
    ACC_DIV_DENOM_H = $85
    ; Quotient
    ACC_DIV_QUOT_LL = $86
    ACC_DIV_QUOT_LH = $87
    ACC_DIV_QUOT_HL = $88
    ACC_DIV_QUOT_HH = $89
    ; Remainder
    ACC_DIV_REM_LL = $8A
    ACC_DIV_REM_LH = $8B
    ACC_DIV_REM_HL = $8C
    ACC_DIV_REM_HH = $8D
    ; Mult: 16x16 bits = 32 bits
    ACC_MULT_IN_A_L = $8E
    ACC_MULT_IN_A_H = $8F
    ACC_MULT_IN_B_L = $90
    ACC_MULT_IN_B_H = $91
    ACC_MULT_RESULT_LL = $92
    ACC_MULT_RESULT_LH = $93
    ACC_MULT_RESULT_HL = $94
    ACC_MULT_RESULT_HH = $95
    ; Filter input
    ACC_TO_FILT_LL = $96 ; access to this addr will start filter process
    ACC_TO_FILT_LH = $97
    ACC_TO_FILT_HL = $98
    ACC_TO_FILT_HH = $99
    ; Filter coeffs 
    ACC_FILT_B0_LL = $9A
    ACC_FILT_B0_LH = $9B
    ACC_FILT_B0_HL = $9C
    ACC_FILT_B1_LL = $9D
    ACC_FILT_B1_LH = $9E
    ACC_FILT_B1_HL = $9F
    ACC_FILT_B2_LL = $A0
    ACC_FILT_B2_LH = $A1
    ACC_FILT_B2_HL = $A2
    ACC_FILT_A1_LL = $A3
    ACC_FILT_A1_LH = $A4
    ACC_FILT_A1_HL = $A5
    ACC_FILT_A2_LL = $A6
    ACC_FILT_A2_LH = $A7
    ACC_FILT_A2_HL = $A8
    ; Filter out
    ACC_FROM_FILT_LL = $A9
    ACC_FROM_FILT_LH = $AA
    ACC_FROM_FILT_HL = $AB
    ACC_FROM_FILT_HH = $AC
    ; rd only: [0]: div_status, [1]: filt_status
    ACC_STATUS = $AD

    ; cmd addr
    IOC_COMMAND_H = $03
    IOC_COMMAND_L = $81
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

    ; AIN value addr
    AINU_AINV_RAW_VAL_ADDR_L = $85
    AINU_AINV_RAW_VAL_ADDR_H = $00
    AIN_AINW_RAW_VAL_ADDR_L  = $86
    AIN_AINW_RAW_VAL_ADDR_H  = $00
    
    ; dataMem
    SD_SETUP      = $C0
    AIN_SETUP     = $C1
    SD_DIR_VAL    = $C2
    SD_ADDR_L     = $C3
    SD_ADDR_H_RD  = $C4
    SD_ADDR_H_WR  = $C5
    SD_SHIFT_MASK = $C6
    SD_FRQ_ADDR_L     = $C7
    SD_FRQ_ADDR_H_RD  = $C8
    SD_FRQ_ADDR_H_WR  = $C9
    SD_FRQ_DIV_L      = $CA
    SD_FRQ_DIV_H      = $CB
    SD_FRQ_MULT_POS_L = $CC
    SD_FRQ_MULT_POS_H = $CD
    SD_FRQ_MULT_NEG_L = $CE
    SD_FRQ_MULT_NEG_H = $CF
    
    SD_VALUE_LL  = $D0
    SD_VALUE_LH  = $D1
    SD_VALUE_HL  = $D2
    SD_VALUE_HH  = $D3
    SD_AKKU_LL   = $D4
    SD_AKKU_LH   = $D5
    SD_AKKU_HL   = $D6
    SD_PERIOD_LL = $D7
    SD_PERIOD_LH = $D8
    SD_PERIOD_HL = $D9

    DATA_ACC_FILT_B0_LL   = $E0
    DATA_ACC_FILT_B0_LH   = $E1
    DATA_ACC_FILT_B0_HL   = $E2
    DATA_ACC_FILT_B1_LL   = $E3
    DATA_ACC_FILT_B1_LH   = $E4
    DATA_ACC_FILT_B1_HL   = $E5
    DATA_ACC_FILT_B2_LL   = $E6
    DATA_ACC_FILT_B2_LH   = $E7
    DATA_ACC_FILT_B2_HL   = $E8
    DATA_ACC_FILT_A1_LL   = $E9
    DATA_ACC_FILT_A1_LH   = $EA
    DATA_ACC_FILT_A1_HL   = $EB
    DATA_ACC_FILT_A2_LL   = $EC
    DATA_ACC_FILT_A2_LH   = $ED
    DATA_ACC_FILT_A2_HL   = $EE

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
    ST REPLY0_DATA_LL, r2
    ST REPLY0_DATA_LH, r3
    ST REPLY0_DATA_HL, r4
    LDI $FC, r0 
    AND  r5, r0, r7
    LDI $18, r0 
    COMP EQ  r0, r7
    JC SD_READOUT        ; if [31:26] == x6
    LDI $1C, r0 
    COMP EQ  r0, r7
    JC SD_PRELOAD        ; if [31:26] == x7
    LDI $10, r0 
    COMP EQ  r0, r7
    JC SD_START          ; if [31:26] == x4
    LDI $24, r0 
    COMP EQ  r0, r7
    JC BIQUAD_FILT_SETUP ; if [31:26] == x9
    LDI $28, r0 
    COMP EQ  r0, r7
    JC BIQUAD_PRESET_ONLY; if [31:26] == xA
    ST REPLY0_DATA_HH, r5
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

; IO setup: 
;       define pwm_in at in[2] or in[0/1]
;       define dir_in at in[3] or in[0/1]
; setup
; cmd       = [31:28]: 0x1                                     (r5 at SD_PRELOAD/SD_READOUT)
;                [27]: '1                                      (r5 at SD_PRELOAD/SD_READOUT)
;                [26]: '1-write, '0-read                       (r5 at SD_PRELOAD/SD_READOUT)
;             [25:24]: SD_VAL_OUT_ADDR                         (r5 at SD_PRELOAD/SD_READOUT)
;             [23:16]: SD_VAL_OUT_ADDR                         (r4 at SD_PRELOAD/SD_READOUT)
; ******************
; replies:
; response1        = target register preload (or readOut)
; response2[23: 0] = AkkuPreLoad             (or readOut)
; ******************
SD_READOUT:
    LD SD_VALUE_LL, r0
    LD SD_VALUE_LH, r1
    LD SD_VALUE_HL, r2
    LD SD_VALUE_HH, r3
    ST REPLY1_DATA_LL, r0
    ST REPLY1_DATA_LH, r1
    ST REPLY1_DATA_HL, r2
    ST REPLY1_DATA_HH, r3
    LD SD_AKKU_LL, r0
    LD SD_AKKU_LH, r1
    LD SD_AKKU_HL, r2
    LDI $00, r3
    ST REPLY2_DATA_LL, r0
    ST REPLY2_DATA_LH, r1
    ST REPLY2_DATA_HL, r2
    ST REPLY2_DATA_HH, r3
    JA REGULAR_END

SD_PRELOAD:
    LDI $03, r0
    AND  r5, r0, r5
    LDI $00, r0
    COMP  EQ r0, r5
    CCOMP EQ r0, r4 ; ADDR==0? no preload
    JC SD_PRELOAD_AKKU

SD_PRELOAD_TARGET:
    ST RI_ADDR_L, r4  
    ST RI_ADDR_H, r5 ; trigger read 

    LD REPLY1_DATA_LL, r0
    LD REPLY1_DATA_LH, r1
    LD REPLY1_DATA_HL, r2
    LD REPLY1_DATA_HH, r6
    ST SD_VALUE_LL, r0
    ST SD_VALUE_LH, r1
    ST SD_VALUE_HL, r2
    ST SD_VALUE_HH, r6

    ST RI_DATA_LL, r0
    ST RI_DATA_LH, r1
    ST RI_DATA_HL, r2
    ST RI_DATA_HH, r6
    SET     7, r5, r5 ; msb=1 for write
    ST RI_ADDR_H , r5 ; trigger write (low addr already assigned)

SD_PRELOAD_AKKU:
    LD REPLY2_DATA_LL, r2
    LD REPLY2_DATA_LH, r3
    LD REPLY2_DATA_HL, r4
    ST SD_AKKU_LL, r2
    ST SD_AKKU_LH, r3
    ST SD_AKKU_HL, r4
    JA REGULAR_END
    

; ******************
; cmd       = [31:28]: 0x1                                      (r5 at SD_START)
;             [25:24]: SD_VAL_OUT_ADDR                          (r5 at SD_START)
;             [23:16]: SD_VAL_OUT_ADDR                          (r4 at SD_START)
;             [13: 8]: FRQ_ADDR                                 (r3 at SD_START)
;             [ 7: 4]: FRQ_ADDR                                 (r2 at SD_START)
;             [ 3: 2]: enable Dir  In (0->3): off/in0/in1/dirIn (r2 at SD_START)
;             [ 1: 0]: enable Step In (0->3): off/in0/in1/dirIn (r2 at SD_START)
; response1        = Gear1, always used
; response3[15: 0] = Upper Div bytes
; response3[31:16] = Final Mult bytes (s8.8): final adaption of freq possible, sign also altered by dir!
; ******************
; replies:
; response0 = cmd
; ******************
SD_START:
    ; assign target addr
    ST SD_ADDR_L, r4
    LDI $3, r4
    AND r5, r4, r7
    ST  SD_ADDR_H_RD, r7
    SET 7, r7, r7
    ST  SD_ADDR_H_WR, r7

    LDI $55, r4
    ST REPLY0_DATA_HH, r4 ; show activity

;SD_START_SHIFT_MASK: ; output shift mask
;    ROL  4, r3, r3
;    LDI $F, r4
;    AND r3, r4, r3
;    ST SD_SHIFT_MASK, r3
    
SD_START_SETUP:    
    ; SD_SETUP: 
    ; [0]: stp=in0
    ; [1]: stp=in1, else stp=dirIn (not available here)
    ; [2]: dir=in0
    ; [3]: dir=in1
    ; [4]: dir=dirIn, else noDir
    LDI $0, r7 
    ; stp=in0
    TEST1  0, r2
    CTEST0 1, r2
    CSET   0, r7, r7
    JC SD_START_SETUP_DIR_SELECT
    ; stp=in1
    TEST1  1, r2
    CTEST0 0, r2
    CSET   1, r7, r7
    JC SD_START_SETUP_DIR_SELECT

    JA REGULAR_END ; invalid stp Setup => end

SD_START_SETUP_DIR_SELECT:
    LDI $0, r0
    ; dir=dirIn
    TEST1  2, r2
    CTEST1 3, r2
    CSET   4, r7, r7
    JFC SD_CONFIG_FREQ
    CLDI $02, r0
    ST DIRECT_IN2_SLCT, r0 ; direct2 = dir_in or none
    ; dir=in0
    TEST1  2, r2
    CSET   2, r7, r7
    ; dir=in1
    TEST1  3, r2
    CSET   3, r7, r7

SD_CONFIG_FREQ:
    ST SD_SETUP, r7
    LDI $30, r0
    AND  r3, r0, r0
    ROL   4, r0, r0
    ST SD_FRQ_ADDR_H_RD, r0
    SET   7, r0, r0
    ST SD_FRQ_ADDR_H_WR, r0
    LDI $0F, r0
    AND  r3, r0, r3
    LDI $F0, r0
    AND  r2, r0, r2
    OR   r2, r3, r2
    ROL   4, r2, r2
    ST SD_FRQ_ADDR_L, r2

    LD REPLY3_DATA_LL, r2
    LD REPLY3_DATA_LH, r3
    LD REPLY3_DATA_HL, r4
    LD REPLY3_DATA_HH, r5
    ST SD_FRQ_DIV_L  , r2
    ST SD_FRQ_DIV_H  , r3
    ST SD_FRQ_MULT_POS_L, r4
    ST SD_FRQ_MULT_POS_H, r5
    ; negate
    NOT  r5, r5
    NOT  r4, r4
    INC  r4, r4
    CINC r5, r5
    ST SD_FRQ_MULT_NEG_L, r4
    ST SD_FRQ_MULT_NEG_H, r5
    ; prep division
    LDI $00, r6
    ST ACC_DIV_NUMER_LH, r6
    ST ACC_DIV_NUMER_HL, r2
    ST ACC_DIV_NUMER_HH, r3

SD_START_SELECT:
    LDI $0, r0 ; prep 1st eval time
    ; SD_SETUP: 
    ; [0]: stp=in0
    ; [1]: stp=in1
    ; [2]: dir=in0
    ; [3]: dir=in1
    ; [4]: dir=dirIn, else noDir
    TEST1  1, r7
    CLDI $8C, r0
    CST  DIRECT_OUT_SLCT, r0 ; direct_out = $80 => direct_out3 = cmdVsReply flag => can be used as INTR, out1 =off (=input) for potential in1 at ENC_B
    TEST1  3, r7
    CLDI $8C, r0
    CST  DIRECT_OUT_SLCT, r0 ; direct_out = $80 => direct_out3 = cmdVsReply flag => can be used as INTR, out1 =off (=input) for potential in1 at ENC_B

    TEST1 2, r7
    JC SD_STP1_DIR0_FREQ0 ; incl. filt, but max freq slightly smaller than 500 kHz => 495 kHz!
    TEST1 1, r7
    JC SD_STP1_DIR2_FREQ0

    TEST1 3, r7
    JC SD_STP0_DIR1_FREQ0
    JA SD_STP0_DIR2_FREQ0
    
    

;********************************************************************************************************
;****SD loop, max 495 kHz stepIn freq, step at in[1], dir at in[0], jut 1 gear, freq filt + calc ********
;********************************************************************************************************
SD_STP1_DIR0_CHECK_STEP_LOOP_CHK:
    JC  SD_STP1_DIR0_FREQ0 ; inc overflow => waited too long, set freq targ value to 0
SD_STP1_DIR0_CHECK_STEP_LOOP:
    SFTEST1  0, FLAG_IN1
    JC  SD_STP1_DIR0_CALC_START
    JFA SD_STP1_DIR0_CHECK_STEP_LOOP_CHK
    INC  r0, r0
    CINC r1, r1

SD_STP1_DIR0_CALC_START: ; chk for abort and store dir value
    SHLI WAIT0SF NO_WAIT, r6, FLAG_IN0 ; shift dir value to lsb
    
    ST ACC_TO_FILT_LH, r1
    ST ACC_TO_FILT_LL, r0 ; start filter

    LD REPLY0_DATA_HH, r0
    ST SD_DIR_VAL    , r6
    DEC r0, r0             ; abort if reply0 msByte==0
    JC  REGULAR_END
 
SD_STP1_DIR0_REPLY1: 
    LD REPLY1_DATA_LH, r4
    LD REPLY1_DATA_HL, r5
    LD REPLY1_DATA_HH, r6

SD_STP1_DIR0_RD_VAL_TRIGGER: 
    LD SD_DIR_VAL, r3
    
SD_STP1_DIR0_AKKU: ; r6...r4 contains gearfactor (s8.16), r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    TEST1 0, r3
    JFC SD_STP1_DIR0_AKKU_SUB
    LD SD_AKKU_LH, r1
    LD SD_AKKU_HL, r2

SD_STP1_DIR0_AKKU_ADD: ; akkumulate pos. gearFactor
    NOP
    ADD  r2, r5, r5
    CINC r6, r6
    ADD  r1, r4, r4
    CINC r5, r5
    CINC r6, r6        ; this represents signed overflow that must be added to target value
    JFA SD_STP1_DIR0_STORE_AKKU
    LD  SD_FRQ_MULT_POS_L, r0
    LD  SD_FRQ_MULT_POS_H, r1

SD_STP1_DIR0_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r1, r4, r4
    CINC r5, r5
    CINC r6, r6
    SUB  r2, r5, r5
    CINC r6, r6    
    LDI $00, r3
    SUB  r3, r6, r6    ; this represents signed overflow that must be added to target value
    LD SD_FRQ_MULT_NEG_L, r0
    LD SD_FRQ_MULT_NEG_H, r1
    
SD_STP1_DIR0_STORE_AKKU:
    ; prep final mult
    ST ACC_MULT_IN_A_L, r0
    ST ACC_MULT_IN_A_H, r1

    ; freq div
    LD ACC_FROM_FILT_LL, r0
    LD ACC_FROM_FILT_LH, r1
    ST ACC_DIV_DENOM_L , r0
    ST ACC_DIV_DENOM_H , r1
    LDI $0, r0
    ST ACC_DIV_NUMER_LL, r2 ; start div

    ; keep actual akku
    ST SD_AKKU_LH, r4
    ST SD_AKKU_HL, r5

SD_STP1_DIR0_ADAPT_TARGET:
    ;LDI  $00, r0 ; sign extension 0x00 or 0xff
    TEST1  7, r6 
    CLDI $FF, r0 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    ADD  r6, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r0, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r0, r4, r4
    CINC r5, r5
    ADD  r0, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
    
SD_STP1_DIR0_WRITE_VAL:    
    LD SD_ADDR_L   , r0 ; write addr l
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r0 
    ST RI_ADDR_H , r1 ; trigger write
    
SD_STP1_DIR0_PREP_FREQ: 
    LDI $0, r1
    COMP NE r1, r7 ; div by 0?
    JC SD_STP1_DIR0_FREQ0_VAL
    ; 34 clkCycles since divStart
    LD ACC_DIV_QUOT_HH, r5
    LD ACC_DIV_QUOT_HL, r4
    
    COMP EQ r1, r5          ; 1st byte =0?
    JFC SD_STP1_DIR0_SHIFT_FRQBY8_NEG
    LD  ACC_DIV_QUOT_LH, r3
    LD  ACC_DIV_QUOT_LL, r2
    ; now shift highest bit=1 to r4[6] (r4[7]=0 as this value is unsigned!) to get most accuracy for s16 x s16 multiplier
    
SD_STP1_DIR0_SHIFT_FRQBY8: 
    AND r3, r3, r2 ; if highest byte is not 0 => shift all by -8 bits
    AND r4, r4, r3
    JFA SD_STP1_DIR0_SHIFT_FRQMSB
    AND r5, r5, r4
    SET  7, r1, r1 ; => later shift back +8 bits

SD_STP1_DIR0_SHIFT_FRQBY8_NEG:
    COMP EQ  r1, r4 ; 2nd byte also =0?
    CAND r3, r3, r4 ; shift all by +8 bits
    CAND r2, r2, r3
    CLDI $0, r2
    CSET  6, r1, r1 ; => later shift back -8 bits

SD_STP1_DIR0_SHIFT_FRQMSB:
    TEST1  7, r4     ; if msBit=1 shift all by -1
    CROL   7, r3, r3
    CMOVB7 0, r4, r3
    CROL   7, r4, r4
    CCLR   7, r4, r4
    CSET   0, r1, r1 ; => later shift back +1 bits

    ST ACC_MULT_IN_B_L, r3    
    ST ACC_MULT_IN_B_H, r4    

    LD ACC_MULT_RESULT_LL, r2
    LD ACC_MULT_RESULT_LH, r3
    TEST1 6, r1
    JFC SD_STP1_DIR0_SHIFT_BACK_BY8_NEG
    LD ACC_MULT_RESULT_HL, r4
    LD ACC_MULT_RESULT_HH, r5
    
SD_STP1_DIR0_SHIFT_BACK_BY8:
    TEST1 7, r1
    CAND r4, r4, r5
    CAND r3, r3, r4
    JFA SD_STP1_DIR0_SHIFT_BACK_BY1
    CAND r2, r2, r3
    CLDI $0, r2
    
SD_STP1_DIR0_SHIFT_BACK_BY8_NEG:
    AND r3, r3, r2
    AND r4, r4, r3
    AND r5, r5, r4
    LDI $0, r5
    TEST1  7, r4 ; neg. value?
    CLDI $FF, r5
    
SD_STP1_DIR0_SHIFT_BACK_BY1: 
    TEST1  0, r1 
    CROL   1, r5, r5
    CMOVB0 7, r4, r5
    CROL   1, r4, r4
    CMOVB0 7, r3, r4
    CROL   1, r3, r3
    CMOVB0 7, r2, r3
    CROL   1, r2, r2
    ;CCLR   0, r2, r2
    
    ; complete SD eval cycle: 120 clkCycles => /6 = 20
    LDI $14, r0 
SD_STP1_DIR0_WRITE_FRQ:  
    LD SD_FRQ_ADDR_L   , r6 ; write freq addr l
    LD SD_FRQ_ADDR_H_WR, r1 ; write freq addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r6 
    ST RI_ADDR_H , r1 ; trigger write

SD_STP1_DIR0_RESTART_LOOP:
    JFA SD_STP1_DIR0_CHECK_STEP_LOOP
    LDI $00, r1
    LDI $00, r6 ; prepare dirInput (if no DIR input is selected, it must be 0 then!)
    
SD_STP1_DIR0_FREQ0:
    WAIT1SF FLAG_IN1, WAIT_NO_ACTION  ; 1st STP detected at in[0] ?
    LDI $01, r7 ; mark div_by0 = true
    JFA SD_STP1_DIR0_CALC_START
    ; set to frq counter to 0
    LDI $0, r0 
    LDI $0, r1 
    
SD_STP1_DIR0_FREQ0_VAL: 
    NOP         ; just fill up for 10 clkCycles here (incl. jump to this point)
    LDI $00, r2
    LDI $00, r3
    LDI $00, r4
    LDI $00, r5
    JFA SD_STP1_DIR0_WRITE_FRQ
    LDI $00, r7 ; reset div_by0
    LDI $0F, r0 ; only 10 clkCycles used for eval0 (instead of 40 for regular calc) => SD eval time = 90 / 6 = 15

;********************************************************************************************************
;****SD loop, max 500 kHz stepIn freq, step at in[0], dir at in[1], jut 1 gear, freq calc ***************
;********************************************************************************************************
SD_STP0_DIR1_CHECK_STEP_LOOP_CHK:
    JC  SD_STP0_DIR1_FREQ0 ; inc overflow => waited too long, set freq targ value to 0
SD_STP0_DIR1_CHECK_STEP_LOOP:
    SFTEST1  0, FLAG_IN0
    JC  SD_STP0_DIR1_CALC_START
    JFA SD_STP0_DIR1_CHECK_STEP_LOOP_CHK
    INC  r0, r0
    CINC r1, r1

SD_STP0_DIR1_CALC_START: ; chk for abort and store dir value
    SHLI WAIT0SF NO_WAIT, r6, FLAG_IN1 ; shift dir value to lsb
    
    ; freq div
    ST ACC_DIV_DENOM_L, r0
    ST ACC_DIV_DENOM_H, r1
    LDI $0, r2
    ST ACC_DIV_NUMER_LL, r2 ; start div

    LD REPLY0_DATA_HH, r0
    ST SD_DIR_VAL    , r6
    DEC r0, r0             ; abort if reply0 msByte==0
    JC  REGULAR_END
 
SD_STP0_DIR1_REPLY1: 
    LD REPLY1_DATA_LH, r4
    LD REPLY1_DATA_HL, r5
    LD REPLY1_DATA_HH, r6

SD_STP0_DIR1_RD_VAL_TRIGGER: 
    LD SD_DIR_VAL, r3
    
SD_STP0_DIR1_AKKU: ; r6...r4 contains gearfactor (s8.16), r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    TEST1 0, r3
    JFC SD_STP0_DIR1_AKKU_SUB
    LD SD_AKKU_LH, r1
    LD SD_AKKU_HL, r2

SD_STP0_DIR1_AKKU_ADD: ; akkumulate pos. gearFactor
    NOP
    ADD  r2, r5, r5
    CINC r6, r6
    ADD  r1, r4, r4
    CINC r5, r5
    CINC r6, r6        ; this represents signed overflow that must be added to target value
    JFA SD_STP0_DIR1_STORE_AKKU
    LD  SD_FRQ_MULT_POS_L, r0
    LD  SD_FRQ_MULT_POS_H, r1

SD_STP0_DIR1_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r1, r4, r4
    CINC r5, r5
    CINC r6, r6
    SUB  r2, r5, r5
    CINC r6, r6    
    LDI $00, r3
    SUB  r3, r6, r6    ; this represents signed overflow that must be added to target value
    LD SD_FRQ_MULT_NEG_L, r0
    LD SD_FRQ_MULT_NEG_H, r1
    
SD_STP0_DIR1_STORE_AKKU:
    ; prep final mult
    ST ACC_MULT_IN_A_L, r0
    ST ACC_MULT_IN_A_H, r1

    ; keep actual akku
    ST SD_AKKU_LH, r4
    ST SD_AKKU_HL, r5

SD_STP0_DIR1_ADAPT_TARGET:
    LDI  $00, r0 ; sign extension 0x00 or 0xff
    TEST1  7, r6 
    CLDI $FF, r0 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    ADD  r6, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r0, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r0, r4, r4
    CINC r5, r5
    ADD  r0, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
    
SD_STP0_DIR1_WRITE_VAL:    
    LD SD_ADDR_L   , r0 ; write addr l
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r0 
    ST RI_ADDR_H , r1 ; trigger write
    
SD_STP0_DIR1_PREP_FREQ: 
    LDI $0, r1
    COMP NE r1, r7 ; div by 0?
    JC SD_STP0_DIR1_FREQ0_VAL

    LD ACC_DIV_QUOT_HH, r5
    LD ACC_DIV_QUOT_HL, r4
    
    COMP EQ r1, r5          ; 1st byte =0?
    JFC SD_STP0_DIR1_SHIFT_FRQBY8_NEG
    LD  ACC_DIV_QUOT_LH, r3
    LD  ACC_DIV_QUOT_LL, r2
    ; now shift highest bit=1 to r4[6] (r4[7]=0 as this value is unsigned!) to get most accuracy for s16 x s16 multiplier
    
SD_STP0_DIR1_SHIFT_FRQBY8: 
    AND r3, r3, r2 ; if highest byte is not 0 => shift all by -8 bits
    AND r4, r4, r3
    JFA SD_STP0_DIR1_SHIFT_FRQMSB
    AND r5, r5, r4
    SET  7, r1, r1 ; => later shift back +8 bits

SD_STP0_DIR1_SHIFT_FRQBY8_NEG:
    COMP EQ  r1, r4 ; 2nd byte also =0?
    CAND r3, r3, r4 ; shift all by +8 bits
    CAND r2, r2, r3
    CLDI $0, r2
    CSET  6, r1, r1 ; => later shift back -8 bits

SD_STP0_DIR1_SHIFT_FRQMSB:
    TEST1  7, r4     ; if msBit=1 shift all by -1
    CROL   7, r3, r3
    CMOVB7 0, r4, r3
    CROL   7, r4, r4
    CCLR   7, r4, r4
    CSET   0, r1, r1 ; => later shift back +1 bits

    ST ACC_MULT_IN_B_L, r3    
    ST ACC_MULT_IN_B_H, r4    

    LD ACC_MULT_RESULT_LL, r2
    LD ACC_MULT_RESULT_LH, r3
    TEST1 6, r1
    JFC SD_STP0_DIR1_SHIFT_BACK_BY8_NEG
    LD ACC_MULT_RESULT_HL, r4
    LD ACC_MULT_RESULT_HH, r5
    
SD_STP0_DIR1_SHIFT_BACK_BY8:
    TEST1 7, r1
    CAND r4, r4, r5
    CAND r3, r3, r4
    JFA SD_STP0_DIR1_SHIFT_BACK_BY1
    CAND r2, r2, r3
    CLDI $0, r2
    
SD_STP0_DIR1_SHIFT_BACK_BY8_NEG:
    AND r3, r3, r2
    AND r4, r4, r3
    AND r5, r5, r4
    LDI $0, r5
    TEST1  7, r4 ; neg. value?
    CLDI $FF, r5
    
SD_STP0_DIR1_SHIFT_BACK_BY1: 
    TEST1  0, r1 
    CROL   1, r5, r5
    CMOVB0 7, r4, r5
    CROL   1, r4, r4
    CMOVB0 7, r3, r4
    CROL   1, r3, r3
    CMOVB0 7, r2, r3
    CROL   1, r2, r2
    ;CCLR   0, r2, r2
    
    ; complete SD eval cycle: 117 clkCycles => /6 = 19.5
    LDI $14, r0 
SD_STP0_DIR1_WRITE_FRQ:  
    LD SD_FRQ_ADDR_L   , r6 ; write freq addr l
    LD SD_FRQ_ADDR_H_WR, r1 ; write freq addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r6 
    ST RI_ADDR_H , r1 ; trigger write

SD_STP0_DIR1_RESTART_LOOP:
    JFA SD_STP0_DIR1_CHECK_STEP_LOOP
    LDI $00, r1
    LDI $00, r6 ; prepare dirInput (if no DIR input is selected, it must be 0 then!)
    
SD_STP0_DIR1_FREQ0:
    WAIT1SF FLAG_IN0, WAIT_NO_ACTION  ; 1st STP detected at in[0] ?
    LDI $01, r7 ; mark div_by0 = true
    JFA SD_STP0_DIR1_CALC_START
    ; set to frq counter to 0
    LDI $0, r0 
    LDI $0, r1 
    
SD_STP0_DIR1_FREQ0_VAL: 
    NOP         ; just fill up for 10 clkCycles here (incl. jump to this point)
    LDI $00, r2
    LDI $00, r3
    LDI $00, r4
    LDI $00, r5
    JFA SD_STP0_DIR1_WRITE_FRQ
    LDI $00, r7 ; reset div_by0
    LDI $0F, r0 ; only 10 clkCycles used for eval0 (instead of 40 for regular calc) => SD eval time = 87 / 6 = 14.5

;********************************************************************************************************
;****SD loop, max 500 kHz stepIn freq, step at in[0], dir at in[2]/dir_in, jut 1 gear, freq calc ********
;********************************************************************************************************
SD_STP0_DIR2_CHECK_STEP_LOOP_CHK:
    JC  SD_STP0_DIR2_FREQ0 ; inc overflow => waited too long, set freq targ value to 0
SD_STP0_DIR2_CHECK_STEP_LOOP:
    SFTEST1  0, FLAG_IN0
    JC  SD_STP0_DIR2_CALC_START
    JFA SD_STP0_DIR2_CHECK_STEP_LOOP_CHK
    INC  r0, r0
    CINC r1, r1

SD_STP0_DIR2_CALC_START: ; chk for abort and store dir value
    SHLI WAIT0SF NO_WAIT, r6, FLAG_IN2 ; shift dir value to lsb
    
    ; freq div
    ST ACC_DIV_DENOM_L, r0
    ST ACC_DIV_DENOM_H, r1
    LDI $0, r2
    ST ACC_DIV_NUMER_LL, r2 ; start div

    LD REPLY0_DATA_HH, r0
    ST SD_DIR_VAL    , r6
    DEC r0, r0             ; abort if reply0 msByte==0
    JC  REGULAR_END
 
SD_STP0_DIR2_REPLY1: 
    LD REPLY1_DATA_LH, r4
    LD REPLY1_DATA_HL, r5
    LD REPLY1_DATA_HH, r6

SD_STP0_DIR2_RD_VAL_TRIGGER: 
    LD SD_DIR_VAL, r3
    
SD_STP0_DIR2_AKKU: ; r6...r4 contains gearfactor (s8.16), r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    TEST1 0, r3
    JFC SD_STP0_DIR2_AKKU_SUB
    LD SD_AKKU_LH, r1
    LD SD_AKKU_HL, r2

SD_STP0_DIR2_AKKU_ADD: ; akkumulate pos. gearFactor
    NOP
    ADD  r2, r5, r5
    CINC r6, r6
    ADD  r1, r4, r4
    CINC r5, r5
    CINC r6, r6        ; this represents signed overflow that must be added to target value
    JFA SD_STP0_DIR2_STORE_AKKU
    LD  SD_FRQ_MULT_POS_L, r0
    LD  SD_FRQ_MULT_POS_H, r1

SD_STP0_DIR2_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r1, r4, r4
    CINC r5, r5
    CINC r6, r6
    SUB  r2, r5, r5
    CINC r6, r6    
    LDI $00, r3
    SUB  r3, r6, r6    ; this represents signed overflow that must be added to target value
    LD SD_FRQ_MULT_NEG_L, r0
    LD SD_FRQ_MULT_NEG_H, r1
    
SD_STP0_DIR2_STORE_AKKU:
    ; prep final mult
    ST ACC_MULT_IN_A_L, r0
    ST ACC_MULT_IN_A_H, r1

    ; keep actual akku
    ST SD_AKKU_LH, r4
    ST SD_AKKU_HL, r5

SD_STP0_DIR2_ADAPT_TARGET:
    LDI  $00, r0 ; sign extension 0x00 or 0xff
    TEST1  7, r6 
    CLDI $FF, r0 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    ADD  r6, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r0, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r0, r4, r4
    CINC r5, r5
    ADD  r0, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
    
SD_STP0_DIR2_WRITE_VAL:    
    LD SD_ADDR_L   , r0 ; write addr l
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r0 
    ST RI_ADDR_H , r1 ; trigger write
    
SD_STP0_DIR2_PREP_FREQ: 
    LDI $0, r1
    COMP NE r1, r7 ; div by 0?
    JC SD_STP0_DIR2_FREQ0_VAL

    LD ACC_DIV_QUOT_HH, r5
    LD ACC_DIV_QUOT_HL, r4
    
    COMP EQ r1, r5          ; 1st byte =0?
    JFC SD_STP0_DIR2_SHIFT_FRQBY8_NEG
    LD  ACC_DIV_QUOT_LH, r3
    LD  ACC_DIV_QUOT_LL, r2
    ; now shift highest bit=1 to r4[6] (r4[7]=0 as this value is unsigned!) to get most accuracy for s16 x s16 multiplier
    
SD_STP0_DIR2_SHIFT_FRQBY8: 
    AND r3, r3, r2 ; if highest byte is not 0 => shift all by -8 bits
    AND r4, r4, r3
    JFA SD_STP0_DIR2_SHIFT_FRQMSB
    AND r5, r5, r4
    SET  7, r1, r1 ; => later shift back +8 bits

SD_STP0_DIR2_SHIFT_FRQBY8_NEG:
    COMP EQ  r1, r4 ; 2nd byte also =0?
    CAND r3, r3, r4 ; shift all by +8 bits
    CAND r2, r2, r3
    CLDI $0, r2
    CSET  6, r1, r1 ; => later shift back -8 bits

SD_STP0_DIR2_SHIFT_FRQMSB:
    TEST1  7, r4     ; if msBit=1 shift all by -1
    CROL   7, r3, r3
    CMOVB7 0, r4, r3
    CROL   7, r4, r4
    CCLR   7, r4, r4
    CSET   0, r1, r1 ; => later shift back +1 bits

    ST ACC_MULT_IN_B_L, r3    
    ST ACC_MULT_IN_B_H, r4    

    LD ACC_MULT_RESULT_LL, r2
    LD ACC_MULT_RESULT_LH, r3
    TEST1 6, r1
    JFC SD_STP0_DIR2_SHIFT_BACK_BY8_NEG
    LD ACC_MULT_RESULT_HL, r4
    LD ACC_MULT_RESULT_HH, r5
    
SD_STP0_DIR2_SHIFT_BACK_BY8:
    TEST1 7, r1
    CAND r4, r4, r5
    CAND r3, r3, r4
    JFA SD_STP0_DIR2_SHIFT_BACK_BY1
    CAND r2, r2, r3
    CLDI $0, r2
    
SD_STP0_DIR2_SHIFT_BACK_BY8_NEG:
    AND r3, r3, r2
    AND r4, r4, r3
    AND r5, r5, r4
    LDI $0, r5
    TEST1  7, r4 ; neg. value?
    CLDI $FF, r5
    
SD_STP0_DIR2_SHIFT_BACK_BY1: 
    TEST1  0, r1 
    CROL   1, r5, r5
    CMOVB0 7, r4, r5
    CROL   1, r4, r4
    CMOVB0 7, r3, r4
    CROL   1, r3, r3
    CMOVB0 7, r2, r3
    CROL   1, r2, r2
    ;CCLR   0, r2, r2
    
    ; complete SD eval cycle: 117 clkCycles => /6 = 19.5
    LDI $14, r0 
SD_STP0_DIR2_WRITE_FRQ:  
    LD SD_FRQ_ADDR_L   , r6 ; write freq addr l
    LD SD_FRQ_ADDR_H_WR, r1 ; write freq addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r6 
    ST RI_ADDR_H , r1 ; trigger write

SD_STP0_DIR2_RESTART_LOOP:
    JFA SD_STP0_DIR2_CHECK_STEP_LOOP
    LDI $00, r1
    LDI $00, r6 ; prepare dirInput (if no DIR input is selected, it must be 0 then!)
    
SD_STP0_DIR2_FREQ0:
    WAIT1SF FLAG_IN0, WAIT_NO_ACTION  ; 1st STP detected at in[0] ?
    LDI $01, r7 ; mark div_by0 = true
    JFA SD_STP0_DIR2_CALC_START
    ; set to frq counter to 0
    LDI $0, r0 
    LDI $0, r1 
    
SD_STP0_DIR2_FREQ0_VAL: 
    NOP         ; just fill up for 10 clkCycles here (incl. jump to this point)
    LDI $00, r2
    LDI $00, r3
    LDI $00, r4
    LDI $00, r5
    JFA SD_STP0_DIR2_WRITE_FRQ
    LDI $00, r7 ; reset div_by0
    LDI $0F, r0 ; only 10 clkCycles used for eval0 (instead of 40 for regular calc) => SD eval time = 87 / 6 = 14.5

;********************************************************************************************************
;****SD loop, max 500 kHz stepIn freq, step at in[1], dir at in[2]/dir_in, jut 1 gear, freq calc ********
;********************************************************************************************************
SD_STP1_DIR2_CHECK_STEP_LOOP_CHK:
    JC  SD_STP1_DIR2_FREQ0 ; inc overflow => waited too long, set freq targ value to 0
SD_STP1_DIR2_CHECK_STEP_LOOP:
    SFTEST1  0, FLAG_IN1
    JC  SD_STP1_DIR2_CALC_START
    JFA SD_STP1_DIR2_CHECK_STEP_LOOP_CHK
    INC  r0, r0
    CINC r1, r1

SD_STP1_DIR2_CALC_START: ; chk for abort and store dir value
    SHLI WAIT0SF NO_WAIT, r6, FLAG_IN2 ; shift dir value to lsb
    
    ; freq div
    ST ACC_DIV_DENOM_L, r0
    ST ACC_DIV_DENOM_H, r1
    LDI $0, r2
    ST ACC_DIV_NUMER_LL, r2 ; start div

    LD REPLY0_DATA_HH, r0
    ST SD_DIR_VAL    , r6
    DEC r0, r0             ; abort if reply0 msByte==0
    JC  REGULAR_END
 
SD_STP1_DIR2_REPLY1: 
    LD REPLY1_DATA_LH, r4
    LD REPLY1_DATA_HL, r5
    LD REPLY1_DATA_HH, r6

SD_STP1_DIR2_RD_VAL_TRIGGER: 
    LD SD_DIR_VAL, r3
    
SD_STP1_DIR2_AKKU: ; r6...r4 contains gearfactor (s8.16), r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    TEST1 0, r3
    JFC SD_STP1_DIR2_AKKU_SUB
    LD SD_AKKU_LH, r1
    LD SD_AKKU_HL, r2

SD_STP1_DIR2_AKKU_ADD: ; akkumulate pos. gearFactor
    NOP
    ADD  r2, r5, r5
    CINC r6, r6
    ADD  r1, r4, r4
    CINC r5, r5
    CINC r6, r6        ; this represents signed overflow that must be added to target value
    JFA SD_STP1_DIR2_STORE_AKKU
    LD  SD_FRQ_MULT_POS_L, r0
    LD  SD_FRQ_MULT_POS_H, r1

SD_STP1_DIR2_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r1, r4, r4
    CINC r5, r5
    CINC r6, r6
    SUB  r2, r5, r5
    CINC r6, r6    
    LDI $00, r3
    SUB  r3, r6, r6    ; this represents signed overflow that must be added to target value
    LD SD_FRQ_MULT_NEG_L, r0
    LD SD_FRQ_MULT_NEG_H, r1
    
SD_STP1_DIR2_STORE_AKKU:
    ; prep final mult
    ST ACC_MULT_IN_A_L, r0
    ST ACC_MULT_IN_A_H, r1

    ; keep actual akku
    ST SD_AKKU_LH, r4
    ST SD_AKKU_HL, r5

SD_STP1_DIR2_ADAPT_TARGET:
    LDI  $00, r0 ; sign extension 0x00 or 0xff
    TEST1  7, r6 
    CLDI $FF, r0 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    ADD  r6, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r0, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r0, r4, r4
    CINC r5, r5
    ADD  r0, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
    
SD_STP1_DIR2_WRITE_VAL:    
    LD SD_ADDR_L   , r0 ; write addr l
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r0 
    ST RI_ADDR_H , r1 ; trigger write
    
SD_STP1_DIR2_PREP_FREQ: 
    LDI $0, r1
    COMP NE r1, r7 ; div by 0?
    JC SD_STP1_DIR2_FREQ0_VAL

    LD ACC_DIV_QUOT_HH, r5
    LD ACC_DIV_QUOT_HL, r4
    
    COMP EQ r1, r5          ; 1st byte =0?
    JFC SD_STP1_DIR2_SHIFT_FRQBY8_NEG
    LD  ACC_DIV_QUOT_LH, r3
    LD  ACC_DIV_QUOT_LL, r2
    ; now shift highest bit=1 to r4[6] (r4[7]=0 as this value is unsigned!) to get most accuracy for s16 x s16 multiplier
    
SD_STP1_DIR2_SHIFT_FRQBY8: 
    AND r3, r3, r2 ; if highest byte is not 0 => shift all by -8 bits
    AND r4, r4, r3
    JFA SD_STP1_DIR2_SHIFT_FRQMSB
    AND r5, r5, r4
    SET  7, r1, r1 ; => later shift back +8 bits

SD_STP1_DIR2_SHIFT_FRQBY8_NEG:
    COMP EQ  r1, r4 ; 2nd byte also =0?
    CAND r3, r3, r4 ; shift all by +8 bits
    CAND r2, r2, r3
    CLDI $0, r2
    CSET  6, r1, r1 ; => later shift back -8 bits

SD_STP1_DIR2_SHIFT_FRQMSB:
    TEST1  7, r4     ; if msBit=1 shift all by -1
    CROL   7, r3, r3
    CMOVB7 0, r4, r3
    CROL   7, r4, r4
    CCLR   7, r4, r4
    CSET   0, r1, r1 ; => later shift back +1 bits

    ST ACC_MULT_IN_B_L, r3    
    ST ACC_MULT_IN_B_H, r4    

    LD ACC_MULT_RESULT_LL, r2
    LD ACC_MULT_RESULT_LH, r3
    TEST1 6, r1
    JFC SD_STP1_DIR2_SHIFT_BACK_BY8_NEG
    LD ACC_MULT_RESULT_HL, r4
    LD ACC_MULT_RESULT_HH, r5
    
SD_STP1_DIR2_SHIFT_BACK_BY8:
    TEST1 7, r1
    CAND r4, r4, r5
    CAND r3, r3, r4
    JFA SD_STP1_DIR2_SHIFT_BACK_BY1
    CAND r2, r2, r3
    CLDI $0, r2
    
SD_STP1_DIR2_SHIFT_BACK_BY8_NEG:
    AND r3, r3, r2
    AND r4, r4, r3
    AND r5, r5, r4
    LDI $0, r5
    TEST1  7, r4 ; neg. value?
    CLDI $FF, r5
    
SD_STP1_DIR2_SHIFT_BACK_BY1: 
    TEST1  0, r1 
    CROL   1, r5, r5
    CMOVB0 7, r4, r5
    CROL   1, r4, r4
    CMOVB0 7, r3, r4
    CROL   1, r3, r3
    CMOVB0 7, r2, r3
    CROL   1, r2, r2
    ;CCLR   0, r2, r2
    
    ; complete SD eval cycle: 117 clkCycles => /6 = 19.5
    LDI $14, r0 
SD_STP1_DIR2_WRITE_FRQ:  
    LD SD_FRQ_ADDR_L   , r6 ; write freq addr l
    LD SD_FRQ_ADDR_H_WR, r1 ; write freq addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r6 
    ST RI_ADDR_H , r1 ; trigger write

SD_STP1_DIR2_RESTART_LOOP:
    JFA SD_STP1_DIR2_CHECK_STEP_LOOP
    LDI $00, r1
    LDI $00, r6 ; prepare dirInput (if no DIR input is selected, it must be 0 then!)
    
SD_STP1_DIR2_FREQ0:
    WAIT1SF FLAG_IN1, WAIT_NO_ACTION  ; 1st STP detected at in[0] ?
    LDI $01, r7 ; mark div_by0 = true
    JFA SD_STP1_DIR2_CALC_START
    ; set to frq counter to 0
    LDI $0, r0 
    LDI $0, r1 
    
SD_STP1_DIR2_FREQ0_VAL: 
    NOP         ; just fill up for 10 clkCycles here (incl. jump to this point)
    LDI $00, r2
    LDI $00, r3
    LDI $00, r4
    LDI $00, r5
    JFA SD_STP1_DIR2_WRITE_FRQ
    LDI $00, r7 ; reset div_by0
    LDI $0F, r0 ; only 10 clkCycles used for eval0 (instead of 40 for regular calc) => SD eval time = 87 / 6 = 14.5

;************************************************
; Biquad Filter Settings
; cmd       = [31:24]: 0x70     (r5)
;             [23: 0]: coeff_a1 (r4, r3, r2)
; response0 = cmd if finished
; response1 = [23: 0]: coeff_b0
; response2 = [23: 0]: coeff_b1
; response3 = [23: 0]: coeff_b2
; coeff_a2 = {response3[31:24], response2[31:24], response1[31:24]}
BIQUAD_FILT_SETUP:
    ST ACC_FILT_A1_LL     , r2
    ST ACC_FILT_A1_LH     , r3
    ST ACC_FILT_A1_HL     , r4
    ST DATA_ACC_FILT_A1_LL, r2
    ST DATA_ACC_FILT_A1_LH, r3
    ST DATA_ACC_FILT_A1_HL, r4
    LD REPLY1_DATA_LL     , r2
    LD REPLY1_DATA_LH     , r3
    LD REPLY1_DATA_HL     , r4
    LD REPLY1_DATA_HH     , r5
    ST ACC_FILT_B0_LL     , r2
    ST ACC_FILT_B0_LH     , r3
    ST ACC_FILT_B0_HL     , r4
    ST ACC_FILT_A2_LL     , r5
    ST DATA_ACC_FILT_B0_LL, r2
    ST DATA_ACC_FILT_B0_LH, r3
    ST DATA_ACC_FILT_B0_HL, r4
    ST DATA_ACC_FILT_A2_LL, r5
    LD REPLY2_DATA_LL     , r2
    LD REPLY2_DATA_LH     , r3
    LD REPLY2_DATA_HL     , r4
    LD REPLY2_DATA_HH     , r5
    ST ACC_FILT_B1_LL     , r2
    ST ACC_FILT_B1_LH     , r3
    ST ACC_FILT_B1_HL     , r4
    ST ACC_FILT_A2_LH     , r5
    ST DATA_ACC_FILT_B1_LL, r2
    ST DATA_ACC_FILT_B1_LH, r3
    ST DATA_ACC_FILT_B1_HL, r4
    ST DATA_ACC_FILT_A2_LH, r5
    LD REPLY3_DATA_LL     , r2
    LD REPLY3_DATA_LH     , r3
    LD REPLY3_DATA_HL     , r4
    LD REPLY3_DATA_HH     , r5
    ST ACC_FILT_B2_LL     , r2
    ST ACC_FILT_B2_LH     , r3
    ST ACC_FILT_B2_HL     , r4
    ST ACC_FILT_A2_HL     , r5
    ST DATA_ACC_FILT_B2_LL, r2
    ST DATA_ACC_FILT_B2_LH, r3
    ST DATA_ACC_FILT_B2_HL, r4
    ST DATA_ACC_FILT_A2_HL, r5
    JA REGULAR_END ; switch to NB_WAIT_CMD after cmdCopy

;************************************************
; biquad preset (transfered from ana enc filt)
; input and preset value given by {r7, r6, r5, r4}
; preset executed by setting a_1=a_2=b1_=b_1=0.0 and b_0=1.0
; and executing the biquad thrice
BIQUAD_PRESET_ONLY:      ; executed separate command/call: , reply1 with any predefined value
    AND r2, r2, r4
    AND r3, r3, r5
    LDI $00, r6
    LDI $00, r7

BIQUAD_PRESET:
    LDI $00, r0
    LDI $10, r1
    ST ACC_FILT_A1_LL, r0
    ST ACC_FILT_A1_LH, r0
    ST ACC_FILT_A1_HL, r0
    ST ACC_FILT_A2_LL, r0
    ST ACC_FILT_A2_LH, r0
    ST ACC_FILT_A2_HL, r0
    ST ACC_FILT_B1_LL, r0
    ST ACC_FILT_B1_LH, r0
    ST ACC_FILT_B1_HL, r0
    ST ACC_FILT_B2_LL, r0
    ST ACC_FILT_B2_LH, r0
    ST ACC_FILT_B2_HL, r0
    ST ACC_FILT_B0_LL, r0
    ST ACC_FILT_B0_LH, r0
    ST ACC_FILT_B0_HL, r1
    
    ST ACC_TO_FILT_HH, r7
    ST ACC_TO_FILT_HL, r6
    ST ACC_TO_FILT_LH, r5

    ; repeat 3x biquad filter with b_0=1 to load all values to biquad input
    REP 3, 4
    ST ACC_TO_FILT_LL, r4 ; this will trigger biquad start => wait for done (wait two clk cycle for correct filt_status=0)
    NOP
    LDI ACC_STATUS, r1 ; load addr of filt_status reg 
    WAIT1 1, r1 ; wait for filt ready

BIQUAD_PRESET_RESET_FILTER_COEFF:
    LD DATA_ACC_FILT_A1_LL, r0
    LD DATA_ACC_FILT_A1_LH, r1
    LD DATA_ACC_FILT_A1_HL, r2
    ST ACC_FILT_A1_LL     , r0
    ST ACC_FILT_A1_LH     , r1
    ST ACC_FILT_A1_HL     , r2
    LD DATA_ACC_FILT_A2_LL, r0
    LD DATA_ACC_FILT_A2_LH, r1
    LD DATA_ACC_FILT_A2_HL, r2
    ST ACC_FILT_A2_LL     , r0
    ST ACC_FILT_A2_LH     , r1
    ST ACC_FILT_A2_HL     , r2
    LD DATA_ACC_FILT_B1_LL, r0
    LD DATA_ACC_FILT_B1_LH, r1
    LD DATA_ACC_FILT_B1_HL, r2
    ST ACC_FILT_B1_LL     , r0
    ST ACC_FILT_B1_LH     , r1
    ST ACC_FILT_B1_HL     , r2
    LD DATA_ACC_FILT_B2_LL, r0
    LD DATA_ACC_FILT_B2_LH, r1
    LD DATA_ACC_FILT_B2_HL, r2
    ST ACC_FILT_B2_LL     , r0
    ST ACC_FILT_B2_LH     , r1
    ST ACC_FILT_B2_HL     , r2
    LD DATA_ACC_FILT_B0_LL, r0
    LD DATA_ACC_FILT_B0_LH, r1
    LD DATA_ACC_FILT_B0_HL, r2
    ST ACC_FILT_B0_LL     , r0
    ST ACC_FILT_B0_LH     , r1
    ST ACC_FILT_B0_HL     , r2

;************************************************
;************************************************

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


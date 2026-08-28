;*******************************************************************************
;* Copyright © 2026 Analog Devices, Inc.
;*******************************************************************************

; TMC6460 IO controller, stepDir input support

    RAM_VERSION_HH = $53 ; S
    RAM_VERSION_HL = $54 ; T
    RAM_VERSION_LH = $50 ; P
    RAM_VERSION_LL = $01 ; v1.0

	; sys regs
    SYSTEM_CORE = $00
	SELECT_MEM  = $00    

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
    AINU_AINV_RAW_VAL_ADDR_L   = $85
    AINU_AINV_RAW_VAL_ADDR_H   = $00
    AIN_AINW_RAW_VAL_ADDR_L    = $86
    AIN_AINW_RAW_VAL_ADDR_H    = $00
    
    ; dataMem
    SD_SETUP      = $C0
    AIN_SETUP     = $C1
    SD_DIR_VAL    = $C2
    SD_ADDR_L     = $C3
    SD_ADDR_H_RD  = $C4
    SD_ADDR_H_WR  = $C5
    SD_SHIFT_MASK = $C6
    
    SD_VALUE_LL = $D0
    SD_VALUE_LH = $D1
    SD_VALUE_HL = $D2
    SD_VALUE_HH = $D3
    SD_AKKU_LL  = $D4
    SD_AKKU_LH  = $D5
    SD_AKKU_HL  = $D6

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
    JC SD_READOUT   ; if [31:26] == x6
    LDI $1C, r0 
    COMP EQ  r0, r7
    JC SD_PRELOAD   ; if [31:26] == x7
    LDI $10, r0 
    COMP EQ  r0, r7
    JC SD_START     ; if [31:26] == x4
    LDI $14, r0 
    COMP EQ  r0, r7
    JC SD_START     ; if [31:26] == x5 => 8bit akku only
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
;             [15:12]: SD_VAL_OUT_MASK which bytes to be used  (r3 at SD_PRELOAD/SD_READOUT)
;                      (if =0 => old byte will be kept)               
; ******************
; replies:
; response1      = target register preload (or readOut)
; response2[23:0]= AkkuPreLoad             (or readOut)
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

    TEST0 4, r3        ; lsByte not used?
    CAND r2, r2, r6
    CAND r1, r1, r2
    CAND r0, r0, r1
    CLD RI_DATA_LL, r0 ; keep old value
    
    TEST0 5, r3        ; lsByte+1 not used?
    CAND r2, r2, r6
    CAND r1, r1, r2
    CLD RI_DATA_LH, r1 ; keep old value
    
    TEST0 6, r3        ; lsByte+2 not used?
    CAND r2, r2, r6
    CLD RI_DATA_HL, r2 ; keep old value
    
    TEST0 7, r3        ; lsByte+3 not used?
    CLD RI_DATA_HH, r6 ; keep old value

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
; cmd       = [31:28]: 0x1                                     (r5 at SD_START)
;                [27]: '0                                      (r5 at SD_START)
;                [26]: =1 => 8bit akku only                    (r5 at SD_START)
;             [25:24]: SD_VAL_OUT_ADDR                         (r5 at SD_START)
;             [23:16]: SD_VAL_OUT_ADDR                         (r4 at SD_START)
;             [15:12]: SD_VAL_OUT_MASK which bytes to be used  (r3 at SD_START)
;                       (if =0 => old byte will be kept)               
;             [11: 7]: AnalogInGearShift                        (r3/r2 at SD_START)
;                 [6]: enable AIN gear options                  (r2 at SD_START)
;                 [5]: enable Gear3 Selection Option            (r2 at SD_START)
;                 [4]: enable Gear2 Selection Option            (r2 at SD_START)
;             [ 3: 2]: enable Dir  In (0->3): off/in0/in1/dirIn (r2 at SD_START)
;             [ 1: 0]: enable Step In (0->3): off/in0/in1/dirIn (r2 at SD_START)
; response1 = Gear1, if enabled and [(in[1:0] = 00) or (        AIN < 12288)]
; response2 = Gear2, if enabled and [(in[1:0] = x1) or (12287 < AIN < 24576)]
; response3 = Gear3, if enabled and [(in[1:0] = 10) or (24575 < AIN        )]
; ******************
; Digital gear selection options:
; [6]=0:
;   [5]=1: DIRECT_IN[1] as selection signal for Gear3 enabled
;   [4]=1: DIRECT_IN[1] as selection signal for Gear2 enabled
; ******************
; Analog gear selection options:
; [6]=1:
;   [5:4]=11: AIN value only defines which GearFactor (1...3) is used
;   else    : AIN value defines directly GearFactor incl. AnalogGearFactorShift: gearFactor (s8.24) = AIN << AnalogGearFactorShift
; *****************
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

    LDI  $55, r4
    ST REPLY0_DATA_HH, r4 ; show activity

    ; AIN_SETUP:
    ; [7]: analog only for gear selection
    ; [6]: shift analog value by 0 bytes
    ; [5]: shift analog value by 0 bits
    ; [4]: shift analog value by 2 bytes
    ; [3]: shift analog value by 1 byte 
    ; [2]: shift analog value by 4 bits 
    ; [1]: shift analog value by 2 bits 
    ; [0]: shift analog value by 1 bit  
    LDI $0F, r4
    AND  r3, r4, r7
    ROL   1, r7, r7
    TEST1 7, r2
    CSET  0, r7, r7 

    TEST0  4, r7
    CTEST0 3, r7
    CSET   6, r7,  r7 

    TEST0  2, r7
    CTEST0 1, r7
    CTEST0 0, r7
    CSET   5, r7,  r7 

    TEST1  5, r2
    CTEST1 4, r2
    CSET   7, r7,  r7 
    ST AIN_SETUP, r7 

SD_START_SHIFT_MASK: ; output shift mask
    ROL  4, r3, r3
    AND r4, r3, r3
    ST SD_SHIFT_MASK, r3
    
SD_START_SETUP:    
    ; SD_SETUP: 
    ; [0]: stp=in0
    ; [1]: stp=in1, else stp=dirIn
    ; [2]: dir=in0
    ; [3]: dir=in1
    ; [4]: dir=dirIn, else noDir
    ; [5]: gearSelect with in0
    ; [6]: gearSelect with in1
    ; [7]: gearSelect with analogIn
    ; if no gearSelect is enabled, only reply1 is gear
    TEST0  0, r2
    CTEST0 1, r2
    JC REGULAR_END ; stpSetup=00: invalid => no step input selected => end
    
    LDI  $00, r7 ; stp=dirIn
    ; stp=in0
    TEST1  0, r2
    CTEST0 1, r2
    CSET   0, r7, r7
    ; stp=in1
    TEST1  1, r2
    CTEST0 0, r2
    CSET   1, r7, r7

SD_START_SETUP_DIR_SELECT:
    ; dir=dirIn
    TEST1  2, r2
    CTEST1 3, r2
    CSET   4, r7, r7
    JC SD_START_SETUP_GEAR_SELECT
    ; dir=in0
    TEST1  2, r2
    CSET   2, r7, r7
    ; dir=in1
    TEST1  3, r2
    CSET   3, r7, r7
    
SD_START_SETUP_GEAR_SELECT:
    ; analog input enabled
    TEST1  6, r2
    CSET   7, r7, r7 
    JC SD_START_SETUP_FAST_SELECT
    ; gearSelect with in0
    TEST1  4, r2
    CSET   5, r7, r7
    ; gearSelect with in1
    TEST1  5, r2
    CSET   6, r7, r7

SD_START_SETUP_FAST_SELECT:
    ST SD_SETUP, r7
    LDI $02, r0
    ST  DIRECT_IN2_SLCT, r0 ; direct2 = dir_in
    LDI $8C, r0
    ST  DIRECT_OUT_SLCT, r0 ; direct_out = $80 => direct_out3 = cmdVsReply flag => can be used as INTR, out1 =off for potential in1 at ENC_B
    
    LDI $11, r0 
    COMP EQ  r0, r7  ; stp=in0/dir=dirIn with no gearSelection
    JC SD_FAST_SELECT
    LDI $12, r0 
    COMP EQ  r0, r7  ; stp=in1/dir=dirIn with no gearSelection
    JC SD_FAST_SELECT
    LDI $09, r0 
    COMP EQ  r0, r7  ; stp=in0/dir=in1 with no gearSelection
    JC SD_FAST_SELECT
    LDI $06, r0 
    COMP EQ  r0, r7  ; stp=in1/dir=in0 with no gearSelection
    JC SD_FAST_SELECT
    JA SD_RESTART_LOOP ; generic loop => max. 0.5 MHz step input rate
    
SD_FAST_SELECT: 
    LD SD_ADDR_L , r2 ; prep lower rd/wr addr which is defined permanently for the faster loops
    LD SD_AKKU_HL, r1 ; keep akku value (only relevant for _AKKU8BIT_ variants)
    ST RI_ADDR_L , r2 
    
    TEST1 2, r5         ; 8bit akku only variant?
    JC SD_FASTER_SELECT 
    
    TEST1  0, r7
    CTEST1 4, r7
    JC SD_IN0_DIR_CHECK_STEP ; stp at in0, dir at dirIn, only 1 gear ? => max. 0.75 MHz step input rate
    TEST1  0, r7
    JC SD_IN0_IN1_CHECK_STEP ; stp at in0, dir at in1  , only 1 gear ? => max. 0.75 MHz step input rate
    TEST1  4, r7
    JC SD_IN1_DIR_CHECK_STEP ; stp at in1, dir at dirIn, only 1 gear ? => max. 0.75 MHz step input rate
    JA SD_IN1_IN0_CHECK_STEP ; stp at in1, dir at in0  , only 1 gear ? => max. 0.75 MHz step input rate

SD_FASTER_SELECT: 
    LD SD_SHIFT_MASK, r0 ; prep/keep mask setup (only relevant for _AKKU8BIT_ variants)

    TEST1  0, r7
    CTEST1 4, r7
    JC SD_IN0_DIR_AKKU8BIT_CHECK_STEP ; stp at in0, dir at dirIn, only 1 gear with only 8 digits? => max. 1.0 MHz step input rate
    TEST1  0, r7
    JC SD_IN0_IN1_AKKU8BIT_CHECK_STEP ; stp at in0, dir at in1  , only 1 gear with only 8 digits? => max. 1.0 MHz step input rate
    TEST1  4, r7
    JC SD_IN1_DIR_AKKU8BIT_CHECK_STEP ; stp at in1, dir at dirIn, only 1 gear with only 8 digits? => max. 1.0 MHz step input rate
    JA SD_IN1_IN0_AKKU8BIT_CHECK_STEP ; stp at in1, dir at in0  , only 1 gear with only 8 digits? => max. 1.0 MHz step input rate
 
;***********************************************************
;****complete generic loop, max 500 kHz stepIn freq ********
;***********************************************************
; r7 still =SD_SETUP
SD_CHECK_STEP_IN0:
    WAIT0SF  0, 0          ; STP=0 before to detect rising edge
    WAIT1SF  0, 0          ; STP detected at in[0] ?
    TEST1    3, r7         ; DIR at in[1] ? 
    CSHLI WAIT0SF 7, r6, 1 ; 7=noWait, dir at in[1], shift dir value to lsb
    JFA   SD_CALC_START
    TEST1    4, r7         ; DIR at in[2]=dirIn ? 
    CSHLI WAIT0SF 7, r6, 2 ; 7=noWait, dir at dirIn, shift dir value to lsb
    
SD_CHECK_STEP_IN1:
    WAIT0SF  1, 0          ; STP=0 before to detect rising edge
    WAIT1SF  1, 0          ; STP detected at in[1] ?
    TEST1    2, r7         ; DIR at in[0] ? 
    CSHLI WAIT0SF 7, r6, 0 ; 7=noWait, dir at in[0], shift dir value to lsb
    JFA   SD_CALC_START
    TEST1    4, r7         ; DIR at in[2]=dirIn ? 
    CSHLI WAIT0SF 7, r6, 2 ; 7=noWait, dir at dirIn, shift dir value to lsb
    
SD_CHECK_STEP_DIR:
    WAIT0SF  2, 0          ; STP=0 before to detect rising edge
    WAIT1SF  2, 0          ; STP detected at in[2] = dirIn ?
    TEST1    2, r7         ; DIR at in[0] ? 
    CSHLI WAIT0SF 7, r6, 0 ; 7=noWait, dir at in[0], shift dir value to lsb
    ;JFA   SD_CALC_START
    TEST1    3, r7         ; DIR at in[1] ? 
    CSHLI WAIT0SF 7, r6, 1 ; 7=noWait, dir at in[1], shift dir value to lsb

SD_CALC_START: ; chk for abort and store dir value
    LDI AIN_AINW_RAW_VAL_ADDR_L, r0
    LDI AIN_AINW_RAW_VAL_ADDR_H, r1 
    ST  RI_ADDR_L, r0
    ST  RI_ADDR_H, r1    ; trigger read for analog eval

    LD REPLY0_DATA_HH, r0
    ST SD_DIR_VAL    , r6
    DEC r0, r0           ; abort if reply0 msByte==0
    JC  REGULAR_END
    
    TEST0 7, r7          ; analogIn in any kind NOT involved?
    JC SD_GEAR_SELECT

SD_ANALOG: ; analogIn in any kind involved
    
    ; no need for it as read triggered at SD_CALC_START
    ;LDI   RI_STATUS, r0
    ;WAIT1 RI_STATUS_REQ_FINISHED, r0      

    ; AIN at [31:16]
    ; => analog value at {r5, r4}
    LD RI_DATA_HH, r5
    LD RI_DATA_HL, r4
    TEST1 7, r5 ; neg. value?
    CLDI $0, r5 ; => clr to 0
    CLDI $0, r4
    
    ; AIN_SETUP:
    ; [7]: analog only for gear selection
    ; [6]: shift analog value by 0 bytes
    ; [5]: shift analog value by 0 bits
    ; [4]: shift analog value by 2 bytes
    ; [3]: shift analog value by 1 byte 
    ; [2]: shift analog value by 4 bits 
    ; [1]: shift analog value by 2 bits 
    ; [0]: shift analog value by 1 bit  
    LD AIN_SETUP, r0
    LDI $00, r7
    TEST1 7, r0 ; analog only for gearSelection?
    JFC SD_AIN_STEPS
    LDI $30, r2 ; only relevant for jump, but to save one clock cycle
    
    LDI $00, r6
    TEST1 6, r0 ; no byte shift?
    JC SD_ANALOG_SHIFT_BITS
    
    TEST1 4, r0 ; <<16?
    CAND r5, r5, r7
    CAND r4, r4, r6
    CLDI $0, r5
    CLDI $0, r4

    TEST1 3, r0 ; <<8?
    CAND r6, r6, r7
    CAND r5, r5, r6
    CAND r4, r4, r5
    CLDI $0, r4

SD_ANALOG_SHIFT_BITS:
    TEST1 5, r0 ; no bit shift?
    JC SD_RD_VAL_TRIGGER
    LDI $07, r2
    AND  r0, r2, r2
    
SD_ANALOG_SHIFT_BIT_BY_BIT: 
    DEC r2, r2
    JC SD_RD_VAL_TRIGGER
    ROL   1, r7, r7
    MOVB0 7, r6, r7 ; write msb of r6 to lsb of r7
    ROL   1, r6, r6
    MOVB0 7, r5, r6 ; write msb of r5 to lsb of r6
    ROL   1, r5, r5
    MOVB0 7, r4, r5 ; write msb of r4 to lsb of r5
    JFA SD_ANALOG_SHIFT_BIT_BY_BIT
    ROL   1, r4, r4
    CLR   0, r4, r4

SD_AIN_STEPS:
    ; if gear is not directly transferred by analog value, only higher byte relevant
    ;LDI    $30, r2
    COMP LT r5, r2 ; analog value < 12288
    JC SD_REPLY1
    LDI    $60, r2
    COMP LT r5, r2 ; analog value < 24576
    JC SD_REPLY2
    
SD_REPLY3: ; in[1]=1 or analog value > 24575
    LD REPLY3_DATA_LL, r4
    LD REPLY3_DATA_LH, r5
    JFA SD_RD_VAL_TRIGGER
    LD REPLY3_DATA_HL, r6
    LD REPLY3_DATA_HH, r7

SD_REPLY1: ; in[1:0]=0 or analog value < 12288
    LD REPLY1_DATA_LL, r4
    LD REPLY1_DATA_LH, r5
    JFA SD_RD_VAL_TRIGGER
    LD REPLY1_DATA_HL, r6
    LD REPLY1_DATA_HH, r7
    
SD_REPLY2: ; in[0]=1 or (12287 < analog value < 24576)
    LD REPLY2_DATA_LL, r4
    LD REPLY2_DATA_LH, r5
    JFA SD_RD_VAL_TRIGGER
    LD REPLY2_DATA_HL, r6
    LD REPLY2_DATA_HH, r7
    
SD_GEAR_SELECT:
    TEST1    5, r7 ; in[0] as gearSelection bit enabled?
    CSFTEST1 0, 0  ; in[0]=1?
    JC SD_REPLY2
    TEST1    6, r7 ; in[1] as gearSelection bit enabled?
    CSFTEST1 0, 1  ; in[1]=1?
    JC SD_REPLY3
    JA SD_REPLY1

SD_RD_VAL_TRIGGER:      ; readout of target reg
    LD SD_DIR_VAL  , r3
    LD SD_ADDR_L   , r0 ; prep write to addr by reading out first
    LD SD_ADDR_H_RD, r1 ; prep write to addr by reading out first
    ST RI_ADDR_L, r0
    ST RI_ADDR_H, r1    ; trigger read of store addr to keep values that are masked for outValues
    
SD_AKKU: ; r7...r4 contains gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    LD SD_AKKU_HL, r2
    TEST1 0, r3
    JFC SD_AKKU_SUB
    LD SD_AKKU_LL, r0
    LD SD_AKKU_LH, r1

SD_AKKU_ADD: ; akkumulate pos. gearFactor
    ADD  r2, r6, r6
    CINC r7, r7
    ADD  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    ADD  r0, r4, r4
    CINC r5, r5
    JFA  SD_STORE_AKKU
    CINC r6, r6
    CINC r7, r7 ; this represents signed overflow that must be added to target value

SD_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r0, r4, r4
    CINC r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r2, r6, r6
    CINC r7, r7     
    LDI $00, r3
    SUB  r3, r7, r7 ; this represents signed overflow that must be added to target value
    
SD_STORE_AKKU:
    ST SD_AKKU_LL, r4
    ST SD_AKKU_LH, r5
    ST SD_AKKU_HL, r6
SD_ADAPT_TARGET:
    LDI  $00, r6 ; sign extension 0x00 or 0xff
    TEST1  7, r7 
    CLDI $FF, r6 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    LD SD_SHIFT_MASK, r0 ; prep shft
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
SD_SHIFT:
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_WRITE_VAL:    
    LD SD_ADDR_L   , r0 ; write addr l
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    ST RI_DATA_HH, r5
    ST RI_ADDR_L , r0 
    LD SD_SETUP  , r7 ; prep for restart loop
    ST RI_ADDR_H , r1 ; trigger write
    
SD_RESTART_LOOP:
    LDI $00, r6 ; prepare dirInput (if no DIR input is selected, it must be 0 then!)
    TEST1 0, r7
    JC SD_CHECK_STEP_IN0
    TEST1 1, r7
    JC SD_CHECK_STEP_IN1
    JA SD_CHECK_STEP_DIR

;********************************************************************
;*** just 1 gear, STP at in0, DIR at DIR, 0.75 MHz stepInputFreq ****
;********************************************************************

SD_IN0_DIR_CHECK_STEP:
    WAIT0SF 0, 0          ; STP=0 before to detect rising edge
    WAIT1SF 0, 0          ; STP detected at in[0] ?
    SHLI WAIT0SF 7, r3, 2 ; 7=noWait, dir at dirIn=in[2], shift dir value to lsb

SD_IN0_DIR_REPLY0: ; chk for abort and trigger target read
    LD  REPLY0_DATA_HH, r7
    LD  SD_ADDR_H_RD  , r2   ; prep write to addr by reading out first addr hByte
    DEC r7, r7               ; abort if reply0 msByte==0
    JC  REGULAR_END
    ST  RI_ADDR_H, r2        ; trigger readout of target reg (optionally to keep values that are masked for outValues)
    
SD_IN0_DIR_REPLY1: ; get gear value, it is only one
    LD REPLY1_DATA_LL, r4
    LD REPLY1_DATA_LH, r5
    LD REPLY1_DATA_HL, r6
    LD REPLY1_DATA_HH, r7
    
SD_IN0_DIR_AKKU: ; r7...r4 contains gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    LD SD_AKKU_HL, r2
    TEST1 0, r3
    JFC SD_IN0_DIR_AKKU_SUB ; chk dir => sub or add               
    LD  SD_AKKU_LL, r0
    LD  SD_AKKU_LH, r1

SD_IN0_DIR_AKKU_ADD:  ; akkumulate pos. gearFactor
    ADD  r2, r6, r6
    CINC r7, r7
    ADD  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    ADD  r0, r4, r4
    CINC r5, r5
    JFA  SD_IN0_DIR_STORE_AKKU
    CINC r6, r6
    CINC r7, r7       ; this represents signed overflow that must be added to target value

SD_IN0_DIR_AKKU_SUB:  ; akkumulate neg. gearFactor
    SUB  r0, r4, r4
    CINC r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r2, r6, r6
    CINC r7, r7      
    LDI $00, r3
    SUB  r3, r7, r7  ; this represents signed overflow that must be added to target value

SD_IN0_DIR_STORE_AKKU:26
    ST SD_AKKU_LL, r4
    ST SD_AKKU_LH, r5
    ST SD_AKKU_HL, r6
SD_IN0_DIR_ADAPT_TARGET:
    LDI  $00, r6 ; sign extension 0x00 or 0xff
    TEST1  7, r7 
    CLDI $FF, r6 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    LD SD_SHIFT_MASK, r0 ; prep shft
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
SD_IN0_DIR_SHIFT: 
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_IN0_DIR_WRITE_VAL:    
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    JFA SD_IN0_DIR_CHECK_STEP
    ST RI_DATA_HH, r5
    ST RI_ADDR_H , r1 ; trigger write

;***************************************************************************************
;*** just 1 gear (8 bits akku depth only), STP at in0, DIR at DIR, 1MHz stepInputFreq **
;***************************************************************************************
; r1 contains SD_AKKU_HL    permanently
; r0 contains SD_SHIFT_MASK permanently


SD_IN0_DIR_AKKU8BIT_CHECK_STEP:
    WAIT0SF 0, 0          ; STP=0 before to detect rising edge
    WAIT1SF 0, 0          ; STP detected at in[0] ?
    SHLI WAIT0SF 7, r3, 2 ; 7=noWait, dir at dirIn=in[2], shift dir value to lsb

SD_IN0_DIR_AKKU8BIT_REPLY0: ; just 1 gear with 8 digits and check if abort
    LD  REPLY0_DATA_HH, r7
    LD  SD_ADDR_H_RD  , r2  ; prep write to addr by reading out first addr hByte
    DEC r7, r7              ; abort if reply0 msByte==0
    JC  REGULAR_END
    ST  RI_ADDR_H, r2        ; trigger readout of target reg (optionally to keep values that are masked for outValues)

SD_IN0_DIR_AKKU8BIT_AKKU: ; r7...r6 load gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    TEST1  0, r3
    LDI  $00, r6 
    JFC SD_IN0_DIR_AKKU8BIT_AKKU_SUB
    LD REPLY1_DATA_HL, r3
    LD REPLY1_DATA_HH, r7

SD_IN0_DIR_AKKU8BIT_AKKU_ADD: ; akkumulate pos. gearFactor
    JFA SD_IN0_DIR_AKKU8BIT_ADAPT_TARGET
    ADD  r1, r3, r1
    CINC r7, r7      ; this represents signed overflow that must be added to target value 

SD_IN0_DIR_AKKU8BIT_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r1, r3, r1
    CINC r7, r7      ; this represents signed overflow that must be added to target value
    SUB  r6, r7, r7
    
SD_IN0_DIR_AKKU8BIT_ADAPT_TARGET:
    ST SD_AKKU_HL, r1 ; optional, todo: can be removed
    TEST1  7, r7 ; sign extension 0x00 or 0xff
    CLDI $FF, r6 
    
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
SD_IN0_DIR_AKKU8BIT_SHIFT:; r0 contains always mask setup
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_IN0_DIR_AKKU8BIT_WRITE_VAL:    
    LD SD_ADDR_H_WR, r7 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    JFA SD_IN0_DIR_AKKU8BIT_CHECK_STEP
    ST RI_DATA_HH, r5
    ST RI_ADDR_H , r7 ; trigger write


;********************************************************************
;*** just 1 gear, STP at in1, DIR at DIR, 0.75 MHz stepInputFreq ****
;********************************************************************

SD_IN1_DIR_CHECK_STEP:
    WAIT0SF 1, 0          ; STP=0 before to detect rising edge
    WAIT1SF 1, 0          ; STP detected at in[1] ?
    SHLI WAIT0SF 7, r3, 2 ; 7=noWait, dir at dirIn=in[2], shift dir value to lsb

SD_IN1_DIR_REPLY0: ; chk for abort and trigger target read
    LD  REPLY0_DATA_HH, r7
    LD  SD_ADDR_H_RD  , r2   ; prep write to addr by reading out first addr hByte
    DEC r7, r7               ; abort if reply0 msByte==0
    JC  REGULAR_END
    ST  RI_ADDR_H, r2        ; trigger readout of target reg (optionally to keep values that are masked for outValues)
    
SD_IN1_DIR_REPLY1: ; get gear value, it is only one
    LD REPLY1_DATA_LL, r4
    LD REPLY1_DATA_LH, r5
    LD REPLY1_DATA_HL, r6
    LD REPLY1_DATA_HH, r7
    
SD_IN1_DIR_AKKU: ; r7...r4 contains gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    LD SD_AKKU_HL, r2
    TEST1 0, r3
    JFC SD_IN1_DIR_AKKU_SUB ; chk dir => sub or add               
    LD  SD_AKKU_LL, r0
    LD  SD_AKKU_LH, r1

SD_IN1_DIR_AKKU_ADD:  ; akkumulate pos. gearFactor
    ADD  r2, r6, r6
    CINC r7, r7
    ADD  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    ADD  r0, r4, r4
    CINC r5, r5
    JFA  SD_IN1_DIR_STORE_AKKU
    CINC r6, r6
    CINC r7, r7       ; this represents signed overflow that must be added to target value

SD_IN1_DIR_AKKU_SUB:  ; akkumulate neg. gearFactor
    SUB  r0, r4, r4
    CINC r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r2, r6, r6
    CINC r7, r7       
    LDI $00, r3
    SUB  r3, r7, r7 ; this represents signed overflow that must be added to target value
    
SD_IN1_DIR_STORE_AKKU:26
    ST SD_AKKU_LL, r4
    ST SD_AKKU_LH, r5
    ST SD_AKKU_HL, r6
SD_IN1_DIR_ADAPT_TARGET:
    LDI  $00, r6 ; sign extension 0x00 or 0xff
    TEST1  7, r7 
    CLDI $FF, r6 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    LD SD_SHIFT_MASK, r0 ; prep shft
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
SD_IN1_DIR_SHIFT: 
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_IN1_DIR_WRITE_VAL:    
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    JFA SD_IN1_DIR_CHECK_STEP
    ST RI_DATA_HH, r5
    ST RI_ADDR_H , r1 ; trigger write

;***************************************************************************************
;*** just 1 gear (8 bits akku depth only), STP at in1, DIR at DIR, 1MHz stepInputFreq **
;***************************************************************************************
; r1 contains SD_AKKU_HL    permanently
; r0 contains SD_SHIFT_MASK permanently


SD_IN1_DIR_AKKU8BIT_CHECK_STEP:
    WAIT0SF 1, 0          ; STP=0 before to detect rising edge
    WAIT1SF 1, 0          ; STP detected at in[0] ?
    SHLI WAIT0SF 7, r3, 2 ; 7=noWait, dir at dirIn=in[2], shift dir value to lsb

SD_IN1_DIR_AKKU8BIT_REPLY0: ; just 1 gear with 8 digits and check if abort
    LD  REPLY0_DATA_HH, r7
    LD  SD_ADDR_H_RD  , r2  ; prep write to addr by reading out first addr hByte
    DEC r7, r7              ; abort if reply0 msByte==0
    JC  REGULAR_END
    ST  RI_ADDR_H, r2        ; trigger readout of target reg (optionally to keep values that are masked for outValues)

SD_IN1_DIR_AKKU8BIT_AKKU: ; r7...r6 load gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    TEST1  0, r3
    LDI  $00, r6 
    JFC SD_IN1_DIR_AKKU8BIT_AKKU_SUB
    LD REPLY1_DATA_HL, r3
    LD REPLY1_DATA_HH, r7

SD_IN1_DIR_AKKU8BIT_AKKU_ADD: ; akkumulate pos. gearFactor
    JFA SD_IN1_DIR_AKKU8BIT_ADAPT_TARGET
    ADD  r1, r3, r1
    CINC r7, r7      ; this represents signed overflow that must be added to target value 

SD_IN1_DIR_AKKU8BIT_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r1, r3, r1
    CINC r7, r7      ; this represents signed overflow that must be added to target value
    SUB  r6, r7, r7
    
SD_IN1_DIR_AKKU8BIT_ADAPT_TARGET:
    ST SD_AKKU_HL, r1 ; optional, todo: can be removed
    TEST1  7, r7 ; sign extension 0x00 or 0xff
    CLDI $FF, r6 
    
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
SD_IN1_DIR_AKKU8BIT_SHIFT:; r0 contains always mask setup
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_IN1_DIR_AKKU8BIT_WRITE_VAL:    
    LD SD_ADDR_H_WR, r7 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    JFA SD_IN1_DIR_AKKU8BIT_CHECK_STEP
    ST RI_DATA_HH, r5
    ST RI_ADDR_H , r7 ; trigger write

;********************************************************************
;*** just 1 gear, STP at in0, DIR at in1, 0.75 MHz stepInputFreq ****
;********************************************************************

SD_IN0_IN1_CHECK_STEP:
    WAIT0SF 0, 0          ; STP=0 before to detect rising edge
    WAIT1SF 0, 0          ; STP detected at in[0] ?
    SHLI WAIT0SF 7, r3, 1 ; 7=noWait, dir at in[1], shift dir value to lsb

SD_IN0_IN1_REPLY0: ; chk for abort and trigger target read
    LD  REPLY0_DATA_HH, r7
    LD  SD_ADDR_H_RD  , r2   ; prep write to addr by reading out first addr hByte
    DEC r7, r7               ; abort if reply0 msByte==0
    JC  REGULAR_END
    ST  RI_ADDR_H, r2        ; trigger readout of target reg (optionally to keep values that are masked for outValues)
    
SD_IN0_IN1_REPLY1: ; get gear value, it is only one
    LD REPLY1_DATA_LL, r4
    LD REPLY1_DATA_LH, r5
    LD REPLY1_DATA_HL, r6
    LD REPLY1_DATA_HH, r7
    
SD_IN0_IN1_AKKU: ; r7...r4 contains gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    LD SD_AKKU_HL, r2
    TEST1 0, r3
    JFC SD_IN0_IN1_AKKU_SUB ; chk dir => sub or add               
    LD  SD_AKKU_LL, r0
    LD  SD_AKKU_LH, r1

SD_IN0_IN1_AKKU_ADD:  ; akkumulate pos. gearFactor
    ADD  r2, r6, r6
    CINC r7, r7
    ADD  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    ADD  r0, r4, r4
    CINC r5, r5
    JFA  SD_IN0_IN1_STORE_AKKU
    CINC r6, r6
    CINC r7, r7       ; this represents signed overflow that must be added to target value

SD_IN0_IN1_AKKU_SUB:  ; akkumulate neg. gearFactor
    SUB  r0, r4, r4
    CINC r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r2, r6, r6
    CINC r7, r7       
    LDI $00, r3
    SUB  r3, r7, r7 ; this represents signed overflow that must be added to target value
    
SD_IN0_IN1_STORE_AKKU:26
    ST SD_AKKU_LL, r4
    ST SD_AKKU_LH, r5
    ST SD_AKKU_HL, r6
SD_IN0_IN1_ADAPT_TARGET:
    LDI  $00, r6 ; sign extension 0x00 or 0xff
    TEST1  7, r7 
    CLDI $FF, r6 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    LD SD_SHIFT_MASK, r0 ; prep shft
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
SD_IN0_IN1_SHIFT: 
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_IN0_IN1_WRITE_VAL:    
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    JFA SD_IN0_IN1_CHECK_STEP
    ST RI_DATA_HH, r5
    ST RI_ADDR_H , r1 ; trigger write

;***************************************************************************************
;*** just 1 gear (8 bits akku depth only), STP at in0, DIR at DIR, 1MHz stepInputFreq **
;***************************************************************************************
; r1 contains SD_AKKU_HL    permanently
; r0 contains SD_SHIFT_MASK permanently


SD_IN0_IN1_AKKU8BIT_CHECK_STEP:
    WAIT0SF 0, 0          ; STP=0 before to detect rising edge
    WAIT1SF 0, 0          ; STP detected at in[0] ?
    SHLI WAIT0SF 7, r3, 1 ; 7=noWait, dir at in[1], shift dir value to lsb

SD_IN0_IN1_AKKU8BIT_REPLY0: ; just 1 gear with 8 digits and check if abort
    LD  REPLY0_DATA_HH, r7
    LD  SD_ADDR_H_RD  , r2  ; prep write to addr by reading out first addr hByte
    DEC r7, r7              ; abort if reply0 msByte==0
    JC  REGULAR_END
    ST  RI_ADDR_H, r2        ; trigger readout of target reg (optionally to keep values that are masked for outValues)

SD_IN0_IN1_AKKU8BIT_AKKU: ; r7...r6 load gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    TEST1  0, r3
    LDI  $00, r6 
    JFC SD_IN0_IN1_AKKU8BIT_AKKU_SUB
    LD REPLY1_DATA_HL, r3
    LD REPLY1_DATA_HH, r7

SD_IN0_IN1_AKKU8BIT_AKKU_ADD: ; akkumulate pos. gearFactor
    JFA SD_IN0_IN1_AKKU8BIT_ADAPT_TARGET
    ADD  r1, r3, r1
    CINC r7, r7      ; this represents signed overflow that must be added to target value 

SD_IN0_IN1_AKKU8BIT_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r1, r3, r1
    CINC r7, r7      ; this represents signed overflow that must be added to target value
    SUB  r6, r7, r7
    
SD_IN0_IN1_AKKU8BIT_ADAPT_TARGET:
    ST SD_AKKU_HL, r1 ; optional, todo: can be removed
    TEST1  7, r7 ; sign extension 0x00 or 0xff
    CLDI $FF, r6 
    
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
SD_IN0_IN1_AKKU8BIT_SHIFT:; r0 contains always mask setup
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_IN0_IN1_AKKU8BIT_WRITE_VAL:    
    LD SD_ADDR_H_WR, r7 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    JFA SD_IN0_IN1_AKKU8BIT_CHECK_STEP
    ST RI_DATA_HH, r5
    ST RI_ADDR_H , r7 ; trigger write


;********************************************************************
;*** just 1 gear, STP at in1, DIR at in0, 0.75 MHz stepInputFreq ****
;********************************************************************

SD_IN1_IN0_CHECK_STEP:
    WAIT0SF 1, 0          ; STP=0 before to detect rising edge
    WAIT1SF 1, 0          ; STP detected at in[1] ?
    SHLI WAIT0SF 7, r3, 0 ; 7=noWait, dir at in[0], shift dir value to lsb

SD_IN1_IN0_REPLY0: ; chk for abort and trigger target read
    LD  REPLY0_DATA_HH, r7
    LD  SD_ADDR_H_RD  , r2   ; prep write to addr by reading out first addr hByte
    DEC r7, r7               ; abort if reply0 msByte==0
    JC  REGULAR_END
    ST  RI_ADDR_H, r2        ; trigger readout of target reg (optionally to keep values that are masked for outValues)
    
SD_IN1_IN0_REPLY1: ; get gear value, it is only one
    LD REPLY1_DATA_LL, r4
    LD REPLY1_DATA_LH, r5
    LD REPLY1_DATA_HL, r6
    LD REPLY1_DATA_HH, r7
    
SD_IN1_IN0_AKKU: ; r7...r4 contains gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    LD SD_AKKU_HL, r2
    TEST1 0, r3
    JFC SD_IN1_IN0_AKKU_SUB ; chk dir => sub or add               
    LD  SD_AKKU_LL, r0
    LD  SD_AKKU_LH, r1
    
SD_IN1_IN0_AKKU_ADD:  ; akkumulate pos. gearFactor
    ADD  r2, r6, r6
    CINC r7, r7
    ADD  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    ADD  r0, r4, r4
    CINC r5, r5
    JFA  SD_IN1_IN0_STORE_AKKU
    CINC r6, r6
    CINC r7, r7       ; this represents signed overflow that must be added to target value

SD_IN1_IN0_AKKU_SUB:  ; akkumulate neg. gearFactor
    SUB  r0, r4, r4
    CINC r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r1, r5, r5
    CINC r6, r6
    CINC r7, r7
    SUB  r2, r6, r6
    CINC r7, r7       
    LDI $00, r3
    SUB  r3, r7, r7 ; this represents signed overflow that must be added to target value

SD_IN1_IN0_STORE_AKKU:
    ST SD_AKKU_LL, r4
    ST SD_AKKU_LH, r5
    ST SD_AKKU_HL, r6
SD_IN1_IN0_ADAPT_TARGET:
    LDI  $00, r6 ; sign extension 0x00 or 0xff
    TEST1  7, r7 
    CLDI $FF, r6 
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    LD SD_SHIFT_MASK, r0 ; prep shft
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5

SD_IN1_IN0_SHIFT: 
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_IN1_IN0_WRITE_VAL:    
    LD SD_ADDR_H_WR, r1 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    JFA SD_IN1_IN0_CHECK_STEP
    ST RI_DATA_HH, r5
    ST RI_ADDR_H , r1 ; trigger write

;***************************************************************************************
;*** just 1 gear (8 bits akku depth only), STP at in1, DIR at in0, 1MHz stepInputFreq **
;***************************************************************************************
; r1 contains SD_AKKU_HL    permanently
; r0 contains SD_SHIFT_MASK permanently


SD_IN1_IN0_AKKU8BIT_CHECK_STEP:
    WAIT0SF 1, 0          ; STP=0 before to detect rising edge
    WAIT1SF 1, 0          ; STP detected at in[0] ?
    SHLI WAIT0SF 7, r3, 0 ; 7=noWait, dir at in[0], shift dir value to lsb

SD_IN1_IN0_AKKU8BIT_REPLY0: ; just 1 gear with 8 digits and check if abort
    LD  REPLY0_DATA_HH, r7
    LD  SD_ADDR_H_RD  , r2  ; prep write to addr by reading out first addr hByte
    DEC r7, r7              ; abort if reply0 msByte==0
    JC  REGULAR_END
    ST  RI_ADDR_H, r2        ; trigger readout of target reg (optionally to keep values that are masked for outValues)

SD_IN1_IN0_AKKU8BIT_AKKU: ; r7...r6 load gearfactor, r3 dirVal, if dirVal=1, gearfactor must be subtracted, else added
    TEST1  0, r3
    LDI  $00, r6 
    JFC SD_IN1_IN0_AKKU8BIT_AKKU_SUB
    LD REPLY1_DATA_HL, r3
    LD REPLY1_DATA_HH, r7

SD_IN1_IN0_AKKU8BIT_AKKU_ADD: ; akkumulate pos. gearFactor
    JFA SD_IN1_IN0_AKKU8BIT_ADAPT_TARGET
    ADD  r1, r3, r1
    CINC r7, r7      ; this represents signed overflow that must be added to target value 

SD_IN1_IN0_AKKU8BIT_AKKU_SUB: ; akkumulate neg. gearFactor
    SUB  r1, r3, r1
    CINC r7, r7      ; this represents signed overflow that must be added to target value
    SUB  r6, r7, r7
    
SD_IN1_IN0_AKKU8BIT_ADAPT_TARGET:
    ST SD_AKKU_HL, r1 ; optional, todo: can be removed
    TEST1  7, r7 ; sign extension 0x00 or 0xff
    CLDI $FF, r6 
    
    LD SD_VALUE_LL, r2
    LD SD_VALUE_LH, r3
    LD SD_VALUE_HL, r4
    LD SD_VALUE_HH, r5
    
    ADD  r7, r2, r2
    CINC r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r3, r3
    CINC r4, r4
    CINC r5, r5
    ADD  r6, r4, r4
    CINC r5, r5
    ADD  r6, r5, r5
    
    ST SD_VALUE_LL, r2
    ST SD_VALUE_LH, r3
    ST SD_VALUE_HL, r4
    ST SD_VALUE_HH, r5
SD_IN1_IN0_AKKU8BIT_SHIFT:; r0 contains always mask setup
    TEST0 0, r0        ; lsByte not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CAND r2, r2, r3
    CLD RI_DATA_LL, r2 ; keep old value
    
    TEST0 1, r0        ; lsByte+1 not used?
    CAND r4, r4, r5
    CAND r3, r3, r4
    CLD RI_DATA_LH, r3 ; keep old value
    
    TEST0 2, r0        ; lsByte+2 not used?
    CAND r4, r4, r5
    CLD RI_DATA_HL, r4 ; keep old value
    
    TEST0 3, r0        ; lsByte+3 not used?
    CLD RI_DATA_HH, r5 ; keep old value
    
SD_IN1_IN0_AKKU8BIT_WRITE_VAL:    
    LD SD_ADDR_H_WR, r7 ; write addr h (msBit =1!)
    ST RI_DATA_LL, r2
    ST RI_DATA_LH, r3
    ST RI_DATA_HL, r4
    JFA SD_IN1_IN0_AKKU8BIT_CHECK_STEP
    ST RI_DATA_HH, r5
    ST RI_ADDR_H , r7 ; trigger write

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


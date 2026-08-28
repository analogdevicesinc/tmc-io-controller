;*******************************************************************************
;* Copyright © 2026 Analog Devices, Inc.
;*******************************************************************************

; TMC6460 IO controller, encoder angle filter support

    RAM_VERSION_HH = $50 ; P
    RAM_VERSION_HL = $48 ; H
    RAM_VERSION_LH = $49 ; I
    RAM_VERSION_LL = $01 ; v1.0

	; sys regs
    SYSTEM_CORE = $00
	SELECT_MEM  = $00    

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

    ; reg addr
    IOC_COMMAND_H    = $03
    IOC_COMMAND_L    = $81
    PHI_EXT_A_ADDR_H = $02
    PHI_EXT_A_ADDR_L = $4D
    PHI_EXT_B_ADDR_H = $02
    PHI_EXT_B_ADDR_L = $4E
    ANA_PHI_ADDR_H   = $03
    ANA_PHI_ADDR_L   = $09

    ; Register interface access thing
    RI_DATA_LL = $50
    RI_DATA_LH = $51
    RI_DATA_HL = $52
    RI_DATA_HH = $53
    RI_ADDR_L  = $54
    RI_ADDR_H  = $55 ; bit 7 is write_not_read, writing this register triggers regmap access
    RI_STATUS  = $56
    RI_ADC_READ_OUT = $FF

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

    ; IOcontroller Accelerator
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

	; flags 
    REPLY0_PREPROCESS_HH = $67
    REPLY0_PROCESSING_HH = $55
    REPLY0_ERROR_HH      = $EE
	; data memory access unit (64 addresses in total)
    ADDR_ANA_ENC_TARGET_L = $C0
    DATA_ANA_PHI_LAST_H   = $C1
    DATA_MULTITURN_L      = $C2
    DATA_MULTITURN_H      = $C3
    DATA_MULTITURN_ERROR  = $C4
    REPLY0_VALID_HH       = $CF ; valid HH byte for to indicate valid response data with cmdVsReply0
    DATA_ACC_FILT_B0_LL   = $D0
    DATA_ACC_FILT_B0_LH   = $D1
    DATA_ACC_FILT_B0_HL   = $D2
    DATA_ACC_FILT_B1_LL   = $D3
    DATA_ACC_FILT_B1_LH   = $D4
    DATA_ACC_FILT_B1_HL   = $D5
    DATA_ACC_FILT_B2_LL   = $D6
    DATA_ACC_FILT_B2_LH   = $D7
    DATA_ACC_FILT_B2_HL   = $D8
    DATA_ACC_FILT_A1_LL   = $D9
    DATA_ACC_FILT_A1_LH   = $DA
    DATA_ACC_FILT_A1_HL   = $DB
    DATA_ACC_FILT_A2_LL   = $DC
    DATA_ACC_FILT_A2_LH   = $DD
    DATA_ACC_FILT_A2_HL   = $DE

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
    ST REPLY0_VALID_HH, r5
    
    LDI $F0, r0 
    AND  r5, r0, r7
    LDI $70, r0
    COMP NE  r0, r7
    JC NB_WAIT_CMD
    LDI $0F, r0 
    AND  r5, r0, r7
    LDI $00, r0
    COMP EQ  r0, r7
    JC BIQUAD_FILT_SETUP ; if [31:27] == x70
    LDI $0D, r0
    COMP EQ  r0, r7
    JC ANA_ENC_FILT      ; if [31:27] == x7D or 0x7E
    INC  r0, r0
    COMP EQ  r0, r7
    JC ANA_ENC_FILT      ; if [31:27] == x7D or 0x7E
    INC  r0, r0
    COMP EQ  r0, r7
    JC BIQUAD_PRESET_ONLY; if [31:27] == x7F: just biquad preset with any 4 byte value in reply1
    JA NB_WAIT_CMD       ; no valid command (0x7x) found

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

; biquad preset
; input and preset value given by {r7, r6, r5, r4}
; preset executed by setting a_1=a_2=b1_=b_1=0.0 and b_0=1.0
; and executing the biquad thrice
BIQUAD_PRESET_ONLY:      ; executed separate command/call: , reply1 with any predefined value
    LDI $00, r3          ; r3=0 to prevent all following cond. jumps
    LD REPLY1_DATA_LL, r4
    LD REPLY1_DATA_LH, r5
    LD REPLY1_DATA_HL, r6
    LD REPLY1_DATA_HH, r7

BIQUAD_PRESET: ; executed as jump from ANA_ENC_FILT to spare some cycles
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
    TEST1 0, r3
    JC ANA_ENC_PRE_GET_ANGLE
    
BIQUAD_PRESET_START: ; executed as separate jump from ANA_ENC_FILT to spare some cycles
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
    TEST1 0, r3
    JC ANA_ENC_WAIT_VALID
    RSUB
    NOP    
    NOP    

; Biquad Filter Input (cmd [31:24]: 0x7D or 0x7E)
; Setup filter conf before
; This loop will transfer ana_phi encoder data into 3rd biquad filter and writes the filter output value into the phi_ext_a (cmd=0x7D) or phi_ext_b (cmd=0x7E)register 
;
; Due to overflow at 0->65535->0, biquad input values uses the full -2^31...2^31-1 range by adding calculated multiturn values
; This limits the max revolution count to 2^16-1
; cmd[15:0] defines start value of multi_turn value 
; 
; Filter is preset at the beginning with x, x_n-1, x_n-2, y, y_n-1, y_n-2 to the current angle (+ optional defined preset multiturn value)
; Biquad is executed thrice to preload all values
ANA_ENC_FILT:
    LDI $0F, r0 
    AND  r5, r0, r7
    SET   6, r7, r7 ; set register addr to 0x24D (phi_ext_a) or 0x24E (phi_ext_b) 
    ST ADDR_ANA_ENC_TARGET_L, r7
    LDI  $20                , r0
    ST  DIRECT_IN2_SLCT     , r0 ; direct2 = ext_valid
    ST  DATA_MULTITURN_L    , r2
    ST  DATA_MULTITURN_H    , r3
    LDI $00                 , r0
    ST  DATA_MULTITURN_ERROR, r0
    LDI REPLY0_PREPROCESS_HH, r0
    ST  REPLY0_DATA_HH      , r0 ; indicate preset process

ANA_ENC_PRE_WAIT_VALID: ; check ADC.STATUS for adc_ext_valid =0 first, then =1 and then wait for ~48 clk cycles until ana_phi is calculated
    WAIT0SF $2, $0  ; wait for ext_valid == 0
    WAIT1SF $2, $0  ; wait for ext_valid == 1

    REP 8, 3 ; now wait for ~50 clk cycles in which ana_phi is calculated from external meas value
    NOP
    NOP
    NOP
    ; first steps of biquad are already executable as no value is needed, r3=1 to come back after 1st steps
    LDI $01, r3      ; r3=1 for JC to come back
    JA BIQUAD_PRESET ; 24 clk from here and then back here

ANA_ENC_PRE_GET_ANGLE: ; get actual angle value: ana_phi value [31:16] at 0x309
    CALL REGMAP_READ     ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = READ_LL ; r3 = READ_LH ; r4 = READ_HL ; r5 = READ_HH
    LDI ANA_PHI_ADDR_L, r0
    LDI ANA_PHI_ADDR_H, r1
    
    ST DATA_ANA_PHI_LAST_H, r5 ; store for later multiturn control
    
    ; preset biquad with actual angle value and predefined multiturn value
    LDI $01, r3            ; r3=1 for JC to come back
    LD DATA_MULTITURN_L, r6
    LD DATA_MULTITURN_H, r7
    JA BIQUAD_PRESET_START ; preset value given by {r7, r6, r5, r4}: r5 and r4 already loaded by regmap read call from before

ANA_ENC_WAIT_VALID: ; check ADC.STATUS for adc_ext_valid =0 first, then =1 and then wait for ~48 clk cycles until ana_phi is calculated
    WAIT0SF $2, $0  ; wait for ext_valid == 0
    WAIT1SF $2, $0  ; wait for ext_valid == 1

    ; now wait for ~50 clk cycles in which ana_phi is calculated from external meas value
    LD  DATA_MULTITURN_ERROR, r6
    LDI REPLY0_PROCESSING_HH, r7
    TEST0 0, r6
    CST REPLY0_DATA_HH, r7    ; ongoing stream (calc is executed during next clk cycles) if no overflow error
    REP 8, 4
    NOP
    NOP
    NOP
    NOP
    REP 6, 2
    NOP
    NOP
    LD DATA_ANA_PHI_LAST_H, r6 ; last msByte for overflow control

ANA_ENC_GET_VAL:     ; read ana_phi value [31:16] at 0x309
    CALL REGMAP_READ ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = READ_LL ; r3 = READ_LH ; r4 = READ_HL ; r5 = READ_HH
    LDI ANA_PHI_ADDR_L, r0
    LDI ANA_PHI_ADDR_H, r1
    
    LDI $00, r7 ; overflow var for multiturn value
    LDI $80, r0 ; overflow compare valure for pos. multiturn overflow
    LDI $7F, r1 ; overflow compare valure for neg. multiturn overflow

    AND r5, r5, r3 ; transfer to final value sequence: {r5, r4, r3, r2}
    AND r4, r4, r2 ; with {r5, r4}= multiturn and {r3, r2} angle data
    LD DATA_MULTITURN_H, r5
    LD DATA_MULTITURN_L, r4
    ; old val>49152? and new val<16383? => overflow in pos. direction
    TEST1  7, r6 
    CTEST1 6, r6 
    CTEST0 7, r3 
    CTEST0 6, r3 
    CINC  r4, r4     ; multiturn+1
    CSET   0, r7, r7 ; overflow compare is valid as inc is caclulated
    CINC  r5, r5
    ; overflow from 127->128 if inc has been done?
    ; => overflow for multiturn => raise error flag 
    ;    and finish biquad filtering (direct transfer of angle value)
    TEST1     0, r7
    CCOMP EQ r5, r0
    CSET      1, r7, r7 
    
    ; new val>49152? and old val<16383? => overflow in neg. direction
    TEST1  7, r3 
    CTEST1 6, r3 
    CTEST0 7, r6 
    CTEST0 6, r6 
    CDEC  r4, r4     ; multiturn-1
    CSET   2, r7, r7 ; overflow compare is valid as inc is caclulated
    CDEC  r5, r5
    ; overflow from 128->127 if dec has been done?
    ; => overflow for multiturn => raise error flag 
    ;    and finish biquad filtering (direct transfer of angle value)
    TEST1     2, r7
    CCOMP EQ r5, r1
    CSET      3, r7, r7 
    
ANA_ENC_OVERFLOW: ; multiturn overflow occured?
    LD DATA_MULTITURN_ERROR, r6 ; overflow value will be kept, biquad filter must be restarted to get rid off
    TEST1 1, r7     ; pos. overflow?
    CSET  0, r6, r6
    TEST1 3, r7     ; neg. overflow?
    CSET  0, r6, r6
    ST DATA_MULTITURN_ERROR, r6
    LD REPLY0_VALID_HH  , r7 ; indicate valid reply data by using cmdVsReply0
    TEST1 0, r6              ; multiturn overflow? => skip filt stage
    CLDI REPLY0_ERROR_HH, r7 ; and indicate it by adapting reply0
    JC ANA_ENC_FILT_TRANSFER

ANA_ENC_FILT_START:    
    ST ACC_TO_FILT_HH , r5
    ST ACC_TO_FILT_HL , r4
    ST ACC_TO_FILT_LH , r3
    ST ACC_TO_FILT_LL , r2 ; this will trigger biquad start => wait for done
    NOP ; wait two clk cycle for correct filt_status=0
    LDI ACC_STATUS, r1
    WAIT1 1, r1 ; wait for filt ready

    LD ACC_FROM_FILT_LL, r2
    LD ACC_FROM_FILT_LH, r3
    LD ACC_FROM_FILT_HL, r4
    LD ACC_FROM_FILT_HH, r5
 
    ST DATA_ANA_PHI_LAST_H, r3 ; renew msByte for overflow control
    ST DATA_MULTITURN_L   , r4 ; biquad results may adapt multiturn value
    ST DATA_MULTITURN_H   , r5

    ST REPLY3_DATA_LL     , r2
    ST REPLY3_DATA_LH     , r3
    ST REPLY3_DATA_HL     , r4
    ST REPLY3_DATA_HH     , r5

ANA_ENC_FILT_TRANSFER: ; load phi_ext_a or _b register with filter result
    LDI $00, r4
    LDI $00, r5
    CALL REGMAP_WRITE  ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = WRITE_LL ; r3 = WRITE_LH ; r4 = WRITE_HL ; r5 = WRITE_HH
    LD  ADDR_ANA_ENC_TARGET_L, r0
    LDI PHI_EXT_A_ADDR_H     , r1

ANA_ENC_CONT:
    ST REPLY0_DATA_HH , r7 ; indicate ongoing stream (reply3 is ready now) or overflow error

ANA_ENC_ABORT:
    CALL REGMAP_READ ; r0 = ADDR_L ; r1 = ADDR_H ; r2 = READ_LL ; r3 = READ_LH ; r4 = READ_HL ; r5 = READ_HH
    LDI IOC_COMMAND_L, r0
    LDI IOC_COMMAND_H, r1
    
    LDI $00, r7
    COMP EQ r5, r7        ; CMD[31:24] == 0x00 => finish stream, else next biquad step
    JC REGULAR_END        ; switch to NB_WAIT_CMD after cmdCopy
    JA ANA_ENC_WAIT_VALID ; or wait for next trigger

; ****************************************************************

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
	JA $F7 ; bootloader return addr


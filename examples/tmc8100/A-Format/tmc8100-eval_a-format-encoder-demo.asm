;*******************************************************************************
;* Copyright © 2026 Analog Devices, Inc.
;*******************************************************************************
;   A-Format
;

    SOFTWARE_VERSION_MAJOR = $01
    SOFTWARE_VERSION_MINOR = $00

    PROTOCOL_3 = $4E ; "N"
    PROTOCOL_2 = $49 ; "I"
    PROTOCOL_1 = $4B ; "K"
    PROTOCOL_0 = $41 ; "A"

	; internal system clock
	PLL_FB = $4f ; 100Mhz internal clock
	; PLL_FB = $6b ; 128Mhz internal clock
	
	ENC_FREQ_DIV = 39 ; encoder 2.5Mbps with 100Mhz internal clock
	; ENC_FREQ_DIV = 7 ; encoder 16Mbps with 128Mhz internal clock
	ENC_TOGGLE_DIV = (ENC_FREQ_DIV + 1) / 2 - 1 
    
    ; system register
    SYSTEM_CORE             = $0
    SYSTEM_TIMER            = $1
    SYSTEM_CRC              = $2
    
    ; system core
    SYSTEM_CORE_MEMORY_SELECT_R         = $0

    SYSTEM_CORE_MEMORY_SELECT_W         = $0
    SYSTEM_CORE_INPUT_FILTER_W          = $1
    SYSTEM_CORE_TIMEOUT_ADDR_L_W        = $2
    SYSTEM_CORE_TIMEOUT_ADDR_H_W        = $3
    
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
    
    ; system crc unit
    SYSTEM_CRC_RESULT0_R                = $0
    SYSTEM_CRC_RESULT1_R                = $1
    SYSTEM_CRC_RESULT2_R                = $2
    SYSTEM_CRC_RESULT3_R                = $3

    SYSTEM_CRC_START_W                  = $0
    SYSTEM_CRC_POLYNOM_W                = $1
    SYSTEM_CRC_CTRL_W                   = $2
    
	
    ; clock control
    PLL_FB_CFG              = $00
    CLK_CTRL_SOURCE         = $04
    CLK_CTRL_PLL_CFG        = $08
    CLK_CTRL_OPT            = $0C
    CLK_CTRL_STATUS         = $30
    CLK_CTRL_LATCH_RE       = $34
    CLK_CTRL_LATCH_FE       = $38
    CLK_CTRL_INT_ENA_RE     = $40
    CLK_CTRL_INT_ENA_FE     = $44
    CLK_CTRL_FLT_ENA_RE     = $48
    CLK_CTRL_FLT_ENA_FE     = $4C
    CLK_CTRL_ERR_REPORT     = $50
    CLK_CTRL_STS_REPORT     = $54
    CLK_DET_CFG_0           = $70
    CLK_DET_CFG_1           = $74
    CLK_DET_CFG_2           = $78
    CLK_DET_CFG_3           = $7C
    TM_CLK_CTRL_0           = $80
    TM_CLK_CTRL_1           = $84
    TM_CLK_CTRL_2           = $88
    TM_CLK_CTRL_3           = $8C
    TM_CLK_CTRL_4           = $90
    
    PLL_FB_75               = $36
    PLL_FB_100              = $4f
    PLL_FB_128              = $6b

	; direct io configuration
	DIRECT_POLARITY         = $20	; 0010_0000
	DIRECT_ALT_FUNCTION     = $21
	DIRECT_PU               = $22
	DIRECT_PD               = $23
    
    
	; program memory access unit
	MEM_CTRL                = $18	; 0001_1000
	MEM_DATA_L              = $19
	MEM_DATA_H              = $1a
	MEM_ADDR_L              = $1b
	MEM_ADDR_H              = $1c

	; direct io
    ;DIO_POLARITY    = $40   ; 0100_0000
    ;DOUT_ALTF       = $41   ; 0100_0001

	; spi register address
    SPI_BUFFER_0            = $30   ; 0011_0000
    SPI_BUFFER_1            = $31
    SPI_BUFFER_2            = $32
    SPI_BUFFER_3            = $33
    SPI_CTRL                = $34
    SPI_STATUS              = $34
    
	; gpio
    GPIO_OUT                = $40   ; 0100_0000
    GPIO_IN                 = $40
    GPIO_POLARITY           = $41
    GPIO_OD_2               = $42
    GPIO0_ALT0_FUNCTION     = $43
    GPIO0_ALT1_FUNCTION     = $44
    GPIO_OUT_ENABLE         = $45
    GPIO_PU                 = $46
    GPIO_PD                 = $47
    SPI_PU_PD               = $48
    SPI_LINE_STATUS         = $48
    ; clk control
    CLK_ADDR                = $49
    CLK_DOUT                = $4a
    CLK_DIN                 = $4a
    ; otp access
    OTP_SEL_REG             = $4b
    OTP_REG                 = $4b

	; timer_encoder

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
    
    ; <out_flag>
    FLAG_OUT0 = 0
    FLAG_OUT1 = 1
    FLAG_OUT2 = 2
    FLAG_OUT3 = 3
    FLAG_OUT0_CRC = 4
    FLAG_OUT1_CRC = 5
    FLAG_OUT2_CRC = 6
    FLAG_OUT3_CRC = 7
    
    ; <in_flag>
    FLAG_IN0 = 0
    FLAG_IN1 = 1
    FLAG_IN2 = 2
    FLAG_IN3 = 3
    FLAG_IN0_CRC = 4
    FLAG_IN1_CRC = 5
    FLAG_IN2_CRC = 6
    FLAG_IN3_CRC = 7

	; ********************************************************************************
	; configure GPIO(6) as output and spi_data_available
	; ********************************************************************************
    ;
    LD GPIO0_ALT1_FUNCTION, r0
    LD GPIO_OUT_ENABLE, r1
    SET $4, r0, r0  ; GPIO_ALT1_FUNCTION(5 downto 4) = "01" -> connect spi_data_available to GPIO(6)
    CLR $5, r0, r0
    ST GPIO0_ALT1_FUNCTION, r0
    SET $6, r1, r1  ; GPIO(6) / SPI_DATA_AVAILABLE -> output
    ST GPIO_OUT_ENABLE, r1
    
	; ********************************************************************************
	; configure PLL for 128MHz and 16MHz crystal clock
	; ********************************************************************************
    ;
    LDI $03, r0 ; enable input for GPIO0/GPIO1
    ST GPIO_IN, r0
    
    LDI $03, r0 ; disable pull-up for GPIO0/GPIO1
    ST GPIO_PU, r0
    
    LDI PLL_FB_CFG, r0 ; set pll feedback divider
    ST CLK_ADDR, r0
    LDI PLL_FB, r0
    ST CLK_DOUT, r0 ; will trigger write access to clk register
    
    LDI CLK_CTRL_SOURCE, r0
    ST CLK_ADDR, r0
    LDI $26, r0  ; use XTAL
    ;LDI $21, r0  ; use external clock
    ;LDI $00, r0 ;; use internal clock
    ST CLK_DOUT, r0 ; will trigger write access to clk register
    
    LDI CLK_CTRL_OPT, r0 ; enable clk fsm
    ST CLK_ADDR, r0
    LDI $40, r0
    ST CLK_DOUT, r0 ; will trigger write access to clk register
    
    LDI CLK_CTRL_PLL_CFG, r0
    ST CLK_ADDR, r0
    LDI %1011_1101, r0 ; RDIV = 15 (assuming 16MHz external / XTAL clock) and select PLL output, start FSM (commit = 1)
    ;LDI %1011_1001, r0 ; RDIV = 14 (assuming 15MHz internal clock) and select PLL output, start FSM (commit = 1)
    ST CLK_DOUT, r0 ; will trigger write access to clk register
    
    LDI CLK_CTRL_PLL_CFG, r0
    ST CLK_ADDR, r0
    NOP
    NOP
WAIT_FOR_PLL:
    LD CLK_DIN, r0
    NOP
    TEST1 $7, r0
    JC WAIT_FOR_PLL
    ; sys_clk should be PLL output now
    
	; ********************************************************************************
	; configure DIRECT_IO for the TMC8100-EVAL for RS485 transceiver connection
    ; DIRECT_OUT(1) -> TXD
    ; DIRECT_OUT(3) -> TXD_EN
    ; DIRECT_IN(1) <- RXD
	; ********************************************************************************

    ; set TXD / DIRECT_OUT(1) = 1
    SFSET WAIT1SF NO_WAIT, 0, 1
    ; set TXD_EN / DIRECT_OUT(3) = 0
    SFCLR WAIT1SF NO_WAIT, 0, 3
    ; configure TXD_EN / DIRECT_OUT(3) as output
    LDI $00, r0
    ST  DIRECT_ALT_FUNCTION, r0
CMD_LOOP:
    ; wait for SPI command
    LDI SPI_STATUS, r0
    WAIT1 $0, r0
	LD SPI_BUFFER_3, r0
    ; CDF0 - read Flags, ST + MT
    LDI $80, r1
    COMP EQ r0, r1
    JC NIKON_CDF0
    ; get software version
    LDI $FF, r1
    COMP EQ r0, r1
    JC software_version
    ; get protocol type
    LDI $FE, r1
    COMP EQ r0, r1
    JC protocol
	JA CMD_LOOP
	
NIKON_CDF0:
    ; command CDF0 (40bit)
    ; 0     - start bit
    ; 010   - sync code
    ; 00    - frame code
    ; 000   - encoder address EA0 .. EA2
    ; 00000 - command code CC0 .. CC4
    ; 000   - CRC code
    ; 1     - stop bit
    ;
    LDI $0, r1
    LDI $0, r2
    LDI $0, r3
    LDI $0, r4
    LDI $0, r5
    ; initialize CRC for 3bit CRC
	LDI $0, r0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_CTRL_W ; reset CRC block
	LDI $0, r0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_START_W ; LSB, initialize CRC start with zero
	STS r0, SYSTEM_CRC, SYSTEM_CRC_START_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_START_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_START_W ; MSB
	LDI %0000_1011, r0 ; CRC polynomial: x^3 + x^1 + x^0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W ; LSB
	LDI %0000_0000, r0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W ; MSB
	; set timer to 128MHz / 8 = 16MHz
	LDI ENC_FREQ_DIV, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_W
    LDI 2, r0 ; enable timer
    STS r0, SYSTEM_TIMER, SYSTEM_TIMER_CTRL_W
	; switch on driver + wait for 1.2us (min 1us min according to spec)
    SFSET WAIT1SF NO_WAIT, 0, 3
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    
    ; DIRECT_OUT(1) = 1 -> start bit
    ; start bit + sync code
    LDI %0000_0100, r0
    REP 4, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_OUT1
    ; frame code + encoder address
    ;LDI %0000_1000, r0 ; from datasheet for testing
    LDI %0000_0000, r0
    REP 5, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_OUT1_CRC
    ; command code
    LDI %0000_0000, r0
    REP 5, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_OUT1_CRC
    NOP ; one cycle delay for CRC checksum calculation
    ; crc code
    LDS SYSTEM_CRC, SYSTEM_CRC_RESULT0_R, r0
    MOVB0 2, r0, r1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r1, FLAG_OUT1
    MOVB0 1, r0, r1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r1, FLAG_OUT1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_OUT1
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	; stop + 4 bits - all 1
    SFSET WAIT1SF NO_WAIT, 0, 1
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_STOP_TIMER
	; switch off driver
    SFCLR WAIT1SF NO_WAIT, 0, 3
    ; end of command
    ; prepare for reply
    ; initialize CRC for 8bit CRC
	LDI $0, r0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_CTRL_W ; reset CRC block
	LDI %0001_1101, r0 ; CRC polynomial: x^8 + x^4 + x^3 + x^2 + x^0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W ; LSB
	LDI %0000_0001, r0 ; CRC polynomial: x^8 + x^4 + x^3 + x^2 + x^0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W
	LDI %0000_0000, r0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W ; MSB
    ; shift CRC in sync code already
	LDI %0000_0100, r0 ; sync code
    MOVCRC 0, r0
    MOVCRC 1, r0
    MOVCRC 2, r0
    ; ****************************************
    ; prepare for reply -1-
    ; IF            - information field
    ; 0             - start bit
    ; 001           - sync code
    ; EAX0..EAX2    - encoder address EAX0 .. EAX2
    ; CC0..CC4      - command code (CC)
    ; 0             - fixed '0'
    ; ES0..ES3      - encoder status bits
    ; 1             - stop bit
    ;
    ; reset timer and set timer limit to middle of bit
	LDI ENC_TOGGLE_DIV, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_W
    ; wait for falling edge (start bit)
    WAIT0SF WAIT_IN1, WAIT_NO_ACTION
    ; wait for rising edge (sync bit) and start timer
    WAIT1SF WAIT_IN1, WAIT_START_TIMER
    ; wait for middle of sync bit
	LDI ENC_FREQ_DIV, r0
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	; set limit to 128MHz / 8 = 16MHz and no timer reset
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_NO_RESET_W
    REP 8, 1
    ; wait for timer overflow EAX0..2, CC0..4
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r0
    ; wait for timer overflow '0'
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r0
    REP 4, 1
    ; wait for timer overflow ES0..3
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r7    
    ; wait for timer overflow, stop bit
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_STOP_TIMER
    ; end of reply 1 - information field -
    ; ****************************************
    ; prepare for reply -2-
    ; DF0       - data field
    ; 0         - start bit
    ; D[0:15]   - Data bit
    ; 1         - stop bit
    ; reset timer and set timer limit to middle of bit
	LDI ENC_TOGGLE_DIV, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_W
    ; wait for falling edge (start bit)
    WAIT0SF WAIT_IN1, WAIT_START_TIMER
    ; wait for middle of start bit
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	; set limit to 128MHz / 8 = 16MHz and no timer reset
	LDI ENC_FREQ_DIV, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_NO_RESET_W
    REP 8, 1
    ; wait for timer overflow and shift in D0/ST0..D7/ST7
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r1
    REP 8, 1
    ; wait for timer overflow and shift in D8/ST8..D15/ST15
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r2   
    ; wait for timer overflow, stop bit
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_STOP_TIMER
    ; ****************************************
    ; prepare for reply -3-
    ; DF1       - data field
    ; 0         - start bit
    ; D[0:15]   - Data bit
    ; 1         - stop bit
    ; reset timer and set timer limit to middle of bit
	LDI ENC_TOGGLE_DIV, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_W
    ; wait for falling edge (start bit)
    WAIT0SF WAIT_IN1, WAIT_START_TIMER
    ; wait for middle of start bit
	LDI ENC_FREQ_DIV, r0
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	; set limit to 128MHz / 8 = 16MHz and no timer reset
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_NO_RESET_W
    REP 4, 1
    ; wait for timer overflow and shift in D0/ST16..D3/ST19
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r3    
    REP 8, 1
    ; wait for timer overflow and shift in D4/MT0..D11/MT7
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r4    
    REP 4, 1
    ; wait for timer overflow and shift in D12/MT8..D15/MT11
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r5   
    ; wait for timer overflow, stop bit
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_STOP_TIMER
    ; ****************************************
    ; prepare for reply -4-
    ; DF2       - data field
    ; 0         - start bit
    ; D[0:15]   - Data bit
    ; 1         - stop bit
    ; reset timer and set timer limit to middle of bit
	LDI ENC_TOGGLE_DIV, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_W
    ; wait for falling edge (start bit)
    WAIT0SF WAIT_IN1, WAIT_START_TIMER
    ; wait for middle of start bit
	LDI ENC_FREQ_DIV, r0
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	; set limit to 128MHz / 8 = 16MHz and no timer reset
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_NO_RESET_W
    REP 4, 1
    ; wait for timer overflow and shift in D0/MT12..D3/MT15
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r5    
    REP 4, 1
    ; wait for timer overflow and shift in D4/0..D7/0
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN1_CRC, r0
    REP 8, 1
    ; wait for timer overflow and shift in D8/CRC0..D15/CRC7
    SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r6, FLAG_IN1
    ; wait for timer overflow, stop bit
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_STOP_TIMER
    ; ****************************************
    ; copy reply to SPI transmit buffer
    ; $10 -> ST
    ; $20 -> MT
    ; $70 -> Flags + CRC
    ; ST / Single turn value
    LDI %0001_0000, r0
    ST SPI_BUFFER_3, r0
    SHRI WAIT1SF NO_WAIT, FLAG_IN3, r3   
    SHRI WAIT1SF NO_WAIT, FLAG_IN3, r3   
    SHRI WAIT1SF NO_WAIT, FLAG_IN3, r3   
    SHRI WAIT1SF NO_WAIT, FLAG_IN3, r3
    LDI %0000_1111, r0
    AND r3, r0, r3
    ST SPI_BUFFER_2, r3
    ST SPI_BUFFER_1, r2
    ST SPI_BUFFER_0, r1
    ; copy reply to SPI transmit buffer
    ; MT / Multiturn value
    LDI %0010_0000, r0
    ST SPI_BUFFER_3, r0
    LDI $0, r0
    ST SPI_BUFFER_2, r0
    ST SPI_BUFFER_1, r5
    ST SPI_BUFFER_0, r4
    ; copy reply to SPI transmit buffer
    ; CRC values + flags
    LDI %0111_0000, r0
    ST SPI_BUFFER_3, r0
	; status flags SF
    SHRI WAIT1SF NO_WAIT, FLAG_IN3, r7   
    SHRI WAIT1SF NO_WAIT, FLAG_IN3, r7   
    SHRI WAIT1SF NO_WAIT, FLAG_IN3, r7   
    SHRI WAIT1SF NO_WAIT, FLAG_IN3, r7
    LDI %0000_1111, r0
    AND r7, r0, r7
    ST SPI_BUFFER_2, r7 ; status flags
    LDS SYSTEM_CRC, SYSTEM_CRC_RESULT0_R, r0
    ST SPI_BUFFER_1, r6 ; received CRC
    ST SPI_BUFFER_0, r0 ; calculated CRC
    ; end of transition
    JA CMD_LOOP
    
software_version:
    ; copy reply to SPI transmit buffer
    LDI $FF, r0 ; $FF -> its the software version
    ST SPI_BUFFER_3, r0
    LDI $00, r0
    ST SPI_BUFFER_2, r0
    LDI SOFTWARE_VERSION_MAJOR, r0
    ST SPI_BUFFER_1, r0
    LDI SOFTWARE_VERSION_MINOR, r0
    ST SPI_BUFFER_0, r0 ; software version
    JA CMD_LOOP

protocol:
    ; copy reply to SPI transmit buffer
    LDI PROTOCOL_3, r0 ; protocol MSB
    ST SPI_BUFFER_3, r0
    LDI PROTOCOL_2, r0
    ST SPI_BUFFER_2, r0
    LDI PROTOCOL_1, r0
    ST SPI_BUFFER_1, r0
    LDI PROTOCOL_0, r0 ; protocol LSB
    ST SPI_BUFFER_0, r0
    JA CMD_LOOP
    

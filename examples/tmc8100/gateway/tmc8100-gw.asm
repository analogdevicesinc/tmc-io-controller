;*******************************************************************************
;* Copyright © 2026 Analog Devices, Inc.
;*******************************************************************************
;   A-format CDF0 -> BiSS-C / ST 12bit / 16bit MT -> A-format CDF0 reply
;   BiSS-C encoder
;   MT: 16bit, ST: 12bit, nError, nWarning, CRC: 6bit, nCDM = 0, adaptive timeout
;   MT at start 0xFFFF
;
    
    GW_FIRMWARE_VERSION_MAJOR = $30
    GW_FIRMWARE_VERSION_MINOR = $31
	
	;#define DEBUG

	; BiSS-C
	; frequency divider for 100MHz system clock
	; BISS_FREQ_DIV = 200 - 1 ;  500kHz BiSS clock -> 100Mhz / 200
	; BISS_FREQ_DIV = 100 - 1 ;  1MHz BiSS clock -> 100Mhz / 100
	; BISS_FREQ_DIV = 49 ;  2MHz BiSS clock -> 100Mhz / 50
	BISS_FREQ_DIV = 19 ;  5MHz BiSS clock -> 100Mhz / 20
	; BISS_FREQ_DIV =  9 ; 10MHz BiSS clock -> 100Mhz / 10
	
	BISS_TOGGLE_DIV = (BISS_FREQ_DIV + 1) / 2 - 1 
	
	; number of clock edges:
	BISS_CLK_EDGES = 82
	
	; A-format
	; frequency divider for 100MHz system clock
	A_FORMAT_FREQ_DIV = 24 ; 4MHz -> 100MHz / 25
	A_FORMAT_BIT_HALF = (A_FORMAT_FREQ_DIV + 1) / 2 - 1 

    PROTOCOL_3 = $47 ; "G"
    PROTOCOL_2 = $57 ; "W"
    PROTOCOL_1 = $30 ; "0"
    PROTOCOL_0 = $30 ; "0"
    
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

	; uart0 register address
	UART0_BUFFER            = $08   ; 0000_1000
	UART0_BAUD_L            = $09
	UART0_BAUD_H            = $0a
	UART0_CTRL              = $0b
	UART0_STATUS            = $0b
	UART0_TIMOUT_L          = $0c
	UART0_TIMOUT_H          = $0d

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
	
	; data memory
	DATA_MEM_ADDR			= $c0   ; 1100_0000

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
	; configure PLL
	; ********************************************************************************
    ;
    LDI $03, r0 ; enable input for GPIO0/GPIO1
    ST GPIO_IN, r0
    
    LDI $03, r0 ; disable pull-up for GPIO0/GPIO1
    ST GPIO_PU, r0
    
    LDI PLL_FB_CFG, r0 ; set pll feedback divider
    ST CLK_ADDR, r0
    LDI PLL_FB_100, r0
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
	; configure DIRECT_IO for the TMC8100-GW / Connector A (BiSS-C)
    ; DIRECT_OUT(0) -> CLK_TXD
    ; DIRECT_IN(0) <- CLK_RXD
    ; DIRECT_IN(1) <- DATA_RXD
	; ********************************************************************************
	; configure DIRECT_IO for the TMC8100-GW / Connector B (A-format)
    ; DIRECT_OUT(2) -> TXD
    ; DIRECT_OUT(3) -> TXD_EN
    ; DIRECT_IN(2) <- RXD
	; ********************************************************************************

    ; configure DIRECT_OUT(0) as inverted (CLK_TXD, Connector A)
    LDI $10, r0
    ST  DIRECT_POLARITY, r0

    ; set DIRECT_OUT(2) = 1 (default:RS485 TXD = '1')
    SFSET WAIT1SF NO_WAIT, 0, 2
    ; set DIRECT_OUT(3) = 0 (default:RS485 TXD_EN = '0' / disabled)
    SFCLR WAIT1SF NO_WAIT, 0, 3
    ; configure DIRECT_OUT(2,3) as outputs (TXD, TXD_EN Connector B)
    LDI $00, r0
    ST  DIRECT_ALT_FUNCTION, r0

START_LOOP:
    ; 8x sampling, filter, autobaud enable, message_size = 0
	LDI %0000_0101, r0
	ST UART0_CTRL, r0
	; wait for command 0x80 via UART to start
    LDI UART0_STATUS, r0
    WAIT1 $0, r0
	LD UART0_BUFFER, r0
    LDI $80, r1
    COMP NE r0, r1
    JC START_LOOP
	
    ; send out version / start message 	
    LDI UART0_STATUS, r0
    LDI PROTOCOL_3, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    LDI PROTOCOL_2, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    LDI PROTOCOL_1, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    LDI PROTOCOL_0, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    LDI $20, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    LDI $56, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    LDI GW_FIRMWARE_VERSION_MAJOR, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    LDI $2E, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    LDI GW_FIRMWARE_VERSION_MINOR, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
	
    ; switch GPIO(6) to output (LED)
    LD GPIO0_ALT1_FUNCTION, r0
    LD GPIO_OUT_ENABLE, r1
    CLR $4, r0, r0  ; GPIO_ALT1_FUNCTION(5 downto 4) = "00"
    CLR $5, r0, r0
    ST GPIO0_ALT1_FUNCTION, r0
    SET $6, r1, r1  ; GPIO(6) -> output
    ST GPIO_OUT_ENABLE, r1

CMD_LOOP:
    ; wait for command CDF0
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
    ; reset timer and set timer limit to middle of bit
	LDI A_FORMAT_BIT_HALF, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_W
    ; wait for falling edge (start bit)
    WAIT0SF WAIT_IN2, WAIT_NO_ACTION
    ; wait for rising edge (sync bit) and start timer
    WAIT1SF WAIT_IN2, WAIT_START_TIMER
    ; wait for middle of sync bit
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	; set timer limit
	LDI A_FORMAT_FREQ_DIV, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_NO_RESET_W
	; start of command detected - switch on LED
	LD GPIO_OUT, r0
    SET $6, r0, r0  ; GPIO(6) = '1'
	ST GPIO_OUT, r0
    ; wait for middle of last zero of sync code
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	; wait for timer overflow and shift in frame code and encoder address -> r1
    REP 5, 1
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN2_CRC, r1
	; wait for timer overflow and shift in command code -> r2
    REP 5, 1
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN2_CRC, r2
	; wait for timer overflow and shift in CRC code
    REP 3, 1
    SHRI WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_IN2, r3
    ; wait for timer overflow, stop bit
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_STOP_TIMER
    ; reverse CRC code from CRC calculation
    LDS SYSTEM_CRC, SYSTEM_CRC_RESULT0_R, r0
    TEST1 2, r0
	MOVF 0, r4
    TEST1 1, r0
	MOVF 1, r4
    TEST1 0, r0
	MOVF 2, r4
	; end of command

#ifdef DEBUG	
    LDI UART0_STATUS, r0
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r2
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r3
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r4
#endif ; DEBUG
	
	; *********** fetch encoder data from BiSS-C encoder via second interface
	
	; read encoder value with CDM = 1 / nCDM = 0
    ; configure DIRECT_OUT(0) as clock output
    LDI $01, r0
    ST  DIRECT_ALT_FUNCTION, r0
	; init register
    ; initialize crc block
	LDI $0, r0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_CTRL_W ; reset CRC block
	LDI $0, r0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_START_W ; LSB, initialize CRC start with zero
	STS r0, SYSTEM_CRC, SYSTEM_CRC_START_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_START_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_START_W ; MSB
	LDI %0100_0011, r0 ; CRC polynomial: x^6 + x^1 + x^0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W ; LSB
	LDI %0000_0000, r0
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W
	STS r0, SYSTEM_CRC, SYSTEM_CRC_POLYNOM_W ; MSB
    ; init counter 
	LDI BISS_TOGGLE_DIV, r0 ; set toggle rate for BiSS clock generator
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_COUNTER_LIMIT_W
	; number of clock edges:
  	LDI BISS_CLK_EDGES, r0 ; number of rising and falling edges
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_PULS_COUNTER_LIMIT_W
    LDI 1, r0 ; enable counter
    STS r0, SYSTEM_TIMER, SYSTEM_TIMER_CTRL_W
    ; HEADER
	; '0'
	LDI BISS_TOGGLE_DIV, r0 ; from rising edge of start bit to middle of start bit / half a clock cycle
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_W
	WAIT0SF WAIT_IN1, WAIT_NO_ACTION ; wait for falling edge of data signal '0'
	WAIT1SF WAIT_IN1, WAIT_START_TIMER ; wait for rising edge of start bit '1' and start timer
	; wait until middle of start bit
	WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	LDI BISS_FREQ_DIV, r0 ; set sample point to middle of next bit / 1 clock cycle
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_NO_RESET_W
	LDI 0, r1
	; middle of CDS - shift CDS into r1 / not used
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r1, FLAG_IN1

    ; encoder data MT - 16bit
	; MSB - shift upper 8bit of encoder MT data into r1
	LDI 0, r1
	REP 8, 1
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r1, FLAG_IN1_CRC
	; LSB - shift lower 8bit of encoder MT data into r2
	LDI 0, r2
	REP 8, 1
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r2, FLAG_IN1_CRC

    ; encoder data ST - 12bit
	; MSB - shift upper 4bit of encoder ST data into r3
	LDI 0, r3
	REP 4, 1
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r3, FLAG_IN1_CRC
	; LSB - shift lower 8bit of encoder ST data into r4
	LDI 0, r4
	REP 8, 1
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r4, FLAG_IN1_CRC

	; Error (1) + Warning (1) - shift bits into r5
	LDI 0, r5
	REP 2, 1
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r5, FLAG_IN1_CRC

	; CRC - shift 6 CRC bits into r6 / received CRC
	LDI 0, r6
	REP 6, 1
	SHLI WAIT1SF WAIT_OVERFLOW_TIMER, r6, FLAG_IN1
	; middle of last bit - wait one more bit time
	WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_STOP_TIMER
	; disable (and reset) counter & timer
    LDI 0, r0 ; disable counter & timer
    STS r0, SYSTEM_TIMER, SYSTEM_TIMER_CTRL_W
	
	; *********** BiSS-C encoder data available
	; *** r1 = MT[15:8]
	; *** r2 = MT[7:0]
	; *** r3 = ST[11:8]
	; *** r4 = ST[7:0]
	; *** r5 = Error(1) + Warning(1)
	; *** r6 = CRC[5:0]

#ifdef DEBUG
    LDI UART0_STATUS, r0
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r1 ; MT[8:15]
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r2 ; MT[0:7]
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r3 ; ST[8:11]
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r4 ; ST[0:7]
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r5 ; Flags
    WAIT0 $1, r0 ; wait for transmit buffer entry available
	ST UART0_BUFFER, r6 ; CRC
#endif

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
	; set timer limit
	LDI A_FORMAT_FREQ_DIV, r0
	STS r0, SYSTEM_TIMER, SYSTEM_TIMER_LIMIT_W
    LDI 2, r0 ; enable timer
    STS r0, SYSTEM_TIMER, SYSTEM_TIMER_CTRL_W
	; switch on driver + wait
    SFSET WAIT1SF NO_WAIT, 0, 3
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    ; DIRECT_OUT(1) = 1 -> start bit
    ; send back information field	
    ; IF            - information field
    ; 0             - start bit
    ; 001           - sync code
    ; EAX0..EAX2    - encoder address EAX0 .. EAX2
    ; CC0..CC4      - command code (CC)
    ; 0             - fixed '0'
    ; ES0..ES3      - encoder status bits
    ; 1             - stop bit

	; start bit
	SFCLR WAIT1SF WAIT_OVERFLOW_TIMER, 0, 2
    ; sync code "001" + encoder address "000"
    LDI %0000_0100, r0
    REP 6, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_OUT2_CRC
    ; command code "00000" + fixed "0"
    LDI %0000_0000, r0
    REP 6, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_OUT2_CRC
    ; encoder status bits "0000"
    ; LDI %0000_0000, r0
    REP 4, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r5, FLAG_OUT2_CRC
    ; wait for timer overflow, stop bit
	SFSET WAIT1SF WAIT_OVERFLOW_TIMER, 0, 2
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	
    ; ****************************************
    ; prepare for reply -2-
    ; DF0       - data field
    ; 0         - start bit
    ; D[0:15]   - Data bit - ST[0:15]
    ; 1         - stop bit
    ; reset timer and set timer limit to middle of bit

	; start bit
	SFCLR WAIT1SF WAIT_OVERFLOW_TIMER, 0, 2
	; ST[0:7]
    REP 8, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r4, FLAG_OUT2_CRC
	; ST[8:11] + "0000"
    REP 8, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r3, FLAG_OUT2_CRC
    ; wait for timer overflow, stop bit
	SFSET WAIT1SF WAIT_OVERFLOW_TIMER, 0, 2
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
	
    ; ****************************************
    ; prepare for reply -3-
    ; DF1       - data field
    ; 0         - start bit
    ; D[0:15]   - Data bit - ST[16:23] = "00000000", MT[0:7]
    ; 1         - stop bit

	LDI $0, r0
	; start bit
	SFCLR WAIT1SF WAIT_OVERFLOW_TIMER, 0, 2
	; "00000000"
    REP 8, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r0, FLAG_OUT2_CRC
	; MT[0:7]
    REP 8, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r2, FLAG_OUT2_CRC
    ; wait for timer overflow, stop bit
	SFSET WAIT1SF WAIT_OVERFLOW_TIMER, 0, 2
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION

    ; ****************************************
    ; prepare for reply -4-
    ; DF2       - data field
    ; 0         - start bit
    ; D[0:15]   - Data bit - MT[8:15], CRC[0:7]
    ; 1         - stop bit

	; start bit
	SFCLR WAIT1SF WAIT_OVERFLOW_TIMER, 0, 2
	; MT[8:15]
    REP 8, 1
    SHRO WAIT1SF WAIT_OVERFLOW_TIMER, r1, FLAG_OUT2_CRC
	NOP
	NOP
	; get calculated CRC checksum
    LDS SYSTEM_CRC, SYSTEM_CRC_RESULT0_R, r0
    REP 8, 1
    SHLO WAIT1SF WAIT_OVERFLOW_TIMER, FLAG_OUT2, r0
    ; wait for timer overflow, stop bit
    SFSET WAIT1SF WAIT_OVERFLOW_TIMER, 0, 2
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_NO_ACTION
    WAIT1SF WAIT_OVERFLOW_TIMER, WAIT_STOP_TIMER
	; switch off driver again
    SFCLR WAIT1SF NO_WAIT, 0, 3
    ; end of command, switch off LED again
	LD GPIO_OUT, r0
    CLR $6, r0, r0  ; GPIO(6) = '1'
	ST GPIO_OUT, r0
    JA CMD_LOOP
	
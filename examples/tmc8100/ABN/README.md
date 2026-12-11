# A/B/N Incremental Encoder Support for TMC8100

The example code in this folder configures the TMC8100 for an incremental a/b/n encoder.
The software has been designed to operate in conjunction with the [TMC8100-EVAL-KIT](https://www.analog.com/en/resources/evaluation-hardware-and-software/evaluation-boards-kits/tmc8100-eval-kit.html) and an attached a/b/n encoder.

![TMC8100-EVAL-KIT with A/B/N Encoder](tmc8100-eval-kit_with_abn_encoder.png)

## GUI

For downloading the program code into the SRAM program memory of the TMC8100 and reading out the encoder values afterwards a python script is available (\*.py).
The python script will first ask for the virtual COM port of the USB connection. After connecting the firmware version of the Landungsbruecke and the version and ID of the TMC8100 are read out and displyed in ther terminal window.

![Command line start python script](start_python_script.png)

The gui supports selection of the file with the program code (\*.hex), download and execution on the eval.

![Python GUI](python_gui.png)

Whith the new program code the a/b/n encoder counter value can be read out. The encoder counter will start from zero after reset / power-on.

## SPI Datagram

For communication between Landungsbruecke (LB) and TMC8100 the SPI interface is used.
The following 32-bit SPI commands are supported with the example program:

|SPI-Command (32 bit)|SPI-Reply (32-bit)|
|:---|:---|
| '0x80 0x00 0x00 0x00' Read internal encoder counter value | 'MSB ... LSB' 32-bit encoder counter value |
| '0xff 0x00 0x00 0x00' get firmware version | '0xff 0x00 VERSION_MAJOR VERSION_MINOR'|
| '0xfe 0x00 0x00 0x00' get encoder protocol | 0x20 (“ ”) 0x41 (“A”) 0x42 (“B”) 0x4E (“N“) |

## Example Program

The first part of the example program initializes the system clock (100MHz with external crystal), the I/O pins and the encoder counter for a/b quadrature decoding.
After initialization the main loop 'CMD_LOOP' will wait for the next command received via the SPI interface (\*.asm):

    CMD_LOOP:
        ; wait for SPI command
        LDI SPI_STATUS, r0
        WAIT1 $0, r0
	    LD SPI_BUFFER_3, r0
        ; read encoder counter 32bit value
        LDI $80, r1
        COMP EQ r0, r1
        JC ABN_ENCODER
        ; get software version
        LDI $FF, r1
        COMP EQ r0, r1
        JC software_version
        ; get protocol type
        LDI $FE, r1
        COMP EQ r0, r1
        JC protocol
	    JA CMD_LOOP

Just the upper 8-Bit (MSB) of the 32-bit SPI datagram are tested. In case the MSB is equal to '0x80' program execution will jump to address 'ABN_ENCODER'.

    ABN_ENCODER:
        ; ****************************************
        ; copy abn encoder value to SPI transmit buffer
        LD TIM_ENC_COUNTER0, r0
        LD TIM_ENC_COUNTER1, r1
        LD TIM_ENC_COUNTER2, r2
        LD TIM_ENC_COUNTER3, r3
        ST SPI_BUFFER_3, r3
        ST SPI_BUFFER_2, r2
        ST SPI_BUFFER_1, r1
        ST SPI_BUFFER_0, r0
        ; end of transition
        JA CMD_LOOP

This part of the program reads out the 32-bit encoder counter value ('TIM_ENC_COUNTER0..3') and copy it to the SPI transmit buffer ('SPI_BUFFER_0..3'). Afterwards, it will jump back to the main loop. With the next SPI data transmission initiated by the Landungsbruecke this value from the transmit buffer will be transferred.

There are two other commands supported - '0xff' as MSB will read out the software version and '0xfe' the protocol name (32-bit with 4 ASCII characters).

An output \*.hex file can be generated from the TMC8100 source code file \*.asm using [pasm](https://github.com/analogdevicesinc/tmc-io-controller/tree/master/pasm)

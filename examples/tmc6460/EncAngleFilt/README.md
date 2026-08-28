# TMC6460 Encoder Angle Filter Support

This program allows an additional filtering stage of the analog encoder angle
values before forwarding them to the Feedback Engine module.  

## Overview

This program utilizes the biquad filter block included in the TMC6460 to process
the analog encoder angle (field ANA_PHI of HALL.ANA_OUT register) and forwards
the filtered value to FEEDBACK.PHI_EXT_A or _B registers for further processing.  

## Internal Processing Logic

- As soon as a new analog encoder angle is obtained (once per PWM cycle), the
  value serves as the new input of the biquad filter.
- The biquad filter uses its current input, together with the two previous
  input samples and its two previous output samples to calculate a new filtered
  output.
  - The biquad filter block requires a continuous input function to work; since
    the value of ANA_PHI has a discontinuous transition at 65535→0 and vice
    versa, this program features a kind of multi-turn counter that extends the
    encoder angle value to use two additional bytes (32 bits in total).
    - biquad_input[15:0]: ANA_PHI (analog encoder value)
    - biquad_input[31:16]: multi-turn value
  - If the multi-turn value exceeds 2^15-1 or falls below -2^15, filtering is
    suspended, and the current ANA_PHI is directly written into PHI_EXT_A resp.
    _B.
- After calculations, the filtered output is forwarded to PHI_EXT_A or
  PHI_EXT_B depending on the program configuration.
  - Only the lower 16 bits of the 32-bit filtered output are forwarded to the
    Feedback Engine for further processing.

## Setup and Configuration

Generally, the connected motor should be stopped before attempting to set up and
configure the encoder angle filter functionality.  

### General Setup Procedure

1. Configure the appropriate pin remapping through the IO matrix and configure
   the analog sensor decoder according to the connected sensor.
2. Load this program's .hex file into the IO Controller's RAM. This can be done
   via the TMCL-IDE's IOController tool, via the included example in the
   PyTrinamic Python package, or manually via other methods. Refer to the
   TMC6460 data sheet for more details on this step.
3. Switch to IO Controller RAM execution by writing IO_CONTROLLER.COMMAND
   = 0xFFFFFFFF.
4. Optionally, check the program version no. by writing IO_CONTROLLER.COMMAND
   = 0xAA000000, afterwards RESPONSE_1 becomes 0x50484901 if this program was
   uploaded correctly.
5. Configure the IO Controller's biquad filter coefficients as described in the
   following section.
6. Finally, configure and start the analog encoder filter feature as described
   in the following section.

### Available Commands and Program Configuration

Two program-specific commands are available:  

#### Biquad Filter Setup Command

Before starting the main filtering function of this program, the biquad filter
coefficients must be setup according to the desired filter characteristics.
The main function will not work without this step.  

Configuration of the IO Controller's biquad filter coefficients is done in the
same way as the FILTER_SETUP command of the included ROM code features.
An overview is as follows:  

- Write IO_CONTROLLER.RESPONSE_1, 2, and 3 to set coefficients b0, b1, b2
  and a2.
  - Coefficients b0, b1 and b2 are extracted from the lower 3 bytes of
    the values written in RESPONSE_1, 2 and 3, respectively:
    - b0[23:0] = RESPONSE_1[23:0]
    - b1[23:0] = RESPONSE_2[23:0]
    - b2[23:0] = RESPONSE_3[23:0]
  - Coefficient a2 is extracted by concatenating each upper most byte of the
    values written in RESPONSE_1, 2 and 3:
    - a2[23:0] = RESPONSE_3[31:24] << 16 | RESPONSE_2[31:24] <<
      8 | RESPONSE_1[31:24]
- Write IO_CONTROLLER.COMMAND to set coefficient a1 and to execute the biquad
  filter setup command:
  - COMMAND = 0x70000000 | a1[23:0]

Refer to the Biquad Filters section of the TMC6460 data sheet for more
information on the biquad filter parametrization.  
Also refer to the FILTER_SETUP section of the data sheet for more details on
the included ROM code feature.  

#### Continuous Filtering Command

Chose a target register, either of FEEDBACK.PHI_EXT_A or FEEDBACK.PHI_EXT_B.
Write IO_CONTROLLER.COMMAND with one of the following options to start the main
filtering feature according to the desired target.  

**COMMAND** = 0x7D000000 | 0x0000FFFF & MULTI_TURN_START_VAL  
In this form, forward the filtered value to FEEDBACK.PHI_EXT_A.  

**COMMAND** = 0x7E000000 | 0x0000FFFF & MULTI_TURN_START_VAL  
In this form, forward the filtered value to FEEDBACK.PHI_EXT_B.  

With the following variable:  

- MULTI_TURN_START_VAL
  - Value to write as the initial multi-turn internal value.
  - Interpreted as a signed 16-bit integer.

For example:  
Write COMMAND = 0x7D000023 to write the filtered angle value to
FEEDBACK.PHI_EXT_A and set the internal multi-turn value to 35.  
Write COMMAND = 0x7E00FFF2 to write the filtered angle value to
FEEDBACK.PHI_EXT_B and set the internal multi-turn value to -14.  

For debugging purposes, IO_CONTROLLER.RESPONSE_0 register is updated during
program execution with the following values:  

- RESPONSE_0 = COMMAND: no filter processing is executing currently, no error
  occurred.
- RESPONSE_0 = 0x55 & COMMAND[23:0]: filter processing is executing, no error
  occurred.
- RESPONSE_0 = 0xEE & COMMAND[23:0]: biquad overflow occurred, no filter
  processing is carried out anymore.
  - After this, ANA_PHI is directly forwarded to PHI_EXT_A resp. _B.
  - To restart the filtering feature, stop the angle filtering as described
    below and resend a continuous filtering command.

#### Additional Commands

To stop the continuous angle filtering operation write **COMMAND** = 0x00000000.  
If the continuous filtering command is currently active, the stop command must
be executed before any other command can be processed by this program.  

It is also possible to get the program version by writing **COMMAND**
= 0xAA000000, after which **RESPONSE_1** returns the program version (0x50484901 in
this case).  

An additional command to exit the analog encoder filter program is available.
Write the following register to exit the program and switch back to the IO
Controller bootloader:  
**COMMAND** = 0xFFFFFFFE

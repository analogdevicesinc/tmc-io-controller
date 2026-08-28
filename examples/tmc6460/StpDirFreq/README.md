# TMC6460 Step/Dir Input Support

This program enables Step/Dir input processing on the TMC6460 with a basic gear functionality and a step frequency calculator.  

## Overview

**General idea:**  
- Two IO pins on the TMC6460 are used as the STP and DIR inputs.
- Two registers on the TMC6460 are selected as the update targets.
- Each incoming rising edge of the STP input triggers a new calculation phase.
- After the calculation phase, the selected target registers are updated with new values:
  - The direction (sign) of the increment is decided based on the value at the DIR input.
  - One target's value is modified according to a configurable ratio of the step itself (increment/step).
  - The second target is modified by a configurable ratio of the step period (freqDivident / stepPeriod x freqMult).
  - Optionally, the step period can be filtered by a biquad filter.
    

**Remarks**:  
- Negative and fractional increment/step ratios are also supported.
- One distinct increment/step ratio can be programmed and updated during run time.
- One distinct unsigned freqDivident can be programmed.
- One distinct signed freqMult can be programmed.

**Example application:**  
Selecting PID_POSITION_TARGET register (0x152) as the update target for increment/step to allow a BLDC motor application to make use of an existing Step/Dir control scheme, whereas
selecting PID_VELOCITY_OFFSET (0x151) as the update target for the step period formula utilizes the incoming step rate for velocity feedforward compensation.

## Internal Increment Processing Logic

Two internal registers are used for calculations:  
- An increment/step ratio `GEAR`.
- An accumulator value `ACCU`.

These registers use a data format of **s8.16** fixed-point.
That is, an 8-bit signed integer part, and a 16-bit fractional part.
Having **s8.16** format allows for a better fractional increment/step precision. 

An additional internal register `TARGET` is used to temporarily hold the value
that is written into the target register.  

On each calculation phase:  
- `ACCU = ACCU + GEAR` if `DIR = 0`, and
- `ACCU = ACCU - GEAR` otherwise.

Note that `GEAR` itself can be positive or negative.  

If the integer part of `ACCU` is zero after calculations, no target update is
carried out, and the program waits for the next rising edge in STP.
If the integer part of `ACCU` is different than zero, then the integer value is
added to `TARGET`, and then reset to zero.
The fractional part of `ACCU` is never written into `TARGET`, its purpose is to
allow the accumulation of steps until an integer part is present.  

For example:  
- If `GEAR` is set to 0.25, `ACCU` will yield an increment value of 1 after
  every four steps (0 -> 0.25 -> 0.5 -> 0.75 -> 1.0 (0.0) -> ...), resulting in
  the **average** ratio of 0.25 increment/step over time.
- If `GEAR` is set to -0.75, `ACCU` will yield an increment value of -1 after
  the first two steps, and after every step for the next three steps
  (0 -> -0.75 -> -1.5 (-0.5) -> -1.25 (-0.25) -> -1.0 (0.0) -> ...), resulting
  in the **average** of -0.75 increment/step over time.
- If `GEAR` is set to 100.35, `ACCU` will yield an increment value of 100 for
  the first two steps, and an increment value of 101 for the next step
  (0.0 -> 100.35 (0.35) -> 100.7 (0.7) -> 101.05 (0.05) -> ...), as more steps
  are carried out, the fractional part of `ACCU` will ensure that the
  **average** of 100.35 increment/step is achieved.

## Internal Increment Step Period Logic

With every incoming step, the cycles, which expired from the last step (stepPeriod), are used as divisor for the a step frequency division.  
The calculated step frequency is further adapted by a freely assignable frequency multiplier freqMult. This multiplier utilizes a data format of **s8.8**, which consists of an 8-bit signed integer part and a 8-bit fractional part.

- `stepFreq` = ( (freqDivident x 2^16) / stepPeriod ) x (freqMult / 256)

As each count cycle consists of 6 internal clock cycles (nominal 60 MHz), stepPeriod is incremented by 1 every 100 ns.  
Besides the sign of freqMult, the DIR input at the moment the STP is counted determines the sign of the multiplier. As freqDivident is interpreted as unsigned value, this results to following step frequency options:  
- If DIR=0 and freqMult >0 : `stepFreq` >0 
- If DIR=0 and freqMult <0 : `stepFreq` <0 
- If DIR=1 and freqMult >0 : `stepFreq` <0 
- If DIR=1 and freqMult <0 : `stepFreq` >0 

The final `stepFreq` value is then written into the assigned register. By adapting freqDivident and freqMult, the step input frequency can freely translated into a fitting frequency value for the particular register.  
Please consider potential integer overflow by assigning the correct parameters as this is not evaluated by the program.

## Input Signals and Input Pins and Restrictions  
Following inputs can be utilized for STP/DIR signals:
- DIRECT_IN[0], DIRECT_IN[1], and DIR_IN

Following combinations are allowed:
- STP at DIRECT_IN[0] and DIR at DIRECT_IN[1]
- STP at DIRECT_IN[0] and DIR at DIR_IN
- STP at DIRECT_IN[1] and DIR at DIR_IN
- The assignment of STP at DIRECT_IN[1] and DIR at DIRECT_IN[0] is threated as special case, where the step period is filtered with a biquad filter before calculating the `stepFreq` forumula (refer below).

All of these are alternate pin assignments and must be assigned before by adapting the CHIP.IO_MATRIX register.

### Input Update Rate Restrictions

- The maximum valid update frequency of the STP input is 0.5 MHz.  
- If the biquad option is used, it might be that 0.5 MHz are too fast as the internal calculation process takes exactly 120 internal clock cycles, which might be too much if an external clocked step frequency of 0.5 MHz is peformed, taken all potential clock uncertainty margins into account.
- A step duration (STP at high level) must be at least 100 ns long to be detected and must not exceed 1.8 us to not count a single step twice!
- The maximum STP period is determined by the usage of u16 values for the period count. As every 6th internal clock cycle increases the counter by 1, the maximum step period = ~6.5 ms (= 6 x 65535 / 60000000).

## Setup and Configuration

Generally, the connected motor should be stopped before attempting to set up and
configure the Step/Dir functionality.  

### General Setup Procedure

1. Assign the desired pin functions (DIR_IN, DIRECT_IN[0], DIRECT_IN[1]) to
   the desired pins on the chip through the CHIP.IO_MATRIX register.
2. Load this program's .hex file into the IO Controller's RAM. This can be done
   via the TMCL-IDE's IOController tool, via the included example in the
   PyTrinamic Python package, or manually via other methods. Refer to the
   TMC6460 data sheet for more details on this step.
3. Switch to IO Controller RAM execution by writing IO_CONTROLLER.COMMAND =
   0xFFFFFFFF.
4. Optionally, check the program version no. by writing IO_CONTROLLER.COMMAND
   = 0xAA000000, afterwards RESPONSE_1 becomes 0x46525101 if this program was
   uploaded correctly.
5. Finally, configure and start the Step/Dir/Freq input support as described in the
   following section.

### Available Commands and Program Configuration

Five program-specific commands are available:  
- Preparation, single internal registers write.
- Debug, single internal registers readout.
- Main command, start continuous operation.
- Optionally, biquad filter preparation and biquad filter preset.

#### Preparation Command

For initial setup, it might be desired to assign specific values to the `TARGET`
and `ACCU` internal registers.
This is needed, for example, to align the internal registers with the
controller's actual position before starting the continuous Step/Dir operation.  

Write the following register sequence to prepare the `TARGET` and `ACCU`
internal registers (COMMAND must be the last register to write):  
**RESPONSE_1** = 0xFFFFFFFF & _TARGET_VAL_START_VAL_  
**RESPONSE_2** = 0x00FFFF00 & _ACCU_VAL_START_VAL_  
**COMMAND**    = 0x1C000000 | (0x03FF0000 & (_TARGET_ADDRESS_ << 16))  

With the following variables:  
- _TARGET_VAL_START_VAL_
  - Value to write to the `TARGET` internal register before overwriting the
    target register.
  - The used value should match the chosen byte mask as described below.
- _ACCU_VAL_START_VAL_
  - Value to write to the `ACCU` internal register.
  - Data format: **s8.16**
  - Only the fractional part of the accumulator should be used.
- _TARGET_ADDRESS_
  - Address of the TMC6460 register where the internal `TARGET` data is written.

#### Debug Command

Write the following register to read out the current value from the `TARGET` and
`ACCU` internal registers:  
**COMMAND** = 0x18000000  

After execution, the internal stored values are shown as follows:  
**RESPONSE_1** : Actual `TARGET` internal value.  
**RESPONSE_2** : Decimal part of the actual `ACCU` internal value (**s8.16**).  

#### Continuous Operation Command

Write the following register sequence to start the continuous Step/Dir
operation (COMMAND must be the last register to write):  
**RESPONSE_1** = 0xFFFFFFFF & _GEAR_VAL_  
**RESPONSE_3** = (0xFFFF0000 & _FREQ_MULT_ << 16) | (0x0000FFFF & _FREQ_DIV_)  
**COMMAND**    = 0x10000000 | (0x03FF0000 & (_TARGET_ADDRESS_ << 16)) | (0x00003FF0 & (_FREQ_ADDRESS_ << 4)) |
(0x0000000C & (_DIR_IN_SELECT_ << 2)) | (0x00000003 & _STP_IN_SELECT_)  

With the following variables:  
- _STP_IN_SELECT_
  - STP input assignment:
    - =0: off (NOT valid)
    - =1: STP at DIRECT_IN0
    - =2: STP at DIRECT_IN1
    - =3: off (NOT valid)
- _DIR_IN_SELECT_
  - DIR input assignment:
    - =0: off
    - =1: DIR at DIRECT_IN0
    - =2: DIR at DIRECT_IN1
    - =3: DIR at DIR_IN
- _FREQ_ADDRESS_
  - Address of the TMC6460 register where the internal `stepFreq` data is written.
- _TARGET_ADDRESS_
  - Address of the TMC6460 register where the internal `TARGET` data is written.
- _GEAR_VAL_
  - This is the main increment/step ratio.
  - Data type: **s8.16**
  - For example:
    - _GEAR_VAL_ = 0x00800000 (0.5 increments/step) results in a target value
      increase with every second incoming step.
    - _GEAR_VAL_ = 0xFFC00000 (gear factor = -0.25) results in a target value
      decrease with every fourth incoming step.
    - _GEAR_VAL_ = 0x01100000 (gear factor = 1.125) results in a target value
      increase with every incoming step, except for every 8th incoming step the
      target value is increased by 2.
- _FREQ_MULT_
  - Parameter freqMult
  - Data type: **s8.8**
- _FREQ_DIV_
  - Parameter freqDiv
  - Data type: **u16**

**Configuration Examples**  

Writing  
**RESPONSE_1** = 0x00555500  
**RESPONSE_3** = 0x01000131  
**COMMAND** = 0x1150384D  
Results in the following configuration:  

- The update target register is PID_VELOCITY_TARGET (0x150) and RESPONSE_2 (0x384).
- STP is assigned to DIRECT_IN[0], DIR to DIR_IN.
- With every incoming rising edge of STP, `ACCU` is increased (DIR = 0) or
  decreased (DIR = 1) by an **average** of ~1/3, which means that `TARGET` is
  increased/decreased with every third incoming step.
- freqMult = 1.0
- freqDiv = 305

Writing  
**RESPONSE_1** = 0x01400000  
**RESPONSE_3** = 0xFD809C40  
**COMMAND** = 0x11521516  
Results in the following configuration:  

- The update target register is PID_POSITION_TARGET (0x152) and PID_VELOCITY_OFFSET (0x151).
- STP is assigned to DIRECT_IN[1], DIR to DIRECT_IN[0].
- With every incoming rising edge of STP, `ACCU` will be increased (DIR = 0) or
  decreased (DIR = 1) by an **average** of 1.25.
- freqMult = -2.5
- freqDiv = 4000
- stepPeriod is forwarded to the biquad filter and the filter output is taken as stepPeriod for the the `stepFreq` formula 

#### Biquad Filter Setup Command

Before starting the main filtering function of this program, the biquad filter
coefficients must be setup according to the desired filter characteristics if the STP/DIR combination with the biquad filter is used.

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
  - COMMAND = 0x24000000 | a1[23:0]

Refer to the Biquad Filters section of the TMC6460 data sheet for more
information on the biquad filter parametrization.  
Also refer to the FILTER_SETUP section of the data sheet for more details on
the included ROM code feature.  
Before starting the continious step frequency rotuine with the biquad filter option, it is also possible to preset the filter value (u16) as follows:
- Write IO_CONTROLLER.COMMAND = 0x28000000 | (0x0000FFFF & _BIQUAD_PRESET_VAL_)

#### Additional Commands

To stop the continuous Step/Dir processing write COMMAND = 0x00000000 and afterwards RESPONSE_0 = 0x00000000.  
If the continuous processing command is currently active, the stop commands must
be executed before any other command can be processed by this program.  

It is also possible to get the program version by writing COMMAND = 0xAA000000,
after which RESPONSE_1 returns the program version (0x53545001 in this case).  

An additional command to exit the Step/Dir program is available.
Write the following register to exit the program and switch back to the IO
Controller bootloader:  
**COMMAND** = 0xFFFFFFFE  

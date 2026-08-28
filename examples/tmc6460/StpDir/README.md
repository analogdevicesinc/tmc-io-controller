# TMC6460 Step/Dir Input Support

This program enables Step/Dir input processing on the TMC6460.  

## Overview

**General idea:**  
- Two IO pins on the TMC6460 are used as the STP and DIR inputs.
- Any register on the TMC6460 is selected as the update target.
- Each incoming rising edge of the STP input triggers a new calculation phase.
- After the calculation phase, the selected target is updated with a new value:
  - The direction (sign) of the increment is decided based on the value at the
    DIR input.
  - The target's value is modified according to a configurable ratio
    (increment/step).

**Remarks**:  
- Negative and fractional increment/step ratios are also supported.
- Up to three distinct increment/step ratios can be programmed and selected
  during operation by using up to two additional IO input pins, or alternatively
  by using one additional analog input pin.
- Alternatively to the pre-programmed increment/step ratios, an analog input can
  be used to assign a continuous increment/step ratio value.

**Example application:**  
Selecting PID_POSITION_TARGET register (0x152) as the update target to allow
a BLDC motor application to make use of an existing Step/Dir control scheme.  

## Internal Processing Logic

Two internal registers are used for calculations:  
- An increment/step ratio `GEAR`.
- An accumulator value `ACCU`.

These registers use a data format of either **s8.8** or **s8.24** fixed-point.
That is, an 8-bit signed integer part, and an 8-bit/24-bit fractional part.
Having **s8.24** format allows for a better fractional increment/step precision.
Whereas an **s8.8** format results in a shorter calculation time, which in turn
allows for faster STP input update rates.  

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

## Input Signals and Input Pins

Besides the STP and DIR inputs, this program can make use of up to two
additional digital input signals, or one analog input signal, to dynamically
select between different increment/step ratios, for instance, to select
different motor velocities without altering the STP input frequency.  

Note that a maximum of three digital input pins, and a single analog input pin
on the TMC6460 can be used as input signals for this program.
Additionally, only the STP input is mandatory for this program to function.
Therefore, the following input signal combinations are possible:  
- STP input only (a single increment/step value).
- STP and DIR inputs (a single increment/step value and direction change).
- STP and AIN inputs (three distinct increment/step values or continuously
  varying increment/step values).
- STP and one `GEAR` selection input (two distinct increment/step values).
- STP, DIR and one `GEAR` selection input (two distinct increment/step values
  and direction change).
- STP and two `GEAR` selection inputs (three distinct increment/step values).
- STP, DIR and AIN inputs (three distinct increment/step values or continuously
  varying increment/step values and direction change).

### Input Update Rate Restrictions

The maximum valid update frequency of the STP input is determined by the used
input signals, as well as the selected data format of the `GEAR` value, i.e.,
**s8.8** or **s8.24**.
The following restrictions apply:  
- Up to 1 MHz if the `GEAR` selection inputs are disabled, the STP input is not
  assigned to the DIR_IN signal, and a data format of **s8.8** is used.
- Up to 0.75 MHz if the `GEAR` selection inputs are disabled, the STP input is
  not assigned to the DIR_IN signal, and a data format of **s8.24** is used.
- Up to 0.5 MHz when enabling any of the `GEAR` selection inputs, when the
  STP input is assigned to the DIR_IN signal, or when using the AIN input.
- An especial case applies when using the AIN input and a shift value different
  than 8, 16 or 24, in other words, when using a shift value where any of the
  lower 3 bits are used; in this case the maximum input update frequency depends
  on the used shift value, with a worst case scenario of 267 kHz.

### Input Pin Assignment

This program makes use of up to three of the IO Controller input signals and up
to one analog input on the TMC6460.
Namely the following: DIR_IN, DIRECT_IN[0], DIRECT_IN[1] and AIN.  

Such signals do not have dedicated pins on the TMC6460.
Instead, the signals can be assigned to one among several pins on the IC through
pin remapping and the included CHIP.IO_MATRIX register.
For more details on pin assignment refer to the TMC6460 data sheet.  

## Setup and Configuration

Generally, the connected motor should be stopped before attempting to set up and
configure the Step/Dir functionality.  

### General Setup Procedure

1. Assign the desired pin functions (DIR_IN, DIRECT_IN[0], DIRECT_IN[1], AIN) to
   the desired pins on the chip through the CHIP.IO_MATRIX register.
2. Load this program's .hex file into the IO Controller's RAM. This can be done
   via the TMCL-IDE's IOController tool, via the included example in the
   PyTrinamic Python package, or manually via other methods. Refer to the
   TMC6460 data sheet for more details on this step.
3. Switch to IO Controller RAM execution by writing IO_CONTROLLER.COMMAND =
   0xFFFFFFFF.
4. Optionally, check the program version no. by writing IO_CONTROLLER.COMMAND
   = 0xAA000000, afterwards RESPONSE_1 becomes 0x53545001 if this program was
   uploaded correctly.
5. Finally, configure and start the Step/Dir input support as described in the
   following section.

### Available Commands and Program Configuration

Three program-specific commands are available:  
- Preparation, single internal registers write.
- Debug, single internal registers readout.
- Main command, start continuous operation.

#### Preparation Command

For initial setup, it might be desired to assign specific values to the `TARGET`
and `ACCU` internal registers.
This is needed, for example, to align the internal registers with the
controller's actual position before starting the continuous Step/Dir operation.  

Write the following register sequence to prepare the `TARGET` and `ACCU`
internal registers (COMMAND must be the last register to write):  
**RESPONSE_1** = 0xFFFFFFFF & _TARGET_VAL_START_VAL_  
**RESPONSE_2** = 0x00FFFFFF & _ACCU_VAL_START_VAL_  
**COMMAND**    = 0x1C000000 | (0x03FF0000 & (_TARGET_ADDRESS_ << 16)) |
(0x0000F000 & (_TARGET_VAL_BYTE_MASK_ << 12))  

With the following variables:  
- _TARGET_VAL_START_VAL_
  - Value to write to the `TARGET` internal register before overwriting the
    target register.
  - The used value should match the chosen byte mask as described below.
- _ACCU_VAL_START_VAL_
  - Value to write to the `ACCU` internal register.
  - Data format: **s8.24**
  - Only the fractional part of the accumulator should be used.
- _TARGET_ADDRESS_
  - Address of the TMC6460 register where the internal `TARGET` data is written.
  - The actual value of the target register is read out once when the COMMAND is
    sent to allow partial overwriting of the register.
- _TARGET_VAL_BYTE_MASK_
  - Defines which bytes of the target register are overwritten with the value
    from _TARGET_VAL_START_VAL_.
  - Each bit of this value corresponds to one byte of the target register, if
    a bit is zero, the corresponding byte is not overwritten.
  - Only the lowest n bytes of _TARGET_VAL_START_VAL_ are used according to the
    number of ones in the mask; the bytes are left shifted automatically if
    required, according to the defined mask.
  - For example:
    - _TARGET_VAL_START_VAL_ = 0x00123456 and _TARGET_VAL_BYTE_MASK_ = 0xE
      (0b1110) results in a `TARGET` value of 0x12345600 |
      (target_register_read_out_value & 0x000000FF).
    - _TARGET_VAL_START_VAL_ = 0x0000ABCD and _TARGET_VAL_BYTE_MASK_ = 0x3
      (0b0011) results in a `TARGET` value of 0x0000ABCD |
      (target_address_read_out_value & 0xFFFF0000).
    - _TARGET_VAL_BYTE_MASK_ = 0xF (0b1111) results in a `TARGET` value equal to
      _TARGET_VAL_START_VAL_.
    - _TARGET_VAL_BYTE_MASK_ = 0x0 results in a `TARGET` value equal to
      target_address_read_out_value[31:0].

#### Debug Command

Write the following register to read out the current value from the `TARGET` and
`ACCU` internal registers:  
**COMMAND** = 0x18000000  

After execution, the internal stored values are shown as follows:  
**RESPONSE_1** : Actual `TARGET` internal value.  
**RESPONSE_2** : Decimal part of the actual `ACCU` internal value (**s8.24**).  

#### Continuous Operation Command

Write the following register sequence to start the continuous Step/Dir
operation (COMMAND must be the last register to write):  
**RESPONSE_1** = 0xFFFFFFFF & _GEAR_VAL_1_  
**RESPONSE_2** = 0xFFFFFFFF & _GEAR_VAL_2_  
**RESPONSE_3** = 0xFFFFFFFF & _GEAR_VAL_3_  
**COMMAND**    = 0x10000000 | (0x04000000 & (_GEAR_8DEC_ONLY_ << 26)) |
(0x03FF0000 & (_TARGET_ADDRESS_ << 16)) |
(0x0000F000 & (_TARGET_VAL_BYTE_MASK_ << 12)) |
(0x00000F80 & (_AIN_GEAR_SHIFT_ << 7)) |
(0x00000040 & (_AIN_GEAR_SELECT_EN_ << 6)) |
(0x00000020 & (_GEAR_SELECT_IN1_ << 5)) |
(0x00000010 & (_GEAR_SELECT_IN0_ << 4)) |
(0x0000000C & (_DIR_IN_SELECT_ << 2)) | (0x00000003 & _STP_IN_SELECT_)  

With the following variables:  
- _STP_IN_SELECT_
  - STP input assignment:
    - =0: off (NOT valid)
    - =1: STP at DIRECT_IN0
    - =2: STP at DIRECT_IN1
    - =3: STP at DIR_IN
- _DIR_IN_SELECT_
  - DIR input assignment:
    - =0: off
    - =1: DIR at DIRECT_IN0
    - =2: DIR at DIRECT_IN1
    - =3: DIR at DIR_IN
- _AIN_GEAR_SELECT_EN_
  - Enables the selection of a `GEAR` factor through an analog signal fed into
    the AIN input; the AIN analog value is visible in ADC.AIN_AIN_W_RAW.AIN
    register field.
  - Two selection modes are available:
    - Discrete factor selection.
      - Active when both _GEAR_SELECT_IN0_ and _GEAR_SELECT_IN1_ are enabled.
      - In this mode, only one of three `GEAR` factors can be selected.
      - `GEAR` = _GEAR_VAL_1_ if AIN < 12288,
      - `GEAR` = _GEAR_VAL_2_ if the 12288 <= AIN < 24576, and
      - `GEAR` = _GEAR_VAL_3_ otherwise.
    - Continuous factor selection.
      - Active when any of _GEAR_SELECT_IN0_ or _GEAR_SELECT_IN1_ are disabled.
      - In this mode, the `GEAR` factor is directly taken from the current AIN
        value; optionally, the AIN value can be shifted with _AIN_GEAR_SHIFT_.
      - `GEAR` = AIN << _AIN_GEAR_SHIFT_.
- _AIN_GEAR_SHIFT_
  - Used to left shift the raw AIN value before assigning it as the `GEAR`
    factor when using the analog signal continuous gear selection.
- _GEAR_SELECT_IN0_
  - Enables the selection of the _GEAR_VAL_2_ value as the `GEAR` factor
    through an input signal.
  - If enabled and DIRECT_IN[0] = 1: Actual `GEAR` factor equals _GEAR_VAL_2_.
  - Must not be enabled if either of the STP or DIR inputs make use of
    DIRECT_IN[0] signal.
  - Alternatively, it determines the analog gear selection mode if
    _AIN_GEAR_SELECT_EN_ is enabled (see description above).
- _GEAR_SELECT_IN1_
  - Enables the selection of the _GEAR_VAL_3_ value as the `GEAR` factor
    through an input signal.
  - If enabled and DIRECT_IN[1] = 1: Actual `GEAR` factor equals _GEAR_VAL_3_.
  - Must not be enabled if either of the STP or DIR inputs make use of
    DIRECT_IN[1] signal.
  - If both _GEAR_SELECT_IN0_ and _GEAR_SELECT_IN1_ are enabled, then the
    DIRECT_IN[0] signal takes precedence, i.e., if both DIRECT_IN[0] and
    DIRECT_IN[1] are active, then _GEAR_VAL_2_ is used as the `GEAR` factor.
  - Alternatively, it determines the analog gear selection mode if
    _AIN_GEAR_SELECT_EN_ is enabled (see description above).
- _TARGET_VAL_BYTE_MASK_
  - Defines which bytes of the chosen target register are overwritten with the
    value from `TARGET`.
  - Each bit of this value corresponds to one byte of the chosen target
    register, if a bit is zero, the corresponding byte is not overwritten and
    its current value is kept.
  - Only the lowest n bytes of `TARGET` are used according to the
    number of ones in the mask; the bytes are left shifted automatically if
    required, according to the defined mask.
  - For example:
    - If _TARGET_VAL_BYTE_MASK_ = 0xC (0b1100) and the current `TARGET`
      = 0x00001234 results in a value written into the target register of
      0x12340000 | (target_register_read_out_value & 0x0000FFFF).
    - If _TARGET_VAL_BYTE_MASK_ = 0x3 (0b0011) and the current `TARGET`
      = 0x0000ABCD results in a value written into the target register of
      0x0000ABCD | (target_address_read_out_value & 0xFFFF0000).
    - Having _TARGET_VAL_BYTE_MASK_ = 0xF (0b1111) results in a value written
      into the target register equal to all bytes of `TARGET`.
    - _TARGET_VAL_BYTE_MASK_ = 0x0 (no byte is used) is NOT valid.
- _TARGET_ADDRESS_
  - Address of the TMC6460 register where the internal `TARGET` data is written.
  - The actual value of the target register is read out to allow partial
    overwriting of the register.
- _GEAR_8DEC_ONLY_
  - If enabled, the `GEAR` factor utilizes only 16 bits with **s8.8** format,
    that is, only eight bits are used for the decimal part.
  - Enabling this allows for faster update rates at the STP input, at the cost
    of less precision of the decimal part of `GEAR`.
  - If enabled, only the upper 2 bytes of _GEAR_VAL_1_ are used.
  - Enabling this only makes sense when using a single increment/step ratio, as
    only then the faster input update rates can be achieved.
- _GEAR_VAL_1_
  - This is the main increment/step ratio.
  - Data type: **s8.24** or **s8.8** if _GEAR_8DEC_ONLY_ = 1.
  - For example:
    - _GEAR_VAL_1_ = 0x00800000 (0.5 increments/step) results in a target value
      increase with every second incoming step.
    - _GEAR_VAL_1_ = 0xFFC00000 (gear factor = -0.25) results in a target value
      decrease with every fourth incoming step.
    - _GEAR_VAL_2_ = 0x01100000 (gear factor = 1.125) results in a target value
      increase with every incoming step, except for every 8th incoming step the
      target value is increased by 2.
- _GEAR_VAL_2_
  - 2nd increment/step factor.
  - Data type: always **s8.24**.
  - Used only if _GEAR_SELECT_IN0_ = 1 and DIRECT_IN[0] = 1.
- _GEAR_VAL_3_
  - 3rd increment/step factor.
  - Data type: always **s8.24**.
  - Used only if _GEAR_SELECT_IN1_ = 1 and DIRECT_IN[1] = 1, and additionally
    when DIRECT_IN[0] = 0 if _GEAR_SELECT_IN0_ is also enabled.

**Configuration Examples**  

Writing  
**RESPONSE_1** = 0x00555555  
**COMMAND** = 0x1150F00D  
Results in the following configuration:  

- The update target register is PID_VELOCITY_TARGET (0x150).
- STP is assigned to DIRECT_IN[0], DIR to DIR_IN.
- The maximum valid STP input frequency is 0.75 MHz.
- With every incoming rising edge of STP, `ACCU` is increased (DIR = 0) or
  decreased (DIR = 1) by an **average** of ~1/3, which means that `TARGET` is
  increased/decreased with every third incoming step.

Writing  
**RESPONSE_1** = 0x01400000  
**COMMAND** = 0x1552F006  
Results in the following configuration:  

- The update target register is PID_POSITION_TARGET (0x152).
- The maximum valid STP input frequency is 1.0 MHz, since `GEAR` factor is set
  to use only 16 bits.
- STP is assigned to DIRECT_IN[1], DIR to DIRECT_IN[0].
- With every incoming rising edge of STP, `ACCU` will be increased (DIR = 0) or
  decreased (DIR = 1) by an **average** of 1.25.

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

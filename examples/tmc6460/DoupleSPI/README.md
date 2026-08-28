# TMC6460 Double SPI and 3-wire SPI Encoder Support

## Introduction  

This program utilizes the bootloader routine that provides SPI/SSI encoder support.
This bootloader routine creates a single SPI/SSI controller that can send configuration datagrams, as well as it also reads out permanently the encoder and stores the value in the PHI_EXT_A or PHI_EXT_B register.
As this program expands the original bootloader routine, refer to SPI_ENC section of TMC6460 manual for more information because the following explanation only focus on additional features that provides only this program and not the bootloader routine.
This means also that the original access possibilities remain untouched within this program:
- Read access by sending two datagrams to one SPI/SSI client
- Write access by sending one datagram to one SPI/SSI client
- Permanent readout of one SPI client by writing the incoming data into PHI_EXT_A or PHI_EXT_B
- RESPONSE_3 provides the SPI client data after a successful datagram transfer  
Primary goal of this program is the support of two connected SPI/SSI encoders directly. 
Secondary objective was to keep one of the encoder interfaces (pins ENC_A...ENC_N, HALL_U...HALL_W) free of the SPI pin assignments to provide a third encoder interface.
The programs offers also an opportunity to connect one 3-wire SPI encoder.
In the following, it is only referred to SPI encoder, whereas SSI encoders are also possible to connect as the SDO from controller to encoder can be omitted.

## Expanded Feature Set

Additional features are:
- Connecting two SPI clients 
  * Parallel mode: same SDO, SCK, and nCS signal lines, two separate incoming SDI data lines 
  * Sequential mode: same SDO, SCK signal lines, separate nCS lines, one or two incoming SDI data lines 
  * Optional assignment of a 2nd bit mask for the 2nd SPI client
- Connecting one 3-wire SPI clients with a shared SDO/SDI signal line (operates as single SPI encoder)
- Optionally invert incoming data to provide the option to turn enocder direction without dismounting the encoder mechanically
- Increase the number of data bits per datagram from 32 to 40 bits for single or serial double SPI mode
  * Some encoders provides angle not directly with the incoming data, encoder data is just sent out until a couple of bits are already received
  * That's why this extension has been generated, but if more than 32 bits are assigned, the first eight received bits are only forward to the reply registers and are not used for SPI angle data.
  * Only the last 32 bits are checked against the bit mask to be forwarded to the PHI_EXT_A resp. PHI_EXT_B register fields that only contains 24 bits each.
- Direct IO_MATRIX pin assignment without the need of manually assign the correct pins beforehand
- Potential higher serial clock frequency (up to 7.5 MHz instead of 3.0 MHz of the bootloader routine)

## Configuration  

Parallel mode:  
- Both encoders are readout/configured in parallel at the same time (nCS
- Connect one serial clock line SCK at DIRECT_OUT0 to pin ENC_A only
  * max. SCK frequency: 6.0 MHz
- Only one SDO line is available and must be assigned to DIRECT_OUT2 (_SWAP_SDO_CSN_ASSIGN_=1), which is only available at pin HALL_W
- One or two chip-select line(s) nCS at DIRECT_OUT1 that must be assigned to pins REF_R and/or UART_TXD only
- For the SPI encoder data outputs, both SDI input channels must be selected and enabled
  * DIRECT_IN0 data is forwarded to RESPONSE_3 and PHI_EXT_A
  * DIRECT_IN1 data is forwarded to RESPONSE_2 and PHI_EXT_B  

Sequential mode:  
- Each of both encoders is readout sequentially, one after the other.
- It is recommended to configure each encoder separately.
- One serial clock line SCK at DIRECT_OUT0 to pin ENC_A only
  * max. SCK frequency: 7.5 MHz
- One serial data output SDO at DIRECT_OUT1 (pin ENC_N only) or DIRECT_OUT2 (pin HALL_W only)
- Two chip-select lines nCS assigned directly to the pins REF_R and UART_TXD
  * This program utilizes the BRAKE assignment of these pins to automatically switch between the active (nCS = 0) and inactive (nCS = 1) phase of nCS for both encoders.
  * That's why the original BRAKE feature must NOT be used if this program is used for sequential SPI encoders.
  * MCC_CONFIG.BRAKE_CHOPPER_LIMITS register is assigned automatically to provide the required BRAKE output level.
  * In case SDO is assigned to DIRECT_OUT2, the pins REF_R and UART_TXD are automatically switched between DIRECT_OUT1 (active nCS phase) and BRAKE (inactive).
  * In case SDO is assigned to DIRECT_OUT1, the pins REF_R and UART_TXD are automatically switched between BRAKE (active nCS phase) and main function of these pins (inactive) as DIRECT_OUT1 is occupied by SDO. For UART_TXD, the main function is an output with the desired level of 1 during inactive phase, whereas REF_R is an input. That's why the pull-up must be set manually beforehand in the CHIP.IO_PU_PD register to ensure a proper inactive nCS level of 1. 
- For the SPI encoder data outputs, one or two SDI input channel(s) can be utilized, but input channel assignment is restricted as follows:
  * DIRECT_IN0 is always available and can be assigned to pin ENC_B or pin REF_L
  * DIRECT_IN1 is only available if SDO is NOT assigned to DIRECT_OUT1 (ENC_N pin only), if SDO is assigned to DIRECT_OUT2, only pin PWM_IN can be assigned as DIRECT_IN1
- It is possible to swap which nCS signal line is served first.
- First incoming data is forwarded to RESPONSE_3 and PHI_EXT_A, whereas second incoming data is forwarded to RESPONSE_2 and PHI_EXT_B  

3-wire mode:  
- Only one 3-wire SPI encoder can be connected.
- One serial clock line SCK at DIRECT_OUT0 that can be assigned to pin ENC_A or pin UART_TXD
  * max. SCK frequency: 5.0 MHz
- nCS must be assigned to pin HALL_W (DIRECT_OUT2) only
- Serial data output SDO and data input SDI must be assigned both to pin ENC_N (DIRECT_OUT1 and DIRECT_IN1) only 
  * Only DIRECT_IN1 input channels must be enabled
  * Activating ENC_N as input and output synchronously will activate 3-wire SPI automatically
- During each datagram, pin ENC_N is assigned as output first (SDO) as soon as the SPI datagram is started (nCS falls)
- After a predefined number of SPI bits, pin ENC_N is swapped to an input.
  * The number of SPI bits when to swap can be assigned freely (refer below: _OUT1_IN1_SWAP_BIT_NO_)

## General Procedures to configure and start Double SPI Encoder support  

The sequence to activate double SPI resp. 3-wire SPI enocder support:
1. Start-up and load the program into the chip (via IOController tool of the IDE or manually, refer to the TMC6460 manual for the upload process).  
2. Switch to RAM execution (IO_CONTROLLER.COMMAND = 0xFFFFFFFF).  
3. Optionally check the version no.: Send COMMAND = 0xAA000000, afterwards RESPONSE_1 forwards 0x53504906 if this program was uploaded correctly.  
4. Motor should be stopped.  
5. Finally configure and start the Double SPI encoder support as described in the following:  
   
**Send the following sequence to prepare inversion values for both angle values:**  
**RESPONSE_1** = 0x00FFFFFF && _INV_VAL_1_  
**RESPONSE_2** = 0x00FFFFFF && _INV_VAL_2_  
**RESPONSE_2** = 0xFFFFFFFF && __SPI_BIT_MASK_2_  
**COMMAND**    = 0x10000000  

with the following variables:  
- _INV_VAL_1_  
  * Is only applied to the PHI_EXT_A value
  * If _USE_INV_VAL1_=1, PHI_EXT_A = _INV_VAL_1_ - incoming_data
- _INV_VAL_2_  
  * Is only applied to the PHI_EXT_B value
  * If _USE_INV_VAL2_=1, PHI_EXT_B = _INV_VAL_2_ - incoming_data
- _SPI_BIT_MASK_2_  
  * Is only applied to the 2nd encoder
  * Must be enabled by _EN_2ND_BIT_MASK_ = 1 (refer below)
  * All relevant data of the incoming data stream must be assigned as 1 in the mask.
  * The mask is only checked against the last 32 bits of the incoming data stream if more than 32 bits are assigned as datagram length.
  * Refer to the TMC6460 manual for further information how to assign the bit mask correctly.

Assigning the enocder resolution to _INV_VAL_1_ and/or _INV_VAL_2_ will turn encoder direction for the particular encoder value at PHI_EXT_A resp. PHI_EXT_B without dismounting the encoder mechanically.
Both values _INV_VAL_1_ and _INV_VAL_2_ must be activated separately at the beginning of the SPI readout process.
If inversion values and/or a 2nd bit mask must be used, this has to be configured before starting the SPI readout process.  

**Send the following sequence to start SPI datagrams:**  
**RESPONSE_1** =  0xFFFFFFFF && _DATA_TO_ENC_  
**RESPONSE_2** =  0xFFFFFFFF && _SPI_BIT_MASK_  
**RESPONSE_3** = (0xFF000000 && (_DATA_TO_ENC_EXT_ << 24)) || (0x00FC0000 && (_OUT1_IN1_SWAP_BIT_NO_ << 18)) || (0x00020000 && (_USE_INV_VAL2_ << 17)) || (0x00010000 && (_USE_INV_VAL1_ << 16)) || (0x0000C000 && (_AUTO_ASSIGN_DIRECT_IN1_ << 14)) || (0x00003000 && (_AUTO_ASSIGN_DIRECT_IN0_ << 12)) || (0x00000800 && (_AUTO_ASSIGN_DIRECT_OUT2_ << 11)) || (0x00000600 && (_AUTO_ASSIGN_DIRECT_OUT0_ << 9)) || (0x000001C0 && (_AUTO_ASSIGN_DIRECT_OUT1_ << 6)) || (0x00000020 && (_SWAP_FIRST_SEQ_CLIENT_ << 5)) || (0x00000010 && (_EN_AUTO_SEQ_SWITCHING_ << 4)) || (0x00000008 && (_EN_2ND_BIT_MASK_ << 3)) || (0x00000004 && (_EN_PARALLEL_MODE_ << 2)) || (0x00000003 && _ASSIGN_INPUT_MODE_)  
**COMMAND**    =  0xF0000000 || (0x0C000000 && (_SPI_MODE_ << 26)) || (0x03000000 && (_SPI_REQUEST_TYPE_ << 24)) || (0x00FF0000 && (_SPI_CSH_CNT_ << 16)) || (0x00008000 && (_SWAP_SDO_CSN_ASSIGN_ << 15)) || (0x00004000 && (_EN_DOUBLE_SPI_ << 14)) || (0x00003F00 && (_SPI_BIT_CNT_ << 8)) || (0x000000FF && _SCK_HALF_PERIOD_)

with the following variables:  
- _DATA_TO_ENC_  and _DATA_TO_ENC_EXT_
  * Data that is sent to the encoder, incl. optional address data (msBit first!) 
  * Similar to the bootloader routine, refer to the TMC6460 manual for more information
  * In case more than 32 bits are defined (_SPI_BIT_CNT_ > 32), the missing bits for data transfer are provided by _DATA_TO_ENC_EXT_ that provides the least significant part of the _DATA_TO_ENC_
  * E.g. if _SPI_BIT_CNT_ = 40, _DATA_TO_ENC_ = 0x12345678, and _DATA_TO_ENC_EXT_ = 0xAB following data is send to the encoder: 0x12345678AB
- _SPI_BIT_MASK_  
  * Is applied to both encoders or just the 1st encoder if a 2nd mask is used
  * All relevant data of the incoming data stream must be assigned as 1 in the mask.
  * The mask is only checked against the last 32 bits of the incoming data stream if more than 32 bits are assigned as datagram length.
  * Else it is similar to the bootloader routine, refer to the TMC6460 manual for more information
- _SPI_MODE_  
  * SPI mode 0...3
  * Similar to the bootloader routine, refer to the TMC6460 manual for more information
- _SPI_REQUEST_TYPE_  
  * One datagram (=0), two datagrams (=1), or an endless SPI datagram stream for readout is sent and stored in PHI_EXT_A (=2) resp. PHI_EXT_B (=3)
  * Similar to the bootloader routine, refer to the TMC6460 manual for more information
- _SPI_CSH_CNT_  
  * Waiting time between two SPI datagrams
  * Similar to the bootloader routine, refer to the TMC6460 manual for more information
- _SWAP_SDO_CSN_ASSIGN_  
  * In case _SWAP_SDO_CSN_ASSIGN_ = 0, SDO is assigned to DIREC_OUT1, nCS is assigned to DIRECT_OUT2
  * In case _SWAP_SDO_CSN_ASSIGN_ = 1, SDO is assigned to DIREC_OUT2, nCS is assigned to DIRECT_OUT1
  * Similar to the bootloader routine, refer to the TMC6460 manual for more information
  * As stated before, this assignment impacts the generation of the two nCS channels if sequential SPI support is activated
- _SCK_HALF_PERIOD_  
  * Defines SCK frequency
  * Similar to the bootloader routine, refer to the TMC6460 manual for more information
- _SPI_BIT_CNT_  
  * Number of bits per datagram
  * Similar to the bootloader routine, except up to 40 bits are possible now, refer to the TMC6460 manual for more information
  * For parallel mode, only up to 24 bits are valid.
- _EN_DOUBLE_SPI_  
  * Enable double SPI support
  * Further configuration and assignments are taken from RESPONSE_3 register
- _AUTO_ASSIGN_DIRECT_IN1_
  * Automatically assigns one of the following pins as DIRECT_IN1:
  * =0: No automatic assignment, IO_MATRIX must be assigned manually for DIRECT_IN1 if it must be utilized.
  * =1: ENC_N  (if ENC_N is assigned as input, DIRECT_OUT1 canNOT be used)
  * =2: PWM_IN
  * =3: NOT valid
- _AUTO_ASSIGN_DIRECT_IN0_
  * Automatically assigns one of the following pins as DIRECT_IN0:
  * =0: No automatic assignment, IO_MATRIX must be assigned manually for DIRECT_IN0 if it must be utilized.
  * =1: ENC_B
  * =2: REF_L
  * =3: NOT valid
- _AUTO_ASSIGN_DIRECT_OUT2_
  * Automatically assigns HALL_W pin as DIRECT_IN2 if _AUTO_ASSIGN_DIRECT_OUT2_ = 1
  * In case _AUTO_ASSIGN_DIRECT_OUT2_ = 0, no automatic assignment, IO_MATRIX must be assigned manually for DIRECT_IN2 if it must be utilized.
- _AUTO_ASSIGN_DIRECT_OUT0_
  * Automatically assigns one of the following pins as DIRECT_IN0:
  * =0: No automatic assignment, IO_MATRIX must be assigned manually for DIRECT_IN0 if it must be utilized.
  * =1: ENC_A
  * =2: UART_TXD
  * =3: NOT valid
- _AUTO_ASSIGN_DIRECT_OUT1_
  * Automatically assigns one of the following pins as DIRECT_IN0:
  * =0: No automatic assignment, IO_MATRIX must be assigned manually for DIRECT_IN0 if it must be utilized.
  * =1: REF_R
  * =2: UART_TXD
  * =3: REF_R and UART_TXD (must be selected if sequential SPI support is activated)
  * =4: ENC_N (if ENC_N is assigned as input, DIRECT_OUT1 canNOT be used)
  * >4: NOT valid
- _SWAP_FIRST_SEQ_CLIENT_
  * Only relevant in case sequential SPI mode is selected
  * _SWAP_FIRST_SEQ_CLIENT_ = 0, the encoder connected to REF_R is the 1st encoder, the encoder connected to UART_TXD is the 2nd encoder
  * _SWAP_FIRST_SEQ_CLIENT_ = 1, the encoder connected to UART_TXD is the 1st encoder, the encoder connected to REF_R is the 2nd encoder
- _EN_AUTO_SEQ_SWITCHING_
  * Enable automatic sequential encoder swapping after a datagram is finished.
- _EN_2ND_BIT_MASK_
  * Enables 2nd bit mask for the 2nd encoder.
- _EN_PARALLEL_MODE_
  * Enables parallel mode for double SPI support.
- _ASSIGN_INPUT_MODE_
  * Activates the DIRECT_INx input channels:
  * =0: Not valid for double SPI support
  * =1: Only DIRECT_IN0 is activated.
  * =2: Only DIRECT_IN1 is activated.
  * =3: Both DIRECT_IN0 and DIREC_TIN1 are activated.
- _OUT1_IN1_SWAP_BIT_NO_
  * Defines the number of SPI bits within one SPI datagram after which the ENC_N is swapped from SDO to SDI (refer to 3-wire SPI mode)
- _USE_INV_VAL1_
  * Enables the inversion of PHI_EXT_A values: PHI_EXT_A = _INV_VAL_1_ - incoming_data, else PHI_EXT_A = incoming data
- _USE_INV_VAL2_
  * Enables the inversion of PHI_EXT_B values: PHI_EXT_B = _INV_VAL_2_ - incoming_data, else PHI_EXT_B = incoming data

**Send the following sequence to finish an endless SPI stream:**  
**COMMAND** = 0x00000000  

## Return to Bootloader  

**Send the following sequence to switch to bootloader back:**  
**COMMAND** = 0xFFFFFFFE  

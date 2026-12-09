# TMC8100 protocol code examples

This folder contains code examples for the programmable IO controller inside the [TMC8100](https://www.analog.com/en/products/tmc8100.html). 
The examples have been designed to operate in conjunction with the [TMC8100-EVAL-KIT](https://www.analog.com/en/resources/evaluation-hardware-and-software/evaluation-boards-kits/tmc8100-eval-kit.html) 
and an encoder supporting the particular protocol. All code examples are available as source code. The subfolders typically include at least the following files:
- \*.asm this is the source code file for the IO controller inside the TMC8100
- \*.hex file generated from the \*.asm source code file using [pasm](https://github.com/analogdevicesinc/tmc-io-controller/tree/master/pasm)
- \*.py python script for downloading the \*.hex file to the TMC8100 on the TMC8100-EVAL-KIT and communicating with / reading out the encoder attached to the TMC8100-EVAL-KIT

For some of the examples app notes are available [TMC8100 with Application Notes](https://www.analog.com/en/products/tmc8100.html)

These program examples are intended as a starting point for supporting encoders with the particular bus protocols and maybe modified to support additional commands, different datagram length, optional CRC checksum, binary / gray coding etc. 

For the [Landungsbruecke](https://www.analog.com/en/resources/evaluation-hardware-and-software/evaluation-boards-kits/landungsbruecke.html) used with the TMC8100-EVAL (both are part of the TMC8100-EVAL-KIT)
at least firmware version 3.10.3 (latest version [here](https://github.com/analogdevicesinc/TMC-EvalSystem/releases)) should be installed for proper support of the TMC8100-EVAL and the python script examples. 
The firmware of the Landungsbruecke maybe updated using the [TMCL-IDE](https://www.analog.com/en/resources/evaluation-hardware-and-software/motor-motion-control-software/tmcl-ide.html#latest).

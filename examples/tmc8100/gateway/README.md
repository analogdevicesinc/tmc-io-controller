# TMC8100 gateway example

In this example the [TMC8100](https://www.analog.com/en/products/tmc8100.html) is used as an encoder protocol gateway for conversion between A-format(R) on the controller side and BiSS-C for the encoder.
As soon as the gateway receives an A-format(R) 'CDF0' command from the controller it fetches the latest encoder position and status information from the encoder using the BiSS-C protocol and replies to the controller request with the latest encoder information in A-format(R).

For controller emulation a [TMC8100-EVAL-KIT](https://www.analog.com/en/resources/evaluation-hardware-and-software/evaluation-boards-kits/tmc8100-eval-kit.html) is used for generating the encoder requests using A-format(R). A custom TMC8100-GW PCB with [TMC8100](https://www.analog.com/en/products/tmc8100.html) is used as gateway.

![test setup with TMC8100-EVAL-KIT and TMC8100-gw](gw_test_setup.png)

## Gateway

After power-on the gateway software has to be downloaded to the TMC8100-GW PCB using the USB connection. The USB interface is also used here to provide power supply to the attached encoder. A python script *tmc8100-gw.py* automatically donwloads the gateway software *tmc8100-gw.hex* into the memory of the [TMC8100](https://www.analog.com/en/products/tmc8100.html) and starts execution after pressing *RETURN*.

![Start gateway software](tmc8100-gw_terminal.png)

The gateway software will listen for A-format(R) *CDF0* commands and initiate a BiSS-C transaction with the attached encoder accordingly.

The PCB hardware includes the [TMC8100](https://www.analog.com/en/products/tmc8100.html), a USB to serial converter, an EEPROM for optional stand-alone bootstrap and 3x RS485 transceiver - 2x for the BiSS-C interface (top connector) and 1x for the A-format(R) protocol connection (bottom connector).

Schematic overview:


![tmc8100-gw schematic](tmc8100-gw_v01-SCH.png)

![tmc8100-gw top view](tmc8100-gw_v10-TOP.png)


## TMC8100-EVAL-KIT

The controller with A-format(R) interface is emulated in this test setup with another [TMC8100](https://www.analog.com/en/products/tmc8100.html) on a standard [TMC8100-EVAL-KIT](https://www.analog.com/en/resources/evaluation-hardware-and-software/evaluation-boards-kits/tmc8100-eval-kit.html).

A python script with GUI *tmc8100-eval_nikon_A-format_demo.py* is available for download of the *tmc8100-eval_A_format_encoder_demo.hex* software.

![tmc8100-eval-kit python gui](tmc8100-eval_a-format_gui.png)

The example software for download to the [TMC8100-EVAL-KIT](https://www.analog.com/en/resources/evaluation-hardware-and-software/evaluation-boards-kits/tmc8100-eval-kit.html) and TMC8100-GW are available as source code (*\*.asm*) and can be translated into *\*.hex* files using [pasm](https://github.com/analogdevicesinc/tmc-io-controller/tree/master/pasm)



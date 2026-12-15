################################################################################
# Copyright © 2026 Analog Devices, Inc.
################################################################################

#!/usr/bin/env python3

import time
import serial
from intelhex import IntelHex

import random
import math

def open_port(index):
    ser.baudrate = 115200
    ser.port = str(ports[index]).split()[0]
    ser.open()

def close_port():
    ser.close()

ser = serial.Serial()

# COM port select box
import serial.tools.list_ports
ports = serial.tools.list_ports.comports()
number_of_ports = len(ports)

# select port
print("Available ports:")
port_index = 0
while port_index < number_of_ports:
    print(str(port_index) + " - " + str(ports[port_index]))
    port_index += 1
selection = input("Select port: ")
port_index = int(selection)
open_port(port_index)

##
## UART bootloader communication
##

## UART get bootloader version
def uart_get_bootloader_version():
    ser.write(b"\x55\x00")
    reply = ser.read(1)
    print(f"TMC8100 bootloader version: {reply[0]:02x}")

## UART get chip id
def uart_get_chip_id():
    ser.write(b"\x55\x08")
    reply = ser.read(4)
    print(f"TMC8100 chip ID: {reply[0]:c} {reply[1]:c} {reply[2]:c} {reply[3]:c}")

## UART get chip revision
def uart_get_chip_revision():
    ser.write(b"\x55\x09")
    reply = ser.read(1)
    print(f"TMC8100 chip revision: {reply[0]:02x}")
    
def uart_set_program_memory_address(addr_low, addr_high):
    data = (b"\x55\x01")
    data += bytes([addr_low])
    data += bytes([addr_high])
    ser.write(data)

def uart_write_program_memory_data(data_low, data_high):
    data = (b"\x55\x02")
    data += bytes([data_low])
    data += bytes([data_high])
    ser.write(data)

def uart_read_program_memory_data():
    ser.write(b"\x55\x03")
    reply = ser.read(2)
    return [reply[0], reply[1]]

def uart_enable_i2c(clk_div_low, clk_div_high):
    data = (b"\x55\x04")
    data += bytes([clk_div_low])
    data += bytes([clk_div_high])
    ser.write(data)
    reply = ser.read(1)
    print(f"I2C init ack received: {reply[0]:02x}")

def uart_write_eeprom(addr_low, addr_high, data_low, data_high):
    data = (b"\x55\x05")
    data += bytes([addr_low])
    data += bytes([addr_high])
    data += bytes([data_low])
    data += bytes([data_high])
    ser.write(data)
    reply = ser.read(1)
    print(f"EEPROM write ack received: {reply[0]:02x}")

def uart_read_eeprom(addr_low, addr_high):
    data = (b"\x55\x06")
    data += bytes([addr_low])
    data += bytes([addr_high])
    ser.write(data)
    reply = ser.read(2)
    return [reply[0], reply[1]]

def uart_start_program():
    print("Start program in TMC8100 program memory ...")
    ser.write(b"\x55\x07")

print("** Note: this version does not support reset of the TMC8100 - has to be done manually e.g power cycle **")
uart_get_bootloader_version()
uart_get_chip_id()
uart_get_chip_revision()

def uart_load_exec_file():
    # load file
    hexFile = IntelHex("tmc8100-gw.hex")
    startAddr = hexFile.minaddr()
    endAddr = hexFile.maxaddr()
    print("Loading Hex File: tmc8100-gw.hex")
    print(f"Start Address: 0x{startAddr:04x}, End Address: 0x{endAddr:04x}, Size: " + str(endAddr - startAddr + 1) + " Bytes")
    # download to TMC8100
    print("Downloading Hex File ...")
    address = startAddr
    index = startAddr
    while address < endAddr:
        address_low = address & 0xff
        address_high = (address >> 8) & 0x07
        address_high += 0x08
        data_low = hexFile[index]
        index += 1
        data_high = hexFile[index]
        index += 1
        # set address
        uart_set_program_memory_address(address_low, address_high)
        # write instruction
        uart_write_program_memory_data(data_low, data_high)
        #print(f"WRITE - Address: 0x{address_high:02x}{address_low:02x}, Instruction: 0x{data_high:02x}{data_low:02x}")
        # set address
        uart_set_program_memory_address(address_low, address_high)
        # read instruction
        value = uart_read_program_memory_data()
        #print(f"READ - Address: 0x{address_high:02x}{address_low:02x}, Instruction: 0x{value[1]:02x}{value[0]:02x}")
        address += 1
    # verify download
    print("Verification ...")
    address = startAddr
    address_low = address & 0xff
    address_high = (address >> 8) & 0x07
    address_high += 0x88
    index = address
    address_last = address
    while address < endAddr:
        address_low = address & 0xff
        address_high = (address >> 8) & 0x07
        address_high += 0x88
        data_low = hexFile[index]
        index += 1
        data_high = hexFile[index]
        index += 1
        uart_set_program_memory_address(address_low, address_high)
        value = uart_read_program_memory_data()
        if (data_high != value[1]) or (data_low != value[0]):
            #print(f"ERROR @address 0x{address_last:04x}: expected: 0x{data_high:02x}{data_low:02x}, read-out: 0x{value[0]:02x}{value[1]:02x})")
            return
        address_last = address
        address += 1
    print("Verification successful: contents of program memory and hex-file are equal!")
    uart_start_program()

uart_load_exec_file()

## read in data from UART interface and print data

selection = input("Press RETURN to start gateway ...")
ser.write(b"\x55\x80")
reply = ser.read(9)
print(f"TMC8100-GW firmware version: {reply.decode("ascii")}")
while True:
    reply = ser.read(4)
    print(f"CDF0 Command received EA[0:2]:0x{reply[0]:02x} CC[0:4]:0x{reply[1]:02x} CRC_RX[0:2]:0x{reply[2]:02x} CRC_CALC[0:2]:0x{reply[3]:02x}")
    reply = ser.read(6)
    print(f"     BiSS reply MT[8:15]:0x{reply[0]:02x} MT[0:7]:0x{reply[1]:02x} ST[8:11]:0x{reply[2]:02x} ST[0:7]:0x{reply[3]:02x} Flags:0x{reply[4]:02x} CRC[0:5]:0x{reply[5]:02x}")

##
## read / write EEPROM
##

def uart_init_i2c():
    uart_enable_i2c(0xbb, 0x00)
    
def uart_eeprom_wr():
    data_low = int(ent_uart_eeprom_data.get(),0) & 0xff
    data_high = (int(ent_uart_eeprom_data.get(),0) >> 8) & 0xff
    addr_low = int(ent_uart_eeprom_addr.get(),0) & 0xff
    addr_high = (int(ent_uart_eeprom_addr.get(),0) >> 8) & 0x07
    addr_high += 0x20
    # eeprom write access
    print(f"EEPROM Write - Address: 0x{addr_high:02x}{addr_low:02x} Data: 0x{data_high:02x}{data_low:02x}")
    uart_write_eeprom(addr_low, addr_high, data_low, data_high)

def uart_eeprom_rd():
    addr_low = int(ent_uart_eeprom_addr.get(),0) & 0xff
    addr_high = (int(ent_uart_eeprom_addr.get(),0) >> 8) & 0x07
    addr_high += 0xA0
    print(f"Address high byte: {addr_high:02x} Address low byte: {addr_low:02x}")
    # eeprom read access
    # value = SpiCommand([address_high, address_low, 0x00, 0x00])
    reply = uart_read_eeprom(addr_low, addr_high)
    print(f"EEPROM Read - Address: 0x{addr_high:02x}{addr_low:02x} Data: 0x{reply[1]:02x}{reply[0]:02x}")
    uart_eeprom_data_text.set(f"0x{reply[1]:02x}{reply[0]:02x}")



close_port()

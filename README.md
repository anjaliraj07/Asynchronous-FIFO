# Asynchronous FIFO (Verilog) with SystemVerilog Verification

## Overview

Designed and verified an Asynchronous FIFO for reliable data transfer between independent write and read clock domains. The design uses Gray-coded pointers and synchronizers to mitigate metastability issues in CDC applications.

## Features

* Verilog RTL implementation
* Independent read/write clocks
* Full, Empty, and Almost-Full flags
* Gray-coded pointers with two-flop synchronization
* Parameterized FIFO depth and data width
* Self-checking SystemVerilog testbench
* Random multi-clock traffic generation
* Functional coverage and corner-case testing

## Corner Cases Verified

* Full and Empty conditions
* Pointer wraparound
* Simultaneous read/write operations
* Overflow and underflow prevention
* Different clock frequency ratios
* Metastability stress scenarios

## Tools

* Verilog, SystemVerilog


## Learning Outcomes

* Clock Domain Crossing (CDC)
* Gray-code synchronization
* Metastability mitigation
* Self-checking verification

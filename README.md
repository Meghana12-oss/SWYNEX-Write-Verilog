# SWYNEX-Write-Verilog

# Digital Traffic Light Controller Using Verilog

## 1. Project Overview

This project implements a digital traffic light controller
using Verilog HDL. The controller operates using a
Finite State Machine (FSM) and simulates the sequence
of Red, Green and Yellow traffic signals.

## 2. Tools Used

- Verilog HDL
- Icarus Verilog Simulator
- EDA Playground
- EPWave

## 3. Working Principle

The traffic light controller consists of three states:

1. RED - Stops the vehicles.
2. GREEN - Allows vehicles to move.
3. YELLOW - Indicates caution.

The controller changes its state based on the
positive edge of the clock signal.

## 4. Assumptions and Design Decisions

- The controller uses a single clock input.
- Reset initializes the controller to RED.
- Only one traffic light is active at a time.
- The state sequence is RED, GREEN, YELLOW and RED.
- Each state lasts for one clock cycle.
- The design uses a three-state FSM.

## 5. Simulation and Validation

The design was simulated using Icarus Verilog.

A separate testbench was created to generate the
clock and reset signals and verify the state transitions.

The output signals were observed using EPWave.

Validation checks:
- Reset activates RED.
- The controller follows the expected sequence.
- Only one output is HIGH at a time.
- The controller returns to RED after YELLOW.

## 6. Limitations

- This is a simplified traffic light controller.
- Each state lasts for one clock cycle.
- No vehicle sensors or pedestrian signals are included.
- It is intended for simulation and educational purposes.

## 7. Conclusion

The digital traffic light controller was designed
using Verilog HDL and tested through simulation.

The expected traffic light sequence was verified
using the testbench and waveform.

# 16-bit Adder

A 16-bit adder built from full adders in Verilog and verified with testbenches.

## Files
- `full_adder.v`: 1-bit full adder
- `adder16.v`: 16-bit adder
- `adder16_tb.v`: testbench
- `adder16_demo_tb.v`: demo testbench that generates the waveform
- `adder16_rtl.dot`: RTL schematic
- `adder_demo.vcd`: simulation waveform (open in GTKWave)

## How to run

    iverilog -o adder_sim full_adder.v adder16.v adder16_tb.v
    vvp adder_sim

## Simulation waveform

![Adder waveform](images/adder_waveform.png)

## Layout

![Adder layout](images/adder_layout.png)

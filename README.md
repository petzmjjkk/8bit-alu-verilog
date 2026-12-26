# 8-bit ALU in Verilog

An 8-bit Arithmetic Logic Unit (ALU) implemented in Verilog, verified with a self-checking testbench using Icarus Verilog and GTKWave.

## Features
- 8-bit inputs `a`, `b`, 3-bit opcode `op`
- Operations: ADD (`000`), SUB (`001`), AND (`010`), OR (`011`), XOR (`100`)
- Outputs: 8-bit result `y`, zero flag `zero`, carry `carry`
- Self-checking testbench reports `[PASS]/[FAIL]`

## Files
- `alu.v`: RTL design
- `tb_alu.v`: Self-checking testbench
- `wave.png`: GTKWave waveform
- `sim_log.png`: Simulation log

## Simulation
```bash
iverilog -o alu_sim alu.v tb_alu.v
vvp alu_sim
gtkwave alu.vcd
```

## Waveform
![Waveform](wave.png)

## Simulation Log
![Simulation Log](sim_log.png)

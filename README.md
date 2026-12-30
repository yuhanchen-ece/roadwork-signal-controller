# Roadwork Signal Controller

## About this project

During a trip to Alaska in the summer of 2026, I saw a section of road where one lane was closed for construction. Cars going in opposite directions had to take turns using the same lane.

This gave me the idea for this project. I wanted to see how a few traffic rules could be turned into a working controller using the FSMs and counters I practiced on [HDLBits](https://github.com/yuhanchen-ece/hdlbits-verilog-practice).

## How it works

I called the two sides of the road A and B. When one side shows GO, the other side shows STOP.

I couldn't just switch from A GO to B GO because the last car from A might still be in the lane. I added a period where both sides show STOP before switching directions.

I used two separate all-stop states so the controller would know which side should go next.

## Simulation

I used the following values for the simulation:

- A GO: 5 clock cycles
- B GO: 7 clock cycles
- Both STOP: 2 clock cycles

I wrote a testbench to check the outputs after each rising clock edge for three rounds.

In the first round, `a_go` went high at 35 ns and low at 85 ns. `b_go` went high at 105 ns. With a 10 ns clock period, both sides showed STOP for two full clock cycles.

[![Roadwork signal controller waveform](docs/roadwork_waveform.png)](docs/roadwork_waveform.png)

## Tools

- Verilog
- VS Code
- Icarus Verilog
- GTKWave

## Project Files

- [Controller](rtl/roadwork_controller.v)
- [Testbench](tb/roadwork_controller_tb.v)
- [Project requirements](docs/project_requirements.md)
- [Design notes](docs/design_notes.md)

#!/bin/sh
set -e
mkdir -p results
iverilog -g2012 -o results/sim.vvp src/controller.v tb/tb_controller.v
vvp results/sim.vvp | tee results/simulation.log

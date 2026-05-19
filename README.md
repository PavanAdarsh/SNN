# Configurable FPGA-Based Spiking Neural Network (SNN)

A modular multi-layer Spiking Neural Network (SNN) implemented in SystemVerilog using Leaky Integrate-and-Fire (LIF) neuron models. The design is intended for FPGA implementation and verification using Xilinx Vivado.

---

## Overview

This project implements a synchronous feedforward SNN architecture consisting of:

- LIF neuron modules
- Layer modules containing parallel neurons
- A configurable multi-layer network module
- SystemVerilog testbenches for functional verification

The network processes binary spike inputs and propagates spikes across layers over successive clock cycles.

---

## Architecture

Current network structure:

```text
Input Layer (4 spikes)
        ↓
Hidden Layer 1 (8 neurons)
        ↓
Hidden Layer 2 (4 neurons)
        ↓
Output Layer (2 neurons)

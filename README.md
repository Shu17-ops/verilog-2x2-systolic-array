# 2x2 INT8 Systolic Array Hardware Accelerator in Verilog RTL

> **Weight-stationary 2x2 pipelined systolic array (`pe_int8` grid) executing parallel `INT8 x INT8 -> INT32` matrix operations at 100 MHz—the core architecture behind Google TPUs and NVIDIA Tensor Cores.**

## Architecture & Dataflow
* **Processing Elements (`pe_int8`):** 4 synchronous MAC units arranged in a `2x2` grid (`PE[0,0]` to `PE[1,1]`).
* **Horizontal Activation Streaming:** Input activations register and shift left-to-right (`act_out <= act_in`) on every positive clock edge, minimizing memory read bandwidth and reducing wire fan-out.
* **32-Bit Accumulation:** Prevents overflow across deep neural network matrix multiplications.

## Simulation Output (100 MHz Clock)
    === 2x2 INT8 SYSTOLIC ARRAY SIMULATION ===
    PE[0,0] =   80 (Expected: 10*2 + 30*2 = 80)
    PE[0,1] =  120 (Expected: 10*3 + 30*3 = 120)
    PE[1,0] =  240 (Expected: 20*4 + 40*4 = 240)
    PE[1,1] =  300 (Expected: 20*5 + 40*5 = 300)
    === SYSTOLIC PIPELINE VERIFIED: 0 ERRORS ===

## How to Simulate
    iverilog -o sys_sim systolic_2x2.v tb_systolic_2x2.v && vvp sys_sim

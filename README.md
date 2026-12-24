# Programmable Counter & Timer (Verilog)

A parameterized synchronous programmable counter and timer implemented in Verilog HDL and verified using AMD Vivado (XSim). Supports configurable bit width, synchronous reset priority, count enable/hold, parallel load, and a single-cycle `done` pulse on rollover.

## Features

- **Parameterized width:** Configurable via `WIDTH` parameter (default `8`, tested with `WIDTH = 4`).
- **Control priority:** `reset` > `load` > `enable`.
- **Synchronous active-high reset:** Resets `q` and `done` to `0` on the rising clock edge, overriding both `load` and `enable`.
- **Enable control:** Freezes the counter value when `enable` is low.
- **Parallel load:** Loads `load_val` into `q` synchronously when `load` is high.
- **Programmable terminal count:** Counts up to `max_count`, rolls over to `0`, and asserts `done` for one clock cycle.

## Port Description

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock (rising-edge triggered) |
| `reset` | Input | 1 | Synchronous active-high reset (highest priority) |
| `enable` | Input | 1 | Count enable (holds current value when `0`) |
| `load` | Input | 1 | Synchronous parallel load enable |
| `load_val` | Input | `WIDTH` | Value loaded into `q` when `load` is high |
| `max_count` | Input | `WIDTH` | Programmable upper count limit before rollover |
| `q` | Output (`reg`) | `WIDTH` | Current counter value |
| `done` | Output (`reg`) | 1 | High for 1 clock cycle upon rollover (`q >= max_count`) |

## Repository Structure

```text
.
├── programmable_counter.v   # Parameterized counter/timer RTL
├── tb_counter.v             # Self-contained simulation testbench
├── waveform.png             # Vivado XSim behavioral simulation waveform
└── README.md                # Project documentation
```

## Simulation & Verification

Simulated in **AMD Vivado (XSim)** with `WIDTH = 4`, `max_count = 5`, and a 100 MHz clock (`10 ns` period).

### Verified Test Cases
1. **Reset Priority (`0–20 ns`):** Both `reset` and `enable` held high; `q` remains `0`.
2. **Count & Rollover (`25–85 ns`):** Counts `1 → 2 → 3 → 4 → 5`, wraps to `0`, and pulses `done` for 1 cycle.
3. **Enable Hold (`100–130 ns`):** With `enable = 0`, `q` holds `2` across multiple clock edges.
4. **Parallel Load (`130–140 ns`):** Asserting `load = 1` with `load_val = 3` loads `3` on the rising clock edge.
5. **Mid-Run Reset (`220–235 ns`):** Asserting `reset = 1` at `q = 5` resets `q` to `0` without pulsing `done`.

### Waveform

![Simulation Waveform](waveform.png)

## How to Run (Vivado)

1. Create a new RTL project in AMD Vivado.
2. Add `programmable_counter.v` as a Design Source and `tb_counter.v` as a Simulation Source.
3. Run **Flow Navigator → Simulation → Run Behavioral Simulation**.

## Author

**Divyam**

# ECSE 325 Lab 2 — Sine/Cosine Oscillator (Group 58)

Digital sine and cosine wave oscillator implemented in VHDL for the Cyclone V FPGA, targeting the DE1-SoC development board.

## Overview

This project implements a discrete-time sine/cosine oscillator using coupled difference equations:

```
C[n+1] = C[n] - f * S[n]
S[n+1] = S[n] + f * C[n+1]
```

All values use **Q0.24 fixed-point** format (24-bit signed, range ≈ −1.0 to +1.0).

**Ports:**

| Signal  | Direction | Width   | Description                          |
|---------|-----------|---------|--------------------------------------|
| `CLK`   | in        | 1-bit   | Clock (100 MHz)                      |
| `RESET` | in        | 1-bit   | Asynchronous active-high reset       |
| `f`     | in        | 24-bit  | Frequency parameter (Q0.24 format)   |
| `cosine`| out       | 24-bit  | Cosine output (Q0.24 format)         |
| `sine`  | out       | 24-bit  | Sine output (Q0.24 format)           |

On reset: `cosine` initialises to `0x7FFFFF` (≈ 1.0), `sine` initialises to `0x000000` (0.0).

**Target device:** Cyclone V `5CSEMA5F31C6` (DE1-SoC)

---

## Repository Structure

```
ECSE325_Lab2/
├── g58_sine_oscillator.vhd       # Main RTL design
├── sine_oscillator_tb.vhd        # Testbench
├── g58_sine_oscillator.qpf       # Quartus project file
├── g58_sine_oscillator.qsf       # Quartus settings (device, files, EDA tool)
├── output_files/                 # Synthesis/P&R reports and .sof bitstream
├── simulation/
│   ├── modelsim/                 # ModelSim simulation scripts and work libraries
│   └── questa/                   # QuestaSim gate-level models
└── db/ incremental_db/           # Quartus internal databases (auto-generated)
```

---

## Prerequisites

- **Intel Quartus Prime** (Standard or Lite) — version 25.1 used during development
- **ModelSim-Intel FPGA Edition** (bundled with Quartus) **or** QuestaSim
- A clone/copy of this repository

> Quartus Lite is free and supports the Cyclone V device used here. Download from the [Intel FPGA Software Download Centre](https://www.intel.com/content/www/us/en/collections/products/fpga/software/downloads.html).

---

## Quartus Setup

### Open the existing project

1. Launch **Quartus Prime**.
2. Go to **File → Open Project** and select `g58_sine_oscillator.qpf`.
3. The project opens with the Cyclone V device and both source files already configured.

### Compile (synthesise + place-and-route)

1. Go to **Processing → Start Compilation** (or press **Ctrl+L**).
2. After compilation completes, check the **Messages** panel for errors/warnings.
3. Reports are written to `output_files/`. The programming bitstream is `output_files/g58_sine_oscillator.sof`.

### Program the DE1-SoC (optional)

1. Connect the board via USB-Blaster and power it on.
2. Go to **Tools → Programmer**.
3. Click **Auto Detect** or **Add File** and select `output_files/g58_sine_oscillator.sof`.
4. Click **Start**.

---

## Simulation Setup (ModelSim)

Quartus can launch ModelSim automatically via NativeLink, or you can run it manually.

### Method 1 — NativeLink (automatic from Quartus)

1. Open the project in Quartus (see above).
2. Go to **Assignments → Settings → EDA Tool Settings → Simulation** and confirm:
   - **Tool name:** ModelSim-Altera
   - **Format:** VHDL
   - **Test bench:** `testbench` (file: `sine_oscillator_tb.vhd`)
3. Run **Processing → Start → Start Analysis & Elaboration** (needed before simulation).
4. Go to **Tools → Run Simulation Tool → RTL Simulation**.
   Quartus will launch ModelSim and execute the `.do` script in `simulation/modelsim/`.

### Method 2 — Run ModelSim manually

1. Open **ModelSim-Intel FPGA** (standalone).
2. Change the working directory to `simulation/modelsim/`:
   ```
   File → Change Directory → <path to repo>/simulation/modelsim
   ```
3. In the **Transcript** window, source the generated run script:
   ```tcl
   do g58_sine_oscillator_run_msim_rtl_vhdl.do
   ```
4. The simulation will compile sources, load the testbench, and run. Waveforms open automatically.

### Viewing waveforms

- After simulation, add signals via **View → Wave** or right-click signals in the **Objects** panel and choose **Add to Wave**.
- Key signals to observe: `CLK`, `RESET`, `f`, `cosine`, `sine`, `Nclocks`.
- Use **View → Zoom → Fit** to see the full simulation time.

### Expected testbench results

The testbench (`sine_oscillator_tb.vhd`) uses `f = 7` (Q0.24) and a 10 ns clock. At clock cycle 10 it asserts:

| Signal   | Expected value (decimal) | Expected value (hex) |
|----------|--------------------------|----------------------|
| `cosine` | `8388607`                | `0x7FFFFF`           |
| `sine`   | `30`                     | `0x00001E`           |

Any assertion failures are printed to the transcript as `SEVERITY ERROR`.

---

## Simulation Setup (QuestaSim)

If your Quartus installation includes **QuestaSim** instead of ModelSim:

1. Go to **Assignments → Settings → EDA Tool Settings → Simulation** and set the tool to **QuestaSim**.
2. Rerun **Analysis & Elaboration** so Quartus regenerates the simulation scripts.
3. Launch via **Tools → Run Simulation Tool → RTL Simulation** as above.

Gate-level simulation models (`.vho` / `.vht`) are pre-generated in `simulation/questa/` if you need to run a post-synthesis gate-level simulation.

---

## Notes

- The `.vhd.bak` files are Quartus editor backups and can be ignored.
- The `db/` and `incremental_db/` directories are auto-generated by Quartus and do not need to be committed.
- Fixed-point frequency parameter: to generate a tone at normalised frequency `ω` (radians/sample), set `f = round(ω × 2^24)`. For example, `f = 7` corresponds to `ω ≈ 4.2 × 10⁻⁷` rad/sample.

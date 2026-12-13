# 137.5 MHz V-Dipole Antenna — Meteor-M2 VHF Satellite Reception

Design, analytical modeling, and 3D electromagnetic simulation of a **137.5 MHz V-dipole antenna** tuned for **Meteor-M2** polar-orbiting weather satellite LRPT reception.

## Overview

To capture right-hand/linearly polarized VHF downlinks around $137.5\text{ MHz}$ ($\lambda \approx 2.18\text{ m}$), this project sizes and validates a $120^\circ$ V-dipole antenna across analytical **MATLAB**, **NEC-2** wire-moment modeling, and **CST Studio Suite** 3D time-domain simulation.

## Key Features

- **Physical $\lambda/2$ Sizing**:
  - Center frequency $f_0 = 137.5\text{ MHz}$ with arm length $L = 534\text{ mm}$ ($0.535\text{ m}$ analytical), wire radius $R = 2\text{ mm}$ ($4\text{–}5\text{ mm}$ aluminum rod), and $10\text{ mm}$ feedpoint gap.
  - $120^\circ$ V-opening angle (`Angle_V = 120`, $60^\circ$ half-angle) matching feedpoint impedance near **$50\ \Omega$** with broad overhead sky coverage.
- **Analytical MATLAB Model (`matlab/antennes.m`)**:
  - Plots the theoretical $\lambda/2$ E-field polar radiation pattern $E(\theta) = \left|\frac{\cos(\frac{\pi}{2}\cos\theta)}{\sin\theta}\right|$ and sweeps input impedance / VSWR across $130\text{–}145\text{ MHz}$ ($0.5\text{ MHz}$ step).
- **NEC-2 Wire Simulation (`nec/Antennes.nec`)**:
  - Two-wire segmented geometry (`GW`, 15 segments per element), center voltage excitation (`EX`), and frequency card (`FR`) at $137.5\text{ MHz}$ for 4nec2 / NEC-2.
- **3D EM Simulation (`cst/antennes.cst`)**:
  - Parametric CST Studio Suite 2025 model (`L_brin`, `R_fil`, `Angle_V`, `Gap`) configured for the hexahedral *HF Time Domain* solver (meshes and caches excluded via `.gitignore`).

## Structure

```text
meteor-m2-vhf-antenna/
├── matlab/
│   ├── antennes.m          # Analytical radiation pattern & 130–145 MHz impedance sweep
│   └── clear.m             # MATLAB workspace cleanup script
├── nec/
│   └── Antennes.nec        # NEC-2 / 4nec2 wire geometry and 137.5 MHz excitation deck
├── cst/
│   ├── antennes.cst        # CST Studio Suite 2025 project file
│   └── antennes/Model/     # Parametric 3D model definition (caches/results excluded)
├── LICENSE
└── .gitignore
```

## Build & Run

- **MATLAB / Octave**: run `matlab/antennes.m` (analytical polar plot runs standalone; `impedance()` requires MATLAB Antenna Toolbox).
- **4nec2 / NEC-2**: open `nec/Antennes.nec` to compute 3D radiation pattern, gain, and VSWR at $137.5\text{ MHz}$.
- **CST Studio Suite**: open `cst/antennes.cst` and run the *Time Domain* solver to regenerate mesh and $S_{11}$ results.

**Author:** Tao Battarel

## License

This project is licensed under the [MIT](LICENSE) License.

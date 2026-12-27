# RK3588 + XC7K325T CoreBoard — Permanent Hardware & PCB Quality Rules

These rules apply to all schematic, layout, and routing work in this repository (`rk3588_xc7k325t-2ffg900i`).

## 1. Workflow & Stage Gates
- **Hardware-First Discipline**: Follow V2.0 specs under `docs/` strictly; verify all FPGA pinouts (`XC7K325T-2FFG900I` DDR3L-1600 MIG + Hard PCIe Gen2 x4 Quad 116 + 12× GTX Quad 115/117/118) in Vivado (`fpga/`) with **0 Error / 0 Critical Warning** before locking schematics and PCB layout.
- **Schematic Protection**: Once schematic sheets under `hardware/` are finalized and manually refined, NEVER overwrite them with blind generator scripts.
- **Bare-Routing Review Mode**: Do NOT add copper pours or export Gerber/BOM/production files until the user explicitly approves bare-routing quality and requests pours/tape-out.
- **Mandatory Post-Edit Verification**: After EVERY modification to `hardware/RK3588_XC7K325T_CoreBoard.kicad_pcb`, invoke the `pcb-routing-qc` skill (`.agents/skills/pcb-routing-qc/SKILL.md`) and run `audit_pcb_qc.py --drc` to verify **0 KiCad 10 DRC violations** and **0 geometric/routing defects** before reporting or committing.
- **KiCad 10 SWIG Safety**: Never call `board.GetTracks()` again after `board.Remove()` or `board.Add()` in the same Python process; snapshot track/via lists once up front and apply removals/additions in a single final batch.

## 2. Hard PCB Routing Quality Standards (Zero-Tolerance Gates)
1. **No Duplicate, Overlapping, Redundant, or Dangling Tracks**:
   - `0` exact/near-duplicate track segments.
   - `0` same-net crossing, overlapping, or `0°` hairpin fold-back track pairs.
   - `0` redundant same-layer signal cycles/loops.
   - `0` dangling dead-end stub tracks/arcs (`残线 = 0`).
2. **Via Discipline & Cleanliness (12-Layer Pure Through-Hole ONLY — STRICTLY NO HDI)**:
   - **Hard Stackup & Process Constraint**: Strictly **12-layer pure through-hole** (`0.15/0.30 mm` JLCPCB 12L POFV VIPPO standard). **HDI (blind/buried/laser microvias) and >12 layers are STRICTLY FORBIDDEN**.
   - **Minimum Via Size**: Strictly `>= 0.15 / 0.30 mm` (`0.15 mm` drill / `0.30 mm` pad / `0.075 mm` annular ring, pure through-hole only).
   - `0` overlapping or close same-net vias (`>= 0.38 mm` center-to-center).
   - `0` close different-net drills (`>= 0.20 mm` drill-wall-to-drill-wall).
   - **No Dead or Redundant Vias**: `0` single-layer dead-end signal vias (`<= 1` connected copper layer), `0` floating `0`-layer orphan vias, and prune unnecessary double-via layer hops / same-island duplicate vias.
   - **No Via-Bridging Same-Layer Pads**: Never drop vias to bridge two pads on the same layer when a clean direct same-layer trace fits.
   - **Minimize Pad-Touching Vias (VIPPO Policy)**: Retain 12L resin-plugged VIPPO on fine-pitch BGA packages (`RK3588` FCBGA1088 0.65 mm, `LPDDR4X` 200-ball, `XC7K325T` FFG900 1.00 mm, `DDR3L` FBGA-96 0.80 mm, `eMMC` FBGA-153); avoid via-in-pad on non-BGA SMD pads (`0402/0603`, BTB `J1..J4` `QSH-090`, QFN/SOP pins) wherever routing space permits, and recognize built-in PTH thermal vias inside QFN/VTT IC exposed pads (`TPS51200`, `TPS53353`, `MP2145`).
3. **100% Pad-Center Termination**:
   - Every track connecting to a pad MUST terminate at the exact pad center (`<= 0.015 mm`), NEVER merely grazing the pad edge.
4. **Track Width Consistency**:
   - Every signal, LPDDR4X, DDR3L, PCIe, GTX, and standard power net MUST use **one single uniform track width** across the entire net.
   - Only wide-span high-current trunk nets (`GND`, `VIN_12V`, `12V_MAIN`, `SYS_5V`, `FPGA_VCCINT`) may use tiered widths across **completely separate copper islands**.
   - **Zero Width Jumps**: `0` mid-run shared-vertex width changes, `0` near-endpoint (`<= 0.25 mm`) width mismatches, and `0` same-pad same-layer width mismatches.
5. **Strict Routing Angle & Topology Discipline**:
   - **Pure Octilinear Only (`0° / 45° / 90° / 135°`, 横平竖直 + 45°)**: `100%` of all track segments across all layers MUST be `0°`, `45°`, `90°`, or `135°` (`±1.5°`). Arbitrary off-angle lines AND `120°` (`30°/60°`) Y-tees are **strictly forbidden** (`0` allowed).
   - **No Bare Right-Angle (`90°`), Fake-`90°` Micro-Chamfers, or Acute (`< 90°`) Bends**: `0` free-space `90°` L-corners and `0` free-space acute bends (`< 88.5°`). Grow `H-45°-V` corners proportionally (`0.40–1.20 mm` visible `45°` bevels) and collapse short micro-staircases (`H-45-V-45-H`) into a single natural `45°` transition.
   - **Minimize 3-Way Junctions — Solid `45°` Triangular Gusset for Unavoidable T / 45°-Y Splits**: When a 3-way junction is unavoidable, route strictly orthogonal (`0°/90°` T-junction) or `45°` Y-fork and reinforce every inner `90°` corner with a **compact solid triangular gusset** (`d ≈ 1.45 × w <= 1.70 × w` at uniform track width `w`).
   - **Minimize Bends & Eliminate Short-Range Zigzags**: `0` redundant `180°` collinear splits.
6. **High-Speed Differential-Pair & Length-Matching Discipline**:
   - Route differential pairs tightly coupled with matching layer/via counts wherever possible; keep `12× 12.5Gbps GTX` (Quad 115/117/118) on `L10` (backdrill-free) and `PCIe Gen2 x4` (Quad 116 ↔ RK3588) on `L3`.
   - **Smooth Arcs Allowed for Serpentine Length Matching**: Serpentine meanders on high-speed nets may use smooth tangent-continuous native KiCad circular arcs (`PCB_ARC`) or `135°`-mitered octilinear meanders (`0` bare `90°` or acute corners).
   - Target intra-pair skew tolerances: GTX 12.5 Gbps / PCIe / HDMI / eDP / USB3 / LPDDR4X / DDR3L `<= 5 mil` (`0.127 mm`).
7. **3D Mechanical & DRC Compliance**:
   - `100%` of physical components must have valid `.step` 3D models (`0` missing/broken paths; only mounting holes & flat test pads exempt).
   - Respect bottom-side component height clearance (`<= 1.5 mm`) around BTB connectors (`J1..J4`).
   - KiCad 10 DRC (`kicad-cli pcb drc --severity-error`) MUST report **`0` violations**.

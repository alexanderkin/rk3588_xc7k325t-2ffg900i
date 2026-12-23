# RK3588 + XC7K325T-2FFG900I 异构全能核心板（KiCad 硬件工程）

基于 **Rockchip `RK3588`**（Pin 兼容工业级 `RK3588J`）+ **AMD/Xilinx `XC7K325T-2FFG900I`** 设计的 12 层超紧凑高速异构核心板（SoM，约 `100mm × 85mm`）。底板仅需提供单路 **`12V`** 主电源与 RTC 电池，核心板内部闭环完成全套二次电源、严格 5 级正/逆序上下电与开关机管控，并通过 **4 × 180-pin Samtec `QSH-090`（720 Pin + 12 段中心接地刀片）** 将 CPU 与 FPGA 核心外设及高速通道全量引出。

## 核心硬件规格（V2.0 通用化定稿版）
- **双主芯片**：`RK3588`（4×A76 + 4×A55 + 6 TOPS NPU，FCBGA1088）+ `XC7K325T-2FFG900I`（326K LC + 840 DSP + 16 路 12.5 Gbps GTX，FFG900 -2 工业级）
- **内存与存储**：
  - CPU 侧：**8 GB 64-bit LPDDR4X**（2×`MT53E1G32D2FW`，兼容升级 16 GB）+ **32 GB eMMC 5.1**（`MTFC32GAZAQHD`）
  - FPGA 侧：**4 GB 64-bit DDR3L-1600**（4×`MT41K512M16VRP`，占 HP Bank 32/33/34，独立 `2.0V VCCAUX_IO` + `240Ω` DCI）+ **32 MB 1.8V QSPI Flash**（`W25Q256JWEIQ` / `MT25QU256ABA`，MultiBoot 双镜像）
- **片间互联（统一 1.8V）**：`RK3588 PCIE30X4` ↔ `XC7K325T Hard PCIe (Quad 116)` Gen2 x4 高速 DMA + 运行时 `SPI1_M2`/`I2C3_M0`/8×GPIO/PPS + `FSPI_M2` ↔ `2×TMUX1574` ↔ FPGA QSPI Flash 在线高速烧写与 `PROG_B/INIT_B/DONE/PERST#` 联动
- **双千兆 PHY 与双侧独立调试口**：
  - 双 `RTL8211FDI-CG`（分别接 RK3588 `GMAC0` 与 FPGA Bank 14 1.8V RGMII，MDI 出 BTB）
  - CPU 侧：`FUSB302BMPX`（Type-C #1 USB3.0 Device/刷机）+ `CH343P`（Type-C #2 1.5Mbps 调试串口，`VIO=VCC_3V3_S3` 内置防倒灌）
  - FPGA 侧：`FT2232HQ` + `93LC56BT` + `SN74AVC8T245`（Type-C #3 Vivado 原生 JTAG + 串口，`Ioff` 断电零倒灌）
- **通用化时钟、遥测与全套电源**：
  - `2× PI6C557-05BLE`（8 路 100MHz HCSL，SSC OFF）+ 独立 200MHz LVDS 晶振（`DIFF_SSTL135` 偏置入 Bank 33）+ `Si5340`（4 路 <100fs GTX 时钟）+ `HYM8563S`/`PCF8563T` + `INA226` + `LM75BD` + `AT24C256`
  - `STM32G030K6T6` + `TLV70433`/`ME6203A33` 常电 3.3V + `AO4407A` 高边 P-MOS 总开关 + `TPS53353` (20A) + `TPS56C215`/`MP8774H` (12A) + `RK806-1` + `3×RK860` + `7×MP2145`（全面物料归一）+ `SY8089A` (`2.0V VCCAUX_IO`) + `TPS51200` + `2×TPS7A8500` + `LP5907-1.8`
- **4 × 180-pin 高速 BTB 扩展**：全量引出 HDMI0、eDP1、TYPEC0、USB3 Host、USB2×2、PCIe 2.1 x1、5G/Wi-Fi 复用口、CAN×2、UART×3、I2C×4、SPI×2、GPIO×20、双千兆 MDI、双独立调试 USB、**12 路 12.5G GTX (Quad 115/117/118)** 与 **300 个 FPGA HR IO**（`VADJ_1` 100 IO + `VADJ_2` 100 IO + Fixed 3.3V 100 IO）
- **EDA 与 PCB**：**KiCad 10** + **12 层沉金盘中孔（VIPPO / 1 阶 HDI）**，成品厚 `2.0mm`

## 文档目录导航
- [docs/00_硬件深度评审与V2.0优化报告.md](docs/00_硬件深度评审与V2.0优化报告.md) — 10 项硬件查错修复记录与小芯片全面通用化替换清单
- [docs/01_核心板资源规格书.md](docs/01_核心板资源规格书.md) — V2.0 总体架构框图、双子系统配置、电平域锁定与资源总表
- [docs/02_核心器件BOM选型表.md](docs/02_核心器件BOM选型表.md) — V2.0 通用主流料号 BOM、替代料与精密无源器件红线
- [docs/03_电源树与开关机时序设计.md](docs/03_电源树与开关机时序设计.md) — 45W 功耗预算、`STM32G030` 闭环开关机与 5 级严格正/逆序上下电设计
- [docs/04_4x180Pin_BTB引脚规划表.md](docs/04_4x180Pin_BTB引脚规划表.md) — `J1~J4` 720-pin 逐脚定义与底板开发必读清单
- [docs/05_12层PCB叠层与Layout约束指南.md](docs/05_12层PCB叠层与Layout约束指南.md) — 12 层对称叠层、阻抗等长、布局草图、台阶散热与 11 步 Bring-Up 清单
- [docs/06_XC7K325T_FFG900全900球锁定引脚表.md](docs/06_XC7K325T_FFG900全900球锁定引脚表.md) — **Vivado 2023.1 硬校验通过（0 Error / 0 Critical Warning）**的 XC7K325T 全 900 球锁定引脚表（4GB DDR3L-1600 MIG + Hard PCIe Quad 116 + 12×GTX + Bank 14 + 300 路 BTB IO）
- [docs/07_RK3588_1088球引脚与IO域锁定表.md](docs/07_RK3588_1088球引脚与IO域锁定表.md) — **官方 Datasheet V2.2 全 1088 球零冲突校验通过**的 RK3588 引脚、9 大 IO 电源域电平与 Pinmux 锁定表（附机读真值表 `hardware/RK3588_locked_pinout.csv`）

## 目录结构
- `docs/` — 全套硬件设计规格书、评审报告与双主芯片全引脚锁定表（V2.0）
- `hardware/` — **KiCad 10.0** 完整硬件工程：
  - **17 页模块化分层原理图**（1 页顶层总图 `RK3588_XC7K325T_CoreBoard.kicad_sch` + 16 页功能子图 `01~16_*.kicad_sch`，共 657 颗器件、1,244 条连通网络；全 25 颗 IC 引脚 100% 对照官方 PDF Datasheet 逐脚硬校验、16 路反馈分压公式数学校验通过，已通过 **KiCad 10.0.8 CLI 全图 ERC `0 Error / 0 Warning`** 与全网表 `0` 单脚悬空网络审计）
  - **12 层 `100×85mm` `2.0mm` ENIG+VIPPO PCB 布局与 3D 装配**（`RK3588_XC7K325T_CoreBoard.kicad_pcb`，661 颗封装 = 657 BOM + 4×M3 安装孔，5,246/5,246 焊盘 100% 网络绑定，**100% 3D STEP 模型覆盖（0 缺失/0 断链）**，背面除 BTB 外 0 颗 >1.5mm 限高违规，已通过 **KiCad 10.0.8 CLI DRC `0 Violations`** 与 `pcb-routing-qc` 全部门禁校验；未开始布线）
  - 工程与规则（`.kicad_pro` / `.kicad_dru` / 库表）、经 1:1 校验的自研符号库（`libs/RK3588_XC7K325T_CoreBoard.kicad_sym`，111 个符号）、自定义封装库（`libs/RK3588_XC7K325T_CoreBoard.pretty/`，23 个封装）与 24 个自研 3D STEP 模型（`3dmodels/`）
- `fpga/` — Vivado 引脚合规性与 MIG/PCIe/GTX 硬校验工程（`rtl/`、`constrs/`、`scripts/`、`reports/`）
- `reference/official/` — 芯片官方 Datasheet、Package Pinout 与 User Guide（已预置 `ug476`、`TPS53355`、`TPS51200`、`W25Q256JV`、`93LC56B` 等）
- `.agents/skills/pcb-routing-qc/` — KiCad 10 PCB 走线与 DRC 自动化质检技能

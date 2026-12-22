# `reference/` 硬件参考资料与开源原理图/PCB 工程总索引

本目录归档了 **RK3588 + XC7K325T-2FFG900I 核心板（V2.0）** 所需的核心芯片官方手册、封装引脚表、官方 EVB 文档以及两颗主芯片的高质量开源原理图与 PCB 工程。

---

## 1. `official/xilinx/` — Xilinx Kintex-7 官方手册与 FFG900 封装引脚表（已齐备）
* `xc7k325tffg900pkg.txt` — **XC7K325T-FFG900 官方完整 900 球引脚定义表**（建符号库与 Vivado 约束唯一权威源）
* `ds182_Kintex_7_Data_Sheet.pdf` — Kintex-7 DC/AC 数据手册（含 DDR3L 速率与 `2.0V VCCAUX_IO` 规范）
* `ug470_7Series_Config.pdf` — 7 系列配置手册（QSPI、MultiBoot、`CFGBVS_0`、`PUDC_B`、JTAG）
* `ug471_7Series_SelectIO.pdf` — 7 系列 SelectIO 手册（HP/HR Bank、DCI `240Ω`、`DIFF_SSTL135` 偏置）
* `ug472_7Series_Clocking.pdf` — 7 系列时钟架构手册（MRCC/SRCC/MMCM/PLL）
* `ug475_7Series_Pkg_Pinout.pdf` — 7 系列封装与球栅阵列分布图（含 FFG900 物理排布）
* `ug476_7Series_Transceivers.pdf` — 7 系列 GTX 12.5Gbps 收发器手册（供电纹波、`MGTRREF 100Ω`、AC 耦合）
* `ug480_7Series_XADC.pdf` — 7 系列 XADC 模拟供电与参考接法
* `ug483_7Series_PCB.pdf` — 7 系列 PCB 设计与退耦电容矩阵规范
* `ug586_7Series_MIS.pdf` — 7 系列 DDR3/DDR3L MIG 硬件与 Fly-by Layout 规范

## 2. `official/rockchip/` — Rockchip RK3588 官方文档（已齐备）
* `RK3588_Datasheet_V2.2.pdf` — RK3588 官方数据手册 V2.2
* `RK3588_Hardware_Design_Guide_V1.0.pdf` — **RK3588 官方硬件设计指南**（LPDDR4X、PCIe、HDMI/eDP、USB/Type-C、供电与 Layout 权威指南）
* `Rockchip_DDR_PCB_Layout_Notes_CN.pdf` — Rockchip 官方 DDR PCB Layout 中文指导书
* `RK806_Datasheet_V1.2.pdf` — 官方主 PMIC `RK806-1` 数据手册 V1.2
* `Rockchip_RK806_Developer_Guide_CN.pdf` — `RK806` 官方开发与开关机时序指南
* `RK860_Datasheet_V1.3.pdf` — 官方伴随大电流 DCDC `RK860` 数据手册 V1.3

## 3. `official/ics/` — V2.0 外围通用小芯片官方数据手册（26 份，100% 齐备）
* **电源与开关机**：`STM32G030x6_x8.pdf`、`TLV704_SLVSAC2.pdf`、`AO4407A.pdf`、`TPS53353_SLUSAE8.pdf`、`TPS53355_SLUSAE9.pdf`、`TPS56C215_SLVSD17.pdf`、`MP2145GD-Z.pdf`、`DS_SY8089A.pdf`、`TPS51200_SLUS812.pdf`、`TPS7A85_SBVS253.pdf`、`LP5907_SNVS798.pdf`
* **时钟、存储、接口与遥测**：`PI6C557-05.pdf`、`Si5341-40-D-DataSheet.pdf`、`TMUX1574_SCDS412.pdf`、`SN74AVC8T245_SCES517.pdf`、`FUSB302B.pdf`、`DS_FT2232H.pdf`、`CH343DS1.PDF`、`RTL8211FDI-CG.pdf`、`RTL8211F_Series_PTP_App_Note_1.1.pdf`、`W25Q256JV_RevG.pdf`、`93LC56B_DS21794.pdf`、`AT24C256C-...-DS20006042.pdf`、`PCF8563.pdf`、`INA226_SBOS547.pdf`、`TMP75_SBOS288.pdf`

---

## 4. `evb_xilinx_kc705/` — Xilinx 官方 XC7K325T EVB（KC705）完整设计包（100% 齐备）
* `ug810_KC705_Eval_Bd.pdf` — KC705 官方评估板硬件用户手册
* `kc705_Schematic_xtp132_rev1_1_cluster.zip` — **KC705 官方原理图 PDF（XTP132 Rev 1.1）**
* `kc705_Schematic_Source_rdf0146_rev1_0.zip` & `rev1_1.zip` — **KC705 官方 OrCAD 原理图源工程（RDF0146）**
* `kc705_Allegro_Board_Source_rdf0147_rev1_0.zip` — **KC705 官方 Allegro `.brd` PCB 源工程（RDF0147）**
* `kc705_Allegro_Board_xtp133_rev1_0_cluster.zip` — **KC705 官方 Allegro 版图 PDF（XTP133）**
* `kc705_BOM_rdf0149_rev1_0.zip` — **KC705 官方 BOM（RDF0149）**
* `kc705_Gerber_Files_rdf0148_rev1_0.zip` — **KC705 官方 Gerber 生产文件（RDF0148）**
* `kc705_pinout.xdc` — KC705 官方管脚约束参考

## 5. `evb_rockchip_rk3588/` — Rockchip 官方 RK3588 EVB 参考资料
* **已下载**：
  * `rk3588-evb1-lp4-v10-linux.dts` — Rockchip 官方 `RK3588-EVB1-LP4` 设备树（核对 IO Domain、PMIC、PCIe、GMAC 引脚映射极有用）
* **官方 EVB `.DSN`/`.brd` 说明**：Rockchip 官方 `RK_EVB1_RK3588_LP4XD200P232SD10H1` 原始 OrCAD/Allegro 工程受瑞芯微 NDA 管控未在公网无门槛直链分发；**下节 `opensource_rk3588/` 已完整下载基于官方参考设计打造的实产 RK3588 核心板完整 `.DSN` + Allegro `.brd` + PADS `.pcb` + PDF 原理图，可直接 1:1 参照！**

---

## 6. `opensource_xc7k325t/` — Kintex-7 FFG900 / XC7K325T 开源原理图与 PCB 工程（已下载）
1. **`antmicro-kintex-410t-devboard/`**（**★ 强烈推荐，直接 KiCad 7 打开！**）
   * 来源：`https://github.com/antmicro/kintex-410t-devboard`
   * 亮点：`XC7K410T-FFG900` 与我们的 **`XC7K325T-2FFG900I` 100% Pin-to-Pin 封装兼容**！包含 **19 张模块化 `.kicad_sch` 原理图**（含 `ram` DDR3L、`fpga-mgt` GTX、`fpga-config`、`supervisor-mcu` 电源管理 MCU、`clocks`、`hdmi-ethernet`、`dc-dc`）+ **完整 88.6 MB `.kicad_pcb` 12 层高速走线工程**，参考价值极高！
2. **`QMTECH_XC7K325T_CoreBoard_V2_SCH.pdf`** & **`QMTECH_XC7K325T_CoreBoard_HW_Manual.pdf`**
   * 来源：`https://github.com/ChinaQMTECH/QMTECH_XC7K325T_CORE_BOARD`
   * 亮点：开源精简版 `XC7K325T` 核心板原理图与硬件手册（适合快速核对最小系统与 DDR3/配置电路）。

## 7. `opensource_rk3588/` — RK3588 开源原理图与 PCB 工程（已下载）
1. **`ArmSoM_W3_RK3588_CoreBoard/`**（**★ 强烈推荐，实产 RK3588 核心板完整源工程！**）
   * 来源：`https://github.com/as-jackson/RK3588-Development-Board`
   * 包含完整可编辑源文件：
     * `RK3588_core_board_ArmSoM_W3_1V2_20240617.DSN`（**OrCAD 原理图源文件**）
     * `RK3588_core_board_ArmSoM_W3_1V2_20240617.brd`（**Cadence Allegro PCB 源文件**）
     * `RK3588_core_board_ArmSoM_W3_1V2_20240617.pcb`（**PADS PCB 源文件**）
     * `RK3588_core_board_ArmSoM_W3_1V2_Sch.pdf` & `SMD.pdf`（核心板原理图与贴片位号图）
     * `RK3588_sbc_ArmSoM-Sige7_1V1_Sch.pdf` & `SMD.pdf`（配套底板/SBC 原理图与位号图）
2. **`Radxa_ROCK5B_V1.423_SCH.pdf`** & **`Radxa_ROCK5B_V1.423_SMD.pdf`**
   * 来源：`https://dl.radxa.com/rock5/5b/docs/hw/`
   * 亮点：业界最成熟的开源 RK3588 满血方案（`RK3588 + RK806-1 + 3×RK860 + LPDDR4X + PCIe + HDMI + Type-C + RTL8125/PHY`），与本项目 CPU 侧架构高度吻合！
3. **`byrantech-laptop-rk3588/`**（`motherboard/`）
   * 来源：`https://github.com/byrantech/laptop`
   * 亮点：高集成度开源 RK3588 KiCad 主板参考（含双 Type-C、显示与外设 `.kicad_sch` / `.kicad_pcb`）。
4. **`mnt-reform-rk3588-som/`**
   * 来源：`https://source.mnt.re/reform/mnt-reform-rk3588-som`
   * 亮点：MNT Reform 开源 RK3588 SoM 转接板 KiCad 工程。

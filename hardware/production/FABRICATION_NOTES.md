# RK3588 + XC7K325T-2FFG900I CoreBoard V2.0 — 制板与贴片工艺说明 (Fabrication & SMT Release Notes)

## 1. PCB 制板参数（JLCPCB 12 层沉金盘中孔标准工艺 — 严禁 HDI）

| 参数项 | 规格要求 |
| :--- | :--- |
| **板卡名称** | `RK3588_XC7K325T_CoreBoard V2.0` |
| **外形尺寸** | `126.0 × 98.0 mm`（圆角边框，见 `Edge_Cuts.gm1`） |
| **层数与工艺** | **12 层纯通孔（12-Layer Pure Through-Hole，无任何盲埋孔/激光微孔/HDI）** |
| **成品板厚** | **`2.0 mm ± 10%`**（与 `.kicad_pcb` 及 `RK3588_XC7K325T_CoreBoard-job.gbrjob` 叠层完全一致，保证 12 层大尺寸 BGA 核心板机械刚度） |
| **基材** | 高速低损耗板材 **`TU-872SLK`**（`Dk = 3.85~4.00, Df = 0.01`；或等效高频高速板材 `S1000-2M` / `IT-180A`，满足 12.5 Gbps GTX 与 DDR3L-1600 / LPDDR4X） |
| **推荐层压结构** | 按 `gbrjob` 精确叠层（`L1/L2/L7/L11/L12 = 1 oz (35 µm)`、`L6_PWR1_MAIN = 1.5 oz (50 µm)`、`L3/L4/L5/L8/L9/L10 = 0.5 oz (18 µm)`，总厚 `2.0 mm`；嘉立创标准工艺可选 **12 层 2.0 mm 阻抗管控叠层** 并由板厂按目标阻抗微调线宽） |
| **过孔工艺（必选）** | **树脂塞孔 + 电镀盖帽（POFV / VIPPO）**，过孔全部盖油塞平 |
| **最小过孔 / 最小线宽线距** | 最小过孔 `0.15 mm 钻孔 / 0.30 mm 焊盘`（焊环 `0.075 mm`）；最小线宽 `0.080 mm`（`3.15 mil`）；最小间距 `0.075 mm`（`3.0 mil`）；`VIN_12V` / `12V_MAIN` 主 12V 网络间距 `>= 0.250 mm` |
| **表面处理** | **化学沉金 ENIG（2U"）**（满足 0.65 mm FCBGA1088 / 0.50 mm BTB / 0201 贴片平整度要求） |
| **阻焊与丝印** | 哑光绿 / 蓝 / 黑阻焊油墨（默认绿油白字）；已做阻焊层扣丝印处理 |
| **飞针电测** | 100% 飞针开短路电测（随附 IPC-D-356 网表 `gerber/RK3588_XC7K325T_CoreBoard.d356`） |

---

## 2. 12 层叠层定义（顶层至底层）

| 层序 | KiCad 层名 | Gerber 文件 | 功能定义 | 铜皮占比 |
| :---: | :--- | :--- | :--- | :---: |
| L1 | `L1_TOP` | `*-L1_TOP.gtl` | 顶层器件、RK3588 / XC7K325T BGA、全高速主晶振（含 `Y1` `24.000 MHz` `2016`）、局部电源岛与铺地 | 58.5% |
| L2 | `L2_GND1` | `*-L2_GND1.g1` | **完整参考地平面 1**（0 条非地走线穿越） | 91.2% |
| L3 | `L3_SIG1_HS_PCIE` | `*-L3_SIG1_HS_PCIE.g2` | 高速信号层 1（PCIe Gen2 x4、时钟、LPDDR4X/DDR3L，双地夹心） | 15.9% |
| L4 | `L4_GND2` | `*-L4_GND2.g3` | **完整参考地平面 2**（0 条非地走线穿越） | 91.2% |
| L5 | `L5_SIG2_DDR_DQ` | `*-L5_SIG2_DDR_DQ.g4` | 信号层 2（DDR3L / LPDDR4X 数据组与中速互联） | 8.1% |
| L6 | `L6_PWR1_MAIN` | `*-L6_PWR1_MAIN.g5` | 主电源分割层 1（`FPGA_VCCINT`, `VDD_GPU`, `VDD_CPU_BIG0`, `VDD_NPU`, `VIN_12V_SW`, `SYS_5V`, `FPGA_DDR3L`） | 75.3% |
| L7 | `L7_PWR2_SPLIT` | `*-L7_PWR2_SPLIT.g6` | 主电源分割层 2（`12V_MAIN`, `VDD_CPU_BIG1`, `VDD_CPU_LIT`, `VDD_LOG`, `MGTAVCC`, `MGTAVTT`, `FPGA_1V8`） | 72.8% |
| L8 | `L8_SIG3_DDR_AC_RGMII` | `*-L8_SIG3_DDR_AC_RGMII.g7` | 信号层 3（DDR 地址控制、RGMII、BTB 高速 I/O） | 19.5% |
| L9 | `L9_GND3` | `*-L9_GND3.g8` | **完整参考地平面 3**（0 条非地走线穿越） | 91.2% |
| L10 | `L10_SIG4_GTX_12G5` | `*-L10_SIG4_GTX_12G5.g9` | **12× 12.5 Gbps GTX 专属信号层**（Quad 115/117/118，L9/L11 双地夹心，免背钻） | 17.7% |
| L11 | `L11_GND4` | `*-L11_GND4.g10` | **完整参考地平面 4**（0 条非地走线穿越） | 91.2% |
| L12 | `L12_BOT_BTB_DECAP` | `*-L12_BOT_BTB_DECAP.gbl` | 底层 BTB（`J1..J4` `QSH-090`）、RTC（`U19` + `Y7` `32.768 kHz`）、BGA 底部去耦电容与铺地（BTB 周边限高 `<= 1.5 mm`） | 61.3% |

---

## 3. 阻抗管控要求

| 阻抗类型 | 目标阻抗 | 适用信号 | 所在层 | 参考平面 |
| :--- | :---: | :--- | :--- | :--- |
| 单端高速 | `50 Ω ± 10%` | DDR3L / LPDDR4X DQ/CA、RGMII、时钟 | L1 / L3 / L5 / L8 / L10 / L12 | 相邻 GND / PWR |
| 差分 100 Ω | `100 Ω ± 10%` | 12× GTX 12.5G、HDMI、eDP、DDR3L CK/DQS、MDI、差分时钟 | L10 / L3 / L8 | L9+L11 / L2+L4 |
| 差分 85 Ω | `85 Ω ± 10%` | PCIe Gen2 x4（RK3588 ↔ XC7K325T Quad 116） | L3 | L2 + L4 |
| 差分 90 Ω | `90 Ω ± 10%` | USB3.0 / Type-C / USB2.0 | L3 / L10 / L12 | 相邻 GND |

---

## 4. 钻孔统计表（Excellon mm）

| 孔类 | 钻径 (mm) | 数量 | 用途 |
| :--- | :---: | :---: | :--- |
| PTH 金属化过孔 | `0.150` | `5,348` | 12L POFV VIPPO 标准通孔（`0.15/0.30 mm`） |
| PTH 金属化过孔 | `0.200` | `87` | 大电流电源干线过孔（`0.20/0.38~0.40 mm`） |
| PTH 金属化过孔 | `0.250` | `2` | 12V / 核心电源干线加强孔（`0.25/0.45 mm`） |
| PTH 金属化过孔 | `0.300` | `1` | 12V 主入口加强孔（`0.30/0.50 mm`） |
| PTH 插件焊盘 | `0.500` | `32` | 器件定位/接地焊脚 |
| PTH 安装孔 | `3.200` | `4` | 四角 M3 金属化接地安装孔（`H1..H4`） |
| NPTH 非金属化孔 | `1.020` | `8` | `J1..J4` BTB 连接器防呆定位孔 |
| **合计** | — | **`5,482`** | **5,474 金属化孔 + 8 非金属化孔** |

---

## 5. 生产文件清单（本目录 `hardware/production/`）

- **直接上传打板厂（PCB 制板）**：
  - `RK3588_XC7K325T_CoreBoard_V2.0_Gerber_12L_POFV.zip` — 包含全部 19 层 Gerber + PTH/NPTH 钻孔文件 + `.gbrjob`（可直接上传嘉立创/兴森/捷配）
  - `gerber/` — 展开的 19 层 Gerber、PTH/NPTH 钻孔、钻孔图 PDF、钻孔报告与 `RK3588_XC7K325T_CoreBoard.d356` 飞针测试网表
- **直接上传贴片厂（SMT 贴片与装配）**：
  - `assembly/RK3588_XC7K325T_CoreBoard_JLCPCB_BOM.csv` — 嘉立创格式 BOM（128 项物料，642 颗贴装器件；已剔除 9 颗 DNP：`R11, R81, R82, R83, R86, R87, R88, R89, U21` 及 16 个机械孔/测试点/Mark 点）
  - `assembly/RK3588_XC7K325T_CoreBoard_JLCPCB_CPL.csv` — 嘉立创格式坐标文件（642 行，与 BOM 100% 一一对应）
  - `assembly/RK3588_XC7K325T_CoreBoard_BOM.csv` — KiCad 标准完整原理图 BOM
  - `assembly/RK3588_XC7K325T_CoreBoard_POS_{Top,Bot,All}.csv` — KiCad 标准顶层/底层/全板坐标文件（mm）
  - `assembly/RK3588_XC7K325T_CoreBoard_Assembly_{Top,Bot}.pdf` — 顶层与底层（镜像）位号装配图
  - `assembly/RK3588_XC7K325T_CoreBoard_Schematic.pdf` — 17 页完整原理图 PDF
  - `assembly/RK3588_XC7K325T_CoreBoard_Stats.json` — KiCad 10 电路板统计数据
- **结构与 3D 配合**：
  - `3d/RK3588_XC7K325T_CoreBoard_3D.stepz` — 压缩 3D STEP 整板装配模型（含全部 667 个物理器件 3D 模型）

---

## 6. 放行前质量门禁签核（全板无意义绕线精简 + 7 项回归验收 & CAM/SMT 零问题通过）

- **原理图 ERC (`--severity-all`)**：`0` 违规
- **PCB DRC (`--severity-all`)**：`0` 违规、`0` 未连接
- **自定义几何/布线 QC (`audit_pcb_qc.py --drc`)**：`ALL PCB QC GATES PASSED (0 VIOLATIONS)`（走线总段数精简至 `30,044` 段 `-852` 段，消除多余线长 `-66.8 mm` 及手改 `-12.5 mm`，移除 `3` 颗冗余过孔 `5,441 -> 5,438`，`B12_L14P_T2_SRCC` 从 `46.1 mm` 直降至 `6.4 mm`）
- **主晶振与时钟布局**：`Y1`（`24.000 MHz` RK3588 主晶振）为 `Crystal_SMD_2016-4Pin_2.0x1.6mm` 并置于正面 `L1_TOP (65.00, 35.40)`，本地 `GND` 屏蔽过孔距 `Y1.4` 仅 `0.78 mm`，正下方 `L2_GND1` 参考面覆盖率 **100.0%（25/25）**；`Y7`（`32.768 kHz`）保留在背面 `U19`（`HYM8563S` RTC）旁，本地 `GND` 过孔 `0.72 mm`，相邻地覆盖率 `96.0%`
- **网表、阻容与 FPGA 管脚一致性**：`657/657` 原理图-PCB 一致（`0` 差异）；`173/173` Vivado XDC ↔ `U5` 一致（`0` 差异）；`464/464` 贴装两脚阻容感 `0` 短路、`0` 悬空
- **高速差分端到端等长**：`85/85`（100%）通道对内长度差 `<= 0.10 mm`（`0` 超标）
- **大电流 PDN 实心平面连通**：`20/20 SOLID_OK`；`20/20` 电源 IC 接地/EPAD 热过孔全部达标；4 层完整参考地平面（`L2/L4/L9/L11`）各 `91.2%`、`0` 非地走线
- **SMT 可制造性与 CAM 审核**：`CAM/SMT PRODUCTION AUDIT: ALL CHECKS PASSED (0 ISSUES)`；`667/667` 封装 3D/阻焊/锡膏完整；`0` 丝印压焊盘；`19/19` RS-274X Gerber + `22` 成员 ZIP + `IPC-D-356` (`5,474` PTH / `5,669` SMD) + `642/642` JLCPCB BOM/CPL 1:1 校验全通过。

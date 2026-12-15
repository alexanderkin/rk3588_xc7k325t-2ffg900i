# RK3588 + XC7K325T-2FFG900I 核心板核心器件 BOM 选型表

> **关联规格书**：[01_核心板资源规格书.md](file:///C:/Users/lt/Desktop/rk3588_xc7k325t-2ffg900i/01_核心板资源规格书.md) (V1.4)  
> **选型原则**：全部核心与外围器件优先采用 **TI / ADI / MPS / Renesas / Skyworks / Micron / Realtek / Microchip / FTDI / Samtec** 等国际主流成熟量产料号；除商业级 RK3588（兼容工业级 RK3588J）外，外围关键器件统一按 **工业级（-40℃ ~ +85℃ 及以上）** 选型。

---

## 1. 主处理器、FPGA 与核心存储器件

| 位号 | 功能模块 | 数量 | 推荐主料号（原厂） | 封装与尺寸 | 关键规格参数 | Pin-to-Pin / 同级替代料 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `U1` | CPU 主控 | 1 | **Rockchip `RK3588`** | FCBGA-1088<br>23×23mm (0.65mm) | 4×A76 + 4×A55 + 6 TOPS NPU，商业级 0~80℃ | `RK3588J`（工业级 -40~85℃，Pin-to-Pin 兼容） |
| `U2~U3` | CPU 8GB LPDDR4X | 2 | **Micron `MT53E1G32D2FW-046 WT:B`** | 200-ball WFBGA<br>10×14.5mm | 单颗 4GB (32Gb, ×32)，双颗组成 64-bit 满带宽，4266Mbps，-30~85℃ | Samsung `K3LK7K70BM-BGCP`<br>*升级 16GB*：`MT53E2G32D4DE-046` ×2 |
| `U4` | CPU 32GB eMMC | 1 | **Micron `MTFC32GAZAQHD-IT`** | 153-ball FBGA<br>11.5×13mm | 32GB eMMC 5.1 HS400，工业级 -40~85℃ | Samsung `KLMAG1JETD-B041`<br>*兼容升级 64/128GB* |
| `U5` | 主 FPGA | 1 | **AMD/Xilinx `XC7K325T-2FFG900I`** | FFG-900<br>31×31mm (1.0mm) | 326K LC，840 DSP，16× 12.5Gbps GTX，500 User IO，-2 工业级 | `XC7K410T-2FFG900I`（Pin-to-Pin 升级更大逻辑） |
| `U6~U9` | FPGA 4GB DDR3L | 4 | **Micron `MT41K512M16VRP-107 IT:P`** | 96-ball FBGA<br>9×13mm | 单颗 1GB (8Gb, 512M×16)，4 颗组成 64-bit，1.35V，DDR3L-1866，工业级 | Samsung `K4B8G1646D-MYK0` |
| `U10` | FPGA QSPI Flash | 1 | **Micron `MT25QU256ABA8E12-0SIT`** | W-PDFN-8<br>6×8mm | 256Mb (32MB)，**1.8V**，166MHz Quad SPI，支持 MultiBoot 双镜像，-40~85℃ | Winbond `W25Q256JWEIQ` (1.8V) |

---

## 2. 片间开关、网络 PHY、USB 与双侧独立调试桥

| 位号 | 功能模块 | 数量 | 推荐主料号（原厂） | 封装与尺寸 | 关键规格参数 | Pin-to-Pin / 同级替代料 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `U11` | QSPI 6 通道切换开关 | 1 | **TI `TS3A27518ERTWR`** | WQFN-24<br>4×4mm | 6-ch 1:2 SPDT，1.65~3.6V，240MHz 带宽，5Ω Ron，用于 FPGA 与 RK3588 `FSPI` 切换 QSPI Flash | 2× TI `TMUX1574RSVR` |
| `U12~U13` | CPU / FPGA 双千兆 PHY | 2 | **Realtek `RTL8211FDI-CG`** | QFN-40<br>5×5mm | 10/100/1000M RGMII（支持 1.8V/3.3V），工业级 -40~85℃；仅出 MDI+LED 到 BTB | `RTL8211FI-CG`（若不需内置 LDO 模式） |
| `U14` | Type-C0 CC 控制器 | 1 | **onsemi `FUSB302BMPX`** | MLP-14<br>2.5×2.5mm | USB Type-C CC 侦测 + PD PHY，I2C 控制，对应底板 **CPU Type-C #1**（USB3.0 Device + 刷机） | TI `TUSB320LAIRWBR` |
| `U15A` | **CPU 独立调试串口桥** | 1 | **FTDI `FT230XQ-R`** | QFN-16<br>4×4mm | 单通道 USB2.0 转 UART，最高 **3Mbps**（原生稳跑 RK3588 1.5Mbps），**无需外置晶振**，与 FT2232 共用统一 FTDI 驱动；对应底板 **CPU Type-C #2**，就近出 `J1` | Silicon Labs `CP2102N-A02-GQFN20` (3×3mm, 无晶振, 3Mbps) |
| `U15B` | **FPGA 独立调试桥** | 1 | **FTDI `FT2232HQ-REEL`** | QFN-64<br>9×9mm | 双通道 USB2.0 Hi-Speed 转 MPSSE/UART（ChA: Vivado 原生 JTAG；ChB: FPGA 串口），-40~85℃；对应底板 **FPGA Type-C #3**，就近出 `J3` | `FT2232HL`（LQFP-64 10×10mm） |
| `U16` | FT2232 配置 EEPROM | 1 | **Microchip `93LC56BT-I/OT`** | SOT-23-6 | 2Kbit Microwire，存储 Vivado 官方识别的 FTDI JTAG 配置信息 | `93LC56CT-I/OT` |
| `U16A/B` | 调试通道防倒灌隔离缓冲 | 2 | **TI `SN74AXC2T45` + `SN74AXC8T245`** | VSSOP-8 / VQFN-24 | 双电源电平转换且带 **`Ioff` 断电高阻隔离**：核心板彻底关机 (0V) 而 PC 插着调试 Type-C 时，**零电流倒灌**进入 RK3588 或 XC7K325T | TI `TXU0202` / `TXU0304` |

> **驱动与布线双赢**：CPU 侧用 **`FT230XQ`**（4×4mm，免晶振）+ FPGA 侧用 **`FT2232HQ`**，PC 端只需装一套标准 FTDI 驱动即可同时识别两边；且物理上 `FT230XQ` 紧贴 RK3588 出左边 `J1`，`FT2232HQ` 紧贴 XC7K325T 出右边 `J3`，彻底消除跨板调试走线！

---

## 3. 时钟树、RTC、安全加密与遥测芯片

| 位号 | 功能模块 | 数量 | 推荐主料号（原厂） | 封装与尺寸 | 关键规格参数 | Pin-to-Pin / 同级替代料 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `U17` | PCIe 100MHz 6 路时钟 | 1 | **Renesas `9FGV0641AKILF`** | VFQFPN-40<br>5×5mm | 6 路 100MHz **LP-HCSL**，片内集成匹配电阻（省 24 颗外置电阻），独立 OE 门控，-40~85℃ | Skyworks `Si52206` |
| `U18` | 可编程超低抖动时钟 | 1 | **Skyworks `Si5341B-D-GM`** | QFN-64<br>9×9mm | 10 路 MultiSynth 任意频点输出（最高 350MHz，<100fs RMS 抖动），I2C 配置；同时供 FPGA DDR3 200M + 3 个 GTX Quad + 可选 2 路 PHY 25M | `Si5341A-D-GM`（最高 1028MHz） |
| `U19` | RTC 实时时钟 | 1 | **Epson `RX8010SJ`** | SOP-8<br>5×4.4mm | 内置 32.768kHz 晶振，I2C 接口，超低功耗，-40~85℃ | NXP `PCF8563T` + 外置 32.768kHz 晶体 |
| `U20` | 板卡信息 EEPROM | 1 | **Microchip `AT24C256C-SSHL-T`** | SOIC-8 / UDFN-8 | 256Kbit I2C EEPROM，存储 SN、硬件版本号、校准数据及双网口 MAC 地址 | ST `M24256-DFMC6TG` |
| `U21` | 安全加密芯片 | 1 | **Microchip `ATECC608B-MAHDA-T`** | UDFN-8<br>2×3mm | 硬件安全密钥存储、SHA-256 / ECDSA 认证，I2C，-40~85℃ | — |
| `U22` | 12V 功耗监测 | 1 | **TI `INA226AIDGSR`** | VSSOP-10<br>3×3mm | 36V 高边电流/电压/功率监测，16-bit ADC，I2C；配 **10mΩ 1% 1W** 采样电阻（如 Vishay `WSL2010R0100FEA`） | TI `INA230` |
| `U23` | 板级温度传感器 | 1 | **TI `TMP117AIDRVR`** | WSON-6<br>2×2mm | ±0.1℃ 超高精度，I2C，-55~150℃（紧靠双主芯片热区放置） | TI `TMP1075` |
| `Y1` | RK3588 主晶振 | 1 | **Epson `FA-20H 24.0000MF12Y-W3`** | 2520 (4-pad) | 24.000MHz，±10ppm，12pF，-40~85℃ | TXC `7M-24.000MEEQ-T` |
| `Y2` | PCIe 时钟晶振 | 1 | **Epson `FA-20H 25.0000MF12Y-W3`** | 2520 (4-pad) | 25.000MHz，±20ppm，供 `9FGV0641` | TXC `7M-25.000MEEQ-T` |
| `Y3` | Si5341 参考晶振 | 1 | **Epson `FA-238 48.0000MB-C3`** | 3225 (4-pad) | 48.000MHz，±10ppm，低 ESR（推荐 48MHz 达最优相噪） | NDK `NX3225GA-48M` |
| `Y4` | FT2232 晶振 | 1 | **Epson `FA-20H 12.0000MF12Y-W3`** | 2520 (4-pad) | 12.000MHz，±20ppm，专供 `FT2232HQ`（`FT230XQ` 无需外置晶振） | TXC `7M-12.000MEEQ-T` |
| `Y5~Y6` | 双 PHY 晶振（可选） | 2 | **Epson `FA-20H 25.0000MF12Y-W3`** | 2520 (4-pad) | 25.000MHz ±20ppm（注：也可由 `Si5341` 富余通道输出 2 路 25MHz CMOS 省去这 2 颗晶体，推荐独立晶振解耦上电初始化） | — |

---

## 4. 开关机管控、电源时序与全套电源器件

| 位号 | 电源轨 / 功能 | 数量 | 推荐主料号（原厂） | 封装与尺寸 | 关键规格参数 | Pin-to-Pin / 同级替代料 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `U24` | 长按开关机控制器 | 1 | **ADI `LTC2954IDDB-1#TRMPBF`** | DFN-8<br>3×2mm | 2.7~26.4V 直连 12V，6μA 超低静态电流；上电默认关机、独立电容设 `ONT` (1.5~2s) 与 `PDT` (8s)、`INT#` 透传 + `KILL#` 软关机 | `LTC2954ITS8-1` (TSOT-23-8) |
| `U25` | 12V 主电子总开关 | 1 | **TI `TPS259827ONRGER`** | VQFN-24<br>4×4mm | 2.7~24V，最高 15A，2.7mΩ 超低内阻 eFuse，可编程过流/软启动，关断后整板彻底归零 | TI `TPS259824LNRGER` |
| `U26` | FPGA 上下电时序器 | 1 | **TI `LM3880MF-1AA/NOPB`** | SOT-23-6 | 3 路严格正序上电 / 逆序掉电控制（配合 PG 级联覆盖 5 级完整时序），-40~125℃ | TI `LM3880MF-1AB`（不同延时间隔） |
| `U27` | FPGA `VCCINT 1.0V` (20A) | 1 | **TI `TPS546D24ARVFR`** | LQFN-40<br>5×7mm | 12V 直降 1.0V，额定 40A（设计按 20~25A 降额，温升极低），PMBus 可通过 I2C 实时读电流/电压/温度 | TI `TPS548B22RVFR` (20A)<br>MPS `MPQ8633AGL` (20A) |
| `U28` | `SYS_5V` (5.0V, 10A) | 1 | **TI `TPS548A20RVER`** | VQFN-28<br>3.5×4.5mm | 4.5~18V 转 5.0V，最高 15A（设计 10A 高余量），D-CAP3 快速瞬态响应 | MPS `MP8759GD` / `MP8774` |
| `U29` | RK3588 主 PMIC | 1 | **Rockchip `RK806-1`** | QFN-68<br>7×7mm | RK3588 官方配套 PMIC（10 路 Buck + 11 路 LDO，SPI 控制，支持 DVFS 与 `DEV_OFF`） | — |
| `U30~U32` | RK3588 大核/NPU 供电 | 3 | **Rockchip `RK860-2` (×2) + `RK860-3` (×1)** | WLCSP / QFN | RK3588 官方配套 6A I2C DCDC，分别供 `VDD_CPU_BIG0`、`VDD_CPU_BIG1`、`VDD_NPU` | — |
| `U33~U35` | `FPGA_1V8` / `DDR3L_1V35` / `SYS_3V3` | 3 | **MPS `MP2145GD-Z`** | QFN-12<br>2×3mm | 2.8~5.5V 输入，**6A** 高效同步 Buck，极小封装，自带 `PG` 引脚便于时序级联 | TI `TPS62870` / `TPS565208` |
| `U36` | DDR3L VTT/VREF 电源 | 1 | **TI `TPS51200DRCR`** | VSON-10<br>3×3mm | 专供 DDR3L `0.675V VTT` (±3A Sink/Source) 与 `VREF` 基准 | TI `TPS51206` |
| `U37~U38` | `VADJ_1` / `VADJ_2` 可调 Buck | 2 | **TI `TPS62827DMQR`** | VSON-6<br>1.5×1.5mm | 2.4~5.5V 输入，**4A** 同步 Buck，极小占位；外挂双小信号 NMOS（`2N7002DW`）切换反馈分压电阻，实现底板 2 脚硬件选 `1.8V / 2.5V / 3.3V` | MPS `MP2143DJ` (3A) |
| `U39~U40` | GTX 模拟预降压 Buck | 2 | **TI `TPS62825DMQR`** | VSON-6<br>1.5×1.5mm | 5V → `1.35V`（供 `MGTAVCC` LDO）与 `1.55V`（供 `MGTAVTT` LDO），压差仅 0.35V 大幅降低 LDO 发热 | MPS `MP2143DJ` |
| `U41~U42` | `MGTAVCC 1.0V` / `MGTAVTT 1.2V` LDO | 2 | **TI `TPS7A8500RGRR`** | VQFN-20<br>3.5×3.5mm | **4A 超低噪声 LDO（4.4μVRMS，纹波 <10mVpp）**，极低压差 240mV，专为 12.5Gbps GTX 收发器供电 | ADI `LT3045` (并联) / TI `TPS7A84A` |
| `U43` | `MGTVCCAUX 1.8V` LDO | 1 | **TI `TPS7A2018PDBVR`** | SOT-23-5 | 300mA 超低噪声 LDO（6μVRMS），专供 GTX PLL 辅助电源 | TI `LP5907MFX-1.8` |
| `U44~U46` | 电源逻辑/缓冲/双源门控 | 3 | **TI `SN74LVC1G17` / `SN74LVC1G07` / `TPS7A2033`** | SC-70 / SOT-23-5 | • `SN74LVC1G17`：300ms 关机判别施密特触发<br>• `SN74LVC1G07`：开漏缓冲（`PROG_B` / `KILL#` / `INT#`）<br>• `TPS7A2033` (×2)：分别由 CPU/FPGA 调试 Type-C `VBUS_5V` 转 3.3V 独立供 `FT230XQ` 与 `FT2232HQ`（关机不掉串口） | — |

---

## 5. 高速 BTB 连接器与核心板边缘操作/指示件

| 位号 | 功能 | 数量 | 推荐主料号（原厂） | 封装与尺寸 | 关键规格参数 | 备注 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `J1~J4` | 核心板端高速 BTB | 4 | **Samtec `QSH-090-01-L-D-A`** | 180-pin (0.5mm)<br>55.5×8.5mm | 支持 **14~28 Gbps**，内置 3 段一体化高速接地刀片（单座接地过流 >20A），带定位柱 (`-A`) | 底板配对料号：**`QTH-090-01-L-D-A`**（5mm 堆叠高；需 8mm/11mm 可选 `-02`/`-03`） |
| `SW1~SW3` | `MASKROM` / `RESET` / `PWR_KEY` | 3 | **Omron `B3U-1000P`** | SMD 3.0×2.5mm<br>高度 1.6mm | 超薄小型贴片微动按键，置于核心板边缘避开散热器 | Alps `SKRPACE010` (4.2×3.2mm) |
| `SW4` | `FPGA M[2:0]` 配置拨码 | 1 | **CTS `219-3MST`** | 3-pos 1.27mm SMD<br>4.7×4.5mm | 超薄半间距 3 位贴片拨码（默认 `001` QSPI，可拨 `101` JTAG） | C&K `TDA03H0SK1` |
| `D1~D5` | 核心板状态 LED | 5 | **Rohm `SML-P11` 系列** | 0402 SMD | `PWR_OK`(绿)、`FPGA_DONE`(蓝)、`FPGA_INIT_B`(红)、`RK_HEARTBEAT`(绿)、`PCIE_LINK`(黄) | Everlight 0402 LED |

---

## 6. 核心板元器件总面积与成本概算参考

* **核心硅片 + 6 颗 DDR + eMMC 占板净面积**：约 **26.5 cm²**（全置于顶面，共面压散热片）
* **外围芯片 + 全套电源 + 电感 + 边缘开关占板面积**：约 **28~35 cm²**
* **100mm × 85mm 单面可用面积**：**85 cm²**（双面有效面积 **~115 cm²**，扣除背面 4 颗 QSH-090 与 4 个安装孔后仍有充足布局与散热去耦空间，尺寸高度可行！）
* **关键无源器件选型约束**：
  * `VCCINT 1.0V (20A)` 主电感：推荐 **Coilcraft `XAL7030` / Vishay `IHLP2525CZ` (0.47μH~0.68μH, Isat ≥ 30A)**；
  * `SYS_5V (10A)` 主电感：推荐 **Coilcraft `XAL5030` / Vishay `IHLP2020CZ` (1.0μH~1.5μH, Isat ≥ 15A)**；
  * 高速差分交流耦合电容（PCIe / GTX / USB3）：统一选用 **0201 封装 0.1μF X5R/X7R**（尽量减小焊盘寄生电容，保持 85Ω/100Ω 阻抗连续性）。

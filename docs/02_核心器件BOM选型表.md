# RK3588 + XC7K325T-2FFG900I 核心板核心器件 BOM 选型表（V2.0 通用化版）

> **关联文档**：[00_硬件深度评审与V2.0优化报告.md](file:///C:/Users/lt/Desktop/rk3588_xc7k325t-2ffg900i/docs/00_硬件深度评审与V2.0优化报告.md) | [01_核心板资源规格书.md](file:///C:/Users/lt/Desktop/rk3588_xc7k325t-2ffg900i/docs/01_核心板资源规格书.md) (V2.0)  
> **V2.0 选型原则**：**坚决杜绝偏门、稀缺、难采购或极难手工返修的特殊小芯片！** 全部外围 IC 选用立创商城 / DigiKey / Mouser **百万级现货、业界最常见、资料最全**的主流料号，并对电源与时钟做最大程度的 **BOM 物料归一**；除商业级 RK3588（Pin 兼容 RK3588J）外，统一按工业级温宽选型。

---

## 1. 主处理器、FPGA 与核心存储器件

| 位号 | 功能模块 | 数量 | 推荐主料号（原厂） | 封装与尺寸 | 关键规格参数 | Pin-to-Pin / 常见替代料 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `U1` | CPU 主控 | 1 | **Rockchip `RK3588`** | FCBGA-1088<br>23×23mm (0.65mm) | 4×A76 + 4×A55 + 6 TOPS NPU，商业级 0~80℃ | `RK3588J`（工业级 -40~85℃，Pin-to-Pin 兼容） |
| `U2~U3` | CPU 8GB LPDDR4X | 2 | **Micron `MT53E1G32D2FW-046 WT:B`** | 200-ball WFBGA<br>10×14.5mm | 单颗 4GB (32Gb, ×32)，双颗 64-bit 满带宽，4266Mbps | Samsung `K3LK7K70BM-BGCP`<br>*升级 16GB*：`MT53E2G32D4DE-046` ×2 |
| `U4` | CPU 32GB eMMC | 1 | **Micron `MTFC32GAZAQHD-IT`** | 153-ball FBGA<br>11.5×13mm | 32GB eMMC 5.1 HS400，工业级 -40~85℃ | Samsung `KLMAG1JETD-B041`<br>*兼容升级 64/128GB* |
| `U5` | 主 FPGA | 1 | **AMD/Xilinx `XC7K325T-2FFG900I`** | FFG-900<br>31×31mm (1.0mm) | 326K LC，840 DSP，16× 12.5Gbps GTX，500 User IO，-2 工业级 | `XC7K410T-2FFG900I`（Pin-to-Pin 升级更大逻辑） |
| `U6~U9` | FPGA 4GB DDR3L-1600 | 4 | **Micron `MT41K512M16VRP-107 IT:P`** | 96-ball FBGA<br>9×13mm | 单颗 1GB (512M×16)，4 颗 64-bit，1.35V，颗粒速率 1866 降频稳跑 **1600Mbps**（配 `2.0V VCCAUX_IO`） | Samsung `K4B8G1646D-MYK0` / `MT41K512M16HA-125 IT` |
| `U10` | FPGA QSPI Flash | 1 | **Winbond `W25Q256JWEIQ`** 或 **Micron `MT25QU256ABA8E12-0SIT`** | WSON-8 (6×8mm) / SOIC-16 | 256Mb (32MB)，**1.8V**，Quad SPI，支持 MultiBoot 双镜像，-40~85℃ | `W25Q256JWEIQ` 国内现货极多且 Vivado 原生支持 |

---

## 2. 片间开关、网络 PHY、Type-C 与双侧独立调试桥（全面通用化）

| 位号 | 功能模块 | 数量 | V2.0 通用主料号（原厂） | 封装与尺寸 | 关键规格参数与替换理由 | 常见替代料 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `U11A~B` | **QSPI 6 线切换开关** | **2** | **TI `TMUX1574RSVR`** | UQFN-16<br>2.6×1.8mm | 4 通道 2:1 高速开关（2 颗提供 8 路覆盖 QSPI 6 线），1.5~5.5V，**2GHz 带宽、仅 2Ω Ron、自带断电隔离**；替代冷门 6 通道 `TS3A27518E` | TI `TS5A23157` (需 3 颗) / `TMUX1574DGSR` (VSSOP-16 更好焊) |
| `U12~U13` | CPU / FPGA 双千兆 PHY | 2 | **Realtek `RTL8211FDI-CG`** | QFN-40<br>5×5mm | 10/100/1000M RGMII（支持 1.8V/3.3V），工业级 -40~85℃；业界最通用的千兆 PHY | `RTL8211FI-CG` / 裕太微 `YT8531SH` |
| `U14` | Type-C0 CC 控制器 | 1 | **onsemi `FUSB302BMPX`** | MLP-14<br>2.5×2.5mm | RK3588 官方标配 Type-C CC + PD PHY（Linux/Android 原生驱动），对应 **CPU Type-C #1** | 慧能泰 `HUSB311`（Pin 兼容常见替代） / TI `TUSB320` |
| `U15A` | **CPU 独立调试串口桥** | 1 | **WCH `CH343P`** | QFN-16<br>3×3mm | **替代 `FT230XQ` + `SN74AXC2T45` + 1 颗 LDO！** 免晶振，稳跑 **1.5~6Mbps**，独立 **`VIO` 脚直连 1.8V 且内置防倒灌**，2 元海量现货，对应 **CPU Type-C #2** | Silicon Labs `CP2102N-A02-GQFN24`（国际最通用，带独立 VIO 脚） |
| `U15B` | **FPGA 独立调试桥** | 1 | **FTDI `FT2232HQ-REEL`** | QFN-64<br>9×9mm | Vivado 原生 JTAG + FPGA 串口行业唯一标准，不可替代，现货极多；对应 **FPGA Type-C #3** | `FT2232HL`（LQFP-64 10×10mm 更好焊） |
| `U16` | FT2232 配置 EEPROM | 1 | **Microchip `93LC56BT-I/OT`** | SOT-23-6 | 2Kbit Microwire，存储 Vivado `program_ftdi` 识别信息，满大街现货 | `93LC56CT-I/OT` / `AT93C56` |
| `U16B` | **FPGA 调试口防倒灌隔离** | 1 | **TI `SN74AVC8T245PWR`** | TSSOP-24 / VQFN-24 | **替代 `SN74AXC8T245`**：业界最通用 8 路 1.2~3.6V 双向电平转换器，带完整 **`Ioff` 断电高阻隔离**，杜绝关机 USB 倒灌 FPGA | TI `SN74AVC4T245` ×2 / `SN74AXC8T245` |

---

## 3. 解耦时钟树、RTC、遥测与安全芯片（全面通用化）

| 位号 | 功能模块 | 数量 | V2.0 通用主料号（原厂） | 封装与尺寸 | 关键规格参数与替换理由 | 常见替代料 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `U17A~B` | **PCIe 100MHz 时钟树** | **2** | **Diodes `PI6C557-05BLE`** | TSSOP-20 | **替代冷门 `9FGV0641`！** RK3588 官方 EVB 标配 4 路 100MHz HCSL，**硬件设 SSC OFF**：<br>• `#1` 供 `PCIE30_PORT0/1 + FPGA Quad 116 (L8/L7)`（严格同源常开）<br>• `#2` 供 `PCIE20_0/2` + 外部 `PCIe 2.1 x1` & `5G/Wi-Fi`（4 路同源 0-ppm） | 1× `PI6C557-05BLE` + 1× `PI6C557-03BLE` |
| `XO1` | **FPGA 200MHz 系统晶振** | **1** | **通用 200.000MHz LVDS 差分有源晶振**（如 Epson `SG-210STF` / `TXC` / 扬兴 `YSO210PR`） | 3225 / 5032 (6-pad) | **从原 `Si5341` 解耦！** 上电即起振无需 I2C 配置，经 **`DIFF_SSTL135` 隔直+偏置电路** 供 FPGA DDR3L-1600 MIG，大幅降低 Bring-Up 风险 | 任意工业级 ±25ppm 200MHz 3.3V/2.5V LVDS 差分晶振 |
| `U18` | **GTX 4 路可编程时钟** | 1 | **Skyworks `Si5340A-D-GM`** (或 **`Si5340B`**) | QFN-44<br>7×7mm | **替代巨贵冷门 10 路 `Si5341`！** 4 路 <100fs 超低抖动，专供 3 个外部 GTX Quad (`115/117/118`)，封装小一半、价格省一半、现货充足 | Skyworks `Si5338A/B` / TI `CDCE6214` / 固定 156.25MHz 差分晶振（若不需变频率） |
| `U19` | **RTC 实时时钟** | 1 | **Haoyu `HYM8563S`** 或 **NXP `PCF8563T`** | SOP-8 | **替代偏贵 `RX8010SJ`！** RK3588 SDK 官方默认标配 RTC，内核自带驱动免修改，几毛钱一颗 | `DS3231SN`（若需极高免温漂精度） |
| `U20` | 板卡信息 EEPROM | 1 | **Microchip `AT24C256C-SSHL-T`** | SOIC-8 | 256Kbit I2C EEPROM，全行业最通用，存储 SN / 版本 / 双网口 MAC | `BL24C256A` / ST `M24256` |
| `U21` | 安全加密芯片（选贴） | 1 | **Microchip `ATECC608B-MAHDA-T`** | UDFN-8 / SOIC-8 | 硬件加密/防抄板，**设计为选贴（DNP）**，按项目需要贴片 | — |
| `U22` | 12V 功耗与过流监测 | 1 | **TI `INA226AIDGSR`** | VSSOP-10<br>3×3mm | 36V 高边电流/功率监测（满大街现货）；配 **10mΩ 1% 1W** 采样电阻 (`2512/2010`)；`ALERT#` 接 `STM32G030` 做快断过流保护 | TI `INA219` / `INA228` |
| `U23` | **板级温度传感器** | 1 | **TI `LM75BD` / `TMP75AIDR`** | SOIC-8 / MSOP-8 | **替代高价医用级 `TMP117`！** ±1℃ I2C 测温，Linux 原生 `lm75` 驱动，几毛钱海量现货 | NXP `LM75B` / `NCT75` |
| `Y1~Y7` | 通用无源晶振 | 8 | `Y1`: 24MHz (RK3588)<br>`Y2A/B`: 25MHz ×2 (PI6C557)<br>`Y3`: 48MHz (Si5340)<br>`Y4`: 12MHz (FT2232HQ)<br>`Y5~Y6`: 25MHz ×2 (双 PHY)<br>`Y7`: 32.768kHz (HYM8563) | 2520 / 3225 / 3215 | 全部选用 Epson / TXC / 扬兴常规工业级 ±10~20ppm 现货晶振（`CH343P` 免晶振） | 常规通用料 |

---

## 4. 开关机管控、电源管理 MCU 与高度归一的全套电源器件

| 位号 | 电源轨 / 功能 | 数量 | V2.0 通用主料号（原厂） | 封装与尺寸 | 关键规格参数与替换理由 | 常见替代料 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `U24` | **整板电源管理与时序 MCU** | **1** | **ST `STM32G030K6T6`** (或 **`K6U6`**) | LQFP-32 (7×7mm) / UFQFPN-32 (5×5mm) | **1 颗 3 元超通用 MCU 替代 `LTC2954-1` + `LM3880` + `74LVC1G17` + `74LVC1G07`！** 28 GPIO，Stop 待机仅 ~5µA，精准管控长按开关机、RK806 600ms 脉冲启动、300ms 关机判别、FPGA 5 级严格正/逆序上下电与过流保护 | `STM32G030F6P6` / 兆易 `GD32E230K6` / 普冉 `PY32F030` |
| `U24A` | **12V 常电微功耗 LDO (3.3V)** | **1** | **TI `TLV70433DBVR`** | SOT-23-5 | **2.5~24V 宽压直连 12V**，静态电流仅 **3.2µA**，150mA，专供 `STM32G030`，使整板关机待机 <20µA | 微盟 `ME6203A33` / 合泰 `HT7533-1`（30V 耐压，2.5µA，极便宜海量现货） |
| `Q1+Q2` | **12V 主电子总开关** | **1 套** | **AOS `AO4407A`** (P-MOS, -30V/-12A, 12mΩ) + **`2N7002`** | SOIC-8 + SOT-23 | **替代冷门后缀 `TPS259827ONRGER`！** 经典高边 P-MOS 软启动开关（带 RC 缓起抑制浪涌），联动 `INA226 ALERT#` 过流快断 | Vishay `SI4435BDY` / TI `TPS25947` (若偏爱集成 eFuse) |
| `U27` | **FPGA `VCCINT 1.0V` (20A)** | **1** | **TI `TPS53353DQPR`** | QFN-22<br>5×6mm | **替代昂贵难焊 `TPS546D24A`！** 12V 直降 1.0V 20A，D-CAP 免外部环路补偿，K7/Zynq 核心板最经典核电，海量现货 | TI `TPS53355DQPR`（30A，Pin 兼容升级） / TI `TPS548B22` (25A) |
| `U28` | **`SYS_5V` (5.0V, 10A)** | **1** | **TI `TPS56C215RNNR`** (12A) 或 **MPS `MP8774H`** (12A) | QFN-18 / QFN-16 | **替代小众 `TPS548A20`！** 12V 转 5.0V 12A 同步 Buck，外围精简、现货充足 | MPS `MP8759GD` (8A) / TI `TPS53319` (14A) |
| `U29` | RK3588 主 PMIC | 1 | **Rockchip `RK806-1`** | QFN-68<br>7×7mm | RK3588 官方配套 PMIC（含 `VCC_3V3_S3` / `VCC_1V8_S3`，供 RK 侧全部 I2C/PHY/时钟，与 FPGA 3.3V 隔离） | — |
| `U30~U32` | RK3588 大核/NPU 供电 | 3 | **Rockchip `RK860-2` (×2) + `RK860-3` (×1)** | WLCSP / QFN | RK3588 官方配套 6A I2C DCDC（Big0、Big1、NPU） | — |
| `U33~U39` | **所有 5V→低压 3~6A 同步 Buck（高度归一！）** | **7** | **MPS `MP2145GD-Z`** | QFN-12<br>2×3mm | **将原 `MP2145` + `TPS62827` + `TPS62825` 三种料号（含极难焊 1.5mm VSON-6）全部归一为 1 种 6A 现货神片！**<br>分别供：`FPGA_1V8`、`DDR3L_1V35`、`FPGA_3V3`、`VADJ_1`、`VADJ_2`、`MGT_PRE_1V35`、`MGT_PRE_1V55`（均自带 `PG` 引脚接 MCU！） | TI `TPS566238` / Silergy `SY8113B` / MPS `MP2147` |
| `U40` | **新增 `FPGA_VCCAUX_IO 2.0V`** | **1** | **Silergy `SY8089AAAC`** | SOT-23-5 | **修复 DS182 缺陷！** 5V 转 **2.0V**（2A 通用小 Buck，满大街几毛钱一颗），专供 HP Bank 32/33/34 使 DDR3L 跑满 **1600Mbps** | MPS `MP2155` / TI `TLV62569` / `MP2145` (彻底归一) |
| `U41` | DDR3L VTT/VREF 电源 | 1 | **TI `TPS51200DRCR`** | VSON-10<br>3×3mm | DDR3L 专用 0.675V VTT (±3A) + VREF，业界最通用料号 | TI `TPS51206` / Richtek `RT9045` |
| `U42~U43` | `MGTAVCC 1.0V` / `MGTAVTT 1.2V` 超低噪 LDO | 2 | **TI `TPS7A8500RGRR`** | VQFN-20<br>3.5×3.5mm | 4A 超低噪 LDO（4.4µVRMS，纹波 <10mVpp），保障 12.5Gbps GTX 眼图；*控本可选 Xilinx KC705 方案：省去两颗 LDO，由 `MP2145` 直出 + π 型 LC 磁珠多级滤波* | TI `TPS7A8400RGRR` (3A, Pin 兼容更便宜) / ADI `LT3083` |
| `U44` | **GTX PLL `MGTVCCAUX 1.8V` LDO** | **1** | **TI `LP5907MFX-1.8`** | SOT-23-5 | **替代 `TPS7A2018`！** 250mA 6.5µVRMS 超低噪 LDO，业界最通用现货 | 圣邦微 `SGM2019-1.8YN5G` / TI `TLV75518P` |
| `U45` | **FPGA 调试口 3.3V LDO** | **1** | **Microne `ME6211C33M5G`** 或 **TI `TLV75533PDBVR`** | SOT-23-5 | 由 **FPGA Type-C #3 `VBUS_5V`** 独立转 3.3V 供 `FT2232HQ`（关机不掉 JTAG/串口；CPU 侧 `CH343P` 内置 LDO 无需此芯片） | `AMS1117-3.3` / `XC6206P332MR` |

---

## 5. 高速 BTB 连接器与核心板边缘操作/指示件

| 位号 | 功能 | 数量 | 推荐主料号（原厂） | 封装与尺寸 | 关键规格参数 | 备注 |
| :--- | :--- | :---: | :--- | :--- | :--- | :--- |
| `J1~J4` | 核心板端高速 BTB | 4 | **Samtec `QSH-090-01-L-D-A`** | 180-pin (0.5mm)<br>55.5×8.5mm | 14~28 Gbps，3 段中心高速接地刀片，带定位柱 (`-A`) | 底板配对：**`QTH-090-01-L-D-A`**（5mm 堆叠） |
| `SW1~SW3` | `MASKROM` / `RESET` / `PWR_KEY` | 3 | **Omron `B3U-1000P`** | SMD 3.0×2.5mm | 超薄 1.6mm 贴片微动按键，置于板边缘避开散热区 | 国产兼容 3×2.5mm 侧/顶按微动 |
| `SW4` | `FPGA M[2:0]` 配置拨码 | 1 | **CTS `219-3MST`** | 3-pos 1.27mm SMD | 超薄半间距 3 位贴片拨码（默认 `001` QSPI） | 常规 1.27mm 3 位贴片拨码 |
| `D1~D5` | 核心板状态 LED | 5 | 常规 **0402 SMD LED** | 0402 | `PWR_OK`(绿)、`FPGA_DONE`(蓝)、`FPGA_INIT_B`(红)、`RK_HEARTBEAT`(绿)、`PCIE_LINK`(黄) | 任意品牌 0402 LED |

---

## 6. 关键无源器件选型红线（V2.0 增补必查项）

* **`VCCINT 1.0V (20A)` 主电感**：Coilcraft `XAL7030` / Vishay `IHLP2525CZ` / 顺络 `MWSA0603`（`0.47μH ~ 0.68μH`，`Isat ≥ 30A`，`DCR < 2.5mΩ`）。
* **`SYS_5V (10A)` 主电感**：Coilcraft `XAL5030` / 顺络 `MWSA0503`（`1.0μH ~ 1.5μH`，`Isat ≥ 16A`）。
* **高速差分交流耦合电容（统一 0201 X5R/X7R）**：
  * **RK3588 `PCIE30X4` TX**：**`220nF (0.22μF)`**（符合 PCIe 3.0 规范及 Rockchip 官方指南）；
  * **GTX 12.5G / 外部 PCIe 2.1 / USB3 / 200MHz 时钟**：**`100nF (0.1μF)`**。
* **Kintex-7 必配精密电阻（严禁漏贴！）**：
  * Bank 32/33/34 DCI 校准 **`VRP / VRN`**：**`240Ω ±1%`** (0402)；
  * GTX 校准 **`MGTAVTTRCAL / MGTRREF`**：**`100Ω ±1%`** (0402)；
  * `PI6C557-05BLE` **`IREF`**：**`475Ω ±1%`** (0402)；
  * Bank 14 **`PUDC_B`** 上拉电阻：**`1kΩ`** (0402) 上拉至 `FPGA_1V8`。

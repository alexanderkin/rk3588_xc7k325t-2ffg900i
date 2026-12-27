# RK3588 + XC7K325T-2FFG900I 核心板 4×180-pin 高速 BTB 引脚规划表（V2.0）

> **关联文档**：[00_硬件深度评审与V2.0优化报告.md](file:///C:/Users/lt/Desktop/rk3588_xc7k325t-2ffg900i/docs/00_硬件深度评审与V2.0优化报告.md) | [01_核心板资源规格书.md](file:///C:/Users/lt/Desktop/rk3588_xc7k325t-2ffg900i/docs/01_核心板资源规格书.md) | [02_核心器件BOM选型表.md](file:///C:/Users/lt/Desktop/rk3588_xc7k325t-2ffg900i/docs/02_核心器件BOM选型表.md)  
> **连接器型号**：核心板端 4× Samtec **`QSH-090-01-L-D-A`**（配对底板端 4× **`QTH-090-01-L-D-A`**）  
> **总引脚容量**：4 × 180 信号针 = **720 信号引脚** + **12 段中心一体化高速接地刀片**（单座 3 段）

---

## 1. 四边排布拓扑与高速排针黄金准则

### 1.1 底面四边方位分布（`100mm × 85mm`，俯视透视图）

```text
                ┌────────────── 100 mm ──────────────┐
                │   [安装孔]    J2 (180p)    [安装孔] │
                │           主供电/控制/RK网口        │
                │           + FPGA Bank13/12(VADJ_1) │
                │ ┌──┐                          ┌──┐ │
                │ │J1│   (顶面左: RK3588)        │J3│ │
           85mm │ │180   (顶面右: XC7K325T)      │180│
                │ │p │                          │p │ │
                │ └──┘  RK3588全外设  FPGA 12×GTX└──┘ │
                │       + CPU双TypeC + Bank18(3.3V)/网口│
                │   [安装孔]    J4 (180p)    [安装孔] │
                │      FPGA B17(3.3V) + B15/16(VADJ2) │
                └────────────────────────────────────┘
```

### 1.2 Samtec QSH-090 排针规则（务必在建库与原理图阶段严格遵守）
1. **奇偶排物理结构**：`QSH-090` 分为 3 个 60-pin Bank（Pin 1~60、61~120、121~180）；**奇数脚（1, 3, 5, ..., 179）在中心接地刀片一侧，偶数脚（2, 4, 6, ..., 180）在另一侧**。
2. **超高速差分排布（GTX / PCIe / HDMI / eDP / USB3）**：
   * 差分对的 `P/N` 必须放在**同一排相邻奇数脚（如 3/5）或同一排相邻偶数脚（如 4/6）**，使 `P/N` 到中心接地刀片等距耦合，阻抗最平滑、Skew 最小；
   * **TX 全放奇数排、RX 全放偶数排**，利用中间整条实心金属接地刀片实现 >40dB 的 TX↔RX 串扰隔离；
   * 同一排内相邻差分对之间强制插入 **`GND`** 形成严格 **`G-S-S-G`** 结构。
3. **零拆 FPGA Bank 原则**：XC7K325T 的 6 个引出 HR Bank（每个 50 IO）全部**整 Bank 完整落在单颗 BTB 上**，且每个 Bank 的 `24 组 LVDS 差分对` 按同排邻脚成对引出。

---

## 2. J1（左边，180 pin）— RK3588 全外设专座

> **Pin-Swap 优化说明（V2.1）**：为严格对齐 `RK3588` FCBGA1088 封装左侧物理出球 Y 坐标，已在 `hardware/13_BTB_J1_RK3588.kicad_sch` 与 PCB 中完成 `J1` 124 针零交叉重排（26 组高速差分对全部保持同排邻脚 `G-S-S-G` 与中心接地刀片奇 TX / 偶 RX 屏蔽不变），单座线序交叉由 `36.1%` 降至 **`11.8%`（降幅 67.4%）**，原理图 ERC = 0 且与 PCB 网表 100% 同步；下表保留 V2.0 功能分组基线，最新逐针定义以 `13_BTB_J1_RK3588.kicad_sch` 为准。
> **V2.0 电平域锁定提醒**：RK3588 的每个 `VCCIO` 域必须锁定单一电压并同步写入设备树（DTS `io-domains`），严禁软硬件电压错配！下表已按“**片间互联锁 1.8V、外部 J1 通用低速口锁 3.3V**”原则明确标注（如底板个别外设需 1.8V，请在原理图阶段按 `VCCIO` 整域统一调整）。

| 分区（Bank） | 引脚范围 | 信号组 | 逐引脚 / 成对详细定义（奇排 Odd / 偶排 Even） | 电平与阻抗（已锁定） |
| :--- | :---: | :--- | :--- | :--- |
| **Bank 1**<br>(Pin 1~60) | **1 ~ 18**<br>(18p) | **HDMI0 输出** | • **奇排 (1~17)**：`1:GND`, `3/5:HDMI0_TX0_P/N`, `7:GND`, `9/11:HDMI0_TX1_P/N`, `13:GND`, `15/17:HDMI0_TX2_P/N`<br>• **偶排 (2~18)**：`2:GND`, `4/6:HDMI0_CLK_P/N`, `8:GND`, `10:HDMI0_DDC_SCL`, `12:HDMI0_DDC_SDA`, `14:HDMI0_CEC`, `16:HDMI0_HPD`, `18:GND` | 100Ω 差分<br>控制 1.8V（底板转 5V） |
| | **19 ~ 38**<br>(20p) | **eDP1 输出** | • **奇排 (19~37)**：`19:GND`, `21/23:EDP1_TX0_P/N`, `25:GND`, `27/29:EDP1_TX1_P/N`, `31:GND`, `33/35:EDP1_TX2_P/N`, `37:GND`<br>• **偶排 (20~38)**：`20:GND`, `22/24:EDP1_TX3_P/N`, `26:GND`, `28/30:EDP1_AUX_P/N`, `32:GND`, `34:EDP1_HPD`, `36:EDP1_BL_PWM`, `38:EDP1_BL_EN` | 100Ω 差分<br>控制锁定 **1.8V** |
| | **39 ~ 60**<br>(22p) | **`TYPEC0` USB3.0 Device / 下载** | • **奇排 (39~59)**：`39:GND`, `41/43:TC0_TX1_P/N`, `45:GND`, `47/49:TC0_TX2_P/N`, `51:GND`, `53/55:TC0_USB2_DP/DM`, `57:TC0_CC1`, `59:TC0_VBUS_DET`<br>• **偶排 (40~60)**：`40:GND`, `42/44:TC0_RX1_P/N`, `46:GND`, `48/50:TC0_RX2_P/N`, `52:GND`, `54:GND`, `56:TC0_CC2`, `58:TC0_SBU1(NC/备)`, `60:GND` | 90Ω 差分<br>`FUSB302B` 在板内；`TC0_VBUS_DET` 板内分压至 ≤3.3V |
| **Bank 2**<br>(Pin 61~120) | **61 ~ 74**<br>(14p) | **USB 3.0 Host × 1** (`TYPEC1`) | • **奇排 (61~73)**：`61:GND`, `63/65:USB3H_TX_P/N`, `67:GND`, `69/71:USB3H_D_P/N`, `73:USB3H_VBUS_EN`<br>• **偶排 (62~74)**：`62:GND`, `64/66:USB3H_RX_P/N`, `68:GND`, `70:GND`, `72:USB3H_VBUS_OC#`, `74:GND` | 90Ω 差分<br>控制锁定 **3.3V** |
| | **75 ~ 84**<br>(10p) | **USB 2.0 Host × 2** (`HOST0/1`) | • **奇排 (75~83)**：`75/77:USB2H0_DP/DM`, `79:GND`, `81:USB2H0_VBUS_EN`, `83:GND`<br>• **偶排 (76~84)**：`76/78:USB2H1_DP/DM`, `80:GND`, `82:USB2H1_VBUS_EN`, `84:GND` | 90Ω 差分<br>控制锁定 **3.3V** |
| | **85 ~ 100**<br>(16p) | **PCIe 2.1 x1 × 1** (`COMBO_PHY0`) | • **奇排 (85~99)**：`85:GND`, `87/89:PCIE21_TX_P/N`, `91:GND`, `93/95:PCIE21_REFCLK_P/N`, `97:GND`, `99:PCIE21_PERST#`<br>• **偶排 (86~100)**：`86:GND`, `88/90:PCIE21_RX_P/N`, `92:GND`, `94:PCIE21_CLKREQ#`, `96:PCIE21_WAKE#`, `98:GND`, `100:GND` | 数据 85Ω / 时钟 100Ω<br>RefClk 来自 **`PI6C557-05 #2` (SSC OFF)**；控制 **3.3V** |
| | **101 ~ 118**<br>(18p) | **5G / Wi-Fi 复用口** (`COMBO_PHY2`) | • **奇排 (101~117)**：`101:GND`, `103/105:MOD_TX_P/N`, `107:GND`, `109/111:MOD_REFCLK_P/N`, `113:GND`, `115:MOD_PERST#`, `117:MOD_RST#`<br>• **偶排 (102~118)**：`102:GND`, `104/106:MOD_RX_P/N`, `108:GND`, `110:MOD_CLKREQ#`, `112:MOD_WAKE#`, `114:MOD_PWR_EN`, `116:MOD_W_DISABLE#`, `118:GND` | 数据 85Ω/90Ω / 时钟 100Ω<br>RefClk 来自 **`PI6C557-05 #2` (SSC OFF)**；控制 **3.3V** |
| | **119 ~ 120** | **隔离地** | `119:GND`, `120:GND` | GND |
| **Bank 3**<br>(Pin 121~180) | **121 ~ 126**<br>(6p) | **CPU 独立调试串口 (`CH343P`)** | `121/123:RK_DBG_USB_DP/DM`, `125:RK_DBG_VBUS_5V`, `122:GND`, `124:GND`, `126:RSVD` | 90Ω 差分<br>对应底板 **CPU Type-C #2**（`VIO=VCC_3V3_S3` 内置防倒灌，1.5Mbps） |
| | **127 ~ 130**<br>(4p) | **CAN-FD × 2** | `127:CAN0_TX`, `128:CAN0_RX`, `129:CAN1_TX`, `130:CAN1_RX` | 锁定 **3.3V** (`CAN0_M0`/`CAN1_M1`) |
| | **131 ~ 138**<br>(8p) | **UART × 3** | `131:UARTA_TX`, `132:UARTA_RX`, `133:UARTA_RTS#`, `134:UARTA_CTS#`, `135:UARTB_TX`, `136:UARTB_RX`, `137:UARTC_TX`, `138:UARTC_RX` | 锁定 **3.3V** (`UART6_M1`/`UART1_M1`/`UART5_M0`) |
| | **139 ~ 146**<br>(8p) | **I2C × 4** | `139:I2CA_SCL`, `140:I2CA_SDA`, `141:I2CB_SCL`, `142:I2CB_SDA`, `143:I2CC_SCL`, `144:I2CC_SDA`, `145:I2CD_SCL`, `146:I2CD_SDA` | 锁定 **3.3V** (`I2C4/5/6/8`，底板上拉至 `RK_3V3_AUX`) |
| | **147 ~ 154**<br>(8p) | **SPI × 2** (`HW SPI0_M2`/`SPI3_M1`) | `147:SPI1_CLK`, `148:SPI1_MOSI`, `149:SPI1_MISO`, `150:SPI1_CS0#`, `151:SPI2_CLK`, `152:SPI2_MOSI`, `153:SPI2_MISO`, `154:SPI2_CS0#` | 锁定 **3.3V**（避开 PMIC 独占 `SPI2_M2`） |
| | **155 ~ 174**<br>(20p) | **GPIO × 20** | `155~160`: `RK_GPIO0~5` (**3.3V**, `VCCIO2/4`)；`161~174`: `RK_GPIO6~19` (**1.8V**, `VCCIO5`) | 严格分区：**0~5 锁 3.3V / 6~19 锁 1.8V**（详参 `docs/07`） |
| | **175 ~ 180**<br>(6p) | **低速返回地 / 预留** | `175:GND`, `176:GND`, `177:GND`, `178:GND`, `179:RSVD`, `180:RSVD` | GND |

---

## 3. J2（上边，180 pin）— 主供电 / 系统控制 / RK千兆网 + FPGA `VADJ_1` (Bank 13/12)

> **Pin-Swap 优化说明（V2.1）**：为严格对齐 `XC7K325T-FFG900` 物理封装出线方向（Bank 13/12 位于芯片正上方、`VADJ_1` 100 IO 同座完整归集），已将 Bank 13/12 迁至 `J2` 顶部直出，单座线序交叉由 `25.9%` 降至 **`0.6%`**。

| 分区（Bank） | 引脚范围 | 信号组 | 逐引脚 / 成对详细定义 | 电平与说明 |
| :--- | :---: | :--- | :--- | :--- |
| **Bank 1**<br>(Pin 1~60) | **1 ~ 16**<br>(16p) | **主 12V 电源输入** | `1~16`: **`VIN_12V`**（16 针并联，额定持续载流 ≥8A，满足满载 3.8A 留足余量） | 12.0V 输入 |
| | **17 ~ 28**<br>(12p) | **大电流电源地** | `17~28`: **`GND`**（配合 `QSH-090` 中心 3 段一体化接地刀片，回流能力 >25A） | Power GND |
| | **29 ~ 44**<br>(16p) | **系统开关机 / VADJ / 遥测控制** | `29:PWR_KEY#`（接 `STM32G030 PA0`，并联板载键，3.3V 常电域）<br>`30:SYS_RESET#`（并联板载复位键）<br>`31:RK_MASKROM#`（并联板载刷机键）<br>`32:SYS_PWR_GOOD`（核心板 5 级供电就绪输出）<br>`33:FPGA_DONE_OUT`（FPGA 加载完成输出）<br>`34:RTC_VBAT`（接底板 3V 纽扣电池，连 `HYM8563S`）<br>`35:FAN_PWM` / `36:FAN_TACH`（温控风扇）<br>`37:VADJ1_SEL0` / `38:VADJ1_SEL1` / `39:VADJ1_AUX_OUT`（≤50mA 电平参考）<br>`40:VADJ2_SEL0` / `41:VADJ2_SEL1` / `42:VADJ2_AUX_OUT`（≤50mA 电平参考）<br>`43:RK_3V3_AUX`（来自 **`RK806 VCC_3V3_S3`**，≤100mA 供 J1 上拉参考）<br>`44:RK_1V8_AUX`（来自 **`RK806 VCC_1V8_S3`**，≤100mA 参考） | 严禁将 `RK_3V3_AUX` 与 `FPGA_VCCO_3V3` 短接！ |
| | **45 ~ 46** | **屏蔽隔离地** | `45:GND`, `46:GND` | GND |
| | **47 ~ 60**<br>(14p) | **RK3588 千兆网 (`RTL8211FDI #1`)** | • **奇排 (47~59)**：`47/49:RK_MDI0_P/N`, `51:GND`, `53/55:RK_MDI2_P/N`, `57:GND`, `59:RK_PHY_LED0`<br>• **偶排 (48~60)**：`48/50:RK_MDI1_P/N`, `52:GND`, `54/56:RK_MDI3_P/N`, `58:GND`, `60:RK_PHY_LED1` | 100Ω 差分<br>底板接网变+RJ45 |
| **Bank 2**<br>(Pin 61~120) | **61 ~ 120**<br>(60p) | **FPGA Bank 13 (50 IO, `VADJ_1`)** | • **50 个用户 IO 完整引出**：24 组等长差分对（`B13_L1P/N ~ B13_L24P/N`，按硅片物理 X 序顺排，含 **2 组 MRCC + 2 组 SRCC**）+ 2 单端 IO (`B13_0`, `B13_25`)<br>• **10 针均匀穿插 `GND`** | **`VADJ_1` 可调**<br>(1.8 / 2.5 / 3.3V / OFF)<br>50Ω 单端 / 100Ω 差分 |
| **Bank 3**<br>(Pin 121~180) | **121 ~ 180**<br>(60p) | **FPGA Bank 12 (50 IO, `VADJ_1`)** | • **50 个用户 IO 完整引出**：24 组等长差分对（`B12_L1P/N ~ B12_L24P/N`，按硅片物理 X 序顺排，含 **2 组 MRCC + 2 组 SRCC**）+ 2 单端 IO (`B12_0`, `B12_25`)<br>• **10 针均匀穿插 `GND`** | **`VADJ_1` 可调**<br>(与 Bank 13 共组 100 IO 同座引出) |

---

## 4. J3（右边，180 pin）— FPGA 12 路 GTX 专座 + Bank 18 (Fixed 3.3V) + FPGA 千兆网与调试口

| 分区 | 引脚范围 | 信号组 | 逐引脚 / 成对详细定义 | 电平与阻抗 |
| :--- | :---: | :--- | :--- | :--- |
| **超高速 GTX 专用区**<br>(Pin 1~86) | **1 ~ 74**<br>(74p) | **12 路 12.5Gbps GTX 收发器**<br>（Vivado 实测锁定 **Quad 115 / 117 / 118**，严格 `G-S-S-G`） | • **奇数排（全 TX，1~73）**：<br>&nbsp;&nbsp;`1:GND`, `3/5:GTX0_TX_P/N`, `7:GND`, `9/11:GTX1_TX_P/N`, `13:GND`, `15/17:GTX2_TX_P/N`, `19:GND`, `21/23:GTX3_TX_P/N` *(Quad 115)*,<br>&nbsp;&nbsp;`25:GND`, `27/29:GTX4_TX_P/N`, `31:GND`, `33/35:GTX5_TX_P/N`, `37:GND`, `39/41:GTX6_TX_P/N`, `43:GND`, `45/47:GTX7_TX_P/N` *(Quad 117)*,<br>&nbsp;&nbsp;`49:GND`, `51/53:GTX8_TX_P/N`, `55:GND`, `57/59:GTX9_TX_P/N`, `61:GND`, `63/65:GTX10_TX_P/N`, `67:GND`, `69/71:GTX11_TX_P/N`, `73:GND` *(Quad 118)*<br>• **偶数排（全 RX，2~74，与 TX 隔中心实心接地刀片！）**：<br>&nbsp;&nbsp;`2:GND`, `4/6:GTX0_RX_P/N`, `8:GND`, `10/12:GTX1_RX_P/N`, `14:GND`, `16/18:GTX2_RX_P/N`, `20:GND`, `22/24:GTX3_RX_P/N`,<br>&nbsp;&nbsp;`26:GND`, `28/30:GTX4_RX_P/N`, `32:GND`, `34/36:GTX5_RX_P/N`, `38:GND`, `40/42:GTX6_RX_P/N`, `44:GND`, `46/48:GTX7_RX_P/N`,<br>&nbsp;&nbsp;`50:GND`, `52/54:GTX8_RX_P/N`, `56:GND`, `58/60:GTX9_RX_P/N`, `62:GND`, `64/66:GTX10_RX_P/N`, `68:GND`, `70/72:GTX11_RX_P/N`, `74:GND` | **100Ω 差分**<br>最高 **12.5 Gbps**<br>核心板 TX 近端放 0201 `100nF` 隔直电容；RX 电容由底板放 |
| | **75 ~ 86**<br>(12p) | **3 路外部 GTX 参考时钟预留** | • **奇排**：`75/77:EXT_MGTCLK0_P/N`, `79:GND`, `81/83:EXT_MGTCLK1_P/N`, `85:GND`<br>• **偶排**：`76:GND`, `78/80:EXT_MGTCLK2_P/N`, `82:GND`, `84:GND`, `86:GND` | 100Ω 差分<br>接 Quad 115/117/118 的 `MGTREFCLK1` (`U8/U7`, `J8/J7`, `E8/E7`)；`MGTREFCLK0` 由板载 `Si5340` 驱动 |
| **物理隔离带** | **87 ~ 96**<br>(10p) | **高速屏蔽缓冲带** | `87~94:GND` (8p), `95~96:RSVD` (2p) | 彻底隔离 12.5G GTX 与普通 IO |
| **Bank 18 IO 区** | **97 ~ 160**<br>(64p) | **FPGA Bank 18 (50 IO, 固定 3.3V)** | • **50 个用户 IO 完整引出**：24 组等长差分对（`B18_L1P/N ~ B18_L24P/N`，位于芯片右下直对 `J3` 13 mm 直出，含 **2 组 MRCC + 2 组 SRCC**）+ 2 单端 IO<br>• **14 针均匀穿插 `GND`** | **Fixed 3.3V** (`FPGA_VCCO_3V3`)<br>零穿 DDR3/GTX，交叉由 `55.3%` 降至 **`6.5%`** |
| **FPGA 千兆网区** | **161 ~ 174**<br>(14p) | **FPGA 千兆网 (`RTL8211FDI #2`)** | • **奇排 (161~173)**：`161:GND`, `163/165:FP_MDI0_P/N`, `167:GND`, `169/171:FP_MDI2_P/N`, `173:FP_PHY_LED0`<br>• **偶排 (162~174)**：`162:GND`, `164/166:FP_MDI1_P/N`, `168:GND`, `170/172:FP_MDI3_P/N`, `174:FP_PHY_LED1` | 100Ω 差分<br>经 Bank12 与 GTX 彻底隔开 |
| **FPGA 独立调试区** | **175 ~ 180**<br>(6p) | **FPGA JTAG + 串口 (`FT2232HQ`)** | • **奇排 (175~179)**：`175/177:FP_DBG_USB_DP/DM`, `179:FP_DBG_VBUS_5V`<br>• **偶排 (176~180)**：`176:GND`, `178:GND`, `180:GND` | 90Ω 差分<br>对应底板 **FPGA Type-C #3** |

---

## 5. J4（下边，180 pin）— FPGA Bank 17 (3.3V) + `VADJ_2` 可调 IO 阵列（150 IO）

| 分区（Bank） | 引脚范围 | 信号组 | 逐引脚 / 成对详细定义 | 电平与阻抗 |
| :--- | :---: | :--- | :--- | :--- |
| **Bank 1**<br>(Pin 1~60) | **1 ~ 60**<br>(60p) | **FPGA Bank 17 (50 IO, 固定 3.3V)** | • **50 个用户 IO 完整引出**：24 组等长差分对（`B17_L1P/N ~ B17_L24P/N`，按芯片正下方 X 序顺排，含 **2 组 MRCC + 2 组 SRCC**）+ 2 单端 IO (`B17_0`, `B17_25`)<br>• **10 针均匀穿插 `GND`** | **Fixed 3.3V** (`FPGA_VCCO_3V3`)<br>正下方 16 mm 直出 |
| **Bank 2**<br>(Pin 61~120) | **61 ~ 120**<br>(60p) | **FPGA Bank 15 (50 IO, `VADJ_2`)** | • **50 个用户 IO 完整引出**：24 组等长差分对（`B15_L1P/N ~ B15_L24P/N`，按硅片物理 X 序顺排，含 **2 组 MRCC + 2 组 SRCC**）+ 2 单端 IO (`B15_0`, `B15_25`)<br>• **10 针均匀穿插 `GND`** | **`VADJ_2` 可调**<br>(1.8 / 2.5 / 3.3V / OFF) |
| **Bank 3**<br>(Pin 121~180) | **121 ~ 180**<br>(60p) | **FPGA Bank 16 (50 IO, `VADJ_2`)** | • **50 个用户 IO 完整引出**：24 组等长差分对（`B16_L1P/N ~ B16_L24P/N`，按硅片物理 X 序顺排，含 **2 组 MRCC + 2 组 SRCC**）+ 2 单端 IO (`B16_0`, `B16_25`)<br>• **10 针均匀穿插 `GND`** | **`VADJ_2` 可调**<br>(与 Bank 15 共组 100 IO 同座引出) |

---

## 6. 底板快速开发必读约束（Carrier Board Checklist）

1. **双网口底板电路**：两路 MDI 差分对从 BTB 出来后直接接 **1000BASE-T 网络变压器 + RJ45**（或一体化带灯 MagJack），注意变压器中心抽头按 `RTL8211FDI` 电压型规范退耦，并在 MDI 上加超低结电容 ESD（如 `SRV05-4` / `TPD4E05U06`）。
2. **底板 3 个 Type-C 口清晰分工（零混淆）**：
   * **CPU Type-C #1（USB3.0 Device / 刷机，接 `J1` Pin 39~60）**：放 24-pin Type-C 母座 + USB3 ESD，直连 `TC0_TX1/2`、`TC0_RX1/2`、`TC0_USB2`、`TC0_CC1/2` 与 `TC0_VBUS_DET`（注：MaskROM 刷机若遇极少数 C-to-C 线不供 VBUS，可改用常规 PC USB-A 转 C 线）。
   * **CPU Type-C #2（CPU 独立调试串口 `CH343P`，接 `J1` Pin 121~126）**：放 16-pin USB2.0 Type-C 母座（**CC1/CC2 各接 5.1kΩ 下拉电阻** + USB2 ESD），直连 `RK_DBG_USB_DP/DM` 与 `RK_DBG_VBUS_5V`。
   * **FPGA Type-C #3（FPGA JTAG + 串口 `FT2232HQ`，接 `J3` Pin 175~180）**：放 16-pin USB2.0 Type-C 母座（**CC1/CC2 各接 5.1kΩ 下拉电阻** + USB2 ESD），直连 `FP_DBG_USB_DP/DM` 与 `FP_DBG_VBUS_5V`。
3. **上拉电源参考域提醒**：`J1` 侧 RK3588 的 `I2C` 等开漏信号在底板上拉时，必须接 `J2` 引出的 **`RK_3V3_AUX`**（绝不可接底板常电 3.3V，防关机倒灌！）；FPGA 侧 `VADJ` 信号上拉须接对应 `VADJ1_AUX_OUT` / `VADJ2_AUX_OUT`。
4. **5G / Wi-Fi 复用口适配**：
   * 接 **M.2 E-Key Wi-Fi 6** 或 **PCIe 模式 5G 模组**：直连 `J1` 的 `MOD_TX/RX + MOD_REFCLK + 控制脚`（蓝牙借用 `J1` 的 4 线 `UARTA`）；
   * 接 **USB 3.0 模式 5G 模组**：将 `MOD_TX/RX` 配为 USB3 SS 模式，并在底板把 `USB2H1` 并入 M.2 插槽（或加一颗常见 USB2.0 Hub 如 `FE1.1s` / `SL2.1A`）。
5. **GTX 交流耦合电容分工**：核心板已在所有 12 路 **GTX TX** 路径上放置 0201 `100nF` 电容；底板在 12 路 **GTX RX** 及 `EXT_MGTCLK` 输入按协议就近放置 `100nF` 电容。
6. **Vivado 引脚校验已前置完成**：已在 **Vivado 2023.1** 完成 `XC7K325T-2FFG900I` **DDR3L-1600 MIG (`VCCAUX_IO = HIGH`, `DIFF_SSTL135`)** 与 **Integrated PCIe Gen2 x4 IP (`Quad 116`, `X0Y7..X0Y4`)** 实测硬校验（`0 Error / 0 Critical Warning`），详见 `fpga/reports/`。

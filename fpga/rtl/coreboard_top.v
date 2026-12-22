`timescale 1ns / 1ps
// ==============================================================================
// RK3588 + XC7K325T-2FFG900I CoreBoard (V2.0) — Vivado 2023.1 Pinout & DRC Top
// Verifies simultaneously in a single place_design pass:
//   1. 4GB 64-bit DDR3L-1600 MIG 7 Series 4.2 (Bank 32/33/34, 2.0V VCCAUX_IO,
//      200MHz DIFF_SSTL135 sys_clk on Bank 33 MRCC AD12/AD11, external VREF, DCI)
//   2. Hard PCIe Gen2 x4 (Quad 115, 100MHz MGTREFCLK0 on R8/R7, PERST# on U28)
//   3. External 3x GTX Quad Reference Clocks (Quad 116/117/118 MGTREFCLK0)
//   4. Bank 14 (1.8V HR): RTL8211FDI #2 RGMII, RK3588 SPI0/I2C/GPIO/PPS,
//      FT2232HQ UART, LEDs (zero conflict with QSPI/PUDC_B/EMCCLK)
//   5. BTB HR Banks 12/13 (VADJ_1=2.5V LVDS_25), 15/16 (VADJ_2=2.5V LVDS_25),
//      17/18 (Fixed 3.3V LVCMOS33)
// ==============================================================================

module coreboard_top (
    // --- 4GB 64-bit DDR3L-1600 (HP Bank 32, 33, 34 @ 1.35V + 2.0V VCCAUX_IO) ---
    inout  [63:0] ddr3_dq,
    inout  [7:0]  ddr3_dqs_n,
    inout  [7:0]  ddr3_dqs_p,
    output [15:0] ddr3_addr,
    output [2:0]  ddr3_ba,
    output        ddr3_ras_n,
    output        ddr3_cas_n,
    output        ddr3_we_n,
    output        ddr3_reset_n,
    output [0:0]  ddr3_ck_p,
    output [0:0]  ddr3_ck_n,
    output [0:0]  ddr3_cke,
    output [0:0]  ddr3_cs_n,
    output [7:0]  ddr3_dm,
    output [0:0]  ddr3_odt,
    input         sys_clk_p,
    input         sys_clk_n,

    // --- Hard PCIe Gen2 x4 (Quad 116 <-> RK3588 PCIE30X4) ---
    input         pcie_refclk_p,
    input         pcie_refclk_n,
    output [3:0]  pci_exp_txp,
    output [3:0]  pci_exp_txn,
    input  [3:0]  pci_exp_rxp,
    input  [3:0]  pci_exp_rxn,

    // --- External 3x GTX Quad RefClks (Quads 115/117/118 MGTREFCLK0 from Si5340) ---
    input         gtx_q115_refclk_p,
    input         gtx_q115_refclk_n,
    input         gtx_q117_refclk_p,
    input         gtx_q117_refclk_n,
    input         gtx_q118_refclk_p,
    input         gtx_q118_refclk_n,

    // --- Bank 14 (1.8V HR): RTL8211FDI #2 RGMII ---
    input         eth_rxc,
    input         eth_rx_ctl,
    input  [3:0]  eth_rxd,
    output        eth_txc,
    output        eth_tx_ctl,
    output [3:0]  eth_txd,
    output        eth_mdc,
    inout         eth_mdio,
    output        eth_rst_n,
    input         eth_int_n,

    // --- Bank 14 (1.8V HR): RK3588 Interconnect ---
    input         rk_spi0_clk,
    input         rk_spi0_cs_n,
    input         rk_spi0_mosi,
    output        rk_spi0_miso,
    inout         rk_i2c_scl,
    inout         rk_i2c_sda,
    input         rk_pps_clk,
    input         pcie_perst_n,
    inout  [7:0]  rk_gpio,

    // --- Bank 14 (1.8V HR): FT2232HQ UART & Status LEDs ---
    output        fp_uart_tx,
    input         fp_uart_rx,
    output        led_hb,
    output        led_pcie,
    output        led_user,

    // --- BTB HR Banks Representative Validation Ports ---
    input         b12_mrcc_p,
    input         b12_mrcc_n,
    input         b13_mrcc_p,
    input         b13_mrcc_n,
    input         b15_mrcc_p,
    input         b15_mrcc_n,
    input         b16_mrcc_p,
    input         b16_mrcc_n,
    output        b17_io_test,
    output        b18_io_test
);

    // =========================================================================
    // 1. 4GB 64-bit DDR3L-1600 MIG 7 Series 4.2
    // =========================================================================
    wire        ui_clk;
    wire        ui_clk_sync_rst;
    wire        mmcm_locked;
    wire        init_calib_complete;

    mig_7series_0 u_mig_ddr3l (
        .ddr3_dq             (ddr3_dq),
        .ddr3_dqs_n          (ddr3_dqs_n),
        .ddr3_dqs_p          (ddr3_dqs_p),
        .ddr3_addr           (ddr3_addr),
        .ddr3_ba             (ddr3_ba),
        .ddr3_ras_n          (ddr3_ras_n),
        .ddr3_cas_n          (ddr3_cas_n),
        .ddr3_we_n           (ddr3_we_n),
        .ddr3_reset_n        (ddr3_reset_n),
        .ddr3_ck_p           (ddr3_ck_p),
        .ddr3_ck_n           (ddr3_ck_n),
        .ddr3_cke            (ddr3_cke),
        .ddr3_cs_n           (ddr3_cs_n),
        .ddr3_dm             (ddr3_dm),
        .ddr3_odt            (ddr3_odt),
        .sys_clk_p           (sys_clk_p),
        .sys_clk_n           (sys_clk_n),
        .ui_clk              (ui_clk),
        .ui_clk_sync_rst     (ui_clk_sync_rst),
        .mmcm_locked         (mmcm_locked),
        .aresetn             (~ui_clk_sync_rst),
        .app_sr_req          (1'b0),
        .app_ref_req         (1'b0),
        .app_zq_req          (1'b0),
        .app_sr_active       (),
        .app_ref_ack         (),
        .app_zq_ack          (),
        .s_axi_awid          (4'd0),
        .s_axi_awaddr        (32'd0),
        .s_axi_awlen         (8'd0),
        .s_axi_awsize        (3'd6),
        .s_axi_awburst       (2'd1),
        .s_axi_awlock        (1'b0),
        .s_axi_awcache       (4'd0),
        .s_axi_awprot        (3'd0),
        .s_axi_awqos         (4'd0),
        .s_axi_awvalid       (1'b0),
        .s_axi_awready       (),
        .s_axi_wdata         (512'd0),
        .s_axi_wstrb         (64'd0),
        .s_axi_wlast         (1'b0),
        .s_axi_wvalid        (1'b0),
        .s_axi_wready        (),
        .s_axi_bid           (),
        .s_axi_bresp         (),
        .s_axi_bvalid        (),
        .s_axi_bready        (1'b1),
        .s_axi_arid          (4'd0),
        .s_axi_araddr        (32'd0),
        .s_axi_arlen         (8'd0),
        .s_axi_arsize        (3'd6),
        .s_axi_arburst       (2'd1),
        .s_axi_arlock        (1'b0),
        .s_axi_arcache       (4'd0),
        .s_axi_arprot        (3'd0),
        .s_axi_arqos         (4'd0),
        .s_axi_arvalid       (1'b0),
        .s_axi_arready       (),
        .s_axi_rid           (),
        .s_axi_rdata         (),
        .s_axi_rresp         (),
        .s_axi_rlast         (),
        .s_axi_rvalid        (),
        .s_axi_rready        (1'b1),
        .init_calib_complete (init_calib_complete),
        .sys_rst             (pcie_perst_n)
    );

    // =========================================================================
    // 2. Hard PCIe Gen2 x4 (Quad 115)
    // =========================================================================
    wire pcie_refclk;
    wire pcie_user_clk;
    wire pcie_user_lnk_up;

    IBUFDS_GTE2 u_ibuf_pcie_clk (
        .O     (pcie_refclk),
        .ODIV2 (),
        .I     (pcie_refclk_p),
        .IB    (pcie_refclk_n),
        .CEB   (1'b0)
    );

    pcie_7x_0 u_pcie_gen2_x4 (
        .pci_exp_txp                (pci_exp_txp),
        .pci_exp_txn                (pci_exp_txn),
        .pci_exp_rxp                (pci_exp_rxp),
        .pci_exp_rxn                (pci_exp_rxn),
        .user_clk_out               (pcie_user_clk),
        .user_reset_out             (),
        .user_lnk_up                (pcie_user_lnk_up),
        .user_app_rdy               (),
        .tx_buf_av                  (),
        .tx_cfg_req                 (),
        .tx_err_drop                (),
        .s_axis_tx_tready           (),
        .s_axis_tx_tdata            (64'd0),
        .s_axis_tx_tkeep            (8'd0),
        .s_axis_tx_tlast            (1'b0),
        .s_axis_tx_tvalid           (1'b0),
        .s_axis_tx_tuser            (4'd0),
        .tx_cfg_gnt                 (1'b1),
        .m_axis_rx_tdata            (),
        .m_axis_rx_tkeep            (),
        .m_axis_rx_tlast            (),
        .m_axis_rx_tvalid           (),
        .m_axis_rx_tready           (1'b1),
        .m_axis_rx_tuser            (),
        .rx_np_ok                   (1'b1),
        .rx_np_req                  (1'b1),
        .fc_cpld                    (),
        .fc_cplh                    (),
        .fc_npd                     (),
        .fc_nph                     (),
        .fc_pd                      (),
        .fc_ph                      (),
        .fc_sel                     (3'd0),
        .cfg_status                 (),
        .cfg_command                (),
        .cfg_dstatus                (),
        .cfg_dcommand               (),
        .cfg_lstatus                (),
        .cfg_lcommand               (),
        .cfg_dcommand2              (),
        .cfg_pcie_link_state        (),
        .cfg_pmcsr_pme_en           (),
        .cfg_pmcsr_powerstate       (),
        .cfg_pmcsr_pme_status       (),
        .cfg_received_func_lvl_rst  (),
        .cfg_trn_pending            (1'b0),
        .cfg_pm_halt_aspm_l0s       (1'b0),
        .cfg_pm_halt_aspm_l1        (1'b0),
        .cfg_pm_force_state_en      (1'b0),
        .cfg_pm_force_state         (2'd0),
        .cfg_dsn                    (64'd0),
        .cfg_interrupt              (1'b0),
        .cfg_interrupt_rdy          (),
        .cfg_interrupt_assert       (1'b0),
        .cfg_interrupt_di           (8'd0),
        .cfg_interrupt_do           (),
        .cfg_interrupt_mmenable     (),
        .cfg_interrupt_msienable    (),
        .cfg_interrupt_msixenable   (),
        .cfg_interrupt_msixfm       (),
        .cfg_interrupt_stat         (1'b0),
        .cfg_pciecap_interrupt_msgnum(5'd0),
        .cfg_to_turnoff             (),
        .cfg_turnoff_ok             (1'b0),
        .cfg_bus_number             (),
        .cfg_device_number          (),
        .cfg_function_number        (),
        .cfg_pm_wake                (1'b0),
        .cfg_pm_send_pme_to         (1'b0),
        .cfg_ds_bus_number          (8'd0),
        .cfg_ds_device_number       (5'd0),
        .cfg_ds_function_number     (3'd0),
        .cfg_bridge_serr_en         (),
        .cfg_slot_control_electromech_il_ctl_pulse(),
        .cfg_root_control_syserr_corr_err_en(),
        .cfg_root_control_syserr_non_fatal_err_en(),
        .cfg_root_control_syserr_fatal_err_en(),
        .cfg_root_control_pme_int_en(),
        .cfg_aer_rooterr_corr_err_reporting_en(),
        .cfg_aer_rooterr_non_fatal_err_reporting_en(),
        .cfg_aer_rooterr_fatal_err_reporting_en(),
        .cfg_aer_rooterr_corr_err_received(),
        .cfg_aer_rooterr_non_fatal_err_received(),
        .cfg_aer_rooterr_fatal_err_received(),
        .pl_directed_link_change    (2'd0),
        .pl_directed_link_width     (2'd0),
        .pl_directed_link_speed     (1'b0),
        .pl_directed_link_auton     (1'b0),
        .pl_upstream_prefer_deemph  (1'b1),
        .pl_sel_lnk_rate            (),
        .pl_sel_lnk_width           (),
        .pl_ltssm_state             (),
        .pl_lane_reversal_mode      (),
        .pl_phy_lnk_up              (),
        .pl_tx_pm_state             (),
        .pl_rx_pm_state             (),
        .pl_link_upcfg_cap          (),
        .pl_link_gen2_cap           (),
        .pl_link_partner_gen2_supported(),
        .pl_initial_link_width      (),
        .pl_directed_change_done    (),
        .pl_received_hot_rst        (),
        .pl_transmit_hot_rst        (1'b0),
        .pl_downstream_deemph_source(1'b0),
        .sys_clk                    (pcie_refclk),
        .sys_rst_n                  (pcie_perst_n)
    );

    // =========================================================================
    // 3. External 3x GTX Quad RefClk Verification (Quads 115 / 117 / 118)
    // =========================================================================
    wire q115_div2, q117_div2, q118_div2;
    wire q115_clk,  q117_clk,  q118_clk;

    IBUFDS_GTE2 u_ibuf_q115 (.O(), .ODIV2(q115_div2), .I(gtx_q115_refclk_p), .IB(gtx_q115_refclk_n), .CEB(1'b0));
    IBUFDS_GTE2 u_ibuf_q117 (.O(), .ODIV2(q117_div2), .I(gtx_q117_refclk_p), .IB(gtx_q117_refclk_n), .CEB(1'b0));
    IBUFDS_GTE2 u_ibuf_q118 (.O(), .ODIV2(q118_div2), .I(gtx_q118_refclk_p), .IB(gtx_q118_refclk_n), .CEB(1'b0));

    BUFG u_bufg_q115 (.I(q115_div2), .O(q115_clk));
    BUFG u_bufg_q117 (.I(q117_div2), .O(q117_clk));
    BUFG u_bufg_q118 (.I(q118_div2), .O(q118_clk));

    reg q115_t = 1'b0, q117_t = 1'b0, q118_t = 1'b0;
    always @(posedge q115_clk) q115_t <= ~q115_t;
    always @(posedge q117_clk) q117_t <= ~q117_t;
    always @(posedge q118_clk) q118_t <= ~q118_t;

    // =========================================================================
    // 4. Bank 14 (1.8V HR) Clocked Loopback & Pinout Validation
    // =========================================================================
    wire eth_rxc_buf, spi_clk_buf, pps_clk_buf;
    BUFG u_bufg_eth (.I(eth_rxc),     .O(eth_rxc_buf));
    BUFG u_bufg_spi (.I(rk_spi0_clk), .O(spi_clk_buf));
    BUFG u_bufg_pps (.I(rk_pps_clk),  .O(pps_clk_buf));

    reg [3:0] eth_txd_r = 4'd0;
    reg       eth_tx_ctl_r = 1'b0;
    always @(posedge eth_rxc_buf) begin
        eth_txd_r    <= eth_rxd;
        eth_tx_ctl_r <= eth_rx_ctl;
    end
    assign eth_txc    = eth_rxc_buf;
    assign eth_txd    = eth_txd_r;
    assign eth_tx_ctl = eth_tx_ctl_r;
    assign eth_mdc    = q115_t;
    assign eth_mdio   = 1'bz;
    assign eth_rst_n  = pcie_perst_n;

    reg spi_miso_r = 1'b0;
    always @(posedge spi_clk_buf) begin
        spi_miso_r <= rk_spi0_mosi ^ rk_spi0_cs_n;
    end
    assign rk_spi0_miso = spi_miso_r;
    assign rk_i2c_scl   = 1'bz;
    assign rk_i2c_sda   = 1'bz;
    assign rk_gpio      = 8'hzz;

    reg pps_hb = 1'b0;
    always @(posedge pps_clk_buf) begin
        pps_hb <= ~pps_hb;
    end

    assign fp_uart_tx = fp_uart_rx;
    assign led_hb     = pps_hb ^ init_calib_complete;
    assign led_pcie   = pcie_user_lnk_up;
    assign led_user   = eth_int_n ^ q117_t ^ q118_t;

    // =========================================================================
    // 5. BTB HR Banks (12/13 VADJ_1, 15/16 VADJ_2, 17/18 Fixed 3.3V)
    // =========================================================================
    wire b12_in, b13_in, b15_in, b16_in;
    IBUFDS u_b12 (.I(b12_mrcc_p), .IB(b12_mrcc_n), .O(b12_in));
    IBUFDS u_b13 (.I(b13_mrcc_p), .IB(b13_mrcc_n), .O(b13_in));
    IBUFDS u_b15 (.I(b15_mrcc_p), .IB(b15_mrcc_n), .O(b15_in));
    IBUFDS u_b16 (.I(b16_mrcc_p), .IB(b16_mrcc_n), .O(b16_in));

    assign b17_io_test = b12_in ^ b13_in;
    assign b18_io_test = b15_in ^ b16_in;

endmodule

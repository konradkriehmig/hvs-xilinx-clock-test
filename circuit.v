

`timescale 1ns / 1ps

module circuit (
    input  wire          clk200_n,
    input  wire          clk200_p,
    input  wire          gtrefclk_n,
    input  wire          gtrefclk_p,
    output wire          led0,
    output wire          led1,
    output wire          led2,
    output wire          led3,
    input  wire          sfp_rxn,
    input  wire          sfp_rxp,
    output wire          sfp_tx_disable,
    output wire          sfp_txn,
    output wire          sfp_txp
);

reg     [2:0] clockdomainsrenamer0_next_state = 3'd0;
reg     [2:0] clockdomainsrenamer0_state = 3'd0;
reg     [2:0] clockdomainsrenamer1_next_state = 3'd0;
reg     [7:0] clockdomainsrenamer1_next_value0 = 8'd0;
reg     [7:0] clockdomainsrenamer1_next_value1 = 8'd0;
reg           clockdomainsrenamer1_next_value_ce0 = 1'd0;
reg           clockdomainsrenamer1_next_value_ce1 = 1'd0;
reg     [2:0] clockdomainsrenamer1_state = 3'd0;
reg     [2:0] clockdomainsrenamer2_next_state = 3'd0;
reg     [2:0] clockdomainsrenamer2_state = 3'd0;
wire   [39:0] complexslicelowerer_slice_proxy;
wire          dbg_rxpol;
wire          dbg_txpol;
wire          eth_rx_clk;
wire          eth_rx_half_clk;
wire          eth_rx_rst;
wire          eth_tx_clk;
wire          eth_tx_half_clk;
wire          eth_tx_rst;
reg     [2:0] f_self = 3'd0;
reg     [2:0] fsm_next_state = 3'd0;
reg     [2:0] fsm_state = 3'd0;
reg     [3:0] gtxrxinit_next_state = 4'd0;
reg     [3:0] gtxrxinit_state = 4'd0;
reg     [3:0] gtxtxinit_next_state = 4'd0;
reg     [3:0] gtxtxinit_state = 4'd0;
wire          jtag_clk;
reg     [2:0] liteetharpcache_next_state = 3'd0;
reg     [2:0] liteetharpcache_state = 3'd0;
reg     [1:0] liteetharprx_fsm0_next_state = 2'd0;
reg     [1:0] liteetharprx_fsm0_state = 2'd0;
reg           liteetharprx_fsm1_next_state = 1'd0;
reg           liteetharprx_fsm1_state = 1'd0;
reg     [1:0] liteetharprx_next_state = 2'd0;
reg     [1:0] liteetharprx_state = 2'd0;
reg     [1:0] liteetharptx_fsm0_next_state = 2'd0;
reg     [1:0] liteetharptx_fsm0_state = 2'd0;
reg           liteetharptx_fsm1_next_state = 1'd0;
reg           liteetharptx_fsm1_state = 1'd0;
reg           liteetharptx_next_state = 1'd0;
reg           liteetharptx_state = 1'd0;
reg     [1:0] liteethicmprx_fsm0_next_state = 2'd0;
reg     [1:0] liteethicmprx_fsm0_state = 2'd0;
reg           liteethicmprx_fsm1_next_state = 1'd0;
reg           liteethicmprx_fsm1_state = 1'd0;
reg     [1:0] liteethicmprx_next_state = 2'd0;
reg     [1:0] liteethicmprx_state = 2'd0;
reg     [1:0] liteethicmptx_fsm0_next_state = 2'd0;
reg     [1:0] liteethicmptx_fsm0_state = 2'd0;
reg           liteethicmptx_fsm1_next_state = 1'd0;
reg           liteethicmptx_fsm1_state = 1'd0;
reg           liteethicmptx_next_state = 1'd0;
reg           liteethicmptx_state = 1'd0;
reg           liteethip_first = 1'd1;
reg           liteethip_grant = 1'd0;
wire          liteethip_last;
reg     [1:0] liteethip_liteethiprx_fsm0_next_state = 2'd0;
reg     [1:0] liteethip_liteethiprx_fsm0_state = 2'd0;
reg           liteethip_liteethiprx_fsm1_next_state = 1'd0;
reg           liteethip_liteethiprx_fsm1_state = 1'd0;
reg     [1:0] liteethip_liteethiprx_next_state = 2'd0;
reg     [1:0] liteethip_liteethiprx_state = 2'd0;
reg     [1:0] liteethip_liteethiptx_fsm0_next_state = 2'd0;
reg     [1:0] liteethip_liteethiptx_fsm0_state = 2'd0;
reg           liteethip_liteethiptx_fsm1_next_state = 1'd0;
reg           liteethip_liteethiptx_fsm1_state = 1'd0;
reg     [2:0] liteethip_liteethiptx_next_state = 3'd0;
reg     [2:0] liteethip_liteethiptx_state = 3'd0;
wire          liteethip_ongoing0;
reg           liteethip_ongoing1 = 1'd0;
reg     [1:0] liteethip_request = 2'd0;
reg     [1:0] liteethip_sel0 = 2'd0;
reg     [1:0] liteethip_sel1 = 2'd0;
reg     [1:0] liteethip_sel_ongoing = 2'd0;
reg           liteethip_status0_first = 1'd1;
wire          liteethip_status0_last;
wire          liteethip_status0_ongoing0;
reg           liteethip_status0_ongoing1 = 1'd0;
reg           liteethip_status1_first = 1'd1;
wire          liteethip_status1_last;
wire          liteethip_status1_ongoing0;
reg           liteethip_status1_ongoing1 = 1'd0;
reg           liteethmac_first = 1'd1;
reg     [1:0] liteethmac_fsm0_next_state0 = 2'd0;
reg     [1:0] liteethmac_fsm0_next_state1 = 2'd0;
reg     [1:0] liteethmac_fsm0_state0 = 2'd0;
reg     [1:0] liteethmac_fsm0_state1 = 2'd0;
reg           liteethmac_fsm1_next_state0 = 1'd0;
reg           liteethmac_fsm1_next_state1 = 1'd0;
reg           liteethmac_fsm1_state0 = 1'd0;
reg           liteethmac_fsm1_state1 = 1'd0;
reg           liteethmac_grant = 1'd0;
wire          liteethmac_last;
wire          liteethmac_ongoing0;
reg           liteethmac_ongoing1 = 1'd0;
reg     [1:0] liteethmac_request = 2'd0;
reg     [1:0] liteethmac_rxdatapath_bufferizeendpoints_next_state = 2'd0;
reg     [1:0] liteethmac_rxdatapath_bufferizeendpoints_state = 2'd0;
reg           liteethmac_rxdatapath_liteethmacpreamblechecker_next_state = 1'd0;
reg           liteethmac_rxdatapath_liteethmacpreamblechecker_state = 1'd0;
reg     [1:0] liteethmac_sel0 = 2'd0;
reg     [1:0] liteethmac_sel1 = 2'd0;
reg     [1:0] liteethmac_sel_ongoing = 2'd0;
reg           liteethmac_status0_first = 1'd1;
wire          liteethmac_status0_last;
wire          liteethmac_status0_ongoing0;
reg           liteethmac_status0_ongoing1 = 1'd0;
reg           liteethmac_status1_first = 1'd1;
wire          liteethmac_status1_last;
wire          liteethmac_status1_ongoing0;
reg           liteethmac_status1_ongoing1 = 1'd0;
reg     [1:0] liteethmac_txdatapath_bufferizeendpoints_next_state = 2'd0;
reg     [1:0] liteethmac_txdatapath_bufferizeendpoints_state = 2'd0;
reg           liteethmac_txdatapath_liteethmacgap_next_state = 1'd0;
reg           liteethmac_txdatapath_liteethmacgap_state = 1'd0;
reg           liteethmac_txdatapath_liteethmacpaddinginserter_next_state = 1'd0;
reg           liteethmac_txdatapath_liteethmacpaddinginserter_state = 1'd0;
reg     [1:0] liteethmac_txdatapath_liteethmacpreambleinserter_next_state = 2'd0;
reg     [1:0] liteethmac_txdatapath_liteethmacpreambleinserter_state = 2'd0;
reg           liteethudp_first = 1'd1;
wire          liteethudp_last;
reg     [1:0] liteethudp_liteethudprx_fsm0_next_state = 2'd0;
reg     [1:0] liteethudp_liteethudprx_fsm0_state = 2'd0;
reg           liteethudp_liteethudprx_fsm1_next_state = 1'd0;
reg           liteethudp_liteethudprx_fsm1_state = 1'd0;
reg     [1:0] liteethudp_liteethudprx_next_state = 2'd0;
reg     [1:0] liteethudp_liteethudprx_state = 2'd0;
reg     [1:0] liteethudp_liteethudptx_fsm0_next_state = 2'd0;
reg     [1:0] liteethudp_liteethudptx_fsm0_state = 2'd0;
reg           liteethudp_liteethudptx_fsm1_next_state = 1'd0;
reg           liteethudp_liteethudptx_fsm1_state = 1'd0;
reg           liteethudp_liteethudptx_next_state = 1'd0;
reg           liteethudp_liteethudptx_state = 1'd0;
wire          liteethudp_ongoing0;
reg           liteethudp_ongoing1 = 1'd0;
reg           liteethudp_sel0 = 1'd0;
reg           liteethudp_sel1 = 1'd0;
reg           liteethudp_sel_ongoing = 1'd0;
wire          pll_fb;
wire          reset0;
wire          reset1;
wire          reset2;
wire          reset3;
wire          reset4;
wire          reset5;
wire          reset6;
wire          reset7;
reg     [5:0] rhs_self0 = 6'd0;
reg           rhs_self1 = 1'd0;
reg           rhs_self2 = 1'd0;
reg     [3:0] rhs_self3 = 4'd0;
reg           rhs_self4 = 1'd0;
reg           rhs_self5 = 1'd0;
wire   [15:0] rhs_slice_proxy0;
wire   [15:0] rhs_slice_proxy1;
wire   [47:0] rhs_slice_proxy10;
wire   [47:0] rhs_slice_proxy11;
wire   [47:0] rhs_slice_proxy12;
wire   [47:0] rhs_slice_proxy13;
wire    [7:0] rhs_slice_proxy14;
wire   [15:0] rhs_slice_proxy15;
wire   [15:0] rhs_slice_proxy16;
wire   [15:0] rhs_slice_proxy17;
wire   [15:0] rhs_slice_proxy18;
wire   [15:0] rhs_slice_proxy19;
wire   [47:0] rhs_slice_proxy2;
wire   [15:0] rhs_slice_proxy20;
wire    [7:0] rhs_slice_proxy21;
wire   [31:0] rhs_slice_proxy22;
wire   [31:0] rhs_slice_proxy23;
wire   [31:0] rhs_slice_proxy24;
wire   [31:0] rhs_slice_proxy25;
wire   [47:0] rhs_slice_proxy26;
wire   [47:0] rhs_slice_proxy27;
wire   [47:0] rhs_slice_proxy28;
wire   [47:0] rhs_slice_proxy29;
wire   [47:0] rhs_slice_proxy3;
wire   [47:0] rhs_slice_proxy30;
wire   [47:0] rhs_slice_proxy31;
wire   [31:0] rhs_slice_proxy32;
wire   [31:0] rhs_slice_proxy33;
wire   [31:0] rhs_slice_proxy34;
wire   [31:0] rhs_slice_proxy35;
wire   [47:0] rhs_slice_proxy36;
wire   [47:0] rhs_slice_proxy37;
wire   [47:0] rhs_slice_proxy38;
wire   [47:0] rhs_slice_proxy39;
wire   [47:0] rhs_slice_proxy4;
wire   [47:0] rhs_slice_proxy40;
wire   [47:0] rhs_slice_proxy41;
wire   [15:0] rhs_slice_proxy42;
wire   [15:0] rhs_slice_proxy43;
wire   [15:0] rhs_slice_proxy44;
wire   [15:0] rhs_slice_proxy45;
wire    [3:0] rhs_slice_proxy46;
wire    [7:0] rhs_slice_proxy47;
wire   [31:0] rhs_slice_proxy48;
wire   [31:0] rhs_slice_proxy49;
wire   [47:0] rhs_slice_proxy5;
wire   [31:0] rhs_slice_proxy50;
wire   [31:0] rhs_slice_proxy51;
wire   [31:0] rhs_slice_proxy52;
wire   [31:0] rhs_slice_proxy53;
wire   [31:0] rhs_slice_proxy54;
wire   [31:0] rhs_slice_proxy55;
wire   [15:0] rhs_slice_proxy56;
wire   [15:0] rhs_slice_proxy57;
wire    [7:0] rhs_slice_proxy58;
wire    [3:0] rhs_slice_proxy59;
wire   [47:0] rhs_slice_proxy6;
wire   [15:0] rhs_slice_proxy60;
wire   [15:0] rhs_slice_proxy61;
wire    [7:0] rhs_slice_proxy62;
wire    [7:0] rhs_slice_proxy63;
wire   [31:0] rhs_slice_proxy64;
wire   [31:0] rhs_slice_proxy65;
wire   [31:0] rhs_slice_proxy66;
wire   [31:0] rhs_slice_proxy67;
wire   [15:0] rhs_slice_proxy68;
wire   [15:0] rhs_slice_proxy69;
wire   [47:0] rhs_slice_proxy7;
wire   [15:0] rhs_slice_proxy70;
wire   [15:0] rhs_slice_proxy71;
wire   [15:0] rhs_slice_proxy72;
wire   [15:0] rhs_slice_proxy73;
wire   [15:0] rhs_slice_proxy74;
wire   [15:0] rhs_slice_proxy75;
wire   [47:0] rhs_slice_proxy8;
wire   [47:0] rhs_slice_proxy9;
wire          s7mmcm0_mmcm_fb;
wire          s7mmcm0_reset0;
wire          s7mmcm0_reset1;
wire          s7mmcm0_reset2;
wire          s7mmcm0_reset3;
wire          s7mmcm0_reset4;
wire          s7mmcm0_reset5;
wire          s7mmcm0_reset6;
wire          s7mmcm0_reset7;
wire          s7mmcm1_mmcm_fb;
wire          s7mmcm1_reset0;
wire          s7mmcm1_reset1;
wire          s7mmcm1_reset2;
wire          s7mmcm1_reset3;
wire          s7mmcm1_reset4;
wire          s7mmcm1_reset5;
wire          s7mmcm1_reset6;
wire          s7mmcm1_reset7;
wire          sys_clk;
wire          sys_rst;
reg     [2:0] t_self0 = 3'd0;
reg     [2:0] t_self1 = 3'd0;
wire          top0;
wire          top1;
wire          top2;
wire          top3;
wire          top4;
wire          top5;
wire          top6;
wire          top7;
wire          top_arp_mac_port_sink_first;
wire          top_arp_mac_port_sink_last;
wire    [7:0] top_arp_mac_port_sink_payload_data;
wire          top_arp_mac_port_sink_payload_error;
wire   [15:0] top_arp_mac_port_sink_payload_ethernet_type;
wire          top_arp_mac_port_sink_payload_last_be;
wire   [47:0] top_arp_mac_port_sink_payload_sender_mac;
wire   [47:0] top_arp_mac_port_sink_payload_target_mac;
reg           top_arp_mac_port_sink_ready = 1'd0;
wire          top_arp_mac_port_sink_valid;
reg           top_arp_mac_port_source_first = 1'd0;
reg           top_arp_mac_port_source_last = 1'd0;
reg     [7:0] top_arp_mac_port_source_payload_data = 8'd0;
reg           top_arp_mac_port_source_payload_error = 1'd0;
reg    [15:0] top_arp_mac_port_source_payload_ethernet_type = 16'd0;
reg           top_arp_mac_port_source_payload_last_be = 1'd0;
reg    [47:0] top_arp_mac_port_source_payload_sender_mac = 48'd0;
reg    [47:0] top_arp_mac_port_source_payload_target_mac = 48'd0;
wire          top_arp_mac_port_source_ready;
reg           top_arp_mac_port_source_valid = 1'd0;
reg     [4:0] top_arp_rx_depacketizer_count = 5'd0;
reg     [4:0] top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value2 = 5'd0;
reg           top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value_ce2 = 1'd0;
reg           top_arp_rx_depacketizer_delayed_last_be = 1'd0;
reg           top_arp_rx_depacketizer_delayed_last_be_liteetharp_fsm1_next_value1 = 1'd0;
reg           top_arp_rx_depacketizer_delayed_last_be_liteetharp_fsm1_next_value_ce1 = 1'd0;
reg           top_arp_rx_depacketizer_fsm_from_idle = 1'd0;
reg           top_arp_rx_depacketizer_fsm_from_idle_liteetharp_fsm0_next_value3 = 1'd0;
reg           top_arp_rx_depacketizer_fsm_from_idle_liteetharp_fsm0_next_value_ce3 = 1'd0;
wire  [223:0] top_arp_rx_depacketizer_header;
wire          top_arp_rx_depacketizer_is_in_copy;
reg           top_arp_rx_depacketizer_is_ongoing0 = 1'd0;
reg           top_arp_rx_depacketizer_is_ongoing1 = 1'd0;
reg           top_arp_rx_depacketizer_is_ongoing2 = 1'd0;
reg           top_arp_rx_depacketizer_is_ongoing3 = 1'd0;
wire          top_arp_rx_depacketizer_new_last_be;
reg           top_arp_rx_depacketizer_sink_d_last = 1'd0;
wire          top_arp_rx_depacketizer_sink_first;
wire          top_arp_rx_depacketizer_sink_last;
wire          top_arp_rx_depacketizer_sink_last_be;
wire    [7:0] top_arp_rx_depacketizer_sink_payload_data;
wire          top_arp_rx_depacketizer_sink_payload_error;
wire   [15:0] top_arp_rx_depacketizer_sink_payload_ethernet_type;
wire          top_arp_rx_depacketizer_sink_payload_last_be;
wire   [47:0] top_arp_rx_depacketizer_sink_payload_sender_mac;
wire   [47:0] top_arp_rx_depacketizer_sink_payload_target_mac;
reg           top_arp_rx_depacketizer_sink_ready = 1'd0;
wire          top_arp_rx_depacketizer_sink_valid;
reg           top_arp_rx_depacketizer_source_last = 1'd0;
reg           top_arp_rx_depacketizer_source_last_a = 1'd0;
reg           top_arp_rx_depacketizer_source_last_b = 1'd0;
reg           top_arp_rx_depacketizer_source_last_s = 1'd0;
wire    [7:0] top_arp_rx_depacketizer_source_param_hwsize;
wire   [15:0] top_arp_rx_depacketizer_source_param_hwtype;
wire   [15:0] top_arp_rx_depacketizer_source_param_opcode;
wire   [15:0] top_arp_rx_depacketizer_source_param_proto;
wire    [7:0] top_arp_rx_depacketizer_source_param_protosize;
wire   [31:0] top_arp_rx_depacketizer_source_param_sender_ip;
wire   [47:0] top_arp_rx_depacketizer_source_param_sender_mac;
wire   [31:0] top_arp_rx_depacketizer_source_param_target_ip;
wire   [47:0] top_arp_rx_depacketizer_source_param_target_mac;
reg     [7:0] top_arp_rx_depacketizer_source_payload_data = 8'd0;
wire          top_arp_rx_depacketizer_source_payload_error;
reg           top_arp_rx_depacketizer_source_payload_last_be = 1'd0;
reg           top_arp_rx_depacketizer_source_ready = 1'd0;
reg           top_arp_rx_depacketizer_source_valid = 1'd0;
reg   [223:0] top_arp_rx_depacketizer_sr = 224'd0;
reg           top_arp_rx_depacketizer_sr_shift = 1'd0;
reg           top_arp_rx_depacketizer_sr_shift_leftover = 1'd0;
reg           top_arp_rx_depacketizer_was_in_copy = 1'd0;
reg           top_arp_rx_reply = 1'd0;
reg           top_arp_rx_request = 1'd0;
wire          top_arp_rx_sink_sink_first;
wire          top_arp_rx_sink_sink_last;
wire    [7:0] top_arp_rx_sink_sink_payload_data;
wire          top_arp_rx_sink_sink_payload_error;
wire   [15:0] top_arp_rx_sink_sink_payload_ethernet_type;
wire          top_arp_rx_sink_sink_payload_last_be;
wire   [47:0] top_arp_rx_sink_sink_payload_sender_mac;
wire   [47:0] top_arp_rx_sink_sink_payload_target_mac;
wire          top_arp_rx_sink_sink_ready;
wire          top_arp_rx_sink_sink_valid;
reg           top_arp_rx_source_source_first = 1'd0;
reg           top_arp_rx_source_source_last = 1'd0;
wire   [31:0] top_arp_rx_source_source_payload_ip_address;
wire   [47:0] top_arp_rx_source_source_payload_mac_address;
reg           top_arp_rx_source_source_payload_reply = 1'd0;
reg           top_arp_rx_source_source_payload_request = 1'd0;
wire          top_arp_rx_source_source_ready;
reg           top_arp_rx_source_source_valid = 1'd0;
reg           top_arp_rx_valid = 1'd0;
reg           top_arp_table_cache_clear_enable = 1'd1;
reg    [26:0] top_arp_table_cache_count = 27'd100000000;
wire          top_arp_table_cache_done;
reg           top_arp_table_cache_enable = 1'd1;
reg           top_arp_table_cache_error = 1'd0;
reg           top_arp_table_cache_error_liteetharp_liteetharpcache_next_value2 = 1'd0;
reg           top_arp_table_cache_error_liteetharp_liteetharpcache_next_value_ce2 = 1'd0;
reg           top_arp_table_cache_mem_rd_port_adr = 1'd0;
wire   [80:0] top_arp_table_cache_mem_rd_port_dat_r;
wire   [31:0] top_arp_table_cache_mem_rd_port_ip_address;
wire   [47:0] top_arp_table_cache_mem_rd_port_mac_address;
wire          top_arp_table_cache_mem_rd_port_valid;
reg           top_arp_table_cache_mem_wr_port_adr = 1'd0;
wire   [80:0] top_arp_table_cache_mem_wr_port_dat_r;
reg    [80:0] top_arp_table_cache_mem_wr_port_dat_w = 81'd0;
reg    [31:0] top_arp_table_cache_mem_wr_port_ip_address = 32'd0;
reg    [47:0] top_arp_table_cache_mem_wr_port_mac_address = 48'd0;
reg           top_arp_table_cache_mem_wr_port_valid = 1'd0;
reg           top_arp_table_cache_mem_wr_port_we = 1'd0;
reg    [31:0] top_arp_table_cache_request_payload_ip_address = 32'd0;
reg           top_arp_table_cache_request_ready = 1'd0;
reg           top_arp_table_cache_request_valid = 1'd0;
reg           top_arp_table_cache_response_payload_error = 1'd0;
reg    [47:0] top_arp_table_cache_response_payload_mac_address = 48'd0;
reg           top_arp_table_cache_response_valid = 1'd0;
reg           top_arp_table_cache_search_count = 1'd0;
reg           top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value1 = 1'd0;
reg           top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value_ce1 = 1'd0;
reg           top_arp_table_cache_update_count = 1'd0;
reg           top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value0 = 1'd0;
reg           top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value_ce0 = 1'd0;
reg    [31:0] top_arp_table_cache_update_payload_ip_address = 32'd0;
reg    [47:0] top_arp_table_cache_update_payload_mac_address = 48'd0;
reg           top_arp_table_cache_update_ready = 1'd0;
reg           top_arp_table_cache_update_valid = 1'd0;
reg           top_arp_table_cache_wait = 1'd0;
reg     [2:0] top_arp_table_request_counter = 3'd0;
reg     [2:0] top_arp_table_request_counter_liteetharp_fsm_next_value3 = 3'd0;
reg           top_arp_table_request_counter_liteetharp_fsm_next_value_ce3 = 1'd0;
reg    [31:0] top_arp_table_request_ip_address = 32'd0;
reg    [31:0] top_arp_table_request_ip_address_liteetharp_fsm_next_value4 = 32'd0;
reg           top_arp_table_request_ip_address_liteetharp_fsm_next_value_ce4 = 1'd0;
reg           top_arp_table_request_pending = 1'd0;
reg           top_arp_table_request_pending_liteetharp_fsm_next_value0 = 1'd0;
reg           top_arp_table_request_pending_liteetharp_fsm_next_value_ce0 = 1'd0;
wire   [31:0] top_arp_table_request_request_payload_ip_address;
reg           top_arp_table_request_request_ready = 1'd0;
reg           top_arp_table_request_request_valid = 1'd0;
reg    [23:0] top_arp_table_request_timer_count = 24'd10000000;
wire          top_arp_table_request_timer_done;
wire          top_arp_table_request_timer_wait;
reg           top_arp_table_response_response_payload_failed = 1'd0;
reg           top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value2 = 1'd0;
reg           top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value_ce2 = 1'd0;
reg    [47:0] top_arp_table_response_response_payload_mac_address = 48'd0;
reg    [47:0] top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value1 = 48'd0;
reg           top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value_ce1 = 1'd0;
reg           top_arp_table_response_response_ready = 1'd0;
reg           top_arp_table_response_response_valid = 1'd0;
wire          top_arp_table_sink_first;
wire          top_arp_table_sink_last;
wire   [31:0] top_arp_table_sink_payload_ip_address;
wire   [47:0] top_arp_table_sink_payload_mac_address;
wire          top_arp_table_sink_payload_reply;
wire          top_arp_table_sink_payload_request;
reg           top_arp_table_sink_ready = 1'd0;
wire          top_arp_table_sink_valid;
reg           top_arp_table_source_first = 1'd0;
reg           top_arp_table_source_last = 1'd0;
reg    [31:0] top_arp_table_source_payload_ip_address = 32'd0;
reg    [47:0] top_arp_table_source_payload_mac_address = 48'd0;
reg           top_arp_table_source_payload_reply = 1'd0;
reg           top_arp_table_source_payload_request = 1'd0;
wire          top_arp_table_source_ready;
reg           top_arp_table_source_valid = 1'd0;
reg     [5:0] top_arp_tx_counter = 6'd0;
reg     [5:0] top_arp_tx_counter_liteetharp_next_value = 6'd0;
reg           top_arp_tx_counter_liteetharp_next_value_ce = 1'd0;
reg     [4:0] top_arp_tx_packetizer_count = 5'd0;
reg     [4:0] top_arp_tx_packetizer_count_liteetharp_fsm0_next_value0 = 5'd0;
reg           top_arp_tx_packetizer_count_liteetharp_fsm0_next_value_ce0 = 1'd0;
reg           top_arp_tx_packetizer_delayed_last_be = 1'd0;
reg           top_arp_tx_packetizer_delayed_last_be_liteetharp_fsm1_next_value0 = 1'd0;
reg           top_arp_tx_packetizer_delayed_last_be_liteetharp_fsm1_next_value_ce0 = 1'd0;
reg           top_arp_tx_packetizer_fsm_from_idle = 1'd0;
reg           top_arp_tx_packetizer_fsm_from_idle_liteetharp_fsm0_next_value1 = 1'd0;
reg           top_arp_tx_packetizer_fsm_from_idle_liteetharp_fsm0_next_value_ce1 = 1'd0;
reg   [223:0] top_arp_tx_packetizer_header = 224'd0;
wire          top_arp_tx_packetizer_in_data_copy;
reg           top_arp_tx_packetizer_is_ongoing0 = 1'd0;
reg           top_arp_tx_packetizer_is_ongoing1 = 1'd0;
reg           top_arp_tx_packetizer_is_ongoing2 = 1'd0;
wire          top_arp_tx_packetizer_new_last_be;
wire          top_arp_tx_packetizer_sink_last;
wire          top_arp_tx_packetizer_sink_last_be;
wire    [7:0] top_arp_tx_packetizer_sink_param_hwsize;
wire   [15:0] top_arp_tx_packetizer_sink_param_hwtype;
reg    [15:0] top_arp_tx_packetizer_sink_param_opcode = 16'd0;
wire   [15:0] top_arp_tx_packetizer_sink_param_proto;
wire    [7:0] top_arp_tx_packetizer_sink_param_protosize;
wire   [31:0] top_arp_tx_packetizer_sink_param_sender_ip;
wire   [47:0] top_arp_tx_packetizer_sink_param_sender_mac;
wire   [31:0] top_arp_tx_packetizer_sink_param_target_ip;
reg    [47:0] top_arp_tx_packetizer_sink_param_target_mac = 48'd0;
reg     [7:0] top_arp_tx_packetizer_sink_payload_data = 8'd0;
reg           top_arp_tx_packetizer_sink_payload_error = 1'd0;
reg           top_arp_tx_packetizer_sink_payload_last_be = 1'd0;
reg           top_arp_tx_packetizer_sink_ready = 1'd0;
reg           top_arp_tx_packetizer_sink_valid = 1'd0;
reg           top_arp_tx_packetizer_source_first = 1'd0;
reg           top_arp_tx_packetizer_source_last = 1'd0;
reg           top_arp_tx_packetizer_source_last_a = 1'd0;
reg           top_arp_tx_packetizer_source_last_b = 1'd0;
reg           top_arp_tx_packetizer_source_last_s = 1'd0;
reg     [7:0] top_arp_tx_packetizer_source_payload_data = 8'd0;
wire          top_arp_tx_packetizer_source_payload_error;
reg    [15:0] top_arp_tx_packetizer_source_payload_ethernet_type = 16'd0;
reg           top_arp_tx_packetizer_source_payload_last_be = 1'd0;
reg    [47:0] top_arp_tx_packetizer_source_payload_sender_mac = 48'd0;
reg    [47:0] top_arp_tx_packetizer_source_payload_target_mac = 48'd0;
reg           top_arp_tx_packetizer_source_ready = 1'd0;
reg           top_arp_tx_packetizer_source_valid = 1'd0;
reg   [223:0] top_arp_tx_packetizer_sr = 224'd0;
reg           top_arp_tx_packetizer_sr_load = 1'd0;
reg           top_arp_tx_packetizer_sr_shift = 1'd0;
wire          top_arp_tx_sink_sink_first;
wire          top_arp_tx_sink_sink_last;
wire   [31:0] top_arp_tx_sink_sink_payload_ip_address;
wire   [47:0] top_arp_tx_sink_sink_payload_mac_address;
wire          top_arp_tx_sink_sink_payload_reply;
wire          top_arp_tx_sink_sink_payload_request;
reg           top_arp_tx_sink_sink_ready = 1'd0;
wire          top_arp_tx_sink_sink_valid;
wire          top_arp_tx_source_source_first;
wire          top_arp_tx_source_source_last;
wire    [7:0] top_arp_tx_source_source_payload_data;
wire          top_arp_tx_source_source_payload_error;
reg    [15:0] top_arp_tx_source_source_payload_ethernet_type = 16'd0;
wire          top_arp_tx_source_source_payload_last_be;
reg    [47:0] top_arp_tx_source_source_payload_sender_mac = 48'd0;
reg    [47:0] top_arp_tx_source_source_payload_target_mac = 48'd0;
wire          top_arp_tx_source_source_ready;
reg           top_arp_tx_source_source_valid = 1'd0;
reg    [15:0] top_c_arp_c = 16'd0;
reg    [15:0] top_c_ip_c = 16'd0;
reg    [15:0] top_c_phy_c = 16'd0;
reg    [15:0] top_c_udp_c = 16'd0;
wire          top_clk200_se;
wire          top_clkin;
wire          top_clkout;
wire          top_clkout_buf;
reg    [15:0] top_count = 16'd0;
wire          top_crossbar_sink_first;
wire          top_crossbar_sink_last;
wire   [15:0] top_crossbar_sink_param_dst_port;
wire   [31:0] top_crossbar_sink_param_ip_address;
wire   [15:0] top_crossbar_sink_param_length;
wire   [15:0] top_crossbar_sink_param_src_port;
wire    [7:0] top_crossbar_sink_payload_data;
wire          top_crossbar_sink_payload_error;
wire          top_crossbar_sink_payload_last_be;
reg           top_crossbar_sink_ready = 1'd0;
wire          top_crossbar_sink_valid;
wire          top_crossbar_source_first;
wire          top_crossbar_source_last;
wire   [15:0] top_crossbar_source_param_dst_port;
wire   [31:0] top_crossbar_source_param_ip_address;
wire   [15:0] top_crossbar_source_param_length;
wire   [15:0] top_crossbar_source_param_src_port;
wire    [7:0] top_crossbar_source_payload_data;
wire          top_crossbar_source_payload_error;
wire          top_crossbar_source_payload_last_be;
wire          top_crossbar_source_ready;
wire          top_crossbar_source_valid;
reg     [1:0] top_ctrl = 2'd0;
reg    [31:0] top_errs = 32'd0;
reg           top_icmp_echo_param_fifo_consume = 1'd0;
wire          top_icmp_echo_param_fifo_do_read;
wire          top_icmp_echo_param_fifo_fifo_in_first;
wire          top_icmp_echo_param_fifo_fifo_in_last;
wire   [15:0] top_icmp_echo_param_fifo_fifo_in_param_checksum;
wire    [7:0] top_icmp_echo_param_fifo_fifo_in_param_code;
wire   [31:0] top_icmp_echo_param_fifo_fifo_in_param_ip_address;
wire   [15:0] top_icmp_echo_param_fifo_fifo_in_param_length;
wire    [7:0] top_icmp_echo_param_fifo_fifo_in_param_msgtype;
wire   [31:0] top_icmp_echo_param_fifo_fifo_in_param_quench;
wire          top_icmp_echo_param_fifo_fifo_out_first;
wire          top_icmp_echo_param_fifo_fifo_out_last;
wire   [15:0] top_icmp_echo_param_fifo_fifo_out_param_checksum;
wire    [7:0] top_icmp_echo_param_fifo_fifo_out_param_code;
wire   [31:0] top_icmp_echo_param_fifo_fifo_out_param_ip_address;
wire   [15:0] top_icmp_echo_param_fifo_fifo_out_param_length;
wire    [7:0] top_icmp_echo_param_fifo_fifo_out_param_msgtype;
wire   [31:0] top_icmp_echo_param_fifo_fifo_out_param_quench;
reg     [1:0] top_icmp_echo_param_fifo_level0 = 2'd0;
wire    [1:0] top_icmp_echo_param_fifo_level1;
reg           top_icmp_echo_param_fifo_produce = 1'd0;
wire          top_icmp_echo_param_fifo_rdport_adr;
wire  [113:0] top_icmp_echo_param_fifo_rdport_dat_r;
wire          top_icmp_echo_param_fifo_rdport_re;
wire          top_icmp_echo_param_fifo_re;
reg           top_icmp_echo_param_fifo_readable = 1'd0;
reg           top_icmp_echo_param_fifo_replace = 1'd0;
reg           top_icmp_echo_param_fifo_sink_first = 1'd0;
reg           top_icmp_echo_param_fifo_sink_last = 1'd0;
wire   [15:0] top_icmp_echo_param_fifo_sink_param_checksum;
wire    [7:0] top_icmp_echo_param_fifo_sink_param_code;
wire   [31:0] top_icmp_echo_param_fifo_sink_param_ip_address;
wire   [15:0] top_icmp_echo_param_fifo_sink_param_length;
wire    [7:0] top_icmp_echo_param_fifo_sink_param_msgtype;
wire   [31:0] top_icmp_echo_param_fifo_sink_param_quench;
wire          top_icmp_echo_param_fifo_sink_ready;
wire          top_icmp_echo_param_fifo_sink_valid;
wire          top_icmp_echo_param_fifo_source_first;
wire          top_icmp_echo_param_fifo_source_last;
wire   [15:0] top_icmp_echo_param_fifo_source_param_checksum;
wire    [7:0] top_icmp_echo_param_fifo_source_param_code;
wire   [31:0] top_icmp_echo_param_fifo_source_param_ip_address;
wire   [15:0] top_icmp_echo_param_fifo_source_param_length;
wire    [7:0] top_icmp_echo_param_fifo_source_param_msgtype;
wire   [31:0] top_icmp_echo_param_fifo_source_param_quench;
wire          top_icmp_echo_param_fifo_source_ready;
wire          top_icmp_echo_param_fifo_source_valid;
wire  [113:0] top_icmp_echo_param_fifo_syncfifo_din;
wire  [113:0] top_icmp_echo_param_fifo_syncfifo_dout;
wire          top_icmp_echo_param_fifo_syncfifo_re;
wire          top_icmp_echo_param_fifo_syncfifo_readable;
wire          top_icmp_echo_param_fifo_syncfifo_we;
wire          top_icmp_echo_param_fifo_syncfifo_writable;
reg           top_icmp_echo_param_fifo_wrport_adr = 1'd0;
wire  [113:0] top_icmp_echo_param_fifo_wrport_dat_r;
wire  [113:0] top_icmp_echo_param_fifo_wrport_dat_w;
wire          top_icmp_echo_param_fifo_wrport_we;
reg     [6:0] top_icmp_echo_payload_fifo_consume = 7'd0;
wire          top_icmp_echo_payload_fifo_do_read;
wire          top_icmp_echo_payload_fifo_fifo_in_first;
wire          top_icmp_echo_payload_fifo_fifo_in_last;
wire    [7:0] top_icmp_echo_payload_fifo_fifo_in_payload_data;
wire          top_icmp_echo_payload_fifo_fifo_in_payload_error;
wire          top_icmp_echo_payload_fifo_fifo_in_payload_last_be;
wire          top_icmp_echo_payload_fifo_fifo_out_first;
wire          top_icmp_echo_payload_fifo_fifo_out_last;
wire    [7:0] top_icmp_echo_payload_fifo_fifo_out_payload_data;
wire          top_icmp_echo_payload_fifo_fifo_out_payload_error;
wire          top_icmp_echo_payload_fifo_fifo_out_payload_last_be;
reg     [7:0] top_icmp_echo_payload_fifo_level0 = 8'd0;
wire    [7:0] top_icmp_echo_payload_fifo_level1;
reg     [6:0] top_icmp_echo_payload_fifo_produce = 7'd0;
wire    [6:0] top_icmp_echo_payload_fifo_rdport_adr;
wire   [11:0] top_icmp_echo_payload_fifo_rdport_dat_r;
wire          top_icmp_echo_payload_fifo_rdport_re;
wire          top_icmp_echo_payload_fifo_re;
reg           top_icmp_echo_payload_fifo_readable = 1'd0;
reg           top_icmp_echo_payload_fifo_replace = 1'd0;
reg           top_icmp_echo_payload_fifo_sink_first = 1'd0;
wire          top_icmp_echo_payload_fifo_sink_last;
wire    [7:0] top_icmp_echo_payload_fifo_sink_payload_data;
wire          top_icmp_echo_payload_fifo_sink_payload_error;
wire          top_icmp_echo_payload_fifo_sink_payload_last_be;
wire          top_icmp_echo_payload_fifo_sink_ready;
wire          top_icmp_echo_payload_fifo_sink_valid;
wire          top_icmp_echo_payload_fifo_source_first;
wire          top_icmp_echo_payload_fifo_source_last;
wire    [7:0] top_icmp_echo_payload_fifo_source_payload_data;
wire          top_icmp_echo_payload_fifo_source_payload_error;
wire          top_icmp_echo_payload_fifo_source_payload_last_be;
wire          top_icmp_echo_payload_fifo_source_ready;
wire          top_icmp_echo_payload_fifo_source_valid;
wire   [11:0] top_icmp_echo_payload_fifo_syncfifo_din;
wire   [11:0] top_icmp_echo_payload_fifo_syncfifo_dout;
wire          top_icmp_echo_payload_fifo_syncfifo_re;
wire          top_icmp_echo_payload_fifo_syncfifo_readable;
wire          top_icmp_echo_payload_fifo_syncfifo_we;
wire          top_icmp_echo_payload_fifo_syncfifo_writable;
reg     [6:0] top_icmp_echo_payload_fifo_wrport_adr = 7'd0;
wire   [11:0] top_icmp_echo_payload_fifo_wrport_dat_r;
wire   [11:0] top_icmp_echo_payload_fifo_wrport_dat_w;
wire          top_icmp_echo_payload_fifo_wrport_we;
wire          top_icmp_echo_sink_first;
wire          top_icmp_echo_sink_last;
wire   [15:0] top_icmp_echo_sink_param_checksum;
wire    [7:0] top_icmp_echo_sink_param_code;
wire   [31:0] top_icmp_echo_sink_param_ip_address;
wire   [15:0] top_icmp_echo_sink_param_length;
wire    [7:0] top_icmp_echo_sink_param_msgtype;
wire   [31:0] top_icmp_echo_sink_param_quench;
wire    [7:0] top_icmp_echo_sink_payload_data;
wire          top_icmp_echo_sink_payload_error;
wire          top_icmp_echo_sink_payload_last_be;
reg           top_icmp_echo_sink_ready = 1'd0;
reg           top_icmp_echo_sink_sink_first = 1'd0;
reg           top_icmp_echo_sink_sink_last = 1'd0;
reg    [15:0] top_icmp_echo_sink_sink_param_checksum = 16'd0;
reg     [7:0] top_icmp_echo_sink_sink_param_code = 8'd0;
reg    [31:0] top_icmp_echo_sink_sink_param_ip_address = 32'd0;
reg    [15:0] top_icmp_echo_sink_sink_param_length = 16'd0;
reg     [7:0] top_icmp_echo_sink_sink_param_msgtype = 8'd0;
reg    [31:0] top_icmp_echo_sink_sink_param_quench = 32'd0;
reg     [7:0] top_icmp_echo_sink_sink_payload_data = 8'd0;
reg           top_icmp_echo_sink_sink_payload_error = 1'd0;
reg           top_icmp_echo_sink_sink_payload_last_be = 1'd0;
wire          top_icmp_echo_sink_sink_ready;
reg           top_icmp_echo_sink_sink_valid = 1'd0;
wire          top_icmp_echo_sink_valid;
wire          top_icmp_echo_source_first;
wire          top_icmp_echo_source_last;
wire   [15:0] top_icmp_echo_source_param_checksum;
wire    [7:0] top_icmp_echo_source_param_code;
wire   [31:0] top_icmp_echo_source_param_ip_address;
wire   [15:0] top_icmp_echo_source_param_length;
reg     [7:0] top_icmp_echo_source_param_msgtype = 8'd0;
wire   [31:0] top_icmp_echo_source_param_quench;
wire    [7:0] top_icmp_echo_source_payload_data;
wire          top_icmp_echo_source_payload_error;
wire          top_icmp_echo_source_payload_last_be;
wire          top_icmp_echo_source_ready;
reg           top_icmp_echo_source_source_first = 1'd0;
wire          top_icmp_echo_source_source_last;
wire   [15:0] top_icmp_echo_source_source_param_checksum;
wire    [7:0] top_icmp_echo_source_source_param_code;
wire   [31:0] top_icmp_echo_source_source_param_ip_address;
wire   [15:0] top_icmp_echo_source_source_param_length;
wire    [7:0] top_icmp_echo_source_source_param_msgtype;
wire   [31:0] top_icmp_echo_source_source_param_quench;
wire    [7:0] top_icmp_echo_source_source_payload_data;
wire          top_icmp_echo_source_source_payload_error;
wire          top_icmp_echo_source_source_payload_last_be;
wire          top_icmp_echo_source_source_ready;
wire          top_icmp_echo_source_source_valid;
wire          top_icmp_echo_source_valid;
wire          top_icmp_ip_port_sink_first;
wire          top_icmp_ip_port_sink_last;
wire   [31:0] top_icmp_ip_port_sink_param_ip_address;
wire   [15:0] top_icmp_ip_port_sink_param_length;
wire    [7:0] top_icmp_ip_port_sink_param_protocol;
wire    [7:0] top_icmp_ip_port_sink_payload_data;
wire          top_icmp_ip_port_sink_payload_error;
wire          top_icmp_ip_port_sink_payload_last_be;
reg           top_icmp_ip_port_sink_ready = 1'd0;
wire          top_icmp_ip_port_sink_valid;
reg           top_icmp_ip_port_source_first = 1'd0;
reg           top_icmp_ip_port_source_last = 1'd0;
reg    [31:0] top_icmp_ip_port_source_param_ip_address = 32'd0;
reg    [15:0] top_icmp_ip_port_source_param_length = 16'd0;
reg     [7:0] top_icmp_ip_port_source_param_protocol = 8'd0;
reg     [7:0] top_icmp_ip_port_source_payload_data = 8'd0;
reg           top_icmp_ip_port_source_payload_error = 1'd0;
reg           top_icmp_ip_port_source_payload_last_be = 1'd0;
wire          top_icmp_ip_port_source_ready;
reg           top_icmp_ip_port_source_valid = 1'd0;
reg     [2:0] top_icmp_rx_depacketizer_count = 3'd0;
reg     [2:0] top_icmp_rx_depacketizer_count_fsm0_next_value2 = 3'd0;
reg           top_icmp_rx_depacketizer_count_fsm0_next_value_ce2 = 1'd0;
reg           top_icmp_rx_depacketizer_delayed_last_be = 1'd0;
reg           top_icmp_rx_depacketizer_delayed_last_be_fsm1_next_value1 = 1'd0;
reg           top_icmp_rx_depacketizer_delayed_last_be_fsm1_next_value_ce1 = 1'd0;
reg           top_icmp_rx_depacketizer_fsm_from_idle = 1'd0;
reg           top_icmp_rx_depacketizer_fsm_from_idle_fsm0_next_value3 = 1'd0;
reg           top_icmp_rx_depacketizer_fsm_from_idle_fsm0_next_value_ce3 = 1'd0;
wire   [63:0] top_icmp_rx_depacketizer_header;
wire          top_icmp_rx_depacketizer_is_in_copy;
reg           top_icmp_rx_depacketizer_is_ongoing0 = 1'd0;
reg           top_icmp_rx_depacketizer_is_ongoing1 = 1'd0;
reg           top_icmp_rx_depacketizer_is_ongoing2 = 1'd0;
reg           top_icmp_rx_depacketizer_is_ongoing3 = 1'd0;
wire          top_icmp_rx_depacketizer_new_last_be;
reg           top_icmp_rx_depacketizer_sink_d_last = 1'd0;
wire          top_icmp_rx_depacketizer_sink_first;
wire          top_icmp_rx_depacketizer_sink_last;
wire          top_icmp_rx_depacketizer_sink_last_be;
wire   [31:0] top_icmp_rx_depacketizer_sink_param_ip_address;
wire   [15:0] top_icmp_rx_depacketizer_sink_param_length;
wire    [7:0] top_icmp_rx_depacketizer_sink_param_protocol;
wire    [7:0] top_icmp_rx_depacketizer_sink_payload_data;
wire          top_icmp_rx_depacketizer_sink_payload_error;
wire          top_icmp_rx_depacketizer_sink_payload_last_be;
reg           top_icmp_rx_depacketizer_sink_ready = 1'd0;
wire          top_icmp_rx_depacketizer_sink_valid;
reg           top_icmp_rx_depacketizer_source_last = 1'd0;
reg           top_icmp_rx_depacketizer_source_last_a = 1'd0;
reg           top_icmp_rx_depacketizer_source_last_b = 1'd0;
reg           top_icmp_rx_depacketizer_source_last_s = 1'd0;
wire   [15:0] top_icmp_rx_depacketizer_source_param_checksum;
wire    [7:0] top_icmp_rx_depacketizer_source_param_code;
wire    [7:0] top_icmp_rx_depacketizer_source_param_msgtype;
wire   [31:0] top_icmp_rx_depacketizer_source_param_quench;
reg     [7:0] top_icmp_rx_depacketizer_source_payload_data = 8'd0;
wire          top_icmp_rx_depacketizer_source_payload_error;
reg           top_icmp_rx_depacketizer_source_payload_last_be = 1'd0;
reg           top_icmp_rx_depacketizer_source_ready = 1'd0;
reg           top_icmp_rx_depacketizer_source_valid = 1'd0;
reg    [63:0] top_icmp_rx_depacketizer_sr = 64'd0;
reg           top_icmp_rx_depacketizer_sr_shift = 1'd0;
reg           top_icmp_rx_depacketizer_sr_shift_leftover = 1'd0;
reg           top_icmp_rx_depacketizer_was_in_copy = 1'd0;
wire          top_icmp_rx_sink_sink_first;
wire          top_icmp_rx_sink_sink_last;
wire   [31:0] top_icmp_rx_sink_sink_param_ip_address;
wire   [15:0] top_icmp_rx_sink_sink_param_length;
wire    [7:0] top_icmp_rx_sink_sink_param_protocol;
wire    [7:0] top_icmp_rx_sink_sink_payload_data;
wire          top_icmp_rx_sink_sink_payload_error;
wire          top_icmp_rx_sink_sink_payload_last_be;
wire          top_icmp_rx_sink_sink_ready;
wire          top_icmp_rx_sink_sink_valid;
reg           top_icmp_rx_source_source_first = 1'd0;
wire          top_icmp_rx_source_source_last;
wire   [15:0] top_icmp_rx_source_source_param_checksum;
wire    [7:0] top_icmp_rx_source_source_param_code;
wire   [31:0] top_icmp_rx_source_source_param_ip_address;
wire   [15:0] top_icmp_rx_source_source_param_length;
wire    [7:0] top_icmp_rx_source_source_param_msgtype;
wire   [31:0] top_icmp_rx_source_source_param_quench;
wire    [7:0] top_icmp_rx_source_source_payload_data;
wire          top_icmp_rx_source_source_payload_error;
wire          top_icmp_rx_source_source_payload_last_be;
wire          top_icmp_rx_source_source_ready;
reg           top_icmp_rx_source_source_valid = 1'd0;
reg     [2:0] top_icmp_tx_packetizer_count = 3'd0;
reg     [2:0] top_icmp_tx_packetizer_count_fsm0_next_value0 = 3'd0;
reg           top_icmp_tx_packetizer_count_fsm0_next_value_ce0 = 1'd0;
reg           top_icmp_tx_packetizer_delayed_last_be = 1'd0;
reg           top_icmp_tx_packetizer_delayed_last_be_fsm1_next_value0 = 1'd0;
reg           top_icmp_tx_packetizer_delayed_last_be_fsm1_next_value_ce0 = 1'd0;
reg           top_icmp_tx_packetizer_fsm_from_idle = 1'd0;
reg           top_icmp_tx_packetizer_fsm_from_idle_fsm0_next_value1 = 1'd0;
reg           top_icmp_tx_packetizer_fsm_from_idle_fsm0_next_value_ce1 = 1'd0;
reg    [63:0] top_icmp_tx_packetizer_header = 64'd0;
wire          top_icmp_tx_packetizer_in_data_copy;
reg           top_icmp_tx_packetizer_is_ongoing0 = 1'd0;
reg           top_icmp_tx_packetizer_is_ongoing1 = 1'd0;
reg           top_icmp_tx_packetizer_is_ongoing2 = 1'd0;
wire          top_icmp_tx_packetizer_new_last_be;
wire          top_icmp_tx_packetizer_sink_last;
wire          top_icmp_tx_packetizer_sink_last_be;
wire   [15:0] top_icmp_tx_packetizer_sink_param_checksum;
wire    [7:0] top_icmp_tx_packetizer_sink_param_code;
wire    [7:0] top_icmp_tx_packetizer_sink_param_msgtype;
wire   [31:0] top_icmp_tx_packetizer_sink_param_quench;
wire    [7:0] top_icmp_tx_packetizer_sink_payload_data;
reg           top_icmp_tx_packetizer_sink_payload_error = 1'd0;
wire          top_icmp_tx_packetizer_sink_payload_last_be;
reg           top_icmp_tx_packetizer_sink_ready = 1'd0;
wire          top_icmp_tx_packetizer_sink_valid;
reg           top_icmp_tx_packetizer_source_first = 1'd0;
reg           top_icmp_tx_packetizer_source_last = 1'd0;
reg           top_icmp_tx_packetizer_source_last_a = 1'd0;
reg           top_icmp_tx_packetizer_source_last_b = 1'd0;
reg           top_icmp_tx_packetizer_source_last_s = 1'd0;
reg    [31:0] top_icmp_tx_packetizer_source_param_ip_address = 32'd0;
reg    [15:0] top_icmp_tx_packetizer_source_param_length = 16'd0;
reg     [7:0] top_icmp_tx_packetizer_source_param_protocol = 8'd0;
reg     [7:0] top_icmp_tx_packetizer_source_payload_data = 8'd0;
wire          top_icmp_tx_packetizer_source_payload_error;
reg           top_icmp_tx_packetizer_source_payload_last_be = 1'd0;
reg           top_icmp_tx_packetizer_source_ready = 1'd0;
reg           top_icmp_tx_packetizer_source_valid = 1'd0;
reg    [63:0] top_icmp_tx_packetizer_sr = 64'd0;
reg           top_icmp_tx_packetizer_sr_load = 1'd0;
reg           top_icmp_tx_packetizer_sr_shift = 1'd0;
wire          top_icmp_tx_sink_sink_first;
wire          top_icmp_tx_sink_sink_last;
wire   [15:0] top_icmp_tx_sink_sink_param_checksum;
wire    [7:0] top_icmp_tx_sink_sink_param_code;
wire   [31:0] top_icmp_tx_sink_sink_param_ip_address;
wire   [15:0] top_icmp_tx_sink_sink_param_length;
wire    [7:0] top_icmp_tx_sink_sink_param_msgtype;
wire   [31:0] top_icmp_tx_sink_sink_param_quench;
wire    [7:0] top_icmp_tx_sink_sink_payload_data;
wire          top_icmp_tx_sink_sink_payload_error;
wire          top_icmp_tx_sink_sink_payload_last_be;
wire          top_icmp_tx_sink_sink_ready;
wire          top_icmp_tx_sink_sink_valid;
wire          top_icmp_tx_source_source_first;
wire          top_icmp_tx_source_source_last;
reg    [31:0] top_icmp_tx_source_source_param_ip_address = 32'd0;
reg    [15:0] top_icmp_tx_source_source_param_length = 16'd0;
reg     [7:0] top_icmp_tx_source_source_param_protocol = 8'd0;
wire    [7:0] top_icmp_tx_source_source_payload_data;
wire          top_icmp_tx_source_source_payload_error;
wire          top_icmp_tx_source_source_payload_last_be;
wire          top_icmp_tx_source_source_ready;
reg           top_icmp_tx_source_source_valid = 1'd0;
wire          top_internal_port_sink_first;
wire          top_internal_port_sink_last;
wire   [15:0] top_internal_port_sink_param_dst_port;
wire   [31:0] top_internal_port_sink_param_ip_address;
wire   [15:0] top_internal_port_sink_param_length;
wire   [15:0] top_internal_port_sink_param_src_port;
wire    [7:0] top_internal_port_sink_payload_data;
wire          top_internal_port_sink_payload_error;
wire          top_internal_port_sink_payload_last_be;
wire          top_internal_port_sink_ready;
wire          top_internal_port_sink_valid;
reg           top_internal_port_source_first = 1'd0;
reg           top_internal_port_source_last = 1'd0;
reg    [15:0] top_internal_port_source_param_dst_port = 16'd0;
reg    [31:0] top_internal_port_source_param_ip_address = 32'd0;
reg    [15:0] top_internal_port_source_param_length = 16'd0;
reg    [15:0] top_internal_port_source_param_src_port = 16'd0;
reg     [7:0] top_internal_port_source_payload_data = 8'd0;
reg           top_internal_port_source_payload_error = 1'd0;
reg           top_internal_port_source_payload_last_be = 1'd0;
wire          top_internal_port_source_ready;
reg           top_internal_port_source_valid = 1'd0;
wire          top_ip_crossbar_sink_first;
wire          top_ip_crossbar_sink_last;
wire   [31:0] top_ip_crossbar_sink_param_ip_address;
wire   [15:0] top_ip_crossbar_sink_param_length;
wire    [7:0] top_ip_crossbar_sink_param_protocol;
wire    [7:0] top_ip_crossbar_sink_payload_data;
wire          top_ip_crossbar_sink_payload_error;
wire          top_ip_crossbar_sink_payload_last_be;
reg           top_ip_crossbar_sink_ready = 1'd0;
wire          top_ip_crossbar_sink_valid;
reg           top_ip_crossbar_source_first = 1'd0;
reg           top_ip_crossbar_source_last = 1'd0;
reg    [31:0] top_ip_crossbar_source_param_ip_address = 32'd0;
reg    [15:0] top_ip_crossbar_source_param_length = 16'd0;
reg     [7:0] top_ip_crossbar_source_param_protocol = 8'd0;
reg     [7:0] top_ip_crossbar_source_payload_data = 8'd0;
reg           top_ip_crossbar_source_payload_error = 1'd0;
reg           top_ip_crossbar_source_payload_last_be = 1'd0;
wire          top_ip_crossbar_source_ready;
reg           top_ip_crossbar_source_valid = 1'd0;
wire          top_ip_mac_port_sink_first;
wire          top_ip_mac_port_sink_last;
wire    [7:0] top_ip_mac_port_sink_payload_data;
wire          top_ip_mac_port_sink_payload_error;
wire   [15:0] top_ip_mac_port_sink_payload_ethernet_type;
wire          top_ip_mac_port_sink_payload_last_be;
wire   [47:0] top_ip_mac_port_sink_payload_sender_mac;
wire   [47:0] top_ip_mac_port_sink_payload_target_mac;
reg           top_ip_mac_port_sink_ready = 1'd0;
wire          top_ip_mac_port_sink_valid;
reg           top_ip_mac_port_source_first = 1'd0;
reg           top_ip_mac_port_source_last = 1'd0;
reg     [7:0] top_ip_mac_port_source_payload_data = 8'd0;
reg           top_ip_mac_port_source_payload_error = 1'd0;
reg    [15:0] top_ip_mac_port_source_payload_ethernet_type = 16'd0;
reg           top_ip_mac_port_source_payload_last_be = 1'd0;
reg    [47:0] top_ip_mac_port_source_payload_sender_mac = 48'd0;
reg    [47:0] top_ip_mac_port_source_payload_target_mac = 48'd0;
wire          top_ip_mac_port_source_ready;
reg           top_ip_mac_port_source_valid = 1'd0;
wire          top_ip_port_sink_first;
wire          top_ip_port_sink_last;
wire   [31:0] top_ip_port_sink_param_ip_address;
wire   [15:0] top_ip_port_sink_param_length;
wire    [7:0] top_ip_port_sink_param_protocol;
wire    [7:0] top_ip_port_sink_payload_data;
wire          top_ip_port_sink_payload_error;
wire          top_ip_port_sink_payload_last_be;
reg           top_ip_port_sink_ready = 1'd0;
wire          top_ip_port_sink_valid;
reg           top_ip_port_source_first = 1'd0;
reg           top_ip_port_source_last = 1'd0;
reg    [31:0] top_ip_port_source_param_ip_address = 32'd0;
reg    [15:0] top_ip_port_source_param_length = 16'd0;
reg     [7:0] top_ip_port_source_param_protocol = 8'd0;
reg     [7:0] top_ip_port_source_payload_data = 8'd0;
reg           top_ip_port_source_payload_error = 1'd0;
reg           top_ip_port_source_payload_last_be = 1'd0;
wire          top_ip_port_source_ready;
reg           top_ip_port_source_valid = 1'd0;
wire          top_ip_rx_ce;
reg     [4:0] top_ip_rx_depacketizer_count = 5'd0;
reg     [4:0] top_ip_rx_depacketizer_count_liteethip_fsm0_next_value2 = 5'd0;
reg           top_ip_rx_depacketizer_count_liteethip_fsm0_next_value_ce2 = 1'd0;
reg           top_ip_rx_depacketizer_delayed_last_be = 1'd0;
reg           top_ip_rx_depacketizer_delayed_last_be_liteethip_fsm1_next_value1 = 1'd0;
reg           top_ip_rx_depacketizer_delayed_last_be_liteethip_fsm1_next_value_ce1 = 1'd0;
reg           top_ip_rx_depacketizer_fsm_from_idle = 1'd0;
reg           top_ip_rx_depacketizer_fsm_from_idle_liteethip_fsm0_next_value3 = 1'd0;
reg           top_ip_rx_depacketizer_fsm_from_idle_liteethip_fsm0_next_value_ce3 = 1'd0;
wire  [159:0] top_ip_rx_depacketizer_header;
wire          top_ip_rx_depacketizer_is_in_copy;
reg           top_ip_rx_depacketizer_is_ongoing0 = 1'd0;
reg           top_ip_rx_depacketizer_is_ongoing1 = 1'd0;
reg           top_ip_rx_depacketizer_is_ongoing2 = 1'd0;
reg           top_ip_rx_depacketizer_is_ongoing3 = 1'd0;
wire          top_ip_rx_depacketizer_new_last_be;
reg           top_ip_rx_depacketizer_sink_d_last = 1'd0;
wire          top_ip_rx_depacketizer_sink_first;
wire          top_ip_rx_depacketizer_sink_last;
wire          top_ip_rx_depacketizer_sink_last_be;
wire    [7:0] top_ip_rx_depacketizer_sink_payload_data;
wire          top_ip_rx_depacketizer_sink_payload_error;
wire   [15:0] top_ip_rx_depacketizer_sink_payload_ethernet_type;
wire          top_ip_rx_depacketizer_sink_payload_last_be;
wire   [47:0] top_ip_rx_depacketizer_sink_payload_sender_mac;
wire   [47:0] top_ip_rx_depacketizer_sink_payload_target_mac;
reg           top_ip_rx_depacketizer_sink_ready = 1'd0;
wire          top_ip_rx_depacketizer_sink_valid;
reg           top_ip_rx_depacketizer_source_last = 1'd0;
reg           top_ip_rx_depacketizer_source_last_a = 1'd0;
reg           top_ip_rx_depacketizer_source_last_b = 1'd0;
reg           top_ip_rx_depacketizer_source_last_s = 1'd0;
wire   [15:0] top_ip_rx_depacketizer_source_param_checksum;
wire   [15:0] top_ip_rx_depacketizer_source_param_identification;
wire    [3:0] top_ip_rx_depacketizer_source_param_ihl;
wire    [7:0] top_ip_rx_depacketizer_source_param_protocol;
wire   [31:0] top_ip_rx_depacketizer_source_param_sender_ip;
wire   [31:0] top_ip_rx_depacketizer_source_param_target_ip;
wire   [15:0] top_ip_rx_depacketizer_source_param_total_length;
wire    [7:0] top_ip_rx_depacketizer_source_param_ttl;
wire    [3:0] top_ip_rx_depacketizer_source_param_version;
reg     [7:0] top_ip_rx_depacketizer_source_payload_data = 8'd0;
wire          top_ip_rx_depacketizer_source_payload_error;
reg           top_ip_rx_depacketizer_source_payload_last_be = 1'd0;
reg           top_ip_rx_depacketizer_source_ready = 1'd0;
reg           top_ip_rx_depacketizer_source_valid = 1'd0;
reg   [159:0] top_ip_rx_depacketizer_sr = 160'd0;
reg           top_ip_rx_depacketizer_sr_shift = 1'd0;
reg           top_ip_rx_depacketizer_sr_shift_leftover = 1'd0;
reg           top_ip_rx_depacketizer_was_in_copy = 1'd0;
reg           top_ip_rx_liteethipv4checksum0 = 1'd0;
reg           top_ip_rx_liteethipv4checksum1 = 1'd0;
reg           top_ip_rx_liteethipv4checksum2 = 1'd0;
reg           top_ip_rx_liteethipv4checksum3 = 1'd0;
reg           top_ip_rx_liteethipv4checksum4 = 1'd0;
reg           top_ip_rx_liteethipv4checksum5 = 1'd0;
reg           top_ip_rx_liteethipv4checksum6 = 1'd0;
reg           top_ip_rx_liteethipv4checksum7 = 1'd0;
reg           top_ip_rx_liteethipv4checksum8 = 1'd0;
reg           top_ip_rx_liteethipv4checksum9 = 1'd0;
reg     [3:0] top_ip_rx_liteethipv4checksum_counter = 4'd0;
wire          top_ip_rx_liteethipv4checksum_counter_ce;
wire          top_ip_rx_liteethipv4checksum_done;
wire  [159:0] top_ip_rx_liteethipv4checksum_header;
reg    [16:0] top_ip_rx_liteethipv4checksum_r = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next0 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next1 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next2 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next3 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next4 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next5 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next6 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next7 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next8 = 17'd0;
reg    [16:0] top_ip_rx_liteethipv4checksum_r_next9 = 17'd0;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next0;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next1;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next2;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next3;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next4;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next5;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next6;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next7;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next8;
wire   [16:0] top_ip_rx_liteethipv4checksum_s_next9;
wire   [15:0] top_ip_rx_liteethipv4checksum_value;
wire          top_ip_rx_reset;
wire          top_ip_rx_sink_sink_first;
wire          top_ip_rx_sink_sink_last;
wire    [7:0] top_ip_rx_sink_sink_payload_data;
wire          top_ip_rx_sink_sink_payload_error;
wire   [15:0] top_ip_rx_sink_sink_payload_ethernet_type;
wire          top_ip_rx_sink_sink_payload_last_be;
wire   [47:0] top_ip_rx_sink_sink_payload_sender_mac;
wire   [47:0] top_ip_rx_sink_sink_payload_target_mac;
wire          top_ip_rx_sink_sink_ready;
wire          top_ip_rx_sink_sink_valid;
reg           top_ip_rx_source_source_first = 1'd0;
wire          top_ip_rx_source_source_last;
wire   [31:0] top_ip_rx_source_source_param_ip_address;
wire   [15:0] top_ip_rx_source_source_param_length;
wire    [7:0] top_ip_rx_source_source_param_protocol;
wire    [7:0] top_ip_rx_source_source_payload_data;
wire          top_ip_rx_source_source_payload_error;
wire          top_ip_rx_source_source_payload_last_be;
wire          top_ip_rx_source_source_ready;
reg           top_ip_rx_source_source_valid = 1'd0;
wire          top_ip_tx_ce;
reg           top_ip_tx_liteethipv4checksum0 = 1'd0;
reg           top_ip_tx_liteethipv4checksum1 = 1'd0;
reg           top_ip_tx_liteethipv4checksum2 = 1'd0;
reg           top_ip_tx_liteethipv4checksum3 = 1'd0;
reg           top_ip_tx_liteethipv4checksum4 = 1'd0;
reg           top_ip_tx_liteethipv4checksum5 = 1'd0;
reg           top_ip_tx_liteethipv4checksum6 = 1'd0;
reg           top_ip_tx_liteethipv4checksum7 = 1'd0;
reg           top_ip_tx_liteethipv4checksum8 = 1'd0;
reg     [3:0] top_ip_tx_liteethipv4checksum_counter = 4'd0;
wire          top_ip_tx_liteethipv4checksum_counter_ce;
wire          top_ip_tx_liteethipv4checksum_done;
wire  [159:0] top_ip_tx_liteethipv4checksum_header;
reg    [16:0] top_ip_tx_liteethipv4checksum_r = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next0 = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next1 = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next2 = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next3 = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next4 = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next5 = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next6 = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next7 = 17'd0;
reg    [16:0] top_ip_tx_liteethipv4checksum_r_next8 = 17'd0;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next0;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next1;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next2;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next3;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next4;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next5;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next6;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next7;
wire   [16:0] top_ip_tx_liteethipv4checksum_s_next8;
wire   [15:0] top_ip_tx_liteethipv4checksum_value;
reg     [4:0] top_ip_tx_packetizer_count = 5'd0;
reg     [4:0] top_ip_tx_packetizer_count_liteethip_fsm0_next_value0 = 5'd0;
reg           top_ip_tx_packetizer_count_liteethip_fsm0_next_value_ce0 = 1'd0;
reg           top_ip_tx_packetizer_delayed_last_be = 1'd0;
reg           top_ip_tx_packetizer_delayed_last_be_liteethip_fsm1_next_value0 = 1'd0;
reg           top_ip_tx_packetizer_delayed_last_be_liteethip_fsm1_next_value_ce0 = 1'd0;
reg           top_ip_tx_packetizer_fsm_from_idle = 1'd0;
reg           top_ip_tx_packetizer_fsm_from_idle_liteethip_fsm0_next_value1 = 1'd0;
reg           top_ip_tx_packetizer_fsm_from_idle_liteethip_fsm0_next_value_ce1 = 1'd0;
reg   [159:0] top_ip_tx_packetizer_header = 160'd0;
wire          top_ip_tx_packetizer_in_data_copy;
reg           top_ip_tx_packetizer_is_ongoing0 = 1'd0;
reg           top_ip_tx_packetizer_is_ongoing1 = 1'd0;
reg           top_ip_tx_packetizer_is_ongoing2 = 1'd0;
wire          top_ip_tx_packetizer_new_last_be;
wire          top_ip_tx_packetizer_sink_last;
wire          top_ip_tx_packetizer_sink_last_be;
wire   [15:0] top_ip_tx_packetizer_sink_param_checksum;
wire   [15:0] top_ip_tx_packetizer_sink_param_identification;
wire    [3:0] top_ip_tx_packetizer_sink_param_ihl;
wire    [7:0] top_ip_tx_packetizer_sink_param_protocol;
wire   [31:0] top_ip_tx_packetizer_sink_param_sender_ip;
wire   [31:0] top_ip_tx_packetizer_sink_param_target_ip;
wire   [15:0] top_ip_tx_packetizer_sink_param_total_length;
wire    [7:0] top_ip_tx_packetizer_sink_param_ttl;
wire    [3:0] top_ip_tx_packetizer_sink_param_version;
wire    [7:0] top_ip_tx_packetizer_sink_payload_data;
reg           top_ip_tx_packetizer_sink_payload_error = 1'd0;
wire          top_ip_tx_packetizer_sink_payload_last_be;
reg           top_ip_tx_packetizer_sink_ready = 1'd0;
wire          top_ip_tx_packetizer_sink_valid;
reg           top_ip_tx_packetizer_source_first = 1'd0;
reg           top_ip_tx_packetizer_source_last = 1'd0;
reg           top_ip_tx_packetizer_source_last_a = 1'd0;
reg           top_ip_tx_packetizer_source_last_b = 1'd0;
reg           top_ip_tx_packetizer_source_last_s = 1'd0;
reg     [7:0] top_ip_tx_packetizer_source_payload_data = 8'd0;
wire          top_ip_tx_packetizer_source_payload_error;
reg    [15:0] top_ip_tx_packetizer_source_payload_ethernet_type = 16'd0;
reg           top_ip_tx_packetizer_source_payload_last_be = 1'd0;
reg    [47:0] top_ip_tx_packetizer_source_payload_sender_mac = 48'd0;
reg    [47:0] top_ip_tx_packetizer_source_payload_target_mac = 48'd0;
reg           top_ip_tx_packetizer_source_ready = 1'd0;
reg           top_ip_tx_packetizer_source_valid = 1'd0;
reg   [159:0] top_ip_tx_packetizer_sr = 160'd0;
reg           top_ip_tx_packetizer_sr_load = 1'd0;
reg           top_ip_tx_packetizer_sr_shift = 1'd0;
wire          top_ip_tx_pipe_valid_sink_first;
wire          top_ip_tx_pipe_valid_sink_last;
wire   [31:0] top_ip_tx_pipe_valid_sink_param_ip_address;
wire   [15:0] top_ip_tx_pipe_valid_sink_param_length;
wire    [7:0] top_ip_tx_pipe_valid_sink_param_protocol;
wire    [7:0] top_ip_tx_pipe_valid_sink_payload_data;
wire          top_ip_tx_pipe_valid_sink_payload_error;
wire          top_ip_tx_pipe_valid_sink_payload_last_be;
wire          top_ip_tx_pipe_valid_sink_ready;
wire          top_ip_tx_pipe_valid_sink_valid;
reg           top_ip_tx_pipe_valid_source_first = 1'd0;
reg           top_ip_tx_pipe_valid_source_last = 1'd0;
reg    [31:0] top_ip_tx_pipe_valid_source_param_ip_address = 32'd0;
reg    [15:0] top_ip_tx_pipe_valid_source_param_length = 16'd0;
reg     [7:0] top_ip_tx_pipe_valid_source_param_protocol = 8'd0;
reg     [7:0] top_ip_tx_pipe_valid_source_payload_data = 8'd0;
reg           top_ip_tx_pipe_valid_source_payload_error = 1'd0;
reg           top_ip_tx_pipe_valid_source_payload_last_be = 1'd0;
wire          top_ip_tx_pipe_valid_source_ready;
reg           top_ip_tx_pipe_valid_source_valid = 1'd0;
wire          top_ip_tx_reset;
wire          top_ip_tx_sink_sink_first0;
wire          top_ip_tx_sink_sink_first1;
wire          top_ip_tx_sink_sink_last0;
wire          top_ip_tx_sink_sink_last1;
wire   [31:0] top_ip_tx_sink_sink_param_ip_address0;
wire   [31:0] top_ip_tx_sink_sink_param_ip_address1;
wire   [15:0] top_ip_tx_sink_sink_param_length0;
wire   [15:0] top_ip_tx_sink_sink_param_length1;
wire    [7:0] top_ip_tx_sink_sink_param_protocol0;
wire    [7:0] top_ip_tx_sink_sink_param_protocol1;
wire    [7:0] top_ip_tx_sink_sink_payload_data0;
wire    [7:0] top_ip_tx_sink_sink_payload_data1;
wire          top_ip_tx_sink_sink_payload_error0;
wire          top_ip_tx_sink_sink_payload_error1;
wire          top_ip_tx_sink_sink_payload_last_be0;
wire          top_ip_tx_sink_sink_payload_last_be1;
wire          top_ip_tx_sink_sink_ready0;
wire          top_ip_tx_sink_sink_ready1;
wire          top_ip_tx_sink_sink_valid0;
wire          top_ip_tx_sink_sink_valid1;
reg           top_ip_tx_source_source_first0 = 1'd0;
wire          top_ip_tx_source_source_first1;
reg           top_ip_tx_source_source_last0 = 1'd0;
wire          top_ip_tx_source_source_last1;
wire   [31:0] top_ip_tx_source_source_param_ip_address;
wire   [15:0] top_ip_tx_source_source_param_length;
wire    [7:0] top_ip_tx_source_source_param_protocol;
reg     [7:0] top_ip_tx_source_source_payload_data0 = 8'd0;
wire    [7:0] top_ip_tx_source_source_payload_data1;
reg           top_ip_tx_source_source_payload_error0 = 1'd0;
wire          top_ip_tx_source_source_payload_error1;
reg    [15:0] top_ip_tx_source_source_payload_ethernet_type = 16'd0;
reg           top_ip_tx_source_source_payload_last_be0 = 1'd0;
wire          top_ip_tx_source_source_payload_last_be1;
reg    [47:0] top_ip_tx_source_source_payload_sender_mac = 48'd0;
reg    [47:0] top_ip_tx_source_source_payload_target_mac = 48'd0;
wire          top_ip_tx_source_source_ready0;
wire          top_ip_tx_source_source_ready1;
reg           top_ip_tx_source_source_valid0 = 1'd0;
wire          top_ip_tx_source_source_valid1;
reg    [47:0] top_ip_tx_target_mac = 48'd0;
reg    [47:0] top_ip_tx_target_mac_liteethip_next_value = 48'd0;
reg           top_ip_tx_target_mac_liteethip_next_value_ce = 1'd0;
reg           top_ip_tx_target_unreachable = 1'd0;
wire          top_k7_1000basex0;
wire          top_k7_1000basex1;
wire          top_k7_1000basex10;
wire          top_k7_1000basex11;
wire          top_k7_1000basex12;
wire          top_k7_1000basex13;
wire          top_k7_1000basex14;
wire          top_k7_1000basex15;
wire          top_k7_1000basex16;
wire          top_k7_1000basex17;
wire          top_k7_1000basex18;
wire          top_k7_1000basex19;
wire          top_k7_1000basex2;
wire          top_k7_1000basex20;
wire          top_k7_1000basex21;
wire          top_k7_1000basex22;
wire          top_k7_1000basex23;
wire          top_k7_1000basex24;
wire          top_k7_1000basex25;
wire          top_k7_1000basex26;
wire          top_k7_1000basex27;
wire          top_k7_1000basex28;
wire          top_k7_1000basex29;
wire          top_k7_1000basex3;
wire          top_k7_1000basex30;
wire          top_k7_1000basex31;
wire          top_k7_1000basex32;
wire          top_k7_1000basex33;
wire          top_k7_1000basex34;
wire          top_k7_1000basex35;
wire          top_k7_1000basex36;
wire          top_k7_1000basex37;
wire          top_k7_1000basex38;
wire          top_k7_1000basex39;
wire          top_k7_1000basex4;
wire          top_k7_1000basex40;
wire          top_k7_1000basex41;
wire          top_k7_1000basex42;
wire          top_k7_1000basex43;
wire          top_k7_1000basex44;
wire          top_k7_1000basex45;
wire          top_k7_1000basex46;
wire          top_k7_1000basex47;
wire          top_k7_1000basex48;
wire          top_k7_1000basex49;
wire          top_k7_1000basex5;
wire          top_k7_1000basex50;
wire          top_k7_1000basex51;
wire          top_k7_1000basex52;
wire          top_k7_1000basex53;
wire          top_k7_1000basex6;
wire          top_k7_1000basex7;
wire          top_k7_1000basex8;
wire          top_k7_1000basex9;
reg    [19:0] top_k7_1000basex_buf = 20'd0;
reg    [11:0] top_k7_1000basex_cdr_lock_counter = 12'd0;
reg           top_k7_1000basex_cdr_locked = 1'd0;
reg           top_k7_1000basex_gtxrxinit_Xxdlysreset0 = 1'd0;
reg           top_k7_1000basex_gtxrxinit_Xxdlysreset1 = 1'd0;
reg           top_k7_1000basex_gtxrxinit_Xxdlysresetdone0 = 1'd0;
wire          top_k7_1000basex_gtxrxinit_Xxdlysresetdone1;
reg           top_k7_1000basex_gtxrxinit_Xxphaligndone0 = 1'd0;
wire          top_k7_1000basex_gtxrxinit_Xxphaligndone1;
reg           top_k7_1000basex_gtxrxinit_Xxphaligndone_r = 1'd1;
wire          top_k7_1000basex_gtxrxinit_Xxphaligndone_rising;
wire          top_k7_1000basex_gtxrxinit_Xxresetdone0;
wire          top_k7_1000basex_gtxrxinit_Xxresetdone1;
reg           top_k7_1000basex_gtxrxinit_Xxuserrdy0 = 1'd0;
reg           top_k7_1000basex_gtxrxinit_Xxuserrdy1 = 1'd0;
reg    [10:0] top_k7_1000basex_gtxrxinit_cdr_lock_timer_count = 11'd1024;
wire          top_k7_1000basex_gtxrxinit_cdr_lock_timer_done;
reg           top_k7_1000basex_gtxrxinit_cdr_lock_timer_wait = 1'd0;
reg           top_k7_1000basex_gtxrxinit_done = 1'd0;
reg           top_k7_1000basex_gtxrxinit_drp_done = 1'd1;
reg           top_k7_1000basex_gtxrxinit_drp_start = 1'd0;
reg           top_k7_1000basex_gtxrxinit_gtXxpd0 = 1'd0;
reg           top_k7_1000basex_gtxrxinit_gtXxpd1 = 1'd0;
reg           top_k7_1000basex_gtxrxinit_gtXxreset0 = 1'd0;
reg           top_k7_1000basex_gtxrxinit_gtXxreset1 = 1'd0;
reg     [5:0] top_k7_1000basex_gtxrxinit_init_delay_count = 6'd50;
wire          top_k7_1000basex_gtxrxinit_init_delay_done;
wire          top_k7_1000basex_gtxrxinit_init_delay_wait;
wire          top_k7_1000basex_gtxrxinit_plllock0;
wire          top_k7_1000basex_gtxrxinit_plllock1;
reg           top_k7_1000basex_gtxrxinit_pllreset = 1'd0;
wire          top_k7_1000basex_gtxrxinit_reset;
wire          top_k7_1000basex_gtxrxinit_restart;
reg    [16:0] top_k7_1000basex_gtxrxinit_watchdog_count = 17'd100000;
wire          top_k7_1000basex_gtxrxinit_watchdog_done;
wire          top_k7_1000basex_gtxrxinit_watchdog_wait;
reg           top_k7_1000basex_gtxtxinit_Xxdlysreset0 = 1'd0;
reg           top_k7_1000basex_gtxtxinit_Xxdlysreset1 = 1'd0;
reg           top_k7_1000basex_gtxtxinit_Xxdlysresetdone0 = 1'd0;
wire          top_k7_1000basex_gtxtxinit_Xxdlysresetdone1;
reg           top_k7_1000basex_gtxtxinit_Xxphaligndone0 = 1'd0;
wire          top_k7_1000basex_gtxtxinit_Xxphaligndone1;
reg           top_k7_1000basex_gtxtxinit_Xxphaligndone_r = 1'd1;
wire          top_k7_1000basex_gtxtxinit_Xxphaligndone_rising;
wire          top_k7_1000basex_gtxtxinit_Xxresetdone0;
wire          top_k7_1000basex_gtxtxinit_Xxresetdone1;
reg           top_k7_1000basex_gtxtxinit_Xxuserrdy0 = 1'd0;
reg           top_k7_1000basex_gtxtxinit_Xxuserrdy1 = 1'd0;
reg    [10:0] top_k7_1000basex_gtxtxinit_cdr_lock_timer_count = 11'd1024;
wire          top_k7_1000basex_gtxtxinit_cdr_lock_timer_done;
reg           top_k7_1000basex_gtxtxinit_cdr_lock_timer_wait = 1'd0;
reg           top_k7_1000basex_gtxtxinit_done = 1'd0;
reg           top_k7_1000basex_gtxtxinit_drp_done = 1'd1;
reg           top_k7_1000basex_gtxtxinit_drp_start = 1'd0;
reg           top_k7_1000basex_gtxtxinit_gtXxpd0 = 1'd0;
reg           top_k7_1000basex_gtxtxinit_gtXxpd1 = 1'd0;
reg           top_k7_1000basex_gtxtxinit_gtXxreset0 = 1'd0;
reg           top_k7_1000basex_gtxtxinit_gtXxreset1 = 1'd0;
reg     [5:0] top_k7_1000basex_gtxtxinit_init_delay_count = 6'd50;
wire          top_k7_1000basex_gtxtxinit_init_delay_done;
wire          top_k7_1000basex_gtxtxinit_init_delay_wait;
wire          top_k7_1000basex_gtxtxinit_plllock0;
wire          top_k7_1000basex_gtxtxinit_plllock1;
reg           top_k7_1000basex_gtxtxinit_pllreset = 1'd0;
wire          top_k7_1000basex_gtxtxinit_reset;
reg           top_k7_1000basex_gtxtxinit_restart = 1'd0;
reg    [16:0] top_k7_1000basex_gtxtxinit_watchdog_count = 17'd100000;
wire          top_k7_1000basex_gtxtxinit_watchdog_done;
wire          top_k7_1000basex_gtxtxinit_watchdog_wait;
wire          top_k7_1000basex_i;
wire          top_k7_1000basex_o;
reg           top_k7_1000basex_pcs_align = 1'd0;
reg           top_k7_1000basex_pcs_autoneg_ack = 1'd0;
reg    [19:0] top_k7_1000basex_pcs_checker_count = 20'd0;
reg           top_k7_1000basex_pcs_checker_error = 1'd0;
reg           top_k7_1000basex_pcs_checker_tick = 1'd0;
reg           top_k7_1000basex_pcs_config_empty = 1'd0;
wire          top_k7_1000basex_pcs_is_sgmii;
reg           top_k7_1000basex_pcs_link_up = 1'd0;
reg           top_k7_1000basex_pcs_linkdown = 1'd0;
reg     [7:0] top_k7_1000basex_pcs_lp_abi_count = 8'd128;
wire          top_k7_1000basex_pcs_lp_abi_done;
reg    [15:0] top_k7_1000basex_pcs_lp_abi_i = 16'd0;
reg    [15:0] top_k7_1000basex_pcs_lp_abi_ibuffer = 16'd0;
reg    [15:0] top_k7_1000basex_pcs_lp_abi_o = 16'd0;
wire   [15:0] top_k7_1000basex_pcs_lp_abi_obuffer;
wire          top_k7_1000basex_pcs_lp_abi_ping_i;
wire          top_k7_1000basex_pcs_lp_abi_ping_o0;
reg           top_k7_1000basex_pcs_lp_abi_ping_o1 = 1'd0;
reg           top_k7_1000basex_pcs_lp_abi_ping_toggle_i = 1'd0;
wire          top_k7_1000basex_pcs_lp_abi_ping_toggle_o;
reg           top_k7_1000basex_pcs_lp_abi_ping_toggle_o_r = 1'd0;
wire          top_k7_1000basex_pcs_lp_abi_pong_i;
wire          top_k7_1000basex_pcs_lp_abi_pong_o;
reg           top_k7_1000basex_pcs_lp_abi_pong_toggle_i = 1'd0;
wire          top_k7_1000basex_pcs_lp_abi_pong_toggle_o;
reg           top_k7_1000basex_pcs_lp_abi_pong_toggle_o_r = 1'd0;
reg           top_k7_1000basex_pcs_lp_abi_starter = 1'd1;
wire          top_k7_1000basex_pcs_lp_abi_wait;
wire    [5:0] top_k7_1000basex_pcs_pcsrx_adr;
reg           top_k7_1000basex_pcs_pcsrx_ce = 1'd1;
reg     [2:0] top_k7_1000basex_pcs_pcsrx_code3b = 3'd0;
wire    [4:0] top_k7_1000basex_pcs_pcsrx_code5b;
reg    [15:0] top_k7_1000basex_pcs_pcsrx_config_reg = 16'd0;
reg           top_k7_1000basex_pcs_pcsrx_count0 = 1'd0;
reg           top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value = 1'd0;
reg           top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value_ce = 1'd0;
reg     [6:0] top_k7_1000basex_pcs_pcsrx_count1 = 7'd0;
wire    [7:0] top_k7_1000basex_pcs_pcsrx_d;
wire    [4:0] top_k7_1000basex_pcs_pcsrx_dat_r;
wire          top_k7_1000basex_pcs_pcsrx_done;
reg           top_k7_1000basex_pcs_pcsrx_enable = 1'd0;
wire    [9:0] top_k7_1000basex_pcs_pcsrx_input;
reg     [9:0] top_k7_1000basex_pcs_pcsrx_input_msb_first = 10'd0;
wire          top_k7_1000basex_pcs_pcsrx_invalid;
reg           top_k7_1000basex_pcs_pcsrx_k = 1'd0;
reg     [3:0] top_k7_1000basex_pcs_pcsrx_ones = 4'd0;
wire          top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_first;
wire          top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_last;
wire    [7:0] top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_payload_data;
wire          top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_ready;
wire          top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_valid;
reg           top_k7_1000basex_pcs_pcsrx_pipe_valid_source_first = 1'd0;
reg           top_k7_1000basex_pcs_pcsrx_pipe_valid_source_last = 1'd0;
reg     [7:0] top_k7_1000basex_pcs_pcsrx_pipe_valid_source_payload_data = 8'd0;
wire          top_k7_1000basex_pcs_pcsrx_pipe_valid_source_ready;
reg           top_k7_1000basex_pcs_pcsrx_pipe_valid_source_valid = 1'd0;
wire          top_k7_1000basex_pcs_pcsrx_re;
reg           top_k7_1000basex_pcs_pcsrx_seen_config_reg = 1'd0;
reg           top_k7_1000basex_pcs_pcsrx_seen_valid_ci = 1'd0;
reg     [1:0] top_k7_1000basex_pcs_pcsrx_sgmii_speed = 2'd0;
reg           top_k7_1000basex_pcs_pcsrx_sink_sink_first = 1'd0;
reg           top_k7_1000basex_pcs_pcsrx_sink_sink_last = 1'd0;
reg     [7:0] top_k7_1000basex_pcs_pcsrx_sink_sink_payload_data = 8'd0;
wire          top_k7_1000basex_pcs_pcsrx_sink_sink_ready;
reg           top_k7_1000basex_pcs_pcsrx_sink_sink_valid = 1'd0;
reg           top_k7_1000basex_pcs_pcsrx_source_first = 1'd0;
reg           top_k7_1000basex_pcs_pcsrx_source_last = 1'd0;
reg     [7:0] top_k7_1000basex_pcs_pcsrx_source_payload_data = 8'd0;
wire          top_k7_1000basex_pcs_pcsrx_source_ready;
wire          top_k7_1000basex_pcs_pcsrx_source_source_first;
wire          top_k7_1000basex_pcs_pcsrx_source_source_last;
wire    [7:0] top_k7_1000basex_pcs_pcsrx_source_source_payload_data;
reg           top_k7_1000basex_pcs_pcsrx_source_source_ready = 1'd0;
wire          top_k7_1000basex_pcs_pcsrx_source_source_valid;
reg           top_k7_1000basex_pcs_pcsrx_source_valid = 1'd0;
reg    [15:0] top_k7_1000basex_pcs_pcstx_config_reg = 16'd0;
reg           top_k7_1000basex_pcs_pcstx_config_valid = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_count0 = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value0 = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value_ce0 = 1'd0;
reg     [6:0] top_k7_1000basex_pcs_pcstx_count1 = 7'd0;
reg           top_k7_1000basex_pcs_pcstx_ctype = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_ctype_clockdomainsrenamer0_next_value1 = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_ctype_clockdomainsrenamer0_next_value_ce1 = 1'd0;
wire          top_k7_1000basex_pcs_pcstx_done;
reg           top_k7_1000basex_pcs_pcstx_enable = 1'd0;
reg     [7:0] top_k7_1000basex_pcs_pcstx_encoder0 = 8'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder1 = 1'd0;
reg     [9:0] top_k7_1000basex_pcs_pcstx_encoder2 = 10'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder3 = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder_alt7_rd0 = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder_alt7_rd1 = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder_ce0 = 1'd1;
wire          top_k7_1000basex_pcs_pcstx_encoder_ce1;
reg     [3:0] top_k7_1000basex_pcs_pcstx_encoder_code4b = 4'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder_code4b_flip = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder_code4b_unbalanced = 1'd0;
reg     [5:0] top_k7_1000basex_pcs_pcstx_encoder_code6b = 6'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder_code6b_flip = 1'd0;
reg           top_k7_1000basex_pcs_pcstx_encoder_code6b_unbalanced = 1'd0;
wire    [7:0] top_k7_1000basex_pcs_pcstx_encoder_d;
reg           top_k7_1000basex_pcs_pcstx_encoder_disp_in = 1'd0;
wire          top_k7_1000basex_pcs_pcstx_encoder_disp_inter;
reg           top_k7_1000basex_pcs_pcstx_encoder_disp_out = 1'd0;
wire          top_k7_1000basex_pcs_pcstx_encoder_k;
reg     [9:0] top_k7_1000basex_pcs_pcstx_encoder_output = 10'd0;
reg     [3:0] top_k7_1000basex_pcs_pcstx_encoder_output_4b = 4'd0;
reg     [5:0] top_k7_1000basex_pcs_pcstx_encoder_output_6b = 6'd0;
wire    [9:0] top_k7_1000basex_pcs_pcstx_encoder_output_msb_first;
reg           top_k7_1000basex_pcs_pcstx_parity = 1'd0;
reg     [1:0] top_k7_1000basex_pcs_pcstx_sgmii_speed = 2'd0;
wire          top_k7_1000basex_pcs_pcstx_sink_first;
wire          top_k7_1000basex_pcs_pcstx_sink_last;
wire    [7:0] top_k7_1000basex_pcs_pcstx_sink_payload_data;
reg           top_k7_1000basex_pcs_pcstx_sink_ready = 1'd0;
wire          top_k7_1000basex_pcs_pcstx_sink_valid;
reg           top_k7_1000basex_pcs_restart = 1'd0;
reg           top_k7_1000basex_pcs_rx_config_reg_abi_i = 1'd0;
wire          top_k7_1000basex_pcs_rx_config_reg_abi_o;
reg           top_k7_1000basex_pcs_rx_config_reg_abi_toggle_i = 1'd0;
wire          top_k7_1000basex_pcs_rx_config_reg_abi_toggle_o;
reg           top_k7_1000basex_pcs_rx_config_reg_abi_toggle_o_r = 1'd0;
reg           top_k7_1000basex_pcs_rx_config_reg_ack_i = 1'd0;
wire          top_k7_1000basex_pcs_rx_config_reg_ack_o;
reg           top_k7_1000basex_pcs_rx_config_reg_ack_toggle_i = 1'd0;
wire          top_k7_1000basex_pcs_rx_config_reg_ack_toggle_o;
reg           top_k7_1000basex_pcs_rx_config_reg_ack_toggle_o_r = 1'd0;
reg     [3:0] top_k7_1000basex_pcs_rx_config_reg_count = 4'd0;
reg    [15:0] top_k7_1000basex_pcs_rx_config_reg_last = 16'd0;
wire          top_k7_1000basex_pcs_seen_valid_ci_i;
wire          top_k7_1000basex_pcs_seen_valid_ci_o;
reg           top_k7_1000basex_pcs_seen_valid_ci_toggle_i = 1'd0;
wire          top_k7_1000basex_pcs_seen_valid_ci_toggle_o;
reg           top_k7_1000basex_pcs_seen_valid_ci_toggle_o_r = 1'd0;
wire          top_k7_1000basex_pcs_sink_sink_first;
wire          top_k7_1000basex_pcs_sink_sink_last;
wire    [7:0] top_k7_1000basex_pcs_sink_sink_payload_data;
wire          top_k7_1000basex_pcs_sink_sink_payload_error;
wire          top_k7_1000basex_pcs_sink_sink_payload_last_be;
wire          top_k7_1000basex_pcs_sink_sink_ready;
wire          top_k7_1000basex_pcs_sink_sink_valid;
wire          top_k7_1000basex_pcs_source_source_first;
wire          top_k7_1000basex_pcs_source_source_last;
wire    [7:0] top_k7_1000basex_pcs_source_source_payload_data;
reg           top_k7_1000basex_pcs_source_source_payload_error = 1'd0;
reg           top_k7_1000basex_pcs_source_source_payload_last_be = 1'd0;
wire          top_k7_1000basex_pcs_source_source_ready;
wire          top_k7_1000basex_pcs_source_source_valid;
reg    [20:0] top_k7_1000basex_pcs_waittimer0_count = 21'd1250000;
wire          top_k7_1000basex_pcs_waittimer0_done;
reg           top_k7_1000basex_pcs_waittimer0_wait = 1'd0;
reg    [20:0] top_k7_1000basex_pcs_waittimer1_count = 21'd1250000;
wire          top_k7_1000basex_pcs_waittimer1_done;
reg           top_k7_1000basex_pcs_waittimer1_wait = 1'd0;
reg    [17:0] top_k7_1000basex_pcs_waittimer2_count = 18'd200000;
wire          top_k7_1000basex_pcs_waittimer2_done;
reg           top_k7_1000basex_pcs_waittimer2_wait = 1'd0;
reg           top_k7_1000basex_phase_half = 1'd0;
reg           top_k7_1000basex_phase_half_rereg = 1'd0;
wire          top_k7_1000basex_pll_lock;
wire          top_k7_1000basex_pll_reset;
wire          top_k7_1000basex_refclk;
reg           top_k7_1000basex_reset = 1'd0;
wire   [19:0] top_k7_1000basex_rx_data0;
reg     [9:0] top_k7_1000basex_rx_data1 = 10'd0;
wire   [19:0] top_k7_1000basex_rx_data_half;
wire          top_k7_1000basex_rx_init_reset;
wire          top_k7_1000basex_rx_mmcm_locked0;
wire          top_k7_1000basex_rx_mmcm_locked1;
reg           top_k7_1000basex_rx_mmcm_power_down = 1'd0;
reg           top_k7_1000basex_rx_mmcm_reset0 = 1'd1;
wire          top_k7_1000basex_rx_mmcm_reset1;
wire          top_k7_1000basex_rx_reset;
wire          top_k7_1000basex_rx_reset_done;
wire          top_k7_1000basex_rxoutclk;
wire          top_k7_1000basex_rxoutclk_rebuffer;
wire          top_k7_1000basex_s7mmcm0_clkin;
wire          top_k7_1000basex_s7mmcm0_clkout0;
wire          top_k7_1000basex_s7mmcm0_clkout1;
wire          top_k7_1000basex_s7mmcm0_clkout_buf0;
wire          top_k7_1000basex_s7mmcm0_clkout_buf1;
wire          top_k7_1000basex_s7mmcm1_clkin;
wire          top_k7_1000basex_s7mmcm1_clkout0;
wire          top_k7_1000basex_s7mmcm1_clkout1;
wire          top_k7_1000basex_s7mmcm1_clkout_buf0;
wire          top_k7_1000basex_s7mmcm1_clkout_buf1;
reg           top_k7_1000basex_toggle_i = 1'd0;
wire          top_k7_1000basex_toggle_o;
reg           top_k7_1000basex_toggle_o_r = 1'd0;
wire   [19:0] top_k7_1000basex_tx_data0;
wire    [9:0] top_k7_1000basex_tx_data1;
reg    [19:0] top_k7_1000basex_tx_data_half = 20'd0;
wire          top_k7_1000basex_tx_init_reset;
wire          top_k7_1000basex_tx_mmcm_locked0;
wire          top_k7_1000basex_tx_mmcm_locked1;
reg           top_k7_1000basex_tx_mmcm_power_down = 1'd0;
reg           top_k7_1000basex_tx_mmcm_reset0 = 1'd1;
wire          top_k7_1000basex_tx_mmcm_reset1;
wire          top_k7_1000basex_tx_reset;
wire          top_k7_1000basex_tx_reset_done;
wire          top_k7_1000basex_txoutclk;
wire          top_k7_1000basex_txoutclk_rebuffer;
reg    [31:0] top_last4 = 32'd0;
reg    [15:0] top_length = 16'd0;
wire          top_link;
wire          top_locked;
wire          top_mac_core_bufferizeendpoints_pipe_valid_sink_first;
wire          top_mac_core_bufferizeendpoints_pipe_valid_sink_last;
wire    [7:0] top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_data;
wire          top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_error;
wire          top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_last_be;
wire          top_mac_core_bufferizeendpoints_pipe_valid_sink_ready;
wire          top_mac_core_bufferizeendpoints_pipe_valid_sink_valid;
reg           top_mac_core_bufferizeendpoints_pipe_valid_source_first = 1'd0;
reg           top_mac_core_bufferizeendpoints_pipe_valid_source_last = 1'd0;
reg     [7:0] top_mac_core_bufferizeendpoints_pipe_valid_source_payload_data = 8'd0;
reg           top_mac_core_bufferizeendpoints_pipe_valid_source_payload_error = 1'd0;
reg           top_mac_core_bufferizeendpoints_pipe_valid_source_payload_last_be = 1'd0;
wire          top_mac_core_bufferizeendpoints_pipe_valid_source_ready;
reg           top_mac_core_bufferizeendpoints_pipe_valid_source_valid = 1'd0;
wire          top_mac_core_bufferizeendpoints_sink_sink_first;
wire          top_mac_core_bufferizeendpoints_sink_sink_last;
wire    [7:0] top_mac_core_bufferizeendpoints_sink_sink_payload_data;
wire          top_mac_core_bufferizeendpoints_sink_sink_payload_error;
wire          top_mac_core_bufferizeendpoints_sink_sink_payload_last_be;
wire          top_mac_core_bufferizeendpoints_sink_sink_ready;
wire          top_mac_core_bufferizeendpoints_sink_sink_valid;
wire          top_mac_core_bufferizeendpoints_source_source_first;
wire          top_mac_core_bufferizeendpoints_source_source_last;
wire    [7:0] top_mac_core_bufferizeendpoints_source_source_payload_data;
wire          top_mac_core_bufferizeendpoints_source_source_payload_error;
wire          top_mac_core_bufferizeendpoints_source_source_payload_last_be;
wire          top_mac_core_bufferizeendpoints_source_source_ready;
wire          top_mac_core_bufferizeendpoints_source_source_valid;
wire   [11:0] top_mac_core_cdc_asyncfifo_din;
wire   [11:0] top_mac_core_cdc_asyncfifo_dout;
wire          top_mac_core_cdc_asyncfifo_re;
wire          top_mac_core_cdc_asyncfifo_readable;
wire          top_mac_core_cdc_asyncfifo_we;
wire          top_mac_core_cdc_asyncfifo_writable;
wire    [5:0] top_mac_core_cdc_consume_wdomain;
reg    [11:0] top_mac_core_cdc_dout = 12'd0;
wire          top_mac_core_cdc_fifo_in_first;
wire          top_mac_core_cdc_fifo_in_last;
wire    [7:0] top_mac_core_cdc_fifo_in_payload_data;
wire          top_mac_core_cdc_fifo_in_payload_error;
wire          top_mac_core_cdc_fifo_in_payload_last_be;
wire          top_mac_core_cdc_fifo_out_first;
wire          top_mac_core_cdc_fifo_out_last;
wire    [7:0] top_mac_core_cdc_fifo_out_payload_data;
wire          top_mac_core_cdc_fifo_out_payload_error;
wire          top_mac_core_cdc_fifo_out_payload_last_be;
wire          top_mac_core_cdc_graycounter0_ce;
reg     [5:0] top_mac_core_cdc_graycounter0_q = 6'd0;
reg     [5:0] top_mac_core_cdc_graycounter0_q_binary = 6'd0;
wire    [5:0] top_mac_core_cdc_graycounter0_q_next;
reg     [5:0] top_mac_core_cdc_graycounter0_q_next_binary = 6'd0;
wire          top_mac_core_cdc_graycounter1_ce;
reg     [5:0] top_mac_core_cdc_graycounter1_q = 6'd0;
reg     [5:0] top_mac_core_cdc_graycounter1_q_binary = 6'd0;
wire    [5:0] top_mac_core_cdc_graycounter1_q_next;
reg     [5:0] top_mac_core_cdc_graycounter1_q_next_binary = 6'd0;
wire    [5:0] top_mac_core_cdc_produce_rdomain;
wire    [4:0] top_mac_core_cdc_rdport_adr;
wire   [11:0] top_mac_core_cdc_rdport_dat_r;
wire          top_mac_core_cdc_re;
reg           top_mac_core_cdc_readable = 1'd0;
wire          top_mac_core_cdc_sink_first;
wire          top_mac_core_cdc_sink_last;
wire    [7:0] top_mac_core_cdc_sink_payload_data;
wire          top_mac_core_cdc_sink_payload_error;
wire          top_mac_core_cdc_sink_payload_last_be;
wire          top_mac_core_cdc_sink_ready;
wire          top_mac_core_cdc_sink_valid;
wire          top_mac_core_cdc_source_first;
wire          top_mac_core_cdc_source_last;
wire    [7:0] top_mac_core_cdc_source_payload_data;
wire          top_mac_core_cdc_source_payload_error;
wire          top_mac_core_cdc_source_payload_last_be;
wire          top_mac_core_cdc_source_ready;
wire          top_mac_core_cdc_source_valid;
wire    [4:0] top_mac_core_cdc_wrport_adr;
wire   [11:0] top_mac_core_cdc_wrport_dat_r;
wire   [11:0] top_mac_core_cdc_wrport_dat_w;
wire          top_mac_core_cdc_wrport_we;
reg    [31:0] top_mac_core_crc_errors_status = 32'd0;
wire          top_mac_core_liteethmaccrc32checker_crc_be;
reg           top_mac_core_liteethmaccrc32checker_crc_ce = 1'd0;
reg    [31:0] top_mac_core_liteethmaccrc32checker_crc_crc_next = 32'd0;
wire   [31:0] top_mac_core_liteethmaccrc32checker_crc_crc_prev;
wire    [7:0] top_mac_core_liteethmaccrc32checker_crc_data0;
wire    [7:0] top_mac_core_liteethmaccrc32checker_crc_data1;
reg           top_mac_core_liteethmaccrc32checker_crc_error0 = 1'd0;
reg           top_mac_core_liteethmaccrc32checker_crc_error1 = 1'd0;
reg           top_mac_core_liteethmaccrc32checker_crc_error1_liteethmac_next_value1 = 1'd0;
reg           top_mac_core_liteethmaccrc32checker_crc_error1_liteethmac_next_value_ce1 = 1'd0;
reg    [31:0] top_mac_core_liteethmaccrc32checker_crc_reg = 32'd4294967295;
reg           top_mac_core_liteethmaccrc32checker_crc_reset = 1'd0;
reg    [31:0] top_mac_core_liteethmaccrc32checker_crc_value = 32'd0;
reg           top_mac_core_liteethmaccrc32checker_error = 1'd0;
wire          top_mac_core_liteethmaccrc32checker_fifo_full;
wire          top_mac_core_liteethmaccrc32checker_fifo_in;
wire          top_mac_core_liteethmaccrc32checker_fifo_out;
reg           top_mac_core_liteethmaccrc32checker_fifo_reset = 1'd0;
reg           top_mac_core_liteethmaccrc32checker_last_be = 1'd0;
reg           top_mac_core_liteethmaccrc32checker_last_be_liteethmac_next_value0 = 1'd0;
reg           top_mac_core_liteethmaccrc32checker_last_be_liteethmac_next_value_ce0 = 1'd0;
wire          top_mac_core_liteethmaccrc32checker_sink_sink_first;
wire          top_mac_core_liteethmaccrc32checker_sink_sink_last;
wire    [7:0] top_mac_core_liteethmaccrc32checker_sink_sink_payload_data;
wire          top_mac_core_liteethmaccrc32checker_sink_sink_payload_error;
wire          top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be;
reg           top_mac_core_liteethmaccrc32checker_sink_sink_ready = 1'd0;
wire          top_mac_core_liteethmaccrc32checker_sink_sink_valid;
wire          top_mac_core_liteethmaccrc32checker_source_source_first;
reg           top_mac_core_liteethmaccrc32checker_source_source_last = 1'd0;
wire    [7:0] top_mac_core_liteethmaccrc32checker_source_source_payload_data;
reg           top_mac_core_liteethmaccrc32checker_source_source_payload_error = 1'd0;
reg           top_mac_core_liteethmaccrc32checker_source_source_payload_last_be = 1'd0;
wire          top_mac_core_liteethmaccrc32checker_source_source_ready;
reg           top_mac_core_liteethmaccrc32checker_source_source_valid = 1'd0;
reg     [2:0] top_mac_core_liteethmaccrc32checker_syncfifo_consume = 3'd0;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_do_read;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_first;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_last;
wire    [7:0] top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_data;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_error;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_last_be;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_first;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_last;
wire    [7:0] top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_data;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_error;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_last_be;
reg     [2:0] top_mac_core_liteethmaccrc32checker_syncfifo_level = 3'd0;
reg     [2:0] top_mac_core_liteethmaccrc32checker_syncfifo_produce = 3'd0;
wire    [2:0] top_mac_core_liteethmaccrc32checker_syncfifo_rdport_adr;
wire   [11:0] top_mac_core_liteethmaccrc32checker_syncfifo_rdport_dat_r;
reg           top_mac_core_liteethmaccrc32checker_syncfifo_replace = 1'd0;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_sink_first;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_sink_last;
wire    [7:0] top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_data;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_error;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_last_be;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_sink_ready;
reg           top_mac_core_liteethmaccrc32checker_syncfifo_sink_valid = 1'd0;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_source_first;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_source_last;
wire    [7:0] top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_data;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_error;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_last_be;
reg           top_mac_core_liteethmaccrc32checker_syncfifo_source_ready = 1'd0;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_source_valid;
wire   [11:0] top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_din;
wire   [11:0] top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_dout;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_re;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_readable;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_we;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_writable;
reg     [2:0] top_mac_core_liteethmaccrc32checker_syncfifo_wrport_adr = 3'd0;
wire   [11:0] top_mac_core_liteethmaccrc32checker_syncfifo_wrport_dat_r;
wire   [11:0] top_mac_core_liteethmaccrc32checker_syncfifo_wrport_dat_w;
wire          top_mac_core_liteethmaccrc32checker_syncfifo_wrport_we;
reg    [31:0] top_mac_core_preamble_errors_status = 32'd0;
wire          top_mac_core_pulsesynchronizer0_i;
wire          top_mac_core_pulsesynchronizer0_o;
reg           top_mac_core_pulsesynchronizer0_toggle_i = 1'd0;
wire          top_mac_core_pulsesynchronizer0_toggle_o;
reg           top_mac_core_pulsesynchronizer0_toggle_o_r = 1'd0;
wire          top_mac_core_pulsesynchronizer1_i;
wire          top_mac_core_pulsesynchronizer1_o;
reg           top_mac_core_pulsesynchronizer1_toggle_i = 1'd0;
wire          top_mac_core_pulsesynchronizer1_toggle_o;
reg           top_mac_core_pulsesynchronizer1_toggle_o_r = 1'd0;
wire          top_mac_core_rx_padding_sink_first;
wire          top_mac_core_rx_padding_sink_last;
wire    [7:0] top_mac_core_rx_padding_sink_payload_data;
wire          top_mac_core_rx_padding_sink_payload_error;
wire          top_mac_core_rx_padding_sink_payload_last_be;
wire          top_mac_core_rx_padding_sink_ready;
wire          top_mac_core_rx_padding_sink_valid;
wire          top_mac_core_rx_padding_source_first;
wire          top_mac_core_rx_padding_source_last;
wire    [7:0] top_mac_core_rx_padding_source_payload_data;
wire          top_mac_core_rx_padding_source_payload_error;
wire          top_mac_core_rx_padding_source_payload_last_be;
wire          top_mac_core_rx_padding_source_ready;
wire          top_mac_core_rx_padding_source_valid;
reg           top_mac_core_rx_preamble_error = 1'd0;
reg    [63:0] top_mac_core_rx_preamble_preamble = 64'd15372286728091293013;
wire          top_mac_core_rx_preamble_sink_first;
wire          top_mac_core_rx_preamble_sink_last;
wire    [7:0] top_mac_core_rx_preamble_sink_payload_data;
wire          top_mac_core_rx_preamble_sink_payload_error;
wire          top_mac_core_rx_preamble_sink_payload_last_be;
reg           top_mac_core_rx_preamble_sink_ready = 1'd0;
wire          top_mac_core_rx_preamble_sink_valid;
reg           top_mac_core_rx_preamble_source_first = 1'd0;
reg           top_mac_core_rx_preamble_source_last = 1'd0;
wire    [7:0] top_mac_core_rx_preamble_source_payload_data;
reg           top_mac_core_rx_preamble_source_payload_error = 1'd0;
wire          top_mac_core_rx_preamble_source_payload_last_be;
wire          top_mac_core_rx_preamble_source_ready;
reg           top_mac_core_rx_preamble_source_valid = 1'd0;
wire          top_mac_core_sink_first;
wire          top_mac_core_sink_last;
wire    [7:0] top_mac_core_sink_payload_data;
wire          top_mac_core_sink_payload_error;
wire          top_mac_core_sink_payload_last_be;
wire          top_mac_core_sink_ready;
wire          top_mac_core_sink_sink_first;
wire          top_mac_core_sink_sink_last;
wire    [7:0] top_mac_core_sink_sink_payload_data;
wire          top_mac_core_sink_sink_payload_error;
wire          top_mac_core_sink_sink_payload_last_be;
wire          top_mac_core_sink_sink_ready;
wire          top_mac_core_sink_sink_valid;
wire          top_mac_core_sink_valid;
wire          top_mac_core_source_first;
wire          top_mac_core_source_last;
wire    [7:0] top_mac_core_source_payload_data;
wire          top_mac_core_source_payload_error;
wire          top_mac_core_source_payload_last_be;
wire          top_mac_core_source_ready;
wire          top_mac_core_source_source_first;
wire          top_mac_core_source_source_last;
wire    [7:0] top_mac_core_source_source_payload_data;
wire          top_mac_core_source_source_payload_error;
wire          top_mac_core_source_source_payload_last_be;
wire          top_mac_core_source_source_ready;
wire          top_mac_core_source_source_valid;
wire          top_mac_core_source_valid;
wire   [11:0] top_mac_core_tx_cdc_cdc_asyncfifo_din;
wire   [11:0] top_mac_core_tx_cdc_cdc_asyncfifo_dout;
wire          top_mac_core_tx_cdc_cdc_asyncfifo_re;
wire          top_mac_core_tx_cdc_cdc_asyncfifo_readable;
wire          top_mac_core_tx_cdc_cdc_asyncfifo_we;
wire          top_mac_core_tx_cdc_cdc_asyncfifo_writable;
wire    [5:0] top_mac_core_tx_cdc_cdc_consume_wdomain;
reg    [11:0] top_mac_core_tx_cdc_cdc_dout = 12'd0;
wire          top_mac_core_tx_cdc_cdc_fifo_in_first;
wire          top_mac_core_tx_cdc_cdc_fifo_in_last;
wire    [7:0] top_mac_core_tx_cdc_cdc_fifo_in_payload_data;
wire          top_mac_core_tx_cdc_cdc_fifo_in_payload_error;
wire          top_mac_core_tx_cdc_cdc_fifo_in_payload_last_be;
wire          top_mac_core_tx_cdc_cdc_fifo_out_first;
wire          top_mac_core_tx_cdc_cdc_fifo_out_last;
wire    [7:0] top_mac_core_tx_cdc_cdc_fifo_out_payload_data;
wire          top_mac_core_tx_cdc_cdc_fifo_out_payload_error;
wire          top_mac_core_tx_cdc_cdc_fifo_out_payload_last_be;
wire          top_mac_core_tx_cdc_cdc_graycounter0_ce;
reg     [5:0] top_mac_core_tx_cdc_cdc_graycounter0_q = 6'd0;
reg     [5:0] top_mac_core_tx_cdc_cdc_graycounter0_q_binary = 6'd0;
wire    [5:0] top_mac_core_tx_cdc_cdc_graycounter0_q_next;
reg     [5:0] top_mac_core_tx_cdc_cdc_graycounter0_q_next_binary = 6'd0;
wire          top_mac_core_tx_cdc_cdc_graycounter1_ce;
reg     [5:0] top_mac_core_tx_cdc_cdc_graycounter1_q = 6'd0;
reg     [5:0] top_mac_core_tx_cdc_cdc_graycounter1_q_binary = 6'd0;
wire    [5:0] top_mac_core_tx_cdc_cdc_graycounter1_q_next;
reg     [5:0] top_mac_core_tx_cdc_cdc_graycounter1_q_next_binary = 6'd0;
wire    [5:0] top_mac_core_tx_cdc_cdc_produce_rdomain;
wire    [4:0] top_mac_core_tx_cdc_cdc_rdport_adr;
wire   [11:0] top_mac_core_tx_cdc_cdc_rdport_dat_r;
wire          top_mac_core_tx_cdc_cdc_re;
reg           top_mac_core_tx_cdc_cdc_readable = 1'd0;
wire          top_mac_core_tx_cdc_cdc_sink_first;
wire          top_mac_core_tx_cdc_cdc_sink_last;
wire    [7:0] top_mac_core_tx_cdc_cdc_sink_payload_data;
wire          top_mac_core_tx_cdc_cdc_sink_payload_error;
wire          top_mac_core_tx_cdc_cdc_sink_payload_last_be;
wire          top_mac_core_tx_cdc_cdc_sink_ready;
wire          top_mac_core_tx_cdc_cdc_sink_valid;
wire          top_mac_core_tx_cdc_cdc_source_first;
wire          top_mac_core_tx_cdc_cdc_source_last;
wire    [7:0] top_mac_core_tx_cdc_cdc_source_payload_data;
wire          top_mac_core_tx_cdc_cdc_source_payload_error;
wire          top_mac_core_tx_cdc_cdc_source_payload_last_be;
wire          top_mac_core_tx_cdc_cdc_source_ready;
wire          top_mac_core_tx_cdc_cdc_source_valid;
wire    [4:0] top_mac_core_tx_cdc_cdc_wrport_adr;
wire   [11:0] top_mac_core_tx_cdc_cdc_wrport_dat_r;
wire   [11:0] top_mac_core_tx_cdc_cdc_wrport_dat_w;
wire          top_mac_core_tx_cdc_cdc_wrport_we;
wire          top_mac_core_tx_cdc_sink_sink_first;
wire          top_mac_core_tx_cdc_sink_sink_last;
wire    [7:0] top_mac_core_tx_cdc_sink_sink_payload_data;
wire          top_mac_core_tx_cdc_sink_sink_payload_error;
wire          top_mac_core_tx_cdc_sink_sink_payload_last_be;
wire          top_mac_core_tx_cdc_sink_sink_ready;
wire          top_mac_core_tx_cdc_sink_sink_valid;
wire          top_mac_core_tx_cdc_source_source_first;
wire          top_mac_core_tx_cdc_source_source_last;
wire    [7:0] top_mac_core_tx_cdc_source_source_payload_data;
wire          top_mac_core_tx_cdc_source_source_payload_error;
wire          top_mac_core_tx_cdc_source_source_payload_last_be;
wire          top_mac_core_tx_cdc_source_source_ready;
wire          top_mac_core_tx_cdc_source_source_valid;
wire          top_mac_core_tx_crc_be;
reg           top_mac_core_tx_crc_ce = 1'd0;
reg     [1:0] top_mac_core_tx_crc_cnt = 2'd3;
wire          top_mac_core_tx_crc_cnt_done;
reg    [31:0] top_mac_core_tx_crc_crc_next = 32'd0;
reg    [31:0] top_mac_core_tx_crc_crc_packet = 32'd0;
reg    [31:0] top_mac_core_tx_crc_crc_packet_liteethmac_clockdomainsrenamer1_next_value0 = 32'd0;
reg           top_mac_core_tx_crc_crc_packet_liteethmac_clockdomainsrenamer1_next_value_ce0 = 1'd0;
wire   [31:0] top_mac_core_tx_crc_crc_prev;
wire    [7:0] top_mac_core_tx_crc_data0;
wire    [7:0] top_mac_core_tx_crc_data1;
reg           top_mac_core_tx_crc_error = 1'd0;
reg           top_mac_core_tx_crc_is_ongoing0 = 1'd0;
reg           top_mac_core_tx_crc_is_ongoing1 = 1'd0;
reg           top_mac_core_tx_crc_last_be = 1'd0;
reg           top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value1 = 1'd0;
reg           top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value_ce1 = 1'd0;
wire          top_mac_core_tx_crc_pipe_valid_sink_first;
wire          top_mac_core_tx_crc_pipe_valid_sink_last;
wire    [7:0] top_mac_core_tx_crc_pipe_valid_sink_payload_data;
wire          top_mac_core_tx_crc_pipe_valid_sink_payload_error;
wire          top_mac_core_tx_crc_pipe_valid_sink_payload_last_be;
wire          top_mac_core_tx_crc_pipe_valid_sink_ready;
wire          top_mac_core_tx_crc_pipe_valid_sink_valid;
reg           top_mac_core_tx_crc_pipe_valid_source_first = 1'd0;
reg           top_mac_core_tx_crc_pipe_valid_source_last = 1'd0;
reg     [7:0] top_mac_core_tx_crc_pipe_valid_source_payload_data = 8'd0;
reg           top_mac_core_tx_crc_pipe_valid_source_payload_error = 1'd0;
reg           top_mac_core_tx_crc_pipe_valid_source_payload_last_be = 1'd0;
wire          top_mac_core_tx_crc_pipe_valid_source_ready;
reg           top_mac_core_tx_crc_pipe_valid_source_valid = 1'd0;
reg    [31:0] top_mac_core_tx_crc_reg = 32'd4294967295;
reg           top_mac_core_tx_crc_reset = 1'd0;
wire          top_mac_core_tx_crc_sink_first;
wire          top_mac_core_tx_crc_sink_last;
wire    [7:0] top_mac_core_tx_crc_sink_payload_data;
wire          top_mac_core_tx_crc_sink_payload_error;
wire          top_mac_core_tx_crc_sink_payload_last_be;
reg           top_mac_core_tx_crc_sink_ready = 1'd0;
wire          top_mac_core_tx_crc_sink_sink_first;
wire          top_mac_core_tx_crc_sink_sink_last;
wire    [7:0] top_mac_core_tx_crc_sink_sink_payload_data;
wire          top_mac_core_tx_crc_sink_sink_payload_error;
wire          top_mac_core_tx_crc_sink_sink_payload_last_be;
wire          top_mac_core_tx_crc_sink_sink_ready;
wire          top_mac_core_tx_crc_sink_sink_valid;
wire          top_mac_core_tx_crc_sink_valid;
reg           top_mac_core_tx_crc_source_first = 1'd0;
reg           top_mac_core_tx_crc_source_last = 1'd0;
reg     [7:0] top_mac_core_tx_crc_source_payload_data = 8'd0;
reg           top_mac_core_tx_crc_source_payload_error = 1'd0;
reg           top_mac_core_tx_crc_source_payload_last_be = 1'd0;
wire          top_mac_core_tx_crc_source_ready;
wire          top_mac_core_tx_crc_source_source_first;
wire          top_mac_core_tx_crc_source_source_last;
wire    [7:0] top_mac_core_tx_crc_source_source_payload_data;
wire          top_mac_core_tx_crc_source_source_payload_error;
wire          top_mac_core_tx_crc_source_source_payload_last_be;
wire          top_mac_core_tx_crc_source_source_ready;
wire          top_mac_core_tx_crc_source_source_valid;
reg           top_mac_core_tx_crc_source_valid = 1'd0;
reg    [31:0] top_mac_core_tx_crc_value = 32'd0;
reg     [3:0] top_mac_core_tx_gap_counter = 4'd0;
reg     [3:0] top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value = 4'd0;
reg           top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value_ce = 1'd0;
wire          top_mac_core_tx_gap_sink_first;
wire          top_mac_core_tx_gap_sink_last;
wire    [7:0] top_mac_core_tx_gap_sink_payload_data;
wire          top_mac_core_tx_gap_sink_payload_error;
wire          top_mac_core_tx_gap_sink_payload_last_be;
reg           top_mac_core_tx_gap_sink_ready = 1'd0;
wire          top_mac_core_tx_gap_sink_valid;
reg           top_mac_core_tx_gap_source_first = 1'd0;
reg           top_mac_core_tx_gap_source_last = 1'd0;
reg     [7:0] top_mac_core_tx_gap_source_payload_data = 8'd0;
reg           top_mac_core_tx_gap_source_payload_error = 1'd0;
reg           top_mac_core_tx_gap_source_payload_last_be = 1'd0;
wire          top_mac_core_tx_gap_source_ready;
reg           top_mac_core_tx_gap_source_valid = 1'd0;
reg    [15:0] top_mac_core_tx_padding_counter = 16'd0;
wire          top_mac_core_tx_padding_counter_done;
reg    [15:0] top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value = 16'd0;
reg           top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value_ce = 1'd0;
wire          top_mac_core_tx_padding_sink_first;
wire          top_mac_core_tx_padding_sink_last;
wire    [7:0] top_mac_core_tx_padding_sink_payload_data;
wire          top_mac_core_tx_padding_sink_payload_error;
wire          top_mac_core_tx_padding_sink_payload_last_be;
reg           top_mac_core_tx_padding_sink_ready = 1'd0;
wire          top_mac_core_tx_padding_sink_valid;
reg           top_mac_core_tx_padding_source_first = 1'd0;
reg           top_mac_core_tx_padding_source_last = 1'd0;
reg     [7:0] top_mac_core_tx_padding_source_payload_data = 8'd0;
reg           top_mac_core_tx_padding_source_payload_error = 1'd0;
reg           top_mac_core_tx_padding_source_payload_last_be = 1'd0;
wire          top_mac_core_tx_padding_source_ready;
reg           top_mac_core_tx_padding_source_valid = 1'd0;
reg     [2:0] top_mac_core_tx_preamble_count = 3'd0;
reg     [2:0] top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value = 3'd0;
reg           top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value_ce = 1'd0;
reg    [63:0] top_mac_core_tx_preamble_preamble = 64'd15372286728091293013;
wire          top_mac_core_tx_preamble_sink_first;
wire          top_mac_core_tx_preamble_sink_last;
wire    [7:0] top_mac_core_tx_preamble_sink_payload_data;
wire          top_mac_core_tx_preamble_sink_payload_error;
wire          top_mac_core_tx_preamble_sink_payload_last_be;
reg           top_mac_core_tx_preamble_sink_ready = 1'd0;
wire          top_mac_core_tx_preamble_sink_valid;
reg           top_mac_core_tx_preamble_source_first = 1'd0;
reg           top_mac_core_tx_preamble_source_last = 1'd0;
reg     [7:0] top_mac_core_tx_preamble_source_payload_data = 8'd0;
reg           top_mac_core_tx_preamble_source_payload_error = 1'd0;
wire          top_mac_core_tx_preamble_source_payload_last_be;
wire          top_mac_core_tx_preamble_source_ready;
reg           top_mac_core_tx_preamble_source_valid = 1'd0;
wire          top_mac_crossbar_sink_first;
wire          top_mac_crossbar_sink_last;
wire    [7:0] top_mac_crossbar_sink_payload_data;
wire          top_mac_crossbar_sink_payload_error;
wire   [15:0] top_mac_crossbar_sink_payload_ethernet_type;
wire          top_mac_crossbar_sink_payload_last_be;
wire   [47:0] top_mac_crossbar_sink_payload_sender_mac;
wire   [47:0] top_mac_crossbar_sink_payload_target_mac;
reg           top_mac_crossbar_sink_ready = 1'd0;
wire          top_mac_crossbar_sink_valid;
reg           top_mac_crossbar_source_first = 1'd0;
reg           top_mac_crossbar_source_last = 1'd0;
reg     [7:0] top_mac_crossbar_source_payload_data = 8'd0;
reg           top_mac_crossbar_source_payload_error = 1'd0;
reg    [15:0] top_mac_crossbar_source_payload_ethernet_type = 16'd0;
reg           top_mac_crossbar_source_payload_last_be = 1'd0;
reg    [47:0] top_mac_crossbar_source_payload_sender_mac = 48'd0;
reg    [47:0] top_mac_crossbar_source_payload_target_mac = 48'd0;
wire          top_mac_crossbar_source_ready;
reg           top_mac_crossbar_source_valid = 1'd0;
reg     [3:0] top_mac_depacketizer_count = 4'd0;
reg     [3:0] top_mac_depacketizer_count_liteethmac_fsm0_next_value2 = 4'd0;
reg           top_mac_depacketizer_count_liteethmac_fsm0_next_value_ce2 = 1'd0;
reg           top_mac_depacketizer_delayed_last_be = 1'd0;
reg           top_mac_depacketizer_delayed_last_be_liteethmac_fsm1_next_value1 = 1'd0;
reg           top_mac_depacketizer_delayed_last_be_liteethmac_fsm1_next_value_ce1 = 1'd0;
reg           top_mac_depacketizer_fsm_from_idle = 1'd0;
reg           top_mac_depacketizer_fsm_from_idle_liteethmac_fsm0_next_value3 = 1'd0;
reg           top_mac_depacketizer_fsm_from_idle_liteethmac_fsm0_next_value_ce3 = 1'd0;
wire  [111:0] top_mac_depacketizer_header;
wire          top_mac_depacketizer_is_in_copy;
reg           top_mac_depacketizer_is_ongoing0 = 1'd0;
reg           top_mac_depacketizer_is_ongoing1 = 1'd0;
reg           top_mac_depacketizer_is_ongoing2 = 1'd0;
reg           top_mac_depacketizer_is_ongoing3 = 1'd0;
wire          top_mac_depacketizer_new_last_be;
reg           top_mac_depacketizer_sink_d_last = 1'd0;
wire          top_mac_depacketizer_sink_first;
wire          top_mac_depacketizer_sink_last;
wire          top_mac_depacketizer_sink_last_be;
wire    [7:0] top_mac_depacketizer_sink_payload_data;
wire          top_mac_depacketizer_sink_payload_error;
wire          top_mac_depacketizer_sink_payload_last_be;
reg           top_mac_depacketizer_sink_ready = 1'd0;
wire          top_mac_depacketizer_sink_valid;
reg           top_mac_depacketizer_source_first = 1'd0;
reg           top_mac_depacketizer_source_last = 1'd0;
reg           top_mac_depacketizer_source_last_a = 1'd0;
reg           top_mac_depacketizer_source_last_b = 1'd0;
reg           top_mac_depacketizer_source_last_s = 1'd0;
reg     [7:0] top_mac_depacketizer_source_payload_data = 8'd0;
wire          top_mac_depacketizer_source_payload_error;
wire   [15:0] top_mac_depacketizer_source_payload_ethernet_type;
reg           top_mac_depacketizer_source_payload_last_be = 1'd0;
wire   [47:0] top_mac_depacketizer_source_payload_sender_mac;
wire   [47:0] top_mac_depacketizer_source_payload_target_mac;
wire          top_mac_depacketizer_source_ready;
reg           top_mac_depacketizer_source_valid = 1'd0;
reg   [111:0] top_mac_depacketizer_sr = 112'd0;
reg           top_mac_depacketizer_sr_shift = 1'd0;
reg           top_mac_depacketizer_sr_shift_leftover = 1'd0;
reg           top_mac_depacketizer_was_in_copy = 1'd0;
reg     [3:0] top_mac_packetizer_count = 4'd0;
reg     [3:0] top_mac_packetizer_count_liteethmac_fsm0_next_value0 = 4'd0;
reg           top_mac_packetizer_count_liteethmac_fsm0_next_value_ce0 = 1'd0;
reg           top_mac_packetizer_delayed_last_be = 1'd0;
reg           top_mac_packetizer_delayed_last_be_liteethmac_fsm1_next_value0 = 1'd0;
reg           top_mac_packetizer_delayed_last_be_liteethmac_fsm1_next_value_ce0 = 1'd0;
reg           top_mac_packetizer_fsm_from_idle = 1'd0;
reg           top_mac_packetizer_fsm_from_idle_liteethmac_fsm0_next_value1 = 1'd0;
reg           top_mac_packetizer_fsm_from_idle_liteethmac_fsm0_next_value_ce1 = 1'd0;
reg   [111:0] top_mac_packetizer_header = 112'd0;
wire          top_mac_packetizer_in_data_copy;
reg           top_mac_packetizer_is_ongoing0 = 1'd0;
reg           top_mac_packetizer_is_ongoing1 = 1'd0;
reg           top_mac_packetizer_is_ongoing2 = 1'd0;
wire          top_mac_packetizer_new_last_be;
wire          top_mac_packetizer_sink_first;
wire          top_mac_packetizer_sink_last;
wire          top_mac_packetizer_sink_last_be;
wire    [7:0] top_mac_packetizer_sink_payload_data;
wire          top_mac_packetizer_sink_payload_error;
wire   [15:0] top_mac_packetizer_sink_payload_ethernet_type;
wire          top_mac_packetizer_sink_payload_last_be;
wire   [47:0] top_mac_packetizer_sink_payload_sender_mac;
wire   [47:0] top_mac_packetizer_sink_payload_target_mac;
reg           top_mac_packetizer_sink_ready = 1'd0;
wire          top_mac_packetizer_sink_valid;
reg           top_mac_packetizer_source_first = 1'd0;
reg           top_mac_packetizer_source_last = 1'd0;
reg           top_mac_packetizer_source_last_a = 1'd0;
reg           top_mac_packetizer_source_last_b = 1'd0;
reg           top_mac_packetizer_source_last_s = 1'd0;
reg     [7:0] top_mac_packetizer_source_payload_data = 8'd0;
wire          top_mac_packetizer_source_payload_error;
reg           top_mac_packetizer_source_payload_last_be = 1'd0;
wire          top_mac_packetizer_source_ready;
reg           top_mac_packetizer_source_valid = 1'd0;
reg   [111:0] top_mac_packetizer_sr = 112'd0;
reg           top_mac_packetizer_sr_load = 1'd0;
reg           top_mac_packetizer_sr_shift = 1'd0;
reg    [15:0] top_nbytes = 16'd0;
reg    [31:0] top_payload = 32'd0;
reg           top_power_down = 1'd0;
reg           top_reset = 1'd0;
wire          top_rx_cdc_sink_first;
wire          top_rx_cdc_sink_last;
wire   [15:0] top_rx_cdc_sink_param_dst_port;
wire   [31:0] top_rx_cdc_sink_param_ip_address;
wire   [15:0] top_rx_cdc_sink_param_length;
wire   [15:0] top_rx_cdc_sink_param_src_port;
wire    [7:0] top_rx_cdc_sink_payload_data;
wire          top_rx_cdc_sink_payload_error;
wire          top_rx_cdc_sink_payload_last_be;
wire          top_rx_cdc_sink_ready;
wire          top_rx_cdc_sink_valid;
wire          top_rx_cdc_source_first;
wire          top_rx_cdc_source_last;
wire   [15:0] top_rx_cdc_source_param_dst_port;
wire   [31:0] top_rx_cdc_source_param_ip_address;
wire   [15:0] top_rx_cdc_source_param_length;
wire   [15:0] top_rx_cdc_source_param_src_port;
wire    [7:0] top_rx_cdc_source_payload_data;
wire          top_rx_cdc_source_payload_error;
wire          top_rx_cdc_source_payload_last_be;
wire          top_rx_cdc_source_ready;
wire          top_rx_cdc_source_valid;
wire          top_rx_converter_converter_sink_first;
wire          top_rx_converter_converter_sink_last;
wire    [9:0] top_rx_converter_converter_sink_payload_data;
wire          top_rx_converter_converter_sink_ready;
wire          top_rx_converter_converter_sink_valid;
wire          top_rx_converter_converter_source_first;
wire          top_rx_converter_converter_source_last;
wire    [9:0] top_rx_converter_converter_source_payload_data;
wire          top_rx_converter_converter_source_payload_valid_token_count;
wire          top_rx_converter_converter_source_ready;
wire          top_rx_converter_converter_source_valid;
wire          top_rx_converter_sink_first;
wire          top_rx_converter_sink_last;
wire   [15:0] top_rx_converter_sink_param_dst_port;
wire   [31:0] top_rx_converter_sink_param_ip_address;
wire   [15:0] top_rx_converter_sink_param_length;
wire   [15:0] top_rx_converter_sink_param_src_port;
wire    [7:0] top_rx_converter_sink_payload_data;
wire          top_rx_converter_sink_payload_error;
wire          top_rx_converter_sink_payload_last_be;
wire          top_rx_converter_sink_ready;
wire          top_rx_converter_sink_valid;
wire          top_rx_converter_source_first;
wire          top_rx_converter_source_last;
wire   [15:0] top_rx_converter_source_param_dst_port;
wire   [31:0] top_rx_converter_source_param_ip_address;
wire   [15:0] top_rx_converter_source_param_length;
wire   [15:0] top_rx_converter_source_param_src_port;
wire    [7:0] top_rx_converter_source_payload_data;
wire          top_rx_converter_source_payload_error;
wire          top_rx_converter_source_payload_last_be;
wire          top_rx_converter_source_ready;
wire          top_rx_converter_source_source_first;
wire          top_rx_converter_source_source_last;
wire    [9:0] top_rx_converter_source_source_payload_data;
wire          top_rx_converter_source_source_ready;
wire          top_rx_converter_source_source_valid;
wire          top_rx_converter_source_valid;
reg    [15:0] top_rx_count = 16'd0;
reg    [15:0] top_rx_count_liteethudp_next_value = 16'd0;
reg           top_rx_count_liteethudp_next_value_ce = 1'd0;
reg     [2:0] top_rx_depacketizer_count = 3'd0;
reg     [2:0] top_rx_depacketizer_count_liteethudp_fsm0_next_value2 = 3'd0;
reg           top_rx_depacketizer_count_liteethudp_fsm0_next_value_ce2 = 1'd0;
reg           top_rx_depacketizer_delayed_last_be = 1'd0;
reg           top_rx_depacketizer_delayed_last_be_liteethudp_fsm1_next_value1 = 1'd0;
reg           top_rx_depacketizer_delayed_last_be_liteethudp_fsm1_next_value_ce1 = 1'd0;
reg           top_rx_depacketizer_fsm_from_idle = 1'd0;
reg           top_rx_depacketizer_fsm_from_idle_liteethudp_fsm0_next_value3 = 1'd0;
reg           top_rx_depacketizer_fsm_from_idle_liteethudp_fsm0_next_value_ce3 = 1'd0;
wire   [63:0] top_rx_depacketizer_header;
wire          top_rx_depacketizer_is_in_copy;
reg           top_rx_depacketizer_is_ongoing0 = 1'd0;
reg           top_rx_depacketizer_is_ongoing1 = 1'd0;
reg           top_rx_depacketizer_is_ongoing2 = 1'd0;
reg           top_rx_depacketizer_is_ongoing3 = 1'd0;
wire          top_rx_depacketizer_new_last_be;
reg           top_rx_depacketizer_sink_d_last = 1'd0;
wire          top_rx_depacketizer_sink_first;
wire          top_rx_depacketizer_sink_last;
wire          top_rx_depacketizer_sink_last_be;
wire   [31:0] top_rx_depacketizer_sink_param_ip_address;
wire   [15:0] top_rx_depacketizer_sink_param_length;
wire    [7:0] top_rx_depacketizer_sink_param_protocol;
wire    [7:0] top_rx_depacketizer_sink_payload_data;
wire          top_rx_depacketizer_sink_payload_error;
wire          top_rx_depacketizer_sink_payload_last_be;
reg           top_rx_depacketizer_sink_ready = 1'd0;
wire          top_rx_depacketizer_sink_valid;
reg           top_rx_depacketizer_source_last = 1'd0;
reg           top_rx_depacketizer_source_last_a = 1'd0;
reg           top_rx_depacketizer_source_last_b = 1'd0;
reg           top_rx_depacketizer_source_last_s = 1'd0;
wire   [15:0] top_rx_depacketizer_source_param_checksum;
wire   [15:0] top_rx_depacketizer_source_param_dst_port;
wire   [15:0] top_rx_depacketizer_source_param_length;
wire   [15:0] top_rx_depacketizer_source_param_src_port;
reg     [7:0] top_rx_depacketizer_source_payload_data = 8'd0;
wire          top_rx_depacketizer_source_payload_error;
reg           top_rx_depacketizer_source_payload_last_be = 1'd0;
reg           top_rx_depacketizer_source_ready = 1'd0;
reg           top_rx_depacketizer_source_valid = 1'd0;
reg    [63:0] top_rx_depacketizer_sr = 64'd0;
reg           top_rx_depacketizer_sr_shift = 1'd0;
reg           top_rx_depacketizer_sr_shift_leftover = 1'd0;
reg           top_rx_depacketizer_was_in_copy = 1'd0;
wire          top_rx_sink_sink_first;
wire          top_rx_sink_sink_last;
wire   [31:0] top_rx_sink_sink_param_ip_address;
wire   [15:0] top_rx_sink_sink_param_length;
wire    [7:0] top_rx_sink_sink_param_protocol;
wire    [7:0] top_rx_sink_sink_payload_data;
wire          top_rx_sink_sink_payload_error;
wire          top_rx_sink_sink_payload_last_be;
wire          top_rx_sink_sink_ready;
wire          top_rx_sink_sink_valid;
reg           top_rx_source_source_first = 1'd0;
reg           top_rx_source_source_last = 1'd0;
wire   [15:0] top_rx_source_source_param_dst_port;
wire   [31:0] top_rx_source_source_param_ip_address;
wire   [15:0] top_rx_source_source_param_length;
wire   [15:0] top_rx_source_source_param_src_port;
wire    [7:0] top_rx_source_source_payload_data;
wire          top_rx_source_source_payload_error;
reg           top_rx_source_source_payload_last_be = 1'd0;
wire          top_rx_source_source_ready;
reg           top_rx_source_source_valid = 1'd0;
reg   [135:0] top_sr = 136'd0;
wire  [135:0] top_status;
reg   [135:0] top_sync1 = 136'd0;
reg   [135:0] top_sync2 = 136'd0;
wire          top_tx_cdc_sink_first;
wire          top_tx_cdc_sink_last;
wire   [15:0] top_tx_cdc_sink_param_dst_port;
wire   [31:0] top_tx_cdc_sink_param_ip_address;
wire   [15:0] top_tx_cdc_sink_param_length;
wire   [15:0] top_tx_cdc_sink_param_src_port;
wire    [7:0] top_tx_cdc_sink_payload_data;
wire          top_tx_cdc_sink_payload_error;
wire          top_tx_cdc_sink_payload_last_be;
wire          top_tx_cdc_sink_ready;
wire          top_tx_cdc_sink_valid;
wire          top_tx_cdc_source_first;
wire          top_tx_cdc_source_last;
wire   [15:0] top_tx_cdc_source_param_dst_port;
wire   [31:0] top_tx_cdc_source_param_ip_address;
wire   [15:0] top_tx_cdc_source_param_length;
wire   [15:0] top_tx_cdc_source_param_src_port;
wire    [7:0] top_tx_cdc_source_payload_data;
wire          top_tx_cdc_source_payload_error;
wire          top_tx_cdc_source_payload_last_be;
wire          top_tx_cdc_source_ready;
wire          top_tx_cdc_source_valid;
wire          top_tx_converter_converter_sink_first;
wire          top_tx_converter_converter_sink_last;
wire    [9:0] top_tx_converter_converter_sink_payload_data;
wire          top_tx_converter_converter_sink_ready;
wire          top_tx_converter_converter_sink_valid;
wire          top_tx_converter_converter_source_first;
wire          top_tx_converter_converter_source_last;
wire    [9:0] top_tx_converter_converter_source_payload_data;
wire          top_tx_converter_converter_source_payload_valid_token_count;
wire          top_tx_converter_converter_source_ready;
wire          top_tx_converter_converter_source_valid;
wire          top_tx_converter_sink_first;
wire          top_tx_converter_sink_last;
wire   [15:0] top_tx_converter_sink_param_dst_port;
wire   [31:0] top_tx_converter_sink_param_ip_address;
wire   [15:0] top_tx_converter_sink_param_length;
wire   [15:0] top_tx_converter_sink_param_src_port;
wire    [7:0] top_tx_converter_sink_payload_data;
wire          top_tx_converter_sink_payload_error;
wire          top_tx_converter_sink_payload_last_be;
wire          top_tx_converter_sink_ready;
wire          top_tx_converter_sink_valid;
wire          top_tx_converter_source_first;
wire          top_tx_converter_source_last;
wire   [15:0] top_tx_converter_source_param_dst_port;
wire   [31:0] top_tx_converter_source_param_ip_address;
wire   [15:0] top_tx_converter_source_param_length;
wire   [15:0] top_tx_converter_source_param_src_port;
wire    [7:0] top_tx_converter_source_payload_data;
wire          top_tx_converter_source_payload_error;
wire          top_tx_converter_source_payload_last_be;
wire          top_tx_converter_source_ready;
wire          top_tx_converter_source_source_first;
wire          top_tx_converter_source_source_last;
wire    [9:0] top_tx_converter_source_source_payload_data;
wire          top_tx_converter_source_source_ready;
wire          top_tx_converter_source_source_valid;
wire          top_tx_converter_source_valid;
reg     [2:0] top_tx_packetizer_count = 3'd0;
reg     [2:0] top_tx_packetizer_count_liteethudp_fsm0_next_value0 = 3'd0;
reg           top_tx_packetizer_count_liteethudp_fsm0_next_value_ce0 = 1'd0;
reg           top_tx_packetizer_delayed_last_be = 1'd0;
reg           top_tx_packetizer_delayed_last_be_liteethudp_fsm1_next_value0 = 1'd0;
reg           top_tx_packetizer_delayed_last_be_liteethudp_fsm1_next_value_ce0 = 1'd0;
reg           top_tx_packetizer_fsm_from_idle = 1'd0;
reg           top_tx_packetizer_fsm_from_idle_liteethudp_fsm0_next_value1 = 1'd0;
reg           top_tx_packetizer_fsm_from_idle_liteethudp_fsm0_next_value_ce1 = 1'd0;
reg    [63:0] top_tx_packetizer_header = 64'd0;
wire          top_tx_packetizer_in_data_copy;
reg           top_tx_packetizer_is_ongoing0 = 1'd0;
reg           top_tx_packetizer_is_ongoing1 = 1'd0;
reg           top_tx_packetizer_is_ongoing2 = 1'd0;
wire          top_tx_packetizer_new_last_be;
wire          top_tx_packetizer_sink_last;
wire          top_tx_packetizer_sink_last_be;
wire   [15:0] top_tx_packetizer_sink_param_checksum;
wire   [15:0] top_tx_packetizer_sink_param_dst_port;
wire   [15:0] top_tx_packetizer_sink_param_length;
wire   [15:0] top_tx_packetizer_sink_param_src_port;
wire    [7:0] top_tx_packetizer_sink_payload_data;
reg           top_tx_packetizer_sink_payload_error = 1'd0;
wire          top_tx_packetizer_sink_payload_last_be;
reg           top_tx_packetizer_sink_ready = 1'd0;
wire          top_tx_packetizer_sink_valid;
reg           top_tx_packetizer_source_first = 1'd0;
reg           top_tx_packetizer_source_last = 1'd0;
reg           top_tx_packetizer_source_last_a = 1'd0;
reg           top_tx_packetizer_source_last_b = 1'd0;
reg           top_tx_packetizer_source_last_s = 1'd0;
reg    [31:0] top_tx_packetizer_source_param_ip_address = 32'd0;
reg    [15:0] top_tx_packetizer_source_param_length = 16'd0;
reg     [7:0] top_tx_packetizer_source_param_protocol = 8'd0;
reg     [7:0] top_tx_packetizer_source_payload_data = 8'd0;
wire          top_tx_packetizer_source_payload_error;
reg           top_tx_packetizer_source_payload_last_be = 1'd0;
reg           top_tx_packetizer_source_ready = 1'd0;
reg           top_tx_packetizer_source_valid = 1'd0;
reg    [63:0] top_tx_packetizer_sr = 64'd0;
reg           top_tx_packetizer_sr_load = 1'd0;
reg           top_tx_packetizer_sr_shift = 1'd0;
wire          top_tx_sink_sink_first;
wire          top_tx_sink_sink_last;
wire   [15:0] top_tx_sink_sink_param_dst_port;
wire   [31:0] top_tx_sink_sink_param_ip_address;
wire   [15:0] top_tx_sink_sink_param_length;
wire   [15:0] top_tx_sink_sink_param_src_port;
wire    [7:0] top_tx_sink_sink_payload_data;
wire          top_tx_sink_sink_payload_error;
wire          top_tx_sink_sink_payload_last_be;
wire          top_tx_sink_sink_ready;
wire          top_tx_sink_sink_valid;
reg           top_tx_source_source_first = 1'd0;
reg           top_tx_source_source_last = 1'd0;
reg    [31:0] top_tx_source_source_param_ip_address = 32'd0;
reg    [15:0] top_tx_source_source_param_length = 16'd0;
reg     [7:0] top_tx_source_source_param_protocol = 8'd0;
reg     [7:0] top_tx_source_source_payload_data = 8'd0;
reg           top_tx_source_source_payload_error = 1'd0;
reg           top_tx_source_source_payload_last_be = 1'd0;
wire          top_tx_source_source_ready;
reg           top_tx_source_source_valid = 1'd0;
reg           top_user_port_sink_first = 1'd0;
reg           top_user_port_sink_last = 1'd0;
reg    [15:0] top_user_port_sink_param_dst_port = 16'd0;
reg    [31:0] top_user_port_sink_param_ip_address = 32'd0;
reg    [15:0] top_user_port_sink_param_length = 16'd0;
reg    [15:0] top_user_port_sink_param_src_port = 16'd0;
reg     [7:0] top_user_port_sink_payload_data = 8'd0;
reg           top_user_port_sink_payload_error = 1'd0;
reg           top_user_port_sink_payload_last_be = 1'd0;
wire          top_user_port_sink_ready;
reg           top_user_port_sink_valid = 1'd0;
wire          top_user_port_source_first;
wire          top_user_port_source_last;
wire   [15:0] top_user_port_source_param_dst_port;
wire   [31:0] top_user_port_source_param_ip_address;
wire   [15:0] top_user_port_source_param_length;
wire   [15:0] top_user_port_source_param_src_port;
wire    [7:0] top_user_port_source_payload_data;
wire          top_user_port_source_payload_error;
wire          top_user_port_source_payload_last_be;
wire          top_user_port_source_ready;
wire          top_user_port_source_valid;
wire          xilinxasyncresetsynchronizerimpl0;
wire          xilinxasyncresetsynchronizerimpl0_rst_meta;
wire          xilinxasyncresetsynchronizerimpl1;
wire          xilinxasyncresetsynchronizerimpl1_rst_meta;
wire          xilinxasyncresetsynchronizerimpl2;
wire          xilinxasyncresetsynchronizerimpl2_rst_meta;
reg           xilinxmultiregimpl00 = 1'd0;
reg           xilinxmultiregimpl01 = 1'd0;
reg           xilinxmultiregimpl10 = 1'd0;
reg           xilinxmultiregimpl100 = 1'd0;
reg           xilinxmultiregimpl101 = 1'd0;
reg           xilinxmultiregimpl11 = 1'd0;
reg           xilinxmultiregimpl110 = 1'd0;
reg           xilinxmultiregimpl111 = 1'd0;
reg           xilinxmultiregimpl120 = 1'd0;
reg           xilinxmultiregimpl121 = 1'd0;
reg           xilinxmultiregimpl130 = 1'd0;
reg           xilinxmultiregimpl131 = 1'd0;
reg           xilinxmultiregimpl140 = 1'd0;
reg           xilinxmultiregimpl141 = 1'd0;
reg     [5:0] xilinxmultiregimpl150 = 6'd0;
reg     [5:0] xilinxmultiregimpl151 = 6'd0;
reg     [5:0] xilinxmultiregimpl160 = 6'd0;
reg     [5:0] xilinxmultiregimpl161 = 6'd0;
reg           xilinxmultiregimpl170 = 1'd0;
reg           xilinxmultiregimpl171 = 1'd0;
reg           xilinxmultiregimpl180 = 1'd0;
reg           xilinxmultiregimpl181 = 1'd0;
reg     [5:0] xilinxmultiregimpl190 = 6'd0;
reg     [5:0] xilinxmultiregimpl191 = 6'd0;
reg    [15:0] xilinxmultiregimpl20 = 16'd0;
reg     [5:0] xilinxmultiregimpl200 = 6'd0;
reg     [5:0] xilinxmultiregimpl201 = 6'd0;
reg    [15:0] xilinxmultiregimpl21 = 16'd0;
reg           xilinxmultiregimpl210 = 1'd0;
reg           xilinxmultiregimpl211 = 1'd0;
reg           xilinxmultiregimpl30 = 1'd0;
reg           xilinxmultiregimpl31 = 1'd0;
reg           xilinxmultiregimpl40 = 1'd0;
reg           xilinxmultiregimpl41 = 1'd0;
reg           xilinxmultiregimpl50 = 1'd0;
reg           xilinxmultiregimpl51 = 1'd0;
reg           xilinxmultiregimpl60 = 1'd0;
reg           xilinxmultiregimpl61 = 1'd0;
reg           xilinxmultiregimpl70 = 1'd0;
reg           xilinxmultiregimpl71 = 1'd0;
reg           xilinxmultiregimpl80 = 1'd0;
reg           xilinxmultiregimpl81 = 1'd0;
reg           xilinxmultiregimpl90 = 1'd0;
reg           xilinxmultiregimpl91 = 1'd0;

assign sfp_tx_disable = 1'd0;
assign top_user_port_source_ready = 1'd1;
assign led0 = top_link;
assign led1 = top_count[0];
assign led2 = 1'd0;
assign led3 = 1'd0;
assign top_status = {7'd90, top_link, top_k7_1000basex_pcs_lp_abi_o, top_c_phy_c, top_c_arp_c, top_c_ip_c, top_c_udp_c, top_count, top_errs};
assign top6 = top_sr[0];
assign dbg_rxpol = top_ctrl[0];
assign dbg_txpol = top_ctrl[1];
assign top_clkin = top_clk200_se;
assign sys_clk = top_clkout_buf;
assign top_k7_1000basex_tx_mmcm_reset1 = top_k7_1000basex_tx_mmcm_reset0;
assign top_k7_1000basex_tx_mmcm_locked0 = top_k7_1000basex_tx_mmcm_locked1;
assign top_k7_1000basex_rx_mmcm_reset1 = top_k7_1000basex_rx_mmcm_reset0;
assign top_k7_1000basex_rx_mmcm_locked0 = top_k7_1000basex_rx_mmcm_locked1;
assign top_k7_1000basex_tx_init_reset = top_k7_1000basex_reset;
assign top_k7_1000basex_pll_reset = top_k7_1000basex_gtxtxinit_pllreset;
assign top_k7_1000basex_gtxtxinit_plllock0 = top_k7_1000basex_pll_lock;
assign top_k7_1000basex_tx_reset = top_k7_1000basex_gtxtxinit_gtXxreset0;
assign top_k7_1000basex_gtxtxinit_Xxresetdone0 = top_k7_1000basex_tx_reset_done;
assign top_k7_1000basex_rx_init_reset = ((~top_k7_1000basex_gtxtxinit_done) | top_k7_1000basex_reset);
assign top_k7_1000basex_gtxrxinit_plllock0 = top_k7_1000basex_pll_lock;
assign top_k7_1000basex_rx_reset = top_k7_1000basex_gtxrxinit_gtXxreset0;
assign top_k7_1000basex_gtxrxinit_Xxresetdone0 = top_k7_1000basex_rx_reset_done;
assign top_k7_1000basex_i = top_k7_1000basex_pcs_restart;
assign top_k7_1000basex_gtxrxinit_restart = top_k7_1000basex_o;
assign top_k7_1000basex_tx_data0 = top_k7_1000basex_tx_data_half;
assign top_k7_1000basex_rx_data_half = top_k7_1000basex_rx_data0;
assign top_k7_1000basex_tx_data1 = top_k7_1000basex_pcs_pcstx_encoder2;
assign top_k7_1000basex_pcs_pcsrx_input = top_k7_1000basex_rx_data1;
assign top_k7_1000basex_pcs_pcstx_sink_valid = top_k7_1000basex_pcs_sink_sink_valid;
assign top_k7_1000basex_pcs_sink_sink_ready = top_k7_1000basex_pcs_pcstx_sink_ready;
assign top_k7_1000basex_pcs_pcstx_sink_first = top_k7_1000basex_pcs_sink_sink_first;
assign top_k7_1000basex_pcs_pcstx_sink_last = top_k7_1000basex_pcs_sink_sink_last;
assign top_k7_1000basex_pcs_pcstx_sink_payload_data = top_k7_1000basex_pcs_sink_sink_payload_data;
assign top_k7_1000basex_pcs_source_source_valid = top_k7_1000basex_pcs_pcsrx_source_valid;
assign top_k7_1000basex_pcs_pcsrx_source_ready = top_k7_1000basex_pcs_source_source_ready;
assign top_k7_1000basex_pcs_source_source_first = top_k7_1000basex_pcs_pcsrx_source_first;
assign top_k7_1000basex_pcs_source_source_last = top_k7_1000basex_pcs_pcsrx_source_last;
assign top_k7_1000basex_pcs_source_source_payload_data = top_k7_1000basex_pcs_pcsrx_source_payload_data;
assign top_k7_1000basex_pcs_seen_valid_ci_i = top_k7_1000basex_pcs_pcsrx_seen_valid_ci;
assign top_k7_1000basex_pcs_is_sgmii = top_k7_1000basex_pcs_lp_abi_o[0];
always @(*) begin
    top_k7_1000basex_pcs_linkdown <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_sgmii_speed <= 2'd0;
    top_k7_1000basex_pcs_pcstx_sgmii_speed <= 2'd0;
    if ((~top_k7_1000basex_pcs_is_sgmii)) begin
        top_k7_1000basex_pcs_linkdown <= (top_k7_1000basex_pcs_lp_abi_o == 1'd0);
        top_k7_1000basex_pcs_pcstx_sgmii_speed <= 2'd2;
        top_k7_1000basex_pcs_pcsrx_sgmii_speed <= 2'd2;
    end else begin
        top_k7_1000basex_pcs_linkdown <= (top_k7_1000basex_pcs_is_sgmii & (~top_k7_1000basex_pcs_lp_abi_o[15]));
        top_k7_1000basex_pcs_pcstx_sgmii_speed <= top_k7_1000basex_pcs_lp_abi_o[11:10];
        top_k7_1000basex_pcs_pcsrx_sgmii_speed <= top_k7_1000basex_pcs_lp_abi_i[11:10];
    end
end
always @(*) begin
    top_k7_1000basex_pcs_pcstx_config_reg <= 16'd0;
    if ((~top_k7_1000basex_pcs_config_empty)) begin
        top_k7_1000basex_pcs_pcstx_config_reg[0] <= top_k7_1000basex_pcs_is_sgmii;
        top_k7_1000basex_pcs_pcstx_config_reg[5] <= (~top_k7_1000basex_pcs_is_sgmii);
        if (top_k7_1000basex_pcs_is_sgmii) begin
            top_k7_1000basex_pcs_pcstx_config_reg[11:10] <= top_k7_1000basex_pcs_lp_abi_o[11:10];
        end
        top_k7_1000basex_pcs_pcstx_config_reg[12] <= top_k7_1000basex_pcs_is_sgmii;
        top_k7_1000basex_pcs_pcstx_config_reg[14] <= top_k7_1000basex_pcs_autoneg_ack;
        top_k7_1000basex_pcs_pcstx_config_reg[15] <= (top_k7_1000basex_pcs_is_sgmii & top_k7_1000basex_pcs_link_up);
    end
end
assign top_k7_1000basex_pcs_pcstx_encoder_ce1 = top_k7_1000basex_pcs_pcstx_encoder_ce0;
assign top_k7_1000basex_pcs_pcstx_encoder_d = top_k7_1000basex_pcs_pcstx_encoder0;
assign top_k7_1000basex_pcs_pcstx_encoder_k = top_k7_1000basex_pcs_pcstx_encoder1;
assign top_k7_1000basex_pcs_pcstx_encoder_disp_inter = (top_k7_1000basex_pcs_pcstx_encoder_disp_in ^ top_k7_1000basex_pcs_pcstx_encoder_code6b_unbalanced);
always @(*) begin
    top_k7_1000basex_pcs_pcstx_encoder_output_6b <= 6'd0;
    if (((~top_k7_1000basex_pcs_pcstx_encoder_disp_in) & top_k7_1000basex_pcs_pcstx_encoder_code6b_flip)) begin
        top_k7_1000basex_pcs_pcstx_encoder_output_6b <= (~top_k7_1000basex_pcs_pcstx_encoder_code6b);
    end else begin
        top_k7_1000basex_pcs_pcstx_encoder_output_6b <= top_k7_1000basex_pcs_pcstx_encoder_code6b;
    end
end
always @(*) begin
    top_k7_1000basex_pcs_pcstx_encoder_disp_out <= 1'd0;
    top_k7_1000basex_pcs_pcstx_encoder_output_4b <= 4'd0;
    if (((~top_k7_1000basex_pcs_pcstx_encoder_disp_inter) & top_k7_1000basex_pcs_pcstx_encoder_alt7_rd0)) begin
        top_k7_1000basex_pcs_pcstx_encoder_disp_out <= (~top_k7_1000basex_pcs_pcstx_encoder_disp_inter);
        top_k7_1000basex_pcs_pcstx_encoder_output_4b <= 3'd7;
    end else begin
        if ((top_k7_1000basex_pcs_pcstx_encoder_disp_inter & top_k7_1000basex_pcs_pcstx_encoder_alt7_rd1)) begin
            top_k7_1000basex_pcs_pcstx_encoder_disp_out <= (~top_k7_1000basex_pcs_pcstx_encoder_disp_inter);
            top_k7_1000basex_pcs_pcstx_encoder_output_4b <= 4'd8;
        end else begin
            top_k7_1000basex_pcs_pcstx_encoder_disp_out <= (top_k7_1000basex_pcs_pcstx_encoder_disp_inter ^ top_k7_1000basex_pcs_pcstx_encoder_code4b_unbalanced);
            if (((~top_k7_1000basex_pcs_pcstx_encoder_disp_inter) & top_k7_1000basex_pcs_pcstx_encoder_code4b_flip)) begin
                top_k7_1000basex_pcs_pcstx_encoder_output_4b <= (~top_k7_1000basex_pcs_pcstx_encoder_code4b);
            end else begin
                top_k7_1000basex_pcs_pcstx_encoder_output_4b <= top_k7_1000basex_pcs_pcstx_encoder_code4b;
            end
        end
    end
end
assign top_k7_1000basex_pcs_pcstx_encoder_output_msb_first = {top_k7_1000basex_pcs_pcstx_encoder_output_6b, top_k7_1000basex_pcs_pcstx_encoder_output_4b};
always @(*) begin
    top_k7_1000basex_pcs_pcstx_encoder_output <= 10'd0;
    top_k7_1000basex_pcs_pcstx_encoder_output[0] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[9];
    top_k7_1000basex_pcs_pcstx_encoder_output[1] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[8];
    top_k7_1000basex_pcs_pcstx_encoder_output[2] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[7];
    top_k7_1000basex_pcs_pcstx_encoder_output[3] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[6];
    top_k7_1000basex_pcs_pcstx_encoder_output[4] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[5];
    top_k7_1000basex_pcs_pcstx_encoder_output[5] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[4];
    top_k7_1000basex_pcs_pcstx_encoder_output[6] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[3];
    top_k7_1000basex_pcs_pcstx_encoder_output[7] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[2];
    top_k7_1000basex_pcs_pcstx_encoder_output[8] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[1];
    top_k7_1000basex_pcs_pcstx_encoder_output[9] <= top_k7_1000basex_pcs_pcstx_encoder_output_msb_first[0];
end
assign top_k7_1000basex_pcs_pcstx_done = (top_k7_1000basex_pcs_pcstx_count1 == 1'd0);
always @(*) begin
    clockdomainsrenamer0_next_state <= 3'd0;
    top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value0 <= 1'd0;
    top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value_ce0 <= 1'd0;
    top_k7_1000basex_pcs_pcstx_ctype_clockdomainsrenamer0_next_value1 <= 1'd0;
    top_k7_1000basex_pcs_pcstx_ctype_clockdomainsrenamer0_next_value_ce1 <= 1'd0;
    top_k7_1000basex_pcs_pcstx_enable <= 1'd0;
    top_k7_1000basex_pcs_pcstx_encoder0 <= 8'd0;
    top_k7_1000basex_pcs_pcstx_encoder1 <= 1'd0;
    top_k7_1000basex_pcs_pcstx_sink_ready <= 1'd0;
    clockdomainsrenamer0_next_state <= clockdomainsrenamer0_state;
    case (clockdomainsrenamer0_state)
        1'd1: begin
            case (top_k7_1000basex_pcs_pcstx_ctype)
                1'd0: begin
                    top_k7_1000basex_pcs_pcstx_encoder0 <= 8'd181;
                end
                1'd1: begin
                    top_k7_1000basex_pcs_pcstx_encoder0 <= 7'd66;
                end
            endcase
            top_k7_1000basex_pcs_pcstx_ctype_clockdomainsrenamer0_next_value1 <= (~top_k7_1000basex_pcs_pcstx_ctype);
            top_k7_1000basex_pcs_pcstx_ctype_clockdomainsrenamer0_next_value_ce1 <= 1'd1;
            clockdomainsrenamer0_next_state <= 2'd2;
        end
        2'd2: begin
            top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value0 <= (top_k7_1000basex_pcs_pcstx_count0 + 1'd1);
            top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value_ce0 <= 1'd1;
            case (top_k7_1000basex_pcs_pcstx_count0)
                1'd0: begin
                    top_k7_1000basex_pcs_pcstx_encoder0 <= top_k7_1000basex_pcs_pcstx_config_reg[7:0];
                end
                1'd1: begin
                    top_k7_1000basex_pcs_pcstx_encoder0 <= top_k7_1000basex_pcs_pcstx_config_reg[15:8];
                end
            endcase
            if ((top_k7_1000basex_pcs_pcstx_count0 == 1'd1)) begin
                clockdomainsrenamer0_next_state <= 1'd0;
            end
        end
        2'd3: begin
            case (top_k7_1000basex_pcs_pcstx_encoder3)
                1'd0: begin
                    top_k7_1000basex_pcs_pcstx_encoder0 <= 8'd197;
                end
                1'd1: begin
                    top_k7_1000basex_pcs_pcstx_encoder0 <= 7'd80;
                end
            endcase
            clockdomainsrenamer0_next_state <= 1'd0;
        end
        3'd4: begin
            top_k7_1000basex_pcs_pcstx_enable <= 1'd1;
            top_k7_1000basex_pcs_pcstx_sink_ready <= top_k7_1000basex_pcs_pcstx_done;
            if (top_k7_1000basex_pcs_pcstx_sink_valid) begin
                top_k7_1000basex_pcs_pcstx_encoder0 <= top_k7_1000basex_pcs_pcstx_sink_payload_data;
            end else begin
                top_k7_1000basex_pcs_pcstx_encoder1 <= 1'd1;
                top_k7_1000basex_pcs_pcstx_encoder0 <= 8'd253;
                clockdomainsrenamer0_next_state <= 3'd5;
            end
        end
        3'd5: begin
            top_k7_1000basex_pcs_pcstx_encoder1 <= 1'd1;
            top_k7_1000basex_pcs_pcstx_encoder0 <= 8'd247;
            if (top_k7_1000basex_pcs_pcstx_parity) begin
                clockdomainsrenamer0_next_state <= 1'd0;
            end
        end
        default: begin
            top_k7_1000basex_pcs_pcstx_encoder1 <= 1'd1;
            top_k7_1000basex_pcs_pcstx_encoder0 <= 8'd188;
            if (top_k7_1000basex_pcs_pcstx_config_valid) begin
                top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value0 <= 1'd0;
                top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value_ce0 <= 1'd1;
                clockdomainsrenamer0_next_state <= 1'd1;
            end else begin
                if (top_k7_1000basex_pcs_pcstx_sink_valid) begin
                    top_k7_1000basex_pcs_pcstx_sink_ready <= top_k7_1000basex_pcs_pcstx_done;
                    top_k7_1000basex_pcs_pcstx_encoder0 <= 8'd251;
                    clockdomainsrenamer0_next_state <= 3'd4;
                end else begin
                    clockdomainsrenamer0_next_state <= 2'd3;
                end
            end
        end
    endcase
end
always @(*) begin
    top_k7_1000basex_pcs_pcsrx_source_first <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_source_last <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_source_payload_data <= 8'd0;
    top_k7_1000basex_pcs_pcsrx_source_source_ready <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_source_valid <= 1'd0;
    if (top_k7_1000basex_pcs_pcsrx_done) begin
        top_k7_1000basex_pcs_pcsrx_source_valid <= top_k7_1000basex_pcs_pcsrx_source_source_valid;
        top_k7_1000basex_pcs_pcsrx_source_source_ready <= top_k7_1000basex_pcs_pcsrx_source_ready;
        top_k7_1000basex_pcs_pcsrx_source_first <= top_k7_1000basex_pcs_pcsrx_source_source_first;
        top_k7_1000basex_pcs_pcsrx_source_payload_data <= top_k7_1000basex_pcs_pcsrx_source_source_payload_data;
        top_k7_1000basex_pcs_pcsrx_source_last <= (top_k7_1000basex_pcs_pcsrx_source_source_valid & (~top_k7_1000basex_pcs_pcsrx_sink_sink_valid));
    end
end
always @(*) begin
    top_k7_1000basex_pcs_pcsrx_input_msb_first <= 10'd0;
    top_k7_1000basex_pcs_pcsrx_input_msb_first[0] <= top_k7_1000basex_pcs_pcsrx_input[9];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[1] <= top_k7_1000basex_pcs_pcsrx_input[8];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[2] <= top_k7_1000basex_pcs_pcsrx_input[7];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[3] <= top_k7_1000basex_pcs_pcsrx_input[6];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[4] <= top_k7_1000basex_pcs_pcsrx_input[5];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[5] <= top_k7_1000basex_pcs_pcsrx_input[4];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[6] <= top_k7_1000basex_pcs_pcsrx_input[3];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[7] <= top_k7_1000basex_pcs_pcsrx_input[2];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[8] <= top_k7_1000basex_pcs_pcsrx_input[1];
    top_k7_1000basex_pcs_pcsrx_input_msb_first[9] <= top_k7_1000basex_pcs_pcsrx_input[0];
end
assign top_k7_1000basex_pcs_pcsrx_adr = top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4];
assign top_k7_1000basex_pcs_pcsrx_re = top_k7_1000basex_pcs_pcsrx_ce;
assign top_k7_1000basex_pcs_pcsrx_code5b = top_k7_1000basex_pcs_pcsrx_dat_r;
assign top_k7_1000basex_pcs_pcsrx_d = {top_k7_1000basex_pcs_pcsrx_code3b, top_k7_1000basex_pcs_pcsrx_code5b};
assign top_k7_1000basex_pcs_pcsrx_invalid = (((top_k7_1000basex_pcs_pcsrx_ones != 3'd4) & (top_k7_1000basex_pcs_pcsrx_ones != 3'd5)) & (top_k7_1000basex_pcs_pcsrx_ones != 3'd6));
assign top_k7_1000basex_pcs_pcsrx_done = (top_k7_1000basex_pcs_pcsrx_count1 == 1'd0);
assign top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_ready = ((~top_k7_1000basex_pcs_pcsrx_pipe_valid_source_valid) | top_k7_1000basex_pcs_pcsrx_pipe_valid_source_ready);
assign top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_valid = top_k7_1000basex_pcs_pcsrx_sink_sink_valid;
assign top_k7_1000basex_pcs_pcsrx_sink_sink_ready = top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_ready;
assign top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_first = top_k7_1000basex_pcs_pcsrx_sink_sink_first;
assign top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_last = top_k7_1000basex_pcs_pcsrx_sink_sink_last;
assign top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_payload_data = top_k7_1000basex_pcs_pcsrx_sink_sink_payload_data;
assign top_k7_1000basex_pcs_pcsrx_source_source_valid = top_k7_1000basex_pcs_pcsrx_pipe_valid_source_valid;
assign top_k7_1000basex_pcs_pcsrx_pipe_valid_source_ready = top_k7_1000basex_pcs_pcsrx_source_source_ready;
assign top_k7_1000basex_pcs_pcsrx_source_source_first = top_k7_1000basex_pcs_pcsrx_pipe_valid_source_first;
assign top_k7_1000basex_pcs_pcsrx_source_source_last = top_k7_1000basex_pcs_pcsrx_pipe_valid_source_last;
assign top_k7_1000basex_pcs_pcsrx_source_source_payload_data = top_k7_1000basex_pcs_pcsrx_pipe_valid_source_payload_data;
always @(*) begin
    clockdomainsrenamer1_next_state <= 3'd0;
    clockdomainsrenamer1_next_value0 <= 8'd0;
    clockdomainsrenamer1_next_value1 <= 8'd0;
    clockdomainsrenamer1_next_value_ce0 <= 1'd0;
    clockdomainsrenamer1_next_value_ce1 <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value_ce <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_enable <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_seen_config_reg <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_seen_valid_ci <= 1'd0;
    top_k7_1000basex_pcs_pcsrx_sink_sink_payload_data <= 8'd0;
    top_k7_1000basex_pcs_pcsrx_sink_sink_valid <= 1'd0;
    clockdomainsrenamer1_next_state <= clockdomainsrenamer1_state;
    case (clockdomainsrenamer1_state)
        1'd1: begin
            clockdomainsrenamer1_next_state <= 3'd4;
            if ((~top_k7_1000basex_pcs_pcsrx_k)) begin
                if (((top_k7_1000basex_pcs_pcsrx_d == 8'd181) | (top_k7_1000basex_pcs_pcsrx_d == 7'd66))) begin
                    top_k7_1000basex_pcs_pcsrx_seen_valid_ci <= 1'd1;
                    clockdomainsrenamer1_next_state <= 2'd2;
                end
                if (((top_k7_1000basex_pcs_pcsrx_d == 8'd197) | (top_k7_1000basex_pcs_pcsrx_d == 7'd80))) begin
                    top_k7_1000basex_pcs_pcsrx_seen_valid_ci <= 1'd1;
                    clockdomainsrenamer1_next_state <= 1'd0;
                end
            end
        end
        2'd2: begin
            clockdomainsrenamer1_next_state <= 3'd4;
            if ((~top_k7_1000basex_pcs_pcsrx_k)) begin
                clockdomainsrenamer1_next_state <= 2'd2;
                top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value <= (top_k7_1000basex_pcs_pcsrx_count0 + 1'd1);
                top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value_ce <= 1'd1;
                case (top_k7_1000basex_pcs_pcsrx_count0)
                    1'd0: begin
                        clockdomainsrenamer1_next_value0 <= top_k7_1000basex_pcs_pcsrx_d;
                        clockdomainsrenamer1_next_value_ce0 <= 1'd1;
                    end
                    1'd1: begin
                        clockdomainsrenamer1_next_value1 <= top_k7_1000basex_pcs_pcsrx_d;
                        clockdomainsrenamer1_next_value_ce1 <= 1'd1;
                    end
                endcase
                if ((top_k7_1000basex_pcs_pcsrx_count0 == 1'd1)) begin
                    top_k7_1000basex_pcs_pcsrx_seen_config_reg <= 1'd1;
                    clockdomainsrenamer1_next_state <= 1'd0;
                end
            end
        end
        2'd3: begin
            clockdomainsrenamer1_next_state <= 1'd0;
            if ((~top_k7_1000basex_pcs_pcsrx_k)) begin
                top_k7_1000basex_pcs_pcsrx_enable <= 1'd1;
                top_k7_1000basex_pcs_pcsrx_sink_sink_valid <= top_k7_1000basex_pcs_pcsrx_done;
                top_k7_1000basex_pcs_pcsrx_sink_sink_payload_data <= top_k7_1000basex_pcs_pcsrx_d;
                clockdomainsrenamer1_next_state <= 2'd3;
            end
        end
        3'd4: begin
            clockdomainsrenamer1_next_state <= 1'd0;
        end
        default: begin
            if (top_k7_1000basex_pcs_pcsrx_k) begin
                if ((top_k7_1000basex_pcs_pcsrx_d == 8'd188)) begin
                    top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value <= 1'd0;
                    top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value_ce <= 1'd1;
                    clockdomainsrenamer1_next_state <= 1'd1;
                end
                if ((top_k7_1000basex_pcs_pcsrx_d == 8'd251)) begin
                    top_k7_1000basex_pcs_pcsrx_enable <= 1'd1;
                    top_k7_1000basex_pcs_pcsrx_sink_sink_valid <= 1'd1;
                    top_k7_1000basex_pcs_pcsrx_sink_sink_payload_data <= 7'd85;
                    clockdomainsrenamer1_next_state <= 2'd3;
                end
            end
        end
    endcase
end
assign top_k7_1000basex_pcs_lp_abi_wait = (~top_k7_1000basex_pcs_lp_abi_ping_i);
assign top_k7_1000basex_pcs_lp_abi_ping_i = ((top_k7_1000basex_pcs_lp_abi_starter | top_k7_1000basex_pcs_lp_abi_pong_o) | top_k7_1000basex_pcs_lp_abi_done);
assign top_k7_1000basex_pcs_lp_abi_pong_i = top_k7_1000basex_pcs_lp_abi_ping_o1;
assign top_k7_1000basex_pcs_lp_abi_ping_o0 = (top_k7_1000basex_pcs_lp_abi_ping_toggle_o ^ top_k7_1000basex_pcs_lp_abi_ping_toggle_o_r);
assign top_k7_1000basex_pcs_lp_abi_pong_o = (top_k7_1000basex_pcs_lp_abi_pong_toggle_o ^ top_k7_1000basex_pcs_lp_abi_pong_toggle_o_r);
assign top_k7_1000basex_pcs_lp_abi_done = (top_k7_1000basex_pcs_lp_abi_count == 1'd0);
assign top_k7_1000basex_pcs_seen_valid_ci_o = (top_k7_1000basex_pcs_seen_valid_ci_toggle_o ^ top_k7_1000basex_pcs_seen_valid_ci_toggle_o_r);
assign top_k7_1000basex_pcs_rx_config_reg_abi_o = (top_k7_1000basex_pcs_rx_config_reg_abi_toggle_o ^ top_k7_1000basex_pcs_rx_config_reg_abi_toggle_o_r);
assign top_k7_1000basex_pcs_rx_config_reg_ack_o = (top_k7_1000basex_pcs_rx_config_reg_ack_toggle_o ^ top_k7_1000basex_pcs_rx_config_reg_ack_toggle_o_r);
assign top_k7_1000basex_pcs_waittimer0_done = (top_k7_1000basex_pcs_waittimer0_count == 1'd0);
assign top_k7_1000basex_pcs_waittimer1_done = (top_k7_1000basex_pcs_waittimer1_count == 1'd0);
assign top_k7_1000basex_pcs_waittimer2_done = (top_k7_1000basex_pcs_waittimer2_count == 1'd0);
always @(*) begin
    clockdomainsrenamer2_next_state <= 3'd0;
    top_k7_1000basex_pcs_align <= 1'd0;
    top_k7_1000basex_pcs_autoneg_ack <= 1'd0;
    top_k7_1000basex_pcs_config_empty <= 1'd0;
    top_k7_1000basex_pcs_link_up <= 1'd0;
    top_k7_1000basex_pcs_pcstx_config_valid <= 1'd0;
    top_k7_1000basex_pcs_restart <= 1'd0;
    top_k7_1000basex_pcs_waittimer0_wait <= 1'd0;
    top_k7_1000basex_pcs_waittimer1_wait <= 1'd0;
    top_k7_1000basex_pcs_waittimer2_wait <= 1'd0;
    clockdomainsrenamer2_next_state <= clockdomainsrenamer2_state;
    case (clockdomainsrenamer2_state)
        1'd1: begin
            top_k7_1000basex_pcs_align <= 1'd1;
            top_k7_1000basex_pcs_pcstx_config_valid <= 1'd1;
            if (top_k7_1000basex_pcs_rx_config_reg_abi_o) begin
                clockdomainsrenamer2_next_state <= 2'd2;
            end
            if ((top_k7_1000basex_pcs_checker_tick & top_k7_1000basex_pcs_checker_error)) begin
                top_k7_1000basex_pcs_restart <= 1'd1;
                clockdomainsrenamer2_next_state <= 1'd0;
            end
        end
        2'd2: begin
            top_k7_1000basex_pcs_pcstx_config_valid <= 1'd1;
            top_k7_1000basex_pcs_autoneg_ack <= 1'd1;
            if (top_k7_1000basex_pcs_rx_config_reg_ack_o) begin
                clockdomainsrenamer2_next_state <= 2'd3;
            end
            if ((top_k7_1000basex_pcs_checker_tick & top_k7_1000basex_pcs_checker_error)) begin
                top_k7_1000basex_pcs_restart <= 1'd1;
                clockdomainsrenamer2_next_state <= 1'd0;
            end
        end
        2'd3: begin
            top_k7_1000basex_pcs_pcstx_config_valid <= 1'd1;
            top_k7_1000basex_pcs_autoneg_ack <= 1'd1;
            top_k7_1000basex_pcs_waittimer1_wait <= (~top_k7_1000basex_pcs_is_sgmii);
            top_k7_1000basex_pcs_waittimer2_wait <= top_k7_1000basex_pcs_is_sgmii;
            if (((top_k7_1000basex_pcs_is_sgmii & top_k7_1000basex_pcs_waittimer2_done) | ((~top_k7_1000basex_pcs_is_sgmii) & top_k7_1000basex_pcs_waittimer1_done))) begin
                clockdomainsrenamer2_next_state <= 3'd4;
            end
            if ((top_k7_1000basex_pcs_checker_tick & top_k7_1000basex_pcs_checker_error)) begin
                top_k7_1000basex_pcs_restart <= 1'd1;
                clockdomainsrenamer2_next_state <= 1'd0;
            end
        end
        3'd4: begin
            top_k7_1000basex_pcs_link_up <= 1'd1;
            if (((top_k7_1000basex_pcs_checker_tick & top_k7_1000basex_pcs_checker_error) | top_k7_1000basex_pcs_linkdown)) begin
                top_k7_1000basex_pcs_restart <= 1'd1;
                clockdomainsrenamer2_next_state <= 1'd0;
            end
        end
        default: begin
            top_k7_1000basex_pcs_pcstx_config_valid <= 1'd1;
            top_k7_1000basex_pcs_config_empty <= 1'd1;
            top_k7_1000basex_pcs_waittimer0_wait <= 1'd1;
            if (top_k7_1000basex_pcs_waittimer0_done) begin
                clockdomainsrenamer2_next_state <= 1'd1;
            end
        end
    endcase
end
assign top_k7_1000basex_s7mmcm0_clkin = top_k7_1000basex_txoutclk_rebuffer;
assign eth_tx_half_clk = top_k7_1000basex_s7mmcm0_clkout_buf0;
assign eth_tx_clk = top_k7_1000basex_s7mmcm0_clkout_buf1;
assign top_k7_1000basex_s7mmcm1_clkin = top_k7_1000basex_rxoutclk_rebuffer;
assign eth_rx_half_clk = top_k7_1000basex_s7mmcm1_clkout_buf0;
assign eth_rx_clk = top_k7_1000basex_s7mmcm1_clkout_buf1;
assign top_k7_1000basex_gtxtxinit_Xxphaligndone_rising = (top_k7_1000basex_gtxtxinit_Xxphaligndone1 & (~top_k7_1000basex_gtxtxinit_Xxphaligndone_r));
assign top_k7_1000basex_gtxtxinit_init_delay_wait = 1'd1;
assign top_k7_1000basex_gtxtxinit_watchdog_wait = ((~top_k7_1000basex_gtxtxinit_reset) & (~top_k7_1000basex_gtxtxinit_done));
assign top_k7_1000basex_gtxtxinit_reset = (top_k7_1000basex_gtxtxinit_restart | top_k7_1000basex_gtxtxinit_watchdog_done);
always @(*) begin
    gtxtxinit_next_state <= 4'd0;
    top_k7_1000basex_gtxtxinit_Xxdlysreset1 <= 1'd0;
    top_k7_1000basex_gtxtxinit_Xxuserrdy1 <= 1'd0;
    top_k7_1000basex_gtxtxinit_cdr_lock_timer_wait <= 1'd0;
    top_k7_1000basex_gtxtxinit_done <= 1'd0;
    top_k7_1000basex_gtxtxinit_drp_start <= 1'd0;
    top_k7_1000basex_gtxtxinit_gtXxpd1 <= 1'd0;
    top_k7_1000basex_gtxtxinit_gtXxreset1 <= 1'd0;
    top_k7_1000basex_gtxtxinit_pllreset <= 1'd0;
    gtxtxinit_next_state <= gtxtxinit_state;
    case (gtxtxinit_state)
        1'd1: begin
            top_k7_1000basex_gtxtxinit_gtXxreset1 <= 1'd1;
            top_k7_1000basex_gtxtxinit_pllreset <= 1'd1;
            top_k7_1000basex_gtxtxinit_drp_start <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_drp_done) begin
                gtxtxinit_next_state <= 2'd2;
            end
        end
        2'd2: begin
            top_k7_1000basex_gtxtxinit_gtXxreset1 <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_plllock1) begin
                gtxtxinit_next_state <= 2'd3;
            end
        end
        2'd3: begin
            top_k7_1000basex_gtxtxinit_gtXxreset1 <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_init_delay_done) begin
                gtxtxinit_next_state <= 3'd4;
            end
        end
        3'd4: begin
            top_k7_1000basex_gtxtxinit_Xxuserrdy1 <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_Xxresetdone1) begin
                gtxtxinit_next_state <= 3'd5;
            end
        end
        3'd5: begin
            top_k7_1000basex_gtxtxinit_Xxuserrdy1 <= 1'd1;
            top_k7_1000basex_gtxtxinit_cdr_lock_timer_wait <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_cdr_lock_timer_done) begin
                if (1'd1) begin
                    gtxtxinit_next_state <= 4'd10;
                end else begin
                    gtxtxinit_next_state <= 3'd6;
                end
            end
        end
        3'd6: begin
            top_k7_1000basex_gtxtxinit_Xxuserrdy1 <= 1'd1;
            top_k7_1000basex_gtxtxinit_Xxdlysreset1 <= 1'd1;
            gtxtxinit_next_state <= 3'd7;
        end
        3'd7: begin
            top_k7_1000basex_gtxtxinit_Xxuserrdy1 <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_Xxdlysresetdone1) begin
                gtxtxinit_next_state <= 4'd8;
            end
        end
        4'd8: begin
            top_k7_1000basex_gtxtxinit_Xxuserrdy1 <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_Xxphaligndone_rising) begin
                gtxtxinit_next_state <= 4'd9;
            end
        end
        4'd9: begin
            top_k7_1000basex_gtxtxinit_Xxuserrdy1 <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_Xxphaligndone_rising) begin
                gtxtxinit_next_state <= 4'd10;
            end
        end
        4'd10: begin
            top_k7_1000basex_gtxtxinit_Xxuserrdy1 <= 1'd1;
            top_k7_1000basex_gtxtxinit_done <= 1'd1;
            if (top_k7_1000basex_gtxtxinit_restart) begin
                gtxtxinit_next_state <= 1'd0;
            end
        end
        default: begin
            top_k7_1000basex_gtxtxinit_gtXxreset1 <= 1'd1;
            top_k7_1000basex_gtxtxinit_gtXxpd1 <= 1'd1;
            top_k7_1000basex_gtxtxinit_pllreset <= 1'd1;
            gtxtxinit_next_state <= 1'd1;
        end
    endcase
end
assign top_k7_1000basex_gtxtxinit_init_delay_done = (top_k7_1000basex_gtxtxinit_init_delay_count == 1'd0);
assign top_k7_1000basex_gtxtxinit_cdr_lock_timer_done = (top_k7_1000basex_gtxtxinit_cdr_lock_timer_count == 1'd0);
assign top_k7_1000basex_gtxtxinit_watchdog_done = (top_k7_1000basex_gtxtxinit_watchdog_count == 1'd0);
assign top_k7_1000basex_gtxrxinit_Xxphaligndone_rising = (top_k7_1000basex_gtxrxinit_Xxphaligndone1 & (~top_k7_1000basex_gtxrxinit_Xxphaligndone_r));
assign top_k7_1000basex_gtxrxinit_init_delay_wait = 1'd1;
assign top_k7_1000basex_gtxrxinit_watchdog_wait = ((~top_k7_1000basex_gtxrxinit_reset) & (~top_k7_1000basex_gtxrxinit_done));
assign top_k7_1000basex_gtxrxinit_reset = (top_k7_1000basex_gtxrxinit_restart | top_k7_1000basex_gtxrxinit_watchdog_done);
always @(*) begin
    gtxrxinit_next_state <= 4'd0;
    top_k7_1000basex_gtxrxinit_Xxdlysreset1 <= 1'd0;
    top_k7_1000basex_gtxrxinit_Xxuserrdy1 <= 1'd0;
    top_k7_1000basex_gtxrxinit_cdr_lock_timer_wait <= 1'd0;
    top_k7_1000basex_gtxrxinit_done <= 1'd0;
    top_k7_1000basex_gtxrxinit_drp_start <= 1'd0;
    top_k7_1000basex_gtxrxinit_gtXxpd1 <= 1'd0;
    top_k7_1000basex_gtxrxinit_gtXxreset1 <= 1'd0;
    top_k7_1000basex_gtxrxinit_pllreset <= 1'd0;
    gtxrxinit_next_state <= gtxrxinit_state;
    case (gtxrxinit_state)
        1'd1: begin
            top_k7_1000basex_gtxrxinit_gtXxreset1 <= 1'd1;
            top_k7_1000basex_gtxrxinit_pllreset <= 1'd1;
            top_k7_1000basex_gtxrxinit_drp_start <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_drp_done) begin
                gtxrxinit_next_state <= 2'd2;
            end
        end
        2'd2: begin
            top_k7_1000basex_gtxrxinit_gtXxreset1 <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_plllock1) begin
                gtxrxinit_next_state <= 2'd3;
            end
        end
        2'd3: begin
            top_k7_1000basex_gtxrxinit_gtXxreset1 <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_init_delay_done) begin
                gtxrxinit_next_state <= 3'd4;
            end
        end
        3'd4: begin
            top_k7_1000basex_gtxrxinit_Xxuserrdy1 <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_Xxresetdone1) begin
                gtxrxinit_next_state <= 3'd5;
            end
        end
        3'd5: begin
            top_k7_1000basex_gtxrxinit_Xxuserrdy1 <= 1'd1;
            top_k7_1000basex_gtxrxinit_cdr_lock_timer_wait <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_cdr_lock_timer_done) begin
                if (1'd1) begin
                    gtxrxinit_next_state <= 4'd10;
                end else begin
                    gtxrxinit_next_state <= 3'd6;
                end
            end
        end
        3'd6: begin
            top_k7_1000basex_gtxrxinit_Xxuserrdy1 <= 1'd1;
            top_k7_1000basex_gtxrxinit_Xxdlysreset1 <= 1'd1;
            gtxrxinit_next_state <= 3'd7;
        end
        3'd7: begin
            top_k7_1000basex_gtxrxinit_Xxuserrdy1 <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_Xxdlysresetdone1) begin
                gtxrxinit_next_state <= 4'd8;
            end
        end
        4'd8: begin
            top_k7_1000basex_gtxrxinit_Xxuserrdy1 <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_Xxphaligndone_rising) begin
                gtxrxinit_next_state <= 4'd9;
            end
        end
        4'd9: begin
            top_k7_1000basex_gtxrxinit_Xxuserrdy1 <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_Xxphaligndone_rising) begin
                gtxrxinit_next_state <= 4'd10;
            end
        end
        4'd10: begin
            top_k7_1000basex_gtxrxinit_Xxuserrdy1 <= 1'd1;
            top_k7_1000basex_gtxrxinit_done <= 1'd1;
            if (top_k7_1000basex_gtxrxinit_restart) begin
                gtxrxinit_next_state <= 1'd0;
            end
        end
        default: begin
            top_k7_1000basex_gtxrxinit_gtXxreset1 <= 1'd1;
            top_k7_1000basex_gtxrxinit_gtXxpd1 <= 1'd1;
            top_k7_1000basex_gtxrxinit_pllreset <= 1'd1;
            gtxrxinit_next_state <= 1'd1;
        end
    endcase
end
assign top_k7_1000basex_gtxrxinit_init_delay_done = (top_k7_1000basex_gtxrxinit_init_delay_count == 1'd0);
assign top_k7_1000basex_gtxrxinit_cdr_lock_timer_done = (top_k7_1000basex_gtxrxinit_cdr_lock_timer_count == 1'd0);
assign top_k7_1000basex_gtxrxinit_watchdog_done = (top_k7_1000basex_gtxrxinit_watchdog_count == 1'd0);
assign top_k7_1000basex_o = (top_k7_1000basex_toggle_o ^ top_k7_1000basex_toggle_o_r);
assign top_mac_packetizer_sink_valid = top_mac_crossbar_source_valid;
assign top_mac_crossbar_source_ready = top_mac_packetizer_sink_ready;
assign top_mac_packetizer_sink_first = top_mac_crossbar_source_first;
assign top_mac_packetizer_sink_last = top_mac_crossbar_source_last;
assign top_mac_packetizer_sink_payload_ethernet_type = top_mac_crossbar_source_payload_ethernet_type;
assign top_mac_packetizer_sink_payload_sender_mac = top_mac_crossbar_source_payload_sender_mac;
assign top_mac_packetizer_sink_payload_target_mac = top_mac_crossbar_source_payload_target_mac;
assign top_mac_packetizer_sink_payload_data = top_mac_crossbar_source_payload_data;
assign top_mac_packetizer_sink_payload_last_be = top_mac_crossbar_source_payload_last_be;
assign top_mac_packetizer_sink_payload_error = top_mac_crossbar_source_payload_error;
assign top_mac_core_sink_valid = top_mac_packetizer_source_valid;
assign top_mac_packetizer_source_ready = top_mac_core_sink_ready;
assign top_mac_core_sink_first = top_mac_packetizer_source_first;
assign top_mac_core_sink_last = top_mac_packetizer_source_last;
assign top_mac_core_sink_payload_data = top_mac_packetizer_source_payload_data;
assign top_mac_core_sink_payload_last_be = top_mac_packetizer_source_payload_last_be;
assign top_mac_core_sink_payload_error = top_mac_packetizer_source_payload_error;
assign top_mac_depacketizer_sink_valid = top_mac_core_source_valid;
assign top_mac_core_source_ready = top_mac_depacketizer_sink_ready;
assign top_mac_depacketizer_sink_first = top_mac_core_source_first;
assign top_mac_depacketizer_sink_last = top_mac_core_source_last;
assign top_mac_depacketizer_sink_payload_data = top_mac_core_source_payload_data;
assign top_mac_depacketizer_sink_payload_last_be = top_mac_core_source_payload_last_be;
assign top_mac_depacketizer_sink_payload_error = top_mac_core_source_payload_error;
assign top_mac_crossbar_sink_valid = top_mac_depacketizer_source_valid;
assign top_mac_depacketizer_source_ready = top_mac_crossbar_sink_ready;
assign top_mac_crossbar_sink_first = top_mac_depacketizer_source_first;
assign top_mac_crossbar_sink_last = top_mac_depacketizer_source_last;
assign top_mac_crossbar_sink_payload_ethernet_type = top_mac_depacketizer_source_payload_ethernet_type;
assign top_mac_crossbar_sink_payload_sender_mac = top_mac_depacketizer_source_payload_sender_mac;
assign top_mac_crossbar_sink_payload_target_mac = top_mac_depacketizer_source_payload_target_mac;
assign top_mac_crossbar_sink_payload_data = top_mac_depacketizer_source_payload_data;
assign top_mac_crossbar_sink_payload_last_be = top_mac_depacketizer_source_payload_last_be;
assign top_mac_crossbar_sink_payload_error = top_mac_depacketizer_source_payload_error;
assign top_mac_core_tx_cdc_cdc_sink_valid = top_mac_core_tx_cdc_sink_sink_valid;
assign top_mac_core_tx_cdc_sink_sink_ready = top_mac_core_tx_cdc_cdc_sink_ready;
assign top_mac_core_tx_cdc_cdc_sink_first = top_mac_core_tx_cdc_sink_sink_first;
assign top_mac_core_tx_cdc_cdc_sink_last = top_mac_core_tx_cdc_sink_sink_last;
assign top_mac_core_tx_cdc_cdc_sink_payload_data = top_mac_core_tx_cdc_sink_sink_payload_data;
assign top_mac_core_tx_cdc_cdc_sink_payload_last_be = top_mac_core_tx_cdc_sink_sink_payload_last_be;
assign top_mac_core_tx_cdc_cdc_sink_payload_error = top_mac_core_tx_cdc_sink_sink_payload_error;
assign top_mac_core_tx_cdc_source_source_valid = top_mac_core_tx_cdc_cdc_source_valid;
assign top_mac_core_tx_cdc_cdc_source_ready = top_mac_core_tx_cdc_source_source_ready;
assign top_mac_core_tx_cdc_source_source_first = top_mac_core_tx_cdc_cdc_source_first;
assign top_mac_core_tx_cdc_source_source_last = top_mac_core_tx_cdc_cdc_source_last;
assign top_mac_core_tx_cdc_source_source_payload_data = top_mac_core_tx_cdc_cdc_source_payload_data;
assign top_mac_core_tx_cdc_source_source_payload_last_be = top_mac_core_tx_cdc_cdc_source_payload_last_be;
assign top_mac_core_tx_cdc_source_source_payload_error = top_mac_core_tx_cdc_cdc_source_payload_error;
assign top_mac_core_tx_cdc_cdc_asyncfifo_din = {top_mac_core_tx_cdc_cdc_fifo_in_last, top_mac_core_tx_cdc_cdc_fifo_in_first, top_mac_core_tx_cdc_cdc_fifo_in_payload_error, top_mac_core_tx_cdc_cdc_fifo_in_payload_last_be, top_mac_core_tx_cdc_cdc_fifo_in_payload_data};
assign {top_mac_core_tx_cdc_cdc_fifo_out_last, top_mac_core_tx_cdc_cdc_fifo_out_first, top_mac_core_tx_cdc_cdc_fifo_out_payload_error, top_mac_core_tx_cdc_cdc_fifo_out_payload_last_be, top_mac_core_tx_cdc_cdc_fifo_out_payload_data} = top_mac_core_tx_cdc_cdc_dout;
assign top_mac_core_tx_cdc_cdc_sink_ready = top_mac_core_tx_cdc_cdc_asyncfifo_writable;
assign top_mac_core_tx_cdc_cdc_asyncfifo_we = top_mac_core_tx_cdc_cdc_sink_valid;
assign top_mac_core_tx_cdc_cdc_fifo_in_first = top_mac_core_tx_cdc_cdc_sink_first;
assign top_mac_core_tx_cdc_cdc_fifo_in_last = top_mac_core_tx_cdc_cdc_sink_last;
assign top_mac_core_tx_cdc_cdc_fifo_in_payload_data = top_mac_core_tx_cdc_cdc_sink_payload_data;
assign top_mac_core_tx_cdc_cdc_fifo_in_payload_last_be = top_mac_core_tx_cdc_cdc_sink_payload_last_be;
assign top_mac_core_tx_cdc_cdc_fifo_in_payload_error = top_mac_core_tx_cdc_cdc_sink_payload_error;
assign top_mac_core_tx_cdc_cdc_source_valid = top_mac_core_tx_cdc_cdc_readable;
assign top_mac_core_tx_cdc_cdc_source_first = top_mac_core_tx_cdc_cdc_fifo_out_first;
assign top_mac_core_tx_cdc_cdc_source_last = top_mac_core_tx_cdc_cdc_fifo_out_last;
assign top_mac_core_tx_cdc_cdc_source_payload_data = top_mac_core_tx_cdc_cdc_fifo_out_payload_data;
assign top_mac_core_tx_cdc_cdc_source_payload_last_be = top_mac_core_tx_cdc_cdc_fifo_out_payload_last_be;
assign top_mac_core_tx_cdc_cdc_source_payload_error = top_mac_core_tx_cdc_cdc_fifo_out_payload_error;
assign top_mac_core_tx_cdc_cdc_re = top_mac_core_tx_cdc_cdc_source_ready;
assign top_mac_core_tx_cdc_cdc_asyncfifo_re = (top_mac_core_tx_cdc_cdc_re | (~top_mac_core_tx_cdc_cdc_readable));
assign top_mac_core_tx_cdc_cdc_graycounter0_ce = (top_mac_core_tx_cdc_cdc_asyncfifo_writable & top_mac_core_tx_cdc_cdc_asyncfifo_we);
assign top_mac_core_tx_cdc_cdc_graycounter1_ce = (top_mac_core_tx_cdc_cdc_asyncfifo_readable & top_mac_core_tx_cdc_cdc_asyncfifo_re);
assign top_mac_core_tx_cdc_cdc_asyncfifo_writable = (((top_mac_core_tx_cdc_cdc_graycounter0_q[5] == top_mac_core_tx_cdc_cdc_consume_wdomain[5]) | (top_mac_core_tx_cdc_cdc_graycounter0_q[4] == top_mac_core_tx_cdc_cdc_consume_wdomain[4])) | (top_mac_core_tx_cdc_cdc_graycounter0_q[3:0] != top_mac_core_tx_cdc_cdc_consume_wdomain[3:0]));
assign top_mac_core_tx_cdc_cdc_asyncfifo_readable = (top_mac_core_tx_cdc_cdc_graycounter1_q != top_mac_core_tx_cdc_cdc_produce_rdomain);
assign top_mac_core_tx_cdc_cdc_wrport_adr = top_mac_core_tx_cdc_cdc_graycounter0_q_binary[4:0];
assign top_mac_core_tx_cdc_cdc_wrport_dat_w = top_mac_core_tx_cdc_cdc_asyncfifo_din;
assign top_mac_core_tx_cdc_cdc_wrport_we = top_mac_core_tx_cdc_cdc_graycounter0_ce;
assign top_mac_core_tx_cdc_cdc_rdport_adr = top_mac_core_tx_cdc_cdc_graycounter1_q_next_binary[4:0];
assign top_mac_core_tx_cdc_cdc_asyncfifo_dout = top_mac_core_tx_cdc_cdc_rdport_dat_r;
always @(*) begin
    top_mac_core_tx_cdc_cdc_graycounter0_q_next_binary <= 6'd0;
    if (top_mac_core_tx_cdc_cdc_graycounter0_ce) begin
        top_mac_core_tx_cdc_cdc_graycounter0_q_next_binary <= (top_mac_core_tx_cdc_cdc_graycounter0_q_binary + 1'd1);
    end else begin
        top_mac_core_tx_cdc_cdc_graycounter0_q_next_binary <= top_mac_core_tx_cdc_cdc_graycounter0_q_binary;
    end
end
assign top_mac_core_tx_cdc_cdc_graycounter0_q_next = (top_mac_core_tx_cdc_cdc_graycounter0_q_next_binary ^ top_mac_core_tx_cdc_cdc_graycounter0_q_next_binary[5:1]);
always @(*) begin
    top_mac_core_tx_cdc_cdc_graycounter1_q_next_binary <= 6'd0;
    if (top_mac_core_tx_cdc_cdc_graycounter1_ce) begin
        top_mac_core_tx_cdc_cdc_graycounter1_q_next_binary <= (top_mac_core_tx_cdc_cdc_graycounter1_q_binary + 1'd1);
    end else begin
        top_mac_core_tx_cdc_cdc_graycounter1_q_next_binary <= top_mac_core_tx_cdc_cdc_graycounter1_q_binary;
    end
end
assign top_mac_core_tx_cdc_cdc_graycounter1_q_next = (top_mac_core_tx_cdc_cdc_graycounter1_q_next_binary ^ top_mac_core_tx_cdc_cdc_graycounter1_q_next_binary[5:1]);
assign top_mac_core_tx_padding_counter_done = (top_mac_core_tx_padding_counter >= 6'd59);
always @(*) begin
    liteethmac_txdatapath_liteethmacpaddinginserter_next_state <= 1'd0;
    top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value <= 16'd0;
    top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value_ce <= 1'd0;
    top_mac_core_tx_padding_sink_ready <= 1'd0;
    top_mac_core_tx_padding_source_first <= 1'd0;
    top_mac_core_tx_padding_source_last <= 1'd0;
    top_mac_core_tx_padding_source_payload_data <= 8'd0;
    top_mac_core_tx_padding_source_payload_error <= 1'd0;
    top_mac_core_tx_padding_source_payload_last_be <= 1'd0;
    top_mac_core_tx_padding_source_valid <= 1'd0;
    liteethmac_txdatapath_liteethmacpaddinginserter_next_state <= liteethmac_txdatapath_liteethmacpaddinginserter_state;
    case (liteethmac_txdatapath_liteethmacpaddinginserter_state)
        1'd1: begin
            top_mac_core_tx_padding_source_valid <= 1'd1;
            if (top_mac_core_tx_padding_counter_done) begin
                top_mac_core_tx_padding_source_payload_last_be <= 1'd1;
                top_mac_core_tx_padding_source_last <= 1'd1;
            end
            top_mac_core_tx_padding_source_payload_data <= 1'd0;
            if ((top_mac_core_tx_padding_source_valid & top_mac_core_tx_padding_source_ready)) begin
                top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value <= (top_mac_core_tx_padding_counter + 1'd1);
                top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value_ce <= 1'd1;
                if (top_mac_core_tx_padding_counter_done) begin
                    top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value <= 1'd0;
                    top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value_ce <= 1'd1;
                    liteethmac_txdatapath_liteethmacpaddinginserter_next_state <= 1'd0;
                end
            end
        end
        default: begin
            top_mac_core_tx_padding_source_valid <= top_mac_core_tx_padding_sink_valid;
            top_mac_core_tx_padding_sink_ready <= top_mac_core_tx_padding_source_ready;
            top_mac_core_tx_padding_source_first <= top_mac_core_tx_padding_sink_first;
            top_mac_core_tx_padding_source_last <= top_mac_core_tx_padding_sink_last;
            top_mac_core_tx_padding_source_payload_data <= top_mac_core_tx_padding_sink_payload_data;
            top_mac_core_tx_padding_source_payload_last_be <= top_mac_core_tx_padding_sink_payload_last_be;
            top_mac_core_tx_padding_source_payload_error <= top_mac_core_tx_padding_sink_payload_error;
            if ((top_mac_core_tx_padding_source_valid & top_mac_core_tx_padding_source_ready)) begin
                top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value <= (top_mac_core_tx_padding_counter + 1'd1);
                top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value_ce <= 1'd1;
                if (top_mac_core_tx_padding_sink_last) begin
                    if ((~top_mac_core_tx_padding_counter_done)) begin
                        top_mac_core_tx_padding_source_last <= 1'd0;
                        top_mac_core_tx_padding_source_payload_last_be <= 1'd0;
                        liteethmac_txdatapath_liteethmacpaddinginserter_next_state <= 1'd1;
                    end else begin
                        if (((top_mac_core_tx_padding_counter == 6'd59) & (top_mac_core_tx_padding_sink_payload_last_be < 1'd1))) begin
                            top_mac_core_tx_padding_source_payload_last_be <= 1'd1;
                        end else begin
                            top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value <= 1'd0;
                            top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value_ce <= 1'd1;
                        end
                    end
                end
            end
        end
    endcase
end
assign top_mac_core_tx_crc_data0 = top_mac_core_tx_crc_sink_payload_data;
assign top_mac_core_tx_crc_be = top_mac_core_tx_crc_sink_payload_last_be;
assign top_mac_core_tx_crc_cnt_done = (top_mac_core_tx_crc_cnt == 1'd0);
assign top_mac_core_tx_crc_sink_valid = top_mac_core_tx_crc_source_source_valid;
assign top_mac_core_tx_crc_source_source_ready = top_mac_core_tx_crc_sink_ready;
assign top_mac_core_tx_crc_sink_first = top_mac_core_tx_crc_source_source_first;
assign top_mac_core_tx_crc_sink_last = top_mac_core_tx_crc_source_source_last;
assign top_mac_core_tx_crc_sink_payload_data = top_mac_core_tx_crc_source_source_payload_data;
assign top_mac_core_tx_crc_sink_payload_last_be = top_mac_core_tx_crc_source_source_payload_last_be;
assign top_mac_core_tx_crc_sink_payload_error = top_mac_core_tx_crc_source_source_payload_error;
assign top_mac_core_tx_crc_data1 = top_mac_core_tx_crc_data0;
assign top_mac_core_tx_crc_crc_prev = top_mac_core_tx_crc_reg;
always @(*) begin
    top_mac_core_tx_crc_error <= 1'd0;
    top_mac_core_tx_crc_value <= 32'd0;
    if (top_mac_core_tx_crc_be) begin
        top_mac_core_tx_crc_value <= ({top_mac_core_tx_crc_crc_next[0], top_mac_core_tx_crc_crc_next[1], top_mac_core_tx_crc_crc_next[2], top_mac_core_tx_crc_crc_next[3], top_mac_core_tx_crc_crc_next[4], top_mac_core_tx_crc_crc_next[5], top_mac_core_tx_crc_crc_next[6], top_mac_core_tx_crc_crc_next[7], top_mac_core_tx_crc_crc_next[8], top_mac_core_tx_crc_crc_next[9], top_mac_core_tx_crc_crc_next[10], top_mac_core_tx_crc_crc_next[11], top_mac_core_tx_crc_crc_next[12], top_mac_core_tx_crc_crc_next[13], top_mac_core_tx_crc_crc_next[14], top_mac_core_tx_crc_crc_next[15], top_mac_core_tx_crc_crc_next[16], top_mac_core_tx_crc_crc_next[17], top_mac_core_tx_crc_crc_next[18], top_mac_core_tx_crc_crc_next[19], top_mac_core_tx_crc_crc_next[20], top_mac_core_tx_crc_crc_next[21], top_mac_core_tx_crc_crc_next[22], top_mac_core_tx_crc_crc_next[23], top_mac_core_tx_crc_crc_next[24], top_mac_core_tx_crc_crc_next[25], top_mac_core_tx_crc_crc_next[26], top_mac_core_tx_crc_crc_next[27], top_mac_core_tx_crc_crc_next[28], top_mac_core_tx_crc_crc_next[29], top_mac_core_tx_crc_crc_next[30], top_mac_core_tx_crc_crc_next[31]} ^ 32'd4294967295);
        top_mac_core_tx_crc_error <= (top_mac_core_tx_crc_crc_next != 32'd3338984827);
    end
end
always @(*) begin
    top_mac_core_tx_crc_crc_next <= 32'd0;
    top_mac_core_tx_crc_crc_next[0] <= (((top_mac_core_tx_crc_crc_prev[24] ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[1] <= (((((((top_mac_core_tx_crc_crc_prev[25] ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_data1[6]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[2] <= (((((((((top_mac_core_tx_crc_crc_prev[26] ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_data1[6]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[3] <= (((((((top_mac_core_tx_crc_crc_prev[27] ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_data1[6]);
    top_mac_core_tx_crc_crc_next[4] <= (((((((((top_mac_core_tx_crc_crc_prev[28] ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[5] <= (((((((((((((top_mac_core_tx_crc_crc_prev[29] ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_data1[6]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[6] <= (((((((((((top_mac_core_tx_crc_crc_prev[30] ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_data1[6]);
    top_mac_core_tx_crc_crc_next[7] <= (((((((((top_mac_core_tx_crc_crc_prev[31] ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[8] <= ((((((((top_mac_core_tx_crc_crc_prev[0] ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_data1[6]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[9] <= ((((((((top_mac_core_tx_crc_crc_prev[1] ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_data1[6]);
    top_mac_core_tx_crc_crc_next[10] <= ((((((((top_mac_core_tx_crc_crc_prev[2] ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[11] <= ((((((((top_mac_core_tx_crc_crc_prev[3] ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_data1[6]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[12] <= ((((((((((((top_mac_core_tx_crc_crc_prev[4] ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_data1[6]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[13] <= ((((((((((((top_mac_core_tx_crc_crc_prev[5] ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_data1[6]);
    top_mac_core_tx_crc_crc_next[14] <= ((((((((((top_mac_core_tx_crc_crc_prev[6] ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]);
    top_mac_core_tx_crc_crc_next[15] <= ((((((((top_mac_core_tx_crc_crc_prev[7] ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]);
    top_mac_core_tx_crc_crc_next[16] <= ((((((top_mac_core_tx_crc_crc_prev[8] ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[17] <= ((((((top_mac_core_tx_crc_crc_prev[9] ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_data1[6]);
    top_mac_core_tx_crc_crc_next[18] <= ((((((top_mac_core_tx_crc_crc_prev[10] ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]);
    top_mac_core_tx_crc_crc_next[19] <= ((((top_mac_core_tx_crc_crc_prev[11] ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]);
    top_mac_core_tx_crc_crc_next[20] <= ((top_mac_core_tx_crc_crc_prev[12] ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]);
    top_mac_core_tx_crc_crc_next[21] <= ((top_mac_core_tx_crc_crc_prev[13] ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]);
    top_mac_core_tx_crc_crc_next[22] <= ((top_mac_core_tx_crc_crc_prev[14] ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[23] <= ((((((top_mac_core_tx_crc_crc_prev[15] ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_data1[6]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[24] <= ((((((top_mac_core_tx_crc_crc_prev[16] ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_data1[6]);
    top_mac_core_tx_crc_crc_next[25] <= ((((top_mac_core_tx_crc_crc_prev[17] ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]);
    top_mac_core_tx_crc_crc_next[26] <= ((((((((top_mac_core_tx_crc_crc_prev[18] ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]) ^ top_mac_core_tx_crc_crc_prev[24]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_data1[7]);
    top_mac_core_tx_crc_crc_next[27] <= ((((((((top_mac_core_tx_crc_crc_prev[19] ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]) ^ top_mac_core_tx_crc_crc_prev[25]) ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_data1[6]);
    top_mac_core_tx_crc_crc_next[28] <= ((((((top_mac_core_tx_crc_crc_prev[20] ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]) ^ top_mac_core_tx_crc_crc_prev[26]) ^ top_mac_core_tx_crc_data1[5]);
    top_mac_core_tx_crc_crc_next[29] <= ((((((top_mac_core_tx_crc_crc_prev[21] ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_crc_prev[30]) ^ top_mac_core_tx_crc_data1[1]) ^ top_mac_core_tx_crc_crc_prev[27]) ^ top_mac_core_tx_crc_data1[4]);
    top_mac_core_tx_crc_crc_next[30] <= ((((top_mac_core_tx_crc_crc_prev[22] ^ top_mac_core_tx_crc_crc_prev[31]) ^ top_mac_core_tx_crc_data1[0]) ^ top_mac_core_tx_crc_crc_prev[28]) ^ top_mac_core_tx_crc_data1[3]);
    top_mac_core_tx_crc_crc_next[31] <= ((top_mac_core_tx_crc_crc_prev[23] ^ top_mac_core_tx_crc_crc_prev[29]) ^ top_mac_core_tx_crc_data1[2]);
end
always @(*) begin
    liteethmac_txdatapath_bufferizeendpoints_next_state <= 2'd0;
    top_mac_core_tx_crc_ce <= 1'd0;
    top_mac_core_tx_crc_crc_packet_liteethmac_clockdomainsrenamer1_next_value0 <= 32'd0;
    top_mac_core_tx_crc_crc_packet_liteethmac_clockdomainsrenamer1_next_value_ce0 <= 1'd0;
    top_mac_core_tx_crc_is_ongoing0 <= 1'd0;
    top_mac_core_tx_crc_is_ongoing1 <= 1'd0;
    top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value1 <= 1'd0;
    top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value_ce1 <= 1'd0;
    top_mac_core_tx_crc_reset <= 1'd0;
    top_mac_core_tx_crc_sink_ready <= 1'd0;
    top_mac_core_tx_crc_source_first <= 1'd0;
    top_mac_core_tx_crc_source_last <= 1'd0;
    top_mac_core_tx_crc_source_payload_data <= 8'd0;
    top_mac_core_tx_crc_source_payload_error <= 1'd0;
    top_mac_core_tx_crc_source_payload_last_be <= 1'd0;
    top_mac_core_tx_crc_source_valid <= 1'd0;
    liteethmac_txdatapath_bufferizeendpoints_next_state <= liteethmac_txdatapath_bufferizeendpoints_state;
    case (liteethmac_txdatapath_bufferizeendpoints_state)
        1'd1: begin
            top_mac_core_tx_crc_ce <= (top_mac_core_tx_crc_sink_valid & top_mac_core_tx_crc_source_ready);
            top_mac_core_tx_crc_source_valid <= top_mac_core_tx_crc_sink_valid;
            top_mac_core_tx_crc_sink_ready <= top_mac_core_tx_crc_source_ready;
            top_mac_core_tx_crc_source_first <= top_mac_core_tx_crc_sink_first;
            top_mac_core_tx_crc_source_last <= top_mac_core_tx_crc_sink_last;
            top_mac_core_tx_crc_source_payload_data <= top_mac_core_tx_crc_sink_payload_data;
            top_mac_core_tx_crc_source_payload_last_be <= top_mac_core_tx_crc_sink_payload_last_be;
            top_mac_core_tx_crc_source_payload_error <= top_mac_core_tx_crc_sink_payload_error;
            top_mac_core_tx_crc_source_last <= 1'd0;
            top_mac_core_tx_crc_source_payload_last_be <= 1'd0;
            if (top_mac_core_tx_crc_sink_last) begin
                if (top_mac_core_tx_crc_sink_payload_last_be) begin
                    top_mac_core_tx_crc_source_payload_data <= complexslicelowerer_slice_proxy[7:0];
                end
                if ((1'd0 & (top_mac_core_tx_crc_sink_payload_last_be <= 4'd15))) begin
                    top_mac_core_tx_crc_source_last <= 1'd1;
                    top_mac_core_tx_crc_source_payload_last_be <= (top_mac_core_tx_crc_sink_payload_last_be <<< -3'd3);
                end
            end
            if (((top_mac_core_tx_crc_sink_valid & top_mac_core_tx_crc_sink_last) & top_mac_core_tx_crc_source_ready)) begin
                if ((1'd0 & (top_mac_core_tx_crc_sink_payload_last_be <= 4'd15))) begin
                    liteethmac_txdatapath_bufferizeendpoints_next_state <= 1'd0;
                end else begin
                    top_mac_core_tx_crc_crc_packet_liteethmac_clockdomainsrenamer1_next_value0 <= top_mac_core_tx_crc_value;
                    top_mac_core_tx_crc_crc_packet_liteethmac_clockdomainsrenamer1_next_value_ce0 <= 1'd1;
                    if (1'd0) begin
                        top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value1 <= (top_mac_core_tx_crc_sink_payload_last_be >>> 3'd4);
                        top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value_ce1 <= 1'd1;
                    end else begin
                        top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value1 <= top_mac_core_tx_crc_sink_payload_last_be;
                        top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value_ce1 <= 1'd1;
                    end
                    liteethmac_txdatapath_bufferizeendpoints_next_state <= 2'd2;
                end
            end
        end
        2'd2: begin
            top_mac_core_tx_crc_source_valid <= 1'd1;
            case (top_mac_core_tx_crc_cnt)
                1'd0: begin
                    top_mac_core_tx_crc_source_payload_data <= top_mac_core_tx_crc_crc_packet[31:24];
                end
                1'd1: begin
                    top_mac_core_tx_crc_source_payload_data <= top_mac_core_tx_crc_crc_packet[23:16];
                end
                2'd2: begin
                    top_mac_core_tx_crc_source_payload_data <= top_mac_core_tx_crc_crc_packet[15:8];
                end
                default: begin
                    top_mac_core_tx_crc_source_payload_data <= top_mac_core_tx_crc_crc_packet[7:0];
                end
            endcase
            if (top_mac_core_tx_crc_cnt_done) begin
                top_mac_core_tx_crc_source_last <= 1'd1;
                if (top_mac_core_tx_crc_source_ready) begin
                    liteethmac_txdatapath_bufferizeendpoints_next_state <= 1'd0;
                end
            end
            top_mac_core_tx_crc_is_ongoing1 <= 1'd1;
        end
        default: begin
            top_mac_core_tx_crc_reset <= 1'd1;
            top_mac_core_tx_crc_sink_ready <= 1'd1;
            if (top_mac_core_tx_crc_sink_valid) begin
                top_mac_core_tx_crc_sink_ready <= 1'd0;
                liteethmac_txdatapath_bufferizeendpoints_next_state <= 1'd1;
            end
            top_mac_core_tx_crc_is_ongoing0 <= 1'd1;
        end
    endcase
end
assign top_mac_core_tx_crc_pipe_valid_sink_ready = ((~top_mac_core_tx_crc_pipe_valid_source_valid) | top_mac_core_tx_crc_pipe_valid_source_ready);
assign top_mac_core_tx_crc_pipe_valid_sink_valid = top_mac_core_tx_crc_sink_sink_valid;
assign top_mac_core_tx_crc_sink_sink_ready = top_mac_core_tx_crc_pipe_valid_sink_ready;
assign top_mac_core_tx_crc_pipe_valid_sink_first = top_mac_core_tx_crc_sink_sink_first;
assign top_mac_core_tx_crc_pipe_valid_sink_last = top_mac_core_tx_crc_sink_sink_last;
assign top_mac_core_tx_crc_pipe_valid_sink_payload_data = top_mac_core_tx_crc_sink_sink_payload_data;
assign top_mac_core_tx_crc_pipe_valid_sink_payload_last_be = top_mac_core_tx_crc_sink_sink_payload_last_be;
assign top_mac_core_tx_crc_pipe_valid_sink_payload_error = top_mac_core_tx_crc_sink_sink_payload_error;
assign top_mac_core_tx_crc_source_source_valid = top_mac_core_tx_crc_pipe_valid_source_valid;
assign top_mac_core_tx_crc_pipe_valid_source_ready = top_mac_core_tx_crc_source_source_ready;
assign top_mac_core_tx_crc_source_source_first = top_mac_core_tx_crc_pipe_valid_source_first;
assign top_mac_core_tx_crc_source_source_last = top_mac_core_tx_crc_pipe_valid_source_last;
assign top_mac_core_tx_crc_source_source_payload_data = top_mac_core_tx_crc_pipe_valid_source_payload_data;
assign top_mac_core_tx_crc_source_source_payload_last_be = top_mac_core_tx_crc_pipe_valid_source_payload_last_be;
assign top_mac_core_tx_crc_source_source_payload_error = top_mac_core_tx_crc_pipe_valid_source_payload_error;
assign top_mac_core_tx_preamble_source_payload_last_be = top_mac_core_tx_preamble_sink_payload_last_be;
always @(*) begin
    liteethmac_txdatapath_liteethmacpreambleinserter_next_state <= 2'd0;
    top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value <= 3'd0;
    top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value_ce <= 1'd0;
    top_mac_core_tx_preamble_sink_ready <= 1'd0;
    top_mac_core_tx_preamble_source_first <= 1'd0;
    top_mac_core_tx_preamble_source_last <= 1'd0;
    top_mac_core_tx_preamble_source_payload_data <= 8'd0;
    top_mac_core_tx_preamble_source_payload_error <= 1'd0;
    top_mac_core_tx_preamble_source_valid <= 1'd0;
    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_sink_payload_data;
    liteethmac_txdatapath_liteethmacpreambleinserter_next_state <= liteethmac_txdatapath_liteethmacpreambleinserter_state;
    case (liteethmac_txdatapath_liteethmacpreambleinserter_state)
        1'd1: begin
            top_mac_core_tx_preamble_source_valid <= 1'd1;
            case (top_mac_core_tx_preamble_count)
                1'd0: begin
                    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_preamble[7:0];
                end
                1'd1: begin
                    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_preamble[15:8];
                end
                2'd2: begin
                    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_preamble[23:16];
                end
                2'd3: begin
                    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_preamble[31:24];
                end
                3'd4: begin
                    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_preamble[39:32];
                end
                3'd5: begin
                    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_preamble[47:40];
                end
                3'd6: begin
                    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_preamble[55:48];
                end
                default: begin
                    top_mac_core_tx_preamble_source_payload_data <= top_mac_core_tx_preamble_preamble[63:56];
                end
            endcase
            if (top_mac_core_tx_preamble_source_ready) begin
                if ((top_mac_core_tx_preamble_count == 3'd7)) begin
                    liteethmac_txdatapath_liteethmacpreambleinserter_next_state <= 2'd2;
                end else begin
                    top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value <= (top_mac_core_tx_preamble_count + 1'd1);
                    top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value_ce <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_mac_core_tx_preamble_source_valid <= top_mac_core_tx_preamble_sink_valid;
            top_mac_core_tx_preamble_sink_ready <= top_mac_core_tx_preamble_source_ready;
            top_mac_core_tx_preamble_source_first <= top_mac_core_tx_preamble_sink_first;
            top_mac_core_tx_preamble_source_last <= top_mac_core_tx_preamble_sink_last;
            top_mac_core_tx_preamble_source_payload_error <= top_mac_core_tx_preamble_sink_payload_error;
            if (((top_mac_core_tx_preamble_sink_valid & top_mac_core_tx_preamble_sink_last) & top_mac_core_tx_preamble_source_ready)) begin
                liteethmac_txdatapath_liteethmacpreambleinserter_next_state <= 1'd0;
            end
        end
        default: begin
            top_mac_core_tx_preamble_sink_ready <= 1'd1;
            top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value <= 1'd0;
            top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value_ce <= 1'd1;
            if (top_mac_core_tx_preamble_sink_valid) begin
                top_mac_core_tx_preamble_sink_ready <= 1'd0;
                liteethmac_txdatapath_liteethmacpreambleinserter_next_state <= 1'd1;
            end
        end
    endcase
end
always @(*) begin
    liteethmac_txdatapath_liteethmacgap_next_state <= 1'd0;
    top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value <= 4'd0;
    top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value_ce <= 1'd0;
    top_mac_core_tx_gap_sink_ready <= 1'd0;
    top_mac_core_tx_gap_source_first <= 1'd0;
    top_mac_core_tx_gap_source_last <= 1'd0;
    top_mac_core_tx_gap_source_payload_data <= 8'd0;
    top_mac_core_tx_gap_source_payload_error <= 1'd0;
    top_mac_core_tx_gap_source_payload_last_be <= 1'd0;
    top_mac_core_tx_gap_source_valid <= 1'd0;
    liteethmac_txdatapath_liteethmacgap_next_state <= liteethmac_txdatapath_liteethmacgap_state;
    case (liteethmac_txdatapath_liteethmacgap_state)
        1'd1: begin
            top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value <= (top_mac_core_tx_gap_counter + 1'd1);
            top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value_ce <= 1'd1;
            if ((top_mac_core_tx_gap_counter == 4'd11)) begin
                liteethmac_txdatapath_liteethmacgap_next_state <= 1'd0;
            end
        end
        default: begin
            top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value <= 1'd0;
            top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value_ce <= 1'd1;
            top_mac_core_tx_gap_source_valid <= top_mac_core_tx_gap_sink_valid;
            top_mac_core_tx_gap_sink_ready <= top_mac_core_tx_gap_source_ready;
            top_mac_core_tx_gap_source_first <= top_mac_core_tx_gap_sink_first;
            top_mac_core_tx_gap_source_last <= top_mac_core_tx_gap_sink_last;
            top_mac_core_tx_gap_source_payload_data <= top_mac_core_tx_gap_sink_payload_data;
            top_mac_core_tx_gap_source_payload_last_be <= top_mac_core_tx_gap_sink_payload_last_be;
            top_mac_core_tx_gap_source_payload_error <= top_mac_core_tx_gap_sink_payload_error;
            if (((top_mac_core_tx_gap_sink_valid & top_mac_core_tx_gap_sink_last) & top_mac_core_tx_gap_sink_ready)) begin
                liteethmac_txdatapath_liteethmacgap_next_state <= 1'd1;
            end
        end
    endcase
end
assign top_mac_core_tx_cdc_sink_sink_valid = top_mac_core_sink_valid;
assign top_mac_core_sink_ready = top_mac_core_tx_cdc_sink_sink_ready;
assign top_mac_core_tx_cdc_sink_sink_first = top_mac_core_sink_first;
assign top_mac_core_tx_cdc_sink_sink_last = top_mac_core_sink_last;
assign top_mac_core_tx_cdc_sink_sink_payload_data = top_mac_core_sink_payload_data;
assign top_mac_core_tx_cdc_sink_sink_payload_last_be = top_mac_core_sink_payload_last_be;
assign top_mac_core_tx_cdc_sink_sink_payload_error = top_mac_core_sink_payload_error;
assign top_mac_core_tx_padding_sink_valid = top_mac_core_tx_cdc_source_source_valid;
assign top_mac_core_tx_cdc_source_source_ready = top_mac_core_tx_padding_sink_ready;
assign top_mac_core_tx_padding_sink_first = top_mac_core_tx_cdc_source_source_first;
assign top_mac_core_tx_padding_sink_last = top_mac_core_tx_cdc_source_source_last;
assign top_mac_core_tx_padding_sink_payload_data = top_mac_core_tx_cdc_source_source_payload_data;
assign top_mac_core_tx_padding_sink_payload_last_be = top_mac_core_tx_cdc_source_source_payload_last_be;
assign top_mac_core_tx_padding_sink_payload_error = top_mac_core_tx_cdc_source_source_payload_error;
assign top_mac_core_tx_crc_sink_sink_valid = top_mac_core_tx_padding_source_valid;
assign top_mac_core_tx_padding_source_ready = top_mac_core_tx_crc_sink_sink_ready;
assign top_mac_core_tx_crc_sink_sink_first = top_mac_core_tx_padding_source_first;
assign top_mac_core_tx_crc_sink_sink_last = top_mac_core_tx_padding_source_last;
assign top_mac_core_tx_crc_sink_sink_payload_data = top_mac_core_tx_padding_source_payload_data;
assign top_mac_core_tx_crc_sink_sink_payload_last_be = top_mac_core_tx_padding_source_payload_last_be;
assign top_mac_core_tx_crc_sink_sink_payload_error = top_mac_core_tx_padding_source_payload_error;
assign top_mac_core_tx_preamble_sink_valid = top_mac_core_tx_crc_source_valid;
assign top_mac_core_tx_crc_source_ready = top_mac_core_tx_preamble_sink_ready;
assign top_mac_core_tx_preamble_sink_first = top_mac_core_tx_crc_source_first;
assign top_mac_core_tx_preamble_sink_last = top_mac_core_tx_crc_source_last;
assign top_mac_core_tx_preamble_sink_payload_data = top_mac_core_tx_crc_source_payload_data;
assign top_mac_core_tx_preamble_sink_payload_last_be = top_mac_core_tx_crc_source_payload_last_be;
assign top_mac_core_tx_preamble_sink_payload_error = top_mac_core_tx_crc_source_payload_error;
assign top_mac_core_tx_gap_sink_valid = top_mac_core_tx_preamble_source_valid;
assign top_mac_core_tx_preamble_source_ready = top_mac_core_tx_gap_sink_ready;
assign top_mac_core_tx_gap_sink_first = top_mac_core_tx_preamble_source_first;
assign top_mac_core_tx_gap_sink_last = top_mac_core_tx_preamble_source_last;
assign top_mac_core_tx_gap_sink_payload_data = top_mac_core_tx_preamble_source_payload_data;
assign top_mac_core_tx_gap_sink_payload_last_be = top_mac_core_tx_preamble_source_payload_last_be;
assign top_mac_core_tx_gap_sink_payload_error = top_mac_core_tx_preamble_source_payload_error;
assign top_k7_1000basex_pcs_sink_sink_valid = top_mac_core_tx_gap_source_valid;
assign top_mac_core_tx_gap_source_ready = top_k7_1000basex_pcs_sink_sink_ready;
assign top_k7_1000basex_pcs_sink_sink_first = top_mac_core_tx_gap_source_first;
assign top_k7_1000basex_pcs_sink_sink_last = top_mac_core_tx_gap_source_last;
assign top_k7_1000basex_pcs_sink_sink_payload_data = top_mac_core_tx_gap_source_payload_data;
assign top_k7_1000basex_pcs_sink_sink_payload_last_be = top_mac_core_tx_gap_source_payload_last_be;
assign top_k7_1000basex_pcs_sink_sink_payload_error = top_mac_core_tx_gap_source_payload_error;
assign top_mac_core_pulsesynchronizer0_i = top_mac_core_rx_preamble_error;
assign top_mac_core_pulsesynchronizer1_i = top_mac_core_liteethmaccrc32checker_error;
assign top_mac_core_rx_preamble_source_payload_data = top_mac_core_rx_preamble_sink_payload_data;
assign top_mac_core_rx_preamble_source_payload_last_be = top_mac_core_rx_preamble_sink_payload_last_be;
always @(*) begin
    liteethmac_rxdatapath_liteethmacpreamblechecker_next_state <= 1'd0;
    top_mac_core_rx_preamble_error <= 1'd0;
    top_mac_core_rx_preamble_sink_ready <= 1'd0;
    top_mac_core_rx_preamble_source_first <= 1'd0;
    top_mac_core_rx_preamble_source_last <= 1'd0;
    top_mac_core_rx_preamble_source_payload_error <= 1'd0;
    top_mac_core_rx_preamble_source_valid <= 1'd0;
    liteethmac_rxdatapath_liteethmacpreamblechecker_next_state <= liteethmac_rxdatapath_liteethmacpreamblechecker_state;
    case (liteethmac_rxdatapath_liteethmacpreamblechecker_state)
        1'd1: begin
            top_mac_core_rx_preamble_source_valid <= top_mac_core_rx_preamble_sink_valid;
            top_mac_core_rx_preamble_sink_ready <= top_mac_core_rx_preamble_source_ready;
            top_mac_core_rx_preamble_source_first <= top_mac_core_rx_preamble_sink_first;
            top_mac_core_rx_preamble_source_last <= top_mac_core_rx_preamble_sink_last;
            top_mac_core_rx_preamble_source_payload_error <= top_mac_core_rx_preamble_sink_payload_error;
            if (((top_mac_core_rx_preamble_source_valid & top_mac_core_rx_preamble_source_last) & top_mac_core_rx_preamble_source_ready)) begin
                liteethmac_rxdatapath_liteethmacpreamblechecker_next_state <= 1'd0;
            end
        end
        default: begin
            top_mac_core_rx_preamble_sink_ready <= 1'd1;
            if (((top_mac_core_rx_preamble_sink_valid & (~top_mac_core_rx_preamble_sink_last)) & (top_mac_core_rx_preamble_sink_payload_data == top_mac_core_rx_preamble_preamble[63:56]))) begin
                liteethmac_rxdatapath_liteethmacpreamblechecker_next_state <= 1'd1;
            end
            if ((top_mac_core_rx_preamble_sink_valid & top_mac_core_rx_preamble_sink_last)) begin
                top_mac_core_rx_preamble_error <= 1'd1;
            end
        end
    endcase
end
assign top_mac_core_pulsesynchronizer0_o = (top_mac_core_pulsesynchronizer0_toggle_o ^ top_mac_core_pulsesynchronizer0_toggle_o_r);
assign top_mac_core_liteethmaccrc32checker_fifo_full = (top_mac_core_liteethmaccrc32checker_syncfifo_level == 3'd4);
assign top_mac_core_liteethmaccrc32checker_fifo_in = (top_mac_core_liteethmaccrc32checker_sink_sink_valid & ((~top_mac_core_liteethmaccrc32checker_fifo_full) | top_mac_core_liteethmaccrc32checker_fifo_out));
assign top_mac_core_liteethmaccrc32checker_fifo_out = (top_mac_core_liteethmaccrc32checker_source_source_valid & top_mac_core_liteethmaccrc32checker_source_source_ready);
assign top_mac_core_liteethmaccrc32checker_syncfifo_sink_first = top_mac_core_liteethmaccrc32checker_sink_sink_first;
assign top_mac_core_liteethmaccrc32checker_syncfifo_sink_last = top_mac_core_liteethmaccrc32checker_sink_sink_last;
assign top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_data = top_mac_core_liteethmaccrc32checker_sink_sink_payload_data;
assign top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_last_be = top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be;
assign top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_error = top_mac_core_liteethmaccrc32checker_sink_sink_payload_error;
always @(*) begin
    top_mac_core_liteethmaccrc32checker_syncfifo_sink_valid <= 1'd0;
    top_mac_core_liteethmaccrc32checker_syncfifo_sink_valid <= top_mac_core_liteethmaccrc32checker_sink_sink_valid;
    top_mac_core_liteethmaccrc32checker_syncfifo_sink_valid <= top_mac_core_liteethmaccrc32checker_fifo_in;
end
always @(*) begin
    top_mac_core_liteethmaccrc32checker_sink_sink_ready <= 1'd0;
    top_mac_core_liteethmaccrc32checker_sink_sink_ready <= top_mac_core_liteethmaccrc32checker_syncfifo_sink_ready;
    top_mac_core_liteethmaccrc32checker_sink_sink_ready <= top_mac_core_liteethmaccrc32checker_fifo_in;
end
assign top_mac_core_liteethmaccrc32checker_crc_data0 = top_mac_core_liteethmaccrc32checker_sink_sink_payload_data;
assign top_mac_core_liteethmaccrc32checker_crc_be = top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be;
assign top_mac_core_liteethmaccrc32checker_source_source_first = top_mac_core_liteethmaccrc32checker_syncfifo_source_first;
assign top_mac_core_liteethmaccrc32checker_source_source_payload_data = top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_data;
assign top_mac_core_liteethmaccrc32checker_sink_sink_valid = top_mac_core_bufferizeendpoints_source_source_valid;
assign top_mac_core_bufferizeendpoints_source_source_ready = top_mac_core_liteethmaccrc32checker_sink_sink_ready;
assign top_mac_core_liteethmaccrc32checker_sink_sink_first = top_mac_core_bufferizeendpoints_source_source_first;
assign top_mac_core_liteethmaccrc32checker_sink_sink_last = top_mac_core_bufferizeendpoints_source_source_last;
assign top_mac_core_liteethmaccrc32checker_sink_sink_payload_data = top_mac_core_bufferizeendpoints_source_source_payload_data;
assign top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be = top_mac_core_bufferizeendpoints_source_source_payload_last_be;
assign top_mac_core_liteethmaccrc32checker_sink_sink_payload_error = top_mac_core_bufferizeendpoints_source_source_payload_error;
assign top_mac_core_liteethmaccrc32checker_crc_data1 = top_mac_core_liteethmaccrc32checker_crc_data0;
assign top_mac_core_liteethmaccrc32checker_crc_crc_prev = top_mac_core_liteethmaccrc32checker_crc_reg;
always @(*) begin
    top_mac_core_liteethmaccrc32checker_crc_error0 <= 1'd0;
    top_mac_core_liteethmaccrc32checker_crc_value <= 32'd0;
    if (top_mac_core_liteethmaccrc32checker_crc_be) begin
        top_mac_core_liteethmaccrc32checker_crc_value <= ({top_mac_core_liteethmaccrc32checker_crc_crc_next[0], top_mac_core_liteethmaccrc32checker_crc_crc_next[1], top_mac_core_liteethmaccrc32checker_crc_crc_next[2], top_mac_core_liteethmaccrc32checker_crc_crc_next[3], top_mac_core_liteethmaccrc32checker_crc_crc_next[4], top_mac_core_liteethmaccrc32checker_crc_crc_next[5], top_mac_core_liteethmaccrc32checker_crc_crc_next[6], top_mac_core_liteethmaccrc32checker_crc_crc_next[7], top_mac_core_liteethmaccrc32checker_crc_crc_next[8], top_mac_core_liteethmaccrc32checker_crc_crc_next[9], top_mac_core_liteethmaccrc32checker_crc_crc_next[10], top_mac_core_liteethmaccrc32checker_crc_crc_next[11], top_mac_core_liteethmaccrc32checker_crc_crc_next[12], top_mac_core_liteethmaccrc32checker_crc_crc_next[13], top_mac_core_liteethmaccrc32checker_crc_crc_next[14], top_mac_core_liteethmaccrc32checker_crc_crc_next[15], top_mac_core_liteethmaccrc32checker_crc_crc_next[16], top_mac_core_liteethmaccrc32checker_crc_crc_next[17], top_mac_core_liteethmaccrc32checker_crc_crc_next[18], top_mac_core_liteethmaccrc32checker_crc_crc_next[19], top_mac_core_liteethmaccrc32checker_crc_crc_next[20], top_mac_core_liteethmaccrc32checker_crc_crc_next[21], top_mac_core_liteethmaccrc32checker_crc_crc_next[22], top_mac_core_liteethmaccrc32checker_crc_crc_next[23], top_mac_core_liteethmaccrc32checker_crc_crc_next[24], top_mac_core_liteethmaccrc32checker_crc_crc_next[25], top_mac_core_liteethmaccrc32checker_crc_crc_next[26], top_mac_core_liteethmaccrc32checker_crc_crc_next[27], top_mac_core_liteethmaccrc32checker_crc_crc_next[28], top_mac_core_liteethmaccrc32checker_crc_crc_next[29], top_mac_core_liteethmaccrc32checker_crc_crc_next[30], top_mac_core_liteethmaccrc32checker_crc_crc_next[31]} ^ 32'd4294967295);
        top_mac_core_liteethmaccrc32checker_crc_error0 <= (top_mac_core_liteethmaccrc32checker_crc_crc_next != 32'd3338984827);
    end
end
always @(*) begin
    top_mac_core_liteethmaccrc32checker_crc_crc_next <= 32'd0;
    top_mac_core_liteethmaccrc32checker_crc_crc_next[0] <= (((top_mac_core_liteethmaccrc32checker_crc_crc_prev[24] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[1] <= (((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[25] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[2] <= (((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[26] ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[3] <= (((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[27] ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[4] <= (((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[28] ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[5] <= (((((((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[29] ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[6] <= (((((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[30] ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[7] <= (((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[31] ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[8] <= ((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[0] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[9] <= ((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[1] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[10] <= ((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[2] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[11] <= ((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[3] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[12] <= ((((((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[4] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[13] <= ((((((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[5] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[14] <= ((((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[6] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[15] <= ((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[7] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[16] <= ((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[8] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[17] <= ((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[9] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[18] <= ((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[10] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[19] <= ((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[11] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[20] <= ((top_mac_core_liteethmaccrc32checker_crc_crc_prev[12] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[21] <= ((top_mac_core_liteethmaccrc32checker_crc_crc_prev[13] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[22] <= ((top_mac_core_liteethmaccrc32checker_crc_crc_prev[14] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[23] <= ((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[15] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[24] <= ((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[16] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[25] <= ((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[17] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[26] <= ((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[18] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[24]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[7]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[27] <= ((((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[19] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[25]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[6]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[28] <= ((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[20] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[26]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[5]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[29] <= ((((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[21] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[30]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[1]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[27]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[4]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[30] <= ((((top_mac_core_liteethmaccrc32checker_crc_crc_prev[22] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[31]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[0]) ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[28]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[3]);
    top_mac_core_liteethmaccrc32checker_crc_crc_next[31] <= ((top_mac_core_liteethmaccrc32checker_crc_crc_prev[23] ^ top_mac_core_liteethmaccrc32checker_crc_crc_prev[29]) ^ top_mac_core_liteethmaccrc32checker_crc_data1[2]);
end
assign top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_din = {top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_last, top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_first, top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_error, top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_last_be, top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_data};
assign {top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_last, top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_first, top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_error, top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_last_be, top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_data} = top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_dout;
assign top_mac_core_liteethmaccrc32checker_syncfifo_sink_ready = top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_writable;
assign top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_we = top_mac_core_liteethmaccrc32checker_syncfifo_sink_valid;
assign top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_first = top_mac_core_liteethmaccrc32checker_syncfifo_sink_first;
assign top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_last = top_mac_core_liteethmaccrc32checker_syncfifo_sink_last;
assign top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_data = top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_data;
assign top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_last_be = top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_last_be;
assign top_mac_core_liteethmaccrc32checker_syncfifo_fifo_in_payload_error = top_mac_core_liteethmaccrc32checker_syncfifo_sink_payload_error;
assign top_mac_core_liteethmaccrc32checker_syncfifo_source_valid = top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_readable;
assign top_mac_core_liteethmaccrc32checker_syncfifo_source_first = top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_first;
assign top_mac_core_liteethmaccrc32checker_syncfifo_source_last = top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_last;
assign top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_data = top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_data;
assign top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_last_be = top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_last_be;
assign top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_error = top_mac_core_liteethmaccrc32checker_syncfifo_fifo_out_payload_error;
assign top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_re = top_mac_core_liteethmaccrc32checker_syncfifo_source_ready;
always @(*) begin
    top_mac_core_liteethmaccrc32checker_syncfifo_wrport_adr <= 3'd0;
    if (top_mac_core_liteethmaccrc32checker_syncfifo_replace) begin
        top_mac_core_liteethmaccrc32checker_syncfifo_wrport_adr <= (top_mac_core_liteethmaccrc32checker_syncfifo_produce - 1'd1);
    end else begin
        top_mac_core_liteethmaccrc32checker_syncfifo_wrport_adr <= top_mac_core_liteethmaccrc32checker_syncfifo_produce;
    end
end
assign top_mac_core_liteethmaccrc32checker_syncfifo_wrport_dat_w = top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_din;
assign top_mac_core_liteethmaccrc32checker_syncfifo_wrport_we = (top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_we & (top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_writable | top_mac_core_liteethmaccrc32checker_syncfifo_replace));
assign top_mac_core_liteethmaccrc32checker_syncfifo_do_read = (top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_readable & top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_re);
assign top_mac_core_liteethmaccrc32checker_syncfifo_rdport_adr = top_mac_core_liteethmaccrc32checker_syncfifo_consume;
assign top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_dout = top_mac_core_liteethmaccrc32checker_syncfifo_rdport_dat_r;
assign top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_writable = (top_mac_core_liteethmaccrc32checker_syncfifo_level != 3'd5);
assign top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_readable = (top_mac_core_liteethmaccrc32checker_syncfifo_level != 1'd0);
always @(*) begin
    liteethmac_rxdatapath_bufferizeendpoints_next_state <= 2'd0;
    top_mac_core_liteethmaccrc32checker_crc_ce <= 1'd0;
    top_mac_core_liteethmaccrc32checker_crc_error1_liteethmac_next_value1 <= 1'd0;
    top_mac_core_liteethmaccrc32checker_crc_error1_liteethmac_next_value_ce1 <= 1'd0;
    top_mac_core_liteethmaccrc32checker_crc_reset <= 1'd0;
    top_mac_core_liteethmaccrc32checker_error <= 1'd0;
    top_mac_core_liteethmaccrc32checker_fifo_reset <= 1'd0;
    top_mac_core_liteethmaccrc32checker_last_be_liteethmac_next_value0 <= 1'd0;
    top_mac_core_liteethmaccrc32checker_last_be_liteethmac_next_value_ce0 <= 1'd0;
    top_mac_core_liteethmaccrc32checker_source_source_last <= 1'd0;
    top_mac_core_liteethmaccrc32checker_source_source_payload_error <= 1'd0;
    top_mac_core_liteethmaccrc32checker_source_source_payload_last_be <= 1'd0;
    top_mac_core_liteethmaccrc32checker_source_source_valid <= 1'd0;
    top_mac_core_liteethmaccrc32checker_syncfifo_source_ready <= 1'd0;
    top_mac_core_liteethmaccrc32checker_source_source_payload_error <= top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_error;
    liteethmac_rxdatapath_bufferizeendpoints_next_state <= liteethmac_rxdatapath_bufferizeendpoints_state;
    case (liteethmac_rxdatapath_bufferizeendpoints_state)
        1'd1: begin
            if ((top_mac_core_liteethmaccrc32checker_sink_sink_valid & top_mac_core_liteethmaccrc32checker_sink_sink_ready)) begin
                top_mac_core_liteethmaccrc32checker_crc_ce <= 1'd1;
                liteethmac_rxdatapath_bufferizeendpoints_next_state <= 2'd2;
            end
        end
        2'd2: begin
            top_mac_core_liteethmaccrc32checker_syncfifo_source_ready <= top_mac_core_liteethmaccrc32checker_fifo_out;
            top_mac_core_liteethmaccrc32checker_source_source_valid <= (top_mac_core_liteethmaccrc32checker_sink_sink_valid & top_mac_core_liteethmaccrc32checker_fifo_full);
            if (1'd1) begin
                top_mac_core_liteethmaccrc32checker_source_source_last <= top_mac_core_liteethmaccrc32checker_sink_sink_last;
                top_mac_core_liteethmaccrc32checker_source_source_payload_last_be <= top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be;
            end else begin
                if ((top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be & 4'd15)) begin
                    top_mac_core_liteethmaccrc32checker_source_source_last <= top_mac_core_liteethmaccrc32checker_sink_sink_last;
                    top_mac_core_liteethmaccrc32checker_source_source_payload_last_be <= (top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be <<< -3'd3);
                end else begin
                    top_mac_core_liteethmaccrc32checker_last_be_liteethmac_next_value0 <= (top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be >>> 3'd4);
                    top_mac_core_liteethmaccrc32checker_last_be_liteethmac_next_value_ce0 <= 1'd1;
                    top_mac_core_liteethmaccrc32checker_crc_error1_liteethmac_next_value1 <= top_mac_core_liteethmaccrc32checker_crc_error0;
                    top_mac_core_liteethmaccrc32checker_crc_error1_liteethmac_next_value_ce1 <= 1'd1;
                end
            end
            top_mac_core_liteethmaccrc32checker_source_source_payload_error <= (top_mac_core_liteethmaccrc32checker_sink_sink_payload_error | {1{(top_mac_core_liteethmaccrc32checker_crc_error0 & top_mac_core_liteethmaccrc32checker_sink_sink_last)}});
            top_mac_core_liteethmaccrc32checker_error <= ((top_mac_core_liteethmaccrc32checker_sink_sink_valid & top_mac_core_liteethmaccrc32checker_sink_sink_last) & top_mac_core_liteethmaccrc32checker_crc_error0);
            if ((top_mac_core_liteethmaccrc32checker_sink_sink_valid & top_mac_core_liteethmaccrc32checker_sink_sink_ready)) begin
                top_mac_core_liteethmaccrc32checker_crc_ce <= 1'd1;
                if ((top_mac_core_liteethmaccrc32checker_sink_sink_last & (top_mac_core_liteethmaccrc32checker_sink_sink_payload_last_be > 4'd15))) begin
                    liteethmac_rxdatapath_bufferizeendpoints_next_state <= 2'd3;
                end else begin
                    if (top_mac_core_liteethmaccrc32checker_sink_sink_last) begin
                        liteethmac_rxdatapath_bufferizeendpoints_next_state <= 1'd0;
                    end
                end
            end
        end
        2'd3: begin
            top_mac_core_liteethmaccrc32checker_source_source_valid <= top_mac_core_liteethmaccrc32checker_syncfifo_source_valid;
            top_mac_core_liteethmaccrc32checker_syncfifo_source_ready <= top_mac_core_liteethmaccrc32checker_source_source_ready;
            top_mac_core_liteethmaccrc32checker_source_source_last <= top_mac_core_liteethmaccrc32checker_syncfifo_source_last;
            top_mac_core_liteethmaccrc32checker_source_source_payload_error <= (top_mac_core_liteethmaccrc32checker_syncfifo_source_payload_error | {1{top_mac_core_liteethmaccrc32checker_crc_error1}});
            top_mac_core_liteethmaccrc32checker_source_source_payload_last_be <= top_mac_core_liteethmaccrc32checker_last_be;
            if ((top_mac_core_liteethmaccrc32checker_source_source_valid & top_mac_core_liteethmaccrc32checker_source_source_ready)) begin
                liteethmac_rxdatapath_bufferizeendpoints_next_state <= 1'd0;
            end
        end
        default: begin
            top_mac_core_liteethmaccrc32checker_crc_reset <= 1'd1;
            top_mac_core_liteethmaccrc32checker_fifo_reset <= 1'd1;
            liteethmac_rxdatapath_bufferizeendpoints_next_state <= 1'd1;
        end
    endcase
end
assign top_mac_core_bufferizeendpoints_pipe_valid_sink_ready = ((~top_mac_core_bufferizeendpoints_pipe_valid_source_valid) | top_mac_core_bufferizeendpoints_pipe_valid_source_ready);
assign top_mac_core_bufferizeendpoints_pipe_valid_sink_valid = top_mac_core_bufferizeendpoints_sink_sink_valid;
assign top_mac_core_bufferizeendpoints_sink_sink_ready = top_mac_core_bufferizeendpoints_pipe_valid_sink_ready;
assign top_mac_core_bufferizeendpoints_pipe_valid_sink_first = top_mac_core_bufferizeendpoints_sink_sink_first;
assign top_mac_core_bufferizeendpoints_pipe_valid_sink_last = top_mac_core_bufferizeendpoints_sink_sink_last;
assign top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_data = top_mac_core_bufferizeendpoints_sink_sink_payload_data;
assign top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_last_be = top_mac_core_bufferizeendpoints_sink_sink_payload_last_be;
assign top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_error = top_mac_core_bufferizeendpoints_sink_sink_payload_error;
assign top_mac_core_bufferizeendpoints_source_source_valid = top_mac_core_bufferizeendpoints_pipe_valid_source_valid;
assign top_mac_core_bufferizeendpoints_pipe_valid_source_ready = top_mac_core_bufferizeendpoints_source_source_ready;
assign top_mac_core_bufferizeendpoints_source_source_first = top_mac_core_bufferizeendpoints_pipe_valid_source_first;
assign top_mac_core_bufferizeendpoints_source_source_last = top_mac_core_bufferizeendpoints_pipe_valid_source_last;
assign top_mac_core_bufferizeendpoints_source_source_payload_data = top_mac_core_bufferizeendpoints_pipe_valid_source_payload_data;
assign top_mac_core_bufferizeendpoints_source_source_payload_last_be = top_mac_core_bufferizeendpoints_pipe_valid_source_payload_last_be;
assign top_mac_core_bufferizeendpoints_source_source_payload_error = top_mac_core_bufferizeendpoints_pipe_valid_source_payload_error;
assign top_mac_core_pulsesynchronizer1_o = (top_mac_core_pulsesynchronizer1_toggle_o ^ top_mac_core_pulsesynchronizer1_toggle_o_r);
assign top_mac_core_rx_padding_source_valid = top_mac_core_rx_padding_sink_valid;
assign top_mac_core_rx_padding_sink_ready = top_mac_core_rx_padding_source_ready;
assign top_mac_core_rx_padding_source_first = top_mac_core_rx_padding_sink_first;
assign top_mac_core_rx_padding_source_last = top_mac_core_rx_padding_sink_last;
assign top_mac_core_rx_padding_source_payload_data = top_mac_core_rx_padding_sink_payload_data;
assign top_mac_core_rx_padding_source_payload_last_be = top_mac_core_rx_padding_sink_payload_last_be;
assign top_mac_core_rx_padding_source_payload_error = top_mac_core_rx_padding_sink_payload_error;
assign top_mac_core_cdc_sink_valid = top_mac_core_sink_sink_valid;
assign top_mac_core_sink_sink_ready = top_mac_core_cdc_sink_ready;
assign top_mac_core_cdc_sink_first = top_mac_core_sink_sink_first;
assign top_mac_core_cdc_sink_last = top_mac_core_sink_sink_last;
assign top_mac_core_cdc_sink_payload_data = top_mac_core_sink_sink_payload_data;
assign top_mac_core_cdc_sink_payload_last_be = top_mac_core_sink_sink_payload_last_be;
assign top_mac_core_cdc_sink_payload_error = top_mac_core_sink_sink_payload_error;
assign top_mac_core_source_source_valid = top_mac_core_cdc_source_valid;
assign top_mac_core_cdc_source_ready = top_mac_core_source_source_ready;
assign top_mac_core_source_source_first = top_mac_core_cdc_source_first;
assign top_mac_core_source_source_last = top_mac_core_cdc_source_last;
assign top_mac_core_source_source_payload_data = top_mac_core_cdc_source_payload_data;
assign top_mac_core_source_source_payload_last_be = top_mac_core_cdc_source_payload_last_be;
assign top_mac_core_source_source_payload_error = top_mac_core_cdc_source_payload_error;
assign top_mac_core_cdc_asyncfifo_din = {top_mac_core_cdc_fifo_in_last, top_mac_core_cdc_fifo_in_first, top_mac_core_cdc_fifo_in_payload_error, top_mac_core_cdc_fifo_in_payload_last_be, top_mac_core_cdc_fifo_in_payload_data};
assign {top_mac_core_cdc_fifo_out_last, top_mac_core_cdc_fifo_out_first, top_mac_core_cdc_fifo_out_payload_error, top_mac_core_cdc_fifo_out_payload_last_be, top_mac_core_cdc_fifo_out_payload_data} = top_mac_core_cdc_dout;
assign top_mac_core_cdc_sink_ready = top_mac_core_cdc_asyncfifo_writable;
assign top_mac_core_cdc_asyncfifo_we = top_mac_core_cdc_sink_valid;
assign top_mac_core_cdc_fifo_in_first = top_mac_core_cdc_sink_first;
assign top_mac_core_cdc_fifo_in_last = top_mac_core_cdc_sink_last;
assign top_mac_core_cdc_fifo_in_payload_data = top_mac_core_cdc_sink_payload_data;
assign top_mac_core_cdc_fifo_in_payload_last_be = top_mac_core_cdc_sink_payload_last_be;
assign top_mac_core_cdc_fifo_in_payload_error = top_mac_core_cdc_sink_payload_error;
assign top_mac_core_cdc_source_valid = top_mac_core_cdc_readable;
assign top_mac_core_cdc_source_first = top_mac_core_cdc_fifo_out_first;
assign top_mac_core_cdc_source_last = top_mac_core_cdc_fifo_out_last;
assign top_mac_core_cdc_source_payload_data = top_mac_core_cdc_fifo_out_payload_data;
assign top_mac_core_cdc_source_payload_last_be = top_mac_core_cdc_fifo_out_payload_last_be;
assign top_mac_core_cdc_source_payload_error = top_mac_core_cdc_fifo_out_payload_error;
assign top_mac_core_cdc_re = top_mac_core_cdc_source_ready;
assign top_mac_core_cdc_asyncfifo_re = (top_mac_core_cdc_re | (~top_mac_core_cdc_readable));
assign top_mac_core_cdc_graycounter0_ce = (top_mac_core_cdc_asyncfifo_writable & top_mac_core_cdc_asyncfifo_we);
assign top_mac_core_cdc_graycounter1_ce = (top_mac_core_cdc_asyncfifo_readable & top_mac_core_cdc_asyncfifo_re);
assign top_mac_core_cdc_asyncfifo_writable = (((top_mac_core_cdc_graycounter0_q[5] == top_mac_core_cdc_consume_wdomain[5]) | (top_mac_core_cdc_graycounter0_q[4] == top_mac_core_cdc_consume_wdomain[4])) | (top_mac_core_cdc_graycounter0_q[3:0] != top_mac_core_cdc_consume_wdomain[3:0]));
assign top_mac_core_cdc_asyncfifo_readable = (top_mac_core_cdc_graycounter1_q != top_mac_core_cdc_produce_rdomain);
assign top_mac_core_cdc_wrport_adr = top_mac_core_cdc_graycounter0_q_binary[4:0];
assign top_mac_core_cdc_wrport_dat_w = top_mac_core_cdc_asyncfifo_din;
assign top_mac_core_cdc_wrport_we = top_mac_core_cdc_graycounter0_ce;
assign top_mac_core_cdc_rdport_adr = top_mac_core_cdc_graycounter1_q_next_binary[4:0];
assign top_mac_core_cdc_asyncfifo_dout = top_mac_core_cdc_rdport_dat_r;
always @(*) begin
    top_mac_core_cdc_graycounter0_q_next_binary <= 6'd0;
    if (top_mac_core_cdc_graycounter0_ce) begin
        top_mac_core_cdc_graycounter0_q_next_binary <= (top_mac_core_cdc_graycounter0_q_binary + 1'd1);
    end else begin
        top_mac_core_cdc_graycounter0_q_next_binary <= top_mac_core_cdc_graycounter0_q_binary;
    end
end
assign top_mac_core_cdc_graycounter0_q_next = (top_mac_core_cdc_graycounter0_q_next_binary ^ top_mac_core_cdc_graycounter0_q_next_binary[5:1]);
always @(*) begin
    top_mac_core_cdc_graycounter1_q_next_binary <= 6'd0;
    if (top_mac_core_cdc_graycounter1_ce) begin
        top_mac_core_cdc_graycounter1_q_next_binary <= (top_mac_core_cdc_graycounter1_q_binary + 1'd1);
    end else begin
        top_mac_core_cdc_graycounter1_q_next_binary <= top_mac_core_cdc_graycounter1_q_binary;
    end
end
assign top_mac_core_cdc_graycounter1_q_next = (top_mac_core_cdc_graycounter1_q_next_binary ^ top_mac_core_cdc_graycounter1_q_next_binary[5:1]);
assign top_mac_core_rx_preamble_sink_valid = top_k7_1000basex_pcs_source_source_valid;
assign top_k7_1000basex_pcs_source_source_ready = top_mac_core_rx_preamble_sink_ready;
assign top_mac_core_rx_preamble_sink_first = top_k7_1000basex_pcs_source_source_first;
assign top_mac_core_rx_preamble_sink_last = top_k7_1000basex_pcs_source_source_last;
assign top_mac_core_rx_preamble_sink_payload_data = top_k7_1000basex_pcs_source_source_payload_data;
assign top_mac_core_rx_preamble_sink_payload_last_be = top_k7_1000basex_pcs_source_source_payload_last_be;
assign top_mac_core_rx_preamble_sink_payload_error = top_k7_1000basex_pcs_source_source_payload_error;
assign top_mac_core_bufferizeendpoints_sink_sink_valid = top_mac_core_rx_preamble_source_valid;
assign top_mac_core_rx_preamble_source_ready = top_mac_core_bufferizeendpoints_sink_sink_ready;
assign top_mac_core_bufferizeendpoints_sink_sink_first = top_mac_core_rx_preamble_source_first;
assign top_mac_core_bufferizeendpoints_sink_sink_last = top_mac_core_rx_preamble_source_last;
assign top_mac_core_bufferizeendpoints_sink_sink_payload_data = top_mac_core_rx_preamble_source_payload_data;
assign top_mac_core_bufferizeendpoints_sink_sink_payload_last_be = top_mac_core_rx_preamble_source_payload_last_be;
assign top_mac_core_bufferizeendpoints_sink_sink_payload_error = top_mac_core_rx_preamble_source_payload_error;
assign top_mac_core_rx_padding_sink_valid = top_mac_core_liteethmaccrc32checker_source_source_valid;
assign top_mac_core_liteethmaccrc32checker_source_source_ready = top_mac_core_rx_padding_sink_ready;
assign top_mac_core_rx_padding_sink_first = top_mac_core_liteethmaccrc32checker_source_source_first;
assign top_mac_core_rx_padding_sink_last = top_mac_core_liteethmaccrc32checker_source_source_last;
assign top_mac_core_rx_padding_sink_payload_data = top_mac_core_liteethmaccrc32checker_source_source_payload_data;
assign top_mac_core_rx_padding_sink_payload_last_be = top_mac_core_liteethmaccrc32checker_source_source_payload_last_be;
assign top_mac_core_rx_padding_sink_payload_error = top_mac_core_liteethmaccrc32checker_source_source_payload_error;
assign top_mac_core_sink_sink_valid = top_mac_core_rx_padding_source_valid;
assign top_mac_core_rx_padding_source_ready = top_mac_core_sink_sink_ready;
assign top_mac_core_sink_sink_first = top_mac_core_rx_padding_source_first;
assign top_mac_core_sink_sink_last = top_mac_core_rx_padding_source_last;
assign top_mac_core_sink_sink_payload_data = top_mac_core_rx_padding_source_payload_data;
assign top_mac_core_sink_sink_payload_last_be = top_mac_core_rx_padding_source_payload_last_be;
assign top_mac_core_sink_sink_payload_error = top_mac_core_rx_padding_source_payload_error;
assign top_mac_core_source_valid = top_mac_core_source_source_valid;
assign top_mac_core_source_source_ready = top_mac_core_source_ready;
assign top_mac_core_source_first = top_mac_core_source_source_first;
assign top_mac_core_source_last = top_mac_core_source_source_last;
assign top_mac_core_source_payload_data = top_mac_core_source_source_payload_data;
assign top_mac_core_source_payload_last_be = top_mac_core_source_source_payload_last_be;
assign top_mac_core_source_payload_error = top_mac_core_source_source_payload_error;
always @(*) begin
    liteethmac_sel0 <= 2'd0;
    if ((top_mac_crossbar_sink_payload_ethernet_type == 12'd2054)) begin
        liteethmac_sel0 <= 1'd1;
    end
    if ((top_mac_crossbar_sink_payload_ethernet_type == 12'd2048)) begin
        liteethmac_sel0 <= 2'd2;
    end
end
always @(*) begin
    liteethmac_request <= 2'd0;
    liteethmac_request[0] <= liteethmac_status0_ongoing0;
    liteethmac_request[1] <= liteethmac_status1_ongoing0;
end
always @(*) begin
    top_arp_mac_port_sink_ready <= 1'd0;
    top_ip_mac_port_sink_ready <= 1'd0;
    top_mac_crossbar_source_first <= 1'd0;
    top_mac_crossbar_source_last <= 1'd0;
    top_mac_crossbar_source_payload_data <= 8'd0;
    top_mac_crossbar_source_payload_error <= 1'd0;
    top_mac_crossbar_source_payload_ethernet_type <= 16'd0;
    top_mac_crossbar_source_payload_last_be <= 1'd0;
    top_mac_crossbar_source_payload_sender_mac <= 48'd0;
    top_mac_crossbar_source_payload_target_mac <= 48'd0;
    top_mac_crossbar_source_valid <= 1'd0;
    case (liteethmac_grant)
        1'd0: begin
            top_mac_crossbar_source_valid <= top_arp_mac_port_sink_valid;
            top_arp_mac_port_sink_ready <= top_mac_crossbar_source_ready;
            top_mac_crossbar_source_first <= top_arp_mac_port_sink_first;
            top_mac_crossbar_source_last <= top_arp_mac_port_sink_last;
            top_mac_crossbar_source_payload_ethernet_type <= top_arp_mac_port_sink_payload_ethernet_type;
            top_mac_crossbar_source_payload_sender_mac <= top_arp_mac_port_sink_payload_sender_mac;
            top_mac_crossbar_source_payload_target_mac <= top_arp_mac_port_sink_payload_target_mac;
            top_mac_crossbar_source_payload_data <= top_arp_mac_port_sink_payload_data;
            top_mac_crossbar_source_payload_last_be <= top_arp_mac_port_sink_payload_last_be;
            top_mac_crossbar_source_payload_error <= top_arp_mac_port_sink_payload_error;
        end
        1'd1: begin
            top_mac_crossbar_source_valid <= top_ip_mac_port_sink_valid;
            top_ip_mac_port_sink_ready <= top_mac_crossbar_source_ready;
            top_mac_crossbar_source_first <= top_ip_mac_port_sink_first;
            top_mac_crossbar_source_last <= top_ip_mac_port_sink_last;
            top_mac_crossbar_source_payload_ethernet_type <= top_ip_mac_port_sink_payload_ethernet_type;
            top_mac_crossbar_source_payload_sender_mac <= top_ip_mac_port_sink_payload_sender_mac;
            top_mac_crossbar_source_payload_target_mac <= top_ip_mac_port_sink_payload_target_mac;
            top_mac_crossbar_source_payload_data <= top_ip_mac_port_sink_payload_data;
            top_mac_crossbar_source_payload_last_be <= top_ip_mac_port_sink_payload_last_be;
            top_mac_crossbar_source_payload_error <= top_ip_mac_port_sink_payload_error;
        end
    endcase
end
assign liteethmac_status0_last = ((top_arp_mac_port_sink_valid & top_arp_mac_port_sink_last) & top_arp_mac_port_sink_ready);
assign liteethmac_status0_ongoing0 = ((top_arp_mac_port_sink_valid | liteethmac_status0_ongoing1) & (~liteethmac_status0_last));
assign liteethmac_status1_last = ((top_ip_mac_port_sink_valid & top_ip_mac_port_sink_last) & top_ip_mac_port_sink_ready);
assign liteethmac_status1_ongoing0 = ((top_ip_mac_port_sink_valid | liteethmac_status1_ongoing1) & (~liteethmac_status1_last));
always @(*) begin
    liteethmac_sel1 <= 2'd0;
    if (liteethmac_first) begin
        liteethmac_sel1 <= liteethmac_sel0;
    end else begin
        liteethmac_sel1 <= liteethmac_sel_ongoing;
    end
end
always @(*) begin
    top_arp_mac_port_source_first <= 1'd0;
    top_arp_mac_port_source_last <= 1'd0;
    top_arp_mac_port_source_payload_data <= 8'd0;
    top_arp_mac_port_source_payload_error <= 1'd0;
    top_arp_mac_port_source_payload_ethernet_type <= 16'd0;
    top_arp_mac_port_source_payload_last_be <= 1'd0;
    top_arp_mac_port_source_payload_sender_mac <= 48'd0;
    top_arp_mac_port_source_payload_target_mac <= 48'd0;
    top_arp_mac_port_source_valid <= 1'd0;
    top_ip_mac_port_source_first <= 1'd0;
    top_ip_mac_port_source_last <= 1'd0;
    top_ip_mac_port_source_payload_data <= 8'd0;
    top_ip_mac_port_source_payload_error <= 1'd0;
    top_ip_mac_port_source_payload_ethernet_type <= 16'd0;
    top_ip_mac_port_source_payload_last_be <= 1'd0;
    top_ip_mac_port_source_payload_sender_mac <= 48'd0;
    top_ip_mac_port_source_payload_target_mac <= 48'd0;
    top_ip_mac_port_source_valid <= 1'd0;
    top_mac_crossbar_sink_ready <= 1'd0;
    case (liteethmac_sel1)
        1'd1: begin
            top_arp_mac_port_source_valid <= top_mac_crossbar_sink_valid;
            top_mac_crossbar_sink_ready <= top_arp_mac_port_source_ready;
            top_arp_mac_port_source_first <= top_mac_crossbar_sink_first;
            top_arp_mac_port_source_last <= top_mac_crossbar_sink_last;
            top_arp_mac_port_source_payload_ethernet_type <= top_mac_crossbar_sink_payload_ethernet_type;
            top_arp_mac_port_source_payload_sender_mac <= top_mac_crossbar_sink_payload_sender_mac;
            top_arp_mac_port_source_payload_target_mac <= top_mac_crossbar_sink_payload_target_mac;
            top_arp_mac_port_source_payload_data <= top_mac_crossbar_sink_payload_data;
            top_arp_mac_port_source_payload_last_be <= top_mac_crossbar_sink_payload_last_be;
            top_arp_mac_port_source_payload_error <= top_mac_crossbar_sink_payload_error;
        end
        2'd2: begin
            top_ip_mac_port_source_valid <= top_mac_crossbar_sink_valid;
            top_mac_crossbar_sink_ready <= top_ip_mac_port_source_ready;
            top_ip_mac_port_source_first <= top_mac_crossbar_sink_first;
            top_ip_mac_port_source_last <= top_mac_crossbar_sink_last;
            top_ip_mac_port_source_payload_ethernet_type <= top_mac_crossbar_sink_payload_ethernet_type;
            top_ip_mac_port_source_payload_sender_mac <= top_mac_crossbar_sink_payload_sender_mac;
            top_ip_mac_port_source_payload_target_mac <= top_mac_crossbar_sink_payload_target_mac;
            top_ip_mac_port_source_payload_data <= top_mac_crossbar_sink_payload_data;
            top_ip_mac_port_source_payload_last_be <= top_mac_crossbar_sink_payload_last_be;
            top_ip_mac_port_source_payload_error <= top_mac_crossbar_sink_payload_error;
        end
        default: begin
            top_mac_crossbar_sink_ready <= 1'd1;
        end
    endcase
end
assign liteethmac_last = ((top_mac_crossbar_sink_valid & top_mac_crossbar_sink_last) & top_mac_crossbar_sink_ready);
assign liteethmac_ongoing0 = ((top_mac_crossbar_sink_valid | liteethmac_ongoing1) & (~liteethmac_last));
always @(*) begin
    top_mac_packetizer_header <= 112'd0;
    top_mac_packetizer_header[111:96] <= {top_mac_packetizer_sink_payload_ethernet_type[7:0], top_mac_packetizer_sink_payload_ethernet_type[15:8]};
    top_mac_packetizer_header[95:48] <= {top_mac_packetizer_sink_payload_sender_mac[7:0], top_mac_packetizer_sink_payload_sender_mac[15:8], top_mac_packetizer_sink_payload_sender_mac[23:16], top_mac_packetizer_sink_payload_sender_mac[31:24], top_mac_packetizer_sink_payload_sender_mac[39:32], top_mac_packetizer_sink_payload_sender_mac[47:40]};
    top_mac_packetizer_header[47:0] <= {top_mac_packetizer_sink_payload_target_mac[7:0], top_mac_packetizer_sink_payload_target_mac[15:8], top_mac_packetizer_sink_payload_target_mac[23:16], top_mac_packetizer_sink_payload_target_mac[31:24], top_mac_packetizer_sink_payload_target_mac[39:32], top_mac_packetizer_sink_payload_target_mac[47:40]};
end
assign top_mac_packetizer_sink_last_be = top_mac_packetizer_sink_last;
assign top_mac_packetizer_new_last_be = {top_mac_packetizer_sink_last_be};
assign top_mac_packetizer_in_data_copy = (top_mac_packetizer_is_ongoing0 | top_mac_packetizer_is_ongoing1);
always @(*) begin
    top_mac_packetizer_source_last <= 1'd0;
    if (top_mac_packetizer_source_last_s) begin
        top_mac_packetizer_source_last <= top_mac_packetizer_source_last_b;
    end else begin
        top_mac_packetizer_source_last <= top_mac_packetizer_source_last_a;
    end
end
assign top_mac_packetizer_source_payload_error = top_mac_packetizer_sink_payload_error;
always @(*) begin
    liteethmac_fsm0_next_state0 <= 2'd0;
    liteethmac_fsm1_next_state0 <= 1'd0;
    top_mac_packetizer_count_liteethmac_fsm0_next_value0 <= 4'd0;
    top_mac_packetizer_count_liteethmac_fsm0_next_value_ce0 <= 1'd0;
    top_mac_packetizer_delayed_last_be_liteethmac_fsm1_next_value0 <= 1'd0;
    top_mac_packetizer_delayed_last_be_liteethmac_fsm1_next_value_ce0 <= 1'd0;
    top_mac_packetizer_fsm_from_idle_liteethmac_fsm0_next_value1 <= 1'd0;
    top_mac_packetizer_fsm_from_idle_liteethmac_fsm0_next_value_ce1 <= 1'd0;
    top_mac_packetizer_is_ongoing0 <= 1'd0;
    top_mac_packetizer_is_ongoing1 <= 1'd0;
    top_mac_packetizer_is_ongoing2 <= 1'd0;
    top_mac_packetizer_sink_ready <= 1'd0;
    top_mac_packetizer_source_last_a <= 1'd0;
    top_mac_packetizer_source_last_b <= 1'd0;
    top_mac_packetizer_source_last_s <= 1'd0;
    top_mac_packetizer_source_payload_data <= 8'd0;
    top_mac_packetizer_source_payload_last_be <= 1'd0;
    top_mac_packetizer_source_valid <= 1'd0;
    top_mac_packetizer_sr_load <= 1'd0;
    top_mac_packetizer_sr_shift <= 1'd0;
    liteethmac_fsm0_next_state0 <= liteethmac_fsm0_state0;
    case (liteethmac_fsm0_state0)
        1'd1: begin
            top_mac_packetizer_source_valid <= 1'd1;
            top_mac_packetizer_source_last_a <= 1'd0;
            top_mac_packetizer_source_payload_data <= top_mac_packetizer_sr[111:8];
            if ((top_mac_packetizer_source_valid & top_mac_packetizer_source_ready)) begin
                top_mac_packetizer_sr_shift <= 1'd1;
                if ((top_mac_packetizer_count == 4'd13)) begin
                    top_mac_packetizer_sr_shift <= 1'd0;
                    liteethmac_fsm0_next_state0 <= 2'd2;
                    top_mac_packetizer_count_liteethmac_fsm0_next_value0 <= (top_mac_packetizer_count + 1'd1);
                    top_mac_packetizer_count_liteethmac_fsm0_next_value_ce0 <= 1'd1;
                end else begin
                    top_mac_packetizer_count_liteethmac_fsm0_next_value0 <= (top_mac_packetizer_count + 1'd1);
                    top_mac_packetizer_count_liteethmac_fsm0_next_value_ce0 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_mac_packetizer_source_valid <= top_mac_packetizer_sink_valid;
            top_mac_packetizer_source_last_a <= top_mac_packetizer_sink_last;
            top_mac_packetizer_source_payload_data <= top_mac_packetizer_sink_payload_data;
            if ((top_mac_packetizer_source_valid & top_mac_packetizer_source_ready)) begin
                top_mac_packetizer_sink_ready <= 1'd1;
                if (top_mac_packetizer_source_last) begin
                    liteethmac_fsm0_next_state0 <= 1'd0;
                end
            end
            top_mac_packetizer_is_ongoing0 <= 1'd1;
        end
        2'd3: begin
            top_mac_packetizer_is_ongoing1 <= 1'd1;
        end
        default: begin
            top_mac_packetizer_sink_ready <= 1'd1;
            top_mac_packetizer_count_liteethmac_fsm0_next_value0 <= 1'd1;
            top_mac_packetizer_count_liteethmac_fsm0_next_value_ce0 <= 1'd1;
            if (top_mac_packetizer_sink_valid) begin
                top_mac_packetizer_sink_ready <= 1'd0;
                top_mac_packetizer_source_valid <= 1'd1;
                top_mac_packetizer_source_last_a <= 1'd0;
                top_mac_packetizer_source_payload_data <= top_mac_packetizer_header[7:0];
                if ((top_mac_packetizer_source_valid & top_mac_packetizer_source_ready)) begin
                    top_mac_packetizer_sr_load <= 1'd1;
                    top_mac_packetizer_fsm_from_idle_liteethmac_fsm0_next_value1 <= 1'd1;
                    top_mac_packetizer_fsm_from_idle_liteethmac_fsm0_next_value_ce1 <= 1'd1;
                    if (1'd0) begin
                        liteethmac_fsm0_next_state0 <= 2'd2;
                    end else begin
                        liteethmac_fsm0_next_state0 <= 1'd1;
                    end
                end
            end
            top_mac_packetizer_is_ongoing2 <= 1'd1;
        end
    endcase
    liteethmac_fsm1_next_state0 <= liteethmac_fsm1_state0;
    case (liteethmac_fsm1_state0)
        1'd1: begin
            top_mac_packetizer_source_last_b <= 1'd1;
            top_mac_packetizer_source_last_s <= 1'd1;
            top_mac_packetizer_source_payload_last_be <= top_mac_packetizer_delayed_last_be;
            top_mac_packetizer_sink_ready <= 1'd0;
            if (top_mac_packetizer_source_ready) begin
                liteethmac_fsm1_next_state0 <= 1'd0;
            end
        end
        default: begin
            if (((top_mac_packetizer_in_data_copy & top_mac_packetizer_sink_last) & (top_mac_packetizer_sink_last_be > top_mac_packetizer_new_last_be))) begin
                top_mac_packetizer_source_last_b <= 1'd0;
                top_mac_packetizer_source_last_s <= 1'd1;
                top_mac_packetizer_source_payload_last_be <= 1'd0;
                if ((top_mac_packetizer_source_ready & top_mac_packetizer_source_valid)) begin
                    top_mac_packetizer_delayed_last_be_liteethmac_fsm1_next_value0 <= top_mac_packetizer_new_last_be;
                    top_mac_packetizer_delayed_last_be_liteethmac_fsm1_next_value_ce0 <= 1'd1;
                    liteethmac_fsm1_next_state0 <= 1'd1;
                end
            end else begin
                if (top_mac_packetizer_in_data_copy) begin
                    top_mac_packetizer_source_last_b <= top_mac_packetizer_sink_last;
                    top_mac_packetizer_source_last_s <= 1'd1;
                    top_mac_packetizer_source_payload_last_be <= top_mac_packetizer_new_last_be;
                end
            end
            if (top_mac_packetizer_in_data_copy) begin
                top_mac_packetizer_sink_ready <= top_mac_packetizer_source_ready;
            end else begin
                if (top_mac_packetizer_is_ongoing2) begin
                    top_mac_packetizer_sink_ready <= (~top_mac_packetizer_sink_valid);
                end
            end
        end
    endcase
end
assign top_mac_depacketizer_header = top_mac_depacketizer_sr;
assign top_mac_depacketizer_source_payload_ethernet_type = {rhs_slice_proxy1[7:0], rhs_slice_proxy0[15:8]};
assign top_mac_depacketizer_source_payload_sender_mac = {rhs_slice_proxy7[7:0], rhs_slice_proxy6[15:8], rhs_slice_proxy5[23:16], rhs_slice_proxy4[31:24], rhs_slice_proxy3[39:32], rhs_slice_proxy2[47:40]};
assign top_mac_depacketizer_source_payload_target_mac = {rhs_slice_proxy13[7:0], rhs_slice_proxy12[15:8], rhs_slice_proxy11[23:16], rhs_slice_proxy10[31:24], rhs_slice_proxy9[39:32], rhs_slice_proxy8[47:40]};
assign top_mac_depacketizer_source_payload_error = top_mac_depacketizer_sink_payload_error;
assign top_mac_depacketizer_sink_last_be = top_mac_depacketizer_sink_last;
assign top_mac_depacketizer_new_last_be = {top_mac_depacketizer_sink_last_be};
assign top_mac_depacketizer_is_in_copy = (top_mac_depacketizer_is_ongoing0 | top_mac_depacketizer_is_ongoing1);
always @(*) begin
    top_mac_depacketizer_source_last <= 1'd0;
    if (top_mac_depacketizer_source_last_s) begin
        top_mac_depacketizer_source_last <= top_mac_depacketizer_source_last_b;
    end else begin
        top_mac_depacketizer_source_last <= top_mac_depacketizer_source_last_a;
    end
end
always @(*) begin
    liteethmac_fsm0_next_state1 <= 2'd0;
    liteethmac_fsm1_next_state1 <= 1'd0;
    top_mac_depacketizer_count_liteethmac_fsm0_next_value2 <= 4'd0;
    top_mac_depacketizer_count_liteethmac_fsm0_next_value_ce2 <= 1'd0;
    top_mac_depacketizer_delayed_last_be_liteethmac_fsm1_next_value1 <= 1'd0;
    top_mac_depacketizer_delayed_last_be_liteethmac_fsm1_next_value_ce1 <= 1'd0;
    top_mac_depacketizer_fsm_from_idle_liteethmac_fsm0_next_value3 <= 1'd0;
    top_mac_depacketizer_fsm_from_idle_liteethmac_fsm0_next_value_ce3 <= 1'd0;
    top_mac_depacketizer_is_ongoing0 <= 1'd0;
    top_mac_depacketizer_is_ongoing1 <= 1'd0;
    top_mac_depacketizer_is_ongoing2 <= 1'd0;
    top_mac_depacketizer_is_ongoing3 <= 1'd0;
    top_mac_depacketizer_sink_ready <= 1'd0;
    top_mac_depacketizer_source_last_a <= 1'd0;
    top_mac_depacketizer_source_last_b <= 1'd0;
    top_mac_depacketizer_source_last_s <= 1'd0;
    top_mac_depacketizer_source_payload_data <= 8'd0;
    top_mac_depacketizer_source_payload_last_be <= 1'd0;
    top_mac_depacketizer_source_valid <= 1'd0;
    top_mac_depacketizer_sr_shift <= 1'd0;
    liteethmac_fsm0_next_state1 <= liteethmac_fsm0_state1;
    case (liteethmac_fsm0_state1)
        1'd1: begin
            top_mac_depacketizer_sink_ready <= 1'd1;
            if (top_mac_depacketizer_sink_valid) begin
                top_mac_depacketizer_count_liteethmac_fsm0_next_value2 <= (top_mac_depacketizer_count + 1'd1);
                top_mac_depacketizer_count_liteethmac_fsm0_next_value_ce2 <= 1'd1;
                top_mac_depacketizer_sr_shift <= 1'd1;
                if ((top_mac_depacketizer_count == 4'd13)) begin
                    liteethmac_fsm0_next_state1 <= 2'd2;
                    top_mac_depacketizer_count_liteethmac_fsm0_next_value2 <= (top_mac_depacketizer_count + 1'd1);
                    top_mac_depacketizer_count_liteethmac_fsm0_next_value_ce2 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_mac_depacketizer_source_valid <= (top_mac_depacketizer_sink_valid | top_mac_depacketizer_sink_d_last);
            top_mac_depacketizer_source_last_a <= (top_mac_depacketizer_sink_last | top_mac_depacketizer_sink_d_last);
            top_mac_depacketizer_sink_ready <= top_mac_depacketizer_source_ready;
            top_mac_depacketizer_source_payload_data <= top_mac_depacketizer_sink_payload_data;
            if ((top_mac_depacketizer_source_valid & top_mac_depacketizer_source_ready)) begin
                if (top_mac_depacketizer_source_last) begin
                    liteethmac_fsm0_next_state1 <= 1'd0;
                end
            end
            top_mac_depacketizer_is_ongoing0 <= 1'd1;
            top_mac_depacketizer_is_ongoing2 <= 1'd1;
        end
        2'd3: begin
            top_mac_depacketizer_is_ongoing1 <= 1'd1;
            top_mac_depacketizer_is_ongoing3 <= 1'd1;
        end
        default: begin
            top_mac_depacketizer_sink_ready <= 1'd1;
            top_mac_depacketizer_count_liteethmac_fsm0_next_value2 <= 1'd1;
            top_mac_depacketizer_count_liteethmac_fsm0_next_value_ce2 <= 1'd1;
            if (top_mac_depacketizer_sink_valid) begin
                top_mac_depacketizer_sr_shift <= 1'd1;
                top_mac_depacketizer_fsm_from_idle_liteethmac_fsm0_next_value3 <= 1'd1;
                top_mac_depacketizer_fsm_from_idle_liteethmac_fsm0_next_value_ce3 <= 1'd1;
                if (1'd0) begin
                    liteethmac_fsm0_next_state1 <= 2'd2;
                end else begin
                    liteethmac_fsm0_next_state1 <= 1'd1;
                end
            end
        end
    endcase
    liteethmac_fsm1_next_state1 <= liteethmac_fsm1_state1;
    case (liteethmac_fsm1_state1)
        1'd1: begin
            top_mac_depacketizer_source_last_b <= 1'd1;
            top_mac_depacketizer_source_last_s <= 1'd1;
            top_mac_depacketizer_source_payload_last_be <= top_mac_depacketizer_delayed_last_be;
            top_mac_depacketizer_sink_ready <= 1'd0;
            if ((top_mac_depacketizer_source_ready & top_mac_depacketizer_source_valid)) begin
                liteethmac_fsm1_next_state1 <= 1'd0;
            end
        end
        default: begin
            if (((top_mac_depacketizer_sink_valid & top_mac_depacketizer_sink_last) & (top_mac_depacketizer_sink_last_be > top_mac_depacketizer_new_last_be))) begin
                top_mac_depacketizer_source_last_b <= 1'd0;
                top_mac_depacketizer_source_last_s <= 1'd1;
                top_mac_depacketizer_source_payload_last_be <= 1'd0;
                if (((top_mac_depacketizer_source_ready & top_mac_depacketizer_source_valid) | ((~top_mac_depacketizer_was_in_copy) & top_mac_depacketizer_is_in_copy))) begin
                    top_mac_depacketizer_delayed_last_be_liteethmac_fsm1_next_value1 <= top_mac_depacketizer_new_last_be;
                    top_mac_depacketizer_delayed_last_be_liteethmac_fsm1_next_value_ce1 <= 1'd1;
                    liteethmac_fsm1_next_state1 <= 1'd1;
                end
            end else begin
                if (top_mac_depacketizer_sink_last) begin
                    top_mac_depacketizer_source_last_b <= 1'd1;
                    top_mac_depacketizer_source_last_s <= 1'd1;
                    top_mac_depacketizer_source_payload_last_be <= top_mac_depacketizer_new_last_be;
                end
            end
            if ((top_mac_depacketizer_is_ongoing2 | (top_mac_depacketizer_is_ongoing3 & (~top_mac_depacketizer_fsm_from_idle)))) begin
                top_mac_depacketizer_sink_ready <= top_mac_depacketizer_source_ready;
            end else begin
                top_mac_depacketizer_sink_ready <= 1'd1;
            end
        end
    endcase
end
assign top_arp_table_sink_valid = top_arp_rx_source_source_valid;
assign top_arp_rx_source_source_ready = top_arp_table_sink_ready;
assign top_arp_table_sink_first = top_arp_rx_source_source_first;
assign top_arp_table_sink_last = top_arp_rx_source_source_last;
assign top_arp_table_sink_payload_reply = top_arp_rx_source_source_payload_reply;
assign top_arp_table_sink_payload_request = top_arp_rx_source_source_payload_request;
assign top_arp_table_sink_payload_ip_address = top_arp_rx_source_source_payload_ip_address;
assign top_arp_table_sink_payload_mac_address = top_arp_rx_source_source_payload_mac_address;
assign top_arp_tx_sink_sink_valid = top_arp_table_source_valid;
assign top_arp_table_source_ready = top_arp_tx_sink_sink_ready;
assign top_arp_tx_sink_sink_first = top_arp_table_source_first;
assign top_arp_tx_sink_sink_last = top_arp_table_source_last;
assign top_arp_tx_sink_sink_payload_reply = top_arp_table_source_payload_reply;
assign top_arp_tx_sink_sink_payload_request = top_arp_table_source_payload_request;
assign top_arp_tx_sink_sink_payload_ip_address = top_arp_table_source_payload_ip_address;
assign top_arp_tx_sink_sink_payload_mac_address = top_arp_table_source_payload_mac_address;
assign top_arp_mac_port_sink_valid = top_arp_tx_source_source_valid;
assign top_arp_tx_source_source_ready = top_arp_mac_port_sink_ready;
assign top_arp_mac_port_sink_first = top_arp_tx_source_source_first;
assign top_arp_mac_port_sink_last = top_arp_tx_source_source_last;
assign top_arp_mac_port_sink_payload_ethernet_type = top_arp_tx_source_source_payload_ethernet_type;
assign top_arp_mac_port_sink_payload_sender_mac = top_arp_tx_source_source_payload_sender_mac;
assign top_arp_mac_port_sink_payload_target_mac = top_arp_tx_source_source_payload_target_mac;
assign top_arp_mac_port_sink_payload_data = top_arp_tx_source_source_payload_data;
assign top_arp_mac_port_sink_payload_last_be = top_arp_tx_source_source_payload_last_be;
assign top_arp_mac_port_sink_payload_error = top_arp_tx_source_source_payload_error;
assign top_arp_rx_sink_sink_valid = top_arp_mac_port_source_valid;
assign top_arp_mac_port_source_ready = top_arp_rx_sink_sink_ready;
assign top_arp_rx_sink_sink_first = top_arp_mac_port_source_first;
assign top_arp_rx_sink_sink_last = top_arp_mac_port_source_last;
assign top_arp_rx_sink_sink_payload_ethernet_type = top_arp_mac_port_source_payload_ethernet_type;
assign top_arp_rx_sink_sink_payload_sender_mac = top_arp_mac_port_source_payload_sender_mac;
assign top_arp_rx_sink_sink_payload_target_mac = top_arp_mac_port_source_payload_target_mac;
assign top_arp_rx_sink_sink_payload_data = top_arp_mac_port_source_payload_data;
assign top_arp_rx_sink_sink_payload_last_be = top_arp_mac_port_source_payload_last_be;
assign top_arp_rx_sink_sink_payload_error = top_arp_mac_port_source_payload_error;
assign top_arp_tx_packetizer_sink_last = (top_arp_tx_counter == 6'd45);
always @(*) begin
    top_arp_tx_packetizer_sink_payload_last_be <= 1'd0;
    if (top_arp_tx_packetizer_sink_last) begin
        top_arp_tx_packetizer_sink_payload_last_be <= 1'd1;
    end
end
assign top_arp_tx_packetizer_sink_param_hwtype = 1'd1;
assign top_arp_tx_packetizer_sink_param_proto = 12'd2048;
assign top_arp_tx_packetizer_sink_param_hwsize = 3'd6;
assign top_arp_tx_packetizer_sink_param_protosize = 3'd4;
assign top_arp_tx_packetizer_sink_param_sender_mac = 45'd18566422200321;
assign top_arp_tx_packetizer_sink_param_sender_ip = 28'd167772360;
assign top_arp_tx_packetizer_sink_param_target_ip = top_arp_tx_sink_sink_payload_ip_address;
always @(*) begin
    top_arp_tx_packetizer_sink_param_opcode <= 16'd0;
    top_arp_tx_packetizer_sink_param_target_mac <= 48'd0;
    if (top_arp_tx_sink_sink_payload_reply) begin
        top_arp_tx_packetizer_sink_param_opcode <= 2'd2;
        top_arp_tx_packetizer_sink_param_target_mac <= top_arp_tx_sink_sink_payload_mac_address;
    end else begin
        if (top_arp_tx_sink_sink_payload_request) begin
            top_arp_tx_packetizer_sink_param_opcode <= 1'd1;
            top_arp_tx_packetizer_sink_param_target_mac <= 48'd281474976710655;
        end
    end
end
assign top_arp_tx_source_source_first = top_arp_tx_packetizer_source_first;
assign top_arp_tx_source_source_last = top_arp_tx_packetizer_source_last;
assign top_arp_tx_source_source_payload_data = top_arp_tx_packetizer_source_payload_data;
assign top_arp_tx_source_source_payload_last_be = top_arp_tx_packetizer_source_payload_last_be;
assign top_arp_tx_source_source_payload_error = top_arp_tx_packetizer_source_payload_error;
always @(*) begin
    top_arp_tx_source_source_payload_target_mac <= 48'd0;
    top_arp_tx_source_source_payload_target_mac <= top_arp_tx_packetizer_source_payload_target_mac;
    top_arp_tx_source_source_payload_target_mac <= top_arp_tx_packetizer_sink_param_target_mac;
end
always @(*) begin
    top_arp_tx_source_source_payload_sender_mac <= 48'd0;
    top_arp_tx_source_source_payload_sender_mac <= top_arp_tx_packetizer_source_payload_sender_mac;
    top_arp_tx_source_source_payload_sender_mac <= 45'd18566422200321;
end
always @(*) begin
    top_arp_tx_source_source_payload_ethernet_type <= 16'd0;
    top_arp_tx_source_source_payload_ethernet_type <= top_arp_tx_packetizer_source_payload_ethernet_type;
    top_arp_tx_source_source_payload_ethernet_type <= 12'd2054;
end
always @(*) begin
    top_arp_tx_packetizer_header <= 224'd0;
    top_arp_tx_packetizer_header[39:32] <= {top_arp_tx_packetizer_sink_param_hwsize[7:0]};
    top_arp_tx_packetizer_header[15:0] <= {top_arp_tx_packetizer_sink_param_hwtype[7:0], top_arp_tx_packetizer_sink_param_hwtype[15:8]};
    top_arp_tx_packetizer_header[63:48] <= {top_arp_tx_packetizer_sink_param_opcode[7:0], top_arp_tx_packetizer_sink_param_opcode[15:8]};
    top_arp_tx_packetizer_header[31:16] <= {top_arp_tx_packetizer_sink_param_proto[7:0], top_arp_tx_packetizer_sink_param_proto[15:8]};
    top_arp_tx_packetizer_header[47:40] <= {top_arp_tx_packetizer_sink_param_protosize[7:0]};
    top_arp_tx_packetizer_header[143:112] <= {top_arp_tx_packetizer_sink_param_sender_ip[7:0], top_arp_tx_packetizer_sink_param_sender_ip[15:8], top_arp_tx_packetizer_sink_param_sender_ip[23:16], top_arp_tx_packetizer_sink_param_sender_ip[31:24]};
    top_arp_tx_packetizer_header[111:64] <= {top_arp_tx_packetizer_sink_param_sender_mac[7:0], top_arp_tx_packetizer_sink_param_sender_mac[15:8], top_arp_tx_packetizer_sink_param_sender_mac[23:16], top_arp_tx_packetizer_sink_param_sender_mac[31:24], top_arp_tx_packetizer_sink_param_sender_mac[39:32], top_arp_tx_packetizer_sink_param_sender_mac[47:40]};
    top_arp_tx_packetizer_header[223:192] <= {top_arp_tx_packetizer_sink_param_target_ip[7:0], top_arp_tx_packetizer_sink_param_target_ip[15:8], top_arp_tx_packetizer_sink_param_target_ip[23:16], top_arp_tx_packetizer_sink_param_target_ip[31:24]};
    top_arp_tx_packetizer_header[191:144] <= {top_arp_tx_packetizer_sink_param_target_mac[7:0], top_arp_tx_packetizer_sink_param_target_mac[15:8], top_arp_tx_packetizer_sink_param_target_mac[23:16], top_arp_tx_packetizer_sink_param_target_mac[31:24], top_arp_tx_packetizer_sink_param_target_mac[39:32], top_arp_tx_packetizer_sink_param_target_mac[47:40]};
end
assign top_arp_tx_packetizer_sink_last_be = top_arp_tx_packetizer_sink_last;
assign top_arp_tx_packetizer_new_last_be = {top_arp_tx_packetizer_sink_last_be};
assign top_arp_tx_packetizer_in_data_copy = (top_arp_tx_packetizer_is_ongoing0 | top_arp_tx_packetizer_is_ongoing1);
always @(*) begin
    top_arp_tx_packetizer_source_last <= 1'd0;
    if (top_arp_tx_packetizer_source_last_s) begin
        top_arp_tx_packetizer_source_last <= top_arp_tx_packetizer_source_last_b;
    end else begin
        top_arp_tx_packetizer_source_last <= top_arp_tx_packetizer_source_last_a;
    end
end
assign top_arp_tx_packetizer_source_payload_error = top_arp_tx_packetizer_sink_payload_error;
always @(*) begin
    liteetharptx_fsm0_next_state <= 2'd0;
    liteetharptx_fsm1_next_state <= 1'd0;
    top_arp_tx_packetizer_count_liteetharp_fsm0_next_value0 <= 5'd0;
    top_arp_tx_packetizer_count_liteetharp_fsm0_next_value_ce0 <= 1'd0;
    top_arp_tx_packetizer_delayed_last_be_liteetharp_fsm1_next_value0 <= 1'd0;
    top_arp_tx_packetizer_delayed_last_be_liteetharp_fsm1_next_value_ce0 <= 1'd0;
    top_arp_tx_packetizer_fsm_from_idle_liteetharp_fsm0_next_value1 <= 1'd0;
    top_arp_tx_packetizer_fsm_from_idle_liteetharp_fsm0_next_value_ce1 <= 1'd0;
    top_arp_tx_packetizer_is_ongoing0 <= 1'd0;
    top_arp_tx_packetizer_is_ongoing1 <= 1'd0;
    top_arp_tx_packetizer_is_ongoing2 <= 1'd0;
    top_arp_tx_packetizer_sink_ready <= 1'd0;
    top_arp_tx_packetizer_source_last_a <= 1'd0;
    top_arp_tx_packetizer_source_last_b <= 1'd0;
    top_arp_tx_packetizer_source_last_s <= 1'd0;
    top_arp_tx_packetizer_source_payload_data <= 8'd0;
    top_arp_tx_packetizer_source_payload_last_be <= 1'd0;
    top_arp_tx_packetizer_source_valid <= 1'd0;
    top_arp_tx_packetizer_sr_load <= 1'd0;
    top_arp_tx_packetizer_sr_shift <= 1'd0;
    liteetharptx_fsm0_next_state <= liteetharptx_fsm0_state;
    case (liteetharptx_fsm0_state)
        1'd1: begin
            top_arp_tx_packetizer_source_valid <= 1'd1;
            top_arp_tx_packetizer_source_last_a <= 1'd0;
            top_arp_tx_packetizer_source_payload_data <= top_arp_tx_packetizer_sr[223:8];
            if ((top_arp_tx_packetizer_source_valid & top_arp_tx_packetizer_source_ready)) begin
                top_arp_tx_packetizer_sr_shift <= 1'd1;
                if ((top_arp_tx_packetizer_count == 5'd27)) begin
                    top_arp_tx_packetizer_sr_shift <= 1'd0;
                    liteetharptx_fsm0_next_state <= 2'd2;
                    top_arp_tx_packetizer_count_liteetharp_fsm0_next_value0 <= (top_arp_tx_packetizer_count + 1'd1);
                    top_arp_tx_packetizer_count_liteetharp_fsm0_next_value_ce0 <= 1'd1;
                end else begin
                    top_arp_tx_packetizer_count_liteetharp_fsm0_next_value0 <= (top_arp_tx_packetizer_count + 1'd1);
                    top_arp_tx_packetizer_count_liteetharp_fsm0_next_value_ce0 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_arp_tx_packetizer_source_valid <= top_arp_tx_packetizer_sink_valid;
            top_arp_tx_packetizer_source_last_a <= top_arp_tx_packetizer_sink_last;
            top_arp_tx_packetizer_source_payload_data <= top_arp_tx_packetizer_sink_payload_data;
            if ((top_arp_tx_packetizer_source_valid & top_arp_tx_packetizer_source_ready)) begin
                top_arp_tx_packetizer_sink_ready <= 1'd1;
                if (top_arp_tx_packetizer_source_last) begin
                    liteetharptx_fsm0_next_state <= 1'd0;
                end
            end
            top_arp_tx_packetizer_is_ongoing0 <= 1'd1;
        end
        2'd3: begin
            top_arp_tx_packetizer_is_ongoing1 <= 1'd1;
        end
        default: begin
            top_arp_tx_packetizer_sink_ready <= 1'd1;
            top_arp_tx_packetizer_count_liteetharp_fsm0_next_value0 <= 1'd1;
            top_arp_tx_packetizer_count_liteetharp_fsm0_next_value_ce0 <= 1'd1;
            if (top_arp_tx_packetizer_sink_valid) begin
                top_arp_tx_packetizer_sink_ready <= 1'd0;
                top_arp_tx_packetizer_source_valid <= 1'd1;
                top_arp_tx_packetizer_source_last_a <= 1'd0;
                top_arp_tx_packetizer_source_payload_data <= top_arp_tx_packetizer_header[7:0];
                if ((top_arp_tx_packetizer_source_valid & top_arp_tx_packetizer_source_ready)) begin
                    top_arp_tx_packetizer_sr_load <= 1'd1;
                    top_arp_tx_packetizer_fsm_from_idle_liteetharp_fsm0_next_value1 <= 1'd1;
                    top_arp_tx_packetizer_fsm_from_idle_liteetharp_fsm0_next_value_ce1 <= 1'd1;
                    if (1'd0) begin
                        liteetharptx_fsm0_next_state <= 2'd2;
                    end else begin
                        liteetharptx_fsm0_next_state <= 1'd1;
                    end
                end
            end
            top_arp_tx_packetizer_is_ongoing2 <= 1'd1;
        end
    endcase
    liteetharptx_fsm1_next_state <= liteetharptx_fsm1_state;
    case (liteetharptx_fsm1_state)
        1'd1: begin
            top_arp_tx_packetizer_source_last_b <= 1'd1;
            top_arp_tx_packetizer_source_last_s <= 1'd1;
            top_arp_tx_packetizer_source_payload_last_be <= top_arp_tx_packetizer_delayed_last_be;
            top_arp_tx_packetizer_sink_ready <= 1'd0;
            if (top_arp_tx_packetizer_source_ready) begin
                liteetharptx_fsm1_next_state <= 1'd0;
            end
        end
        default: begin
            if (((top_arp_tx_packetizer_in_data_copy & top_arp_tx_packetizer_sink_last) & (top_arp_tx_packetizer_sink_last_be > top_arp_tx_packetizer_new_last_be))) begin
                top_arp_tx_packetizer_source_last_b <= 1'd0;
                top_arp_tx_packetizer_source_last_s <= 1'd1;
                top_arp_tx_packetizer_source_payload_last_be <= 1'd0;
                if ((top_arp_tx_packetizer_source_ready & top_arp_tx_packetizer_source_valid)) begin
                    top_arp_tx_packetizer_delayed_last_be_liteetharp_fsm1_next_value0 <= top_arp_tx_packetizer_new_last_be;
                    top_arp_tx_packetizer_delayed_last_be_liteetharp_fsm1_next_value_ce0 <= 1'd1;
                    liteetharptx_fsm1_next_state <= 1'd1;
                end
            end else begin
                if (top_arp_tx_packetizer_in_data_copy) begin
                    top_arp_tx_packetizer_source_last_b <= top_arp_tx_packetizer_sink_last;
                    top_arp_tx_packetizer_source_last_s <= 1'd1;
                    top_arp_tx_packetizer_source_payload_last_be <= top_arp_tx_packetizer_new_last_be;
                end
            end
            if (top_arp_tx_packetizer_in_data_copy) begin
                top_arp_tx_packetizer_sink_ready <= top_arp_tx_packetizer_source_ready;
            end else begin
                if (top_arp_tx_packetizer_is_ongoing2) begin
                    top_arp_tx_packetizer_sink_ready <= (~top_arp_tx_packetizer_sink_valid);
                end
            end
        end
    endcase
end
always @(*) begin
    liteetharptx_next_state <= 1'd0;
    top_arp_tx_counter_liteetharp_next_value <= 6'd0;
    top_arp_tx_counter_liteetharp_next_value_ce <= 1'd0;
    top_arp_tx_packetizer_sink_valid <= 1'd0;
    top_arp_tx_packetizer_source_ready <= 1'd0;
    top_arp_tx_sink_sink_ready <= 1'd0;
    top_arp_tx_source_source_valid <= 1'd0;
    liteetharptx_next_state <= liteetharptx_state;
    case (liteetharptx_state)
        1'd1: begin
            top_arp_tx_packetizer_sink_valid <= 1'd1;
            top_arp_tx_source_source_valid <= top_arp_tx_packetizer_source_valid;
            top_arp_tx_packetizer_source_ready <= top_arp_tx_source_source_ready;
            if ((top_arp_tx_source_source_valid & top_arp_tx_source_source_ready)) begin
                top_arp_tx_counter_liteetharp_next_value <= (top_arp_tx_counter + 1'd1);
                top_arp_tx_counter_liteetharp_next_value_ce <= 1'd1;
                if (top_arp_tx_source_source_last) begin
                    top_arp_tx_sink_sink_ready <= 1'd1;
                    liteetharptx_next_state <= 1'd0;
                end
            end
        end
        default: begin
            top_arp_tx_counter_liteetharp_next_value <= 1'd0;
            top_arp_tx_counter_liteetharp_next_value_ce <= 1'd1;
            if (top_arp_tx_sink_sink_valid) begin
                liteetharptx_next_state <= 1'd1;
            end
        end
    endcase
end
assign top_arp_rx_depacketizer_sink_valid = top_arp_rx_sink_sink_valid;
assign top_arp_rx_sink_sink_ready = top_arp_rx_depacketizer_sink_ready;
assign top_arp_rx_depacketizer_sink_first = top_arp_rx_sink_sink_first;
assign top_arp_rx_depacketizer_sink_last = top_arp_rx_sink_sink_last;
assign top_arp_rx_depacketizer_sink_payload_ethernet_type = top_arp_rx_sink_sink_payload_ethernet_type;
assign top_arp_rx_depacketizer_sink_payload_sender_mac = top_arp_rx_sink_sink_payload_sender_mac;
assign top_arp_rx_depacketizer_sink_payload_target_mac = top_arp_rx_sink_sink_payload_target_mac;
assign top_arp_rx_depacketizer_sink_payload_data = top_arp_rx_sink_sink_payload_data;
assign top_arp_rx_depacketizer_sink_payload_last_be = top_arp_rx_sink_sink_payload_last_be;
assign top_arp_rx_depacketizer_sink_payload_error = top_arp_rx_sink_sink_payload_error;
always @(*) begin
    top_arp_rx_reply <= 1'd0;
    top_arp_rx_request <= 1'd0;
    case (top_arp_rx_depacketizer_source_param_opcode)
        1'd1: begin
            top_arp_rx_request <= 1'd1;
        end
        2'd2: begin
            top_arp_rx_reply <= 1'd1;
        end
        default: begin
        end
    endcase
end
assign top_arp_rx_source_source_payload_ip_address = top_arp_rx_depacketizer_source_param_sender_ip;
assign top_arp_rx_source_source_payload_mac_address = top_arp_rx_depacketizer_source_param_sender_mac;
assign top_arp_rx_depacketizer_header = top_arp_rx_depacketizer_sr;
assign top_arp_rx_depacketizer_source_param_hwsize = {rhs_slice_proxy14[7:0]};
assign top_arp_rx_depacketizer_source_param_hwtype = {rhs_slice_proxy16[7:0], rhs_slice_proxy15[15:8]};
assign top_arp_rx_depacketizer_source_param_opcode = {rhs_slice_proxy18[7:0], rhs_slice_proxy17[15:8]};
assign top_arp_rx_depacketizer_source_param_proto = {rhs_slice_proxy20[7:0], rhs_slice_proxy19[15:8]};
assign top_arp_rx_depacketizer_source_param_protosize = {rhs_slice_proxy21[7:0]};
assign top_arp_rx_depacketizer_source_param_sender_ip = {rhs_slice_proxy25[7:0], rhs_slice_proxy24[15:8], rhs_slice_proxy23[23:16], rhs_slice_proxy22[31:24]};
assign top_arp_rx_depacketizer_source_param_sender_mac = {rhs_slice_proxy31[7:0], rhs_slice_proxy30[15:8], rhs_slice_proxy29[23:16], rhs_slice_proxy28[31:24], rhs_slice_proxy27[39:32], rhs_slice_proxy26[47:40]};
assign top_arp_rx_depacketizer_source_param_target_ip = {rhs_slice_proxy35[7:0], rhs_slice_proxy34[15:8], rhs_slice_proxy33[23:16], rhs_slice_proxy32[31:24]};
assign top_arp_rx_depacketizer_source_param_target_mac = {rhs_slice_proxy41[7:0], rhs_slice_proxy40[15:8], rhs_slice_proxy39[23:16], rhs_slice_proxy38[31:24], rhs_slice_proxy37[39:32], rhs_slice_proxy36[47:40]};
assign top_arp_rx_depacketizer_source_payload_error = top_arp_rx_depacketizer_sink_payload_error;
assign top_arp_rx_depacketizer_sink_last_be = top_arp_rx_depacketizer_sink_last;
assign top_arp_rx_depacketizer_new_last_be = {top_arp_rx_depacketizer_sink_last_be};
assign top_arp_rx_depacketizer_is_in_copy = (top_arp_rx_depacketizer_is_ongoing0 | top_arp_rx_depacketizer_is_ongoing1);
always @(*) begin
    top_arp_rx_depacketizer_source_last <= 1'd0;
    if (top_arp_rx_depacketizer_source_last_s) begin
        top_arp_rx_depacketizer_source_last <= top_arp_rx_depacketizer_source_last_b;
    end else begin
        top_arp_rx_depacketizer_source_last <= top_arp_rx_depacketizer_source_last_a;
    end
end
always @(*) begin
    liteetharprx_fsm0_next_state <= 2'd0;
    liteetharprx_fsm1_next_state <= 1'd0;
    top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value2 <= 5'd0;
    top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value_ce2 <= 1'd0;
    top_arp_rx_depacketizer_delayed_last_be_liteetharp_fsm1_next_value1 <= 1'd0;
    top_arp_rx_depacketizer_delayed_last_be_liteetharp_fsm1_next_value_ce1 <= 1'd0;
    top_arp_rx_depacketizer_fsm_from_idle_liteetharp_fsm0_next_value3 <= 1'd0;
    top_arp_rx_depacketizer_fsm_from_idle_liteetharp_fsm0_next_value_ce3 <= 1'd0;
    top_arp_rx_depacketizer_is_ongoing0 <= 1'd0;
    top_arp_rx_depacketizer_is_ongoing1 <= 1'd0;
    top_arp_rx_depacketizer_is_ongoing2 <= 1'd0;
    top_arp_rx_depacketizer_is_ongoing3 <= 1'd0;
    top_arp_rx_depacketizer_sink_ready <= 1'd0;
    top_arp_rx_depacketizer_source_last_a <= 1'd0;
    top_arp_rx_depacketizer_source_last_b <= 1'd0;
    top_arp_rx_depacketizer_source_last_s <= 1'd0;
    top_arp_rx_depacketizer_source_payload_data <= 8'd0;
    top_arp_rx_depacketizer_source_payload_last_be <= 1'd0;
    top_arp_rx_depacketizer_source_valid <= 1'd0;
    top_arp_rx_depacketizer_sr_shift <= 1'd0;
    liteetharprx_fsm0_next_state <= liteetharprx_fsm0_state;
    case (liteetharprx_fsm0_state)
        1'd1: begin
            top_arp_rx_depacketizer_sink_ready <= 1'd1;
            if (top_arp_rx_depacketizer_sink_valid) begin
                top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value2 <= (top_arp_rx_depacketizer_count + 1'd1);
                top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value_ce2 <= 1'd1;
                top_arp_rx_depacketizer_sr_shift <= 1'd1;
                if ((top_arp_rx_depacketizer_count == 5'd27)) begin
                    liteetharprx_fsm0_next_state <= 2'd2;
                    top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value2 <= (top_arp_rx_depacketizer_count + 1'd1);
                    top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value_ce2 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_arp_rx_depacketizer_source_valid <= (top_arp_rx_depacketizer_sink_valid | top_arp_rx_depacketizer_sink_d_last);
            top_arp_rx_depacketizer_source_last_a <= (top_arp_rx_depacketizer_sink_last | top_arp_rx_depacketizer_sink_d_last);
            top_arp_rx_depacketizer_sink_ready <= top_arp_rx_depacketizer_source_ready;
            top_arp_rx_depacketizer_source_payload_data <= top_arp_rx_depacketizer_sink_payload_data;
            if ((top_arp_rx_depacketizer_source_valid & top_arp_rx_depacketizer_source_ready)) begin
                if (top_arp_rx_depacketizer_source_last) begin
                    liteetharprx_fsm0_next_state <= 1'd0;
                end
            end
            top_arp_rx_depacketizer_is_ongoing0 <= 1'd1;
            top_arp_rx_depacketizer_is_ongoing2 <= 1'd1;
        end
        2'd3: begin
            top_arp_rx_depacketizer_is_ongoing1 <= 1'd1;
            top_arp_rx_depacketizer_is_ongoing3 <= 1'd1;
        end
        default: begin
            top_arp_rx_depacketizer_sink_ready <= 1'd1;
            top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value2 <= 1'd1;
            top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value_ce2 <= 1'd1;
            if (top_arp_rx_depacketizer_sink_valid) begin
                top_arp_rx_depacketizer_sr_shift <= 1'd1;
                top_arp_rx_depacketizer_fsm_from_idle_liteetharp_fsm0_next_value3 <= 1'd1;
                top_arp_rx_depacketizer_fsm_from_idle_liteetharp_fsm0_next_value_ce3 <= 1'd1;
                if (1'd0) begin
                    liteetharprx_fsm0_next_state <= 2'd2;
                end else begin
                    liteetharprx_fsm0_next_state <= 1'd1;
                end
            end
        end
    endcase
    liteetharprx_fsm1_next_state <= liteetharprx_fsm1_state;
    case (liteetharprx_fsm1_state)
        1'd1: begin
            top_arp_rx_depacketizer_source_last_b <= 1'd1;
            top_arp_rx_depacketizer_source_last_s <= 1'd1;
            top_arp_rx_depacketizer_source_payload_last_be <= top_arp_rx_depacketizer_delayed_last_be;
            top_arp_rx_depacketizer_sink_ready <= 1'd0;
            if ((top_arp_rx_depacketizer_source_ready & top_arp_rx_depacketizer_source_valid)) begin
                liteetharprx_fsm1_next_state <= 1'd0;
            end
        end
        default: begin
            if (((top_arp_rx_depacketizer_sink_valid & top_arp_rx_depacketizer_sink_last) & (top_arp_rx_depacketizer_sink_last_be > top_arp_rx_depacketizer_new_last_be))) begin
                top_arp_rx_depacketizer_source_last_b <= 1'd0;
                top_arp_rx_depacketizer_source_last_s <= 1'd1;
                top_arp_rx_depacketizer_source_payload_last_be <= 1'd0;
                if (((top_arp_rx_depacketizer_source_ready & top_arp_rx_depacketizer_source_valid) | ((~top_arp_rx_depacketizer_was_in_copy) & top_arp_rx_depacketizer_is_in_copy))) begin
                    top_arp_rx_depacketizer_delayed_last_be_liteetharp_fsm1_next_value1 <= top_arp_rx_depacketizer_new_last_be;
                    top_arp_rx_depacketizer_delayed_last_be_liteetharp_fsm1_next_value_ce1 <= 1'd1;
                    liteetharprx_fsm1_next_state <= 1'd1;
                end
            end else begin
                if (top_arp_rx_depacketizer_sink_last) begin
                    top_arp_rx_depacketizer_source_last_b <= 1'd1;
                    top_arp_rx_depacketizer_source_last_s <= 1'd1;
                    top_arp_rx_depacketizer_source_payload_last_be <= top_arp_rx_depacketizer_new_last_be;
                end
            end
            if ((top_arp_rx_depacketizer_is_ongoing2 | (top_arp_rx_depacketizer_is_ongoing3 & (~top_arp_rx_depacketizer_fsm_from_idle)))) begin
                top_arp_rx_depacketizer_sink_ready <= top_arp_rx_depacketizer_source_ready;
            end else begin
                top_arp_rx_depacketizer_sink_ready <= 1'd1;
            end
        end
    endcase
end
always @(*) begin
    liteetharprx_next_state <= 2'd0;
    top_arp_rx_depacketizer_source_ready <= 1'd0;
    top_arp_rx_source_source_payload_reply <= 1'd0;
    top_arp_rx_source_source_payload_request <= 1'd0;
    top_arp_rx_source_source_valid <= 1'd0;
    liteetharprx_next_state <= liteetharprx_state;
    case (liteetharprx_state)
        1'd1: begin
            if (top_arp_rx_valid) begin
                top_arp_rx_source_source_valid <= 1'd1;
                top_arp_rx_source_source_payload_reply <= top_arp_rx_reply;
                top_arp_rx_source_source_payload_request <= top_arp_rx_request;
            end
            liteetharprx_next_state <= 2'd2;
        end
        2'd2: begin
            top_arp_rx_depacketizer_source_ready <= 1'd1;
            if ((top_arp_rx_depacketizer_source_valid & top_arp_rx_depacketizer_source_last)) begin
                liteetharprx_next_state <= 1'd0;
            end
        end
        default: begin
            top_arp_rx_depacketizer_source_ready <= 1'd1;
            if (top_arp_rx_depacketizer_source_valid) begin
                top_arp_rx_depacketizer_source_ready <= 1'd0;
                liteetharprx_next_state <= 1'd1;
            end
        end
    endcase
end
assign top_arp_table_request_timer_wait = (top_arp_table_request_pending & (~top_arp_table_request_timer_done));
assign top_arp_table_request_timer_done = (top_arp_table_request_timer_count == 1'd0);
always @(*) begin
    top_arp_table_cache_mem_wr_port_dat_w <= 81'd0;
    top_arp_table_cache_mem_wr_port_dat_w[80] <= top_arp_table_cache_mem_wr_port_valid;
    top_arp_table_cache_mem_wr_port_dat_w[31:0] <= top_arp_table_cache_mem_wr_port_ip_address;
    top_arp_table_cache_mem_wr_port_dat_w[79:32] <= top_arp_table_cache_mem_wr_port_mac_address;
end
assign top_arp_table_cache_mem_rd_port_valid = top_arp_table_cache_mem_rd_port_dat_r[80];
assign top_arp_table_cache_mem_rd_port_ip_address = top_arp_table_cache_mem_rd_port_dat_r[31:0];
assign top_arp_table_cache_mem_rd_port_mac_address = top_arp_table_cache_mem_rd_port_dat_r[79:32];
assign top_arp_table_cache_done = (top_arp_table_cache_count == 1'd0);
always @(*) begin
    liteetharpcache_next_state <= 3'd0;
    top_arp_table_cache_error_liteetharp_liteetharpcache_next_value2 <= 1'd0;
    top_arp_table_cache_error_liteetharp_liteetharpcache_next_value_ce2 <= 1'd0;
    top_arp_table_cache_mem_rd_port_adr <= 1'd0;
    top_arp_table_cache_mem_wr_port_adr <= 1'd0;
    top_arp_table_cache_mem_wr_port_ip_address <= 32'd0;
    top_arp_table_cache_mem_wr_port_mac_address <= 48'd0;
    top_arp_table_cache_mem_wr_port_valid <= 1'd0;
    top_arp_table_cache_mem_wr_port_we <= 1'd0;
    top_arp_table_cache_request_ready <= 1'd0;
    top_arp_table_cache_response_payload_error <= 1'd0;
    top_arp_table_cache_response_payload_mac_address <= 48'd0;
    top_arp_table_cache_response_valid <= 1'd0;
    top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value1 <= 1'd0;
    top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value_ce1 <= 1'd0;
    top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value0 <= 1'd0;
    top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value_ce0 <= 1'd0;
    top_arp_table_cache_update_ready <= 1'd0;
    top_arp_table_cache_wait <= 1'd0;
    liteetharpcache_next_state <= liteetharpcache_state;
    case (liteetharpcache_state)
        1'd1: begin
            if ((top_arp_table_cache_enable & top_arp_table_cache_update_valid)) begin
                liteetharpcache_next_state <= 2'd2;
            end
            if ((top_arp_table_cache_enable & top_arp_table_cache_request_valid)) begin
                top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value1 <= 1'd0;
                top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value_ce1 <= 1'd1;
                liteetharpcache_next_state <= 2'd3;
            end
            top_arp_table_cache_wait <= top_arp_table_cache_clear_enable;
            if (top_arp_table_cache_done) begin
                top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value0 <= 1'd0;
                top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value_ce0 <= 1'd1;
                liteetharpcache_next_state <= 1'd0;
            end
        end
        2'd2: begin
            top_arp_table_cache_mem_wr_port_we <= 1'd1;
            top_arp_table_cache_mem_wr_port_adr <= top_arp_table_cache_update_count;
            top_arp_table_cache_mem_wr_port_valid <= 1'd1;
            top_arp_table_cache_mem_wr_port_ip_address <= top_arp_table_cache_update_payload_ip_address;
            top_arp_table_cache_mem_wr_port_mac_address <= top_arp_table_cache_update_payload_mac_address;
            top_arp_table_cache_update_ready <= 1'd1;
            if ((top_arp_table_cache_update_count == 1'd1)) begin
                top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value0 <= 1'd0;
                top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value_ce0 <= 1'd1;
            end else begin
                top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value0 <= (top_arp_table_cache_update_count + 1'd1);
                top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value_ce0 <= 1'd1;
            end
            liteetharpcache_next_state <= 1'd1;
        end
        2'd3: begin
            top_arp_table_cache_mem_rd_port_adr <= top_arp_table_cache_search_count;
            if ((top_arp_table_cache_mem_rd_port_valid & (top_arp_table_cache_mem_rd_port_ip_address == top_arp_table_cache_request_payload_ip_address))) begin
                top_arp_table_cache_error_liteetharp_liteetharpcache_next_value2 <= 1'd0;
                top_arp_table_cache_error_liteetharp_liteetharpcache_next_value_ce2 <= 1'd1;
                liteetharpcache_next_state <= 3'd4;
            end else begin
                if ((top_arp_table_cache_search_count == 1'd1)) begin
                    top_arp_table_cache_error_liteetharp_liteetharpcache_next_value2 <= 1'd1;
                    top_arp_table_cache_error_liteetharp_liteetharpcache_next_value_ce2 <= 1'd1;
                    liteetharpcache_next_state <= 3'd4;
                end else begin
                    top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value1 <= (top_arp_table_cache_search_count + 1'd1);
                    top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value_ce1 <= 1'd1;
                end
            end
        end
        3'd4: begin
            top_arp_table_cache_request_ready <= 1'd1;
            top_arp_table_cache_response_valid <= 1'd1;
            top_arp_table_cache_response_payload_error <= top_arp_table_cache_error;
            top_arp_table_cache_response_payload_mac_address <= top_arp_table_cache_mem_rd_port_mac_address;
            liteetharpcache_next_state <= 1'd1;
        end
        default: begin
            top_arp_table_cache_mem_wr_port_we <= 1'd1;
            top_arp_table_cache_mem_wr_port_adr <= top_arp_table_cache_update_count;
            top_arp_table_cache_mem_wr_port_valid <= 1'd0;
            top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value0 <= (top_arp_table_cache_update_count + 1'd1);
            top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value_ce0 <= 1'd1;
            if ((top_arp_table_cache_update_count == 1'd1)) begin
                top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value0 <= 1'd0;
                top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value_ce0 <= 1'd1;
                liteetharpcache_next_state <= 1'd1;
            end
        end
    endcase
end
always @(*) begin
    fsm_next_state <= 3'd0;
    top_arp_table_cache_request_payload_ip_address <= 32'd0;
    top_arp_table_cache_request_valid <= 1'd0;
    top_arp_table_cache_update_payload_ip_address <= 32'd0;
    top_arp_table_cache_update_payload_mac_address <= 48'd0;
    top_arp_table_cache_update_valid <= 1'd0;
    top_arp_table_request_counter_liteetharp_fsm_next_value3 <= 3'd0;
    top_arp_table_request_counter_liteetharp_fsm_next_value_ce3 <= 1'd0;
    top_arp_table_request_ip_address_liteetharp_fsm_next_value4 <= 32'd0;
    top_arp_table_request_ip_address_liteetharp_fsm_next_value_ce4 <= 1'd0;
    top_arp_table_request_pending_liteetharp_fsm_next_value0 <= 1'd0;
    top_arp_table_request_pending_liteetharp_fsm_next_value_ce0 <= 1'd0;
    top_arp_table_request_request_ready <= 1'd0;
    top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value2 <= 1'd0;
    top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value_ce2 <= 1'd0;
    top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value1 <= 48'd0;
    top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value_ce1 <= 1'd0;
    top_arp_table_response_response_valid <= 1'd0;
    top_arp_table_source_payload_ip_address <= 32'd0;
    top_arp_table_source_payload_mac_address <= 48'd0;
    top_arp_table_source_payload_reply <= 1'd0;
    top_arp_table_source_payload_request <= 1'd0;
    top_arp_table_source_valid <= 1'd0;
    fsm_next_state <= fsm_state;
    case (fsm_state)
        1'd1: begin
            top_arp_table_source_valid <= 1'd1;
            top_arp_table_source_payload_reply <= 1'd1;
            top_arp_table_source_payload_ip_address <= top_arp_table_sink_payload_ip_address;
            top_arp_table_source_payload_mac_address <= top_arp_table_sink_payload_mac_address;
            if (top_arp_table_source_ready) begin
                fsm_next_state <= 1'd0;
            end
        end
        2'd2: begin
            if ((top_arp_table_request_pending & (top_arp_table_request_ip_address == top_arp_table_sink_payload_ip_address))) begin
                top_arp_table_cache_update_valid <= 1'd1;
                top_arp_table_cache_update_payload_ip_address <= top_arp_table_sink_payload_ip_address;
                top_arp_table_cache_update_payload_mac_address <= top_arp_table_sink_payload_mac_address;
                if (top_arp_table_cache_update_ready) begin
                    top_arp_table_request_pending_liteetharp_fsm_next_value0 <= 1'd0;
                    top_arp_table_request_pending_liteetharp_fsm_next_value_ce0 <= 1'd1;
                    top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value1 <= top_arp_table_sink_payload_mac_address;
                    top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value_ce1 <= 1'd1;
                    fsm_next_state <= 3'd6;
                end
            end else begin
                fsm_next_state <= 1'd0;
            end
        end
        2'd3: begin
            if ((top_arp_table_request_counter == 3'd7)) begin
                top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value2 <= 1'd1;
                top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value_ce2 <= 1'd1;
                top_arp_table_request_counter_liteetharp_fsm_next_value3 <= 1'd0;
                top_arp_table_request_counter_liteetharp_fsm_next_value_ce3 <= 1'd1;
                top_arp_table_request_pending_liteetharp_fsm_next_value0 <= 1'd0;
                top_arp_table_request_pending_liteetharp_fsm_next_value_ce0 <= 1'd1;
                fsm_next_state <= 3'd6;
            end else begin
                fsm_next_state <= 3'd5;
            end
        end
        3'd4: begin
            top_arp_table_cache_request_valid <= 1'd1;
            top_arp_table_cache_request_payload_ip_address <= top_arp_table_request_request_payload_ip_address;
            if (top_arp_table_cache_response_valid) begin
                top_arp_table_request_request_ready <= 1'd1;
                if (top_arp_table_cache_response_payload_error) begin
                    top_arp_table_request_counter_liteetharp_fsm_next_value3 <= 1'd0;
                    top_arp_table_request_counter_liteetharp_fsm_next_value_ce3 <= 1'd1;
                    top_arp_table_request_pending_liteetharp_fsm_next_value0 <= 1'd1;
                    top_arp_table_request_pending_liteetharp_fsm_next_value_ce0 <= 1'd1;
                    top_arp_table_request_ip_address_liteetharp_fsm_next_value4 <= top_arp_table_request_request_payload_ip_address;
                    top_arp_table_request_ip_address_liteetharp_fsm_next_value_ce4 <= 1'd1;
                    fsm_next_state <= 3'd5;
                end else begin
                    top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value1 <= top_arp_table_cache_response_payload_mac_address;
                    top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value_ce1 <= 1'd1;
                    fsm_next_state <= 3'd6;
                end
            end
        end
        3'd5: begin
            top_arp_table_source_valid <= 1'd1;
            top_arp_table_source_payload_request <= 1'd1;
            top_arp_table_source_payload_ip_address <= top_arp_table_request_ip_address;
            if (top_arp_table_source_ready) begin
                top_arp_table_request_counter_liteetharp_fsm_next_value3 <= (top_arp_table_request_counter + 1'd1);
                top_arp_table_request_counter_liteetharp_fsm_next_value_ce3 <= 1'd1;
                fsm_next_state <= 1'd0;
            end
        end
        3'd6: begin
            top_arp_table_response_response_valid <= 1'd1;
            if (top_arp_table_response_response_ready) begin
                top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value2 <= 1'd0;
                top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value_ce2 <= 1'd1;
                fsm_next_state <= 1'd0;
            end
        end
        default: begin
            if ((top_arp_table_sink_valid & top_arp_table_sink_payload_request)) begin
                fsm_next_state <= 1'd1;
            end else begin
                if ((top_arp_table_sink_valid & top_arp_table_sink_payload_reply)) begin
                    fsm_next_state <= 2'd2;
                end else begin
                    if (top_arp_table_request_request_valid) begin
                        fsm_next_state <= 3'd4;
                    end else begin
                        if (top_arp_table_request_timer_done) begin
                            fsm_next_state <= 2'd3;
                        end
                    end
                end
            end
        end
    endcase
end
assign top_ip_mac_port_sink_valid = top_ip_tx_source_source_valid0;
assign top_ip_tx_source_source_ready0 = top_ip_mac_port_sink_ready;
assign top_ip_mac_port_sink_first = top_ip_tx_source_source_first0;
assign top_ip_mac_port_sink_last = top_ip_tx_source_source_last0;
assign top_ip_mac_port_sink_payload_ethernet_type = top_ip_tx_source_source_payload_ethernet_type;
assign top_ip_mac_port_sink_payload_sender_mac = top_ip_tx_source_source_payload_sender_mac;
assign top_ip_mac_port_sink_payload_target_mac = top_ip_tx_source_source_payload_target_mac;
assign top_ip_mac_port_sink_payload_data = top_ip_tx_source_source_payload_data0;
assign top_ip_mac_port_sink_payload_last_be = top_ip_tx_source_source_payload_last_be0;
assign top_ip_mac_port_sink_payload_error = top_ip_tx_source_source_payload_error0;
assign top_ip_rx_sink_sink_valid = top_ip_mac_port_source_valid;
assign top_ip_mac_port_source_ready = top_ip_rx_sink_sink_ready;
assign top_ip_rx_sink_sink_first = top_ip_mac_port_source_first;
assign top_ip_rx_sink_sink_last = top_ip_mac_port_source_last;
assign top_ip_rx_sink_sink_payload_ethernet_type = top_ip_mac_port_source_payload_ethernet_type;
assign top_ip_rx_sink_sink_payload_sender_mac = top_ip_mac_port_source_payload_sender_mac;
assign top_ip_rx_sink_sink_payload_target_mac = top_ip_mac_port_source_payload_target_mac;
assign top_ip_rx_sink_sink_payload_data = top_ip_mac_port_source_payload_data;
assign top_ip_rx_sink_sink_payload_last_be = top_ip_mac_port_source_payload_last_be;
assign top_ip_rx_sink_sink_payload_error = top_ip_mac_port_source_payload_error;
assign top_ip_tx_sink_sink_valid0 = top_ip_crossbar_source_valid;
assign top_ip_crossbar_source_ready = top_ip_tx_sink_sink_ready0;
assign top_ip_tx_sink_sink_first0 = top_ip_crossbar_source_first;
assign top_ip_tx_sink_sink_last0 = top_ip_crossbar_source_last;
assign top_ip_tx_sink_sink_payload_data0 = top_ip_crossbar_source_payload_data;
assign top_ip_tx_sink_sink_payload_last_be0 = top_ip_crossbar_source_payload_last_be;
assign top_ip_tx_sink_sink_payload_error0 = top_ip_crossbar_source_payload_error;
assign top_ip_tx_sink_sink_param_length0 = top_ip_crossbar_source_param_length;
assign top_ip_tx_sink_sink_param_protocol0 = top_ip_crossbar_source_param_protocol;
assign top_ip_tx_sink_sink_param_ip_address0 = top_ip_crossbar_source_param_ip_address;
assign top_ip_crossbar_sink_valid = top_ip_rx_source_source_valid;
assign top_ip_rx_source_source_ready = top_ip_crossbar_sink_ready;
assign top_ip_crossbar_sink_first = top_ip_rx_source_source_first;
assign top_ip_crossbar_sink_last = top_ip_rx_source_source_last;
assign top_ip_crossbar_sink_payload_data = top_ip_rx_source_source_payload_data;
assign top_ip_crossbar_sink_payload_last_be = top_ip_rx_source_source_payload_last_be;
assign top_ip_crossbar_sink_payload_error = top_ip_rx_source_source_payload_error;
assign top_ip_crossbar_sink_param_length = top_ip_rx_source_source_param_length;
assign top_ip_crossbar_sink_param_protocol = top_ip_rx_source_source_param_protocol;
assign top_ip_crossbar_sink_param_ip_address = top_ip_rx_source_source_param_ip_address;
assign top_ip_tx_sink_sink_valid1 = top_ip_tx_sink_sink_valid0;
assign top_ip_tx_sink_sink_ready0 = top_ip_tx_sink_sink_ready1;
assign top_ip_tx_sink_sink_first1 = top_ip_tx_sink_sink_first0;
assign top_ip_tx_sink_sink_last1 = top_ip_tx_sink_sink_last0;
assign top_ip_tx_sink_sink_payload_data1 = top_ip_tx_sink_sink_payload_data0;
assign top_ip_tx_sink_sink_payload_last_be1 = top_ip_tx_sink_sink_payload_last_be0;
assign top_ip_tx_sink_sink_payload_error1 = top_ip_tx_sink_sink_payload_error0;
assign top_ip_tx_sink_sink_param_length1 = top_ip_tx_sink_sink_param_length0;
assign top_ip_tx_sink_sink_param_protocol1 = top_ip_tx_sink_sink_param_protocol0;
assign top_ip_tx_sink_sink_param_ip_address1 = top_ip_tx_sink_sink_param_ip_address0;
assign top_ip_tx_ce = top_ip_tx_source_source_valid1;
assign top_ip_tx_reset = ((top_ip_tx_source_source_valid0 & top_ip_tx_source_source_last0) & top_ip_tx_source_source_ready0);
assign top_ip_tx_packetizer_sink_last = top_ip_tx_source_source_last1;
assign top_ip_tx_packetizer_sink_payload_data = top_ip_tx_source_source_payload_data1;
assign top_ip_tx_packetizer_sink_payload_last_be = top_ip_tx_source_source_payload_last_be1;
assign top_ip_tx_packetizer_sink_param_protocol = top_ip_tx_source_source_param_protocol;
assign top_ip_tx_packetizer_sink_valid = (top_ip_tx_source_source_valid1 & top_ip_tx_liteethipv4checksum_done);
assign top_ip_tx_source_source_ready1 = (top_ip_tx_packetizer_sink_ready & top_ip_tx_liteethipv4checksum_done);
assign top_ip_tx_packetizer_sink_param_target_ip = top_ip_tx_source_source_param_ip_address;
assign top_ip_tx_packetizer_sink_param_total_length = (5'd20 + top_ip_tx_source_source_param_length);
assign top_ip_tx_packetizer_sink_param_version = 3'd4;
assign top_ip_tx_packetizer_sink_param_ihl = 3'd5;
assign top_ip_tx_packetizer_sink_param_identification = 1'd0;
assign top_ip_tx_packetizer_sink_param_ttl = 8'd128;
assign top_ip_tx_packetizer_sink_param_sender_ip = 28'd167772360;
assign top_ip_tx_liteethipv4checksum_header = top_ip_tx_packetizer_header;
assign top_ip_tx_packetizer_sink_param_checksum = top_ip_tx_liteethipv4checksum_value;
assign top_arp_table_request_request_payload_ip_address = top_ip_tx_source_source_param_ip_address;
assign top_ip_tx_pipe_valid_sink_ready = ((~top_ip_tx_pipe_valid_source_valid) | top_ip_tx_pipe_valid_source_ready);
assign top_ip_tx_pipe_valid_sink_valid = top_ip_tx_sink_sink_valid1;
assign top_ip_tx_sink_sink_ready1 = top_ip_tx_pipe_valid_sink_ready;
assign top_ip_tx_pipe_valid_sink_first = top_ip_tx_sink_sink_first1;
assign top_ip_tx_pipe_valid_sink_last = top_ip_tx_sink_sink_last1;
assign top_ip_tx_pipe_valid_sink_payload_data = top_ip_tx_sink_sink_payload_data1;
assign top_ip_tx_pipe_valid_sink_payload_last_be = top_ip_tx_sink_sink_payload_last_be1;
assign top_ip_tx_pipe_valid_sink_payload_error = top_ip_tx_sink_sink_payload_error1;
assign top_ip_tx_pipe_valid_sink_param_length = top_ip_tx_sink_sink_param_length1;
assign top_ip_tx_pipe_valid_sink_param_protocol = top_ip_tx_sink_sink_param_protocol1;
assign top_ip_tx_pipe_valid_sink_param_ip_address = top_ip_tx_sink_sink_param_ip_address1;
assign top_ip_tx_source_source_valid1 = top_ip_tx_pipe_valid_source_valid;
assign top_ip_tx_pipe_valid_source_ready = top_ip_tx_source_source_ready1;
assign top_ip_tx_source_source_first1 = top_ip_tx_pipe_valid_source_first;
assign top_ip_tx_source_source_last1 = top_ip_tx_pipe_valid_source_last;
assign top_ip_tx_source_source_payload_data1 = top_ip_tx_pipe_valid_source_payload_data;
assign top_ip_tx_source_source_payload_last_be1 = top_ip_tx_pipe_valid_source_payload_last_be;
assign top_ip_tx_source_source_payload_error1 = top_ip_tx_pipe_valid_source_payload_error;
assign top_ip_tx_source_source_param_length = top_ip_tx_pipe_valid_source_param_length;
assign top_ip_tx_source_source_param_protocol = top_ip_tx_pipe_valid_source_param_protocol;
assign top_ip_tx_source_source_param_ip_address = top_ip_tx_pipe_valid_source_param_ip_address;
assign top_ip_tx_liteethipv4checksum_s_next0 = (top_ip_tx_liteethipv4checksum_r + top_ip_tx_liteethipv4checksum_header[15:0]);
assign top_ip_tx_liteethipv4checksum_s_next1 = (top_ip_tx_liteethipv4checksum_r_next0 + top_ip_tx_liteethipv4checksum_header[31:16]);
assign top_ip_tx_liteethipv4checksum_s_next2 = (top_ip_tx_liteethipv4checksum_r_next1 + top_ip_tx_liteethipv4checksum_header[47:32]);
assign top_ip_tx_liteethipv4checksum_s_next3 = (top_ip_tx_liteethipv4checksum_r_next2 + top_ip_tx_liteethipv4checksum_header[63:48]);
assign top_ip_tx_liteethipv4checksum_s_next4 = (top_ip_tx_liteethipv4checksum_r_next3 + top_ip_tx_liteethipv4checksum_header[79:64]);
assign top_ip_tx_liteethipv4checksum_s_next5 = (top_ip_tx_liteethipv4checksum_r_next4 + top_ip_tx_liteethipv4checksum_header[111:96]);
assign top_ip_tx_liteethipv4checksum_s_next6 = (top_ip_tx_liteethipv4checksum_r_next5 + top_ip_tx_liteethipv4checksum_header[127:112]);
assign top_ip_tx_liteethipv4checksum_s_next7 = (top_ip_tx_liteethipv4checksum_r_next6 + top_ip_tx_liteethipv4checksum_header[143:128]);
assign top_ip_tx_liteethipv4checksum_s_next8 = (top_ip_tx_liteethipv4checksum_r_next7 + top_ip_tx_liteethipv4checksum_header[159:144]);
assign top_ip_tx_liteethipv4checksum_value = (~{top_ip_tx_liteethipv4checksum_r_next8[7:0], top_ip_tx_liteethipv4checksum_r_next8[15:8]});
assign top_ip_tx_liteethipv4checksum_counter_ce = (~top_ip_tx_liteethipv4checksum_done);
assign top_ip_tx_liteethipv4checksum_done = (top_ip_tx_liteethipv4checksum_counter == 4'd9);
always @(*) begin
    top_ip_tx_packetizer_header <= 160'd0;
    top_ip_tx_packetizer_header[95:80] <= {top_ip_tx_packetizer_sink_param_checksum[7:0], top_ip_tx_packetizer_sink_param_checksum[15:8]};
    top_ip_tx_packetizer_header[47:32] <= {top_ip_tx_packetizer_sink_param_identification[7:0], top_ip_tx_packetizer_sink_param_identification[15:8]};
    top_ip_tx_packetizer_header[3:0] <= {top_ip_tx_packetizer_sink_param_ihl[3:0]};
    top_ip_tx_packetizer_header[79:72] <= {top_ip_tx_packetizer_sink_param_protocol[7:0]};
    top_ip_tx_packetizer_header[127:96] <= {top_ip_tx_packetizer_sink_param_sender_ip[7:0], top_ip_tx_packetizer_sink_param_sender_ip[15:8], top_ip_tx_packetizer_sink_param_sender_ip[23:16], top_ip_tx_packetizer_sink_param_sender_ip[31:24]};
    top_ip_tx_packetizer_header[159:128] <= {top_ip_tx_packetizer_sink_param_target_ip[7:0], top_ip_tx_packetizer_sink_param_target_ip[15:8], top_ip_tx_packetizer_sink_param_target_ip[23:16], top_ip_tx_packetizer_sink_param_target_ip[31:24]};
    top_ip_tx_packetizer_header[31:16] <= {top_ip_tx_packetizer_sink_param_total_length[7:0], top_ip_tx_packetizer_sink_param_total_length[15:8]};
    top_ip_tx_packetizer_header[71:64] <= {top_ip_tx_packetizer_sink_param_ttl[7:0]};
    top_ip_tx_packetizer_header[7:4] <= {top_ip_tx_packetizer_sink_param_version[3:0]};
end
assign top_ip_tx_packetizer_sink_last_be = top_ip_tx_packetizer_sink_last;
assign top_ip_tx_packetizer_new_last_be = {top_ip_tx_packetizer_sink_last_be};
assign top_ip_tx_packetizer_in_data_copy = (top_ip_tx_packetizer_is_ongoing0 | top_ip_tx_packetizer_is_ongoing1);
always @(*) begin
    top_ip_tx_packetizer_source_last <= 1'd0;
    if (top_ip_tx_packetizer_source_last_s) begin
        top_ip_tx_packetizer_source_last <= top_ip_tx_packetizer_source_last_b;
    end else begin
        top_ip_tx_packetizer_source_last <= top_ip_tx_packetizer_source_last_a;
    end
end
assign top_ip_tx_packetizer_source_payload_error = top_ip_tx_packetizer_sink_payload_error;
always @(*) begin
    liteethip_liteethiptx_fsm0_next_state <= 2'd0;
    liteethip_liteethiptx_fsm1_next_state <= 1'd0;
    top_ip_tx_packetizer_count_liteethip_fsm0_next_value0 <= 5'd0;
    top_ip_tx_packetizer_count_liteethip_fsm0_next_value_ce0 <= 1'd0;
    top_ip_tx_packetizer_delayed_last_be_liteethip_fsm1_next_value0 <= 1'd0;
    top_ip_tx_packetizer_delayed_last_be_liteethip_fsm1_next_value_ce0 <= 1'd0;
    top_ip_tx_packetizer_fsm_from_idle_liteethip_fsm0_next_value1 <= 1'd0;
    top_ip_tx_packetizer_fsm_from_idle_liteethip_fsm0_next_value_ce1 <= 1'd0;
    top_ip_tx_packetizer_is_ongoing0 <= 1'd0;
    top_ip_tx_packetizer_is_ongoing1 <= 1'd0;
    top_ip_tx_packetizer_is_ongoing2 <= 1'd0;
    top_ip_tx_packetizer_sink_ready <= 1'd0;
    top_ip_tx_packetizer_source_last_a <= 1'd0;
    top_ip_tx_packetizer_source_last_b <= 1'd0;
    top_ip_tx_packetizer_source_last_s <= 1'd0;
    top_ip_tx_packetizer_source_payload_data <= 8'd0;
    top_ip_tx_packetizer_source_payload_last_be <= 1'd0;
    top_ip_tx_packetizer_source_valid <= 1'd0;
    top_ip_tx_packetizer_sr_load <= 1'd0;
    top_ip_tx_packetizer_sr_shift <= 1'd0;
    liteethip_liteethiptx_fsm0_next_state <= liteethip_liteethiptx_fsm0_state;
    case (liteethip_liteethiptx_fsm0_state)
        1'd1: begin
            top_ip_tx_packetizer_source_valid <= 1'd1;
            top_ip_tx_packetizer_source_last_a <= 1'd0;
            top_ip_tx_packetizer_source_payload_data <= top_ip_tx_packetizer_sr[159:8];
            if ((top_ip_tx_packetizer_source_valid & top_ip_tx_packetizer_source_ready)) begin
                top_ip_tx_packetizer_sr_shift <= 1'd1;
                if ((top_ip_tx_packetizer_count == 5'd19)) begin
                    top_ip_tx_packetizer_sr_shift <= 1'd0;
                    liteethip_liteethiptx_fsm0_next_state <= 2'd2;
                    top_ip_tx_packetizer_count_liteethip_fsm0_next_value0 <= (top_ip_tx_packetizer_count + 1'd1);
                    top_ip_tx_packetizer_count_liteethip_fsm0_next_value_ce0 <= 1'd1;
                end else begin
                    top_ip_tx_packetizer_count_liteethip_fsm0_next_value0 <= (top_ip_tx_packetizer_count + 1'd1);
                    top_ip_tx_packetizer_count_liteethip_fsm0_next_value_ce0 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_ip_tx_packetizer_source_valid <= top_ip_tx_packetizer_sink_valid;
            top_ip_tx_packetizer_source_last_a <= top_ip_tx_packetizer_sink_last;
            top_ip_tx_packetizer_source_payload_data <= top_ip_tx_packetizer_sink_payload_data;
            if ((top_ip_tx_packetizer_source_valid & top_ip_tx_packetizer_source_ready)) begin
                top_ip_tx_packetizer_sink_ready <= 1'd1;
                if (top_ip_tx_packetizer_source_last) begin
                    liteethip_liteethiptx_fsm0_next_state <= 1'd0;
                end
            end
            top_ip_tx_packetizer_is_ongoing0 <= 1'd1;
        end
        2'd3: begin
            top_ip_tx_packetizer_is_ongoing1 <= 1'd1;
        end
        default: begin
            top_ip_tx_packetizer_sink_ready <= 1'd1;
            top_ip_tx_packetizer_count_liteethip_fsm0_next_value0 <= 1'd1;
            top_ip_tx_packetizer_count_liteethip_fsm0_next_value_ce0 <= 1'd1;
            if (top_ip_tx_packetizer_sink_valid) begin
                top_ip_tx_packetizer_sink_ready <= 1'd0;
                top_ip_tx_packetizer_source_valid <= 1'd1;
                top_ip_tx_packetizer_source_last_a <= 1'd0;
                top_ip_tx_packetizer_source_payload_data <= top_ip_tx_packetizer_header[7:0];
                if ((top_ip_tx_packetizer_source_valid & top_ip_tx_packetizer_source_ready)) begin
                    top_ip_tx_packetizer_sr_load <= 1'd1;
                    top_ip_tx_packetizer_fsm_from_idle_liteethip_fsm0_next_value1 <= 1'd1;
                    top_ip_tx_packetizer_fsm_from_idle_liteethip_fsm0_next_value_ce1 <= 1'd1;
                    if (1'd0) begin
                        liteethip_liteethiptx_fsm0_next_state <= 2'd2;
                    end else begin
                        liteethip_liteethiptx_fsm0_next_state <= 1'd1;
                    end
                end
            end
            top_ip_tx_packetizer_is_ongoing2 <= 1'd1;
        end
    endcase
    liteethip_liteethiptx_fsm1_next_state <= liteethip_liteethiptx_fsm1_state;
    case (liteethip_liteethiptx_fsm1_state)
        1'd1: begin
            top_ip_tx_packetizer_source_last_b <= 1'd1;
            top_ip_tx_packetizer_source_last_s <= 1'd1;
            top_ip_tx_packetizer_source_payload_last_be <= top_ip_tx_packetizer_delayed_last_be;
            top_ip_tx_packetizer_sink_ready <= 1'd0;
            if (top_ip_tx_packetizer_source_ready) begin
                liteethip_liteethiptx_fsm1_next_state <= 1'd0;
            end
        end
        default: begin
            if (((top_ip_tx_packetizer_in_data_copy & top_ip_tx_packetizer_sink_last) & (top_ip_tx_packetizer_sink_last_be > top_ip_tx_packetizer_new_last_be))) begin
                top_ip_tx_packetizer_source_last_b <= 1'd0;
                top_ip_tx_packetizer_source_last_s <= 1'd1;
                top_ip_tx_packetizer_source_payload_last_be <= 1'd0;
                if ((top_ip_tx_packetizer_source_ready & top_ip_tx_packetizer_source_valid)) begin
                    top_ip_tx_packetizer_delayed_last_be_liteethip_fsm1_next_value0 <= top_ip_tx_packetizer_new_last_be;
                    top_ip_tx_packetizer_delayed_last_be_liteethip_fsm1_next_value_ce0 <= 1'd1;
                    liteethip_liteethiptx_fsm1_next_state <= 1'd1;
                end
            end else begin
                if (top_ip_tx_packetizer_in_data_copy) begin
                    top_ip_tx_packetizer_source_last_b <= top_ip_tx_packetizer_sink_last;
                    top_ip_tx_packetizer_source_last_s <= 1'd1;
                    top_ip_tx_packetizer_source_payload_last_be <= top_ip_tx_packetizer_new_last_be;
                end
            end
            if (top_ip_tx_packetizer_in_data_copy) begin
                top_ip_tx_packetizer_sink_ready <= top_ip_tx_packetizer_source_ready;
            end else begin
                if (top_ip_tx_packetizer_is_ongoing2) begin
                    top_ip_tx_packetizer_sink_ready <= (~top_ip_tx_packetizer_sink_valid);
                end
            end
        end
    endcase
end
always @(*) begin
    liteethip_liteethiptx_next_state <= 3'd0;
    top_arp_table_request_request_valid <= 1'd0;
    top_arp_table_response_response_ready <= 1'd0;
    top_ip_tx_packetizer_source_ready <= 1'd0;
    top_ip_tx_source_source_first0 <= 1'd0;
    top_ip_tx_source_source_last0 <= 1'd0;
    top_ip_tx_source_source_payload_data0 <= 8'd0;
    top_ip_tx_source_source_payload_error0 <= 1'd0;
    top_ip_tx_source_source_payload_ethernet_type <= 16'd0;
    top_ip_tx_source_source_payload_last_be0 <= 1'd0;
    top_ip_tx_source_source_payload_sender_mac <= 48'd0;
    top_ip_tx_source_source_payload_target_mac <= 48'd0;
    top_ip_tx_source_source_valid0 <= 1'd0;
    top_ip_tx_target_mac_liteethip_next_value <= 48'd0;
    top_ip_tx_target_mac_liteethip_next_value_ce <= 1'd0;
    top_ip_tx_target_unreachable <= 1'd0;
    liteethip_liteethiptx_next_state <= liteethip_liteethiptx_state;
    case (liteethip_liteethiptx_state)
        1'd1: begin
            top_arp_table_request_request_valid <= 1'd1;
            if ((top_arp_table_request_request_valid & top_arp_table_request_request_ready)) begin
                liteethip_liteethiptx_next_state <= 2'd2;
            end
        end
        2'd2: begin
            if (top_arp_table_response_response_valid) begin
                top_ip_tx_target_mac_liteethip_next_value <= top_arp_table_response_response_payload_mac_address;
                top_ip_tx_target_mac_liteethip_next_value_ce <= 1'd1;
                top_arp_table_response_response_ready <= 1'd1;
                if (top_arp_table_response_response_payload_failed) begin
                    top_ip_tx_target_unreachable <= 1'd1;
                    liteethip_liteethiptx_next_state <= 3'd4;
                end else begin
                    liteethip_liteethiptx_next_state <= 2'd3;
                end
            end
        end
        2'd3: begin
            top_ip_tx_source_source_valid0 <= top_ip_tx_packetizer_source_valid;
            top_ip_tx_packetizer_source_ready <= top_ip_tx_source_source_ready0;
            top_ip_tx_source_source_first0 <= top_ip_tx_packetizer_source_first;
            top_ip_tx_source_source_last0 <= top_ip_tx_packetizer_source_last;
            top_ip_tx_source_source_payload_ethernet_type <= top_ip_tx_packetizer_source_payload_ethernet_type;
            top_ip_tx_source_source_payload_sender_mac <= top_ip_tx_packetizer_source_payload_sender_mac;
            top_ip_tx_source_source_payload_target_mac <= top_ip_tx_packetizer_source_payload_target_mac;
            top_ip_tx_source_source_payload_data0 <= top_ip_tx_packetizer_source_payload_data;
            top_ip_tx_source_source_payload_last_be0 <= top_ip_tx_packetizer_source_payload_last_be;
            top_ip_tx_source_source_payload_error0 <= top_ip_tx_packetizer_source_payload_error;
            top_ip_tx_source_source_payload_ethernet_type <= 12'd2048;
            top_ip_tx_source_source_payload_target_mac <= top_ip_tx_target_mac;
            top_ip_tx_source_source_payload_sender_mac <= 45'd18566422200321;
            if (((top_ip_tx_source_source_valid0 & top_ip_tx_source_source_last0) & top_ip_tx_source_source_ready0)) begin
                liteethip_liteethiptx_next_state <= 1'd0;
            end
        end
        3'd4: begin
            top_ip_tx_packetizer_source_ready <= 1'd1;
            if (((top_ip_tx_packetizer_source_valid & top_ip_tx_packetizer_source_last) & top_ip_tx_packetizer_source_ready)) begin
                liteethip_liteethiptx_next_state <= 1'd0;
            end
        end
        default: begin
            if (top_ip_tx_packetizer_source_valid) begin
                if ((top_ip_tx_source_source_param_ip_address[7:0] == 8'd255)) begin
                    top_ip_tx_target_mac_liteethip_next_value <= 48'd281474976710655;
                    top_ip_tx_target_mac_liteethip_next_value_ce <= 1'd1;
                    liteethip_liteethiptx_next_state <= 2'd3;
                end else begin
                    if ((top_ip_tx_source_source_param_ip_address[31:28] == 4'd14)) begin
                        top_ip_tx_target_mac_liteethip_next_value <= {24'd65630, 1'd0, top_ip_tx_source_source_param_ip_address[22:0]};
                        top_ip_tx_target_mac_liteethip_next_value_ce <= 1'd1;
                        liteethip_liteethiptx_next_state <= 2'd3;
                    end else begin
                        liteethip_liteethiptx_next_state <= 1'd1;
                    end
                end
            end
        end
    endcase
end
assign top_ip_rx_depacketizer_sink_valid = top_ip_rx_sink_sink_valid;
assign top_ip_rx_sink_sink_ready = top_ip_rx_depacketizer_sink_ready;
assign top_ip_rx_depacketizer_sink_first = top_ip_rx_sink_sink_first;
assign top_ip_rx_depacketizer_sink_last = top_ip_rx_sink_sink_last;
assign top_ip_rx_depacketizer_sink_payload_ethernet_type = top_ip_rx_sink_sink_payload_ethernet_type;
assign top_ip_rx_depacketizer_sink_payload_sender_mac = top_ip_rx_sink_sink_payload_sender_mac;
assign top_ip_rx_depacketizer_sink_payload_target_mac = top_ip_rx_sink_sink_payload_target_mac;
assign top_ip_rx_depacketizer_sink_payload_data = top_ip_rx_sink_sink_payload_data;
assign top_ip_rx_depacketizer_sink_payload_last_be = top_ip_rx_sink_sink_payload_last_be;
assign top_ip_rx_depacketizer_sink_payload_error = top_ip_rx_sink_sink_payload_error;
assign top_ip_rx_liteethipv4checksum_header = top_ip_rx_depacketizer_header;
assign top_ip_rx_reset = (~top_ip_rx_depacketizer_source_valid);
assign top_ip_rx_ce = 1'd1;
assign top_ip_rx_source_source_last = top_ip_rx_depacketizer_source_last;
assign top_ip_rx_source_source_payload_data = top_ip_rx_depacketizer_source_payload_data;
assign top_ip_rx_source_source_payload_last_be = top_ip_rx_depacketizer_source_payload_last_be;
assign top_ip_rx_source_source_payload_error = top_ip_rx_depacketizer_source_payload_error;
assign top_ip_rx_source_source_param_protocol = top_ip_rx_depacketizer_source_param_protocol;
assign top_ip_rx_source_source_param_length = (top_ip_rx_depacketizer_source_param_total_length - 5'd20);
assign top_ip_rx_source_source_param_ip_address = top_ip_rx_depacketizer_source_param_sender_ip;
assign top_ip_rx_depacketizer_header = top_ip_rx_depacketizer_sr;
assign top_ip_rx_depacketizer_source_param_checksum = {rhs_slice_proxy43[7:0], rhs_slice_proxy42[15:8]};
assign top_ip_rx_depacketizer_source_param_identification = {rhs_slice_proxy45[7:0], rhs_slice_proxy44[15:8]};
assign top_ip_rx_depacketizer_source_param_ihl = {rhs_slice_proxy46[3:0]};
assign top_ip_rx_depacketizer_source_param_protocol = {rhs_slice_proxy47[7:0]};
assign top_ip_rx_depacketizer_source_param_sender_ip = {rhs_slice_proxy51[7:0], rhs_slice_proxy50[15:8], rhs_slice_proxy49[23:16], rhs_slice_proxy48[31:24]};
assign top_ip_rx_depacketizer_source_param_target_ip = {rhs_slice_proxy55[7:0], rhs_slice_proxy54[15:8], rhs_slice_proxy53[23:16], rhs_slice_proxy52[31:24]};
assign top_ip_rx_depacketizer_source_param_total_length = {rhs_slice_proxy57[7:0], rhs_slice_proxy56[15:8]};
assign top_ip_rx_depacketizer_source_param_ttl = {rhs_slice_proxy58[7:0]};
assign top_ip_rx_depacketizer_source_param_version = {rhs_slice_proxy59[3:0]};
assign top_ip_rx_depacketizer_source_payload_error = top_ip_rx_depacketizer_sink_payload_error;
assign top_ip_rx_depacketizer_sink_last_be = top_ip_rx_depacketizer_sink_last;
assign top_ip_rx_depacketizer_new_last_be = {top_ip_rx_depacketizer_sink_last_be};
assign top_ip_rx_depacketizer_is_in_copy = (top_ip_rx_depacketizer_is_ongoing0 | top_ip_rx_depacketizer_is_ongoing1);
always @(*) begin
    top_ip_rx_depacketizer_source_last <= 1'd0;
    if (top_ip_rx_depacketizer_source_last_s) begin
        top_ip_rx_depacketizer_source_last <= top_ip_rx_depacketizer_source_last_b;
    end else begin
        top_ip_rx_depacketizer_source_last <= top_ip_rx_depacketizer_source_last_a;
    end
end
always @(*) begin
    liteethip_liteethiprx_fsm0_next_state <= 2'd0;
    liteethip_liteethiprx_fsm1_next_state <= 1'd0;
    top_ip_rx_depacketizer_count_liteethip_fsm0_next_value2 <= 5'd0;
    top_ip_rx_depacketizer_count_liteethip_fsm0_next_value_ce2 <= 1'd0;
    top_ip_rx_depacketizer_delayed_last_be_liteethip_fsm1_next_value1 <= 1'd0;
    top_ip_rx_depacketizer_delayed_last_be_liteethip_fsm1_next_value_ce1 <= 1'd0;
    top_ip_rx_depacketizer_fsm_from_idle_liteethip_fsm0_next_value3 <= 1'd0;
    top_ip_rx_depacketizer_fsm_from_idle_liteethip_fsm0_next_value_ce3 <= 1'd0;
    top_ip_rx_depacketizer_is_ongoing0 <= 1'd0;
    top_ip_rx_depacketizer_is_ongoing1 <= 1'd0;
    top_ip_rx_depacketizer_is_ongoing2 <= 1'd0;
    top_ip_rx_depacketizer_is_ongoing3 <= 1'd0;
    top_ip_rx_depacketizer_sink_ready <= 1'd0;
    top_ip_rx_depacketizer_source_last_a <= 1'd0;
    top_ip_rx_depacketizer_source_last_b <= 1'd0;
    top_ip_rx_depacketizer_source_last_s <= 1'd0;
    top_ip_rx_depacketizer_source_payload_data <= 8'd0;
    top_ip_rx_depacketizer_source_payload_last_be <= 1'd0;
    top_ip_rx_depacketizer_source_valid <= 1'd0;
    top_ip_rx_depacketizer_sr_shift <= 1'd0;
    liteethip_liteethiprx_fsm0_next_state <= liteethip_liteethiprx_fsm0_state;
    case (liteethip_liteethiprx_fsm0_state)
        1'd1: begin
            top_ip_rx_depacketizer_sink_ready <= 1'd1;
            if (top_ip_rx_depacketizer_sink_valid) begin
                top_ip_rx_depacketizer_count_liteethip_fsm0_next_value2 <= (top_ip_rx_depacketizer_count + 1'd1);
                top_ip_rx_depacketizer_count_liteethip_fsm0_next_value_ce2 <= 1'd1;
                top_ip_rx_depacketizer_sr_shift <= 1'd1;
                if ((top_ip_rx_depacketizer_count == 5'd19)) begin
                    liteethip_liteethiprx_fsm0_next_state <= 2'd2;
                    top_ip_rx_depacketizer_count_liteethip_fsm0_next_value2 <= (top_ip_rx_depacketizer_count + 1'd1);
                    top_ip_rx_depacketizer_count_liteethip_fsm0_next_value_ce2 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_ip_rx_depacketizer_source_valid <= (top_ip_rx_depacketizer_sink_valid | top_ip_rx_depacketizer_sink_d_last);
            top_ip_rx_depacketizer_source_last_a <= (top_ip_rx_depacketizer_sink_last | top_ip_rx_depacketizer_sink_d_last);
            top_ip_rx_depacketizer_sink_ready <= top_ip_rx_depacketizer_source_ready;
            top_ip_rx_depacketizer_source_payload_data <= top_ip_rx_depacketizer_sink_payload_data;
            if ((top_ip_rx_depacketizer_source_valid & top_ip_rx_depacketizer_source_ready)) begin
                if (top_ip_rx_depacketizer_source_last) begin
                    liteethip_liteethiprx_fsm0_next_state <= 1'd0;
                end
            end
            top_ip_rx_depacketizer_is_ongoing0 <= 1'd1;
            top_ip_rx_depacketizer_is_ongoing2 <= 1'd1;
        end
        2'd3: begin
            top_ip_rx_depacketizer_is_ongoing1 <= 1'd1;
            top_ip_rx_depacketizer_is_ongoing3 <= 1'd1;
        end
        default: begin
            top_ip_rx_depacketizer_sink_ready <= 1'd1;
            top_ip_rx_depacketizer_count_liteethip_fsm0_next_value2 <= 1'd1;
            top_ip_rx_depacketizer_count_liteethip_fsm0_next_value_ce2 <= 1'd1;
            if (top_ip_rx_depacketizer_sink_valid) begin
                top_ip_rx_depacketizer_sr_shift <= 1'd1;
                top_ip_rx_depacketizer_fsm_from_idle_liteethip_fsm0_next_value3 <= 1'd1;
                top_ip_rx_depacketizer_fsm_from_idle_liteethip_fsm0_next_value_ce3 <= 1'd1;
                if (1'd0) begin
                    liteethip_liteethiprx_fsm0_next_state <= 2'd2;
                end else begin
                    liteethip_liteethiprx_fsm0_next_state <= 1'd1;
                end
            end
        end
    endcase
    liteethip_liteethiprx_fsm1_next_state <= liteethip_liteethiprx_fsm1_state;
    case (liteethip_liteethiprx_fsm1_state)
        1'd1: begin
            top_ip_rx_depacketizer_source_last_b <= 1'd1;
            top_ip_rx_depacketizer_source_last_s <= 1'd1;
            top_ip_rx_depacketizer_source_payload_last_be <= top_ip_rx_depacketizer_delayed_last_be;
            top_ip_rx_depacketizer_sink_ready <= 1'd0;
            if ((top_ip_rx_depacketizer_source_ready & top_ip_rx_depacketizer_source_valid)) begin
                liteethip_liteethiprx_fsm1_next_state <= 1'd0;
            end
        end
        default: begin
            if (((top_ip_rx_depacketizer_sink_valid & top_ip_rx_depacketizer_sink_last) & (top_ip_rx_depacketizer_sink_last_be > top_ip_rx_depacketizer_new_last_be))) begin
                top_ip_rx_depacketizer_source_last_b <= 1'd0;
                top_ip_rx_depacketizer_source_last_s <= 1'd1;
                top_ip_rx_depacketizer_source_payload_last_be <= 1'd0;
                if (((top_ip_rx_depacketizer_source_ready & top_ip_rx_depacketizer_source_valid) | ((~top_ip_rx_depacketizer_was_in_copy) & top_ip_rx_depacketizer_is_in_copy))) begin
                    top_ip_rx_depacketizer_delayed_last_be_liteethip_fsm1_next_value1 <= top_ip_rx_depacketizer_new_last_be;
                    top_ip_rx_depacketizer_delayed_last_be_liteethip_fsm1_next_value_ce1 <= 1'd1;
                    liteethip_liteethiprx_fsm1_next_state <= 1'd1;
                end
            end else begin
                if (top_ip_rx_depacketizer_sink_last) begin
                    top_ip_rx_depacketizer_source_last_b <= 1'd1;
                    top_ip_rx_depacketizer_source_last_s <= 1'd1;
                    top_ip_rx_depacketizer_source_payload_last_be <= top_ip_rx_depacketizer_new_last_be;
                end
            end
            if ((top_ip_rx_depacketizer_is_ongoing2 | (top_ip_rx_depacketizer_is_ongoing3 & (~top_ip_rx_depacketizer_fsm_from_idle)))) begin
                top_ip_rx_depacketizer_sink_ready <= top_ip_rx_depacketizer_source_ready;
            end else begin
                top_ip_rx_depacketizer_sink_ready <= 1'd1;
            end
        end
    endcase
end
assign top_ip_rx_liteethipv4checksum_s_next0 = (top_ip_rx_liteethipv4checksum_r + top_ip_rx_liteethipv4checksum_header[15:0]);
assign top_ip_rx_liteethipv4checksum_s_next1 = (top_ip_rx_liteethipv4checksum_r_next0 + top_ip_rx_liteethipv4checksum_header[31:16]);
assign top_ip_rx_liteethipv4checksum_s_next2 = (top_ip_rx_liteethipv4checksum_r_next1 + top_ip_rx_liteethipv4checksum_header[47:32]);
assign top_ip_rx_liteethipv4checksum_s_next3 = (top_ip_rx_liteethipv4checksum_r_next2 + top_ip_rx_liteethipv4checksum_header[63:48]);
assign top_ip_rx_liteethipv4checksum_s_next4 = (top_ip_rx_liteethipv4checksum_r_next3 + top_ip_rx_liteethipv4checksum_header[79:64]);
assign top_ip_rx_liteethipv4checksum_s_next5 = (top_ip_rx_liteethipv4checksum_r_next4 + top_ip_rx_liteethipv4checksum_header[95:80]);
assign top_ip_rx_liteethipv4checksum_s_next6 = (top_ip_rx_liteethipv4checksum_r_next5 + top_ip_rx_liteethipv4checksum_header[111:96]);
assign top_ip_rx_liteethipv4checksum_s_next7 = (top_ip_rx_liteethipv4checksum_r_next6 + top_ip_rx_liteethipv4checksum_header[127:112]);
assign top_ip_rx_liteethipv4checksum_s_next8 = (top_ip_rx_liteethipv4checksum_r_next7 + top_ip_rx_liteethipv4checksum_header[143:128]);
assign top_ip_rx_liteethipv4checksum_s_next9 = (top_ip_rx_liteethipv4checksum_r_next8 + top_ip_rx_liteethipv4checksum_header[159:144]);
assign top_ip_rx_liteethipv4checksum_value = (~{top_ip_rx_liteethipv4checksum_r_next9[7:0], top_ip_rx_liteethipv4checksum_r_next9[15:8]});
assign top_ip_rx_liteethipv4checksum_counter_ce = (~top_ip_rx_liteethipv4checksum_done);
assign top_ip_rx_liteethipv4checksum_done = (top_ip_rx_liteethipv4checksum_counter == 4'd11);
always @(*) begin
    liteethip_liteethiprx_next_state <= 2'd0;
    top_ip_rx_depacketizer_source_ready <= 1'd0;
    top_ip_rx_source_source_valid <= 1'd0;
    liteethip_liteethiprx_next_state <= liteethip_liteethiprx_state;
    case (liteethip_liteethiprx_state)
        1'd1: begin
            top_ip_rx_source_source_valid <= top_ip_rx_depacketizer_source_valid;
            top_ip_rx_depacketizer_source_ready <= top_ip_rx_source_source_ready;
            if ((top_ip_rx_source_source_valid & top_ip_rx_source_source_ready)) begin
                if (top_ip_rx_source_source_last) begin
                    liteethip_liteethiprx_next_state <= 1'd0;
                end
            end
        end
        2'd2: begin
            top_ip_rx_depacketizer_source_ready <= 1'd1;
            if (((top_ip_rx_depacketizer_source_valid & top_ip_rx_depacketizer_source_last) & top_ip_rx_depacketizer_source_ready)) begin
                liteethip_liteethiprx_next_state <= 1'd0;
            end
        end
        default: begin
            if ((top_ip_rx_depacketizer_source_valid & top_ip_rx_liteethipv4checksum_done)) begin
                liteethip_liteethiprx_next_state <= 2'd2;
                if ((((((top_ip_rx_depacketizer_source_param_target_ip == 28'd167772360) | 1'd1) & (top_ip_rx_depacketizer_source_param_version == 3'd4)) & (top_ip_rx_depacketizer_source_param_ihl == 3'd5)) & (top_ip_rx_liteethipv4checksum_value == 1'd0))) begin
                    liteethip_liteethiprx_next_state <= 1'd1;
                end
            end
        end
    endcase
end
always @(*) begin
    liteethip_sel0 <= 2'd0;
    if ((top_ip_crossbar_sink_param_protocol == 1'd1)) begin
        liteethip_sel0 <= 1'd1;
    end
    if ((top_ip_crossbar_sink_param_protocol == 5'd17)) begin
        liteethip_sel0 <= 2'd2;
    end
end
always @(*) begin
    liteethip_request <= 2'd0;
    liteethip_request[0] <= liteethip_status0_ongoing0;
    liteethip_request[1] <= liteethip_status1_ongoing0;
end
always @(*) begin
    top_icmp_ip_port_sink_ready <= 1'd0;
    top_ip_crossbar_source_first <= 1'd0;
    top_ip_crossbar_source_last <= 1'd0;
    top_ip_crossbar_source_param_ip_address <= 32'd0;
    top_ip_crossbar_source_param_length <= 16'd0;
    top_ip_crossbar_source_param_protocol <= 8'd0;
    top_ip_crossbar_source_payload_data <= 8'd0;
    top_ip_crossbar_source_payload_error <= 1'd0;
    top_ip_crossbar_source_payload_last_be <= 1'd0;
    top_ip_crossbar_source_valid <= 1'd0;
    top_ip_port_sink_ready <= 1'd0;
    case (liteethip_grant)
        1'd0: begin
            top_ip_crossbar_source_valid <= top_icmp_ip_port_sink_valid;
            top_icmp_ip_port_sink_ready <= top_ip_crossbar_source_ready;
            top_ip_crossbar_source_first <= top_icmp_ip_port_sink_first;
            top_ip_crossbar_source_last <= top_icmp_ip_port_sink_last;
            top_ip_crossbar_source_payload_data <= top_icmp_ip_port_sink_payload_data;
            top_ip_crossbar_source_payload_last_be <= top_icmp_ip_port_sink_payload_last_be;
            top_ip_crossbar_source_payload_error <= top_icmp_ip_port_sink_payload_error;
            top_ip_crossbar_source_param_length <= top_icmp_ip_port_sink_param_length;
            top_ip_crossbar_source_param_protocol <= top_icmp_ip_port_sink_param_protocol;
            top_ip_crossbar_source_param_ip_address <= top_icmp_ip_port_sink_param_ip_address;
        end
        1'd1: begin
            top_ip_crossbar_source_valid <= top_ip_port_sink_valid;
            top_ip_port_sink_ready <= top_ip_crossbar_source_ready;
            top_ip_crossbar_source_first <= top_ip_port_sink_first;
            top_ip_crossbar_source_last <= top_ip_port_sink_last;
            top_ip_crossbar_source_payload_data <= top_ip_port_sink_payload_data;
            top_ip_crossbar_source_payload_last_be <= top_ip_port_sink_payload_last_be;
            top_ip_crossbar_source_payload_error <= top_ip_port_sink_payload_error;
            top_ip_crossbar_source_param_length <= top_ip_port_sink_param_length;
            top_ip_crossbar_source_param_protocol <= top_ip_port_sink_param_protocol;
            top_ip_crossbar_source_param_ip_address <= top_ip_port_sink_param_ip_address;
        end
    endcase
end
assign liteethip_status0_last = ((top_icmp_ip_port_sink_valid & top_icmp_ip_port_sink_last) & top_icmp_ip_port_sink_ready);
assign liteethip_status0_ongoing0 = ((top_icmp_ip_port_sink_valid | liteethip_status0_ongoing1) & (~liteethip_status0_last));
assign liteethip_status1_last = ((top_ip_port_sink_valid & top_ip_port_sink_last) & top_ip_port_sink_ready);
assign liteethip_status1_ongoing0 = ((top_ip_port_sink_valid | liteethip_status1_ongoing1) & (~liteethip_status1_last));
always @(*) begin
    liteethip_sel1 <= 2'd0;
    if (liteethip_first) begin
        liteethip_sel1 <= liteethip_sel0;
    end else begin
        liteethip_sel1 <= liteethip_sel_ongoing;
    end
end
always @(*) begin
    top_icmp_ip_port_source_first <= 1'd0;
    top_icmp_ip_port_source_last <= 1'd0;
    top_icmp_ip_port_source_param_ip_address <= 32'd0;
    top_icmp_ip_port_source_param_length <= 16'd0;
    top_icmp_ip_port_source_param_protocol <= 8'd0;
    top_icmp_ip_port_source_payload_data <= 8'd0;
    top_icmp_ip_port_source_payload_error <= 1'd0;
    top_icmp_ip_port_source_payload_last_be <= 1'd0;
    top_icmp_ip_port_source_valid <= 1'd0;
    top_ip_crossbar_sink_ready <= 1'd0;
    top_ip_port_source_first <= 1'd0;
    top_ip_port_source_last <= 1'd0;
    top_ip_port_source_param_ip_address <= 32'd0;
    top_ip_port_source_param_length <= 16'd0;
    top_ip_port_source_param_protocol <= 8'd0;
    top_ip_port_source_payload_data <= 8'd0;
    top_ip_port_source_payload_error <= 1'd0;
    top_ip_port_source_payload_last_be <= 1'd0;
    top_ip_port_source_valid <= 1'd0;
    case (liteethip_sel1)
        1'd1: begin
            top_icmp_ip_port_source_valid <= top_ip_crossbar_sink_valid;
            top_ip_crossbar_sink_ready <= top_icmp_ip_port_source_ready;
            top_icmp_ip_port_source_first <= top_ip_crossbar_sink_first;
            top_icmp_ip_port_source_last <= top_ip_crossbar_sink_last;
            top_icmp_ip_port_source_payload_data <= top_ip_crossbar_sink_payload_data;
            top_icmp_ip_port_source_payload_last_be <= top_ip_crossbar_sink_payload_last_be;
            top_icmp_ip_port_source_payload_error <= top_ip_crossbar_sink_payload_error;
            top_icmp_ip_port_source_param_length <= top_ip_crossbar_sink_param_length;
            top_icmp_ip_port_source_param_protocol <= top_ip_crossbar_sink_param_protocol;
            top_icmp_ip_port_source_param_ip_address <= top_ip_crossbar_sink_param_ip_address;
        end
        2'd2: begin
            top_ip_port_source_valid <= top_ip_crossbar_sink_valid;
            top_ip_crossbar_sink_ready <= top_ip_port_source_ready;
            top_ip_port_source_first <= top_ip_crossbar_sink_first;
            top_ip_port_source_last <= top_ip_crossbar_sink_last;
            top_ip_port_source_payload_data <= top_ip_crossbar_sink_payload_data;
            top_ip_port_source_payload_last_be <= top_ip_crossbar_sink_payload_last_be;
            top_ip_port_source_payload_error <= top_ip_crossbar_sink_payload_error;
            top_ip_port_source_param_length <= top_ip_crossbar_sink_param_length;
            top_ip_port_source_param_protocol <= top_ip_crossbar_sink_param_protocol;
            top_ip_port_source_param_ip_address <= top_ip_crossbar_sink_param_ip_address;
        end
        default: begin
            top_ip_crossbar_sink_ready <= 1'd1;
        end
    endcase
end
assign liteethip_last = ((top_ip_crossbar_sink_valid & top_ip_crossbar_sink_last) & top_ip_crossbar_sink_ready);
assign liteethip_ongoing0 = ((top_ip_crossbar_sink_valid | liteethip_ongoing1) & (~liteethip_last));
assign top_icmp_echo_sink_valid = top_icmp_rx_source_source_valid;
assign top_icmp_rx_source_source_ready = top_icmp_echo_sink_ready;
assign top_icmp_echo_sink_first = top_icmp_rx_source_source_first;
assign top_icmp_echo_sink_last = top_icmp_rx_source_source_last;
assign top_icmp_echo_sink_payload_data = top_icmp_rx_source_source_payload_data;
assign top_icmp_echo_sink_payload_last_be = top_icmp_rx_source_source_payload_last_be;
assign top_icmp_echo_sink_payload_error = top_icmp_rx_source_source_payload_error;
assign top_icmp_echo_sink_param_checksum = top_icmp_rx_source_source_param_checksum;
assign top_icmp_echo_sink_param_code = top_icmp_rx_source_source_param_code;
assign top_icmp_echo_sink_param_msgtype = top_icmp_rx_source_source_param_msgtype;
assign top_icmp_echo_sink_param_quench = top_icmp_rx_source_source_param_quench;
assign top_icmp_echo_sink_param_ip_address = top_icmp_rx_source_source_param_ip_address;
assign top_icmp_echo_sink_param_length = top_icmp_rx_source_source_param_length;
assign top_icmp_tx_sink_sink_valid = top_icmp_echo_source_valid;
assign top_icmp_echo_source_ready = top_icmp_tx_sink_sink_ready;
assign top_icmp_tx_sink_sink_first = top_icmp_echo_source_first;
assign top_icmp_tx_sink_sink_last = top_icmp_echo_source_last;
assign top_icmp_tx_sink_sink_payload_data = top_icmp_echo_source_payload_data;
assign top_icmp_tx_sink_sink_payload_last_be = top_icmp_echo_source_payload_last_be;
assign top_icmp_tx_sink_sink_payload_error = top_icmp_echo_source_payload_error;
assign top_icmp_tx_sink_sink_param_checksum = top_icmp_echo_source_param_checksum;
assign top_icmp_tx_sink_sink_param_code = top_icmp_echo_source_param_code;
assign top_icmp_tx_sink_sink_param_msgtype = top_icmp_echo_source_param_msgtype;
assign top_icmp_tx_sink_sink_param_quench = top_icmp_echo_source_param_quench;
assign top_icmp_tx_sink_sink_param_ip_address = top_icmp_echo_source_param_ip_address;
assign top_icmp_tx_sink_sink_param_length = top_icmp_echo_source_param_length;
assign top_icmp_ip_port_sink_valid = top_icmp_tx_source_source_valid;
assign top_icmp_tx_source_source_ready = top_icmp_ip_port_sink_ready;
assign top_icmp_ip_port_sink_first = top_icmp_tx_source_source_first;
assign top_icmp_ip_port_sink_last = top_icmp_tx_source_source_last;
assign top_icmp_ip_port_sink_payload_data = top_icmp_tx_source_source_payload_data;
assign top_icmp_ip_port_sink_payload_last_be = top_icmp_tx_source_source_payload_last_be;
assign top_icmp_ip_port_sink_payload_error = top_icmp_tx_source_source_payload_error;
assign top_icmp_ip_port_sink_param_length = top_icmp_tx_source_source_param_length;
assign top_icmp_ip_port_sink_param_protocol = top_icmp_tx_source_source_param_protocol;
assign top_icmp_ip_port_sink_param_ip_address = top_icmp_tx_source_source_param_ip_address;
assign top_icmp_rx_sink_sink_valid = top_icmp_ip_port_source_valid;
assign top_icmp_ip_port_source_ready = top_icmp_rx_sink_sink_ready;
assign top_icmp_rx_sink_sink_first = top_icmp_ip_port_source_first;
assign top_icmp_rx_sink_sink_last = top_icmp_ip_port_source_last;
assign top_icmp_rx_sink_sink_payload_data = top_icmp_ip_port_source_payload_data;
assign top_icmp_rx_sink_sink_payload_last_be = top_icmp_ip_port_source_payload_last_be;
assign top_icmp_rx_sink_sink_payload_error = top_icmp_ip_port_source_payload_error;
assign top_icmp_rx_sink_sink_param_length = top_icmp_ip_port_source_param_length;
assign top_icmp_rx_sink_sink_param_protocol = top_icmp_ip_port_source_param_protocol;
assign top_icmp_rx_sink_sink_param_ip_address = top_icmp_ip_port_source_param_ip_address;
assign top_icmp_tx_packetizer_sink_valid = top_icmp_tx_sink_sink_valid;
assign top_icmp_tx_sink_sink_ready = top_icmp_tx_packetizer_sink_ready;
assign top_icmp_tx_packetizer_sink_last = top_icmp_tx_sink_sink_last;
assign top_icmp_tx_packetizer_sink_payload_data = top_icmp_tx_sink_sink_payload_data;
assign top_icmp_tx_packetizer_sink_payload_last_be = top_icmp_tx_sink_sink_payload_last_be;
assign top_icmp_tx_packetizer_sink_param_checksum = top_icmp_tx_sink_sink_param_checksum;
assign top_icmp_tx_packetizer_sink_param_code = top_icmp_tx_sink_sink_param_code;
assign top_icmp_tx_packetizer_sink_param_msgtype = top_icmp_tx_sink_sink_param_msgtype;
assign top_icmp_tx_packetizer_sink_param_quench = top_icmp_tx_sink_sink_param_quench;
assign top_icmp_tx_source_source_first = top_icmp_tx_packetizer_source_first;
assign top_icmp_tx_source_source_last = top_icmp_tx_packetizer_source_last;
assign top_icmp_tx_source_source_payload_data = top_icmp_tx_packetizer_source_payload_data;
assign top_icmp_tx_source_source_payload_last_be = top_icmp_tx_packetizer_source_payload_last_be;
assign top_icmp_tx_source_source_payload_error = top_icmp_tx_packetizer_source_payload_error;
always @(*) begin
    top_icmp_tx_source_source_param_length <= 16'd0;
    top_icmp_tx_source_source_param_length <= top_icmp_tx_packetizer_source_param_length;
    top_icmp_tx_source_source_param_length <= (top_icmp_tx_sink_sink_param_length + 4'd8);
end
always @(*) begin
    top_icmp_tx_source_source_param_protocol <= 8'd0;
    top_icmp_tx_source_source_param_protocol <= top_icmp_tx_packetizer_source_param_protocol;
    top_icmp_tx_source_source_param_protocol <= 1'd1;
end
always @(*) begin
    top_icmp_tx_source_source_param_ip_address <= 32'd0;
    top_icmp_tx_source_source_param_ip_address <= top_icmp_tx_packetizer_source_param_ip_address;
    top_icmp_tx_source_source_param_ip_address <= top_icmp_tx_sink_sink_param_ip_address;
end
always @(*) begin
    top_icmp_tx_packetizer_header <= 64'd0;
    top_icmp_tx_packetizer_header[31:16] <= {top_icmp_tx_packetizer_sink_param_checksum[7:0], top_icmp_tx_packetizer_sink_param_checksum[15:8]};
    top_icmp_tx_packetizer_header[15:8] <= {top_icmp_tx_packetizer_sink_param_code[7:0]};
    top_icmp_tx_packetizer_header[7:0] <= {top_icmp_tx_packetizer_sink_param_msgtype[7:0]};
    top_icmp_tx_packetizer_header[63:32] <= {top_icmp_tx_packetizer_sink_param_quench[7:0], top_icmp_tx_packetizer_sink_param_quench[15:8], top_icmp_tx_packetizer_sink_param_quench[23:16], top_icmp_tx_packetizer_sink_param_quench[31:24]};
end
assign top_icmp_tx_packetizer_sink_last_be = top_icmp_tx_packetizer_sink_last;
assign top_icmp_tx_packetizer_new_last_be = {top_icmp_tx_packetizer_sink_last_be};
assign top_icmp_tx_packetizer_in_data_copy = (top_icmp_tx_packetizer_is_ongoing0 | top_icmp_tx_packetizer_is_ongoing1);
always @(*) begin
    top_icmp_tx_packetizer_source_last <= 1'd0;
    if (top_icmp_tx_packetizer_source_last_s) begin
        top_icmp_tx_packetizer_source_last <= top_icmp_tx_packetizer_source_last_b;
    end else begin
        top_icmp_tx_packetizer_source_last <= top_icmp_tx_packetizer_source_last_a;
    end
end
assign top_icmp_tx_packetizer_source_payload_error = top_icmp_tx_packetizer_sink_payload_error;
always @(*) begin
    liteethicmptx_fsm0_next_state <= 2'd0;
    liteethicmptx_fsm1_next_state <= 1'd0;
    top_icmp_tx_packetizer_count_fsm0_next_value0 <= 3'd0;
    top_icmp_tx_packetizer_count_fsm0_next_value_ce0 <= 1'd0;
    top_icmp_tx_packetizer_delayed_last_be_fsm1_next_value0 <= 1'd0;
    top_icmp_tx_packetizer_delayed_last_be_fsm1_next_value_ce0 <= 1'd0;
    top_icmp_tx_packetizer_fsm_from_idle_fsm0_next_value1 <= 1'd0;
    top_icmp_tx_packetizer_fsm_from_idle_fsm0_next_value_ce1 <= 1'd0;
    top_icmp_tx_packetizer_is_ongoing0 <= 1'd0;
    top_icmp_tx_packetizer_is_ongoing1 <= 1'd0;
    top_icmp_tx_packetizer_is_ongoing2 <= 1'd0;
    top_icmp_tx_packetizer_sink_ready <= 1'd0;
    top_icmp_tx_packetizer_source_last_a <= 1'd0;
    top_icmp_tx_packetizer_source_last_b <= 1'd0;
    top_icmp_tx_packetizer_source_last_s <= 1'd0;
    top_icmp_tx_packetizer_source_payload_data <= 8'd0;
    top_icmp_tx_packetizer_source_payload_last_be <= 1'd0;
    top_icmp_tx_packetizer_source_valid <= 1'd0;
    top_icmp_tx_packetizer_sr_load <= 1'd0;
    top_icmp_tx_packetizer_sr_shift <= 1'd0;
    liteethicmptx_fsm0_next_state <= liteethicmptx_fsm0_state;
    case (liteethicmptx_fsm0_state)
        1'd1: begin
            top_icmp_tx_packetizer_source_valid <= 1'd1;
            top_icmp_tx_packetizer_source_last_a <= 1'd0;
            top_icmp_tx_packetizer_source_payload_data <= top_icmp_tx_packetizer_sr[63:8];
            if ((top_icmp_tx_packetizer_source_valid & top_icmp_tx_packetizer_source_ready)) begin
                top_icmp_tx_packetizer_sr_shift <= 1'd1;
                if ((top_icmp_tx_packetizer_count == 3'd7)) begin
                    top_icmp_tx_packetizer_sr_shift <= 1'd0;
                    liteethicmptx_fsm0_next_state <= 2'd2;
                    top_icmp_tx_packetizer_count_fsm0_next_value0 <= (top_icmp_tx_packetizer_count + 1'd1);
                    top_icmp_tx_packetizer_count_fsm0_next_value_ce0 <= 1'd1;
                end else begin
                    top_icmp_tx_packetizer_count_fsm0_next_value0 <= (top_icmp_tx_packetizer_count + 1'd1);
                    top_icmp_tx_packetizer_count_fsm0_next_value_ce0 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_icmp_tx_packetizer_source_valid <= top_icmp_tx_packetizer_sink_valid;
            top_icmp_tx_packetizer_source_last_a <= top_icmp_tx_packetizer_sink_last;
            top_icmp_tx_packetizer_source_payload_data <= top_icmp_tx_packetizer_sink_payload_data;
            if ((top_icmp_tx_packetizer_source_valid & top_icmp_tx_packetizer_source_ready)) begin
                top_icmp_tx_packetizer_sink_ready <= 1'd1;
                if (top_icmp_tx_packetizer_source_last) begin
                    liteethicmptx_fsm0_next_state <= 1'd0;
                end
            end
            top_icmp_tx_packetizer_is_ongoing0 <= 1'd1;
        end
        2'd3: begin
            top_icmp_tx_packetizer_is_ongoing1 <= 1'd1;
        end
        default: begin
            top_icmp_tx_packetizer_sink_ready <= 1'd1;
            top_icmp_tx_packetizer_count_fsm0_next_value0 <= 1'd1;
            top_icmp_tx_packetizer_count_fsm0_next_value_ce0 <= 1'd1;
            if (top_icmp_tx_packetizer_sink_valid) begin
                top_icmp_tx_packetizer_sink_ready <= 1'd0;
                top_icmp_tx_packetizer_source_valid <= 1'd1;
                top_icmp_tx_packetizer_source_last_a <= 1'd0;
                top_icmp_tx_packetizer_source_payload_data <= top_icmp_tx_packetizer_header[7:0];
                if ((top_icmp_tx_packetizer_source_valid & top_icmp_tx_packetizer_source_ready)) begin
                    top_icmp_tx_packetizer_sr_load <= 1'd1;
                    top_icmp_tx_packetizer_fsm_from_idle_fsm0_next_value1 <= 1'd1;
                    top_icmp_tx_packetizer_fsm_from_idle_fsm0_next_value_ce1 <= 1'd1;
                    if (1'd0) begin
                        liteethicmptx_fsm0_next_state <= 2'd2;
                    end else begin
                        liteethicmptx_fsm0_next_state <= 1'd1;
                    end
                end
            end
            top_icmp_tx_packetizer_is_ongoing2 <= 1'd1;
        end
    endcase
    liteethicmptx_fsm1_next_state <= liteethicmptx_fsm1_state;
    case (liteethicmptx_fsm1_state)
        1'd1: begin
            top_icmp_tx_packetizer_source_last_b <= 1'd1;
            top_icmp_tx_packetizer_source_last_s <= 1'd1;
            top_icmp_tx_packetizer_source_payload_last_be <= top_icmp_tx_packetizer_delayed_last_be;
            top_icmp_tx_packetizer_sink_ready <= 1'd0;
            if (top_icmp_tx_packetizer_source_ready) begin
                liteethicmptx_fsm1_next_state <= 1'd0;
            end
        end
        default: begin
            if (((top_icmp_tx_packetizer_in_data_copy & top_icmp_tx_packetizer_sink_last) & (top_icmp_tx_packetizer_sink_last_be > top_icmp_tx_packetizer_new_last_be))) begin
                top_icmp_tx_packetizer_source_last_b <= 1'd0;
                top_icmp_tx_packetizer_source_last_s <= 1'd1;
                top_icmp_tx_packetizer_source_payload_last_be <= 1'd0;
                if ((top_icmp_tx_packetizer_source_ready & top_icmp_tx_packetizer_source_valid)) begin
                    top_icmp_tx_packetizer_delayed_last_be_fsm1_next_value0 <= top_icmp_tx_packetizer_new_last_be;
                    top_icmp_tx_packetizer_delayed_last_be_fsm1_next_value_ce0 <= 1'd1;
                    liteethicmptx_fsm1_next_state <= 1'd1;
                end
            end else begin
                if (top_icmp_tx_packetizer_in_data_copy) begin
                    top_icmp_tx_packetizer_source_last_b <= top_icmp_tx_packetizer_sink_last;
                    top_icmp_tx_packetizer_source_last_s <= 1'd1;
                    top_icmp_tx_packetizer_source_payload_last_be <= top_icmp_tx_packetizer_new_last_be;
                end
            end
            if (top_icmp_tx_packetizer_in_data_copy) begin
                top_icmp_tx_packetizer_sink_ready <= top_icmp_tx_packetizer_source_ready;
            end else begin
                if (top_icmp_tx_packetizer_is_ongoing2) begin
                    top_icmp_tx_packetizer_sink_ready <= (~top_icmp_tx_packetizer_sink_valid);
                end
            end
        end
    endcase
end
always @(*) begin
    liteethicmptx_next_state <= 1'd0;
    top_icmp_tx_packetizer_source_ready <= 1'd0;
    top_icmp_tx_source_source_valid <= 1'd0;
    liteethicmptx_next_state <= liteethicmptx_state;
    case (liteethicmptx_state)
        1'd1: begin
            top_icmp_tx_source_source_valid <= top_icmp_tx_packetizer_source_valid;
            top_icmp_tx_packetizer_source_ready <= top_icmp_tx_source_source_ready;
            if (((top_icmp_tx_source_source_valid & top_icmp_tx_source_source_last) & top_icmp_tx_source_source_ready)) begin
                liteethicmptx_next_state <= 1'd0;
            end
        end
        default: begin
            if (top_icmp_tx_packetizer_source_valid) begin
                liteethicmptx_next_state <= 1'd1;
            end
        end
    endcase
end
assign top_icmp_rx_depacketizer_sink_valid = top_icmp_rx_sink_sink_valid;
assign top_icmp_rx_sink_sink_ready = top_icmp_rx_depacketizer_sink_ready;
assign top_icmp_rx_depacketizer_sink_first = top_icmp_rx_sink_sink_first;
assign top_icmp_rx_depacketizer_sink_last = top_icmp_rx_sink_sink_last;
assign top_icmp_rx_depacketizer_sink_payload_data = top_icmp_rx_sink_sink_payload_data;
assign top_icmp_rx_depacketizer_sink_payload_last_be = top_icmp_rx_sink_sink_payload_last_be;
assign top_icmp_rx_depacketizer_sink_payload_error = top_icmp_rx_sink_sink_payload_error;
assign top_icmp_rx_depacketizer_sink_param_length = top_icmp_rx_sink_sink_param_length;
assign top_icmp_rx_depacketizer_sink_param_protocol = top_icmp_rx_sink_sink_param_protocol;
assign top_icmp_rx_depacketizer_sink_param_ip_address = top_icmp_rx_sink_sink_param_ip_address;
assign top_icmp_rx_source_source_last = top_icmp_rx_depacketizer_source_last;
assign top_icmp_rx_source_source_payload_data = top_icmp_rx_depacketizer_source_payload_data;
assign top_icmp_rx_source_source_payload_last_be = top_icmp_rx_depacketizer_source_payload_last_be;
assign top_icmp_rx_source_source_payload_error = top_icmp_rx_depacketizer_source_payload_error;
assign top_icmp_rx_source_source_param_checksum = top_icmp_rx_depacketizer_source_param_checksum;
assign top_icmp_rx_source_source_param_code = top_icmp_rx_depacketizer_source_param_code;
assign top_icmp_rx_source_source_param_msgtype = top_icmp_rx_depacketizer_source_param_msgtype;
assign top_icmp_rx_source_source_param_quench = top_icmp_rx_depacketizer_source_param_quench;
assign top_icmp_rx_source_source_param_ip_address = top_icmp_rx_sink_sink_param_ip_address;
assign top_icmp_rx_source_source_param_length = (top_icmp_rx_sink_sink_param_length - 4'd8);
assign top_icmp_rx_depacketizer_header = top_icmp_rx_depacketizer_sr;
assign top_icmp_rx_depacketizer_source_param_checksum = {rhs_slice_proxy61[7:0], rhs_slice_proxy60[15:8]};
assign top_icmp_rx_depacketizer_source_param_code = {rhs_slice_proxy62[7:0]};
assign top_icmp_rx_depacketizer_source_param_msgtype = {rhs_slice_proxy63[7:0]};
assign top_icmp_rx_depacketizer_source_param_quench = {rhs_slice_proxy67[7:0], rhs_slice_proxy66[15:8], rhs_slice_proxy65[23:16], rhs_slice_proxy64[31:24]};
assign top_icmp_rx_depacketizer_source_payload_error = top_icmp_rx_depacketizer_sink_payload_error;
assign top_icmp_rx_depacketizer_sink_last_be = top_icmp_rx_depacketizer_sink_last;
assign top_icmp_rx_depacketizer_new_last_be = {top_icmp_rx_depacketizer_sink_last_be};
assign top_icmp_rx_depacketizer_is_in_copy = (top_icmp_rx_depacketizer_is_ongoing0 | top_icmp_rx_depacketizer_is_ongoing1);
always @(*) begin
    top_icmp_rx_depacketizer_source_last <= 1'd0;
    if (top_icmp_rx_depacketizer_source_last_s) begin
        top_icmp_rx_depacketizer_source_last <= top_icmp_rx_depacketizer_source_last_b;
    end else begin
        top_icmp_rx_depacketizer_source_last <= top_icmp_rx_depacketizer_source_last_a;
    end
end
always @(*) begin
    liteethicmprx_fsm0_next_state <= 2'd0;
    liteethicmprx_fsm1_next_state <= 1'd0;
    top_icmp_rx_depacketizer_count_fsm0_next_value2 <= 3'd0;
    top_icmp_rx_depacketizer_count_fsm0_next_value_ce2 <= 1'd0;
    top_icmp_rx_depacketizer_delayed_last_be_fsm1_next_value1 <= 1'd0;
    top_icmp_rx_depacketizer_delayed_last_be_fsm1_next_value_ce1 <= 1'd0;
    top_icmp_rx_depacketizer_fsm_from_idle_fsm0_next_value3 <= 1'd0;
    top_icmp_rx_depacketizer_fsm_from_idle_fsm0_next_value_ce3 <= 1'd0;
    top_icmp_rx_depacketizer_is_ongoing0 <= 1'd0;
    top_icmp_rx_depacketizer_is_ongoing1 <= 1'd0;
    top_icmp_rx_depacketizer_is_ongoing2 <= 1'd0;
    top_icmp_rx_depacketizer_is_ongoing3 <= 1'd0;
    top_icmp_rx_depacketizer_sink_ready <= 1'd0;
    top_icmp_rx_depacketizer_source_last_a <= 1'd0;
    top_icmp_rx_depacketizer_source_last_b <= 1'd0;
    top_icmp_rx_depacketizer_source_last_s <= 1'd0;
    top_icmp_rx_depacketizer_source_payload_data <= 8'd0;
    top_icmp_rx_depacketizer_source_payload_last_be <= 1'd0;
    top_icmp_rx_depacketizer_source_valid <= 1'd0;
    top_icmp_rx_depacketizer_sr_shift <= 1'd0;
    liteethicmprx_fsm0_next_state <= liteethicmprx_fsm0_state;
    case (liteethicmprx_fsm0_state)
        1'd1: begin
            top_icmp_rx_depacketizer_sink_ready <= 1'd1;
            if (top_icmp_rx_depacketizer_sink_valid) begin
                top_icmp_rx_depacketizer_count_fsm0_next_value2 <= (top_icmp_rx_depacketizer_count + 1'd1);
                top_icmp_rx_depacketizer_count_fsm0_next_value_ce2 <= 1'd1;
                top_icmp_rx_depacketizer_sr_shift <= 1'd1;
                if ((top_icmp_rx_depacketizer_count == 3'd7)) begin
                    liteethicmprx_fsm0_next_state <= 2'd2;
                    top_icmp_rx_depacketizer_count_fsm0_next_value2 <= (top_icmp_rx_depacketizer_count + 1'd1);
                    top_icmp_rx_depacketizer_count_fsm0_next_value_ce2 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_icmp_rx_depacketizer_source_valid <= (top_icmp_rx_depacketizer_sink_valid | top_icmp_rx_depacketizer_sink_d_last);
            top_icmp_rx_depacketizer_source_last_a <= (top_icmp_rx_depacketizer_sink_last | top_icmp_rx_depacketizer_sink_d_last);
            top_icmp_rx_depacketizer_sink_ready <= top_icmp_rx_depacketizer_source_ready;
            top_icmp_rx_depacketizer_source_payload_data <= top_icmp_rx_depacketizer_sink_payload_data;
            if ((top_icmp_rx_depacketizer_source_valid & top_icmp_rx_depacketizer_source_ready)) begin
                if (top_icmp_rx_depacketizer_source_last) begin
                    liteethicmprx_fsm0_next_state <= 1'd0;
                end
            end
            top_icmp_rx_depacketizer_is_ongoing0 <= 1'd1;
            top_icmp_rx_depacketizer_is_ongoing2 <= 1'd1;
        end
        2'd3: begin
            top_icmp_rx_depacketizer_is_ongoing1 <= 1'd1;
            top_icmp_rx_depacketizer_is_ongoing3 <= 1'd1;
        end
        default: begin
            top_icmp_rx_depacketizer_sink_ready <= 1'd1;
            top_icmp_rx_depacketizer_count_fsm0_next_value2 <= 1'd1;
            top_icmp_rx_depacketizer_count_fsm0_next_value_ce2 <= 1'd1;
            if (top_icmp_rx_depacketizer_sink_valid) begin
                top_icmp_rx_depacketizer_sr_shift <= 1'd1;
                top_icmp_rx_depacketizer_fsm_from_idle_fsm0_next_value3 <= 1'd1;
                top_icmp_rx_depacketizer_fsm_from_idle_fsm0_next_value_ce3 <= 1'd1;
                if (1'd0) begin
                    liteethicmprx_fsm0_next_state <= 2'd2;
                end else begin
                    liteethicmprx_fsm0_next_state <= 1'd1;
                end
            end
        end
    endcase
    liteethicmprx_fsm1_next_state <= liteethicmprx_fsm1_state;
    case (liteethicmprx_fsm1_state)
        1'd1: begin
            top_icmp_rx_depacketizer_source_last_b <= 1'd1;
            top_icmp_rx_depacketizer_source_last_s <= 1'd1;
            top_icmp_rx_depacketizer_source_payload_last_be <= top_icmp_rx_depacketizer_delayed_last_be;
            top_icmp_rx_depacketizer_sink_ready <= 1'd0;
            if ((top_icmp_rx_depacketizer_source_ready & top_icmp_rx_depacketizer_source_valid)) begin
                liteethicmprx_fsm1_next_state <= 1'd0;
            end
        end
        default: begin
            if (((top_icmp_rx_depacketizer_sink_valid & top_icmp_rx_depacketizer_sink_last) & (top_icmp_rx_depacketizer_sink_last_be > top_icmp_rx_depacketizer_new_last_be))) begin
                top_icmp_rx_depacketizer_source_last_b <= 1'd0;
                top_icmp_rx_depacketizer_source_last_s <= 1'd1;
                top_icmp_rx_depacketizer_source_payload_last_be <= 1'd0;
                if (((top_icmp_rx_depacketizer_source_ready & top_icmp_rx_depacketizer_source_valid) | ((~top_icmp_rx_depacketizer_was_in_copy) & top_icmp_rx_depacketizer_is_in_copy))) begin
                    top_icmp_rx_depacketizer_delayed_last_be_fsm1_next_value1 <= top_icmp_rx_depacketizer_new_last_be;
                    top_icmp_rx_depacketizer_delayed_last_be_fsm1_next_value_ce1 <= 1'd1;
                    liteethicmprx_fsm1_next_state <= 1'd1;
                end
            end else begin
                if (top_icmp_rx_depacketizer_sink_last) begin
                    top_icmp_rx_depacketizer_source_last_b <= 1'd1;
                    top_icmp_rx_depacketizer_source_last_s <= 1'd1;
                    top_icmp_rx_depacketizer_source_payload_last_be <= top_icmp_rx_depacketizer_new_last_be;
                end
            end
            if ((top_icmp_rx_depacketizer_is_ongoing2 | (top_icmp_rx_depacketizer_is_ongoing3 & (~top_icmp_rx_depacketizer_fsm_from_idle)))) begin
                top_icmp_rx_depacketizer_sink_ready <= top_icmp_rx_depacketizer_source_ready;
            end else begin
                top_icmp_rx_depacketizer_sink_ready <= 1'd1;
            end
        end
    endcase
end
always @(*) begin
    liteethicmprx_next_state <= 2'd0;
    top_icmp_rx_depacketizer_source_ready <= 1'd0;
    top_icmp_rx_source_source_valid <= 1'd0;
    liteethicmprx_next_state <= liteethicmprx_state;
    case (liteethicmprx_state)
        1'd1: begin
            top_icmp_rx_source_source_valid <= top_icmp_rx_depacketizer_source_valid;
            top_icmp_rx_depacketizer_source_ready <= top_icmp_rx_source_source_ready;
            if ((top_icmp_rx_source_source_valid & top_icmp_rx_source_source_ready)) begin
                if (top_icmp_rx_source_source_last) begin
                    liteethicmprx_next_state <= 1'd0;
                end
            end
        end
        2'd2: begin
            top_icmp_rx_depacketizer_source_ready <= 1'd1;
            if (((top_icmp_rx_depacketizer_source_valid & top_icmp_rx_depacketizer_source_last) & top_icmp_rx_depacketizer_source_ready)) begin
                liteethicmprx_next_state <= 1'd0;
            end
        end
        default: begin
            if (top_icmp_rx_depacketizer_source_valid) begin
                liteethicmprx_next_state <= 2'd2;
                if ((top_icmp_rx_sink_sink_param_protocol == 1'd1)) begin
                    if ((top_icmp_rx_depacketizer_source_param_msgtype == 4'd8)) begin
                        liteethicmprx_next_state <= 1'd1;
                    end
                end
            end
        end
    endcase
end
always @(*) begin
    top_icmp_echo_sink_ready <= 1'd0;
    top_icmp_echo_sink_sink_first <= 1'd0;
    top_icmp_echo_sink_sink_last <= 1'd0;
    top_icmp_echo_sink_sink_param_checksum <= 16'd0;
    top_icmp_echo_sink_sink_param_code <= 8'd0;
    top_icmp_echo_sink_sink_param_ip_address <= 32'd0;
    top_icmp_echo_sink_sink_param_length <= 16'd0;
    top_icmp_echo_sink_sink_param_msgtype <= 8'd0;
    top_icmp_echo_sink_sink_param_quench <= 32'd0;
    top_icmp_echo_sink_sink_payload_data <= 8'd0;
    top_icmp_echo_sink_sink_payload_error <= 1'd0;
    top_icmp_echo_sink_sink_payload_last_be <= 1'd0;
    top_icmp_echo_sink_sink_valid <= 1'd0;
    if ((top_icmp_echo_sink_param_length <= 8'd128)) begin
        top_icmp_echo_sink_sink_valid <= top_icmp_echo_sink_valid;
        top_icmp_echo_sink_ready <= top_icmp_echo_sink_sink_ready;
        top_icmp_echo_sink_sink_first <= top_icmp_echo_sink_first;
        top_icmp_echo_sink_sink_last <= top_icmp_echo_sink_last;
        top_icmp_echo_sink_sink_payload_data <= top_icmp_echo_sink_payload_data;
        top_icmp_echo_sink_sink_payload_last_be <= top_icmp_echo_sink_payload_last_be;
        top_icmp_echo_sink_sink_payload_error <= top_icmp_echo_sink_payload_error;
        top_icmp_echo_sink_sink_param_checksum <= top_icmp_echo_sink_param_checksum;
        top_icmp_echo_sink_sink_param_code <= top_icmp_echo_sink_param_code;
        top_icmp_echo_sink_sink_param_msgtype <= top_icmp_echo_sink_param_msgtype;
        top_icmp_echo_sink_sink_param_quench <= top_icmp_echo_sink_param_quench;
        top_icmp_echo_sink_sink_param_ip_address <= top_icmp_echo_sink_param_ip_address;
        top_icmp_echo_sink_sink_param_length <= top_icmp_echo_sink_param_length;
    end else begin
        top_icmp_echo_sink_ready <= 1'd1;
    end
end
assign top_icmp_echo_source_valid = top_icmp_echo_source_source_valid;
assign top_icmp_echo_source_source_ready = top_icmp_echo_source_ready;
assign top_icmp_echo_source_first = top_icmp_echo_source_source_first;
assign top_icmp_echo_source_last = top_icmp_echo_source_source_last;
assign top_icmp_echo_source_payload_data = top_icmp_echo_source_source_payload_data;
assign top_icmp_echo_source_payload_last_be = top_icmp_echo_source_source_payload_last_be;
assign top_icmp_echo_source_payload_error = top_icmp_echo_source_source_payload_error;
assign top_icmp_echo_source_param_code = top_icmp_echo_source_source_param_code;
assign top_icmp_echo_source_param_quench = top_icmp_echo_source_source_param_quench;
assign top_icmp_echo_source_param_ip_address = top_icmp_echo_source_source_param_ip_address;
assign top_icmp_echo_source_param_length = top_icmp_echo_source_source_param_length;
always @(*) begin
    top_icmp_echo_source_param_msgtype <= 8'd0;
    top_icmp_echo_source_param_msgtype <= top_icmp_echo_source_source_param_msgtype;
    top_icmp_echo_source_param_msgtype <= 1'd0;
end
assign top_icmp_echo_source_param_checksum = ((top_icmp_echo_source_source_param_checksum + 12'd2048) + (top_icmp_echo_source_source_param_checksum >= 16'd63488));
assign top_icmp_echo_param_fifo_sink_param_checksum = top_icmp_echo_sink_sink_param_checksum;
assign top_icmp_echo_param_fifo_sink_param_code = top_icmp_echo_sink_sink_param_code;
assign top_icmp_echo_param_fifo_sink_param_msgtype = top_icmp_echo_sink_sink_param_msgtype;
assign top_icmp_echo_param_fifo_sink_param_quench = top_icmp_echo_sink_sink_param_quench;
assign top_icmp_echo_param_fifo_sink_param_ip_address = top_icmp_echo_sink_sink_param_ip_address;
assign top_icmp_echo_param_fifo_sink_param_length = top_icmp_echo_sink_sink_param_length;
assign top_icmp_echo_payload_fifo_sink_last = top_icmp_echo_sink_sink_last;
assign top_icmp_echo_payload_fifo_sink_payload_data = top_icmp_echo_sink_sink_payload_data;
assign top_icmp_echo_payload_fifo_sink_payload_last_be = top_icmp_echo_sink_sink_payload_last_be;
assign top_icmp_echo_payload_fifo_sink_payload_error = top_icmp_echo_sink_sink_payload_error;
assign top_icmp_echo_param_fifo_sink_valid = (top_icmp_echo_sink_sink_valid & top_icmp_echo_sink_sink_last);
assign top_icmp_echo_payload_fifo_sink_valid = (top_icmp_echo_sink_sink_valid & top_icmp_echo_param_fifo_sink_ready);
assign top_icmp_echo_sink_sink_ready = (top_icmp_echo_param_fifo_sink_ready & top_icmp_echo_payload_fifo_sink_ready);
assign top_icmp_echo_source_source_valid = top_icmp_echo_param_fifo_source_valid;
assign top_icmp_echo_source_source_param_checksum = top_icmp_echo_param_fifo_source_param_checksum;
assign top_icmp_echo_source_source_param_code = top_icmp_echo_param_fifo_source_param_code;
assign top_icmp_echo_source_source_param_msgtype = top_icmp_echo_param_fifo_source_param_msgtype;
assign top_icmp_echo_source_source_param_quench = top_icmp_echo_param_fifo_source_param_quench;
assign top_icmp_echo_source_source_param_ip_address = top_icmp_echo_param_fifo_source_param_ip_address;
assign top_icmp_echo_source_source_param_length = top_icmp_echo_param_fifo_source_param_length;
always @(*) begin
    top_icmp_echo_source_source_first <= 1'd0;
    top_icmp_echo_source_source_first <= top_icmp_echo_param_fifo_source_first;
    top_icmp_echo_source_source_first <= top_icmp_echo_payload_fifo_source_first;
end
assign top_icmp_echo_source_source_last = top_icmp_echo_payload_fifo_source_last;
assign top_icmp_echo_source_source_payload_data = top_icmp_echo_payload_fifo_source_payload_data;
assign top_icmp_echo_source_source_payload_last_be = top_icmp_echo_payload_fifo_source_payload_last_be;
assign top_icmp_echo_source_source_payload_error = top_icmp_echo_payload_fifo_source_payload_error;
assign top_icmp_echo_param_fifo_source_ready = ((top_icmp_echo_source_source_valid & top_icmp_echo_source_source_last) & top_icmp_echo_source_source_ready);
assign top_icmp_echo_payload_fifo_source_ready = (top_icmp_echo_source_source_valid & top_icmp_echo_source_source_ready);
assign top_icmp_echo_payload_fifo_syncfifo_din = {top_icmp_echo_payload_fifo_fifo_in_last, top_icmp_echo_payload_fifo_fifo_in_first, top_icmp_echo_payload_fifo_fifo_in_payload_error, top_icmp_echo_payload_fifo_fifo_in_payload_last_be, top_icmp_echo_payload_fifo_fifo_in_payload_data};
assign {top_icmp_echo_payload_fifo_fifo_out_last, top_icmp_echo_payload_fifo_fifo_out_first, top_icmp_echo_payload_fifo_fifo_out_payload_error, top_icmp_echo_payload_fifo_fifo_out_payload_last_be, top_icmp_echo_payload_fifo_fifo_out_payload_data} = top_icmp_echo_payload_fifo_syncfifo_dout;
assign top_icmp_echo_payload_fifo_sink_ready = top_icmp_echo_payload_fifo_syncfifo_writable;
assign top_icmp_echo_payload_fifo_syncfifo_we = top_icmp_echo_payload_fifo_sink_valid;
assign top_icmp_echo_payload_fifo_fifo_in_first = top_icmp_echo_payload_fifo_sink_first;
assign top_icmp_echo_payload_fifo_fifo_in_last = top_icmp_echo_payload_fifo_sink_last;
assign top_icmp_echo_payload_fifo_fifo_in_payload_data = top_icmp_echo_payload_fifo_sink_payload_data;
assign top_icmp_echo_payload_fifo_fifo_in_payload_last_be = top_icmp_echo_payload_fifo_sink_payload_last_be;
assign top_icmp_echo_payload_fifo_fifo_in_payload_error = top_icmp_echo_payload_fifo_sink_payload_error;
assign top_icmp_echo_payload_fifo_source_valid = top_icmp_echo_payload_fifo_readable;
assign top_icmp_echo_payload_fifo_source_first = top_icmp_echo_payload_fifo_fifo_out_first;
assign top_icmp_echo_payload_fifo_source_last = top_icmp_echo_payload_fifo_fifo_out_last;
assign top_icmp_echo_payload_fifo_source_payload_data = top_icmp_echo_payload_fifo_fifo_out_payload_data;
assign top_icmp_echo_payload_fifo_source_payload_last_be = top_icmp_echo_payload_fifo_fifo_out_payload_last_be;
assign top_icmp_echo_payload_fifo_source_payload_error = top_icmp_echo_payload_fifo_fifo_out_payload_error;
assign top_icmp_echo_payload_fifo_re = top_icmp_echo_payload_fifo_source_ready;
assign top_icmp_echo_payload_fifo_syncfifo_re = (top_icmp_echo_payload_fifo_syncfifo_readable & ((~top_icmp_echo_payload_fifo_readable) | top_icmp_echo_payload_fifo_re));
assign top_icmp_echo_payload_fifo_level1 = (top_icmp_echo_payload_fifo_level0 + top_icmp_echo_payload_fifo_readable);
always @(*) begin
    top_icmp_echo_payload_fifo_wrport_adr <= 7'd0;
    if (top_icmp_echo_payload_fifo_replace) begin
        top_icmp_echo_payload_fifo_wrport_adr <= (top_icmp_echo_payload_fifo_produce - 1'd1);
    end else begin
        top_icmp_echo_payload_fifo_wrport_adr <= top_icmp_echo_payload_fifo_produce;
    end
end
assign top_icmp_echo_payload_fifo_wrport_dat_w = top_icmp_echo_payload_fifo_syncfifo_din;
assign top_icmp_echo_payload_fifo_wrport_we = (top_icmp_echo_payload_fifo_syncfifo_we & (top_icmp_echo_payload_fifo_syncfifo_writable | top_icmp_echo_payload_fifo_replace));
assign top_icmp_echo_payload_fifo_do_read = (top_icmp_echo_payload_fifo_syncfifo_readable & top_icmp_echo_payload_fifo_syncfifo_re);
assign top_icmp_echo_payload_fifo_rdport_adr = top_icmp_echo_payload_fifo_consume;
assign top_icmp_echo_payload_fifo_syncfifo_dout = top_icmp_echo_payload_fifo_rdport_dat_r;
assign top_icmp_echo_payload_fifo_rdport_re = top_icmp_echo_payload_fifo_do_read;
assign top_icmp_echo_payload_fifo_syncfifo_writable = (top_icmp_echo_payload_fifo_level0 != 8'd128);
assign top_icmp_echo_payload_fifo_syncfifo_readable = (top_icmp_echo_payload_fifo_level0 != 1'd0);
assign top_icmp_echo_param_fifo_syncfifo_din = {top_icmp_echo_param_fifo_fifo_in_last, top_icmp_echo_param_fifo_fifo_in_first, top_icmp_echo_param_fifo_fifo_in_param_length, top_icmp_echo_param_fifo_fifo_in_param_ip_address, top_icmp_echo_param_fifo_fifo_in_param_quench, top_icmp_echo_param_fifo_fifo_in_param_msgtype, top_icmp_echo_param_fifo_fifo_in_param_code, top_icmp_echo_param_fifo_fifo_in_param_checksum};
assign {top_icmp_echo_param_fifo_fifo_out_last, top_icmp_echo_param_fifo_fifo_out_first, top_icmp_echo_param_fifo_fifo_out_param_length, top_icmp_echo_param_fifo_fifo_out_param_ip_address, top_icmp_echo_param_fifo_fifo_out_param_quench, top_icmp_echo_param_fifo_fifo_out_param_msgtype, top_icmp_echo_param_fifo_fifo_out_param_code, top_icmp_echo_param_fifo_fifo_out_param_checksum} = top_icmp_echo_param_fifo_syncfifo_dout;
assign top_icmp_echo_param_fifo_sink_ready = top_icmp_echo_param_fifo_syncfifo_writable;
assign top_icmp_echo_param_fifo_syncfifo_we = top_icmp_echo_param_fifo_sink_valid;
assign top_icmp_echo_param_fifo_fifo_in_first = top_icmp_echo_param_fifo_sink_first;
assign top_icmp_echo_param_fifo_fifo_in_last = top_icmp_echo_param_fifo_sink_last;
assign top_icmp_echo_param_fifo_fifo_in_param_checksum = top_icmp_echo_param_fifo_sink_param_checksum;
assign top_icmp_echo_param_fifo_fifo_in_param_code = top_icmp_echo_param_fifo_sink_param_code;
assign top_icmp_echo_param_fifo_fifo_in_param_msgtype = top_icmp_echo_param_fifo_sink_param_msgtype;
assign top_icmp_echo_param_fifo_fifo_in_param_quench = top_icmp_echo_param_fifo_sink_param_quench;
assign top_icmp_echo_param_fifo_fifo_in_param_ip_address = top_icmp_echo_param_fifo_sink_param_ip_address;
assign top_icmp_echo_param_fifo_fifo_in_param_length = top_icmp_echo_param_fifo_sink_param_length;
assign top_icmp_echo_param_fifo_source_valid = top_icmp_echo_param_fifo_readable;
assign top_icmp_echo_param_fifo_source_first = top_icmp_echo_param_fifo_fifo_out_first;
assign top_icmp_echo_param_fifo_source_last = top_icmp_echo_param_fifo_fifo_out_last;
assign top_icmp_echo_param_fifo_source_param_checksum = top_icmp_echo_param_fifo_fifo_out_param_checksum;
assign top_icmp_echo_param_fifo_source_param_code = top_icmp_echo_param_fifo_fifo_out_param_code;
assign top_icmp_echo_param_fifo_source_param_msgtype = top_icmp_echo_param_fifo_fifo_out_param_msgtype;
assign top_icmp_echo_param_fifo_source_param_quench = top_icmp_echo_param_fifo_fifo_out_param_quench;
assign top_icmp_echo_param_fifo_source_param_ip_address = top_icmp_echo_param_fifo_fifo_out_param_ip_address;
assign top_icmp_echo_param_fifo_source_param_length = top_icmp_echo_param_fifo_fifo_out_param_length;
assign top_icmp_echo_param_fifo_re = top_icmp_echo_param_fifo_source_ready;
assign top_icmp_echo_param_fifo_syncfifo_re = (top_icmp_echo_param_fifo_syncfifo_readable & ((~top_icmp_echo_param_fifo_readable) | top_icmp_echo_param_fifo_re));
assign top_icmp_echo_param_fifo_level1 = (top_icmp_echo_param_fifo_level0 + top_icmp_echo_param_fifo_readable);
always @(*) begin
    top_icmp_echo_param_fifo_wrport_adr <= 1'd0;
    if (top_icmp_echo_param_fifo_replace) begin
        top_icmp_echo_param_fifo_wrport_adr <= (top_icmp_echo_param_fifo_produce - 1'd1);
    end else begin
        top_icmp_echo_param_fifo_wrport_adr <= top_icmp_echo_param_fifo_produce;
    end
end
assign top_icmp_echo_param_fifo_wrport_dat_w = top_icmp_echo_param_fifo_syncfifo_din;
assign top_icmp_echo_param_fifo_wrport_we = (top_icmp_echo_param_fifo_syncfifo_we & (top_icmp_echo_param_fifo_syncfifo_writable | top_icmp_echo_param_fifo_replace));
assign top_icmp_echo_param_fifo_do_read = (top_icmp_echo_param_fifo_syncfifo_readable & top_icmp_echo_param_fifo_syncfifo_re);
assign top_icmp_echo_param_fifo_rdport_adr = top_icmp_echo_param_fifo_consume;
assign top_icmp_echo_param_fifo_syncfifo_dout = top_icmp_echo_param_fifo_rdport_dat_r;
assign top_icmp_echo_param_fifo_rdport_re = top_icmp_echo_param_fifo_do_read;
assign top_icmp_echo_param_fifo_syncfifo_writable = (top_icmp_echo_param_fifo_level0 != 2'd2);
assign top_icmp_echo_param_fifo_syncfifo_readable = (top_icmp_echo_param_fifo_level0 != 1'd0);
assign top_ip_port_sink_valid = top_tx_source_source_valid;
assign top_tx_source_source_ready = top_ip_port_sink_ready;
assign top_ip_port_sink_first = top_tx_source_source_first;
assign top_ip_port_sink_last = top_tx_source_source_last;
assign top_ip_port_sink_payload_data = top_tx_source_source_payload_data;
assign top_ip_port_sink_payload_last_be = top_tx_source_source_payload_last_be;
assign top_ip_port_sink_payload_error = top_tx_source_source_payload_error;
assign top_ip_port_sink_param_length = top_tx_source_source_param_length;
assign top_ip_port_sink_param_protocol = top_tx_source_source_param_protocol;
assign top_ip_port_sink_param_ip_address = top_tx_source_source_param_ip_address;
assign top_rx_sink_sink_valid = top_ip_port_source_valid;
assign top_ip_port_source_ready = top_rx_sink_sink_ready;
assign top_rx_sink_sink_first = top_ip_port_source_first;
assign top_rx_sink_sink_last = top_ip_port_source_last;
assign top_rx_sink_sink_payload_data = top_ip_port_source_payload_data;
assign top_rx_sink_sink_payload_last_be = top_ip_port_source_payload_last_be;
assign top_rx_sink_sink_payload_error = top_ip_port_source_payload_error;
assign top_rx_sink_sink_param_length = top_ip_port_source_param_length;
assign top_rx_sink_sink_param_protocol = top_ip_port_source_param_protocol;
assign top_rx_sink_sink_param_ip_address = top_ip_port_source_param_ip_address;
assign top_tx_sink_sink_valid = top_crossbar_source_valid;
assign top_crossbar_source_ready = top_tx_sink_sink_ready;
assign top_tx_sink_sink_first = top_crossbar_source_first;
assign top_tx_sink_sink_last = top_crossbar_source_last;
assign top_tx_sink_sink_payload_data = top_crossbar_source_payload_data;
assign top_tx_sink_sink_payload_last_be = top_crossbar_source_payload_last_be;
assign top_tx_sink_sink_payload_error = top_crossbar_source_payload_error;
assign top_tx_sink_sink_param_src_port = top_crossbar_source_param_src_port;
assign top_tx_sink_sink_param_dst_port = top_crossbar_source_param_dst_port;
assign top_tx_sink_sink_param_ip_address = top_crossbar_source_param_ip_address;
assign top_tx_sink_sink_param_length = top_crossbar_source_param_length;
assign top_crossbar_sink_valid = top_rx_source_source_valid;
assign top_rx_source_source_ready = top_crossbar_sink_ready;
assign top_crossbar_sink_first = top_rx_source_source_first;
assign top_crossbar_sink_last = top_rx_source_source_last;
assign top_crossbar_sink_payload_data = top_rx_source_source_payload_data;
assign top_crossbar_sink_payload_last_be = top_rx_source_source_payload_last_be;
assign top_crossbar_sink_payload_error = top_rx_source_source_payload_error;
assign top_crossbar_sink_param_src_port = top_rx_source_source_param_src_port;
assign top_crossbar_sink_param_dst_port = top_rx_source_source_param_dst_port;
assign top_crossbar_sink_param_ip_address = top_rx_source_source_param_ip_address;
assign top_crossbar_sink_param_length = top_rx_source_source_param_length;
assign top_tx_packetizer_sink_valid = top_tx_sink_sink_valid;
assign top_tx_sink_sink_ready = top_tx_packetizer_sink_ready;
assign top_tx_packetizer_sink_last = top_tx_sink_sink_last;
assign top_tx_packetizer_sink_payload_data = top_tx_sink_sink_payload_data;
assign top_tx_packetizer_sink_payload_last_be = top_tx_sink_sink_payload_last_be;
assign top_tx_packetizer_sink_param_src_port = top_tx_sink_sink_param_src_port;
assign top_tx_packetizer_sink_param_dst_port = top_tx_sink_sink_param_dst_port;
assign top_tx_packetizer_sink_param_length = (top_tx_sink_sink_param_length + 4'd8);
assign top_tx_packetizer_sink_param_checksum = 1'd0;
always @(*) begin
    top_tx_packetizer_header <= 64'd0;
    top_tx_packetizer_header[63:48] <= {top_tx_packetizer_sink_param_checksum[7:0], top_tx_packetizer_sink_param_checksum[15:8]};
    top_tx_packetizer_header[31:16] <= {top_tx_packetizer_sink_param_dst_port[7:0], top_tx_packetizer_sink_param_dst_port[15:8]};
    top_tx_packetizer_header[47:32] <= {top_tx_packetizer_sink_param_length[7:0], top_tx_packetizer_sink_param_length[15:8]};
    top_tx_packetizer_header[15:0] <= {top_tx_packetizer_sink_param_src_port[7:0], top_tx_packetizer_sink_param_src_port[15:8]};
end
assign top_tx_packetizer_sink_last_be = top_tx_packetizer_sink_last;
assign top_tx_packetizer_new_last_be = {top_tx_packetizer_sink_last_be};
assign top_tx_packetizer_in_data_copy = (top_tx_packetizer_is_ongoing0 | top_tx_packetizer_is_ongoing1);
always @(*) begin
    top_tx_packetizer_source_last <= 1'd0;
    if (top_tx_packetizer_source_last_s) begin
        top_tx_packetizer_source_last <= top_tx_packetizer_source_last_b;
    end else begin
        top_tx_packetizer_source_last <= top_tx_packetizer_source_last_a;
    end
end
assign top_tx_packetizer_source_payload_error = top_tx_packetizer_sink_payload_error;
always @(*) begin
    liteethudp_liteethudptx_fsm0_next_state <= 2'd0;
    liteethudp_liteethudptx_fsm1_next_state <= 1'd0;
    top_tx_packetizer_count_liteethudp_fsm0_next_value0 <= 3'd0;
    top_tx_packetizer_count_liteethudp_fsm0_next_value_ce0 <= 1'd0;
    top_tx_packetizer_delayed_last_be_liteethudp_fsm1_next_value0 <= 1'd0;
    top_tx_packetizer_delayed_last_be_liteethudp_fsm1_next_value_ce0 <= 1'd0;
    top_tx_packetizer_fsm_from_idle_liteethudp_fsm0_next_value1 <= 1'd0;
    top_tx_packetizer_fsm_from_idle_liteethudp_fsm0_next_value_ce1 <= 1'd0;
    top_tx_packetizer_is_ongoing0 <= 1'd0;
    top_tx_packetizer_is_ongoing1 <= 1'd0;
    top_tx_packetizer_is_ongoing2 <= 1'd0;
    top_tx_packetizer_sink_ready <= 1'd0;
    top_tx_packetizer_source_last_a <= 1'd0;
    top_tx_packetizer_source_last_b <= 1'd0;
    top_tx_packetizer_source_last_s <= 1'd0;
    top_tx_packetizer_source_payload_data <= 8'd0;
    top_tx_packetizer_source_payload_last_be <= 1'd0;
    top_tx_packetizer_source_valid <= 1'd0;
    top_tx_packetizer_sr_load <= 1'd0;
    top_tx_packetizer_sr_shift <= 1'd0;
    liteethudp_liteethudptx_fsm0_next_state <= liteethudp_liteethudptx_fsm0_state;
    case (liteethudp_liteethudptx_fsm0_state)
        1'd1: begin
            top_tx_packetizer_source_valid <= 1'd1;
            top_tx_packetizer_source_last_a <= 1'd0;
            top_tx_packetizer_source_payload_data <= top_tx_packetizer_sr[63:8];
            if ((top_tx_packetizer_source_valid & top_tx_packetizer_source_ready)) begin
                top_tx_packetizer_sr_shift <= 1'd1;
                if ((top_tx_packetizer_count == 3'd7)) begin
                    top_tx_packetizer_sr_shift <= 1'd0;
                    liteethudp_liteethudptx_fsm0_next_state <= 2'd2;
                    top_tx_packetizer_count_liteethudp_fsm0_next_value0 <= (top_tx_packetizer_count + 1'd1);
                    top_tx_packetizer_count_liteethudp_fsm0_next_value_ce0 <= 1'd1;
                end else begin
                    top_tx_packetizer_count_liteethudp_fsm0_next_value0 <= (top_tx_packetizer_count + 1'd1);
                    top_tx_packetizer_count_liteethudp_fsm0_next_value_ce0 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_tx_packetizer_source_valid <= top_tx_packetizer_sink_valid;
            top_tx_packetizer_source_last_a <= top_tx_packetizer_sink_last;
            top_tx_packetizer_source_payload_data <= top_tx_packetizer_sink_payload_data;
            if ((top_tx_packetizer_source_valid & top_tx_packetizer_source_ready)) begin
                top_tx_packetizer_sink_ready <= 1'd1;
                if (top_tx_packetizer_source_last) begin
                    liteethudp_liteethudptx_fsm0_next_state <= 1'd0;
                end
            end
            top_tx_packetizer_is_ongoing0 <= 1'd1;
        end
        2'd3: begin
            top_tx_packetizer_is_ongoing1 <= 1'd1;
        end
        default: begin
            top_tx_packetizer_sink_ready <= 1'd1;
            top_tx_packetizer_count_liteethudp_fsm0_next_value0 <= 1'd1;
            top_tx_packetizer_count_liteethudp_fsm0_next_value_ce0 <= 1'd1;
            if (top_tx_packetizer_sink_valid) begin
                top_tx_packetizer_sink_ready <= 1'd0;
                top_tx_packetizer_source_valid <= 1'd1;
                top_tx_packetizer_source_last_a <= 1'd0;
                top_tx_packetizer_source_payload_data <= top_tx_packetizer_header[7:0];
                if ((top_tx_packetizer_source_valid & top_tx_packetizer_source_ready)) begin
                    top_tx_packetizer_sr_load <= 1'd1;
                    top_tx_packetizer_fsm_from_idle_liteethudp_fsm0_next_value1 <= 1'd1;
                    top_tx_packetizer_fsm_from_idle_liteethudp_fsm0_next_value_ce1 <= 1'd1;
                    if (1'd0) begin
                        liteethudp_liteethudptx_fsm0_next_state <= 2'd2;
                    end else begin
                        liteethudp_liteethudptx_fsm0_next_state <= 1'd1;
                    end
                end
            end
            top_tx_packetizer_is_ongoing2 <= 1'd1;
        end
    endcase
    liteethudp_liteethudptx_fsm1_next_state <= liteethudp_liteethudptx_fsm1_state;
    case (liteethudp_liteethudptx_fsm1_state)
        1'd1: begin
            top_tx_packetizer_source_last_b <= 1'd1;
            top_tx_packetizer_source_last_s <= 1'd1;
            top_tx_packetizer_source_payload_last_be <= top_tx_packetizer_delayed_last_be;
            top_tx_packetizer_sink_ready <= 1'd0;
            if (top_tx_packetizer_source_ready) begin
                liteethudp_liteethudptx_fsm1_next_state <= 1'd0;
            end
        end
        default: begin
            if (((top_tx_packetizer_in_data_copy & top_tx_packetizer_sink_last) & (top_tx_packetizer_sink_last_be > top_tx_packetizer_new_last_be))) begin
                top_tx_packetizer_source_last_b <= 1'd0;
                top_tx_packetizer_source_last_s <= 1'd1;
                top_tx_packetizer_source_payload_last_be <= 1'd0;
                if ((top_tx_packetizer_source_ready & top_tx_packetizer_source_valid)) begin
                    top_tx_packetizer_delayed_last_be_liteethudp_fsm1_next_value0 <= top_tx_packetizer_new_last_be;
                    top_tx_packetizer_delayed_last_be_liteethudp_fsm1_next_value_ce0 <= 1'd1;
                    liteethudp_liteethudptx_fsm1_next_state <= 1'd1;
                end
            end else begin
                if (top_tx_packetizer_in_data_copy) begin
                    top_tx_packetizer_source_last_b <= top_tx_packetizer_sink_last;
                    top_tx_packetizer_source_last_s <= 1'd1;
                    top_tx_packetizer_source_payload_last_be <= top_tx_packetizer_new_last_be;
                end
            end
            if (top_tx_packetizer_in_data_copy) begin
                top_tx_packetizer_sink_ready <= top_tx_packetizer_source_ready;
            end else begin
                if (top_tx_packetizer_is_ongoing2) begin
                    top_tx_packetizer_sink_ready <= (~top_tx_packetizer_sink_valid);
                end
            end
        end
    endcase
end
always @(*) begin
    liteethudp_liteethudptx_next_state <= 1'd0;
    top_tx_packetizer_source_ready <= 1'd0;
    top_tx_source_source_first <= 1'd0;
    top_tx_source_source_last <= 1'd0;
    top_tx_source_source_param_ip_address <= 32'd0;
    top_tx_source_source_param_length <= 16'd0;
    top_tx_source_source_param_protocol <= 8'd0;
    top_tx_source_source_payload_data <= 8'd0;
    top_tx_source_source_payload_error <= 1'd0;
    top_tx_source_source_payload_last_be <= 1'd0;
    top_tx_source_source_valid <= 1'd0;
    liteethudp_liteethudptx_next_state <= liteethudp_liteethudptx_state;
    case (liteethudp_liteethudptx_state)
        1'd1: begin
            top_tx_source_source_valid <= top_tx_packetizer_source_valid;
            top_tx_packetizer_source_ready <= top_tx_source_source_ready;
            top_tx_source_source_first <= top_tx_packetizer_source_first;
            top_tx_source_source_last <= top_tx_packetizer_source_last;
            top_tx_source_source_payload_data <= top_tx_packetizer_source_payload_data;
            top_tx_source_source_payload_last_be <= top_tx_packetizer_source_payload_last_be;
            top_tx_source_source_payload_error <= top_tx_packetizer_source_payload_error;
            top_tx_source_source_param_length <= top_tx_packetizer_source_param_length;
            top_tx_source_source_param_protocol <= top_tx_packetizer_source_param_protocol;
            top_tx_source_source_param_ip_address <= top_tx_packetizer_source_param_ip_address;
            top_tx_source_source_param_length <= top_tx_packetizer_sink_param_length;
            top_tx_source_source_param_protocol <= 5'd17;
            top_tx_source_source_param_ip_address <= top_tx_sink_sink_param_ip_address;
            if ((top_tx_source_source_valid & top_tx_source_source_ready)) begin
                if (top_tx_source_source_last) begin
                    liteethudp_liteethudptx_next_state <= 1'd0;
                end
            end
        end
        default: begin
            if (top_tx_packetizer_source_valid) begin
                liteethudp_liteethudptx_next_state <= 1'd1;
            end
        end
    endcase
end
assign top_rx_depacketizer_sink_valid = top_rx_sink_sink_valid;
assign top_rx_sink_sink_ready = top_rx_depacketizer_sink_ready;
assign top_rx_depacketizer_sink_first = top_rx_sink_sink_first;
assign top_rx_depacketizer_sink_last = top_rx_sink_sink_last;
assign top_rx_depacketizer_sink_payload_data = top_rx_sink_sink_payload_data;
assign top_rx_depacketizer_sink_payload_last_be = top_rx_sink_sink_payload_last_be;
assign top_rx_depacketizer_sink_payload_error = top_rx_sink_sink_payload_error;
assign top_rx_depacketizer_sink_param_length = top_rx_sink_sink_param_length;
assign top_rx_depacketizer_sink_param_protocol = top_rx_sink_sink_param_protocol;
assign top_rx_depacketizer_sink_param_ip_address = top_rx_sink_sink_param_ip_address;
assign top_rx_source_source_payload_data = top_rx_depacketizer_source_payload_data;
assign top_rx_source_source_payload_error = top_rx_depacketizer_source_payload_error;
assign top_rx_source_source_param_dst_port = top_rx_depacketizer_source_param_dst_port;
assign top_rx_source_source_param_src_port = top_rx_depacketizer_source_param_src_port;
assign top_rx_source_source_param_ip_address = top_rx_sink_sink_param_ip_address;
assign top_rx_source_source_param_length = (top_rx_depacketizer_source_param_length - 4'd8);
assign top_rx_depacketizer_header = top_rx_depacketizer_sr;
assign top_rx_depacketizer_source_param_checksum = {rhs_slice_proxy69[7:0], rhs_slice_proxy68[15:8]};
assign top_rx_depacketizer_source_param_dst_port = {rhs_slice_proxy71[7:0], rhs_slice_proxy70[15:8]};
assign top_rx_depacketizer_source_param_length = {rhs_slice_proxy73[7:0], rhs_slice_proxy72[15:8]};
assign top_rx_depacketizer_source_param_src_port = {rhs_slice_proxy75[7:0], rhs_slice_proxy74[15:8]};
assign top_rx_depacketizer_source_payload_error = top_rx_depacketizer_sink_payload_error;
assign top_rx_depacketizer_sink_last_be = top_rx_depacketizer_sink_last;
assign top_rx_depacketizer_new_last_be = {top_rx_depacketizer_sink_last_be};
assign top_rx_depacketizer_is_in_copy = (top_rx_depacketizer_is_ongoing0 | top_rx_depacketizer_is_ongoing1);
always @(*) begin
    top_rx_depacketizer_source_last <= 1'd0;
    if (top_rx_depacketizer_source_last_s) begin
        top_rx_depacketizer_source_last <= top_rx_depacketizer_source_last_b;
    end else begin
        top_rx_depacketizer_source_last <= top_rx_depacketizer_source_last_a;
    end
end
always @(*) begin
    liteethudp_liteethudprx_fsm0_next_state <= 2'd0;
    liteethudp_liteethudprx_fsm1_next_state <= 1'd0;
    top_rx_depacketizer_count_liteethudp_fsm0_next_value2 <= 3'd0;
    top_rx_depacketizer_count_liteethudp_fsm0_next_value_ce2 <= 1'd0;
    top_rx_depacketizer_delayed_last_be_liteethudp_fsm1_next_value1 <= 1'd0;
    top_rx_depacketizer_delayed_last_be_liteethudp_fsm1_next_value_ce1 <= 1'd0;
    top_rx_depacketizer_fsm_from_idle_liteethudp_fsm0_next_value3 <= 1'd0;
    top_rx_depacketizer_fsm_from_idle_liteethudp_fsm0_next_value_ce3 <= 1'd0;
    top_rx_depacketizer_is_ongoing0 <= 1'd0;
    top_rx_depacketizer_is_ongoing1 <= 1'd0;
    top_rx_depacketizer_is_ongoing2 <= 1'd0;
    top_rx_depacketizer_is_ongoing3 <= 1'd0;
    top_rx_depacketizer_sink_ready <= 1'd0;
    top_rx_depacketizer_source_last_a <= 1'd0;
    top_rx_depacketizer_source_last_b <= 1'd0;
    top_rx_depacketizer_source_last_s <= 1'd0;
    top_rx_depacketizer_source_payload_data <= 8'd0;
    top_rx_depacketizer_source_payload_last_be <= 1'd0;
    top_rx_depacketizer_source_valid <= 1'd0;
    top_rx_depacketizer_sr_shift <= 1'd0;
    liteethudp_liteethudprx_fsm0_next_state <= liteethudp_liteethudprx_fsm0_state;
    case (liteethudp_liteethudprx_fsm0_state)
        1'd1: begin
            top_rx_depacketizer_sink_ready <= 1'd1;
            if (top_rx_depacketizer_sink_valid) begin
                top_rx_depacketizer_count_liteethudp_fsm0_next_value2 <= (top_rx_depacketizer_count + 1'd1);
                top_rx_depacketizer_count_liteethudp_fsm0_next_value_ce2 <= 1'd1;
                top_rx_depacketizer_sr_shift <= 1'd1;
                if ((top_rx_depacketizer_count == 3'd7)) begin
                    liteethudp_liteethudprx_fsm0_next_state <= 2'd2;
                    top_rx_depacketizer_count_liteethudp_fsm0_next_value2 <= (top_rx_depacketizer_count + 1'd1);
                    top_rx_depacketizer_count_liteethudp_fsm0_next_value_ce2 <= 1'd1;
                end
            end
        end
        2'd2: begin
            top_rx_depacketizer_source_valid <= (top_rx_depacketizer_sink_valid | top_rx_depacketizer_sink_d_last);
            top_rx_depacketizer_source_last_a <= (top_rx_depacketizer_sink_last | top_rx_depacketizer_sink_d_last);
            top_rx_depacketizer_sink_ready <= top_rx_depacketizer_source_ready;
            top_rx_depacketizer_source_payload_data <= top_rx_depacketizer_sink_payload_data;
            if ((top_rx_depacketizer_source_valid & top_rx_depacketizer_source_ready)) begin
                if (top_rx_depacketizer_source_last) begin
                    liteethudp_liteethudprx_fsm0_next_state <= 1'd0;
                end
            end
            top_rx_depacketizer_is_ongoing0 <= 1'd1;
            top_rx_depacketizer_is_ongoing2 <= 1'd1;
        end
        2'd3: begin
            top_rx_depacketizer_is_ongoing1 <= 1'd1;
            top_rx_depacketizer_is_ongoing3 <= 1'd1;
        end
        default: begin
            top_rx_depacketizer_sink_ready <= 1'd1;
            top_rx_depacketizer_count_liteethudp_fsm0_next_value2 <= 1'd1;
            top_rx_depacketizer_count_liteethudp_fsm0_next_value_ce2 <= 1'd1;
            if (top_rx_depacketizer_sink_valid) begin
                top_rx_depacketizer_sr_shift <= 1'd1;
                top_rx_depacketizer_fsm_from_idle_liteethudp_fsm0_next_value3 <= 1'd1;
                top_rx_depacketizer_fsm_from_idle_liteethudp_fsm0_next_value_ce3 <= 1'd1;
                if (1'd0) begin
                    liteethudp_liteethudprx_fsm0_next_state <= 2'd2;
                end else begin
                    liteethudp_liteethudprx_fsm0_next_state <= 1'd1;
                end
            end
        end
    endcase
    liteethudp_liteethudprx_fsm1_next_state <= liteethudp_liteethudprx_fsm1_state;
    case (liteethudp_liteethudprx_fsm1_state)
        1'd1: begin
            top_rx_depacketizer_source_last_b <= 1'd1;
            top_rx_depacketizer_source_last_s <= 1'd1;
            top_rx_depacketizer_source_payload_last_be <= top_rx_depacketizer_delayed_last_be;
            top_rx_depacketizer_sink_ready <= 1'd0;
            if ((top_rx_depacketizer_source_ready & top_rx_depacketizer_source_valid)) begin
                liteethudp_liteethudprx_fsm1_next_state <= 1'd0;
            end
        end
        default: begin
            if (((top_rx_depacketizer_sink_valid & top_rx_depacketizer_sink_last) & (top_rx_depacketizer_sink_last_be > top_rx_depacketizer_new_last_be))) begin
                top_rx_depacketizer_source_last_b <= 1'd0;
                top_rx_depacketizer_source_last_s <= 1'd1;
                top_rx_depacketizer_source_payload_last_be <= 1'd0;
                if (((top_rx_depacketizer_source_ready & top_rx_depacketizer_source_valid) | ((~top_rx_depacketizer_was_in_copy) & top_rx_depacketizer_is_in_copy))) begin
                    top_rx_depacketizer_delayed_last_be_liteethudp_fsm1_next_value1 <= top_rx_depacketizer_new_last_be;
                    top_rx_depacketizer_delayed_last_be_liteethudp_fsm1_next_value_ce1 <= 1'd1;
                    liteethudp_liteethudprx_fsm1_next_state <= 1'd1;
                end
            end else begin
                if (top_rx_depacketizer_sink_last) begin
                    top_rx_depacketizer_source_last_b <= 1'd1;
                    top_rx_depacketizer_source_last_s <= 1'd1;
                    top_rx_depacketizer_source_payload_last_be <= top_rx_depacketizer_new_last_be;
                end
            end
            if ((top_rx_depacketizer_is_ongoing2 | (top_rx_depacketizer_is_ongoing3 & (~top_rx_depacketizer_fsm_from_idle)))) begin
                top_rx_depacketizer_sink_ready <= top_rx_depacketizer_source_ready;
            end else begin
                top_rx_depacketizer_sink_ready <= 1'd1;
            end
        end
    endcase
end
always @(*) begin
    liteethudp_liteethudprx_next_state <= 2'd0;
    top_rx_count_liteethudp_next_value <= 16'd0;
    top_rx_count_liteethudp_next_value_ce <= 1'd0;
    top_rx_depacketizer_source_ready <= 1'd0;
    top_rx_source_source_last <= 1'd0;
    top_rx_source_source_payload_last_be <= 1'd0;
    top_rx_source_source_valid <= 1'd0;
    liteethudp_liteethudprx_next_state <= liteethudp_liteethudprx_state;
    case (liteethudp_liteethudprx_state)
        1'd1: begin
            top_rx_source_source_valid <= top_rx_depacketizer_source_valid;
            top_rx_depacketizer_source_ready <= top_rx_source_source_ready;
            top_rx_source_source_last <= (top_rx_depacketizer_source_last | (top_rx_count >= top_rx_source_source_param_length));
            if (top_rx_depacketizer_source_payload_last_be) begin
                top_rx_source_source_payload_last_be <= top_rx_depacketizer_source_payload_last_be;
            end else begin
                if (top_rx_source_source_last) begin
                    case ((top_rx_source_source_param_length & 1'd0))
                        1'd1: begin
                            top_rx_source_source_payload_last_be <= 1'd1;
                        end
                        2'd2: begin
                            top_rx_source_source_payload_last_be <= 2'd2;
                        end
                        2'd3: begin
                            top_rx_source_source_payload_last_be <= 3'd4;
                        end
                        3'd4: begin
                            top_rx_source_source_payload_last_be <= 4'd8;
                        end
                        3'd5: begin
                            top_rx_source_source_payload_last_be <= 5'd16;
                        end
                        3'd6: begin
                            top_rx_source_source_payload_last_be <= 6'd32;
                        end
                        3'd7: begin
                            top_rx_source_source_payload_last_be <= 7'd64;
                        end
                        default: begin
                            top_rx_source_source_payload_last_be <= 1'd1;
                        end
                    endcase
                end
            end
            if ((top_rx_source_source_valid & top_rx_source_source_ready)) begin
                top_rx_count_liteethudp_next_value <= (top_rx_count + 1'd1);
                top_rx_count_liteethudp_next_value_ce <= 1'd1;
                if (top_rx_depacketizer_source_last) begin
                    liteethudp_liteethudprx_next_state <= 1'd0;
                end else begin
                    if (top_rx_source_source_last) begin
                        liteethudp_liteethudprx_next_state <= 2'd2;
                    end
                end
            end
        end
        2'd2: begin
            top_rx_depacketizer_source_ready <= 1'd1;
            if (((top_rx_depacketizer_source_valid & top_rx_depacketizer_source_last) & top_rx_depacketizer_source_ready)) begin
                liteethudp_liteethudprx_next_state <= 1'd0;
            end
        end
        default: begin
            top_rx_count_liteethudp_next_value <= 1'd1;
            top_rx_count_liteethudp_next_value_ce <= 1'd1;
            if (top_rx_depacketizer_source_valid) begin
                liteethudp_liteethudprx_next_state <= 2'd2;
                if ((top_rx_sink_sink_param_protocol == 5'd17)) begin
                    liteethudp_liteethudprx_next_state <= 1'd1;
                end
            end
        end
    endcase
end
assign top_tx_cdc_sink_valid = top_user_port_sink_valid;
assign top_user_port_sink_ready = top_tx_cdc_sink_ready;
assign top_tx_cdc_sink_first = top_user_port_sink_first;
assign top_tx_cdc_sink_last = top_user_port_sink_last;
assign top_tx_cdc_sink_payload_data = top_user_port_sink_payload_data;
assign top_tx_cdc_sink_payload_last_be = top_user_port_sink_payload_last_be;
assign top_tx_cdc_sink_payload_error = top_user_port_sink_payload_error;
assign top_tx_cdc_sink_param_src_port = top_user_port_sink_param_src_port;
assign top_tx_cdc_sink_param_dst_port = top_user_port_sink_param_dst_port;
assign top_tx_cdc_sink_param_ip_address = top_user_port_sink_param_ip_address;
assign top_tx_cdc_sink_param_length = top_user_port_sink_param_length;
assign top_tx_converter_sink_valid = top_tx_cdc_source_valid;
assign top_tx_cdc_source_ready = top_tx_converter_sink_ready;
assign top_tx_converter_sink_first = top_tx_cdc_source_first;
assign top_tx_converter_sink_last = top_tx_cdc_source_last;
assign top_tx_converter_sink_payload_data = top_tx_cdc_source_payload_data;
assign top_tx_converter_sink_payload_last_be = top_tx_cdc_source_payload_last_be;
assign top_tx_converter_sink_payload_error = top_tx_cdc_source_payload_error;
assign top_tx_converter_sink_param_src_port = top_tx_cdc_source_param_src_port;
assign top_tx_converter_sink_param_dst_port = top_tx_cdc_source_param_dst_port;
assign top_tx_converter_sink_param_ip_address = top_tx_cdc_source_param_ip_address;
assign top_tx_converter_sink_param_length = top_tx_cdc_source_param_length;
assign top_internal_port_sink_valid = top_tx_converter_source_valid;
assign top_tx_converter_source_ready = top_internal_port_sink_ready;
assign top_internal_port_sink_first = top_tx_converter_source_first;
assign top_internal_port_sink_last = top_tx_converter_source_last;
assign top_internal_port_sink_payload_data = top_tx_converter_source_payload_data;
assign top_internal_port_sink_payload_last_be = top_tx_converter_source_payload_last_be;
assign top_internal_port_sink_payload_error = top_tx_converter_source_payload_error;
assign top_internal_port_sink_param_src_port = top_tx_converter_source_param_src_port;
assign top_internal_port_sink_param_dst_port = top_tx_converter_source_param_dst_port;
assign top_internal_port_sink_param_ip_address = top_tx_converter_source_param_ip_address;
assign top_internal_port_sink_param_length = top_tx_converter_source_param_length;
assign top_rx_converter_sink_valid = top_internal_port_source_valid;
assign top_internal_port_source_ready = top_rx_converter_sink_ready;
assign top_rx_converter_sink_first = top_internal_port_source_first;
assign top_rx_converter_sink_last = top_internal_port_source_last;
assign top_rx_converter_sink_payload_data = top_internal_port_source_payload_data;
assign top_rx_converter_sink_payload_last_be = top_internal_port_source_payload_last_be;
assign top_rx_converter_sink_payload_error = top_internal_port_source_payload_error;
assign top_rx_converter_sink_param_src_port = top_internal_port_source_param_src_port;
assign top_rx_converter_sink_param_dst_port = top_internal_port_source_param_dst_port;
assign top_rx_converter_sink_param_ip_address = top_internal_port_source_param_ip_address;
assign top_rx_converter_sink_param_length = top_internal_port_source_param_length;
assign top_rx_cdc_sink_valid = top_rx_converter_source_valid;
assign top_rx_converter_source_ready = top_rx_cdc_sink_ready;
assign top_rx_cdc_sink_first = top_rx_converter_source_first;
assign top_rx_cdc_sink_last = top_rx_converter_source_last;
assign top_rx_cdc_sink_payload_data = top_rx_converter_source_payload_data;
assign top_rx_cdc_sink_payload_last_be = top_rx_converter_source_payload_last_be;
assign top_rx_cdc_sink_payload_error = top_rx_converter_source_payload_error;
assign top_rx_cdc_sink_param_src_port = top_rx_converter_source_param_src_port;
assign top_rx_cdc_sink_param_dst_port = top_rx_converter_source_param_dst_port;
assign top_rx_cdc_sink_param_ip_address = top_rx_converter_source_param_ip_address;
assign top_rx_cdc_sink_param_length = top_rx_converter_source_param_length;
assign top_user_port_source_valid = top_rx_cdc_source_valid;
assign top_rx_cdc_source_ready = top_user_port_source_ready;
assign top_user_port_source_first = top_rx_cdc_source_first;
assign top_user_port_source_last = top_rx_cdc_source_last;
assign top_user_port_source_payload_data = top_rx_cdc_source_payload_data;
assign top_user_port_source_payload_last_be = top_rx_cdc_source_payload_last_be;
assign top_user_port_source_payload_error = top_rx_cdc_source_payload_error;
assign top_user_port_source_param_src_port = top_rx_cdc_source_param_src_port;
assign top_user_port_source_param_dst_port = top_rx_cdc_source_param_dst_port;
assign top_user_port_source_param_ip_address = top_rx_cdc_source_param_ip_address;
assign top_user_port_source_param_length = top_rx_cdc_source_param_length;
always @(*) begin
    liteethudp_sel0 <= 1'd0;
    if ((top_crossbar_sink_param_dst_port == 13'd8080)) begin
        liteethudp_sel0 <= 1'd1;
    end
end
assign top_tx_cdc_source_valid = top_tx_cdc_sink_valid;
assign top_tx_cdc_sink_ready = top_tx_cdc_source_ready;
assign top_tx_cdc_source_first = top_tx_cdc_sink_first;
assign top_tx_cdc_source_last = top_tx_cdc_sink_last;
assign top_tx_cdc_source_payload_data = top_tx_cdc_sink_payload_data;
assign top_tx_cdc_source_payload_last_be = top_tx_cdc_sink_payload_last_be;
assign top_tx_cdc_source_payload_error = top_tx_cdc_sink_payload_error;
assign top_tx_cdc_source_param_src_port = top_tx_cdc_sink_param_src_port;
assign top_tx_cdc_source_param_dst_port = top_tx_cdc_sink_param_dst_port;
assign top_tx_cdc_source_param_ip_address = top_tx_cdc_sink_param_ip_address;
assign top_tx_cdc_source_param_length = top_tx_cdc_sink_param_length;
assign top_tx_converter_converter_sink_valid = top_tx_converter_sink_valid;
assign top_tx_converter_converter_sink_first = top_tx_converter_sink_first;
assign top_tx_converter_converter_sink_last = top_tx_converter_sink_last;
assign top_tx_converter_sink_ready = top_tx_converter_converter_sink_ready;
assign top_tx_converter_converter_sink_payload_data = {top_tx_converter_sink_payload_error, top_tx_converter_sink_payload_last_be, top_tx_converter_sink_payload_data};
assign top_tx_converter_source_valid = top_tx_converter_source_source_valid;
assign top_tx_converter_source_first = top_tx_converter_source_source_first;
assign top_tx_converter_source_last = top_tx_converter_source_source_last;
assign top_tx_converter_source_source_ready = top_tx_converter_source_ready;
assign {top_tx_converter_source_payload_error, top_tx_converter_source_payload_last_be, top_tx_converter_source_payload_data} = top_tx_converter_source_source_payload_data;
assign top_tx_converter_source_param_src_port = top_tx_converter_sink_param_src_port;
assign top_tx_converter_source_param_dst_port = top_tx_converter_sink_param_dst_port;
assign top_tx_converter_source_param_ip_address = top_tx_converter_sink_param_ip_address;
assign top_tx_converter_source_param_length = top_tx_converter_sink_param_length;
assign top_tx_converter_source_source_valid = top_tx_converter_converter_source_valid;
assign top_tx_converter_converter_source_ready = top_tx_converter_source_source_ready;
assign top_tx_converter_source_source_first = top_tx_converter_converter_source_first;
assign top_tx_converter_source_source_last = top_tx_converter_converter_source_last;
assign top_tx_converter_source_source_payload_data = top_tx_converter_converter_source_payload_data;
assign top_tx_converter_converter_source_valid = top_tx_converter_converter_sink_valid;
assign top_tx_converter_converter_sink_ready = top_tx_converter_converter_source_ready;
assign top_tx_converter_converter_source_first = top_tx_converter_converter_sink_first;
assign top_tx_converter_converter_source_last = top_tx_converter_converter_sink_last;
assign top_tx_converter_converter_source_payload_data = top_tx_converter_converter_sink_payload_data;
assign top_tx_converter_converter_source_payload_valid_token_count = 1'd1;
assign top_rx_converter_converter_sink_valid = top_rx_converter_sink_valid;
assign top_rx_converter_converter_sink_first = top_rx_converter_sink_first;
assign top_rx_converter_converter_sink_last = top_rx_converter_sink_last;
assign top_rx_converter_sink_ready = top_rx_converter_converter_sink_ready;
assign top_rx_converter_converter_sink_payload_data = {top_rx_converter_sink_payload_error, top_rx_converter_sink_payload_last_be, top_rx_converter_sink_payload_data};
assign top_rx_converter_source_valid = top_rx_converter_source_source_valid;
assign top_rx_converter_source_first = top_rx_converter_source_source_first;
assign top_rx_converter_source_last = top_rx_converter_source_source_last;
assign top_rx_converter_source_source_ready = top_rx_converter_source_ready;
assign {top_rx_converter_source_payload_error, top_rx_converter_source_payload_last_be, top_rx_converter_source_payload_data} = top_rx_converter_source_source_payload_data;
assign top_rx_converter_source_param_src_port = top_rx_converter_sink_param_src_port;
assign top_rx_converter_source_param_dst_port = top_rx_converter_sink_param_dst_port;
assign top_rx_converter_source_param_ip_address = top_rx_converter_sink_param_ip_address;
assign top_rx_converter_source_param_length = top_rx_converter_sink_param_length;
assign top_rx_converter_source_source_valid = top_rx_converter_converter_source_valid;
assign top_rx_converter_converter_source_ready = top_rx_converter_source_source_ready;
assign top_rx_converter_source_source_first = top_rx_converter_converter_source_first;
assign top_rx_converter_source_source_last = top_rx_converter_converter_source_last;
assign top_rx_converter_source_source_payload_data = top_rx_converter_converter_source_payload_data;
assign top_rx_converter_converter_source_valid = top_rx_converter_converter_sink_valid;
assign top_rx_converter_converter_sink_ready = top_rx_converter_converter_source_ready;
assign top_rx_converter_converter_source_first = top_rx_converter_converter_sink_first;
assign top_rx_converter_converter_source_last = top_rx_converter_converter_sink_last;
assign top_rx_converter_converter_source_payload_data = top_rx_converter_converter_sink_payload_data;
assign top_rx_converter_converter_source_payload_valid_token_count = 1'd1;
assign top_rx_cdc_source_valid = top_rx_cdc_sink_valid;
assign top_rx_cdc_sink_ready = top_rx_cdc_source_ready;
assign top_rx_cdc_source_first = top_rx_cdc_sink_first;
assign top_rx_cdc_source_last = top_rx_cdc_sink_last;
assign top_rx_cdc_source_payload_data = top_rx_cdc_sink_payload_data;
assign top_rx_cdc_source_payload_last_be = top_rx_cdc_sink_payload_last_be;
assign top_rx_cdc_source_payload_error = top_rx_cdc_sink_payload_error;
assign top_rx_cdc_source_param_src_port = top_rx_cdc_sink_param_src_port;
assign top_rx_cdc_source_param_dst_port = top_rx_cdc_sink_param_dst_port;
assign top_rx_cdc_source_param_ip_address = top_rx_cdc_sink_param_ip_address;
assign top_rx_cdc_source_param_length = top_rx_cdc_sink_param_length;
assign top_crossbar_source_valid = top_internal_port_sink_valid;
assign top_internal_port_sink_ready = top_crossbar_source_ready;
assign top_crossbar_source_first = top_internal_port_sink_first;
assign top_crossbar_source_last = top_internal_port_sink_last;
assign top_crossbar_source_payload_data = top_internal_port_sink_payload_data;
assign top_crossbar_source_payload_last_be = top_internal_port_sink_payload_last_be;
assign top_crossbar_source_payload_error = top_internal_port_sink_payload_error;
assign top_crossbar_source_param_src_port = top_internal_port_sink_param_src_port;
assign top_crossbar_source_param_dst_port = top_internal_port_sink_param_dst_port;
assign top_crossbar_source_param_ip_address = top_internal_port_sink_param_ip_address;
assign top_crossbar_source_param_length = top_internal_port_sink_param_length;
always @(*) begin
    liteethudp_sel1 <= 1'd0;
    if (liteethudp_first) begin
        liteethudp_sel1 <= liteethudp_sel0;
    end else begin
        liteethudp_sel1 <= liteethudp_sel_ongoing;
    end
end
always @(*) begin
    top_crossbar_sink_ready <= 1'd0;
    top_internal_port_source_first <= 1'd0;
    top_internal_port_source_last <= 1'd0;
    top_internal_port_source_param_dst_port <= 16'd0;
    top_internal_port_source_param_ip_address <= 32'd0;
    top_internal_port_source_param_length <= 16'd0;
    top_internal_port_source_param_src_port <= 16'd0;
    top_internal_port_source_payload_data <= 8'd0;
    top_internal_port_source_payload_error <= 1'd0;
    top_internal_port_source_payload_last_be <= 1'd0;
    top_internal_port_source_valid <= 1'd0;
    case (liteethudp_sel1)
        1'd1: begin
            top_internal_port_source_valid <= top_crossbar_sink_valid;
            top_crossbar_sink_ready <= top_internal_port_source_ready;
            top_internal_port_source_first <= top_crossbar_sink_first;
            top_internal_port_source_last <= top_crossbar_sink_last;
            top_internal_port_source_payload_data <= top_crossbar_sink_payload_data;
            top_internal_port_source_payload_last_be <= top_crossbar_sink_payload_last_be;
            top_internal_port_source_payload_error <= top_crossbar_sink_payload_error;
            top_internal_port_source_param_src_port <= top_crossbar_sink_param_src_port;
            top_internal_port_source_param_dst_port <= top_crossbar_sink_param_dst_port;
            top_internal_port_source_param_ip_address <= top_crossbar_sink_param_ip_address;
            top_internal_port_source_param_length <= top_crossbar_sink_param_length;
        end
        default: begin
            top_crossbar_sink_ready <= 1'd1;
        end
    endcase
end
assign liteethudp_last = ((top_crossbar_sink_valid & top_crossbar_sink_last) & top_crossbar_sink_ready);
assign liteethudp_ongoing0 = ((top_crossbar_sink_valid | liteethudp_ongoing1) & (~liteethudp_last));
assign complexslicelowerer_slice_proxy = {top_mac_core_tx_crc_value, top_mac_core_tx_crc_sink_payload_data[7:0]};
assign rhs_slice_proxy0 = top_mac_depacketizer_header[111:96];
assign rhs_slice_proxy1 = top_mac_depacketizer_header[111:96];
assign rhs_slice_proxy2 = top_mac_depacketizer_header[95:48];
assign rhs_slice_proxy3 = top_mac_depacketizer_header[95:48];
assign rhs_slice_proxy4 = top_mac_depacketizer_header[95:48];
assign rhs_slice_proxy5 = top_mac_depacketizer_header[95:48];
assign rhs_slice_proxy6 = top_mac_depacketizer_header[95:48];
assign rhs_slice_proxy7 = top_mac_depacketizer_header[95:48];
assign rhs_slice_proxy8 = top_mac_depacketizer_header[47:0];
assign rhs_slice_proxy9 = top_mac_depacketizer_header[47:0];
assign rhs_slice_proxy10 = top_mac_depacketizer_header[47:0];
assign rhs_slice_proxy11 = top_mac_depacketizer_header[47:0];
assign rhs_slice_proxy12 = top_mac_depacketizer_header[47:0];
assign rhs_slice_proxy13 = top_mac_depacketizer_header[47:0];
assign rhs_slice_proxy14 = top_arp_rx_depacketizer_header[39:32];
assign rhs_slice_proxy15 = top_arp_rx_depacketizer_header[15:0];
assign rhs_slice_proxy16 = top_arp_rx_depacketizer_header[15:0];
assign rhs_slice_proxy17 = top_arp_rx_depacketizer_header[63:48];
assign rhs_slice_proxy18 = top_arp_rx_depacketizer_header[63:48];
assign rhs_slice_proxy19 = top_arp_rx_depacketizer_header[31:16];
assign rhs_slice_proxy20 = top_arp_rx_depacketizer_header[31:16];
assign rhs_slice_proxy21 = top_arp_rx_depacketizer_header[47:40];
assign rhs_slice_proxy22 = top_arp_rx_depacketizer_header[143:112];
assign rhs_slice_proxy23 = top_arp_rx_depacketizer_header[143:112];
assign rhs_slice_proxy24 = top_arp_rx_depacketizer_header[143:112];
assign rhs_slice_proxy25 = top_arp_rx_depacketizer_header[143:112];
assign rhs_slice_proxy26 = top_arp_rx_depacketizer_header[111:64];
assign rhs_slice_proxy27 = top_arp_rx_depacketizer_header[111:64];
assign rhs_slice_proxy28 = top_arp_rx_depacketizer_header[111:64];
assign rhs_slice_proxy29 = top_arp_rx_depacketizer_header[111:64];
assign rhs_slice_proxy30 = top_arp_rx_depacketizer_header[111:64];
assign rhs_slice_proxy31 = top_arp_rx_depacketizer_header[111:64];
assign rhs_slice_proxy32 = top_arp_rx_depacketizer_header[223:192];
assign rhs_slice_proxy33 = top_arp_rx_depacketizer_header[223:192];
assign rhs_slice_proxy34 = top_arp_rx_depacketizer_header[223:192];
assign rhs_slice_proxy35 = top_arp_rx_depacketizer_header[223:192];
assign rhs_slice_proxy36 = top_arp_rx_depacketizer_header[191:144];
assign rhs_slice_proxy37 = top_arp_rx_depacketizer_header[191:144];
assign rhs_slice_proxy38 = top_arp_rx_depacketizer_header[191:144];
assign rhs_slice_proxy39 = top_arp_rx_depacketizer_header[191:144];
assign rhs_slice_proxy40 = top_arp_rx_depacketizer_header[191:144];
assign rhs_slice_proxy41 = top_arp_rx_depacketizer_header[191:144];
assign rhs_slice_proxy42 = top_ip_rx_depacketizer_header[95:80];
assign rhs_slice_proxy43 = top_ip_rx_depacketizer_header[95:80];
assign rhs_slice_proxy44 = top_ip_rx_depacketizer_header[47:32];
assign rhs_slice_proxy45 = top_ip_rx_depacketizer_header[47:32];
assign rhs_slice_proxy46 = top_ip_rx_depacketizer_header[3:0];
assign rhs_slice_proxy47 = top_ip_rx_depacketizer_header[79:72];
assign rhs_slice_proxy48 = top_ip_rx_depacketizer_header[127:96];
assign rhs_slice_proxy49 = top_ip_rx_depacketizer_header[127:96];
assign rhs_slice_proxy50 = top_ip_rx_depacketizer_header[127:96];
assign rhs_slice_proxy51 = top_ip_rx_depacketizer_header[127:96];
assign rhs_slice_proxy52 = top_ip_rx_depacketizer_header[159:128];
assign rhs_slice_proxy53 = top_ip_rx_depacketizer_header[159:128];
assign rhs_slice_proxy54 = top_ip_rx_depacketizer_header[159:128];
assign rhs_slice_proxy55 = top_ip_rx_depacketizer_header[159:128];
assign rhs_slice_proxy56 = top_ip_rx_depacketizer_header[31:16];
assign rhs_slice_proxy57 = top_ip_rx_depacketizer_header[31:16];
assign rhs_slice_proxy58 = top_ip_rx_depacketizer_header[71:64];
assign rhs_slice_proxy59 = top_ip_rx_depacketizer_header[7:4];
assign rhs_slice_proxy60 = top_icmp_rx_depacketizer_header[31:16];
assign rhs_slice_proxy61 = top_icmp_rx_depacketizer_header[31:16];
assign rhs_slice_proxy62 = top_icmp_rx_depacketizer_header[15:8];
assign rhs_slice_proxy63 = top_icmp_rx_depacketizer_header[7:0];
assign rhs_slice_proxy64 = top_icmp_rx_depacketizer_header[63:32];
assign rhs_slice_proxy65 = top_icmp_rx_depacketizer_header[63:32];
assign rhs_slice_proxy66 = top_icmp_rx_depacketizer_header[63:32];
assign rhs_slice_proxy67 = top_icmp_rx_depacketizer_header[63:32];
assign rhs_slice_proxy68 = top_rx_depacketizer_header[63:48];
assign rhs_slice_proxy69 = top_rx_depacketizer_header[63:48];
assign rhs_slice_proxy70 = top_rx_depacketizer_header[31:16];
assign rhs_slice_proxy71 = top_rx_depacketizer_header[31:16];
assign rhs_slice_proxy72 = top_rx_depacketizer_header[47:32];
assign rhs_slice_proxy73 = top_rx_depacketizer_header[47:32];
assign rhs_slice_proxy74 = top_rx_depacketizer_header[15:0];
assign rhs_slice_proxy75 = top_rx_depacketizer_header[15:0];
always @(*) begin
    t_self0 <= 3'd0;
    case (top_k7_1000basex_pcs_pcsrx_input_msb_first[3:0])
        1'd0: begin
            t_self0 <= 1'd0;
        end
        1'd1: begin
            t_self0 <= 1'd0;
        end
        2'd2: begin
            t_self0 <= 3'd4;
        end
        2'd3: begin
            t_self0 <= 2'd3;
        end
        3'd4: begin
            t_self0 <= 1'd0;
        end
        3'd5: begin
            t_self0 <= 2'd2;
        end
        3'd6: begin
            t_self0 <= 3'd6;
        end
        3'd7: begin
            t_self0 <= 1'd0;
        end
        4'd8: begin
            t_self0 <= 3'd7;
        end
        4'd9: begin
            t_self0 <= 1'd1;
        end
        4'd10: begin
            t_self0 <= 3'd5;
        end
        4'd11: begin
            t_self0 <= 1'd0;
        end
        4'd12: begin
            t_self0 <= 1'd0;
        end
        4'd13: begin
            t_self0 <= 1'd0;
        end
        4'd14: begin
            t_self0 <= 1'd0;
        end
        default: begin
            t_self0 <= 1'd0;
        end
    endcase
end
always @(*) begin
    t_self1 <= 3'd0;
    case (top_k7_1000basex_pcs_pcsrx_input_msb_first[3:0])
        1'd0: begin
            t_self1 <= 1'd0;
        end
        1'd1: begin
            t_self1 <= 1'd0;
        end
        2'd2: begin
            t_self1 <= 1'd0;
        end
        2'd3: begin
            t_self1 <= 1'd0;
        end
        3'd4: begin
            t_self1 <= 1'd0;
        end
        3'd5: begin
            t_self1 <= 3'd5;
        end
        3'd6: begin
            t_self1 <= 1'd1;
        end
        3'd7: begin
            t_self1 <= 3'd7;
        end
        4'd8: begin
            t_self1 <= 1'd0;
        end
        4'd9: begin
            t_self1 <= 3'd6;
        end
        4'd10: begin
            t_self1 <= 2'd2;
        end
        4'd11: begin
            t_self1 <= 1'd0;
        end
        4'd12: begin
            t_self1 <= 2'd3;
        end
        4'd13: begin
            t_self1 <= 3'd4;
        end
        4'd14: begin
            t_self1 <= 1'd0;
        end
        default: begin
            t_self1 <= 1'd0;
        end
    endcase
end
always @(*) begin
    f_self <= 3'd0;
    case (top_k7_1000basex_pcs_pcsrx_input_msb_first[3:0])
        1'd0: begin
            f_self <= 1'd0;
        end
        1'd1: begin
            f_self <= 3'd7;
        end
        2'd2: begin
            f_self <= 3'd4;
        end
        2'd3: begin
            f_self <= 2'd3;
        end
        3'd4: begin
            f_self <= 1'd0;
        end
        3'd5: begin
            f_self <= 2'd2;
        end
        3'd6: begin
            f_self <= 3'd6;
        end
        3'd7: begin
            f_self <= 3'd7;
        end
        4'd8: begin
            f_self <= 3'd7;
        end
        4'd9: begin
            f_self <= 1'd1;
        end
        4'd10: begin
            f_self <= 3'd5;
        end
        4'd11: begin
            f_self <= 1'd0;
        end
        4'd12: begin
            f_self <= 2'd3;
        end
        4'd13: begin
            f_self <= 3'd4;
        end
        4'd14: begin
            f_self <= 3'd7;
        end
        default: begin
            f_self <= 1'd0;
        end
    endcase
end
always @(*) begin
    rhs_self0 <= 6'd0;
    case (top_k7_1000basex_pcs_pcstx_encoder_d[4:0])
        1'd0: begin
            rhs_self0 <= 5'd24;
        end
        1'd1: begin
            rhs_self0 <= 6'd34;
        end
        2'd2: begin
            rhs_self0 <= 5'd18;
        end
        2'd3: begin
            rhs_self0 <= 6'd49;
        end
        3'd4: begin
            rhs_self0 <= 4'd10;
        end
        3'd5: begin
            rhs_self0 <= 6'd41;
        end
        3'd6: begin
            rhs_self0 <= 5'd25;
        end
        3'd7: begin
            rhs_self0 <= 3'd7;
        end
        4'd8: begin
            rhs_self0 <= 3'd6;
        end
        4'd9: begin
            rhs_self0 <= 6'd37;
        end
        4'd10: begin
            rhs_self0 <= 5'd21;
        end
        4'd11: begin
            rhs_self0 <= 6'd52;
        end
        4'd12: begin
            rhs_self0 <= 4'd13;
        end
        4'd13: begin
            rhs_self0 <= 6'd44;
        end
        4'd14: begin
            rhs_self0 <= 5'd28;
        end
        4'd15: begin
            rhs_self0 <= 6'd40;
        end
        5'd16: begin
            rhs_self0 <= 6'd36;
        end
        5'd17: begin
            rhs_self0 <= 6'd35;
        end
        5'd18: begin
            rhs_self0 <= 5'd19;
        end
        5'd19: begin
            rhs_self0 <= 6'd50;
        end
        5'd20: begin
            rhs_self0 <= 4'd11;
        end
        5'd21: begin
            rhs_self0 <= 6'd42;
        end
        5'd22: begin
            rhs_self0 <= 5'd26;
        end
        5'd23: begin
            rhs_self0 <= 3'd5;
        end
        5'd24: begin
            rhs_self0 <= 4'd12;
        end
        5'd25: begin
            rhs_self0 <= 6'd38;
        end
        5'd26: begin
            rhs_self0 <= 5'd22;
        end
        5'd27: begin
            rhs_self0 <= 4'd9;
        end
        5'd28: begin
            rhs_self0 <= 4'd14;
        end
        5'd29: begin
            rhs_self0 <= 5'd17;
        end
        5'd30: begin
            rhs_self0 <= 6'd33;
        end
        default: begin
            rhs_self0 <= 5'd20;
        end
    endcase
end
always @(*) begin
    rhs_self1 <= 1'd0;
    case (top_k7_1000basex_pcs_pcstx_encoder_d[4:0])
        1'd0: begin
            rhs_self1 <= 1'd1;
        end
        1'd1: begin
            rhs_self1 <= 1'd1;
        end
        2'd2: begin
            rhs_self1 <= 1'd1;
        end
        2'd3: begin
            rhs_self1 <= 1'd0;
        end
        3'd4: begin
            rhs_self1 <= 1'd1;
        end
        3'd5: begin
            rhs_self1 <= 1'd0;
        end
        3'd6: begin
            rhs_self1 <= 1'd0;
        end
        3'd7: begin
            rhs_self1 <= 1'd0;
        end
        4'd8: begin
            rhs_self1 <= 1'd1;
        end
        4'd9: begin
            rhs_self1 <= 1'd0;
        end
        4'd10: begin
            rhs_self1 <= 1'd0;
        end
        4'd11: begin
            rhs_self1 <= 1'd0;
        end
        4'd12: begin
            rhs_self1 <= 1'd0;
        end
        4'd13: begin
            rhs_self1 <= 1'd0;
        end
        4'd14: begin
            rhs_self1 <= 1'd0;
        end
        4'd15: begin
            rhs_self1 <= 1'd1;
        end
        5'd16: begin
            rhs_self1 <= 1'd1;
        end
        5'd17: begin
            rhs_self1 <= 1'd0;
        end
        5'd18: begin
            rhs_self1 <= 1'd0;
        end
        5'd19: begin
            rhs_self1 <= 1'd0;
        end
        5'd20: begin
            rhs_self1 <= 1'd0;
        end
        5'd21: begin
            rhs_self1 <= 1'd0;
        end
        5'd22: begin
            rhs_self1 <= 1'd0;
        end
        5'd23: begin
            rhs_self1 <= 1'd1;
        end
        5'd24: begin
            rhs_self1 <= 1'd1;
        end
        5'd25: begin
            rhs_self1 <= 1'd0;
        end
        5'd26: begin
            rhs_self1 <= 1'd0;
        end
        5'd27: begin
            rhs_self1 <= 1'd1;
        end
        5'd28: begin
            rhs_self1 <= 1'd0;
        end
        5'd29: begin
            rhs_self1 <= 1'd1;
        end
        5'd30: begin
            rhs_self1 <= 1'd1;
        end
        default: begin
            rhs_self1 <= 1'd1;
        end
    endcase
end
always @(*) begin
    rhs_self2 <= 1'd0;
    case (top_k7_1000basex_pcs_pcstx_encoder_d[4:0])
        1'd0: begin
            rhs_self2 <= 1'd1;
        end
        1'd1: begin
            rhs_self2 <= 1'd1;
        end
        2'd2: begin
            rhs_self2 <= 1'd1;
        end
        2'd3: begin
            rhs_self2 <= 1'd0;
        end
        3'd4: begin
            rhs_self2 <= 1'd1;
        end
        3'd5: begin
            rhs_self2 <= 1'd0;
        end
        3'd6: begin
            rhs_self2 <= 1'd0;
        end
        3'd7: begin
            rhs_self2 <= 1'd1;
        end
        4'd8: begin
            rhs_self2 <= 1'd1;
        end
        4'd9: begin
            rhs_self2 <= 1'd0;
        end
        4'd10: begin
            rhs_self2 <= 1'd0;
        end
        4'd11: begin
            rhs_self2 <= 1'd0;
        end
        4'd12: begin
            rhs_self2 <= 1'd0;
        end
        4'd13: begin
            rhs_self2 <= 1'd0;
        end
        4'd14: begin
            rhs_self2 <= 1'd0;
        end
        4'd15: begin
            rhs_self2 <= 1'd1;
        end
        5'd16: begin
            rhs_self2 <= 1'd1;
        end
        5'd17: begin
            rhs_self2 <= 1'd0;
        end
        5'd18: begin
            rhs_self2 <= 1'd0;
        end
        5'd19: begin
            rhs_self2 <= 1'd0;
        end
        5'd20: begin
            rhs_self2 <= 1'd0;
        end
        5'd21: begin
            rhs_self2 <= 1'd0;
        end
        5'd22: begin
            rhs_self2 <= 1'd0;
        end
        5'd23: begin
            rhs_self2 <= 1'd1;
        end
        5'd24: begin
            rhs_self2 <= 1'd1;
        end
        5'd25: begin
            rhs_self2 <= 1'd0;
        end
        5'd26: begin
            rhs_self2 <= 1'd0;
        end
        5'd27: begin
            rhs_self2 <= 1'd1;
        end
        5'd28: begin
            rhs_self2 <= 1'd0;
        end
        5'd29: begin
            rhs_self2 <= 1'd1;
        end
        5'd30: begin
            rhs_self2 <= 1'd1;
        end
        default: begin
            rhs_self2 <= 1'd1;
        end
    endcase
end
always @(*) begin
    rhs_self3 <= 4'd0;
    case (top_k7_1000basex_pcs_pcstx_encoder_d[7:5])
        1'd0: begin
            rhs_self3 <= 3'd4;
        end
        1'd1: begin
            rhs_self3 <= 4'd9;
        end
        2'd2: begin
            rhs_self3 <= 3'd5;
        end
        2'd3: begin
            rhs_self3 <= 2'd3;
        end
        3'd4: begin
            rhs_self3 <= 2'd2;
        end
        3'd5: begin
            rhs_self3 <= 4'd10;
        end
        3'd6: begin
            rhs_self3 <= 3'd6;
        end
        default: begin
            rhs_self3 <= 1'd1;
        end
    endcase
end
always @(*) begin
    rhs_self4 <= 1'd0;
    case (top_k7_1000basex_pcs_pcstx_encoder_d[7:5])
        1'd0: begin
            rhs_self4 <= 1'd1;
        end
        1'd1: begin
            rhs_self4 <= 1'd0;
        end
        2'd2: begin
            rhs_self4 <= 1'd0;
        end
        2'd3: begin
            rhs_self4 <= 1'd0;
        end
        3'd4: begin
            rhs_self4 <= 1'd1;
        end
        3'd5: begin
            rhs_self4 <= 1'd0;
        end
        3'd6: begin
            rhs_self4 <= 1'd0;
        end
        default: begin
            rhs_self4 <= 1'd1;
        end
    endcase
end
always @(*) begin
    rhs_self5 <= 1'd0;
    case (top_k7_1000basex_pcs_pcstx_encoder_d[7:5])
        1'd0: begin
            rhs_self5 <= 1'd1;
        end
        1'd1: begin
            rhs_self5 <= 1'd0;
        end
        2'd2: begin
            rhs_self5 <= 1'd0;
        end
        2'd3: begin
            rhs_self5 <= 1'd1;
        end
        3'd4: begin
            rhs_self5 <= 1'd1;
        end
        3'd5: begin
            rhs_self5 <= 1'd0;
        end
        3'd6: begin
            rhs_self5 <= 1'd0;
        end
        default: begin
            rhs_self5 <= 1'd1;
        end
    endcase
end
assign xilinxasyncresetsynchronizerimpl0 = (~top_locked);
assign top_k7_1000basex_pcs_lp_abi_ping_toggle_o = xilinxmultiregimpl01;
assign top_k7_1000basex_pcs_lp_abi_pong_toggle_o = xilinxmultiregimpl11;
assign top_k7_1000basex_pcs_lp_abi_obuffer = xilinxmultiregimpl21;
assign top_k7_1000basex_pcs_seen_valid_ci_toggle_o = xilinxmultiregimpl31;
assign top_k7_1000basex_pcs_rx_config_reg_abi_toggle_o = xilinxmultiregimpl41;
assign top_k7_1000basex_pcs_rx_config_reg_ack_toggle_o = xilinxmultiregimpl51;
assign xilinxasyncresetsynchronizerimpl1 = (~top_k7_1000basex_tx_mmcm_locked1);
assign xilinxasyncresetsynchronizerimpl2 = (~top_k7_1000basex_rx_mmcm_locked1);
assign top_k7_1000basex_gtxtxinit_plllock1 = xilinxmultiregimpl61;
assign top_k7_1000basex_gtxtxinit_Xxresetdone1 = xilinxmultiregimpl71;
assign top_k7_1000basex_gtxtxinit_Xxdlysresetdone1 = xilinxmultiregimpl81;
assign top_k7_1000basex_gtxtxinit_Xxphaligndone1 = xilinxmultiregimpl91;
assign top_k7_1000basex_gtxrxinit_plllock1 = xilinxmultiregimpl101;
assign top_k7_1000basex_gtxrxinit_Xxresetdone1 = xilinxmultiregimpl111;
assign top_k7_1000basex_gtxrxinit_Xxdlysresetdone1 = xilinxmultiregimpl121;
assign top_k7_1000basex_gtxrxinit_Xxphaligndone1 = xilinxmultiregimpl131;
assign top_k7_1000basex_toggle_o = xilinxmultiregimpl141;
assign top_mac_core_tx_cdc_cdc_produce_rdomain = xilinxmultiregimpl151;
assign top_mac_core_tx_cdc_cdc_consume_wdomain = xilinxmultiregimpl161;
assign top_mac_core_pulsesynchronizer0_toggle_o = xilinxmultiregimpl171;
assign top_mac_core_pulsesynchronizer1_toggle_o = xilinxmultiregimpl181;
assign top_mac_core_cdc_produce_rdomain = xilinxmultiregimpl191;
assign top_mac_core_cdc_consume_wdomain = xilinxmultiregimpl201;
assign top_link = xilinxmultiregimpl211;

always @(posedge eth_rx_clk) begin
    if (((top_k7_1000basex_pcs_source_source_valid & top_k7_1000basex_pcs_source_source_ready) & top_k7_1000basex_pcs_source_source_last)) begin
        top_c_phy_c <= (top_c_phy_c + 1'd1);
    end
    if (top_k7_1000basex_pcs_pcsrx_invalid) begin
        top_errs <= (top_errs + 1'd1);
    end
    if (top_k7_1000basex_pcs_pcsrx_seen_config_reg) begin
        top_k7_1000basex_pcs_rx_config_reg_last <= top_k7_1000basex_pcs_pcsrx_config_reg;
        if ((top_k7_1000basex_pcs_pcsrx_config_reg != top_k7_1000basex_pcs_rx_config_reg_last)) begin
            top_k7_1000basex_pcs_rx_config_reg_count <= 3'd7;
        end else begin
            if ((top_k7_1000basex_pcs_rx_config_reg_count != 1'd0)) begin
                top_k7_1000basex_pcs_rx_config_reg_count <= (top_k7_1000basex_pcs_rx_config_reg_count - 1'd1);
            end
        end
        if ((top_k7_1000basex_pcs_rx_config_reg_count == 1'd0)) begin
            if (top_k7_1000basex_pcs_pcsrx_config_reg[14]) begin
                top_k7_1000basex_pcs_rx_config_reg_ack_i <= 1'd1;
            end else begin
                top_k7_1000basex_pcs_rx_config_reg_abi_i <= 1'd1;
            end
        end
        top_k7_1000basex_pcs_lp_abi_i <= top_k7_1000basex_pcs_pcsrx_config_reg;
    end
    if (top_k7_1000basex_pcs_pcsrx_ce) begin
        top_k7_1000basex_pcs_pcsrx_k <= 1'd0;
        if ((top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4] == 4'd15)) begin
            top_k7_1000basex_pcs_pcsrx_k <= 1'd1;
            top_k7_1000basex_pcs_pcsrx_code3b <= t_self0;
        end else begin
            if ((top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4] == 6'd48)) begin
                top_k7_1000basex_pcs_pcsrx_k <= 1'd1;
                top_k7_1000basex_pcs_pcsrx_code3b <= t_self1;
            end else begin
                if (((top_k7_1000basex_pcs_pcsrx_input_msb_first[3:0] == 3'd7) | (top_k7_1000basex_pcs_pcsrx_input_msb_first[3:0] == 4'd8))) begin
                    if (((((((top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4] != 6'd35) & (top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4] != 5'd19)) & (top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4] != 4'd11)) & (top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4] != 6'd52)) & (top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4] != 6'd44)) & (top_k7_1000basex_pcs_pcsrx_input_msb_first[9:4] != 5'd28))) begin
                        top_k7_1000basex_pcs_pcsrx_k <= 1'd1;
                    end
                end
                top_k7_1000basex_pcs_pcsrx_code3b <= f_self;
            end
        end
    end
    if (top_k7_1000basex_pcs_pcsrx_ce) begin
        top_k7_1000basex_pcs_pcsrx_ones <= (((((((((top_k7_1000basex_pcs_pcsrx_input[0] + top_k7_1000basex_pcs_pcsrx_input[1]) + top_k7_1000basex_pcs_pcsrx_input[2]) + top_k7_1000basex_pcs_pcsrx_input[3]) + top_k7_1000basex_pcs_pcsrx_input[4]) + top_k7_1000basex_pcs_pcsrx_input[5]) + top_k7_1000basex_pcs_pcsrx_input[6]) + top_k7_1000basex_pcs_pcsrx_input[7]) + top_k7_1000basex_pcs_pcsrx_input[8]) + top_k7_1000basex_pcs_pcsrx_input[9]);
    end
    top_k7_1000basex_pcs_pcsrx_count1 <= (top_k7_1000basex_pcs_pcsrx_count1 - 1'd1);
    if (((~top_k7_1000basex_pcs_pcsrx_enable) | top_k7_1000basex_pcs_pcsrx_done)) begin
        case (top_k7_1000basex_pcs_pcsrx_sgmii_speed)
            1'd0: begin
                top_k7_1000basex_pcs_pcsrx_count1 <= 7'd99;
            end
            1'd1: begin
                top_k7_1000basex_pcs_pcsrx_count1 <= 4'd9;
            end
            2'd2: begin
                top_k7_1000basex_pcs_pcsrx_count1 <= 1'd0;
            end
        endcase
    end
    if (((~top_k7_1000basex_pcs_pcsrx_pipe_valid_source_valid) | top_k7_1000basex_pcs_pcsrx_pipe_valid_source_ready)) begin
        top_k7_1000basex_pcs_pcsrx_pipe_valid_source_valid <= top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_valid;
        top_k7_1000basex_pcs_pcsrx_pipe_valid_source_first <= top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_first;
        top_k7_1000basex_pcs_pcsrx_pipe_valid_source_last <= top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_last;
        top_k7_1000basex_pcs_pcsrx_pipe_valid_source_payload_data <= top_k7_1000basex_pcs_pcsrx_pipe_valid_sink_payload_data;
    end
    clockdomainsrenamer1_state <= clockdomainsrenamer1_next_state;
    if (top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value_ce) begin
        top_k7_1000basex_pcs_pcsrx_count0 <= top_k7_1000basex_pcs_pcsrx_count0_clockdomainsrenamer1_next_value;
    end
    if (clockdomainsrenamer1_next_value_ce0) begin
        top_k7_1000basex_pcs_pcsrx_config_reg[7:0] <= clockdomainsrenamer1_next_value0;
    end
    if (clockdomainsrenamer1_next_value_ce1) begin
        top_k7_1000basex_pcs_pcsrx_config_reg[15:8] <= clockdomainsrenamer1_next_value1;
    end
    top_k7_1000basex_pcs_lp_abi_starter <= 1'd0;
    if (top_k7_1000basex_pcs_lp_abi_pong_o) begin
        top_k7_1000basex_pcs_lp_abi_ibuffer <= top_k7_1000basex_pcs_lp_abi_i;
    end
    if (top_k7_1000basex_pcs_lp_abi_ping_i) begin
        top_k7_1000basex_pcs_lp_abi_ping_toggle_i <= (~top_k7_1000basex_pcs_lp_abi_ping_toggle_i);
    end
    top_k7_1000basex_pcs_lp_abi_pong_toggle_o_r <= top_k7_1000basex_pcs_lp_abi_pong_toggle_o;
    if (top_k7_1000basex_pcs_lp_abi_wait) begin
        if ((~top_k7_1000basex_pcs_lp_abi_done)) begin
            top_k7_1000basex_pcs_lp_abi_count <= (top_k7_1000basex_pcs_lp_abi_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_pcs_lp_abi_count <= 8'd128;
    end
    if (top_k7_1000basex_pcs_seen_valid_ci_i) begin
        top_k7_1000basex_pcs_seen_valid_ci_toggle_i <= (~top_k7_1000basex_pcs_seen_valid_ci_toggle_i);
    end
    if (top_k7_1000basex_pcs_rx_config_reg_abi_i) begin
        top_k7_1000basex_pcs_rx_config_reg_abi_toggle_i <= (~top_k7_1000basex_pcs_rx_config_reg_abi_toggle_i);
    end
    if (top_k7_1000basex_pcs_rx_config_reg_ack_i) begin
        top_k7_1000basex_pcs_rx_config_reg_ack_toggle_i <= (~top_k7_1000basex_pcs_rx_config_reg_ack_toggle_i);
    end
    if ((top_k7_1000basex_phase_half == top_k7_1000basex_phase_half_rereg)) begin
        top_k7_1000basex_rx_data1 <= top_k7_1000basex_rx_data_half[19:10];
    end else begin
        top_k7_1000basex_rx_data1 <= top_k7_1000basex_rx_data_half[9:0];
    end
    top_k7_1000basex_phase_half <= (~top_k7_1000basex_phase_half);
    liteethmac_rxdatapath_liteethmacpreamblechecker_state <= liteethmac_rxdatapath_liteethmacpreamblechecker_next_state;
    if (top_mac_core_pulsesynchronizer0_i) begin
        top_mac_core_pulsesynchronizer0_toggle_i <= (~top_mac_core_pulsesynchronizer0_toggle_i);
    end
    if (top_mac_core_liteethmaccrc32checker_crc_ce) begin
        top_mac_core_liteethmaccrc32checker_crc_reg <= top_mac_core_liteethmaccrc32checker_crc_crc_next;
    end
    if (top_mac_core_liteethmaccrc32checker_crc_reset) begin
        top_mac_core_liteethmaccrc32checker_crc_reg <= 32'd4294967295;
    end
    if (((top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_we & top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_writable) & (~top_mac_core_liteethmaccrc32checker_syncfifo_replace))) begin
        if ((top_mac_core_liteethmaccrc32checker_syncfifo_produce == 3'd4)) begin
            top_mac_core_liteethmaccrc32checker_syncfifo_produce <= 1'd0;
        end else begin
            top_mac_core_liteethmaccrc32checker_syncfifo_produce <= (top_mac_core_liteethmaccrc32checker_syncfifo_produce + 1'd1);
        end
    end
    if (top_mac_core_liteethmaccrc32checker_syncfifo_do_read) begin
        if ((top_mac_core_liteethmaccrc32checker_syncfifo_consume == 3'd4)) begin
            top_mac_core_liteethmaccrc32checker_syncfifo_consume <= 1'd0;
        end else begin
            top_mac_core_liteethmaccrc32checker_syncfifo_consume <= (top_mac_core_liteethmaccrc32checker_syncfifo_consume + 1'd1);
        end
    end
    if (((top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_we & top_mac_core_liteethmaccrc32checker_syncfifo_syncfifo_writable) & (~top_mac_core_liteethmaccrc32checker_syncfifo_replace))) begin
        if ((~top_mac_core_liteethmaccrc32checker_syncfifo_do_read)) begin
            top_mac_core_liteethmaccrc32checker_syncfifo_level <= (top_mac_core_liteethmaccrc32checker_syncfifo_level + 1'd1);
        end
    end else begin
        if (top_mac_core_liteethmaccrc32checker_syncfifo_do_read) begin
            top_mac_core_liteethmaccrc32checker_syncfifo_level <= (top_mac_core_liteethmaccrc32checker_syncfifo_level - 1'd1);
        end
    end
    if (top_mac_core_liteethmaccrc32checker_fifo_reset) begin
        top_mac_core_liteethmaccrc32checker_syncfifo_level <= 3'd0;
        top_mac_core_liteethmaccrc32checker_syncfifo_produce <= 3'd0;
        top_mac_core_liteethmaccrc32checker_syncfifo_consume <= 3'd0;
    end
    liteethmac_rxdatapath_bufferizeendpoints_state <= liteethmac_rxdatapath_bufferizeendpoints_next_state;
    if (top_mac_core_liteethmaccrc32checker_last_be_liteethmac_next_value_ce0) begin
        top_mac_core_liteethmaccrc32checker_last_be <= top_mac_core_liteethmaccrc32checker_last_be_liteethmac_next_value0;
    end
    if (top_mac_core_liteethmaccrc32checker_crc_error1_liteethmac_next_value_ce1) begin
        top_mac_core_liteethmaccrc32checker_crc_error1 <= top_mac_core_liteethmaccrc32checker_crc_error1_liteethmac_next_value1;
    end
    if (((~top_mac_core_bufferizeendpoints_pipe_valid_source_valid) | top_mac_core_bufferizeendpoints_pipe_valid_source_ready)) begin
        top_mac_core_bufferizeendpoints_pipe_valid_source_valid <= top_mac_core_bufferizeendpoints_pipe_valid_sink_valid;
        top_mac_core_bufferizeendpoints_pipe_valid_source_first <= top_mac_core_bufferizeendpoints_pipe_valid_sink_first;
        top_mac_core_bufferizeendpoints_pipe_valid_source_last <= top_mac_core_bufferizeendpoints_pipe_valid_sink_last;
        top_mac_core_bufferizeendpoints_pipe_valid_source_payload_data <= top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_data;
        top_mac_core_bufferizeendpoints_pipe_valid_source_payload_last_be <= top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_last_be;
        top_mac_core_bufferizeendpoints_pipe_valid_source_payload_error <= top_mac_core_bufferizeendpoints_pipe_valid_sink_payload_error;
    end
    if (top_mac_core_pulsesynchronizer1_i) begin
        top_mac_core_pulsesynchronizer1_toggle_i <= (~top_mac_core_pulsesynchronizer1_toggle_i);
    end
    top_mac_core_cdc_graycounter0_q_binary <= top_mac_core_cdc_graycounter0_q_next_binary;
    top_mac_core_cdc_graycounter0_q <= top_mac_core_cdc_graycounter0_q_next;
    if (eth_rx_rst) begin
        top_k7_1000basex_pcs_pcsrx_config_reg <= 16'd0;
        top_k7_1000basex_pcs_pcsrx_k <= 1'd0;
        top_k7_1000basex_pcs_pcsrx_count0 <= 1'd0;
        top_k7_1000basex_pcs_pcsrx_count1 <= 7'd0;
        top_k7_1000basex_pcs_pcsrx_pipe_valid_source_valid <= 1'd0;
        top_k7_1000basex_pcs_pcsrx_pipe_valid_source_payload_data <= 8'd0;
        top_k7_1000basex_pcs_lp_abi_i <= 16'd0;
        top_k7_1000basex_pcs_lp_abi_starter <= 1'd1;
        top_k7_1000basex_pcs_lp_abi_count <= 8'd128;
        top_k7_1000basex_pcs_rx_config_reg_abi_i <= 1'd0;
        top_k7_1000basex_pcs_rx_config_reg_ack_i <= 1'd0;
        top_k7_1000basex_pcs_rx_config_reg_count <= 4'd0;
        top_k7_1000basex_pcs_rx_config_reg_last <= 16'd0;
        top_k7_1000basex_rx_data1 <= 10'd0;
        top_k7_1000basex_phase_half <= 1'd0;
        top_mac_core_liteethmaccrc32checker_crc_reg <= 32'd4294967295;
        top_mac_core_liteethmaccrc32checker_syncfifo_level <= 3'd0;
        top_mac_core_liteethmaccrc32checker_syncfifo_produce <= 3'd0;
        top_mac_core_liteethmaccrc32checker_syncfifo_consume <= 3'd0;
        top_mac_core_liteethmaccrc32checker_last_be <= 1'd0;
        top_mac_core_liteethmaccrc32checker_crc_error1 <= 1'd0;
        top_mac_core_bufferizeendpoints_pipe_valid_source_valid <= 1'd0;
        top_mac_core_bufferizeendpoints_pipe_valid_source_payload_data <= 8'd0;
        top_mac_core_bufferizeendpoints_pipe_valid_source_payload_last_be <= 1'd0;
        top_mac_core_bufferizeendpoints_pipe_valid_source_payload_error <= 1'd0;
        top_mac_core_cdc_graycounter0_q <= 6'd0;
        top_mac_core_cdc_graycounter0_q_binary <= 6'd0;
        top_c_phy_c <= 16'd0;
        top_errs <= 32'd0;
        clockdomainsrenamer1_state <= 3'd0;
        liteethmac_rxdatapath_liteethmacpreamblechecker_state <= 1'd0;
        liteethmac_rxdatapath_bufferizeendpoints_state <= 2'd0;
    end
    xilinxmultiregimpl10 <= top_k7_1000basex_pcs_lp_abi_pong_toggle_i;
    xilinxmultiregimpl11 <= xilinxmultiregimpl10;
    xilinxmultiregimpl200 <= top_mac_core_cdc_graycounter1_q;
    xilinxmultiregimpl201 <= xilinxmultiregimpl200;
end

always @(posedge eth_rx_half_clk) begin
    top_k7_1000basex_phase_half_rereg <= top_k7_1000basex_phase_half;
end

always @(posedge eth_tx_clk) begin
    top_k7_1000basex_pcs_checker_tick <= 1'd0;
    if ((top_k7_1000basex_pcs_checker_count == 1'd0)) begin
        top_k7_1000basex_pcs_checker_tick <= 1'd1;
        top_k7_1000basex_pcs_checker_count <= 20'd750000;
    end else begin
        top_k7_1000basex_pcs_checker_count <= (top_k7_1000basex_pcs_checker_count - 1'd1);
    end
    if (top_k7_1000basex_pcs_seen_valid_ci_o) begin
        top_k7_1000basex_pcs_checker_error <= 1'd0;
    end
    if (top_k7_1000basex_pcs_checker_tick) begin
        top_k7_1000basex_pcs_checker_error <= 1'd1;
    end
    top_k7_1000basex_pcs_pcstx_parity <= (~top_k7_1000basex_pcs_pcstx_parity);
    if (top_k7_1000basex_pcs_pcstx_encoder_ce0) begin
        top_k7_1000basex_pcs_pcstx_encoder_disp_in <= top_k7_1000basex_pcs_pcstx_encoder_disp_out;
    end
    if (top_k7_1000basex_pcs_pcstx_encoder_ce0) begin
        top_k7_1000basex_pcs_pcstx_encoder2 <= top_k7_1000basex_pcs_pcstx_encoder_output;
        top_k7_1000basex_pcs_pcstx_encoder3 <= top_k7_1000basex_pcs_pcstx_encoder_disp_out;
    end
    if (top_k7_1000basex_pcs_pcstx_encoder_ce1) begin
        if ((top_k7_1000basex_pcs_pcstx_encoder_k & (top_k7_1000basex_pcs_pcstx_encoder_d[4:0] == 5'd28))) begin
            top_k7_1000basex_pcs_pcstx_encoder_code6b <= 6'd48;
            top_k7_1000basex_pcs_pcstx_encoder_code6b_unbalanced <= 1'd1;
            top_k7_1000basex_pcs_pcstx_encoder_code6b_flip <= 1'd1;
        end else begin
            top_k7_1000basex_pcs_pcstx_encoder_code6b <= rhs_self0;
            top_k7_1000basex_pcs_pcstx_encoder_code6b_unbalanced <= rhs_self1;
            top_k7_1000basex_pcs_pcstx_encoder_code6b_flip <= rhs_self2;
        end
        top_k7_1000basex_pcs_pcstx_encoder_code4b <= rhs_self3;
        top_k7_1000basex_pcs_pcstx_encoder_code4b_unbalanced <= rhs_self4;
        if (top_k7_1000basex_pcs_pcstx_encoder_k) begin
            top_k7_1000basex_pcs_pcstx_encoder_code4b_flip <= 1'd1;
        end else begin
            top_k7_1000basex_pcs_pcstx_encoder_code4b_flip <= rhs_self5;
        end
        top_k7_1000basex_pcs_pcstx_encoder_alt7_rd0 <= 1'd0;
        top_k7_1000basex_pcs_pcstx_encoder_alt7_rd1 <= 1'd0;
        if ((top_k7_1000basex_pcs_pcstx_encoder_d[7:5] == 3'd7)) begin
            if ((((top_k7_1000basex_pcs_pcstx_encoder_d[4:0] == 5'd17) | (top_k7_1000basex_pcs_pcstx_encoder_d[4:0] == 5'd18)) | (top_k7_1000basex_pcs_pcstx_encoder_d[4:0] == 5'd20))) begin
                top_k7_1000basex_pcs_pcstx_encoder_alt7_rd0 <= 1'd1;
            end
            if ((((top_k7_1000basex_pcs_pcstx_encoder_d[4:0] == 4'd11) | (top_k7_1000basex_pcs_pcstx_encoder_d[4:0] == 4'd13)) | (top_k7_1000basex_pcs_pcstx_encoder_d[4:0] == 4'd14))) begin
                top_k7_1000basex_pcs_pcstx_encoder_alt7_rd1 <= 1'd1;
            end
            if (top_k7_1000basex_pcs_pcstx_encoder_k) begin
                top_k7_1000basex_pcs_pcstx_encoder_alt7_rd0 <= 1'd1;
                top_k7_1000basex_pcs_pcstx_encoder_alt7_rd1 <= 1'd1;
            end
        end
    end
    top_k7_1000basex_pcs_pcstx_count1 <= (top_k7_1000basex_pcs_pcstx_count1 - 1'd1);
    if (((~top_k7_1000basex_pcs_pcstx_enable) | top_k7_1000basex_pcs_pcstx_done)) begin
        case (top_k7_1000basex_pcs_pcstx_sgmii_speed)
            1'd0: begin
                top_k7_1000basex_pcs_pcstx_count1 <= 7'd99;
            end
            1'd1: begin
                top_k7_1000basex_pcs_pcstx_count1 <= 4'd9;
            end
            2'd2: begin
                top_k7_1000basex_pcs_pcstx_count1 <= 1'd0;
            end
        endcase
    end
    clockdomainsrenamer0_state <= clockdomainsrenamer0_next_state;
    if (top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value_ce0) begin
        top_k7_1000basex_pcs_pcstx_count0 <= top_k7_1000basex_pcs_pcstx_count0_clockdomainsrenamer0_next_value0;
    end
    if (top_k7_1000basex_pcs_pcstx_ctype_clockdomainsrenamer0_next_value_ce1) begin
        top_k7_1000basex_pcs_pcstx_ctype <= top_k7_1000basex_pcs_pcstx_ctype_clockdomainsrenamer0_next_value1;
    end
    top_k7_1000basex_pcs_lp_abi_ping_o1 <= top_k7_1000basex_pcs_lp_abi_ping_o0;
    if (top_k7_1000basex_pcs_lp_abi_ping_o1) begin
        top_k7_1000basex_pcs_lp_abi_o <= top_k7_1000basex_pcs_lp_abi_obuffer;
    end
    top_k7_1000basex_pcs_lp_abi_ping_toggle_o_r <= top_k7_1000basex_pcs_lp_abi_ping_toggle_o;
    if (top_k7_1000basex_pcs_lp_abi_pong_i) begin
        top_k7_1000basex_pcs_lp_abi_pong_toggle_i <= (~top_k7_1000basex_pcs_lp_abi_pong_toggle_i);
    end
    top_k7_1000basex_pcs_seen_valid_ci_toggle_o_r <= top_k7_1000basex_pcs_seen_valid_ci_toggle_o;
    top_k7_1000basex_pcs_rx_config_reg_abi_toggle_o_r <= top_k7_1000basex_pcs_rx_config_reg_abi_toggle_o;
    top_k7_1000basex_pcs_rx_config_reg_ack_toggle_o_r <= top_k7_1000basex_pcs_rx_config_reg_ack_toggle_o;
    if (top_k7_1000basex_pcs_waittimer0_wait) begin
        if ((~top_k7_1000basex_pcs_waittimer0_done)) begin
            top_k7_1000basex_pcs_waittimer0_count <= (top_k7_1000basex_pcs_waittimer0_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_pcs_waittimer0_count <= 21'd1250000;
    end
    if (top_k7_1000basex_pcs_waittimer1_wait) begin
        if ((~top_k7_1000basex_pcs_waittimer1_done)) begin
            top_k7_1000basex_pcs_waittimer1_count <= (top_k7_1000basex_pcs_waittimer1_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_pcs_waittimer1_count <= 21'd1250000;
    end
    if (top_k7_1000basex_pcs_waittimer2_wait) begin
        if ((~top_k7_1000basex_pcs_waittimer2_done)) begin
            top_k7_1000basex_pcs_waittimer2_count <= (top_k7_1000basex_pcs_waittimer2_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_pcs_waittimer2_count <= 18'd200000;
    end
    clockdomainsrenamer2_state <= clockdomainsrenamer2_next_state;
    if (top_k7_1000basex_i) begin
        top_k7_1000basex_toggle_i <= (~top_k7_1000basex_toggle_i);
    end
    top_k7_1000basex_buf <= {top_k7_1000basex_tx_data1, top_k7_1000basex_buf[19:10]};
    if ((top_mac_core_tx_cdc_cdc_re | (~top_mac_core_tx_cdc_cdc_readable))) begin
        top_mac_core_tx_cdc_cdc_dout <= top_mac_core_tx_cdc_cdc_asyncfifo_dout;
        top_mac_core_tx_cdc_cdc_readable <= top_mac_core_tx_cdc_cdc_asyncfifo_readable;
    end
    top_mac_core_tx_cdc_cdc_graycounter1_q_binary <= top_mac_core_tx_cdc_cdc_graycounter1_q_next_binary;
    top_mac_core_tx_cdc_cdc_graycounter1_q <= top_mac_core_tx_cdc_cdc_graycounter1_q_next;
    liteethmac_txdatapath_liteethmacpaddinginserter_state <= liteethmac_txdatapath_liteethmacpaddinginserter_next_state;
    if (top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value_ce) begin
        top_mac_core_tx_padding_counter <= top_mac_core_tx_padding_counter_liteethmac_clockdomainsrenamer0_next_value;
    end
    if (top_mac_core_tx_crc_is_ongoing0) begin
        top_mac_core_tx_crc_cnt <= 2'd3;
    end else begin
        if ((top_mac_core_tx_crc_is_ongoing1 & (~top_mac_core_tx_crc_cnt_done))) begin
            top_mac_core_tx_crc_cnt <= (top_mac_core_tx_crc_cnt - top_mac_core_tx_crc_source_ready);
        end
    end
    if (top_mac_core_tx_crc_ce) begin
        top_mac_core_tx_crc_reg <= top_mac_core_tx_crc_crc_next;
    end
    if (top_mac_core_tx_crc_reset) begin
        top_mac_core_tx_crc_reg <= 32'd4294967295;
    end
    liteethmac_txdatapath_bufferizeendpoints_state <= liteethmac_txdatapath_bufferizeendpoints_next_state;
    if (top_mac_core_tx_crc_crc_packet_liteethmac_clockdomainsrenamer1_next_value_ce0) begin
        top_mac_core_tx_crc_crc_packet <= top_mac_core_tx_crc_crc_packet_liteethmac_clockdomainsrenamer1_next_value0;
    end
    if (top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value_ce1) begin
        top_mac_core_tx_crc_last_be <= top_mac_core_tx_crc_last_be_liteethmac_clockdomainsrenamer1_next_value1;
    end
    if (((~top_mac_core_tx_crc_pipe_valid_source_valid) | top_mac_core_tx_crc_pipe_valid_source_ready)) begin
        top_mac_core_tx_crc_pipe_valid_source_valid <= top_mac_core_tx_crc_pipe_valid_sink_valid;
        top_mac_core_tx_crc_pipe_valid_source_first <= top_mac_core_tx_crc_pipe_valid_sink_first;
        top_mac_core_tx_crc_pipe_valid_source_last <= top_mac_core_tx_crc_pipe_valid_sink_last;
        top_mac_core_tx_crc_pipe_valid_source_payload_data <= top_mac_core_tx_crc_pipe_valid_sink_payload_data;
        top_mac_core_tx_crc_pipe_valid_source_payload_last_be <= top_mac_core_tx_crc_pipe_valid_sink_payload_last_be;
        top_mac_core_tx_crc_pipe_valid_source_payload_error <= top_mac_core_tx_crc_pipe_valid_sink_payload_error;
    end
    liteethmac_txdatapath_liteethmacpreambleinserter_state <= liteethmac_txdatapath_liteethmacpreambleinserter_next_state;
    if (top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value_ce) begin
        top_mac_core_tx_preamble_count <= top_mac_core_tx_preamble_count_liteethmac_clockdomainsrenamer2_next_value;
    end
    liteethmac_txdatapath_liteethmacgap_state <= liteethmac_txdatapath_liteethmacgap_next_state;
    if (top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value_ce) begin
        top_mac_core_tx_gap_counter <= top_mac_core_tx_gap_counter_liteethmac_clockdomainsrenamer3_next_value;
    end
    if (eth_tx_rst) begin
        top_k7_1000basex_pcs_pcstx_encoder3 <= 1'd0;
        top_k7_1000basex_pcs_pcstx_encoder_disp_in <= 1'd0;
        top_k7_1000basex_pcs_pcstx_encoder_code6b_flip <= 1'd0;
        top_k7_1000basex_pcs_pcstx_encoder_code4b_flip <= 1'd0;
        top_k7_1000basex_pcs_pcstx_count0 <= 1'd0;
        top_k7_1000basex_pcs_pcstx_parity <= 1'd0;
        top_k7_1000basex_pcs_pcstx_ctype <= 1'd0;
        top_k7_1000basex_pcs_pcstx_count1 <= 7'd0;
        top_k7_1000basex_pcs_lp_abi_ping_o1 <= 1'd0;
        top_k7_1000basex_pcs_waittimer0_count <= 21'd1250000;
        top_k7_1000basex_pcs_waittimer1_count <= 21'd1250000;
        top_k7_1000basex_pcs_waittimer2_count <= 18'd200000;
        top_k7_1000basex_pcs_checker_count <= 20'd0;
        top_k7_1000basex_pcs_checker_tick <= 1'd0;
        top_k7_1000basex_pcs_checker_error <= 1'd0;
        top_k7_1000basex_buf <= 20'd0;
        top_mac_core_tx_cdc_cdc_readable <= 1'd0;
        top_mac_core_tx_cdc_cdc_graycounter1_q <= 6'd0;
        top_mac_core_tx_cdc_cdc_graycounter1_q_binary <= 6'd0;
        top_mac_core_tx_padding_counter <= 16'd0;
        top_mac_core_tx_crc_reg <= 32'd4294967295;
        top_mac_core_tx_crc_cnt <= 2'd3;
        top_mac_core_tx_crc_pipe_valid_source_valid <= 1'd0;
        top_mac_core_tx_crc_pipe_valid_source_payload_data <= 8'd0;
        top_mac_core_tx_crc_pipe_valid_source_payload_last_be <= 1'd0;
        top_mac_core_tx_crc_pipe_valid_source_payload_error <= 1'd0;
        clockdomainsrenamer0_state <= 3'd0;
        clockdomainsrenamer2_state <= 3'd0;
        liteethmac_txdatapath_liteethmacpaddinginserter_state <= 1'd0;
        liteethmac_txdatapath_bufferizeendpoints_state <= 2'd0;
        liteethmac_txdatapath_liteethmacpreambleinserter_state <= 2'd0;
        liteethmac_txdatapath_liteethmacgap_state <= 1'd0;
    end
    xilinxmultiregimpl00 <= top_k7_1000basex_pcs_lp_abi_ping_toggle_i;
    xilinxmultiregimpl01 <= xilinxmultiregimpl00;
    xilinxmultiregimpl20 <= top_k7_1000basex_pcs_lp_abi_ibuffer;
    xilinxmultiregimpl21 <= xilinxmultiregimpl20;
    xilinxmultiregimpl30 <= top_k7_1000basex_pcs_seen_valid_ci_toggle_i;
    xilinxmultiregimpl31 <= xilinxmultiregimpl30;
    xilinxmultiregimpl40 <= top_k7_1000basex_pcs_rx_config_reg_abi_toggle_i;
    xilinxmultiregimpl41 <= xilinxmultiregimpl40;
    xilinxmultiregimpl50 <= top_k7_1000basex_pcs_rx_config_reg_ack_toggle_i;
    xilinxmultiregimpl51 <= xilinxmultiregimpl50;
    xilinxmultiregimpl150 <= top_mac_core_tx_cdc_cdc_graycounter0_q;
    xilinxmultiregimpl151 <= xilinxmultiregimpl150;
end

always @(posedge eth_tx_half_clk) begin
    top_k7_1000basex_tx_data_half <= top_k7_1000basex_buf;
end

always @(posedge jtag_clk) begin
    top_sync1 <= top_status;
    top_sync2 <= top_sync1;
    if ((top4 & top2)) begin
        top_sr <= top_sync2;
    end else begin
        if ((top4 & top3)) begin
            top_sr <= {top1, top_sr[135:1]};
        end
    end
    if (((top4 & top7) & (top_sr[135:128] == 8'd165))) begin
        top_ctrl <= top_sr[1:0];
    end
end

always @(posedge sys_clk) begin
    if (top_user_port_source_valid) begin
        top_last4 <= {top_last4[23:0], top_user_port_source_payload_data};
        top_nbytes <= (top_nbytes + 1'd1);
        if (top_user_port_source_last) begin
            top_payload <= {top_last4[23:0], top_user_port_source_payload_data};
            top_length <= (top_nbytes + 1'd1);
            top_count <= (top_count + 1'd1);
            top_nbytes <= 1'd0;
        end
    end
    if (((top_arp_rx_sink_sink_valid & top_arp_rx_sink_sink_ready) & top_arp_rx_sink_sink_last)) begin
        top_c_arp_c <= (top_c_arp_c + 1'd1);
    end
    if (((top_ip_rx_sink_sink_valid & top_ip_rx_sink_sink_ready) & top_ip_rx_sink_sink_last)) begin
        top_c_ip_c <= (top_c_ip_c + 1'd1);
    end
    if (((top_rx_sink_sink_valid & top_rx_sink_sink_ready) & top_rx_sink_sink_last)) begin
        top_c_udp_c <= (top_c_udp_c + 1'd1);
    end
    top_k7_1000basex_tx_mmcm_reset0 <= (~top_k7_1000basex_pll_lock);
    if (top_k7_1000basex_rx_reset) begin
        top_k7_1000basex_cdr_locked <= 1'd0;
        top_k7_1000basex_cdr_lock_counter <= 1'd0;
    end else begin
        if ((top_k7_1000basex_cdr_lock_counter != 12'd4000)) begin
            top_k7_1000basex_cdr_lock_counter <= (top_k7_1000basex_cdr_lock_counter + 1'd1);
        end else begin
            top_k7_1000basex_cdr_locked <= 1'd1;
        end
    end
    top_k7_1000basex_rx_mmcm_reset0 <= (~top_k7_1000basex_cdr_locked);
    top_k7_1000basex_gtxtxinit_Xxphaligndone_r <= top_k7_1000basex_gtxtxinit_Xxphaligndone1;
    top_k7_1000basex_gtxtxinit_gtXxreset0 <= top_k7_1000basex_gtxtxinit_gtXxreset1;
    top_k7_1000basex_gtxtxinit_gtXxpd0 <= top_k7_1000basex_gtxtxinit_gtXxpd1;
    top_k7_1000basex_gtxtxinit_Xxdlysreset0 <= top_k7_1000basex_gtxtxinit_Xxdlysreset1;
    top_k7_1000basex_gtxtxinit_Xxuserrdy0 <= top_k7_1000basex_gtxtxinit_Xxuserrdy1;
    gtxtxinit_state <= gtxtxinit_next_state;
    if (top_k7_1000basex_gtxtxinit_reset) begin
        gtxtxinit_state <= 4'd0;
    end
    if (top_k7_1000basex_gtxtxinit_init_delay_wait) begin
        if ((~top_k7_1000basex_gtxtxinit_init_delay_done)) begin
            top_k7_1000basex_gtxtxinit_init_delay_count <= (top_k7_1000basex_gtxtxinit_init_delay_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_gtxtxinit_init_delay_count <= 6'd50;
    end
    if (top_k7_1000basex_gtxtxinit_cdr_lock_timer_wait) begin
        if ((~top_k7_1000basex_gtxtxinit_cdr_lock_timer_done)) begin
            top_k7_1000basex_gtxtxinit_cdr_lock_timer_count <= (top_k7_1000basex_gtxtxinit_cdr_lock_timer_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_gtxtxinit_cdr_lock_timer_count <= 11'd1024;
    end
    if (top_k7_1000basex_gtxtxinit_watchdog_wait) begin
        if ((~top_k7_1000basex_gtxtxinit_watchdog_done)) begin
            top_k7_1000basex_gtxtxinit_watchdog_count <= (top_k7_1000basex_gtxtxinit_watchdog_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_gtxtxinit_watchdog_count <= 17'd100000;
    end
    if (top_k7_1000basex_tx_init_reset) begin
        top_k7_1000basex_gtxtxinit_gtXxreset0 <= 1'd0;
        top_k7_1000basex_gtxtxinit_gtXxpd0 <= 1'd0;
        top_k7_1000basex_gtxtxinit_Xxdlysreset0 <= 1'd0;
        top_k7_1000basex_gtxtxinit_Xxuserrdy0 <= 1'd0;
        top_k7_1000basex_gtxtxinit_Xxphaligndone_r <= 1'd1;
        top_k7_1000basex_gtxtxinit_init_delay_count <= 6'd50;
        top_k7_1000basex_gtxtxinit_cdr_lock_timer_count <= 11'd1024;
        top_k7_1000basex_gtxtxinit_watchdog_count <= 17'd100000;
        gtxtxinit_state <= 4'd0;
    end
    top_k7_1000basex_gtxrxinit_Xxphaligndone_r <= top_k7_1000basex_gtxrxinit_Xxphaligndone1;
    top_k7_1000basex_gtxrxinit_gtXxreset0 <= top_k7_1000basex_gtxrxinit_gtXxreset1;
    top_k7_1000basex_gtxrxinit_gtXxpd0 <= top_k7_1000basex_gtxrxinit_gtXxpd1;
    top_k7_1000basex_gtxrxinit_Xxdlysreset0 <= top_k7_1000basex_gtxrxinit_Xxdlysreset1;
    top_k7_1000basex_gtxrxinit_Xxuserrdy0 <= top_k7_1000basex_gtxrxinit_Xxuserrdy1;
    gtxrxinit_state <= gtxrxinit_next_state;
    if (top_k7_1000basex_gtxrxinit_reset) begin
        gtxrxinit_state <= 4'd0;
    end
    if (top_k7_1000basex_gtxrxinit_init_delay_wait) begin
        if ((~top_k7_1000basex_gtxrxinit_init_delay_done)) begin
            top_k7_1000basex_gtxrxinit_init_delay_count <= (top_k7_1000basex_gtxrxinit_init_delay_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_gtxrxinit_init_delay_count <= 6'd50;
    end
    if (top_k7_1000basex_gtxrxinit_cdr_lock_timer_wait) begin
        if ((~top_k7_1000basex_gtxrxinit_cdr_lock_timer_done)) begin
            top_k7_1000basex_gtxrxinit_cdr_lock_timer_count <= (top_k7_1000basex_gtxrxinit_cdr_lock_timer_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_gtxrxinit_cdr_lock_timer_count <= 11'd1024;
    end
    if (top_k7_1000basex_gtxrxinit_watchdog_wait) begin
        if ((~top_k7_1000basex_gtxrxinit_watchdog_done)) begin
            top_k7_1000basex_gtxrxinit_watchdog_count <= (top_k7_1000basex_gtxrxinit_watchdog_count - 1'd1);
        end
    end else begin
        top_k7_1000basex_gtxrxinit_watchdog_count <= 17'd100000;
    end
    if (top_k7_1000basex_rx_init_reset) begin
        top_k7_1000basex_gtxrxinit_gtXxreset0 <= 1'd0;
        top_k7_1000basex_gtxrxinit_gtXxpd0 <= 1'd0;
        top_k7_1000basex_gtxrxinit_Xxdlysreset0 <= 1'd0;
        top_k7_1000basex_gtxrxinit_Xxuserrdy0 <= 1'd0;
        top_k7_1000basex_gtxrxinit_Xxphaligndone_r <= 1'd1;
        top_k7_1000basex_gtxrxinit_init_delay_count <= 6'd50;
        top_k7_1000basex_gtxrxinit_cdr_lock_timer_count <= 11'd1024;
        top_k7_1000basex_gtxrxinit_watchdog_count <= 17'd100000;
        gtxrxinit_state <= 4'd0;
    end
    top_k7_1000basex_toggle_o_r <= top_k7_1000basex_toggle_o;
    top_mac_core_tx_cdc_cdc_graycounter0_q_binary <= top_mac_core_tx_cdc_cdc_graycounter0_q_next_binary;
    top_mac_core_tx_cdc_cdc_graycounter0_q <= top_mac_core_tx_cdc_cdc_graycounter0_q_next;
    if (top_mac_core_pulsesynchronizer0_o) begin
        top_mac_core_preamble_errors_status <= (top_mac_core_preamble_errors_status + 1'd1);
    end
    if (top_mac_core_pulsesynchronizer1_o) begin
        top_mac_core_crc_errors_status <= (top_mac_core_crc_errors_status + 1'd1);
    end
    top_mac_core_pulsesynchronizer0_toggle_o_r <= top_mac_core_pulsesynchronizer0_toggle_o;
    top_mac_core_pulsesynchronizer1_toggle_o_r <= top_mac_core_pulsesynchronizer1_toggle_o;
    if ((top_mac_core_cdc_re | (~top_mac_core_cdc_readable))) begin
        top_mac_core_cdc_dout <= top_mac_core_cdc_asyncfifo_dout;
        top_mac_core_cdc_readable <= top_mac_core_cdc_asyncfifo_readable;
    end
    top_mac_core_cdc_graycounter1_q_binary <= top_mac_core_cdc_graycounter1_q_next_binary;
    top_mac_core_cdc_graycounter1_q <= top_mac_core_cdc_graycounter1_q_next;
    case (liteethmac_grant)
        1'd0: begin
            if ((~liteethmac_request[0])) begin
                if (liteethmac_request[1]) begin
                    liteethmac_grant <= 1'd1;
                end
            end
        end
        1'd1: begin
            if ((~liteethmac_request[1])) begin
                if (liteethmac_request[0]) begin
                    liteethmac_grant <= 1'd0;
                end
            end
        end
    endcase
    liteethmac_status0_ongoing1 <= liteethmac_status0_ongoing0;
    if (liteethmac_status0_last) begin
        liteethmac_status0_first <= 1'd1;
    end else begin
        if ((top_arp_mac_port_sink_valid & top_arp_mac_port_sink_ready)) begin
            liteethmac_status0_first <= 1'd0;
        end
    end
    liteethmac_status1_ongoing1 <= liteethmac_status1_ongoing0;
    if (liteethmac_status1_last) begin
        liteethmac_status1_first <= 1'd1;
    end else begin
        if ((top_ip_mac_port_sink_valid & top_ip_mac_port_sink_ready)) begin
            liteethmac_status1_first <= 1'd0;
        end
    end
    if (liteethmac_first) begin
        liteethmac_sel_ongoing <= liteethmac_sel0;
    end
    liteethmac_ongoing1 <= liteethmac_ongoing0;
    if (liteethmac_last) begin
        liteethmac_first <= 1'd1;
    end else begin
        if ((top_mac_crossbar_sink_valid & top_mac_crossbar_sink_ready)) begin
            liteethmac_first <= 1'd0;
        end
    end
    if (top_mac_packetizer_sr_load) begin
        top_mac_packetizer_sr <= top_mac_packetizer_header;
    end
    if (top_mac_packetizer_sr_shift) begin
        top_mac_packetizer_sr <= top_mac_packetizer_sr[111:8];
    end
    liteethmac_fsm0_state0 <= liteethmac_fsm0_next_state0;
    if (top_mac_packetizer_count_liteethmac_fsm0_next_value_ce0) begin
        top_mac_packetizer_count <= top_mac_packetizer_count_liteethmac_fsm0_next_value0;
    end
    if (top_mac_packetizer_fsm_from_idle_liteethmac_fsm0_next_value_ce1) begin
        top_mac_packetizer_fsm_from_idle <= top_mac_packetizer_fsm_from_idle_liteethmac_fsm0_next_value1;
    end
    liteethmac_fsm1_state0 <= liteethmac_fsm1_next_state0;
    if (top_mac_packetizer_delayed_last_be_liteethmac_fsm1_next_value_ce0) begin
        top_mac_packetizer_delayed_last_be <= top_mac_packetizer_delayed_last_be_liteethmac_fsm1_next_value0;
    end
    if (top_mac_depacketizer_sr_shift) begin
        top_mac_depacketizer_sr <= {top_mac_depacketizer_sink_payload_data, top_mac_depacketizer_sr[111:8]};
    end
    if (top_mac_depacketizer_sr_shift_leftover) begin
        top_mac_depacketizer_sr <= {top_mac_depacketizer_sink_payload_data, top_mac_depacketizer_sr[111:0]};
    end
    top_mac_depacketizer_was_in_copy <= top_mac_depacketizer_is_in_copy;
    liteethmac_fsm0_state1 <= liteethmac_fsm0_next_state1;
    if (top_mac_depacketizer_count_liteethmac_fsm0_next_value_ce2) begin
        top_mac_depacketizer_count <= top_mac_depacketizer_count_liteethmac_fsm0_next_value2;
    end
    if (top_mac_depacketizer_fsm_from_idle_liteethmac_fsm0_next_value_ce3) begin
        top_mac_depacketizer_fsm_from_idle <= top_mac_depacketizer_fsm_from_idle_liteethmac_fsm0_next_value3;
    end
    liteethmac_fsm1_state1 <= liteethmac_fsm1_next_state1;
    if (top_mac_depacketizer_delayed_last_be_liteethmac_fsm1_next_value_ce1) begin
        top_mac_depacketizer_delayed_last_be <= top_mac_depacketizer_delayed_last_be_liteethmac_fsm1_next_value1;
    end
    if (top_arp_tx_packetizer_sr_load) begin
        top_arp_tx_packetizer_sr <= top_arp_tx_packetizer_header;
    end
    if (top_arp_tx_packetizer_sr_shift) begin
        top_arp_tx_packetizer_sr <= top_arp_tx_packetizer_sr[223:8];
    end
    liteetharptx_fsm0_state <= liteetharptx_fsm0_next_state;
    if (top_arp_tx_packetizer_count_liteetharp_fsm0_next_value_ce0) begin
        top_arp_tx_packetizer_count <= top_arp_tx_packetizer_count_liteetharp_fsm0_next_value0;
    end
    if (top_arp_tx_packetizer_fsm_from_idle_liteetharp_fsm0_next_value_ce1) begin
        top_arp_tx_packetizer_fsm_from_idle <= top_arp_tx_packetizer_fsm_from_idle_liteetharp_fsm0_next_value1;
    end
    liteetharptx_fsm1_state <= liteetharptx_fsm1_next_state;
    if (top_arp_tx_packetizer_delayed_last_be_liteetharp_fsm1_next_value_ce0) begin
        top_arp_tx_packetizer_delayed_last_be <= top_arp_tx_packetizer_delayed_last_be_liteetharp_fsm1_next_value0;
    end
    liteetharptx_state <= liteetharptx_next_state;
    if (top_arp_tx_counter_liteetharp_next_value_ce) begin
        top_arp_tx_counter <= top_arp_tx_counter_liteetharp_next_value;
    end
    top_arp_rx_valid <= (((((top_arp_rx_depacketizer_source_valid & (top_arp_rx_depacketizer_source_param_hwtype == 1'd1)) & (top_arp_rx_depacketizer_source_param_proto == 12'd2048)) & (top_arp_rx_depacketizer_source_param_hwsize == 3'd6)) & (top_arp_rx_depacketizer_source_param_protosize == 3'd4)) & (top_arp_rx_depacketizer_source_param_target_ip == 28'd167772360));
    if (top_arp_rx_depacketizer_sr_shift) begin
        top_arp_rx_depacketizer_sr <= {top_arp_rx_depacketizer_sink_payload_data, top_arp_rx_depacketizer_sr[223:8]};
    end
    if (top_arp_rx_depacketizer_sr_shift_leftover) begin
        top_arp_rx_depacketizer_sr <= {top_arp_rx_depacketizer_sink_payload_data, top_arp_rx_depacketizer_sr[223:0]};
    end
    top_arp_rx_depacketizer_was_in_copy <= top_arp_rx_depacketizer_is_in_copy;
    liteetharprx_fsm0_state <= liteetharprx_fsm0_next_state;
    if (top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value_ce2) begin
        top_arp_rx_depacketizer_count <= top_arp_rx_depacketizer_count_liteetharp_fsm0_next_value2;
    end
    if (top_arp_rx_depacketizer_fsm_from_idle_liteetharp_fsm0_next_value_ce3) begin
        top_arp_rx_depacketizer_fsm_from_idle <= top_arp_rx_depacketizer_fsm_from_idle_liteetharp_fsm0_next_value3;
    end
    liteetharprx_fsm1_state <= liteetharprx_fsm1_next_state;
    if (top_arp_rx_depacketizer_delayed_last_be_liteetharp_fsm1_next_value_ce1) begin
        top_arp_rx_depacketizer_delayed_last_be <= top_arp_rx_depacketizer_delayed_last_be_liteetharp_fsm1_next_value1;
    end
    liteetharprx_state <= liteetharprx_next_state;
    if (top_arp_table_request_timer_wait) begin
        if ((~top_arp_table_request_timer_done)) begin
            top_arp_table_request_timer_count <= (top_arp_table_request_timer_count - 1'd1);
        end
    end else begin
        top_arp_table_request_timer_count <= 24'd10000000;
    end
    if (top_arp_table_cache_wait) begin
        if ((~top_arp_table_cache_done)) begin
            top_arp_table_cache_count <= (top_arp_table_cache_count - 1'd1);
        end
    end else begin
        top_arp_table_cache_count <= 27'd100000000;
    end
    liteetharpcache_state <= liteetharpcache_next_state;
    if (top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value_ce0) begin
        top_arp_table_cache_update_count <= top_arp_table_cache_update_count_liteetharp_liteetharpcache_next_value0;
    end
    if (top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value_ce1) begin
        top_arp_table_cache_search_count <= top_arp_table_cache_search_count_liteetharp_liteetharpcache_next_value1;
    end
    if (top_arp_table_cache_error_liteetharp_liteetharpcache_next_value_ce2) begin
        top_arp_table_cache_error <= top_arp_table_cache_error_liteetharp_liteetharpcache_next_value2;
    end
    fsm_state <= fsm_next_state;
    if (top_arp_table_request_pending_liteetharp_fsm_next_value_ce0) begin
        top_arp_table_request_pending <= top_arp_table_request_pending_liteetharp_fsm_next_value0;
    end
    if (top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value_ce1) begin
        top_arp_table_response_response_payload_mac_address <= top_arp_table_response_response_payload_mac_address_liteetharp_fsm_next_value1;
    end
    if (top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value_ce2) begin
        top_arp_table_response_response_payload_failed <= top_arp_table_response_response_payload_failed_liteetharp_fsm_next_value2;
    end
    if (top_arp_table_request_counter_liteetharp_fsm_next_value_ce3) begin
        top_arp_table_request_counter <= top_arp_table_request_counter_liteetharp_fsm_next_value3;
    end
    if (top_arp_table_request_ip_address_liteetharp_fsm_next_value_ce4) begin
        top_arp_table_request_ip_address <= top_arp_table_request_ip_address_liteetharp_fsm_next_value4;
    end
    if (((~top_ip_tx_pipe_valid_source_valid) | top_ip_tx_pipe_valid_source_ready)) begin
        top_ip_tx_pipe_valid_source_valid <= top_ip_tx_pipe_valid_sink_valid;
        top_ip_tx_pipe_valid_source_first <= top_ip_tx_pipe_valid_sink_first;
        top_ip_tx_pipe_valid_source_last <= top_ip_tx_pipe_valid_sink_last;
        top_ip_tx_pipe_valid_source_payload_data <= top_ip_tx_pipe_valid_sink_payload_data;
        top_ip_tx_pipe_valid_source_payload_last_be <= top_ip_tx_pipe_valid_sink_payload_last_be;
        top_ip_tx_pipe_valid_source_payload_error <= top_ip_tx_pipe_valid_sink_payload_error;
        top_ip_tx_pipe_valid_source_param_length <= top_ip_tx_pipe_valid_sink_param_length;
        top_ip_tx_pipe_valid_source_param_protocol <= top_ip_tx_pipe_valid_sink_param_protocol;
        top_ip_tx_pipe_valid_source_param_ip_address <= top_ip_tx_pipe_valid_sink_param_ip_address;
    end
    if (top_ip_tx_ce) begin
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next0 <= {top_ip_tx_liteethipv4checksum0, (top_ip_tx_liteethipv4checksum_s_next0[15:0] + top_ip_tx_liteethipv4checksum_s_next0[16])};
        end
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next1 <= {top_ip_tx_liteethipv4checksum1, (top_ip_tx_liteethipv4checksum_s_next1[15:0] + top_ip_tx_liteethipv4checksum_s_next1[16])};
        end
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next2 <= {top_ip_tx_liteethipv4checksum2, (top_ip_tx_liteethipv4checksum_s_next2[15:0] + top_ip_tx_liteethipv4checksum_s_next2[16])};
        end
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next3 <= {top_ip_tx_liteethipv4checksum3, (top_ip_tx_liteethipv4checksum_s_next3[15:0] + top_ip_tx_liteethipv4checksum_s_next3[16])};
        end
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next4 <= {top_ip_tx_liteethipv4checksum4, (top_ip_tx_liteethipv4checksum_s_next4[15:0] + top_ip_tx_liteethipv4checksum_s_next4[16])};
        end
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next5 <= {top_ip_tx_liteethipv4checksum5, (top_ip_tx_liteethipv4checksum_s_next5[15:0] + top_ip_tx_liteethipv4checksum_s_next5[16])};
        end
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next6 <= {top_ip_tx_liteethipv4checksum6, (top_ip_tx_liteethipv4checksum_s_next6[15:0] + top_ip_tx_liteethipv4checksum_s_next6[16])};
        end
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next7 <= {top_ip_tx_liteethipv4checksum7, (top_ip_tx_liteethipv4checksum_s_next7[15:0] + top_ip_tx_liteethipv4checksum_s_next7[16])};
        end
        if ((~top_ip_tx_liteethipv4checksum_done)) begin
            top_ip_tx_liteethipv4checksum_r_next8 <= {top_ip_tx_liteethipv4checksum8, (top_ip_tx_liteethipv4checksum_s_next8[15:0] + top_ip_tx_liteethipv4checksum_s_next8[16])};
        end
        if (top_ip_tx_liteethipv4checksum_counter_ce) begin
            top_ip_tx_liteethipv4checksum_counter <= (top_ip_tx_liteethipv4checksum_counter + 1'd1);
        end
    end
    if (top_ip_tx_reset) begin
        top_ip_tx_liteethipv4checksum_counter <= 4'd0;
    end
    if (top_ip_tx_packetizer_sr_load) begin
        top_ip_tx_packetizer_sr <= top_ip_tx_packetizer_header;
    end
    if (top_ip_tx_packetizer_sr_shift) begin
        top_ip_tx_packetizer_sr <= top_ip_tx_packetizer_sr[159:8];
    end
    liteethip_liteethiptx_fsm0_state <= liteethip_liteethiptx_fsm0_next_state;
    if (top_ip_tx_packetizer_count_liteethip_fsm0_next_value_ce0) begin
        top_ip_tx_packetizer_count <= top_ip_tx_packetizer_count_liteethip_fsm0_next_value0;
    end
    if (top_ip_tx_packetizer_fsm_from_idle_liteethip_fsm0_next_value_ce1) begin
        top_ip_tx_packetizer_fsm_from_idle <= top_ip_tx_packetizer_fsm_from_idle_liteethip_fsm0_next_value1;
    end
    liteethip_liteethiptx_fsm1_state <= liteethip_liteethiptx_fsm1_next_state;
    if (top_ip_tx_packetizer_delayed_last_be_liteethip_fsm1_next_value_ce0) begin
        top_ip_tx_packetizer_delayed_last_be <= top_ip_tx_packetizer_delayed_last_be_liteethip_fsm1_next_value0;
    end
    liteethip_liteethiptx_state <= liteethip_liteethiptx_next_state;
    if (top_ip_tx_target_mac_liteethip_next_value_ce) begin
        top_ip_tx_target_mac <= top_ip_tx_target_mac_liteethip_next_value;
    end
    if (top_ip_rx_depacketizer_sr_shift) begin
        top_ip_rx_depacketizer_sr <= {top_ip_rx_depacketizer_sink_payload_data, top_ip_rx_depacketizer_sr[159:8]};
    end
    if (top_ip_rx_depacketizer_sr_shift_leftover) begin
        top_ip_rx_depacketizer_sr <= {top_ip_rx_depacketizer_sink_payload_data, top_ip_rx_depacketizer_sr[159:0]};
    end
    top_ip_rx_depacketizer_was_in_copy <= top_ip_rx_depacketizer_is_in_copy;
    liteethip_liteethiprx_fsm0_state <= liteethip_liteethiprx_fsm0_next_state;
    if (top_ip_rx_depacketizer_count_liteethip_fsm0_next_value_ce2) begin
        top_ip_rx_depacketizer_count <= top_ip_rx_depacketizer_count_liteethip_fsm0_next_value2;
    end
    if (top_ip_rx_depacketizer_fsm_from_idle_liteethip_fsm0_next_value_ce3) begin
        top_ip_rx_depacketizer_fsm_from_idle <= top_ip_rx_depacketizer_fsm_from_idle_liteethip_fsm0_next_value3;
    end
    liteethip_liteethiprx_fsm1_state <= liteethip_liteethiprx_fsm1_next_state;
    if (top_ip_rx_depacketizer_delayed_last_be_liteethip_fsm1_next_value_ce1) begin
        top_ip_rx_depacketizer_delayed_last_be <= top_ip_rx_depacketizer_delayed_last_be_liteethip_fsm1_next_value1;
    end
    if (top_ip_rx_ce) begin
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next0 <= {top_ip_rx_liteethipv4checksum0, (top_ip_rx_liteethipv4checksum_s_next0[15:0] + top_ip_rx_liteethipv4checksum_s_next0[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next1 <= {top_ip_rx_liteethipv4checksum1, (top_ip_rx_liteethipv4checksum_s_next1[15:0] + top_ip_rx_liteethipv4checksum_s_next1[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next2 <= {top_ip_rx_liteethipv4checksum2, (top_ip_rx_liteethipv4checksum_s_next2[15:0] + top_ip_rx_liteethipv4checksum_s_next2[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next3 <= {top_ip_rx_liteethipv4checksum3, (top_ip_rx_liteethipv4checksum_s_next3[15:0] + top_ip_rx_liteethipv4checksum_s_next3[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next4 <= {top_ip_rx_liteethipv4checksum4, (top_ip_rx_liteethipv4checksum_s_next4[15:0] + top_ip_rx_liteethipv4checksum_s_next4[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next5 <= {top_ip_rx_liteethipv4checksum5, (top_ip_rx_liteethipv4checksum_s_next5[15:0] + top_ip_rx_liteethipv4checksum_s_next5[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next6 <= {top_ip_rx_liteethipv4checksum6, (top_ip_rx_liteethipv4checksum_s_next6[15:0] + top_ip_rx_liteethipv4checksum_s_next6[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next7 <= {top_ip_rx_liteethipv4checksum7, (top_ip_rx_liteethipv4checksum_s_next7[15:0] + top_ip_rx_liteethipv4checksum_s_next7[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next8 <= {top_ip_rx_liteethipv4checksum8, (top_ip_rx_liteethipv4checksum_s_next8[15:0] + top_ip_rx_liteethipv4checksum_s_next8[16])};
        end
        if ((~top_ip_rx_liteethipv4checksum_done)) begin
            top_ip_rx_liteethipv4checksum_r_next9 <= {top_ip_rx_liteethipv4checksum9, (top_ip_rx_liteethipv4checksum_s_next9[15:0] + top_ip_rx_liteethipv4checksum_s_next9[16])};
        end
        if (top_ip_rx_liteethipv4checksum_counter_ce) begin
            top_ip_rx_liteethipv4checksum_counter <= (top_ip_rx_liteethipv4checksum_counter + 1'd1);
        end
    end
    if (top_ip_rx_reset) begin
        top_ip_rx_liteethipv4checksum_counter <= 4'd0;
    end
    liteethip_liteethiprx_state <= liteethip_liteethiprx_next_state;
    case (liteethip_grant)
        1'd0: begin
            if ((~liteethip_request[0])) begin
                if (liteethip_request[1]) begin
                    liteethip_grant <= 1'd1;
                end
            end
        end
        1'd1: begin
            if ((~liteethip_request[1])) begin
                if (liteethip_request[0]) begin
                    liteethip_grant <= 1'd0;
                end
            end
        end
    endcase
    liteethip_status0_ongoing1 <= liteethip_status0_ongoing0;
    if (liteethip_status0_last) begin
        liteethip_status0_first <= 1'd1;
    end else begin
        if ((top_icmp_ip_port_sink_valid & top_icmp_ip_port_sink_ready)) begin
            liteethip_status0_first <= 1'd0;
        end
    end
    liteethip_status1_ongoing1 <= liteethip_status1_ongoing0;
    if (liteethip_status1_last) begin
        liteethip_status1_first <= 1'd1;
    end else begin
        if ((top_ip_port_sink_valid & top_ip_port_sink_ready)) begin
            liteethip_status1_first <= 1'd0;
        end
    end
    if (liteethip_first) begin
        liteethip_sel_ongoing <= liteethip_sel0;
    end
    liteethip_ongoing1 <= liteethip_ongoing0;
    if (liteethip_last) begin
        liteethip_first <= 1'd1;
    end else begin
        if ((top_ip_crossbar_sink_valid & top_ip_crossbar_sink_ready)) begin
            liteethip_first <= 1'd0;
        end
    end
    if (top_icmp_tx_packetizer_sr_load) begin
        top_icmp_tx_packetizer_sr <= top_icmp_tx_packetizer_header;
    end
    if (top_icmp_tx_packetizer_sr_shift) begin
        top_icmp_tx_packetizer_sr <= top_icmp_tx_packetizer_sr[63:8];
    end
    liteethicmptx_fsm0_state <= liteethicmptx_fsm0_next_state;
    if (top_icmp_tx_packetizer_count_fsm0_next_value_ce0) begin
        top_icmp_tx_packetizer_count <= top_icmp_tx_packetizer_count_fsm0_next_value0;
    end
    if (top_icmp_tx_packetizer_fsm_from_idle_fsm0_next_value_ce1) begin
        top_icmp_tx_packetizer_fsm_from_idle <= top_icmp_tx_packetizer_fsm_from_idle_fsm0_next_value1;
    end
    liteethicmptx_fsm1_state <= liteethicmptx_fsm1_next_state;
    if (top_icmp_tx_packetizer_delayed_last_be_fsm1_next_value_ce0) begin
        top_icmp_tx_packetizer_delayed_last_be <= top_icmp_tx_packetizer_delayed_last_be_fsm1_next_value0;
    end
    liteethicmptx_state <= liteethicmptx_next_state;
    if (top_icmp_rx_depacketizer_sr_shift) begin
        top_icmp_rx_depacketizer_sr <= {top_icmp_rx_depacketizer_sink_payload_data, top_icmp_rx_depacketizer_sr[63:8]};
    end
    if (top_icmp_rx_depacketizer_sr_shift_leftover) begin
        top_icmp_rx_depacketizer_sr <= {top_icmp_rx_depacketizer_sink_payload_data, top_icmp_rx_depacketizer_sr[63:0]};
    end
    top_icmp_rx_depacketizer_was_in_copy <= top_icmp_rx_depacketizer_is_in_copy;
    liteethicmprx_fsm0_state <= liteethicmprx_fsm0_next_state;
    if (top_icmp_rx_depacketizer_count_fsm0_next_value_ce2) begin
        top_icmp_rx_depacketizer_count <= top_icmp_rx_depacketizer_count_fsm0_next_value2;
    end
    if (top_icmp_rx_depacketizer_fsm_from_idle_fsm0_next_value_ce3) begin
        top_icmp_rx_depacketizer_fsm_from_idle <= top_icmp_rx_depacketizer_fsm_from_idle_fsm0_next_value3;
    end
    liteethicmprx_fsm1_state <= liteethicmprx_fsm1_next_state;
    if (top_icmp_rx_depacketizer_delayed_last_be_fsm1_next_value_ce1) begin
        top_icmp_rx_depacketizer_delayed_last_be <= top_icmp_rx_depacketizer_delayed_last_be_fsm1_next_value1;
    end
    liteethicmprx_state <= liteethicmprx_next_state;
    if (top_icmp_echo_payload_fifo_syncfifo_re) begin
        top_icmp_echo_payload_fifo_readable <= 1'd1;
    end else begin
        if (top_icmp_echo_payload_fifo_re) begin
            top_icmp_echo_payload_fifo_readable <= 1'd0;
        end
    end
    if (((top_icmp_echo_payload_fifo_syncfifo_we & top_icmp_echo_payload_fifo_syncfifo_writable) & (~top_icmp_echo_payload_fifo_replace))) begin
        top_icmp_echo_payload_fifo_produce <= (top_icmp_echo_payload_fifo_produce + 1'd1);
    end
    if (top_icmp_echo_payload_fifo_do_read) begin
        top_icmp_echo_payload_fifo_consume <= (top_icmp_echo_payload_fifo_consume + 1'd1);
    end
    if (((top_icmp_echo_payload_fifo_syncfifo_we & top_icmp_echo_payload_fifo_syncfifo_writable) & (~top_icmp_echo_payload_fifo_replace))) begin
        if ((~top_icmp_echo_payload_fifo_do_read)) begin
            top_icmp_echo_payload_fifo_level0 <= (top_icmp_echo_payload_fifo_level0 + 1'd1);
        end
    end else begin
        if (top_icmp_echo_payload_fifo_do_read) begin
            top_icmp_echo_payload_fifo_level0 <= (top_icmp_echo_payload_fifo_level0 - 1'd1);
        end
    end
    if (top_icmp_echo_param_fifo_syncfifo_re) begin
        top_icmp_echo_param_fifo_readable <= 1'd1;
    end else begin
        if (top_icmp_echo_param_fifo_re) begin
            top_icmp_echo_param_fifo_readable <= 1'd0;
        end
    end
    if (((top_icmp_echo_param_fifo_syncfifo_we & top_icmp_echo_param_fifo_syncfifo_writable) & (~top_icmp_echo_param_fifo_replace))) begin
        top_icmp_echo_param_fifo_produce <= (top_icmp_echo_param_fifo_produce + 1'd1);
    end
    if (top_icmp_echo_param_fifo_do_read) begin
        top_icmp_echo_param_fifo_consume <= (top_icmp_echo_param_fifo_consume + 1'd1);
    end
    if (((top_icmp_echo_param_fifo_syncfifo_we & top_icmp_echo_param_fifo_syncfifo_writable) & (~top_icmp_echo_param_fifo_replace))) begin
        if ((~top_icmp_echo_param_fifo_do_read)) begin
            top_icmp_echo_param_fifo_level0 <= (top_icmp_echo_param_fifo_level0 + 1'd1);
        end
    end else begin
        if (top_icmp_echo_param_fifo_do_read) begin
            top_icmp_echo_param_fifo_level0 <= (top_icmp_echo_param_fifo_level0 - 1'd1);
        end
    end
    if (top_tx_packetizer_sr_load) begin
        top_tx_packetizer_sr <= top_tx_packetizer_header;
    end
    if (top_tx_packetizer_sr_shift) begin
        top_tx_packetizer_sr <= top_tx_packetizer_sr[63:8];
    end
    liteethudp_liteethudptx_fsm0_state <= liteethudp_liteethudptx_fsm0_next_state;
    if (top_tx_packetizer_count_liteethudp_fsm0_next_value_ce0) begin
        top_tx_packetizer_count <= top_tx_packetizer_count_liteethudp_fsm0_next_value0;
    end
    if (top_tx_packetizer_fsm_from_idle_liteethudp_fsm0_next_value_ce1) begin
        top_tx_packetizer_fsm_from_idle <= top_tx_packetizer_fsm_from_idle_liteethudp_fsm0_next_value1;
    end
    liteethudp_liteethudptx_fsm1_state <= liteethudp_liteethudptx_fsm1_next_state;
    if (top_tx_packetizer_delayed_last_be_liteethudp_fsm1_next_value_ce0) begin
        top_tx_packetizer_delayed_last_be <= top_tx_packetizer_delayed_last_be_liteethudp_fsm1_next_value0;
    end
    liteethudp_liteethudptx_state <= liteethudp_liteethudptx_next_state;
    if (top_rx_depacketizer_sr_shift) begin
        top_rx_depacketizer_sr <= {top_rx_depacketizer_sink_payload_data, top_rx_depacketizer_sr[63:8]};
    end
    if (top_rx_depacketizer_sr_shift_leftover) begin
        top_rx_depacketizer_sr <= {top_rx_depacketizer_sink_payload_data, top_rx_depacketizer_sr[63:0]};
    end
    top_rx_depacketizer_was_in_copy <= top_rx_depacketizer_is_in_copy;
    liteethudp_liteethudprx_fsm0_state <= liteethudp_liteethudprx_fsm0_next_state;
    if (top_rx_depacketizer_count_liteethudp_fsm0_next_value_ce2) begin
        top_rx_depacketizer_count <= top_rx_depacketizer_count_liteethudp_fsm0_next_value2;
    end
    if (top_rx_depacketizer_fsm_from_idle_liteethudp_fsm0_next_value_ce3) begin
        top_rx_depacketizer_fsm_from_idle <= top_rx_depacketizer_fsm_from_idle_liteethudp_fsm0_next_value3;
    end
    liteethudp_liteethudprx_fsm1_state <= liteethudp_liteethudprx_fsm1_next_state;
    if (top_rx_depacketizer_delayed_last_be_liteethudp_fsm1_next_value_ce1) begin
        top_rx_depacketizer_delayed_last_be <= top_rx_depacketizer_delayed_last_be_liteethudp_fsm1_next_value1;
    end
    liteethudp_liteethudprx_state <= liteethudp_liteethudprx_next_state;
    if (top_rx_count_liteethudp_next_value_ce) begin
        top_rx_count <= top_rx_count_liteethudp_next_value;
    end
    if (liteethudp_first) begin
        liteethudp_sel_ongoing <= liteethudp_sel0;
    end
    liteethudp_ongoing1 <= liteethudp_ongoing0;
    if (liteethudp_last) begin
        liteethudp_first <= 1'd1;
    end else begin
        if ((top_crossbar_sink_valid & top_crossbar_sink_ready)) begin
            liteethudp_first <= 1'd0;
        end
    end
    if (sys_rst) begin
        top_k7_1000basex_tx_mmcm_reset0 <= 1'd1;
        top_k7_1000basex_rx_mmcm_reset0 <= 1'd1;
        top_k7_1000basex_gtxtxinit_gtXxreset0 <= 1'd0;
        top_k7_1000basex_gtxtxinit_gtXxpd0 <= 1'd0;
        top_k7_1000basex_gtxtxinit_Xxdlysreset0 <= 1'd0;
        top_k7_1000basex_gtxtxinit_Xxuserrdy0 <= 1'd0;
        top_k7_1000basex_gtxtxinit_Xxphaligndone_r <= 1'd1;
        top_k7_1000basex_gtxtxinit_init_delay_count <= 6'd50;
        top_k7_1000basex_gtxtxinit_cdr_lock_timer_count <= 11'd1024;
        top_k7_1000basex_gtxtxinit_watchdog_count <= 17'd100000;
        top_k7_1000basex_gtxrxinit_gtXxreset0 <= 1'd0;
        top_k7_1000basex_gtxrxinit_gtXxpd0 <= 1'd0;
        top_k7_1000basex_gtxrxinit_Xxdlysreset0 <= 1'd0;
        top_k7_1000basex_gtxrxinit_Xxuserrdy0 <= 1'd0;
        top_k7_1000basex_gtxrxinit_Xxphaligndone_r <= 1'd1;
        top_k7_1000basex_gtxrxinit_init_delay_count <= 6'd50;
        top_k7_1000basex_gtxrxinit_cdr_lock_timer_count <= 11'd1024;
        top_k7_1000basex_gtxrxinit_watchdog_count <= 17'd100000;
        top_k7_1000basex_cdr_lock_counter <= 12'd0;
        top_k7_1000basex_cdr_locked <= 1'd0;
        top_mac_core_tx_cdc_cdc_graycounter0_q <= 6'd0;
        top_mac_core_tx_cdc_cdc_graycounter0_q_binary <= 6'd0;
        top_mac_core_preamble_errors_status <= 32'd0;
        top_mac_core_crc_errors_status <= 32'd0;
        top_mac_core_cdc_readable <= 1'd0;
        top_mac_core_cdc_graycounter1_q <= 6'd0;
        top_mac_core_cdc_graycounter1_q_binary <= 6'd0;
        top_mac_packetizer_count <= 4'd0;
        top_mac_packetizer_fsm_from_idle <= 1'd0;
        top_mac_packetizer_delayed_last_be <= 1'd0;
        top_mac_depacketizer_count <= 4'd0;
        top_mac_depacketizer_fsm_from_idle <= 1'd0;
        top_mac_depacketizer_delayed_last_be <= 1'd0;
        top_mac_depacketizer_was_in_copy <= 1'd0;
        top_arp_tx_packetizer_count <= 5'd0;
        top_arp_tx_packetizer_fsm_from_idle <= 1'd0;
        top_arp_tx_packetizer_delayed_last_be <= 1'd0;
        top_arp_rx_depacketizer_count <= 5'd0;
        top_arp_rx_depacketizer_fsm_from_idle <= 1'd0;
        top_arp_rx_depacketizer_delayed_last_be <= 1'd0;
        top_arp_rx_depacketizer_was_in_copy <= 1'd0;
        top_arp_table_response_response_payload_failed <= 1'd0;
        top_arp_table_response_response_payload_mac_address <= 48'd0;
        top_arp_table_request_pending <= 1'd0;
        top_arp_table_request_counter <= 3'd0;
        top_arp_table_request_timer_count <= 24'd10000000;
        top_arp_table_cache_update_count <= 1'd0;
        top_arp_table_cache_search_count <= 1'd0;
        top_arp_table_cache_error <= 1'd0;
        top_arp_table_cache_count <= 27'd100000000;
        top_ip_tx_pipe_valid_source_valid <= 1'd0;
        top_ip_tx_pipe_valid_source_payload_data <= 8'd0;
        top_ip_tx_pipe_valid_source_payload_last_be <= 1'd0;
        top_ip_tx_pipe_valid_source_payload_error <= 1'd0;
        top_ip_tx_liteethipv4checksum_counter <= 4'd0;
        top_ip_tx_packetizer_count <= 5'd0;
        top_ip_tx_packetizer_fsm_from_idle <= 1'd0;
        top_ip_tx_packetizer_delayed_last_be <= 1'd0;
        top_ip_rx_depacketizer_count <= 5'd0;
        top_ip_rx_depacketizer_fsm_from_idle <= 1'd0;
        top_ip_rx_depacketizer_delayed_last_be <= 1'd0;
        top_ip_rx_depacketizer_was_in_copy <= 1'd0;
        top_ip_rx_liteethipv4checksum_counter <= 4'd0;
        top_icmp_tx_packetizer_count <= 3'd0;
        top_icmp_tx_packetizer_fsm_from_idle <= 1'd0;
        top_icmp_tx_packetizer_delayed_last_be <= 1'd0;
        top_icmp_rx_depacketizer_count <= 3'd0;
        top_icmp_rx_depacketizer_fsm_from_idle <= 1'd0;
        top_icmp_rx_depacketizer_delayed_last_be <= 1'd0;
        top_icmp_rx_depacketizer_was_in_copy <= 1'd0;
        top_icmp_echo_payload_fifo_readable <= 1'd0;
        top_icmp_echo_payload_fifo_level0 <= 8'd0;
        top_icmp_echo_payload_fifo_produce <= 7'd0;
        top_icmp_echo_payload_fifo_consume <= 7'd0;
        top_icmp_echo_param_fifo_readable <= 1'd0;
        top_icmp_echo_param_fifo_level0 <= 2'd0;
        top_icmp_echo_param_fifo_produce <= 1'd0;
        top_icmp_echo_param_fifo_consume <= 1'd0;
        top_tx_packetizer_count <= 3'd0;
        top_tx_packetizer_fsm_from_idle <= 1'd0;
        top_tx_packetizer_delayed_last_be <= 1'd0;
        top_rx_depacketizer_count <= 3'd0;
        top_rx_depacketizer_fsm_from_idle <= 1'd0;
        top_rx_depacketizer_delayed_last_be <= 1'd0;
        top_rx_depacketizer_was_in_copy <= 1'd0;
        top_rx_count <= 16'd0;
        top_last4 <= 32'd0;
        top_payload <= 32'd0;
        top_count <= 16'd0;
        top_length <= 16'd0;
        top_nbytes <= 16'd0;
        top_c_arp_c <= 16'd0;
        top_c_ip_c <= 16'd0;
        top_c_udp_c <= 16'd0;
        gtxtxinit_state <= 4'd0;
        gtxrxinit_state <= 4'd0;
        liteethmac_grant <= 1'd0;
        liteethmac_status0_first <= 1'd1;
        liteethmac_status0_ongoing1 <= 1'd0;
        liteethmac_status1_first <= 1'd1;
        liteethmac_status1_ongoing1 <= 1'd0;
        liteethmac_first <= 1'd1;
        liteethmac_ongoing1 <= 1'd0;
        liteethmac_sel_ongoing <= 2'd0;
        liteethmac_fsm0_state0 <= 2'd0;
        liteethmac_fsm1_state0 <= 1'd0;
        liteethmac_fsm0_state1 <= 2'd0;
        liteethmac_fsm1_state1 <= 1'd0;
        liteetharptx_fsm0_state <= 2'd0;
        liteetharptx_fsm1_state <= 1'd0;
        liteetharptx_state <= 1'd0;
        liteetharprx_fsm0_state <= 2'd0;
        liteetharprx_fsm1_state <= 1'd0;
        liteetharprx_state <= 2'd0;
        liteetharpcache_state <= 3'd0;
        fsm_state <= 3'd0;
        liteethip_liteethiptx_fsm0_state <= 2'd0;
        liteethip_liteethiptx_fsm1_state <= 1'd0;
        liteethip_liteethiptx_state <= 3'd0;
        liteethip_liteethiprx_fsm0_state <= 2'd0;
        liteethip_liteethiprx_fsm1_state <= 1'd0;
        liteethip_liteethiprx_state <= 2'd0;
        liteethip_grant <= 1'd0;
        liteethip_status0_first <= 1'd1;
        liteethip_status0_ongoing1 <= 1'd0;
        liteethip_status1_first <= 1'd1;
        liteethip_status1_ongoing1 <= 1'd0;
        liteethip_first <= 1'd1;
        liteethip_ongoing1 <= 1'd0;
        liteethip_sel_ongoing <= 2'd0;
        liteethicmptx_fsm0_state <= 2'd0;
        liteethicmptx_fsm1_state <= 1'd0;
        liteethicmptx_state <= 1'd0;
        liteethicmprx_fsm0_state <= 2'd0;
        liteethicmprx_fsm1_state <= 1'd0;
        liteethicmprx_state <= 2'd0;
        liteethudp_liteethudptx_fsm0_state <= 2'd0;
        liteethudp_liteethudptx_fsm1_state <= 1'd0;
        liteethudp_liteethudptx_state <= 1'd0;
        liteethudp_liteethudprx_fsm0_state <= 2'd0;
        liteethudp_liteethudprx_fsm1_state <= 1'd0;
        liteethudp_liteethudprx_state <= 2'd0;
        liteethudp_first <= 1'd1;
        liteethudp_ongoing1 <= 1'd0;
        liteethudp_sel_ongoing <= 1'd0;
    end
    xilinxmultiregimpl60 <= top_k7_1000basex_gtxtxinit_plllock0;
    xilinxmultiregimpl61 <= xilinxmultiregimpl60;
    xilinxmultiregimpl70 <= top_k7_1000basex_gtxtxinit_Xxresetdone0;
    xilinxmultiregimpl71 <= xilinxmultiregimpl70;
    xilinxmultiregimpl80 <= top_k7_1000basex_gtxtxinit_Xxdlysresetdone0;
    xilinxmultiregimpl81 <= xilinxmultiregimpl80;
    xilinxmultiregimpl90 <= top_k7_1000basex_gtxtxinit_Xxphaligndone0;
    xilinxmultiregimpl91 <= xilinxmultiregimpl90;
    xilinxmultiregimpl100 <= top_k7_1000basex_gtxrxinit_plllock0;
    xilinxmultiregimpl101 <= xilinxmultiregimpl100;
    xilinxmultiregimpl110 <= top_k7_1000basex_gtxrxinit_Xxresetdone0;
    xilinxmultiregimpl111 <= xilinxmultiregimpl110;
    xilinxmultiregimpl120 <= top_k7_1000basex_gtxrxinit_Xxdlysresetdone0;
    xilinxmultiregimpl121 <= xilinxmultiregimpl120;
    xilinxmultiregimpl130 <= top_k7_1000basex_gtxrxinit_Xxphaligndone0;
    xilinxmultiregimpl131 <= xilinxmultiregimpl130;
    xilinxmultiregimpl140 <= top_k7_1000basex_toggle_i;
    xilinxmultiregimpl141 <= xilinxmultiregimpl140;
    xilinxmultiregimpl160 <= top_mac_core_tx_cdc_cdc_graycounter1_q;
    xilinxmultiregimpl161 <= xilinxmultiregimpl160;
    xilinxmultiregimpl170 <= top_mac_core_pulsesynchronizer0_toggle_i;
    xilinxmultiregimpl171 <= xilinxmultiregimpl170;
    xilinxmultiregimpl180 <= top_mac_core_pulsesynchronizer1_toggle_i;
    xilinxmultiregimpl181 <= xilinxmultiregimpl180;
    xilinxmultiregimpl190 <= top_mac_core_cdc_graycounter0_q;
    xilinxmultiregimpl191 <= xilinxmultiregimpl190;
    xilinxmultiregimpl210 <= top_k7_1000basex_pcs_link_up;
    xilinxmultiregimpl211 <= xilinxmultiregimpl210;
end

IBUFDS IBUFDS(

	.I  (clk200_p),
	.IB (clk200_n),

	.O  (top_clk200_se)
);

BUFG BUFG(

	.I (top_clkout),

	.O (top_clkout_buf)
);

reg [4:0] mem_6b5b[0:63];
initial begin
		mem_6b5b[0] = 'h0;
	mem_6b5b[1] = 'h0;
	mem_6b5b[2] = 'h0;
	mem_6b5b[3] = 'h0;
	mem_6b5b[4] = 'h0;
	mem_6b5b[5] = 'h17;
	mem_6b5b[6] = 'h8;
	mem_6b5b[7] = 'h7;
	mem_6b5b[8] = 'h0;
	mem_6b5b[9] = 'h1b;
	mem_6b5b[10] = 'h4;
	mem_6b5b[11] = 'h14;
	mem_6b5b[12] = 'h18;
	mem_6b5b[13] = 'hc;
	mem_6b5b[14] = 'h1c;
	mem_6b5b[15] = 'h1c;
	mem_6b5b[16] = 'h0;
	mem_6b5b[17] = 'h1d;
	mem_6b5b[18] = 'h2;
	mem_6b5b[19] = 'h12;
	mem_6b5b[20] = 'h1f;
	mem_6b5b[21] = 'ha;
	mem_6b5b[22] = 'h1a;
	mem_6b5b[23] = 'hf;
	mem_6b5b[24] = 'h0;
	mem_6b5b[25] = 'h6;
	mem_6b5b[26] = 'h16;
	mem_6b5b[27] = 'h10;
	mem_6b5b[28] = 'he;
	mem_6b5b[29] = 'h1;
	mem_6b5b[30] = 'h1e;
	mem_6b5b[31] = 'h0;
	mem_6b5b[32] = 'h0;
	mem_6b5b[33] = 'h1e;
	mem_6b5b[34] = 'h1;
	mem_6b5b[35] = 'h11;
	mem_6b5b[36] = 'h10;
	mem_6b5b[37] = 'h9;
	mem_6b5b[38] = 'h19;
	mem_6b5b[39] = 'h0;
	mem_6b5b[40] = 'hf;
	mem_6b5b[41] = 'h5;
	mem_6b5b[42] = 'h15;
	mem_6b5b[43] = 'h1f;
	mem_6b5b[44] = 'hd;
	mem_6b5b[45] = 'h2;
	mem_6b5b[46] = 'h1d;
	mem_6b5b[47] = 'h0;
	mem_6b5b[48] = 'h1c;
	mem_6b5b[49] = 'h3;
	mem_6b5b[50] = 'h13;
	mem_6b5b[51] = 'h18;
	mem_6b5b[52] = 'hb;
	mem_6b5b[53] = 'h4;
	mem_6b5b[54] = 'h1b;
	mem_6b5b[55] = 'h0;
	mem_6b5b[56] = 'h7;
	mem_6b5b[57] = 'h8;
	mem_6b5b[58] = 'h17;
	mem_6b5b[59] = 'h0;
	mem_6b5b[60] = 'h0;
	mem_6b5b[61] = 'h0;
	mem_6b5b[62] = 'h0;
	mem_6b5b[63] = 'h0;
end
reg [5:0] mem_6b5b_adr0;
always @(posedge eth_rx_clk) begin
	if (top_k7_1000basex_pcs_pcsrx_re)
		mem_6b5b_adr0 <= top_k7_1000basex_pcs_pcsrx_adr;
end
assign top_k7_1000basex_pcs_pcsrx_dat_r = mem_6b5b[mem_6b5b_adr0];

IBUFDS_GTE2 IBUFDS_GTE2(

	.CEB (1'd0),
	.I   (gtrefclk_p),
	.IB  (gtrefclk_n),

	.O   (top_k7_1000basex_refclk)
);

GTXE2_CHANNEL #(

	.ALIGN_COMMA_DOUBLE           ("FALSE"),
	.ALIGN_COMMA_ENABLE           (10'd1023),
	.ALIGN_COMMA_WORD             (2'd2),
	.ALIGN_MCOMMA_DET             ("TRUE"),
	.ALIGN_MCOMMA_VALUE           (10'd643),
	.ALIGN_PCOMMA_DET             ("TRUE"),
	.ALIGN_PCOMMA_VALUE           (9'd380),
	.CBCC_DATA_SOURCE_SEL         ("DECODED"),
	.CHAN_BOND_KEEP_ALIGN         ("FALSE"),
	.CHAN_BOND_MAX_SKEW           (1'd1),
	.CHAN_BOND_SEQ_1_1            (1'd0),
	.CHAN_BOND_SEQ_1_2            (1'd0),
	.CHAN_BOND_SEQ_1_3            (1'd0),
	.CHAN_BOND_SEQ_1_4            (1'd0),
	.CHAN_BOND_SEQ_1_ENABLE       (4'd15),
	.CHAN_BOND_SEQ_2_1            (1'd0),
	.CHAN_BOND_SEQ_2_2            (1'd0),
	.CHAN_BOND_SEQ_2_3            (1'd0),
	.CHAN_BOND_SEQ_2_4            (1'd0),
	.CHAN_BOND_SEQ_2_ENABLE       (4'd15),
	.CHAN_BOND_SEQ_2_USE          ("FALSE"),
	.CHAN_BOND_SEQ_LEN            (1'd1),
	.CLK_CORRECT_USE              ("FALSE"),
	.CLK_COR_KEEP_IDLE            ("FALSE"),
	.CLK_COR_MAX_LAT              (4'd9),
	.CLK_COR_MIN_LAT              (3'd7),
	.CLK_COR_PRECEDENCE           ("TRUE"),
	.CLK_COR_REPEAT_WAIT          (1'd0),
	.CLK_COR_SEQ_1_1              (9'd256),
	.CLK_COR_SEQ_1_2              (1'd0),
	.CLK_COR_SEQ_1_3              (1'd0),
	.CLK_COR_SEQ_1_4              (1'd0),
	.CLK_COR_SEQ_1_ENABLE         (4'd15),
	.CLK_COR_SEQ_2_1              (9'd256),
	.CLK_COR_SEQ_2_2              (1'd0),
	.CLK_COR_SEQ_2_3              (1'd0),
	.CLK_COR_SEQ_2_4              (1'd0),
	.CLK_COR_SEQ_2_ENABLE         (4'd15),
	.CLK_COR_SEQ_2_USE            ("FALSE"),
	.CLK_COR_SEQ_LEN              (1'd1),
	.CPLL_CFG                     (24'd12322780),
	.CPLL_FBDIV                   (3'd4),
	.CPLL_FBDIV_45                (3'd4),
	.CPLL_INIT_CFG                (5'd30),
	.CPLL_LOCK_CFG                (9'd488),
	.CPLL_REFCLK_DIV              (1'd1),
	.DEC_MCOMMA_DETECT            ("TRUE"),
	.DEC_PCOMMA_DETECT            ("TRUE"),
	.DEC_VALID_COMMA_ONLY         ("TRUE"),
	.DMONITOR_CFG                 (12'd2560),
	.ES_CONTROL                   (1'd0),
	.ES_ERRDET_EN                 ("FALSE"),
	.ES_EYE_SCAN_EN               ("TRUE"),
	.ES_HORZ_OFFSET               (1'd0),
	.ES_PMA_CFG                   (1'd0),
	.ES_PRESCALE                  (1'd0),
	.ES_QUALIFIER                 (1'd0),
	.ES_QUAL_MASK                 (1'd0),
	.ES_SDATA_MASK                (1'd0),
	.ES_VERT_OFFSET               (1'd0),
	.FTS_DESKEW_SEQ_ENABLE        (4'd15),
	.FTS_LANE_DESKEW_CFG          (4'd15),
	.FTS_LANE_DESKEW_EN           ("FALSE"),
	.GEARBOX_MODE                 (1'd0),
	.OUTREFCLK_SEL_INV            (2'd3),
	.PCS_PCIE_EN                  ("FALSE"),
	.PCS_RSVD_ATTR                (1'd0),
	.PD_TRANS_TIME_FROM_P2        (6'd60),
	.PD_TRANS_TIME_NONE_P2        (6'd60),
	.PD_TRANS_TIME_TO_P2          (7'd100),
	.PMA_RSV                      (21'd1994880),
	.PMA_RSV2                     (14'd8272),
	.PMA_RSV3                     (1'd0),
	.PMA_RSV4                     (1'd0),
	.RXBUFRESET_TIME              (1'd1),
	.RXBUF_ADDR_MODE              ("FAST"),
	.RXBUF_EIDLE_HI_CNT           (4'd8),
	.RXBUF_EIDLE_LO_CNT           (1'd0),
	.RXBUF_EN                     ("TRUE"),
	.RXBUF_RESET_ON_CB_CHANGE     ("TRUE"),
	.RXBUF_RESET_ON_COMMAALIGN    ("FALSE"),
	.RXBUF_RESET_ON_EIDLE         ("FALSE"),
	.RXBUF_RESET_ON_RATE_CHANGE   ("TRUE"),
	.RXBUF_THRESH_OVFLW           (6'd61),
	.RXBUF_THRESH_OVRD            ("FALSE"),
	.RXBUF_THRESH_UNDFLW          (3'd4),
	.RXCDRFREQRESET_TIME          (1'd1),
	.RXCDRPHRESET_TIME            (1'd1),
	.RXCDR_CFG                    (66'd55340271799521771552),
	.RXCDR_FR_RESET_ON_EIDLE      (1'd0),
	.RXCDR_HOLD_DURING_EIDLE      (1'd0),
	.RXCDR_LOCK_CFG               (5'd21),
	.RXCDR_PH_RESET_ON_EIDLE      (1'd0),
	.RXDFELPMRESET_TIME           (4'd15),
	.RXDLY_CFG                    (5'd31),
	.RXDLY_LCFG                   (6'd48),
	.RXDLY_TAP_CFG                (1'd0),
	.RXGEARBOX_EN                 ("FALSE"),
	.RXISCANRESET_TIME            (1'd1),
	.RXLPM_HF_CFG                 (8'd240),
	.RXLPM_LF_CFG                 (8'd240),
	.RXOOB_CFG                    (3'd6),
	.RXOUT_DIV                    (3'd4),
	.RXPCSRESET_TIME              (1'd1),
	.RXPHDLY_CFG                  (20'd540704),
	.RXPH_CFG                     (1'd0),
	.RXPH_MONITOR_SEL             (1'd0),
	.RXPMARESET_TIME              (2'd3),
	.RXPRBS_ERR_LOOPBACK          (1'd0),
	.RXSLIDE_AUTO_WAIT            (3'd7),
	.RXSLIDE_MODE                 ("OFF"),
	.RX_BIAS_CFG                  (3'd4),
	.RX_BUFFER_CFG                (1'd0),
	.RX_CLK25_DIV                 (3'd5),
	.RX_CLKMUX_PD                 (1'd1),
	.RX_CM_SEL                    (2'd3),
	.RX_CM_TRIM                   (2'd2),
	.RX_DATA_WIDTH                (5'd20),
	.RX_DDI_SEL                   (1'd0),
	.RX_DEBUG_CFG                 (1'd0),
	.RX_DEFER_RESET_BUF_EN        ("TRUE"),
	.RX_DFE_GAIN_CFG              (18'd135146),
	.RX_DFE_H2_CFG                (1'd0),
	.RX_DFE_H3_CFG                (7'd64),
	.RX_DFE_H4_CFG                (8'd240),
	.RX_DFE_H5_CFG                (8'd224),
	.RX_DFE_KL_CFG                (8'd254),
	.RX_DFE_KL_CFG2               (30'd806439084),
	.RX_DFE_LPM_CFG               (12'd2388),
	.RX_DFE_LPM_HOLD_DURING_EIDLE (1'd0),
	.RX_DFE_UT_CFG                (17'd73216),
	.RX_DFE_VP_CFG                (14'd16131),
	.RX_DFE_XYD_CFG               (1'd0),
	.RX_DISPERR_SEQ_MATCH         ("TRUE"),
	.RX_INT_DATAWIDTH             (1'd0),
	.RX_OS_CFG                    (8'd128),
	.RX_SIG_VALID_DLY             (4'd10),
	.RX_XCLK_SEL                  ("RXREC"),
	.SAS_MAX_COM                  (7'd64),
	.SAS_MIN_COM                  (6'd36),
	.SATA_BURST_SEQ_LEN           (3'd5),
	.SATA_BURST_VAL               (3'd4),
	.SATA_CPLL_CFG                ("VCO_3000MHZ"),
	.SATA_EIDLE_VAL               (3'd4),
	.SATA_MAX_BURST               (4'd8),
	.SATA_MAX_INIT                (5'd21),
	.SATA_MAX_WAKE                (3'd7),
	.SATA_MIN_BURST               (3'd4),
	.SATA_MIN_INIT                (4'd12),
	.SATA_MIN_WAKE                (3'd4),
	.SHOW_REALIGN_COMMA           ("TRUE"),
	.SIM_CPLLREFCLK_SEL           ("FALSE"),
	.SIM_RECEIVER_DETECT_PASS     ("TRUE"),
	.SIM_RESET_SPEEDUP            ("FALSE"),
	.SIM_TX_EIDLE_DRIVE_LEVEL     ("X"),
	.SIM_VERSION                  ("4.0"),
	.TERM_RCAL_CFG                (5'd16),
	.TERM_RCAL_OVRD               (1'd0),
	.TRANS_TIME_RATE              (4'd14),
	.TST_RSV                      (1'd0),
	.TXBUF_EN                     ("TRUE"),
	.TXBUF_RESET_ON_RATE_CHANGE   ("TRUE"),
	.TXDLY_CFG                    (5'd31),
	.TXDLY_LCFG                   (6'd48),
	.TXDLY_TAP_CFG                (1'd0),
	.TXGEARBOX_EN                 ("FALSE"),
	.TXOUT_DIV                    (3'd4),
	.TXPCSRESET_TIME              (1'd1),
	.TXPHDLY_CFG                  (20'd540704),
	.TXPH_CFG                     (11'd1920),
	.TXPH_MONITOR_SEL             (1'd0),
	.TXPMARESET_TIME              (1'd1),
	.TX_CLK25_DIV                 (3'd5),
	.TX_CLKMUX_PD                 (1'd1),
	.TX_DATA_WIDTH                (5'd20),
	.TX_DEEMPH0                   (1'd0),
	.TX_DEEMPH1                   (1'd0),
	.TX_DRIVE_MODE                ("DIRECT"),
	.TX_EIDLE_ASSERT_DELAY        (3'd6),
	.TX_EIDLE_DEASSERT_DELAY      (3'd4),
	.TX_INT_DATAWIDTH             (1'd0),
	.TX_LOOPBACK_DRIVE_HIZ        ("FALSE"),
	.TX_MAINCURSOR_SEL            (1'd0),
	.TX_MARGIN_FULL_0             (7'd78),
	.TX_MARGIN_FULL_1             (7'd73),
	.TX_MARGIN_FULL_2             (7'd69),
	.TX_MARGIN_FULL_3             (7'd66),
	.TX_MARGIN_FULL_4             (7'd64),
	.TX_MARGIN_LOW_0              (7'd70),
	.TX_MARGIN_LOW_1              (7'd68),
	.TX_MARGIN_LOW_2              (7'd66),
	.TX_MARGIN_LOW_3              (7'd64),
	.TX_MARGIN_LOW_4              (7'd64),
	.TX_PREDRIVER_MODE            (1'd0),
	.TX_QPI_STATUS_EN             (1'd0),
	.TX_RXDETECT_CFG              (13'd6194),
	.TX_RXDETECT_REF              (3'd4),
	.TX_XCLK_SEL                  ("TXOUT"),
	.UCODEER_CLR                  (1'd0)
) GTXE2_CHANNEL (

	.CFGRESET         (1'd0),
	.CLKRSVD          (1'd0),
	.CPLLLOCKDETCLK   (sys_clk),
	.CPLLLOCKEN       (1'd1),
	.CPLLPD           (1'd0),
	.CPLLREFCLKSEL    (1'd1),
	.CPLLRESET        (top_k7_1000basex_pll_reset),
	.DRPADDR          (1'd0),
	.DRPCLK           (1'd0),
	.DRPDI            (1'd0),
	.DRPEN            (1'd0),
	.DRPWE            (1'd0),
	.EYESCANMODE      (1'd0),
	.EYESCANRESET     (1'd0),
	.EYESCANTRIGGER   (1'd0),
	.GTGREFCLK        (1'd0),
	.GTNORTHREFCLK0   (1'd0),
	.GTNORTHREFCLK1   (1'd0),
	.GTREFCLK0        (top_k7_1000basex_refclk),
	.GTREFCLK1        (1'd0),
	.GTRESETSEL       (1'd0),
	.GTRSVD           (1'd0),
	.GTRXRESET        (top_k7_1000basex_rx_reset),
	.GTSOUTHREFCLK0   (1'd0),
	.GTSOUTHREFCLK1   (1'd0),
	.GTTXRESET        (top_k7_1000basex_tx_reset),
	.GTXRXN           (sfp_rxn),
	.GTXRXP           (sfp_rxp),
	.LOOPBACK         (1'd0),
	.PCSRSVDIN        (1'd0),
	.PCSRSVDIN2       (1'd0),
	.PMARSVDIN        (1'd0),
	.PMARSVDIN2       (1'd0),
	.QPLLCLK          (1'd0),
	.QPLLREFCLK       (1'd0),
	.RESETOVRD        (1'd0),
	.RX8B10BEN        (1'd0),
	.RXBUFRESET       (1'd0),
	.RXCDRFREQRESET   (1'd0),
	.RXCDRHOLD        (1'd0),
	.RXCDROVRDEN      (1'd0),
	.RXCDRRESET       (1'd0),
	.RXCDRRESETRSV    (1'd0),
	.RXCHBONDEN       (1'd0),
	.RXCHBONDI        (1'd0),
	.RXCHBONDLEVEL    (1'd0),
	.RXCHBONDMASTER   (1'd0),
	.RXCHBONDSLAVE    (1'd0),
	.RXCOMMADETEN     (1'd1),
	.RXDDIEN          (1'd0),
	.RXDFEAGCHOLD     (1'd0),
	.RXDFEAGCOVRDEN   (1'd0),
	.RXDFECM1EN       (1'd0),
	.RXDFELFHOLD      (1'd0),
	.RXDFELFOVRDEN    (1'd1),
	.RXDFELPMRESET    (1'd0),
	.RXDFETAP2HOLD    (1'd0),
	.RXDFETAP2OVRDEN  (1'd0),
	.RXDFETAP3HOLD    (1'd0),
	.RXDFETAP3OVRDEN  (1'd0),
	.RXDFETAP4HOLD    (1'd0),
	.RXDFETAP4OVRDEN  (1'd0),
	.RXDFETAP5HOLD    (1'd0),
	.RXDFETAP5OVRDEN  (1'd0),
	.RXDFEUTHOLD      (1'd0),
	.RXDFEUTOVRDEN    (1'd0),
	.RXDFEVPHOLD      (1'd0),
	.RXDFEVPOVRDEN    (1'd0),
	.RXDFEVSEN        (1'd0),
	.RXDFEXYDEN       (1'd1),
	.RXDFEXYDHOLD     (1'd0),
	.RXDFEXYDOVRDEN   (1'd0),
	.RXDISPERR        ({top_k7_1000basex_rx_data0[19], top_k7_1000basex_rx_data0[9]}),
	.RXDLYBYPASS      (1'd1),
	.RXDLYEN          (1'd0),
	.RXDLYOVRDEN      (1'd0),
	.RXDLYSRESET      (1'd0),
	.RXELECIDLEMODE   (2'd3),
	.RXGEARBOXSLIP    (1'd0),
	.RXLPMEN          (1'd0),
	.RXLPMHFHOLD      (1'd0),
	.RXLPMHFOVRDEN    (1'd0),
	.RXLPMLFHOLD      (1'd0),
	.RXLPMLFKLOVRDEN  (1'd0),
	.RXMCOMMAALIGNEN  (top_k7_1000basex_pcs_align),
	.RXMONITORSEL     (1'd0),
	.RXOOBRESET       (1'd0),
	.RXOSHOLD         (1'd0),
	.RXOSOVRDEN       (1'd0),
	.RXOUTCLKSEL      (2'd2),
	.RXPCOMMAALIGNEN  (top_k7_1000basex_pcs_align),
	.RXPCSRESET       (1'd0),
	.RXPD             (1'd0),
	.RXPHALIGN        (1'd0),
	.RXPHALIGNEN      (1'd0),
	.RXPHDLYPD        (1'd0),
	.RXPHDLYRESET     (1'd0),
	.RXPHOVRDEN       (1'd0),
	.RXPMARESET       (1'd0),
	.RXPOLARITY       (dbg_rxpol),
	.RXPRBSCNTRESET   (1'd0),
	.RXPRBSSEL        (1'd0),
	.RXQPIEN          (1'd0),
	.RXRATE           (1'd0),
	.RXSLIDE          (1'd0),
	.RXSYSCLKSEL      (1'd0),
	.RXUSERRDY        (top_k7_1000basex_rx_mmcm_locked0),
	.RXUSRCLK         (eth_rx_half_clk),
	.RXUSRCLK2        (eth_rx_half_clk),
	.SETERRSTATUS     (1'd0),
	.TSTIN            (20'd1048575),
	.TX8B10BBYPASS    (1'd0),
	.TX8B10BEN        (1'd0),
	.TXBUFDIFFCTRL    (3'd4),
	.TXCHARDISPMODE   ({top_k7_1000basex_tx_data0[19], top_k7_1000basex_tx_data0[9]}),
	.TXCHARDISPVAL    ({top_k7_1000basex_tx_data0[18], top_k7_1000basex_tx_data0[8]}),
	.TXCHARISK        (1'd0),
	.TXCOMINIT        (1'd0),
	.TXCOMSAS         (1'd0),
	.TXCOMWAKE        (1'd0),
	.TXDATA           ({top_k7_1000basex_tx_data0[17:10], top_k7_1000basex_tx_data0[7:0]}),
	.TXDEEMPH         (1'd0),
	.TXDETECTRX       (1'd0),
	.TXDIFFCTRL       (4'd8),
	.TXDIFFPD         (1'd0),
	.TXDLYBYPASS      (1'd1),
	.TXDLYEN          (1'd0),
	.TXDLYHOLD        (1'd0),
	.TXDLYOVRDEN      (1'd0),
	.TXDLYSRESET      (1'd0),
	.TXDLYUPDOWN      (1'd0),
	.TXELECIDLE       (1'd0),
	.TXHEADER         (1'd0),
	.TXINHIBIT        (1'd0),
	.TXMAINCURSOR     (1'd0),
	.TXMARGIN         (1'd0),
	.TXOUTCLKSEL      (2'd2),
	.TXPCSRESET       (1'd0),
	.TXPD             (1'd0),
	.TXPDELECIDLEMODE (1'd0),
	.TXPHALIGN        (1'd0),
	.TXPHALIGNEN      (1'd0),
	.TXPHDLYPD        (1'd0),
	.TXPHDLYRESET     (1'd0),
	.TXPHDLYTSTCLK    (1'd0),
	.TXPHINIT         (1'd0),
	.TXPHOVRDEN       (1'd0),
	.TXPISOPD         (1'd0),
	.TXPMARESET       (1'd0),
	.TXPOLARITY       (dbg_txpol),
	.TXPOSTCURSOR     (1'd0),
	.TXPOSTCURSORINV  (1'd0),
	.TXPRBSFORCEERR   (1'd0),
	.TXPRBSSEL        (1'd0),
	.TXPRECURSOR      (1'd0),
	.TXPRECURSORINV   (1'd0),
	.TXQPIBIASEN      (1'd0),
	.TXQPISTRONGPDOWN (1'd0),
	.TXQPIWEAKPUP     (1'd0),
	.TXRATE           (1'd0),
	.TXSEQUENCE       (1'd0),
	.TXSTARTSEQ       (1'd0),
	.TXSWING          (1'd0),
	.TXSYSCLKSEL      (1'd0),
	.TXUSERRDY        (top_k7_1000basex_tx_mmcm_locked0),
	.TXUSRCLK         (eth_tx_half_clk),
	.TXUSRCLK2        (eth_tx_half_clk),

	.CPLLFBCLKLOST    (top_k7_1000basex0),
	.CPLLLOCK         (top_k7_1000basex_pll_lock),
	.CPLLREFCLKLOST   (top_k7_1000basex1),
	.DMONITOROUT      (top_k7_1000basex6),
	.DRPDO            (top_k7_1000basex3),
	.DRPRDY           (top_k7_1000basex4),
	.EYESCANDATAERROR (top_k7_1000basex9),
	.GTREFCLKMONITOR  (top_k7_1000basex5),
	.GTXTXN           (sfp_txn),
	.GTXTXP           (sfp_txp),
	.PCSRSVDOUT       (top_k7_1000basex42),
	.PHYSTATUS        (top_k7_1000basex7),
	.RXBUFSTATUS      (top_k7_1000basex14),
	.RXBYTEISALIGNED  (top_k7_1000basex20),
	.RXBYTEREALIGN    (top_k7_1000basex21),
	.RXCDRLOCK        (top_k7_1000basex10),
	.RXCHANBONDSEQ    (top_k7_1000basex23),
	.RXCHANISALIGNED  (top_k7_1000basex25),
	.RXCHANREALIGN    (top_k7_1000basex26),
	.RXCHARISCOMMA    (top_k7_1000basex39),
	.RXCHARISK        ({top_k7_1000basex_rx_data0[18], top_k7_1000basex_rx_data0[8]}),
	.RXCHBONDO        (top_k7_1000basex24),
	.RXCLKCORCNT      (top_k7_1000basex11),
	.RXCOMINITDET     (top_k7_1000basex37),
	.RXCOMMADET       (top_k7_1000basex22),
	.RXCOMSASDET      (top_k7_1000basex35),
	.RXCOMWAKEDET     (top_k7_1000basex36),
	.RXDATA           ({top_k7_1000basex_rx_data0[17:10], top_k7_1000basex_rx_data0[7:0]}),
	.RXDATAVALID      (top_k7_1000basex31),
	.RXDLYSRESETDONE  (top_k7_1000basex15),
	.RXELECIDLE       (top_k7_1000basex38),
	.RXHEADER         (top_k7_1000basex32),
	.RXHEADERVALID    (top_k7_1000basex33),
	.RXMONITOROUT     (top_k7_1000basex27),
	.RXNOTINTABLE     (top_k7_1000basex13),
	.RXOUTCLK         (top_k7_1000basex_rxoutclk),
	.RXOUTCLKFABRIC   (top_k7_1000basex29),
	.RXOUTCLKPCS      (top_k7_1000basex30),
	.RXPHALIGNDONE    (top_k7_1000basex16),
	.RXPHMONITOR      (top_k7_1000basex17),
	.RXPHSLIPMONITOR  (top_k7_1000basex18),
	.RXPRBSERR        (top_k7_1000basex12),
	.RXQPISENN        (top_k7_1000basex40),
	.RXQPISENP        (top_k7_1000basex41),
	.RXRATEDONE       (top_k7_1000basex28),
	.RXRESETDONE      (top_k7_1000basex_rx_reset_done),
	.RXSTARTOFSEQ     (top_k7_1000basex34),
	.RXSTATUS         (top_k7_1000basex19),
	.RXVALID          (top_k7_1000basex8),
	.TSTOUT           (top_k7_1000basex2),
	.TXBUFSTATUS      (top_k7_1000basex46),
	.TXCOMFINISH      (top_k7_1000basex51),
	.TXDLYSRESETDONE  (top_k7_1000basex43),
	.TXGEARBOXREADY   (top_k7_1000basex50),
	.TXOUTCLK         (top_k7_1000basex_txoutclk),
	.TXOUTCLKFABRIC   (top_k7_1000basex47),
	.TXOUTCLKPCS      (top_k7_1000basex48),
	.TXPHALIGNDONE    (top_k7_1000basex44),
	.TXPHINITDONE     (top_k7_1000basex45),
	.TXQPISENN        (top_k7_1000basex52),
	.TXQPISENP        (top_k7_1000basex53),
	.TXRATEDONE       (top_k7_1000basex49),
	.TXRESETDONE      (top_k7_1000basex_tx_reset_done)
);

BUFG BUFH(

	.I (top_k7_1000basex_txoutclk),

	.O (top_k7_1000basex_txoutclk_rebuffer)
);

BUFG BUFG_1(

	.I (top_k7_1000basex_rxoutclk),

	.O (top_k7_1000basex_rxoutclk_rebuffer)
);

BUFG BUFH_1(

	.I (top_k7_1000basex_s7mmcm0_clkout0),

	.O (top_k7_1000basex_s7mmcm0_clkout_buf0)
);

BUFG BUFH_2(

	.I (top_k7_1000basex_s7mmcm0_clkout1),

	.O (top_k7_1000basex_s7mmcm0_clkout_buf1)
);

BUFG BUFG_2(

	.I (top_k7_1000basex_s7mmcm1_clkout0),

	.O (top_k7_1000basex_s7mmcm1_clkout_buf0)
);

BUFG BUFG_3(

	.I (top_k7_1000basex_s7mmcm1_clkout1),

	.O (top_k7_1000basex_s7mmcm1_clkout_buf1)
);

reg [11:0] storage[0:31];
reg [11:0] storage_dat0;
reg [11:0] storage_dat1;
always @(posedge sys_clk) begin
	if (top_mac_core_tx_cdc_cdc_wrport_we)
		storage[top_mac_core_tx_cdc_cdc_wrport_adr] <= top_mac_core_tx_cdc_cdc_wrport_dat_w;
	storage_dat0 <= storage[top_mac_core_tx_cdc_cdc_wrport_adr];
end
always @(posedge eth_tx_clk) begin
	storage_dat1 <= storage[top_mac_core_tx_cdc_cdc_rdport_adr];
end
assign top_mac_core_tx_cdc_cdc_wrport_dat_r = storage_dat0;
assign top_mac_core_tx_cdc_cdc_rdport_dat_r = storage_dat1;

reg [11:0] storage_1[0:4];
reg [11:0] storage_1_dat0;
always @(posedge eth_rx_clk) begin
	if (top_mac_core_liteethmaccrc32checker_syncfifo_wrport_we)
		storage_1[top_mac_core_liteethmaccrc32checker_syncfifo_wrport_adr] <= top_mac_core_liteethmaccrc32checker_syncfifo_wrport_dat_w;
	storage_1_dat0 <= storage_1[top_mac_core_liteethmaccrc32checker_syncfifo_wrport_adr];
end
always @(posedge eth_rx_clk) begin
end
assign top_mac_core_liteethmaccrc32checker_syncfifo_wrport_dat_r = storage_1_dat0;
assign top_mac_core_liteethmaccrc32checker_syncfifo_rdport_dat_r = storage_1[top_mac_core_liteethmaccrc32checker_syncfifo_rdport_adr];

reg [11:0] storage_2[0:31];
reg [11:0] storage_2_dat0;
reg [11:0] storage_2_dat1;
always @(posedge eth_rx_clk) begin
	if (top_mac_core_cdc_wrport_we)
		storage_2[top_mac_core_cdc_wrport_adr] <= top_mac_core_cdc_wrport_dat_w;
	storage_2_dat0 <= storage_2[top_mac_core_cdc_wrport_adr];
end
always @(posedge sys_clk) begin
	storage_2_dat1 <= storage_2[top_mac_core_cdc_rdport_adr];
end
assign top_mac_core_cdc_wrport_dat_r = storage_2_dat0;
assign top_mac_core_cdc_rdport_dat_r = storage_2_dat1;

reg [80:0] mem[0:1];
reg [0:0] mem_adr0;
always @(posedge sys_clk) begin
	if (top_arp_table_cache_mem_wr_port_we)
		mem[top_arp_table_cache_mem_wr_port_adr] <= top_arp_table_cache_mem_wr_port_dat_w;
	mem_adr0 <= top_arp_table_cache_mem_wr_port_adr;
end
always @(posedge sys_clk) begin
end
assign top_arp_table_cache_mem_wr_port_dat_r = mem[mem_adr0];
assign top_arp_table_cache_mem_rd_port_dat_r = mem[top_arp_table_cache_mem_rd_port_adr];

reg [11:0] storage_3[0:127];
reg [11:0] storage_3_dat0;
reg [11:0] storage_3_dat1;
always @(posedge sys_clk) begin
	if (top_icmp_echo_payload_fifo_wrport_we)
		storage_3[top_icmp_echo_payload_fifo_wrport_adr] <= top_icmp_echo_payload_fifo_wrport_dat_w;
	storage_3_dat0 <= storage_3[top_icmp_echo_payload_fifo_wrport_adr];
end
always @(posedge sys_clk) begin
	if (top_icmp_echo_payload_fifo_rdport_re)
		storage_3_dat1 <= storage_3[top_icmp_echo_payload_fifo_rdport_adr];
end
assign top_icmp_echo_payload_fifo_wrport_dat_r = storage_3_dat0;
assign top_icmp_echo_payload_fifo_rdport_dat_r = storage_3_dat1;

reg [113:0] storage_4[0:1];
reg [113:0] storage_4_dat0;
reg [113:0] storage_4_dat1;
always @(posedge sys_clk) begin
	if (top_icmp_echo_param_fifo_wrport_we)
		storage_4[top_icmp_echo_param_fifo_wrport_adr] <= top_icmp_echo_param_fifo_wrport_dat_w;
	storage_4_dat0 <= storage_4[top_icmp_echo_param_fifo_wrport_adr];
end
always @(posedge sys_clk) begin
	if (top_icmp_echo_param_fifo_rdport_re)
		storage_4_dat1 <= storage_4[top_icmp_echo_param_fifo_rdport_adr];
end
assign top_icmp_echo_param_fifo_wrport_dat_r = storage_4_dat0;
assign top_icmp_echo_param_fifo_rdport_dat_r = storage_4_dat1;

BSCANE2 #(

	.JTAG_CHAIN (1'd1)
) BSCANE2 (

	.TDO     (top6),

	.CAPTURE (top2),
	.DRCK    (top5),
	.SEL     (top4),
	.SHIFT   (top3),
	.TCK     (top0),
	.TDI     (top1),
	.UPDATE  (top7)
);

BUFG BUFG_4(

	.I (top0),

	.O (jtag_clk)
);

FDCE FDCE(

	.C   (top_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (top_reset),

	.Q   (reset0)
);

FDCE FDCE_1(

	.C   (top_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (reset0),

	.Q   (reset1)
);

FDCE FDCE_2(

	.C   (top_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (reset1),

	.Q   (reset2)
);

FDCE FDCE_3(

	.C   (top_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (reset2),

	.Q   (reset3)
);

FDCE FDCE_4(

	.C   (top_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (reset3),

	.Q   (reset4)
);

FDCE FDCE_5(

	.C   (top_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (reset4),

	.Q   (reset5)
);

FDCE FDCE_6(

	.C   (top_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (reset5),

	.Q   (reset6)
);

FDCE FDCE_7(

	.C   (top_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (reset6),

	.Q   (reset7)
);

PLLE2_ADV #(

	.CLKFBOUT_MULT  (4'd8),
	.CLKIN1_PERIOD  (5.0),
	.CLKOUT0_DIVIDE (5'd16),
	.CLKOUT0_PHASE  (1'd0),
	.DIVCLK_DIVIDE  (1'd1),
	.REF_JITTER1    (0.01),
	.STARTUP_WAIT   ("FALSE")
) PLLE2_ADV (

	.CLKFBIN  (pll_fb),
	.CLKIN1   (top_clkin),
	.PWRDWN   (top_power_down),
	.RST      (reset7),

	.CLKFBOUT (pll_fb),
	.CLKOUT0  (top_clkout),
	.LOCKED   (top_locked)
);

FDCE FDCE_8(

	.C   (top_k7_1000basex_s7mmcm0_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (top_k7_1000basex_tx_mmcm_reset1),

	.Q   (s7mmcm0_reset0)
);

FDCE FDCE_9(

	.C   (top_k7_1000basex_s7mmcm0_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm0_reset0),

	.Q   (s7mmcm0_reset1)
);

FDCE FDCE_10(

	.C   (top_k7_1000basex_s7mmcm0_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm0_reset1),

	.Q   (s7mmcm0_reset2)
);

FDCE FDCE_11(

	.C   (top_k7_1000basex_s7mmcm0_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm0_reset2),

	.Q   (s7mmcm0_reset3)
);

FDCE FDCE_12(

	.C   (top_k7_1000basex_s7mmcm0_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm0_reset3),

	.Q   (s7mmcm0_reset4)
);

FDCE FDCE_13(

	.C   (top_k7_1000basex_s7mmcm0_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm0_reset4),

	.Q   (s7mmcm0_reset5)
);

FDCE FDCE_14(

	.C   (top_k7_1000basex_s7mmcm0_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm0_reset5),

	.Q   (s7mmcm0_reset6)
);

FDCE FDCE_15(

	.C   (top_k7_1000basex_s7mmcm0_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm0_reset6),

	.Q   (s7mmcm0_reset7)
);

MMCME2_ADV #(

	.BANDWIDTH        ("OPTIMIZED"),
	.CLKFBOUT_MULT_F  (5'd18),
	.CLKIN1_PERIOD    (16.0),
	.CLKOUT0_DIVIDE_F (5'd18),
	.CLKOUT0_PHASE    (1'd0),
	.CLKOUT1_DIVIDE   (4'd9),
	.CLKOUT1_PHASE    (1'd0),
	.DIVCLK_DIVIDE    (1'd1),
	.REF_JITTER1      (0.01)
) MMCME2_ADV (

	.CLKFBIN  (s7mmcm0_mmcm_fb),
	.CLKIN1   (top_k7_1000basex_s7mmcm0_clkin),
	.PWRDWN   (top_k7_1000basex_tx_mmcm_power_down),
	.RST      (s7mmcm0_reset7),

	.CLKFBOUT (s7mmcm0_mmcm_fb),
	.CLKOUT0  (top_k7_1000basex_s7mmcm0_clkout0),
	.CLKOUT1  (top_k7_1000basex_s7mmcm0_clkout1),
	.LOCKED   (top_k7_1000basex_tx_mmcm_locked1)
);

FDCE FDCE_16(

	.C   (top_k7_1000basex_s7mmcm1_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (top_k7_1000basex_rx_mmcm_reset1),

	.Q   (s7mmcm1_reset0)
);

FDCE FDCE_17(

	.C   (top_k7_1000basex_s7mmcm1_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm1_reset0),

	.Q   (s7mmcm1_reset1)
);

FDCE FDCE_18(

	.C   (top_k7_1000basex_s7mmcm1_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm1_reset1),

	.Q   (s7mmcm1_reset2)
);

FDCE FDCE_19(

	.C   (top_k7_1000basex_s7mmcm1_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm1_reset2),

	.Q   (s7mmcm1_reset3)
);

FDCE FDCE_20(

	.C   (top_k7_1000basex_s7mmcm1_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm1_reset3),

	.Q   (s7mmcm1_reset4)
);

FDCE FDCE_21(

	.C   (top_k7_1000basex_s7mmcm1_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm1_reset4),

	.Q   (s7mmcm1_reset5)
);

FDCE FDCE_22(

	.C   (top_k7_1000basex_s7mmcm1_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm1_reset5),

	.Q   (s7mmcm1_reset6)
);

FDCE FDCE_23(

	.C   (top_k7_1000basex_s7mmcm1_clkin),
	.CE  (1'd1),
	.CLR (1'd0),
	.D   (s7mmcm1_reset6),

	.Q   (s7mmcm1_reset7)
);

MMCME2_ADV #(

	.BANDWIDTH        ("OPTIMIZED"),
	.CLKFBOUT_MULT_F  (5'd18),
	.CLKIN1_PERIOD    (16.0),
	.CLKOUT0_DIVIDE_F (5'd18),
	.CLKOUT0_PHASE    (1'd0),
	.CLKOUT1_DIVIDE   (4'd9),
	.CLKOUT1_PHASE    (1'd0),
	.DIVCLK_DIVIDE    (1'd1),
	.REF_JITTER1      (0.01)
) MMCME2_ADV_1 (

	.CLKFBIN  (s7mmcm1_mmcm_fb),
	.CLKIN1   (top_k7_1000basex_s7mmcm1_clkin),
	.PWRDWN   (top_k7_1000basex_rx_mmcm_power_down),
	.RST      (s7mmcm1_reset7),

	.CLKFBOUT (s7mmcm1_mmcm_fb),
	.CLKOUT0  (top_k7_1000basex_s7mmcm1_clkout0),
	.CLKOUT1  (top_k7_1000basex_s7mmcm1_clkout1),
	.LOCKED   (top_k7_1000basex_rx_mmcm_locked1)
);

FDPE #(

	.INIT (1'd1)
) FDPE (

	.C   (sys_clk),
	.CE  (1'd1),
	.D   (1'd0),
	.PRE (xilinxasyncresetsynchronizerimpl0),

	.Q   (xilinxasyncresetsynchronizerimpl0_rst_meta)
);

FDPE #(

	.INIT (1'd1)
) FDPE_1 (

	.C   (sys_clk),
	.CE  (1'd1),
	.D   (xilinxasyncresetsynchronizerimpl0_rst_meta),
	.PRE (xilinxasyncresetsynchronizerimpl0),

	.Q   (sys_rst)
);

FDPE #(

	.INIT (1'd1)
) FDPE_2 (

	.C   (eth_tx_clk),
	.CE  (1'd1),
	.D   (1'd0),
	.PRE (xilinxasyncresetsynchronizerimpl1),

	.Q   (xilinxasyncresetsynchronizerimpl1_rst_meta)
);

FDPE #(

	.INIT (1'd1)
) FDPE_3 (

	.C   (eth_tx_clk),
	.CE  (1'd1),
	.D   (xilinxasyncresetsynchronizerimpl1_rst_meta),
	.PRE (xilinxasyncresetsynchronizerimpl1),

	.Q   (eth_tx_rst)
);

FDPE #(

	.INIT (1'd1)
) FDPE_4 (

	.C   (eth_rx_clk),
	.CE  (1'd1),
	.D   (1'd0),
	.PRE (xilinxasyncresetsynchronizerimpl2),

	.Q   (xilinxasyncresetsynchronizerimpl2_rst_meta)
);

FDPE #(

	.INIT (1'd1)
) FDPE_5 (

	.C   (eth_rx_clk),
	.CE  (1'd1),
	.D   (xilinxasyncresetsynchronizerimpl2_rst_meta),
	.PRE (xilinxasyncresetsynchronizerimpl2),

	.Q   (eth_rx_rst)
);

endmodule


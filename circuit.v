`default_nettype none

module circuit (
    inout wire [3:0] sfp_i2c
    );

    wire tck, tdi, sel, capture, shift, update, jtag_clk;
    reg  [7:0] shift_reg = 8'd0;
    reg  [3:0] drive_low = 4'd0;
    wire [3:0] pin_in;

    BSCANE2 #(.JTAG_CHAIN(1)) bscan (
        .TCK(tck), .TDI(tdi), .TDO(shift_reg[0]),
        .SEL(sel), .CAPTURE(capture), .SHIFT(shift), .UPDATE(update),
        .DRCK(), .RESET(), .RUNTEST(), .TMS()
    );
    BUFG tck_buf (.I(tck), .O(jtag_clk));

    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : pad
            IOBUF io (.IO(sfp_i2c[i]), .I(1'b0), .T(~drive_low[i]), .O(pin_in[i]));
        end
    endgenerate

    always @(posedge jtag_clk) begin
        if (sel && capture)
            shift_reg <= {4'd0, pin_in};
        else if (sel && shift)
            shift_reg <= {tdi, shift_reg[7:1]};
    end

    always @(negedge jtag_clk) begin
        if (sel && update)
            drive_low <= shift_reg[3:0];
    end
endmodule

`default_nettype none

module circuit (
    input  wire       clk200_p,
    input  wire       clk200_n,
    output wire [3:0] led
    );

    wire clk_ibuf, clk;
    IBUFDS clk_in  (.I(clk200_p), .IB(clk200_n), .O(clk_ibuf));
    BUFG   clk_buf (.I(clk_ibuf), .O(clk));

    reg [47:0] count = 48'd0;
    reg [47:0] gray  = 48'd0;
    always @(posedge clk) begin
        count <= count + 48'd1;
        gray  <= count ^ (count >> 1);
    end

    assign led = count[29:26];

    wire tck, tdi, sel, capture, shift, jtag_clk;
    reg [47:0] gray_s1 = 48'd0, gray_s2 = 48'd0;   // two-stage synchroniser
    reg [47:0] shift_reg = 48'd0;
    BSCANE2 #(.JTAG_CHAIN(1)) bscan (
        .TCK(tck), .TDI(tdi), .TDO(shift_reg[0]),
        .SEL(sel), .CAPTURE(capture), .SHIFT(shift),
        .UPDATE(), .DRCK(), .RESET(), .RUNTEST(), .TMS()
    );
    BUFG tck_buf (.I(tck), .O(jtag_clk));

    function [47:0] gray2bin(input [47:0] g);
        integer i;
        begin
            gray2bin[47] = g[47];
            for (i = 46; i >= 0; i = i - 1)
                gray2bin[i] = gray2bin[i + 1] ^ g[i];
        end
    endfunction

    always @(posedge jtag_clk) begin
        gray_s1 <= gray;
        gray_s2 <= gray_s1;
        if (sel && capture)
            shift_reg <= gray2bin(gray_s2);          // snapshot of the count
        else if (sel && shift)
            shift_reg <= {tdi, shift_reg[47:1]};     // shift out one bit per TCK
    end
endmodule

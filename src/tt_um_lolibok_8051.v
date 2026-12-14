// Wrapper Tiny Tapeout untuk core 8051. uo_out = register ACC
module tt_um_lolibok_8051 (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
    top cpu (.rst(~rst_n), .clk(clk), .acc(uo_out));
    assign uio_out = 8'd0;
    assign uio_oe  = 8'd0;
    wire _unused = &{ena, ui_in, uio_in, 1'b0};
endmodule

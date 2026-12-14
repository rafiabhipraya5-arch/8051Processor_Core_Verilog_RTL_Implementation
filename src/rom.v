`default_nettype none
// ROM program 8051 (kombinasional, 4 port baca). Alamat byte = {addrN, N}
module ROM(
    input  wire        clk,
    input  wire [13:0] addr0, addr1, addr2, addr3,
    output wire [7:0]  data0, data1, data2, data3
);
    function [7:0] isi(input [15:0] a);
        case (a)
            16'h0000: isi = 8'h74;   // MOV A,#05h
            16'h0001: isi = 8'h05;
            16'h0002: isi = 8'h24;   // ADD A,#03h
            16'h0003: isi = 8'h03;
            16'h0004: isi = 8'h80;   // SJMP $
            16'h0005: isi = 8'hFE;
            default:  isi = 8'h00;   // NOP
        endcase
    endfunction
    assign data0 = isi({addr0, 2'd0});
    assign data1 = isi({addr1, 2'd1});
    assign data2 = isi({addr2, 2'd2});
    assign data3 = isi({addr3, 2'd3});
    wire _unused = clk;
endmodule
`default_nettype wire

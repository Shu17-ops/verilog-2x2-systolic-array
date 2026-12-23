// 2x2 Weight-Stationary INT8 Systolic Array Accelerator (C = A * W)
module pe_int8 (
    input  wire               clk,
    input  wire               rst,
    input  wire signed [7:0]  weight_in,
    input  wire signed [7:0]  act_in,
    output reg  signed [7:0]  act_out,
    output reg  signed [31:0] acc_out
);
    always @(posedge clk) begin
        if (rst) begin
            act_out <= 8'sd0;
            acc_out <= 32'sd0;
        end else begin
            act_out <= act_in; // Pass activation horizontally to next PE
            acc_out <= acc_out + (act_in * weight_in);
        end
    end
endmodule

module systolic_2x2 (
    input  wire               clk,
    input  wire               rst,
    input  wire signed [7:0]  w00, w01, w10, w11,
    input  wire signed [7:0]  a_row0, a_row1,
    output wire signed [31:0] c00, c01, c10, c11
);
    wire signed [7:0] a00_to_01, a10_to_11;

    // Row 0 Processing Elements
    pe_int8 pe00 (.clk(clk), .rst(rst), .weight_in(w00), .act_in(a_row0),    .act_out(a00_to_01), .acc_out(c00));
    pe_int8 pe01 (.clk(clk), .rst(rst), .weight_in(w01), .act_in(a00_to_01), .act_out(),          .acc_out(c01));

    // Row 1 Processing Elements
    pe_int8 pe10 (.clk(clk), .rst(rst), .weight_in(w10), .act_in(a_row1),    .act_out(a10_to_11), .acc_out(c10));
    pe_int8 pe11 (.clk(clk), .rst(rst), .weight_in(w11), .act_in(a10_to_11), .act_out(),          .acc_out(c11));
endmodule

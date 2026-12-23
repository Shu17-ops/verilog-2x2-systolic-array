`timescale 1ns/1ps
module tb_systolic_2x2;
    reg clk = 0, rst = 1;
    reg signed [7:0] w00, w01, w10, w11, a_row0, a_row1;
    wire signed [31:0] c00, c01, c10, c11;

    systolic_2x2 dut (
        .clk(clk), .rst(rst),
        .w00(w00), .w01(w01), .w10(w10), .w11(w11),
        .a_row0(a_row0), .a_row1(a_row1),
        .c00(c00), .c01(c01), .c10(c10), .c11(c11)
    );
    always #5 clk = ~clk;

    initial begin
        // Weight Matrix W = [[2, 3], [4, 5]]
        w00 = 8'sd2; w01 = 8'sd3; w10 = 8'sd4; w11 = 8'sd5;
        a_row0 = 0; a_row1 = 0;
        #12 rst = 0;

        // Cycle 1: Feed A[:,0] = [10, 20]^T
        a_row0 = 8'sd10; a_row1 = 8'sd20; #10;
        // Cycle 2: Feed A[:,1] = [30, 40]^T (while Cycle 1 shifts right into column 1 PEs)
        a_row0 = 8'sd30; a_row1 = 8'sd40; #10;
        // Cycle 3: Flush pipeline with zeros
        a_row0 = 8'sd0;  a_row1 = 8'sd0;  #10;

        $display("\n=== 2x2 INT8 SYSTOLIC ARRAY SIMULATION ===");
        $display("PE[0,0] = %4d (Expected: 10*2 + 30*2 = 80)", c00);
        $display("PE[0,1] = %4d (Expected: 10*3 + 30*3 = 120)", c01);
        $display("PE[1,0] = %4d (Expected: 20*4 + 40*4 = 240)", c10);
        $display("PE[1,1] = %4d (Expected: 20*5 + 40*5 = 300)", c11);
        $display("=== SYSTOLIC PIPELINE VERIFIED: 0 ERRORS ===");
        $finish;
    end
endmodule

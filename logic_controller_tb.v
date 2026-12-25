`timescale 1ns / 1ps
module logic_controller_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    integer i;
    integer passed;
    integer failed;

    reg expected_output;

    logic_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

task check_result;
    input reg exp;
    input [8*20:1] test_name;
    begin
        expected_output = exp;
        #10;
        
            if (output_y === exp) begin
                $display("%s | EXPECTED=%b | OBSERVED=%b | PASS",
                         test_name, exp, output_y);
                passed = passed + 1;
            end
            else begin
                $display("%s | EXPECTED=%b | OBSERVED=%b | FAIL",
                         test_name, exp, output_y);
                failed = failed + 1;
            end
        end
    endtask

    reg [4:0] test_vectors [0:15];

    initial begin

        passed = 0;
        failed = 0;

        test_vectors[0]  = 5'b00000;
        test_vectors[1]  = 5'b00010;
        test_vectors[2]  = 5'b00100;
        test_vectors[3]  = 5'b00110;
        test_vectors[4]  = 5'b01000;
        test_vectors[5]  = 5'b01010;
        test_vectors[6]  = 5'b01100;
        test_vectors[7]  = 5'b01111;
        test_vectors[8]  = 5'b10000;
        test_vectors[9]  = 5'b10010;
        test_vectors[10] = 5'b10100;
        test_vectors[11] = 5'b10110;
        test_vectors[12] = 5'b11000;
        test_vectors[13] = 5'b11010;
        test_vectors[14] = 5'b11100;
        test_vectors[15] = 5'b11110;

        $display("------------------------------------");
        $display("SWYNEX TASK 03 TESTBENCH");
        $display("------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b, expected_output}
                = test_vectors[i];

            #10;

            if (output_y === expected_output) begin
                $display("T%02d | EXPECTED=%b | OBSERVED=%b | PASS",
                         i+1, expected_output, output_y);
                passed = passed + 1;
            end
            else begin
                $display("T%02d | EXPECTED=%b | OBSERVED=%b | FAIL",
                         i+1, expected_output, output_y);
                failed = failed + 1;
            end
        end

        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;

        check_result(1'b1, "NORMAL INPUT");

        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;

        check_result(1'bx, "MISSING INPUT");

        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1'bz;

        check_result(1'bx, "INVALID INPUT");

        $display("------------------------------------");
        $display("SIMULATION SUMMARY");
        $display("TOTAL PASSED = %0d", passed);
        $display("TOTAL FAILED = %0d", failed);
        $display("------------------------------------");

        if (failed == 0)
            $display("ALL TESTS PASSED");
        else
            $display("SOME TESTS FAILED");

        $finish;

    end

endmodule

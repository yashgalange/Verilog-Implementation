`timescale 1ns/1ps

module tb_mux_4x1;

    reg [3:0] a;
    reg [1:0] sel;
    wire y;

    reg expected;
    integer i, j;
    integer passed, failed;

    // Unit Under Test
    mux_4x1 uut (
        .a(a),
        .sel(sel),
        .y(y)
    );

    initial begin

        passed = 0;
        failed = 0;

        // All 16 data input combinations
        for (i = 0; i < 16; i = i + 1) begin

            // All 4 select combinations
            for (j = 0; j < 4; j = j + 1) begin

                a = i;
                sel = j;

                // Calculate expected output
                expected = a[sel];

                #10;

                // Compare actual and expected output
                if (y !== expected) begin
                    $display("FAIL: a=%b | sel=%b | y=%b | expected=%b",
                              a, sel, y, expected);

                    failed = failed + 1;
                end

                else begin
                    $display("PASS: a=%b | sel=%b | y=%b | expected=%b",
                              a, sel, y, expected);

                    passed = passed + 1;
                end
            end
        end

        // Final test summary
        $display("--------------------------------");
        $display("Total tests  : %0d", passed + failed);
        $display("Passed tests : %0d", passed);
        $display("Failed tests : %0d", failed);
        $display("--------------------------------");

        if (failed == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TESTBENCH FAILED");

        $finish;
    end

endmodule
`timescale 1ns / 1ps

module tb_mux_2x1;
    reg sel;
    reg a;
    reg b;
    wire y;

    mux_2x1 uut (
        .sel(sel),
        .a(a),
        .b(b),
        .y(y)
    );
integer passed_tests;
integer failed_tests;

    initial begin
        passed_tests = 0;
        failed_tests = 0;
        $monitor("Time: %0t | sel: %b | a: %b | b: %b | y: %b", $time, sel, a, b, y);
        // Test case 1
        sel = 0; a = 0; b = 0;
        #10;
        if(y!==1'b0) begin
            $display("Test case 1 failed");
            failed_tests = failed_tests + 1;
        end
        else begin
            $display("Test case 1 passed");
            passed_tests = passed_tests + 1;
        end

        // Test case 2
        sel = 0; a = 0; b = 1;
        #10;
        if(y!==1'b0) begin
            $display("Test case 2 failed");
            failed_tests = failed_tests + 1;
        end
        else begin
            $display("Test case 2 passed");
            passed_tests = passed_tests + 1;
        end

        // Test case 3
        sel = 0; a = 1; b = 0;
        #10;
        if(y!==1'b1) begin
            $display("Test case 3 failed");
            failed_tests = failed_tests + 1;
        end
        else begin
            $display("Test case 3 passed");
            passed_tests = passed_tests + 1;
        end

        // Test case 4
        sel = 0; a = 1; b = 1;
        #10;
        if(y!==1'b1) begin
            $display("Test case 4 failed");
            failed_tests = failed_tests + 1;
        end
        else begin
            $display("Test case 4 passed");
            passed_tests = passed_tests + 1;
        end

        //Test case 5
        sel = 1; a = 0; b = 0;
        #10;
        if(y!==1'b0) begin
            $display("Test case 5 failed");
            failed_tests = failed_tests + 1;
        end
        else begin
            $display("Test case 5 passed");
            passed_tests = passed_tests + 1;
        end

        // Test case 6
        sel = 1; a = 0; b = 1;
        #10;
        if(y!==1'b1) begin
            $display("Test case 6 failed");
            failed_tests = failed_tests + 1;
        end
        else begin
            $display("Test case 6 passed");
            passed_tests = passed_tests + 1;
        end

        // Test case 7
        sel = 1; a = 1; b = 0;
        #10;
        if(y!==1'b0) begin
            $display("Test case 7 failed");
            failed_tests = failed_tests + 1;
        end
        else begin
            $display("Test case 7 passed");
            passed_tests = passed_tests + 1;
        end

        // Test case 8
        sel = 1; a = 1; b = 1;
        #10;
        if(y!==1'b1) begin
            $display("Test case 8 failed");
            failed_tests = failed_tests + 1;
        end
        else begin
            $display("Test case 8 passed");
            passed_tests = passed_tests + 1;
        end

        $display("Simulation completed.");
        $display("Total tests: %0d", passed_tests + failed_tests);
        $display("Total passed tests: %0d", passed_tests);
        $display("Total failed tests: %0d", failed_tests);
        $finish;
    end    
endmodule

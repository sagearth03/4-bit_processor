`timescale 1ns / 1ps

module tb_cpu_4bit;

    // Inputs
    reg clk;
    reg rst;

    // Outputs
    wire [3:0] r0_out;
    wire [3:0] r1_out;

    // Instantiate the CPU
    cpu_4bit uut (
        .clk(clk), 
        .rst(rst), 
        .r0_out(r0_out), 
        .r1_out(r1_out)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize Inputs
        clk = 0;
        rst = 1;

        // Reset the CPU
        #15;
        rst = 0;

        // Let the CPU run for a few cycles to execute the hardcoded program
        // Cycle 1-2: LDI R0, 3
        // Cycle 3-4: LDI R1, 2
        // Cycle 5-6: ADD R0, R1 (R0 becomes 5)
        // Cycle 7-8: SUB R1, R0 (R1 becomes -3, which is 4'b1101 in 2's complement)
        
        #100;
        
        $display("Final Values: R0 = %d, R1 = %b (binary)", r0_out, r1_out);
        $stop; // End Simulation
    end
    
    // Monitor internal states
    initial begin
        $monitor("Time=%0t | PC=%d | State=%b | IR=%h | R0=%d | R1=%d", 
                 $time, uut.pc, uut.state, uut.ir, r0_out, r1_out);
    end

endmodule
`timescale 1ns / 1ps

module cpu_4bit (
    input clk,
    input rst,
    output reg [3:0] r0_out, // Exposing R0 to observe output
    output reg [3:0] r1_out  // Exposing R1 to observe output
);

    // Architecture Components
    reg [3:0] reg_file [0:3]; // 4 Registers, 4-bit each
    reg [7:0] imem [0:15];    // Instruction Memory (16 instructions max)
    reg [3:0] pc;             // 4-bit Program Counter
    reg [7:0] ir;             // 8-bit Instruction Register

    // FSM States
    parameter FETCH = 1'b0, EXECUTE = 1'b1;
    reg state;

    // Custom Opcodes
    parameter ADD = 4'b0000;
    parameter SUB = 4'b0001;
    parameter AND = 4'b0010;
    parameter OR  = 4'b0011;
    parameter LDI = 4'b0100;

    // Wire decodings for easier reading
    wire [3:0] opcode = ir[7:4];
    wire [1:0] dest   = ir[3:2];
    wire [1:0] src    = ir[1:0];

    // Load Instructions into ROM
    initial begin
        // Program Sequence:
        // 1. LDI R0, 3  -> Opcode:0100, Dest:00(R0), Imm:11(3) -> 8'b0100_00_11 (8'h43)
        // 2. LDI R1, 2  -> Opcode:0100, Dest:01(R1), Imm:10(2) -> 8'b0100_01_10 (8'h46)
        // 3. ADD R0, R1 -> Opcode:0000, Dest:00(R0), Src:01(R1) -> 8'b0000_00_01 (8'h01)
        // 4. SUB R1, R0 -> Opcode:0001, Dest:01(R1), Src:00(R0) -> 8'b0001_01_00 (8'h14)
        
        imem[0] = 8'h43; 
        imem[1] = 8'h46;
        imem[2] = 8'h01;
        imem[3] = 8'h14;
        imem[4] = 8'h00; // Halt / NOP
    end

    // CPU Main Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc <= 4'd0;
            state <= FETCH;
            reg_file[0] <= 4'd0;
            reg_file[1] <= 4'd0;
            reg_file[2] <= 4'd0;
            reg_file[3] <= 4'd0;
            r0_out <= 4'd0;
            r1_out <= 4'd0;
        end else begin
            case (state)
                FETCH: begin
                    ir <= imem[pc];      // Fetch instruction from memory
                    state <= EXECUTE;    // Move to execute stage
                end

                EXECUTE: begin
                    case (opcode)
                        ADD: reg_file[dest] <= reg_file[dest] + reg_file[src];
                        SUB: reg_file[dest] <= reg_file[dest] - reg_file[src];
                        AND: reg_file[dest] <= reg_file[dest] & reg_file[src];
                        OR:  reg_file[dest] <= reg_file[dest] | reg_file[src];
                        LDI: reg_file[dest] <= {2'b00, src}; // Pad 2-bit immediate to 4-bit
                        default: ; // NOP
                    endcase
                    
                    pc <= pc + 1;        // Increment Program Counter
                    state <= FETCH;      // Go back to fetch next instruction
                    
                    // Update Output ports for observation
                    r0_out <= reg_file[0];
                    r1_out <= reg_file[1];
                end
            endcase
        end
    end
endmodule
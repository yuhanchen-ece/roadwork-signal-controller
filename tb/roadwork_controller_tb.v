`timescale 1ns/1ps

module roadwork_controller_tb();
    localparam A_CYCLES = 5, B_CYCLES = 7,  C_CYCLES = 2;

    reg clk;
    reg reset;
    wire a_go;
    wire a_stop;
    wire b_go;
    wire b_stop;

    roadwork_controller dut (.clk(clk), .reset(reset), .a_go(a_go), .a_stop(a_stop), .b_go(b_go), .b_stop(b_stop));

    task check_next;
    input [3:0] expected;
    begin
        @(posedge clk);
        #1;
        if ({a_go, a_stop, b_go, b_stop} !== expected)
            $fatal(1, "t=%0d ns expected=%b got=%b",
                $time, expected,
                {a_go, a_stop, b_go, b_stop});
    end
    endtask

    initial begin
        clk = 1'b0;
        reset = 1'b1;
        #20 reset = 1'b0;
    end

    initial begin
        repeat (3) check_next(4'b0101);
        repeat (3) begin
            repeat (5) check_next(4'b1001);
            repeat (2) check_next(4'b0101);
            repeat (7) check_next(4'b0110);
            repeat (2) check_next(4'b0101);
        end
        check_next(4'b1001);
        $finish;
    end

    always #5 clk = ~clk;

    initial begin
    $dumpfile("sim/roadwork.vcd");
    $dumpvars(0, roadwork_controller_tb);
    end

endmodule
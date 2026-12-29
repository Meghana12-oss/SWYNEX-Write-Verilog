
module testbench;

    reg clk;
    reg reset;

    wire red;
    wire yellow;
    wire green;

    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        $dumpfile("waveform.vcd");
        $dumpvars(0, testbench);

        $display("Time | RED | YELLOW | GREEN");
        $monitor("%0t   |  %b  |   %b    |   %b",
                  $time, red, yellow, green);

        // Apply reset
        reset = 1;
        #10;

        reset = 0;

        // Allow state transitions
        #40;

        $display("Simulation completed successfully.");

        $finish;
    end

endmodule

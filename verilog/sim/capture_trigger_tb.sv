`timescale 1ns/1ps
`default_nettype none

module capture_trigger_tb;
    reg clk = 0;
    reg reset, request, ready;
    wire start;

    capture_trigger dut (
        .clk(clk), .reset(reset), .request(request), .ready(ready), .start(start)
    );

    task automatic sample(input rst, input req, input available, input expected);
        begin
            reset = rst;
            request = req;
            ready = available;
            #5 clk = 1;
            #1;
            if (start !== expected)
                $fatal(1, "t=%0t request=%b ready=%b start=%b expected=%b",
                       $time, request, ready, start, expected);
            #4 clk = 0;
        end
    endtask

    initial begin
        // reset, request, ready, expected start
        sample(1, 1, 1, 0);
        sample(0, 1, 1, 0);
        sample(0, 0, 1, 0);
        sample(0, 1, 1, 1);
        sample(0, 1, 1, 0);
        sample(0, 0, 1, 0);
        sample(0, 1, 0, 0); // busy, drop this request
        sample(0, 1, 1, 0);
        sample(0, 0, 1, 0);
        sample(0, 1, 1, 1);
        sample(1, 1, 1, 0);
        sample(0, 1, 1, 0);
        $display("PASS: capture_trigger");
        $finish;
    end
endmodule

`default_nettype wire

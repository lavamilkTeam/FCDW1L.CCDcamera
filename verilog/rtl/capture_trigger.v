`timescale 1ns/1ps
`default_nettype none

module capture_trigger (
    input  wire clk,
    input  wire reset,
    input  wire request,
    input  wire ready,
    output reg  start
);
    reg previous_request;

    always @(posedge clk) begin
        if (reset) begin
            // Require a low sample after reset before accepting a request.
            previous_request <= 1'b1;
            start <= 1'b0;
        end else begin
            previous_request <= request;
            start <= request && !previous_request && ready;
        end
    end
endmodule

`default_nettype wire

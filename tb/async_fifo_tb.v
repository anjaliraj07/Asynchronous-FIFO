`timescale 1ns / 1ps
module fifo_tb;

    reg clk, rst;
    reg wr_en, rd_en;
    reg [7:0] din;

    wire [7:0] dout;
    wire full, empty;

    fifo dut(
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    always #5 clk = ~clk;

    integer i;

    initial begin
        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        din = 0;

        #10 rst = 0;

        // Write 8 values
        for (i = 0; i < 8; i = i + 1) begin
            @(posedge clk);
            wr_en = 1;
            din = i + 1;
        end

        @(posedge clk);
        wr_en = 0;

        // Read 8 values
        for (i = 0; i < 8; i = i + 1) begin
            @(posedge clk);
            rd_en = 1;
        end

        @(posedge clk);
        rd_en = 0;

        #20 $finish;
    end

    initial begin
        $monitor("Time=%0t wr=%b rd=%b din=%d dout=%d full=%b empty=%b",
                 $time, wr_en, rd_en, din, dout, full, empty);
    end

endmodule

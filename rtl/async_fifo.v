`timescale 1ns / 1ps
// Simple Asynchronous FIFO: 8 locations x 8 bits, separate write/read clocks
module async_fifo_simple(
    input        wclk,       // write clock
    input        rclk,       // read clock
    input        rst,        // active-high reset
    input        wr_en,
    input        rd_en,
    input  [7:0] din,
    output [7:0] dout,
    output       full,
    output       empty
);

    reg [7:0] mem [0:7];

    // pointers are 4 bits: 3 bits = address, 1 extra bit = "wrapped around"
    reg [3:0] wr_bin,  rd_bin;     // binary pointers
    reg [3:0] wr_gray, rd_gray;    // Gray-code pointers (these cross clocks)

    // 2-flop synchronizers
    reg [3:0] rd_gray_s1, rd_gray_s2;   // read pointer seen in write clock
    reg [3:0] wr_gray_s1, wr_gray_s2;   // write pointer seen in read clock

    // next pointer values
    wire [3:0] wr_bin_next  = wr_bin + (wr_en && !full);
    wire [3:0] rd_bin_next  = rd_bin + (rd_en && !empty);
    wire [3:0] wr_gray_next = (wr_bin_next >> 1) ^ wr_bin_next;   // binary -> Gray
    wire [3:0] rd_gray_next = (rd_bin_next >> 1) ^ rd_bin_next;

    // flags
    assign full  = (wr_gray == {~rd_gray_s2[3:2], rd_gray_s2[1:0]});
    assign empty = (rd_gray == wr_gray_s2);

    // data at the front of the FIFO
    assign dout = mem[rd_bin[2:0]];

    //---------------- WRITE SIDE (wclk) ----------------
    always @(posedge wclk)
        if (wr_en && !full)
            mem[wr_bin[2:0]] <= din;

    always @(posedge wclk or posedge rst) begin
        if (rst) begin
            wr_bin     <= 0;
            wr_gray    <= 0;
            rd_gray_s1 <= 0;
            rd_gray_s2 <= 0;
        end
        else begin
            wr_bin     <= wr_bin_next;
            wr_gray    <= wr_gray_next;
            rd_gray_s1 <= rd_gray;        // bring read pointer into write clock
            rd_gray_s2 <= rd_gray_s1;
        end
    end

    //---------------- READ SIDE (rclk) ----------------
    always @(posedge rclk or posedge rst) begin
        if (rst) begin
            rd_bin     <= 0;
            rd_gray    <= 0;
            wr_gray_s1 <= 0;
            wr_gray_s2 <= 0;
        end
        else begin
            rd_bin     <= rd_bin_next;
            rd_gray    <= rd_gray_next;
            wr_gray_s1 <= wr_gray;        // bring write pointer into read clock
            wr_gray_s2 <= wr_gray_s1;
        end
    end

endmodule

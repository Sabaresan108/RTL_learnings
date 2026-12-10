
module Pynq_led (
    input            clk,       // 10 MHz
    input            rst,       // active-low
    output reg [3:0] LED
);

localparam MAX = 24'd9_999_999;

reg [23:0] count;
reg [3:0]  sec;

wire tick = (count == MAX);       // high once per second

always @(posedge clk) begin
    if (~rst) begin
        count <= 24'd0;
        sec   <= 4'd0;
        LED   <= 4'b0000;
    end
    else begin
        if (tick) count <= 24'd0;
        else      count <= count + 1'b1;

        if (tick) begin
            if (sec == 4'd11) begin
                sec <= 4'd0;
                LED <= 4'b0000;           // restart the pattern
            end
            else begin
                sec <= sec + 1'b1;
                case (sec)
                    4'd0: LED[0] <= 1'b1;
                    4'd1: LED[1] <= 1'b1;
                    4'd4: LED[2] <= 1'b1;
                    4'd9: LED[3] <= 1'b1;
                    default: ;
                endcase
            end
        end
    end
end

endmodule

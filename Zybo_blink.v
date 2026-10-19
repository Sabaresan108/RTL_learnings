module Zybo_blink(input clk,rst,
                  output reg [3:0] LED);

reg [26:0] count;
reg [3:0] sec;      

always @(posedge clk)
begin
    if(~rst)
    begin
        count <= 0;
        sec   <= 0;
        LED   <= 4'b0000;
    end

    else
    begin
        if(count == 27'd124000000) //d125000000
        begin
        
            count <= count + 1;
            sec <= sec + 1;

            if(sec == 0)
            begin
                LED[0] <= 1;
            end
            
            else if(sec == 1)
            begin
                LED[1] <= 1;
            end
            
            else if(sec == 4)
            begin
                LED[2] <= 1;
            end
            
            else if(sec == 9)
            begin
                LED[3] <= 1;
            end

            else if(sec == 11)
            begin
                sec <= 0;
            end    

        end
        
        else if (count == 27'd125000000)
        begin
            LED <= 0;
            count <= 0;
        end

        else
            count <= count + 1;
    end
end

endmodule

module Zybo_blink_1(input clk,rst,
                     output reg [3:0] LED);
                               
reg [26:0] count;

reg [1:0] c1;
reg [1:0] c2;
reg [2:0] c3;
reg [3:0] c4;

always @(posedge clk)
begin

    if(~rst)
    begin
        count <= 0;

        c1 <= 0;
        c2 <= 0;
        c3 <= 0;
        c4 <= 0;

        LED <= 0;
    end

    else
    begin

        if(count == 27'd124000000)
        begin
            count <= count + 1;
    
            c1 <= c1 + 1;
            c2 <= c2 + 1;
            c3 <= c3 + 1;
            c4 <= c4 + 1;

            if(c1 == 0)
            begin
                LED[0] <= 1;
            end
           
            if(c2 == 1)
            begin
                LED[1] <= 1;
            end
           
            if(c3 == 4)
            begin
                LED[2] <= 1;             
            end

            if(c4 == 9)
            begin
                LED[3] <= 1;
            end 
           

        end
        
        else if (count == 27'd125000000)
        begin
            LED   <= 0;
            count <= 0;
            c1    <= 0;
            
            if(c2 == 2)
            begin
                c2 <= 0;
            end
            
            if (c3 == 5)
            begin
              c3  <= 0;
            end
            
            if(c4 == 10)
            begin
                c4 <= 0;
            end

       end

        else
            count <= count + 1;
    end

end

endmodule

module fifo#( parameter DEPTH=8, parameter WIDTH=16)
( input clk,rst,write_en,read_en, input[WIDTH-1:0]din, output reg [WIDTH-1:0] dout, output  reg full,empty);
reg [WIDTH-1:0] fifo [0:DEPTH-1];
reg [2:0]wptr,rptr;
always @ (posedge clk)
begin
    if(rst)
    begin
        wptr=0;
        rptr=0;
        full=0;
        empty=1;
    end
    else
    begin
        if(write_en && !full)
        begin
            fifo[wptr]<=din;
            wptr=wptr+1;
            empty<=0;
            if(wptr == DEPTH)
              full <= 1;
        end 
        if(read_en && !empty)
         begin
         dout<= fifo[rptr];
         rptr=rptr+1;
         full<=0;
         if(rptr==wptr)
         empty <= 1;
         end        
   end 
end

endmodule   
            


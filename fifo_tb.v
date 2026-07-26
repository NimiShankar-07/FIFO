module fifo_tb();
parameter WIDTH=8;
parameter DEPTH=16;
reg clk,rst,write_en,read_en;
reg [WIDTH-1:0]din;
wire [WIDTH-1:0]dout;
wire  full,empty;
fifo #(DEPTH,WIDTH) f1(.clk(clk),.rst(rst),.write_en(write_en),.read_en(read_en),.din(din),.dout(dout),.full(full),.empty(empty));
always #5 clk=~clk;
initial
begin
    clk = 0;
    rst = 1;
    write_en = 0;
    read_en = 0;
    din = 0;
    
    #10 rst = 0;
    
     write_en = 1;
    din = 16'd10;
    #10;

    din = 16'd20;
    #10;

    din = 16'd30;
    #10;

    din = 16'd40;
    #10;

    write_en = 0;
    
     #10;
    read_en = 1;

    #10;
    #10;
    #10;
    #10;

    read_en = 0;

    #20;
    $stop;
end

initial
begin
    $monitor("Time=%0t rst=%b wr=%b rd=%b din=%d dout=%d full=%b empty=%b",
             $time,rst,write_en,read_en,din,dout,full,empty);

end

endmodule

module vote_counter (
  input clk,
  input rst,
  input enable,
  output reg[7:0] count,
  output wire full
  );
  wire effective_enable;
  assign full= (count ==8'd255);
  assign effective_enable=enable & !full;
  always @(posedge clk or negedge rst) begin 
    if (!rst)
      count<=8'd0;
   else if (effective_enable)
     count<=count+1'b1;
   end
 endmodule


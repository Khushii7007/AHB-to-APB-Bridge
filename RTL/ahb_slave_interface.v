`timescale 1ns / 1ps

module ahb_slave_interface(
    input hclk,
    input hresetn,
    input hwrite,
    input hreadyin,
    
    input [1:0]htrans,
    input [31:0]haddr,
    input [31:0]hwdata,
    input [31:0]prdata,
    
    output reg valid,
    output reg hwritereg,
    output reg hwritereg1,
    
    output reg [31:0]haddr1,
    output reg [31:0]haddr2,
    
    output reg [31:0]hwdata1,
    output reg [31:0]hwdata2,
    
    output reg [2:0]tempselx,
    
    output [31:0]hrdata,
    
    output [1:0]hresp
    );
    
  
    always @(*) begin
       if((haddr >= 32'h80000000) && (haddr < 32'h8C000000)&&((htrans == 2'b10) || (htrans == 2'b11)) 
       &&(hreadyin == 1'b1))begin
       
         valid = 1'b1;
       end
       else
         valid = 1'b0;
     end  
     
     always @ (*) begin
       if((haddr >= 32'h80000000) && (haddr < 32'h84000000))
         tempselx = 3'b001;
       else if ((haddr >= 32'h84000000) && (haddr < 32'h88000000))
         tempselx = 3'b010;
       else if ((haddr >= 32'h88000000) && (haddr < 32'h8C000000))
         tempselx = 3'b100;
       else 
         tempselx = 3'b000;
     end
     
     always @ (posedge hclk )begin
          if(!hresetn)begin
            haddr1 <= 32'h00000000;
            haddr2 <= 32'h00000000;
            hwdata1 <= 32'h00000000;
            hwdata2 <= 32'h00000000;
            hwritereg1 <= 1'b0;
            hwritereg <= 1'b0;
          end
          else begin  
            haddr1 <= haddr;
            haddr2 <= haddr1;
            
            hwdata1 <= hwdata;
            hwdata2 <= hwdata1;
            
            hwritereg <= hwrite;
            hwritereg1 <= hwritereg;
          end  
      end    
      
      assign hrdata = prdata;
      assign hresp = 2'b00;                  
        
 endmodule

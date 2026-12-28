`timescale 1ns / 1ps

module bridge_top(
   //AHB inputs & outputs
   input hclk,
   input hresetn,
   input hwrite,
   input hreadyin,
   input [1:0]htrans,
   input [31:0]haddr,
   input [31:0]hwdata,
   
   output [31:0]hrdata,
   output [1:0]hresp,
   output hreadyout,
   
   //APB input & output
   input [31:0]prdata,
   
   output [31:0]paddr,
   output [31:0]pwdata,
   output [2:0]psel,
   output penable,
   output pwrite 
    );
    
    wire valid, hwritereg,hwritereg1;
    wire [2:0]tempselx;
    wire [31:0]haddr2,hwdata2;
    wire [31:0]haddr1,hwdata1;
    
    ahb_slave_interface ahb_slave(
         .hclk(hclk),
         .hresetn(hresetn),
         .hwrite(hwrite),
         .hreadyin(hreadyin),
         .htrans(htrans),
         .haddr(haddr),
         .hwdata(hwdata),
         .prdata(prdata),
         
         .valid(valid),
         .hwritereg(hwritereg),
         .hwritereg1(hwritereg1),
         .haddr1(haddr1),
         .haddr2(haddr2),
         .hwdata1(hwdata1),
         .hwdata2(hwdata2),
         .tempselx(tempselx),
         .hrdata(hrdata),
         .hresp(hresp)
         );
         
         apb_controller apb_ctrl(
              .hclk(hclk),
              .hresetn(hresetn),
              .valid(valid),
              .hwrite(hwrite),
              .hwritereg(hwritereg),
              .haddr(haddr1),
              .hwdata(hwdata2),
              .tempselx(tempselx),
              
              .paddr(paddr),
              .pwdata(pwdata),
              .psel(psel),
              .penable(penable),
              .pwrite(pwrite),
              .hreadyout(hreadyout)
            );
            
            
endmodule

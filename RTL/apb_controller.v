`timescale 1ns / 1ps

module apb_controller(
   input hclk,
   input hresetn,
   input valid,
   
   input hwrite,
   input hwritereg,
   
   input [31:0]haddr,
   input [31:0]hwdata,
   input [2:0]tempselx,
   
   output reg [31:0]paddr,
   output reg [31:0]pwdata,
   output reg [2:0]psel,
   output reg penable,
   output reg pwrite,
   output reg hreadyout
    );
    
    reg [2:0]state,next_state;
    
    parameter st_idle = 3'b000,
              st_wait = 3'b001,
              st_write = 3'b010,
              st_writep = 3'b011,
              st_wenablep = 3'b100,
              st_wenable = 3'b101,
              st_read = 3'b110,
              st_renable = 3'b111;
    
    always @ (posedge hclk)begin 
       if(!hresetn)
         state <= st_idle;
       else 
          state <= next_state;            
     end
    
    always @ (*)begin
     next_state = st_idle;
       case(state)
         st_idle: begin
           if(valid && hwrite)
               next_state = st_wait;
           else if(valid && !hwrite)
               next_state = st_read;
           else 
               next_state = st_idle;
         end
        
        st_wait : begin
           if(valid)
             next_state = st_writep;
           else
             next_state = st_write;
        end
        
        st_write : begin
           if(valid)
             next_state = st_wenablep;
           else
             next_state = st_wenable;
        end
      
        st_writep : begin
           next_state = st_wenablep;
        end
        
        st_wenablep : begin
           if(valid && hwritereg)
             next_state = st_writep;
           else if(valid && !hwritereg)
             next_state = st_read;
           else
             next_state = st_write;                     
       end
       
       st_wenable : begin
         if(valid && !hwrite)
           next_state = st_read;
         else if (valid && hwrite)
           next_state = st_wait;
         else
           next_state = st_idle;
       end
       
       st_read : begin
         next_state = st_renable;
       end
       
       st_renable: begin
         if(valid && !hwrite)
           next_state = st_read;
         else if (valid && hwrite)
           next_state = st_wait;
         else
           next_state = st_idle;
       end
       
       default : next_state = st_idle;
    endcase        
  end 
  
  always @ (*) begin
    paddr = 32'b0;
    pwdata = 32'b0;
    psel = 3'b000;
    penable = 1'b0;
    pwrite = 1'b0;
    hreadyout = 1'b0;
    
    case(state)
      st_idle : begin
        psel = 3'b000;
        penable = 1'b0;
        pwrite = 1'b0;
        paddr = 32'b0;
        pwdata = 32'b0;
        hreadyout = 1'b0;
      end
     
     st_wait : begin
       psel = 3'b000;
       penable = 1'b0;
       pwrite = 1'b1;
       paddr = haddr;
       pwdata = hwdata;
       hreadyout = 1'b0;
     end
     
     st_write : begin
         psel = tempselx;
         penable = 1'b0;
         pwrite = 1'b1;
         paddr = haddr;
         pwdata = hwdata;
         hreadyout = 1'b0;
      end
      
      st_writep : begin
         psel = tempselx;
         penable = 1'b0;
         pwrite = 1'b1;
         paddr = haddr;
         pwdata = hwdata;
         hreadyout = 1'b0; 
      end
      
      st_wenablep : begin
         psel = tempselx;
         penable = 1'b1;
         pwrite = 1'b1;
         paddr = haddr;
         pwdata = hwdata;
         hreadyout = 1'b1;      
       end
       
      st_wenable : begin
         psel = tempselx;
         penable = 1'b1;
         pwrite = 1'b1;
         paddr = haddr;
         pwdata = hwdata;
         hreadyout = 1'b1; 
      end
      
      st_read : begin
         psel = tempselx;
         penable = 1'b0;
         pwrite = 1'b0;
         paddr = haddr;
         pwdata = 32'b0;
         hreadyout = 1'b0;
      end
      
      st_renable : begin
         psel = tempselx;
         penable = 1'b1;
         pwrite = 1'b0;
         paddr = haddr;
         pwdata = 32'b0;
         hreadyout = 1'b1;
      end
    
     default : begin
       psel = 3'b000;
       penable = 1'b0;
       pwrite = 1'b0;
       paddr = 32'b0;
       pwdata = 32'b0;
       hreadyout = 1'b0;
     end
   endcase
  end       
                                                    
endmodule
    

`timescale 1ns / 1ps

module AHB_to_APB_tb;

    reg hclk;
    reg hresetn;

    reg hwrite;
    reg hreadyin;
    reg [1:0] htrans;
    reg [31:0] haddr;
    reg [31:0] hwdata;

    reg [31:0] prdata;

    wire [31:0] hrdata;
    wire [1:0] hresp;
    wire hreadyout;

    wire [31:0] paddr;
    wire [31:0] pwdata;
    wire [2:0] psel;
    wire penable;
    wire pwrite;

    bridge_top uut (
        .hclk(hclk),
        .hresetn(hresetn),
        .hwrite(hwrite),
        .hreadyin(hreadyin),
        .htrans(htrans),
        .haddr(haddr),
        .hwdata(hwdata),
        .hrdata(hrdata),
        .hresp(hresp),
        .hreadyout(hreadyout),
        .prdata(prdata),
        .paddr(paddr),
        .pwdata(pwdata),
        .psel(psel),
        .penable(penable),
        .pwrite(pwrite)
    );

    initial begin
        $monitor("Time=%0t | HTRANS=%b | HWRITE=%b | HADDR=%h | PSEL=%b | PENABLE=%b | PWRITE=%b | PADDR=%h | PWDATA=%h | HREADYOUT=%b | HRDATA=%h",
            $time, htrans, hwrite, haddr, psel, penable,
            pwrite, paddr, pwdata, hreadyout, hrdata);
    end

    initial begin
        hclk = 1'b0;
        forever #5 hclk = ~hclk;
    end

    initial begin
        hresetn = 1'b0;
        hwrite = 1'b0;
        hreadyin = 1'b1;
        htrans = 2'b00;
        haddr = 32'b0;
        hwdata = 32'b0;
        prdata = 32'h12345678;

        #20;
        hresetn = 1'b1;

        // Write transaction
        @(negedge hclk);
        hwrite = 1'b1;
        htrans = 2'b10;
        haddr = 32'h80000000;
        hwdata = 32'hA5A5A5A5;

        @(negedge hclk);
        htrans = 2'b00;

        repeat (8) @(negedge hclk);

        // Read transaction
        hwrite = 1'b0;
        htrans = 2'b10;
        haddr = 32'h84000000;

        @(negedge hclk);
        htrans = 2'b00;

        repeat (8) @(negedge hclk);

        #10;
        $finish;
    end

    // APB write setup checker
    initial begin
        wait ((psel == 3'b001) &&
              (penable == 1'b0) &&
              (pwrite == 1'b1));

        #1;

        if ((paddr == 32'h80000000) &&
            (pwdata == 32'hA5A5A5A5)) begin
            $display("APB WRITE SETUP PASSED");
        end
        else begin
            $display("APB WRITE SETUP FAILED");
            $display("PADDR = %h, PWDATA = %h", paddr, pwdata);
        end
    end

    // APB read access checker
    initial begin
        wait ((psel == 3'b010) &&
              (penable == 1'b1) &&
              (pwrite == 1'b0));

        #1;

        if ((paddr == 32'h84000000) &&
            (hrdata == 32'h12345678)) begin
            $display("APB READ ACCESS PASSED");
        end
        else begin
            $display("APB READ ACCESS FAILED");
            $display("PADDR = %h, HRDATA = %h", paddr, hrdata);
        end
    end
    //apb read setup checker
    initial begin
       wait((psel == 3'b010) && (penable == 1'b0) && (pwrite == 1'b0));
       
       #1;
       
       if(paddr == 32'h84000000)begin
          $display("apb read setup passed");
       end
       else begin
         $display("apb read setup failed");
       end
     end       
   //apb write access checker
    initial begin
        wait ((psel == 3'b001) &&
              (penable == 1'b1) &&
              (pwrite == 1'b1));
    
        #1;
    
        if ((paddr == 32'h80000000) &&
            (pwdata == 32'hA5A5A5A5)) begin
            $display("APB WRITE ACCESS PASSED");
        end
        else begin
            $display("APB WRITE ACCESS FAILED");
            $display("PADDR = %h, PWDATA = %h", paddr, pwdata);
        end
    end

endmodule


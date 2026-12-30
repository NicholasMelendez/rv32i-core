//Module for the Data Memory (Harvard Architecture)

module dataMem(


    input logic[31:0] wData, Addr,
    input logic clkEn, wEn,
    output logic[31:0] rData
    );


    reg[31:0] dMem [4095: 0];

    always@(posedge clkEn) begin
        
        if(wEn)
            dMem[Addr+ 3 : Addr] <= wData;
    end
    
    
    assign rData = dMem[Addr + 3 : Addr];

endmodule
    





//Module for the instruction memory (Harvard Architecture)
//Programs are connstant and cannot change throughout execution


module instructionMem(
    input logic[31:0] Pc,     
    output logic[31:0] instruction
);         

    

    reg [31:0] iMem [4095 : 0];

    assign instruction = (Pc > 4092/4)? 32'b0 : iMem[Pc/4];

endmodule


                    
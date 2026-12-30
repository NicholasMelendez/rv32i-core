//Module for the immediate generator/extender


module(
    input logic[31:0] instruction,
    input logic[2:0] alu_control,
    output logic[31:0] immediate
    );




    always_comb begin
        immediate == 32'b0;
        
        case(alu_control)
        




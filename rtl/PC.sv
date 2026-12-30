//Module for the Program Counter

module PC(
    input logic[31:0] PcNext, 
    input logic clkEn, reset,
    output logic[31:0] Pc
    );



    always@(posedge clkEn) begin

        if(reset) begin

            Pc <= 32'b0;

        end


        else begin

            Pc <= PcNext;

        end
    end
endmodule
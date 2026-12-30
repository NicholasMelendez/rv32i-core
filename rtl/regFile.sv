//Module for the Register File


module regFile(
    input logic [4:0] r1_Addr, r2_Addr, rd_Addr,
    input logic clkEn, we, reset,
    input logic [31:0] write_Data,
    output logic [31:0] r1_data, r2_data
    );

    logic [31:0] regFile [31:0];

    always_ff@(posedge clkEn) begin

        if(reset) begin
            for(integer index = 0; index <=31; index = index +1) begin
                regFile[index] <= 32'b0;
            end
        end


        else if(we) begin
            regFile[rd_Addr] <= write_Data;
        end
    end

  
   
    assign r1_data = (r1_Addr == 0)? 0 : regFile[r1_Addr];
    assign r2_data = (r2_Addr == 0)? 0 : regFile[r2_Addr];



endmodule
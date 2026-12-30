//Package for the rv32i-core ISA


package rv32i_core;


//opcode types
typedef enum logic [6:0]{
    OPCODE_R       = 7'b011_0011,
    OPCODE_I       = 7'b001_0011,
    OPCODE_LOAD    = 7'b000_0011,
    OPCODE_STORE   = 7'b010_0011,
    OPCODE_BRANCH  = 7'b110_0011,
    OPCODE_JAL     = 7'b110_1111,
    OPCODE_JALR    = 7'b110_0111,
    OPCODE_LUI     = 7'b011_0111, 
    OPCODE_AUIPC   = 7'b001_0111
}opcode_e;


typedef enum logic [2:0]{

    FUNCT3_R_ADD  = 3'b000,
    FUCNT3_R_AND  = 3'b111,
    FUNCT3_R_OR   = 3'b110,
    FUNCT3_R_XOR  = 3'b100,
    FUNCT3_R_SLL  = 3'b001,
    FUNCT3_R_SRL  = 3'b101,
    FUNCT3_R_SLT  = 3'b010,
    FUNCT3_R_SLTU = 3'b011

}funct3R_e;


typedef enum logic [2:0]{
    FUNCT3_I_ADDI  = 3'b000,
    FUNCT3_I_ANDI  = 3'b111,
    FUNCT3_I_ORI   = 3'b110,
    FUNCT3_I_XORI  = 3'b100,
    FUNCT3_I_SLTI  = 3'b010,
    FUNCT3_I_SLTIU = 3'b011,
    FUNCT3_I_SLLI  = 3'b001,
    FUNCT3_I_SRLI  = 3'b101

}funct3I_e;

typedef enum logic [2:0]{

    FUNCT3_L_LB  = 3'b000,
    FUNCT3_L_LBU = 3'b100,
    FUNCT3_L_LH  = 3'b001,
    FUNCT3_L_LHU = 3'b101,
    FUNCT3_L_LW  = 3'b010

}funct3L_e;


typedef enum logic [2:0]{



    FUNCT3_S_SB = 3'b000,
    FUNCT3_S_SH = 3'b001,
    FUNCT3_S_SW = 3'b010

}funct3S_e;

typedef enum logic [2:0]{

    FUNCT3_B_BEQ  = 3'b000,
    FUNCT3_B_BNE  = 3'b001,
    FUNCT3_B_BLT  = 3'b100,
    FUNCT3_B_BLTU = 3'b110,
    FUNCT3_B_BGE  = 3'b101,
    FUNCT3_B_BGEU = 3'b111
    
}funct3B_e;




typedef enum logic [6:0]{

    FUNCT7_BASE = 7'b000_0000,
    FUNCT7_ALT  = 7'b010_0000

}funct7_e;



typedef enum logic [2:0]{

    ALU_R = 3'b000,
    ALU_I = 3'b001,
    ALU_B = 3'b010, 
    ALU_U = 3'b011,
    ALU_J = 3'b100

}aluControl_e;

typedef enum logic [2:0]{

}immSrc_e;


endpackage : rv32i_core
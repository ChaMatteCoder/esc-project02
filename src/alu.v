// Matheus da Silva Fernandes - 12121ECP002
// ALU - Arithmetic Logic Unit do Hack Computer
// Implementação conforme "The Elements of Computing Systems"

module alu(
    input [15:0] x,           // Primeiro operando de 16 bits
    input [15:0] y,           // Segundo operando de 16 bits  
    input zx,                 // Zero the x input
    input nx,                 // Negate the x input
    input zy,                 // Zero the y input
    input ny,                 // Negate the y input
    input f,                  // Function code: 1 for add, 0 for and
    input no,                 // Negate the output
    output [15:0] out,        // Saída de 16 bits
    output zr,                // Zero flag: 1 se out == 0
    output ng                 // Negative flag: 1 se out < 0 (bit 15 = 1)
);

    // Estágio 1: Pré-processamento de X
    wire [15:0] x_after_zx;
    wire [15:0] x_after_nx;
    
    // zx: se 1, x = 0; se 0, x mantém
    assign x_after_zx = zx ? 16'b0000000000000000 : x;
    
    // nx: se 1, nega x; se 0, mantém
    assign x_after_nx = nx ? ~x_after_zx : x_after_zx;

    // Estágio 2: Pré-processamento de Y  
    wire [15:0] y_after_zy;
    wire [15:0] y_after_ny;
    
    // zy: se 1, y = 0; se 0, y mantém
    assign y_after_zy = zy ? 16'b0000000000000000 : y;
    
    // ny: se 1, nega y; se 0, mantém
    assign y_after_ny = ny ? ~y_after_zy : y_after_zy;

    // Estágio 3: Operação principal
    wire [15:0] and_result;
    wire [15:0] add_result;
    wire [15:0] f_result;
    
    // AND bit a bit
    assign and_result = x_after_nx & y_after_ny;
    
    // Adição
    assign add_result = x_after_nx + y_after_ny;
    
    // Seleção da operação: f=0 → AND, f=1 → ADD
    assign f_result = f ? add_result : and_result;

    // Estágio 4: Pós-processamento
    wire [15:0] out_before_no;
    
    // no: se 1, nega a saída; se 0, mantém
    assign out_before_no = no ? ~f_result : f_result;
    
    // Saída final
    assign out = out_before_no;

    // Estágio 5: Cálculo das flags
    // zr: 1 se toda a saída for zero
    assign zr = (out == 16'b0000000000000000) ? 1'b1 : 1'b0;
    
    // ng: 1 se o bit mais significativo for 1 (número negativo)
    assign ng = out[15];

endmodule
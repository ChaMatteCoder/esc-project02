// -----------------------------------------------------
// halfadder.v 
// Meio-somador de 1 bit (combinacional puro)
// Entradas: a, b
// Saídas: sum (a XOR b), carry (a AND b)
// -----------------------------------------------------
module halfadder(
    input wire a,
    input wire b,
    output wire sum,
    output wire carry
);

    assign sum   = a ^ b;   // XOR
    assign carry = a & b;   // AND

endmodule

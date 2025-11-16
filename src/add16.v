// Matheus da Silva Fernandes - 12121ECP002
// Add16 - Somador de 16 bits

module add16(
    input [15:0] a,
    input [15:0] b,
    output [15:0] sum
);
    // Circuito puramente combinacional usando operador nativo
    assign sum = a + b;
endmodule
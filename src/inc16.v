// Matheus da Silva Fernandes - 12121ECP002
// Inc16 - Incrementador de 16 bits

module inc16(
    input [15:0] in,
    output [15:0] out
);
    // Circuito puramente combinacional - incrementa 1
    assign out = in + 16'd1;
endmodule
// Matheus da Silva Fernandes - 12121ECP002
// Full Adder - Somador Completo de 1 bit

module fulladder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule
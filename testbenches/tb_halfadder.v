// -----------------------------------------------------
// tb_halfadder.v 
// Testbench para o meio-somador
// Testa todas as combinações de a e b
// -----------------------------------------------------
`timescale 1ns/1ps

module tb_halfadder;

    // sinais para conectar no DUT (Device Under Test)
    reg a;
    reg b;
    wire sum;
    wire carry;

    // Instancia o halfadder
    halfadder dut (
        .a(a),
        .b(b),
        .sum(sum),
        .carry(carry)
    );

    initial begin
        $display("=== TESTE DO HALF ADDER ===");
        $display(" a | b | sum | carry ");

        // Caso 0 0
        a = 0; b = 0; #10;
        $display(" %b | %b |  %b  |   %b", a, b, sum, carry);

        // Caso 0 1
        a = 0; b = 1; #10;
        $display(" %b | %b |  %b  |   %b", a, b, sum, carry);

        // Caso 1 0
        a = 1; b = 0; #10;
        $display(" %b | %b |  %b  |   %b", a, b, sum, carry);

        // Caso 1 1
        a = 1; b = 1; #10;
        $display(" %b | %b |  %b  |   %b", a, b, sum, carry);

        $display("=== FIM DO TESTE ===");
        $finish;
    end

endmodule

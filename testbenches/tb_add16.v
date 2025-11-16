// -----------------------------------------------------
// tb_add16.v 
// Testbench para o somador de 16 bits
// Testa várias combinações de números de 16 bits
// -----------------------------------------------------
`timescale 1ns/1ps

// INCLUA O MÓDULO ADD16 AQUI MESMO
module add16(
    input [15:0] a,
    input [15:0] b,
    output [15:0] sum
);
    assign sum = a + b;
endmodule

module tb_add16;
    // Sinais de entrada e saída
    reg [15:0] a;
    reg [15:0] b;
    wire [15:0] sum;

    // Instancia o add16
    add16 dut (
        .a(a),
        .b(b),
        .sum(sum)
    );

    initial begin
        $display("=== TESTE DO ADD16 (16-bit Adder) ===");
        $display(" a (dec) | b (dec) | sum (dec) | sum (bin)");
        $display("---------+---------+-----------+-----------------");

        // Teste 1: 0 + 0 = 0
        a = 16'd0; b = 16'd0; #10;
        $display(" %7d | %7d | %9d | %b", a, b, sum, sum);

        // Teste 2: 1 + 1 = 2
        a = 16'd1; b = 16'd1; #10;
        $display(" %7d | %7d | %9d | %b", a, b, sum, sum);

        // Teste 3: 255 + 1 = 256
        a = 16'd255; b = 16'd1; #10;
        $display(" %7d | %7d | %9d | %b", a, b, sum, sum);

        // Teste 4: 1000 + 2000 = 3000
        a = 16'd1000; b = 16'd2000; #10;
        $display(" %7d | %7d | %9d | %b", a, b, sum, sum);

        // Teste 5: 32767 + 1 = 32768
        a = 16'd32767; b = 16'd1; #10;
        $display(" %7d | %7d | %9d | %b", a, b, sum, sum);

        // Teste 6: 65535 + 1 = 0 (overflow)
        a = 16'd65535; b = 16'd1; #10;
        $display(" %7d | %7d | %9d | %b", a, b, sum, sum);

        // Teste 7: Padrões binários interessantes
        a = 16'b1010101010101010; b = 16'b0101010101010101; #10;
        $display(" %7d | %7d | %9d | %b", a, b, sum, sum);

        $display("=== FIM DO TESTE ===");
        $finish;
    end
endmodule
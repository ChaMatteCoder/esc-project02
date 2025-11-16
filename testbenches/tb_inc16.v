// -----------------------------------------------------
// tb_inc16.v 
// Testbench para o incrementador de 16 bits
// Testa o incremento de várias entradas
// -----------------------------------------------------
`timescale 1ns/1ps

// INCLUA O MÓDULO INC16 AQUI MESMO
module inc16(
    input [15:0] in,
    output [15:0] out
);
    assign out = in + 16'd1;
endmodule

module tb_inc16;
    // Sinais de entrada e saída
    reg [15:0] in;
    wire [15:0] out;

    // Instancia o inc16
    inc16 dut (
        .in(in),
        .out(out)
    );

    initial begin
        $display("=== TESTE DO INC16 (16-bit Incrementer) ===");
        $display(" in (dec) | out (dec) | out (bin)");
        $display("----------+-----------+-----------------");

        // Teste 1: 0 → 1
        in = 16'd0; #10;
        $display(" %8d | %9d | %b", in, out, out);

        // Teste 2: 1 → 2
        in = 16'd1; #10;
        $display(" %8d | %9d | %b", in, out, out);

        // Teste 3: 255 → 256
        in = 16'd255; #10;
        $display(" %8d | %9d | %b", in, out, out);

        // Teste 4: 32767 → 32768
        in = 16'd32767; #10;
        $display(" %8d | %9d | %b", in, out, out);

        // Teste 5: 65535 → 0 (overflow)
        in = 16'd65535; #10;
        $display(" %8d | %9d | %b", in, out, out);

        // Teste 6: Padrão binário
        in = 16'b0101010101010101; #10;
        $display(" %8d | %9d | %b", in, out, out);

        // Teste 7: Outro padrão
        in = 16'b0000000011111111; #10;
        $display(" %8d | %9d | %b", in, out, out);

        $display("=== FIM DO TESTE ===");
        $finish;
    end
endmodule
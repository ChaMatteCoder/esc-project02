// -----------------------------------------------------
// tb_fulladder.v 
// Testbench para o somador completo
// -----------------------------------------------------
`timescale 1ns/1ps

// INCLUA O MÓDULO FULLADDER AQUI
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

module tb_fulladder;
    reg a, b, cin;
    wire sum, cout;

    fulladder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $display("=== TESTE DO FULL ADDER ===");
        $display(" a | b | cin | sum | cout");
        $display("---+---+-----+-----+------");

        // Testa todas as 8 combinações
        a=0; b=0; cin=0; #10;
        $display(" %b | %b |  %b  |  %b  |  %b", a, b, cin, sum, cout);

        a=0; b=0; cin=1; #10;
        $display(" %b | %b |  %b  |  %b  |  %b", a, b, cin, sum, cout);

        a=0; b=1; cin=0; #10;
        $display(" %b | %b |  %b  |  %b  |  %b", a, b, cin, sum, cout);

        a=0; b=1; cin=1; #10;
        $display(" %b | %b |  %b  |  %b  |  %b", a, b, cin, sum, cout);

        a=1; b=0; cin=0; #10;
        $display(" %b | %b |  %b  |  %b  |  %b", a, b, cin, sum, cout);

        a=1; b=0; cin=1; #10;
        $display(" %b | %b |  %b  |  %b  |  %b", a, b, cin, sum, cout);

        a=1; b=1; cin=0; #10;
        $display(" %b | %b |  %b  |  %b  |  %b", a, b, cin, sum, cout);

        a=1; b=1; cin=1; #10;
        $display(" %b | %b |  %b  |  %b  |  %b", a, b, cin, sum, cout);

        $display("=== FIM DO TESTE ===");
        $finish;
    end
endmodule
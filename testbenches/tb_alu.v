// -----------------------------------------------------
// tb_alu.v 
// Testbench completo para a HACK ALU
// Testa as 18 funções aritméticas e lógicas
// -----------------------------------------------------
`timescale 1ns/1ps

// INCLUA O MÓDULO ALU AQUI MESMO
module alu(
    input [15:0] x,
    input [15:0] y,  
    input zx,
    input nx,
    input zy,
    input ny,
    input f,
    input no,
    output [15:0] out,
    output zr,
    output ng
);
    wire [15:0] x_after_zx, x_after_nx;
    wire [15:0] y_after_zy, y_after_ny;
    wire [15:0] and_result, add_result, f_result;
    wire [15:0] out_before_no;
    
    assign x_after_zx = zx ? 16'b0 : x;
    assign x_after_nx = nx ? ~x_after_zx : x_after_zx;
    
    assign y_after_zy = zy ? 16'b0 : y;
    assign y_after_ny = ny ? ~y_after_zy : y_after_zy;
    
    assign and_result = x_after_nx & y_after_ny;
    assign add_result = x_after_nx + y_after_ny;
    assign f_result = f ? add_result : and_result;
    
    assign out_before_no = no ? ~f_result : f_result;
    assign out = out_before_no;
    
    assign zr = (out == 16'b0) ? 1'b1 : 1'b0;
    assign ng = out[15];
endmodule

module tb_alu;
    reg [15:0] x, y;
    reg zx, nx, zy, ny, f, no;
    wire [15:0] out;
    wire zr, ng;

    // Instancia a ALU
    alu dut (
        .x(x),
        .y(y),
        .zx(zx),
        .nx(nx), 
        .zy(zy),
        .ny(ny),
        .f(f),
        .no(no),
        .out(out),
        .zr(zr),
        .ng(ng)
    );

    initial begin
        $display("=== TESTE COMPLETO DA HACK ALU ===");
        $display("Função\t\t\t\t| zx nx zy ny f no | Out (dec)\t| Out (hex)\t| zr ng");
        $display("-----------------------------------+-------------+-----------+--------+-----");
        
        // Valores de teste
        x = 16'd27;   // 0x001B
        y = 16'd13;   // 0x000D

        // 1. out = 0
        zx=1; nx=0; zy=1; ny=0; f=1; no=0; #10;
        $display("0\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b", 
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 2. out = 1  
        zx=1; nx=1; zy=1; ny=1; f=1; no=1; #10;
        $display("1\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 3. out = -1
        zx=1; nx=1; zy=1; ny=0; f=1; no=0; #10;
        $display("-1\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 4. out = x (27)
        zx=0; nx=0; zy=1; ny=1; f=0; no=0; #10;
        $display("x\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b", 
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 5. out = y (13)  
        zx=1; nx=1; zy=0; ny=0; f=0; no=0; #10;
        $display("y\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 6. out = !x
        zx=0; nx=0; zy=1; ny=1; f=0; no=1; #10;
        $display("!x\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 7. out = !y
        zx=1; nx=1; zy=0; ny=0; f=0; no=1; #10;
        $display("!y\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 8. out = -x
        zx=0; nx=0; zy=1; ny=1; f=1; no=1; #10;
        $display("-x\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 9. out = -y
        zx=1; nx=1; zy=0; ny=0; f=1; no=1; #10;
        $display("-y\t\t\t\t| %b  %b  %b  %b  %b  %b | %d\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 10. out = x + 1
        zx=0; nx=1; zy=1; ny=1; f=1; no=1; #10;
        $display("x + 1\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 11. out = y + 1
        zx=1; nx=1; zy=0; ny=1; f=1; no=1; #10;
        $display("y + 1\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 12. out = x - 1
        zx=0; nx=0; zy=1; ny=1; f=1; no=0; #10;
        $display("x - 1\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 13. out = y - 1
        zx=1; nx=1; zy=0; ny=0; f=1; no=0; #10;
        $display("y - 1\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 14. out = x + y
        zx=0; nx=0; zy=0; ny=0; f=1; no=0; #10;
        $display("x + y\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 15. out = x - y
        zx=0; nx=1; zy=0; ny=0; f=1; no=1; #10;
        $display("x - y\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 16. out = y - x
        zx=0; nx=0; zy=0; ny=1; f=1; no=1; #10;
        $display("y - x\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 17. out = x & y
        zx=0; nx=0; zy=0; ny=0; f=0; no=0; #10;
        $display("x & y\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        // 18. out = x | y
        zx=0; nx=1; zy=0; ny=1; f=0; no=1; #10;
        $display("x | y\t\t\t| %b  %b  %b  %b  %b  %b | %d\t\t| 0x%h\t| %b  %b",
                zx, nx, zy, ny, f, no, out, out, zr, ng);

        $display("=== FIM DO TESTE ===");
        $finish;
    end
endmodule
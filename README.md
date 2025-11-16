# 🚀 Project 2 - Boolean Arithmetic - Hack Computer ALU

Implementação em Verilog dos componentes aritméticos para a disciplina **Elementos de Sistemas Computacionais**, seguindo as especificações do livro "The Elements of Computing Systems" de Noam Nisan e Shimon Schocken.

## 📋 Descrição do Projeto

Este projeto implementa os componentes fundamentais para operações aritméticas e lógicas que formam a base da **Arithmetic Logic Unit (ALU)** do computador Hack. Todos os circuitos são **puramente combinacionais**.

## 🏗️ Componentes Implementados

### 1. **HalfAdder** (`halfadder.v`)
- **Função**: Meio somador de 1 bit
- **Entradas**: `a`, `b`
- **Saídas**: `sum`, `carry`
- **Operação**: 
  - `sum = a XOR b`
  - `carry = a AND b`

### 2. **FullAdder** (`fulladder.v`)
- **Função**: Somador completo de 1 bit
- **Entradas**: `a`, `b`, `cin`
- **Saídas**: `sum`, `cout`
- **Operação**:
  - `sum = a XOR b XOR cin`
  - `cout = (a AND b) OR (a AND cin) OR (b AND cin)`

### 3. **Add16** (`add16.v`)
- **Função**: Somador de 16 bits
- **Entradas**: `a[15:0]`, `b[15:0]`
- **Saídas**: `sum[15:0]`
- **Operação**: `sum = a + b`

### 4. **Inc16** (`inc16.v`)
- **Função**: Incrementador de 16 bits
- **Entradas**: `in[15:0]`
- **Saídas**: `out[15:0]`
- **Operação**: `out = in + 1`

### 5. **ALU** (`alu.v`)
- **Função**: Arithmetic Logic Unit do Hack Computer
- **Entradas**: 
  - `x[15:0]`, `y[15:0]` (operandos)
  - `zx`, `nx`, `zy`, `ny`, `f`, `no` (bits de controle)
- **Saídas**: 
  - `out[15:0]` (resultado)
  - `zr` (flag zero)
  - `ng` (flag negativo)
- **Operações Suportadas**: 18 funções aritméticas e lógicas

## 📁 Estrutura do Projeto

```
project2/
├── src/                    # Códigos Verilog dos componentes
│   ├── halfadder.v
│   ├── fulladder.v
│   ├── add16.v
│   ├── inc16.v
│   └── alu.v
├── testbenches/           # Testbenches individuais
│   ├── tb_halfadder.v
│   ├── tb_fulladder.v
│   ├── tb_add16.v
│   ├── tb_inc16.v
│   └── tb_alu.v
├── scripts/               # Scripts de automação
│   ├── run_project2.bat   # Executa todos os testes
│   └── test_individual.bat # Teste individual interativo
└── README.md              # Este arquivo
```

## 🛠️ Pré-requisitos

- **Icarus Verilog** (iverilog) - Compilador/simulador Verilog
- **GTKWave** (opcional) - Para visualização de waveforms

### Instalação no Windows:
1. Baixe o Icarus Verilog: http://bleyer.org/icarus/
2. Instale em `C:\iverilog`
3. Adicione `C:\iverilog\bin` ao PATH do sistema

## 🚀 Como Executar

### Executar Todos os Testes (Recomendado):
```bash
cd C:\iverilog\bin\project2
.\scripts\run_project2.bat
```

### Executar Testes Individuais:
```bash
cd C:\iverilog\bin\project2
.\scripts\test_individual.bat
```

### Executar Manualmente Componente por Componente:

#### 1. HalfAdder:
```bash
iverilog -o halfadder_test testbenches/tb_halfadder.v
vvp halfadder_test
```

#### 2. FullAdder:
```bash
iverilog -o fulladder_test testbenches/tb_fulladder.v
vvp fulladder_test
```

#### 3. Add16:
```bash
iverilog -o add16_test testbenches/tb_add16.v
vvp add16_test
```

#### 4. Inc16:
```bash
iverilog -o inc16_test testbenches/tb_inc16.v
vvp inc16_test
```

#### 5. ALU:
```bash
iverilog -o alu_test testbenches/tb_alu.v
vvp alu_test
```

### Visualizar Waveforms (Opcional):
```bash
gtkwave tb_alu.vcd
```

## 📊 Resultados Esperados

### HalfAdder:
```
=== TESTE DO HALF ADDER ===
 a | b | sum | carry 
 0 | 0 |  0  |   0
 0 | 1 |  1  |   0
 1 | 0 |  1  |   0
 1 | 1 |  0  |   1
=== FIM DO TESTE ===
```

### ALU (Funções Principais):
```
=== TESTE COMPLETO DA HACK ALU ===
Função                  | Out (dec)  | zr ng
-----------------------------------+--------+-----
0                       | 0          | 1  0
1                       | 1          | 0  0
-1                      | -1         | 0  1
x                       | 27         | 0  0
y                       | 13         | 0  0
x + y                   | 40         | 0  0
x - y                   | 14         | 0  0
x & y                   | 9          | 0  0
x | y                   | 31         | 0  0
```

## 🎯 Especificações Técnicas

- **Linguagem**: Verilog HDL
- **Paradigma**: Circuitos puramente combinacionais
- **Bits**: Operações de 16 bits (complemento de 2)
- **Testes**: Testbenches completos para cada componente
- **Flags**: Zero (zr) e negativo (ng) implementadas na ALU

## 🔧 Características de Implementação

- ✅ **Circuitos puramente combinacionais**
- ✅ **Sem elementos de sequência ou clock**
- ✅ **Uso de operadores nativos do Verilog**
- ✅ **Código modular e reutilizável**
- ✅ **Testes abrangentes para cada componente**
- ✅ **Documentação clara e comentada**

## 📚 Referências

- Nisan, N., & Schocken, S. (2005). *The Elements of Computing Systems*. MIT Press.
- Projeto Nand to Tetris: www.nand2tetris.org

## 👨‍💻 Autor

**Matheus da Silva Fernandes**  
- Matrícula: 12121ECP002
- Disciplina: Elementos de Sistemas Computacionais
- Universidade Federal de Uberlândia

## 📄 Licença

Este projeto é para fins educacionais como parte do curso de Elementos de Sistemas Computacionais.

---

**⭐ Se este projeto foi útil, considere dar uma estrela no repositório!**
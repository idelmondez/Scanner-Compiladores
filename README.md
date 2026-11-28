# Scanner-Compiladores

Analisador léxico (scanner) em Java, gerado com **JFlex**, para a disciplina de Compiladores do curso de Ciência da Computação (CEUB).

O scanner lê um programa-fonte e devolve a sequência de tokens com **linha e coluna** de cada um, ignorando espaços e comentários e apontando erros léxicos.

## O que ele reconhece

| Categoria | Tokens |
|---|---|
| Palavras reservadas | `program`, `class`, `final`, `if`, `else`, `while`, `return`, `read`, `print`, `void`, `new`, `int` |
| Números | inteiros (`10`), reais (`3.14`) e hexadecimais (`0xFF`) |
| Identificadores | letra seguida de letras ou dígitos |
| Operadores | relacionais (`== != >= <= > <`), aditivos (`+ -`) e multiplicativos (`* / %`) |
| Símbolos | `= ; , ( ) { } [ ] .` |
| Comentários | `// linha` e `/* bloco */` (descartados) |

### Erros léxicos detectados

- `ERRO_HEX`: prefixo hexadecimal maiúsculo (`0XFF`)
- `ERRO_FLOAT`: real sem parte inteira ou sem parte decimal (`.5`, `5.`)
- `ERRO`: qualquer caractere fora da linguagem

## Estrutura

| Arquivo | Função |
|---|---|
| `Scanner.flex` | Especificação léxica (macros e regras) |
| `Scanner.java` | Scanner gerado pelo JFlex a partir do `.flex` |
| `Main.java` | Lê `entrada.txt` e executa o scanner |
| `entrada.txt` | Programa de exemplo, com casos válidos e inválidos |
| `jflex.jar` | Gerador JFlex |

## Como executar

Requisito: JDK 8 ou superior.

```bash
# (opcional) regenerar o scanner a partir da especificação
java -jar jflex.jar Scanner.flex

# compilar e executar
javac Main.java Scanner.java
java Main
```

## Exemplo de saída

Para o `entrada.txt` do repositório:

```text
[1,1] KEYWORD: program
[1,9] IDENT: exemplo
[1,17] ABRE_CHAVE: {
[2,5] KEYWORD: int
...
[4,9] HEX: 0xFF
[5,9] FLOAT: 3.14
[6,9] ERRO_HEX: 0XFF
[7,9] ERRO_FLOAT: .5
[8,9] ERRO_FLOAT: 5.
[9,9] HEX: 0x1a3f
```

O formato é `[linha,coluna] TIPO: lexema`.

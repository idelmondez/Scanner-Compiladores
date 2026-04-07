%%

%standalone
%line
%column
%class Scanner

%{

private void printToken(String tipo, String valor) {
    System.out.println("[" + (yyline+1) + "," + (yycolumn+1) + "] " + tipo + ": " + valor);
}

%}

/* ===== MACROS ===== */
letra = [a-zA-Z]
digito = [0-9]
ident = {letra}({letra}|{digito})*

int = {digito}+
float = {digito}+"."{digito}+
hex = 0x[0-9a-fA-F]+

espaco = [ \t\r\n]+

%%

/* IGNORA ESPAÇOS */
{espaco} { }

/* COMENTÁRIOS */
"//".* { }
"/*"([^*]|\*+[^*/])*\*+"/" { }

/* ===== ERROS (ANTES DE TUDO!) ===== */
"0X"[0-9a-fA-F]+ { printToken("ERRO_HEX", yytext()); }
"."{digito}+ { printToken("ERRO_FLOAT", yytext()); }
{digito}+"." { printToken("ERRO_FLOAT", yytext()); }

/* PALAVRAS RESERVADAS */
"program" { printToken("KEYWORD", yytext()); }
"class" { printToken("KEYWORD", yytext()); }
"final" { printToken("KEYWORD", yytext()); }
"if" { printToken("KEYWORD", yytext()); }
"else" { printToken("KEYWORD", yytext()); }
"while" { printToken("KEYWORD", yytext()); }
"return" { printToken("KEYWORD", yytext()); }
"read" { printToken("KEYWORD", yytext()); }
"print" { printToken("KEYWORD", yytext()); }
"void" { printToken("KEYWORD", yytext()); }
"new" { printToken("KEYWORD", yytext()); }
"int" { printToken("KEYWORD", yytext()); }

/* NÚMEROS */
{float} { printToken("FLOAT", yytext()); }
{hex} { printToken("HEX", yytext()); }
{int} { printToken("INT", yytext()); }

/* IDENTIFICADORES */
{ident} { printToken("IDENT", yytext()); }

/* OPERADORES */
"=="|"!="|">="|"<="|">"|"<" { printToken("RELOP", yytext()); }
"+"|"-" { printToken("ADDOP", yytext()); }
"*"|"/"|"%" { printToken("MULOP", yytext()); }

/* SÍMBOLOS */
"=" { printToken("ATRIB", yytext()); }
";" { printToken("PONTO_VIRGULA", yytext()); }
"," { printToken("VIRGULA", yytext()); }
"(" { printToken("ABRE_PAR", yytext()); }
")" { printToken("FECHA_PAR", yytext()); }
"{" { printToken("ABRE_CHAVE", yytext()); }
"}" { printToken("FECHA_CHAVE", yytext()); }
"[" { printToken("ABRE_COL", yytext()); }
"]" { printToken("FECHA_COL", yytext()); }
"." { printToken("PONTO", yytext()); }

/* ERRO GENÉRICO (SEMPRE POR ÚLTIMO) */
. { printToken("ERRO", yytext()); }
%{
 #include "y.tab.h"
 #include "symbols.h"
%}

%option nounput
%option noinput

/* Patrones base */
DIGIT    [0-9]
LETTER   [a-zA-Z_]
ID       {LETTER}({LETTER}|{DIGIT})*
WS       [ \t\r\n]+
STRING   \"(\\.|[^"\\])*\"

%%

{WS}            { /* Ignorar espacios en blanco */ }

"##"[^\n]* { /* Ignorar comentario de linea */ }

"#*"([^*]|\*+[^#])*"*#"  { /* Ignorar comentario de bloque */ }

"nova"          { return NOVA; }
"mostrar"       { return MOSTRAR; }
"entero"        { return INT_TYPE; }
"decimal"       { return DOUBLE_TYPE; }
"letra"         { return CHAR_TYPE; }
"cadena"        { return STRING_TYPE; }
"logico"        { return BOOL_TYPE; }
"verdad"        { yylval.b_val = 1; return BOOL_LITERAL; }
"falso"         { yylval.b_val = 0; return BOOL_LITERAL; }

"<-"            { return ASSIGN; }
";"             { return SEMICOLON; }
"("             { return LPARENT; }
")"             { return RPARENT; }
"+"             { return PLUS; }
"-"             { return SUB; }
"*"             { return MULT; }
"/"             { return DIV; }

{DIGIT}+\.{DIGIT}+ {
    yylval.d_val = atof(yytext);
    return DOUBLE_LITERAL;
}

{DIGIT}+ {
    yylval.i_val = atoi(yytext);
    return INT_LITERAL;
}

"'"."'" {
    yylval.c_val = yytext[1];
    return CHAR_LITERAL;
}

{STRING} {
    yylval.s_val = strndup(yytext + 1, strlen(yytext) - 2);
    return STRING_LITERAL;
}

{ID} {
    SymbolEntry *node = find_entry(yytext);
    if (node == NULL) {
        node = create_entry(yytext);
    }
    yylval.entry = node;
    return IDENTIFIER;
}

%%

int yywrap() {
    return 1;
}

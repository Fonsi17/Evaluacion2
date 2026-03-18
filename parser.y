%{
#include <stdio.h>
#include "symbols.h"
#include <string.h>
#include "parser_helper.h"
int yylex();
void yyerror(const char *s);
extern FILE *yyin;
%}

%union {
    int    i_val;
    int    b_val;
    double d_val;
    char   c_val;
    char* s_val;
    int    type_enum;
    struct SymbolEntry *entry;
}

%token NOVA MOSTRAR
%token INT_TYPE CHAR_TYPE DOUBLE_TYPE BOOL_TYPE STRING_TYPE
%token SEMICOLON ASSIGN LPARENT RPARENT
%token PLUS SUB MULT DIV

%token <entry>  IDENTIFIER
%token <i_val>  INT_LITERAL
%token <d_val>  DOUBLE_LITERAL
%token <c_val>  CHAR_LITERAL
%token <b_val>  BOOL_LITERAL
%token <s_val>  STRING_LITERAL

%left PLUS SUB
%left MULT DIV

%type <type_enum> tipo_dato
%type <d_val>     expresion

%%

programa:
    programa sentencia
    | /* vacío */
    ;

sentencia:
    definicion_variable SEMICOLON
    | sentencia_mostrar SEMICOLON
    ;

tipo_dato:
    INT_TYPE      { $$ = TYPE_INT; }
    | DOUBLE_TYPE { $$ = TYPE_DOUBLE; }
    | CHAR_TYPE   { $$ = TYPE_CHAR;   }
    | STRING_TYPE { $$ = TYPE_STRING; }
    | BOOL_TYPE   { $$ = TYPE_BOOL;   }
    ;

expresion:
    INT_LITERAL                        { $$ = (double)$1; }
    | DOUBLE_LITERAL                   { $$ = $1; }
    | CHAR_LITERAL                     { $$ = (double)$1; }
    | IDENTIFIER {
        switch ($1->data_type) {
            case TYPE_INT:    $$ = (double)$1->data.i_value; break;
            case TYPE_DOUBLE: $$ = $1->data.d_value; break;
            case TYPE_BOOL:   printf("ERROR: No se puede operar con logico\n"); $$ = 0; break;
            default:          $$ = 0;
        }
    }
    | expresion PLUS expresion         { $$ = $1 + $3; }
    | expresion SUB  expresion         { $$ = $1 - $3; }
    | expresion MULT expresion         { $$ = $1 * $3; }
    | expresion DIV  expresion {
        if ($3 == 0) {
            yyerror("Division por cero");
            $$ = 0;
        } else {
            $$ = $1 / $3;
        }
    }
    | LPARENT expresion RPARENT        { $$ = $2; }
    ;

definicion_variable:
    NOVA tipo_dato IDENTIFIER ASSIGN expresion {
        $3->data_type = (DataType)$2;
        assing_numeric_value($3, $2, $5);
    }
    | NOVA tipo_dato IDENTIFIER ASSIGN STRING_LITERAL {
        $3->data_type = (DataType)$2;
        assing_string_value($3, $2, $5);
    }
    | NOVA tipo_dato IDENTIFIER ASSIGN BOOL_LITERAL {
        $3->data_type = (DataType)$2;
        $3->data.b_value = $5;
    }
    ;

sentencia_mostrar:
    MOSTRAR IDENTIFIER {
        switch ($2->data_type) {
            case TYPE_INT:    printf("%d\n",   $2->data.i_value); break;
            case TYPE_DOUBLE: printf("%f\n",   $2->data.d_value); break;
            case TYPE_CHAR:   printf("%c\n",   $2->data.c_value); break;
            case TYPE_STRING: printf("%s\n",   $2->data.s_value); break;
            case TYPE_BOOL:   printf("%s\n",   $2->data.b_value ? "verdad" : "falso"); break;
        }
    }
    | MOSTRAR STRING_LITERAL {
        printf("%s\n", $2);
        free($2);
    }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            fprintf(stderr, "No se pudo abrir: %s\n", argv[1]);
            return 1;
        }
        yyin = file;
    }

    if (yyparse() == 0) {
        printf("Compilacion exitosa!\n");
    }
    return 0;
}
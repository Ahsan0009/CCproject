%{
#include <stdio.h>
#include <stdlib.h>

extern int yylineno;     /* line number from scanner */
extern char* yytext;     /* current token text */

void yyerror(const char *s);
%}

/* ===== Tokens from your scanner.l ===== */

/* Keywords */
%token SHURU KHATAM AGAR WARNA JABTAK HAR
%token WAPAS ADAD DASHAMLAV ALFAZ
%token SAHI GALAT DIKHAO LAO KHAALI

/* Identifiers & Literals */
%token ID
%token INT_NUM FLOAT_NUM EXP_NUM
%token STRING CHAR

/* Operators */
%token ASSIGN PLUS EQ LE ARROW

/* Punctuations */
%token LBRACE RBRACE
%token LPAREN RPAREN
%token SEMI COLON COMMA

%%

/* ===== Grammar Rules ===== */

program
    : SHURU LBRACE stmt_list RBRACE KHATAM
      {
          printf("Syntax analysis successful\n");
      }
    ;

stmt_list
    : stmt stmt_list
    | stmt
    ;

stmt
    : declaration
    | assignment
    | conditional
    | loop
    | input
    | output
    ;

declaration
    : ADAD ID SEMI
    | DASHAMLAV ID SEMI
    | ALFAZ ID SEMI
    ;

assignment
    : ID ASSIGN expr SEMI
    ;

expr
    : INT_NUM
    | FLOAT_NUM
    | EXP_NUM
    | STRING
    | CHAR
    | ID
    | ID PLUS ID
    ;

conditional
    : AGAR LPAREN condition RPAREN block
    | AGAR LPAREN condition RPAREN block WARNA block
    ;

loop
    : JABTAK LPAREN condition RPAREN block
    ;

condition
    : ID EQ ID
    | ID LE INT_NUM
    ;

input
    : LAO ID SEMI
    ;

output
    : DIKHAO expr SEMI
    ;

block
    : LBRACE stmt_list RBRACE
    ;

%%

void yyerror(const char *s)
{
    printf("Syntax Error at line %d: %s, Found '%s'\n",
           yylineno, s, yytext);
}

int main(void)
{
    yyparse();
    return 0;
}

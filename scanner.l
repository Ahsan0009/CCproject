%{
#include <stdio.h>
#include <string.h>
#include "y.tab.h"

int line_num = 1;
FILE *output_file;
FILE *error_file;

void print_token(const char* token_type, const char* lexeme) {
    printf("Line %d: %s -> %s\n", line_num, token_type, lexeme);
    fprintf(output_file, "Line %d: %s -> %s\n", line_num, token_type, lexeme);
}

void print_error(const char* lexeme) {
    printf("Line %d: ERROR -> %s (invalid token)\n", line_num, lexeme);
    fprintf(error_file, "Line %d: ERROR -> %s (invalid token)\n", line_num, lexeme);
}
%}

/* Regular Expression Definitions */
DIGIT       [0-9]
LETTER      [a-zA-Z]
IDENTIFIER  {LETTER}({LETTER}|{DIGIT}|_)*
INTEGER     {DIGIT}+
FLOAT       {DIGIT}+\.{DIGIT}+
EXPONENTIAL ({INTEGER}|{FLOAT})[eE][+-]?{DIGIT}+
WHITESPACE  [ \t]+
STRING      \"([^\"\\]|\\.)*\"
CHAR        '([^'\\]|\\.)' 

%%

    /* Keywords */
"shuru"         { print_token("KEYWORD", yytext); }
"khatam"        { print_token("KEYWORD", yytext); }
"agar"          { print_token("KEYWORD", yytext); }
"warna"         { print_token("KEYWORD", yytext); }
"jabtak"        { print_token("KEYWORD", yytext); }
"har"           { print_token("KEYWORD", yytext); }
"wapas"         { print_token("KEYWORD", yytext); }
"adad"          { print_token("KEYWORD", yytext); }
"dashamlav"     { print_token("KEYWORD", yytext); }
"alfaz"         { print_token("KEYWORD", yytext); }
"sahi"          { print_token("KEYWORD", yytext); }
"galat"         { print_token("KEYWORD", yytext); }
"dikhao"        { print_token("KEYWORD", yytext); }
"lao"           { print_token("KEYWORD", yytext); }
"khaali"        { print_token("KEYWORD", yytext); }

    /* Operators */
"->"            { print_token("OPERATOR", yytext); }
"=="            { print_token("OPERATOR", yytext); }
"<="            { print_token("OPERATOR", yytext); }
"="             { print_token("OPERATOR", yytext); }
"+"             { print_token("OPERATOR", yytext); }
"-"             { print_token("OPERATOR", yytext); }
"*"             { print_token("OPERATOR", yytext); }
"/"             { print_token("OPERATOR", yytext); }

    /* Punctuations */
"{"             { print_token("PUNCTUATION", yytext); }
"}"             { print_token("PUNCTUATION", yytext); }
";"             { print_token("PUNCTUATION", yytext); }
":"             { print_token("PUNCTUATION", yytext); }
"("             { print_token("PUNCTUATION", yytext); }
")"             { print_token("PUNCTUATION", yytext); }
","             { print_token("PUNCTUATION", yytext); }

    /* Numbers */
{EXPONENTIAL}   { print_token("NUMBER_EXPONENTIAL", yytext); }
{FLOAT}         { print_token("NUMBER_FLOAT", yytext); }
{INTEGER}       { print_token("NUMBER_INTEGER", yytext); }

    /* Strings and Characters */
{STRING}        { print_token("STRING", yytext); }
{CHAR}          { print_token("CHARACTER", yytext); }

    /* Identifiers */
{IDENTIFIER}    { print_token("IDENTIFIER", yytext); }

    /* Whitespace */
{WHITESPACE}    { /* Ignore whitespace */ }

    /* Newline */
\n              { line_num++; }

    /* Error Handling - Invalid tokens */
.               { print_error(yytext); }

%%

int yywrap() {
    return 1;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        printf("Usage: %s <input_file>\n", argv[0]);
        return 1;
    }

    FILE *input_file = fopen(argv[1], "r");
    if (!input_file) {
        printf("Error: Cannot open input file %s\n", argv[1]);
        return 1;
    }

    output_file = fopen("output/tokens.txt", "w");
    error_file = fopen("output/errors.txt", "w");
    
    if (!output_file || !error_file) {
        printf("Error: Cannot create output files\n");
        return 1;
    }

    yyin = input_file;
    yylex();

    fclose(input_file);
    fclose(output_file);
    fclose(error_file);

    printf("\n✓ Tokenization complete!\n");
    printf("✓ Tokens saved to: output/tokens.txt\n");
    printf("✓ Errors saved to: output/errors.txt\n");

    return 0;
}

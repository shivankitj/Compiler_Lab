%{
#include <stdio.h>
%}

%%
[a-z]    { printf("%s\n", yytext); }
.|\n     { /* ignore other characters */ }
%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter an English sentence:\n");
    yylex();
    return 0;
}

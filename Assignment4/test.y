%{
#include <stdio.h>
%}

%%

S : 'a' ;

%%

int yylex() {
    return getchar();
}

int yyerror(char *s) {
    printf("Error\n");
    return 0;
}

int main() {
    yyparse();
    return 0;
}

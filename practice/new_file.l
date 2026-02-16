%{
#include <stdio.h>
%}

%%
    /* Note: Indented text or comments inside %% must be indented with spaces */

(a|an|the|A|An|THE)      { printf("ARTICLE: %s\n", yytext); }
(go|eat|GO|EAT)          { printf("VERB: %s\n", yytext); }
[0-9]+                   { printf("NUMBER: %s\n", yytext); }
[a-zA-Z]+                { /* Ignore other words */ }
[ \t\n]+                 { /* Ignore whitespace */ }
.                        { /* Ignore any other character */ }

%%

int main(void) 
{
    printf("Enter a sentence: ");
    yylex();
    return 0;
}

int yywrap(void) 
{
    return 1;
}

%{
#include <stdio.h>
%}

%%
(a|an|the|A|An|The|THe|THE|AN|aN|tHE|thE|tHe)      { printf("ARTICLE: %s\n", yytext); }

[a-zA-Z]+   { }
[ \t\n]+    { }
.           { }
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

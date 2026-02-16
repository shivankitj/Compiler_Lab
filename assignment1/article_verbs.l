%{
#include <stdio.h>
%}

%%
(a|an|the|A|An|The) {
    printf("ARTICLE: %s\n", yytext);
}

(is|am|are|was|were|eat|eats|ate|run|runs|ran|go|goes|went|have|has|had|Is|Am|Are|Was|Were|Eat|Eats|Ate|Run|Runs|Ran|Go|Goes|Went|Have|Has|Had) {
    printf("VERB   : %s\n", yytext);
}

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

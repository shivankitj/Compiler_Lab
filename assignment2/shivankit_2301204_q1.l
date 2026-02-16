%{
#include <stdio.h>
#include <stdlib.h>
%}

%{
FILE *outputFile;
int inMultiLineComment = 0;
%}

%%

"/*"                    { inMultiLineComment = 1; }
"*/"                    { inMultiLineComment = 0; }
"//".*                  { /* Skip single-line comments */ }
\n                      { 
                            if (!inMultiLineComment) {
                                fprintf(outputFile, "\n");
                            }
                        }
.                       {
                            if (!inMultiLineComment) {
                                fprintf(outputFile, "%s", yytext);
                            }
                        }

%%

int yywrap() {
    return 1;
}

int main(int argc, char *argv[]) {
    if (argc<3) {
        printf("Usage: %s <input_java_file> <output_java_file>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        printf("Error: Cannot open input file '%s'\n", argv[1]);
        return 1;
    }

    outputFile = fopen(argv[2], "w");
    if (outputFile == NULL) {
        printf("Error:Cannot create output file '%s'\n", argv[2]);
        fclose(yyin);
        return 1;
    }

    yylex();

    fclose(yyin);
    fclose(outputFile);
    printf("Comments removed succesfully.Output written to '%s'\n", argv[2]);
    return 0;
}

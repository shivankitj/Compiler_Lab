%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
%}

%{
FILE *outputFile;
FILE *docFile;
int inMultiLineComment= 0;
int inDocComment= 0;
char docBuffer[10000];
int docIndex=0;

void flushDocComment() {
    if (docIndex > 0) {
        fprintf(docFile, "---\n");
        fprintf(docFile, "%s", docBuffer);
        fprintf(docFile, "\n");
        docIndex = 0;
        memset(docBuffer,0,sizeof(docBuffer));
    }
}
%}

%%

"/**"                   { 
                            inDocComment = 1; 
                            inMultiLineComment = 0;
                            docIndex = 0;
                            memset(docBuffer, 0, sizeof(docBuffer));
                            docIndex += sprintf(docBuffer + docIndex, "Documentation Comment:\n");
                            docIndex += sprintf(docBuffer + docIndex, "%s\n", yytext);
                        }
"/*"                    {
                            if (!inDocComment) {
                                inMultiLineComment = 1;
                            }else{
                                docIndex += sprintf(docBuffer + docIndex, "%s\n", yytext);
                            }
                        }
"*/"                    {
                            if (inDocComment) {
                                docIndex += sprintf(docBuffer + docIndex, "%s\n", yytext);
                                flushDocComment();
                                inDocComment = 0;
                            } else {
                                inMultiLineComment = 0;
                            }
                        }
"//".*                  { 
                            if(!inDocComment && !inMultiLineComment) {
                                /* Skip single-line comments */
                            }
                        }
\n                      {
                            if(inDocComment){
                                docIndex +=sprintf(docBuffer + docIndex, "\n");
                            }else if(!inMultiLineComment){
                                fprintf(outputFile, "\n");
                            }
                        }
.                       {
                            if (inDocComment) {
                                docIndex +=sprintf(docBuffer + docIndex, "%s", yytext);
                            }else if(!inMultiLineComment) {
                                fprintf(outputFile, "%s", yytext);
                            }
                        }

%%

int yywrap() {
    return 1;
}

int main(int argc, char *argv[]) {
    if (argc < 4) {
        printf("Usage: %s <input_java_file> <output_java_file> <output_doc_file>\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        printf("Error: Cannot open input file '%s'\n", argv[1]);
        return 1;
    }

    outputFile = fopen(argv[2], "w");
    if (outputFile == NULL) {
        printf("Error: Cannot create output file '%s'\n", argv[2]);
        fclose(yyin);
        return 1;
    }

    docFile = fopen(argv[3], "w");
    if (docFile == NULL) {
        printf("Error: Cannot create documentation file '%s'\n", argv[3]);
        fclose(yyin);
        fclose(outputFile);
        return 1;
    }

    fprintf(docFile, "\nEXTRACTED DOCUMENTATION COMMENTS\n");
    yylex();

    fprintf(docFile, "\nEND OF DOCUMENTATION\n");

    fclose(yyin);
    fclose(outputFile);
    fclose(docFile);

    printf("Comments remmoved succcessfully.\n");
    printf("Clean Java code written to '%s'\n", argv[2]);
    printf("Documentattion commments written to '%s'\n", argv[3]);
    return 0;
}

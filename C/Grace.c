#include <stdio.h>
/*
	To be or not to be...
*/
#define STR(x) #x
#define XSTR(x) STR(x)
#define FT(s) int main(void){FILE*f=fopen("Grace_kid.c","w");if(!f)return 1;fprintf(f,s,10,10,9,10,10,10,10,34,34,34,34,10,34,s,34,10);fclose(f);return 0;}
FT("#include <stdio.h>%c/*%c%cTo be or not to be...%c*/%c#define STR(x) #x%c#define XSTR(x) STR(x)%c#define FT(s) int main(void){FILE*f=fopen(%cGrace_kid.c%c,%cw%c);if(!f)return 1;fprintf(f,s,10,10,9,10,10,10,10,34,34,34,34,10,34,s,34,10);fclose(f);return 0;}%cFT(%c%s%c)%c")

#include <stdio.h>

/* outside comment */
void helper(void)
{
}

int main(void)
{

/* main comment */
	char *s = "#include <stdio.h>%c%c/* outside comment */%cvoid helper(void)%c{%c}%c%cint main(void)%c{%c%c/* main comment */%c%cchar *s = %c%s%c;%c%chelper();%c%creturn (printf(s, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 34, s, 34, 10, 9, 10, 9, 10, 10));%c}%c";
	helper();
	return (printf(s, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 34, s, 34, 10, 9, 10, 9, 10, 10));
}

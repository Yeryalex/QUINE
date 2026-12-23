#include <stdio.h>

/*
outside comment
*/
void helper(void)
{
}

int main(void)
{
/*
inside comment
*/
	char *s = "#include <stdio.h>%c%c/*%coutside comment%c*/%cvoid helper(void)%c{%c}%c%cint main(void)%c{%c/*%cinside comment%c*/%c%cchar *s = %c%s%c;%c%chelper();%c%creturn (printf(s, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 34, s, 34, 10, 9, 10, 9, 10, 10));%c}%c";
	helper();
	return (printf(s, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 9, 34, s, 34, 10, 9, 10, 9, 10, 10));
}

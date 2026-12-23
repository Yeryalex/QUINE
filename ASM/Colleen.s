; outside comment
extern printf
global main

section .data
	fmt:	db "; outside comment%1$cextern printf%1$cglobal main%1$c%1$csection .data%1$c	fmt:%2$cdb %3$c%4$s%3$c,0%1$c%1$csection .text%1$chelper:%1$c%2$cret%1$c%1$cmain:%1$c; inside comment%1$c%2$cpush rbp%1$c%2$cmov rbp, rsp%1$c%2$ccall helper%1$c%2$clea rdi, [rel fmt]%1$c%2$cmov rsi, 10%1$c%2$cmov rdx, 9%1$c%2$cmov rcx, 34%1$c%2$clea r8, [rel fmt]%1$c%2$cxor eax, eax%1$c%2$ccall printf wrt ..plt%1$c%2$cpop rbp%1$c%2$cxor eax, eax%1$c%2$cret%1$c",0

section .text
helper:
	ret

main:
; inside comment
	push rbp
	mov rbp, rsp
	call helper
	lea rdi, [rel fmt]
	mov rsi, 10
	mov rdx, 9
	mov rcx, 34
	lea r8, [rel fmt]
	xor eax, eax
	call printf wrt ..plt
	pop rbp
	xor eax, eax
	ret

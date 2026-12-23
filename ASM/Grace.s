; Grace quine
extern fopen
extern fprintf
extern fclose
global main

%macro OPEN_KID 0
	push	rbp
	mov	rbp, rsp
	push	rbx
	sub	rsp, 8
	lea	rdi, [rel fname]
	lea	rsi, [rel mode]
	call	fopen wrt ..plt
	mov	rbx, rax
	test	rbx, rbx
	jz	.fail
%endmacro

%macro WRITE_KID 0
	mov	rdi, rbx
	lea	rsi, [rel fmt]
	lea	rdx, [rel fmt]
	mov	rcx, 10
	mov	r8, 9
	mov	r9, 34
	xor	eax, eax
	call	fprintf wrt ..plt
%endmacro

%macro CLOSE_KID 0
	mov	rdi, rbx
	call	fclose wrt ..plt
	xor	eax, eax
	add	rsp, 8
	pop	rbx
	pop	rbp
	ret
.fail:
	mov	eax, 1
	add	rsp, 8
	pop	rbx
	pop	rbp
	ret
%endmacro

section .data
	fname:	db "Grace_kid.s", 0
	mode:	db "w", 0
	fmt:	db "; Grace quine%2$cextern fopen%2$cextern fprintf%2$cextern fclose%2$cglobal main%2$c%2$c%%macro OPEN_KID 0%2$c%3$cpush%3$crbp%2$c%3$cmov%3$crbp, rsp%2$c%3$cpush%3$crbx%2$c%3$csub%3$crsp, 8%2$c%3$clea%3$crdi, [rel fname]%2$c%3$clea%3$crsi, [rel mode]%2$c%3$ccall%3$cfopen wrt ..plt%2$c%3$cmov%3$crbx, rax%2$c%3$ctest%3$crbx, rbx%2$c%3$cjz%3$c.fail%2$c%%endmacro%2$c%2$c%%macro WRITE_KID 0%2$c%3$cmov%3$crdi, rbx%2$c%3$clea%3$crsi, [rel fmt]%2$c%3$clea%3$crdx, [rel fmt]%2$c%3$cmov%3$crcx, 10%2$c%3$cmov%3$cr8, 9%2$c%3$cmov%3$cr9, 34%2$c%3$cxor%3$ceax, eax%2$c%3$ccall%3$cfprintf wrt ..plt%2$c%%endmacro%2$c%2$c%%macro CLOSE_KID 0%2$c%3$cmov%3$crdi, rbx%2$c%3$ccall%3$cfclose wrt ..plt%2$c%3$cxor%3$ceax, eax%2$c%3$cadd%3$crsp, 8%2$c%3$cpop%3$crbx%2$c%3$cpop%3$crbp%2$c%3$cret%2$c.fail:%2$c%3$cmov%3$ceax, 1%2$c%3$cadd%3$crsp, 8%2$c%3$cpop%3$crbx%2$c%3$cpop%3$crbp%2$c%3$cret%2$c%%endmacro%2$c%2$csection .data%2$c%3$cfname:%3$cdb %4$cGrace_kid.s%4$c, 0%2$c%3$cmode:%3$cdb %4$cw%4$c, 0%2$c%3$cfmt:%3$cdb %4$c%1$s%4$c, 0%2$c%2$csection .text%2$cmain:%2$c%3$cOPEN_KID%2$c%3$cWRITE_KID%2$c%3$cCLOSE_KID%2$c", 0

section .text
main:
	OPEN_KID
	WRITE_KID
	CLOSE_KID

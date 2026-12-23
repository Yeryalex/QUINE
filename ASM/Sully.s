extern fopen
extern fprintf
extern fclose
extern snprintf
extern strcmp
extern system
global main

section .data
	src_name:	db "Sully.s", 0
	src_fmt:	db "Sully_%d.s", 0
	bin_fmt:	db "Sully_%d", 0
	mode_w:	db "w", 0
	cmd_fmt:	db "nasm -f elf64 %s.s -o %s.o && gcc %s.o -o %s && rm -f %s.o && ./%s", 0
	fmt:	db "extern fopen%2$cextern fprintf%2$cextern fclose%2$cextern snprintf%2$cextern strcmp%2$cextern system%2$cglobal main%2$c%2$csection .data%2$c%3$csrc_name:%3$cdb %4$cSully.s%4$c, 0%2$c%3$csrc_fmt:%3$cdb %4$cSully_%%d.s%4$c, 0%2$c%3$cbin_fmt:%3$cdb %4$cSully_%%d%4$c, 0%2$c%3$cmode_w:%3$cdb %4$cw%4$c, 0%2$c%3$ccmd_fmt:%3$cdb %4$cnasm -f elf64 %%s.s -o %%s.o && gcc %%s.o -o %%s && rm -f %%s.o && ./%%s%4$c, 0%2$c%3$cfmt:%3$cdb %4$c%1$s%4$c, 0%2$c%2$csection .text%2$cmain:%2$c%3$cpush rbp%2$c%3$cmov rbp, rsp%2$c%3$csub rsp, 1088%2$c; i = %5$d%2$c%3$cmov dword [rbp - 4], %5$d%2$c%3$clea rdi, [rbp - 272]%2$c%3$cmov esi, 256%2$c%3$clea rdx, [rel src_fmt]%2$c%3$cmov ecx, [rbp - 4]%2$c%3$cxor eax, eax%2$c%3$ccall snprintf wrt ..plt%2$c%3$clea rdi, [rbp - 272]%2$c%3$clea rsi, [rel src_name]%2$c%3$ccall strcmp wrt ..plt%2$c%3$ctest eax, eax%2$c%3$cjnz .not_orig%2$c%3$cjmp .check%2$c.not_orig:%2$c%3$csub dword [rbp - 4], 1%2$c.check:%2$c%3$ccmp dword [rbp - 4], 0%2$c%3$cjl .done%2$c%3$clea rdi, [rbp - 544]%2$c%3$cmov esi, 256%2$c%3$clea rdx, [rel src_fmt]%2$c%3$cmov ecx, [rbp - 4]%2$c%3$cxor eax, eax%2$c%3$ccall snprintf wrt ..plt%2$c%3$clea rdi, [rbp - 544]%2$c%3$clea rsi, [rel mode_w]%2$c%3$ccall fopen wrt ..plt%2$c%3$ctest rax, rax%2$c%3$cjz .done%2$c%3$cmov [rbp - 552], rax%2$c%3$cmov rdi, [rbp - 552]%2$c%3$clea rsi, [rel fmt]%2$c%3$clea rdx, [rel fmt]%2$c%3$cmov ecx, 10%2$c%3$cmov r8d, 9%2$c%3$cmov r9d, 34%2$c%3$cmov eax, [rbp - 4]%2$c%3$csub rsp, 16%2$c%3$cmov [rsp], rax%2$c%3$cxor eax, eax%2$c%3$ccall fprintf wrt ..plt%2$c%3$cadd rsp, 16%2$c%3$cmov rdi, [rbp - 552]%2$c%3$ccall fclose wrt ..plt%2$c%3$clea rdi, [rbp - 816]%2$c%3$cmov esi, 256%2$c%3$clea rdx, [rel bin_fmt]%2$c%3$cmov ecx, [rbp - 4]%2$c%3$cxor eax, eax%2$c%3$ccall snprintf wrt ..plt%2$c%3$clea rdi, [rbp - 1088]%2$c%3$cmov esi, 256%2$c%3$clea rdx, [rel cmd_fmt]%2$c%3$clea rcx, [rbp - 816]%2$c%3$cmov r8, rcx%2$c%3$cmov r9, rcx%2$c%3$csub rsp, 32%2$c%3$cmov [rsp], rcx%2$c%3$cmov [rsp + 8], rcx%2$c%3$cmov [rsp + 16], rcx%2$c%3$cxor eax, eax%2$c%3$ccall snprintf wrt ..plt%2$c%3$cadd rsp, 32%2$c%3$clea rdi, [rbp - 1088]%2$c%3$ccall system wrt ..plt%2$c.done:%2$c%3$cxor eax, eax%2$c%3$cmov rsp, rbp%2$c%3$cpop rbp%2$c%3$cret%2$c", 0

section .text
main:
	push rbp
	mov rbp, rsp
	sub rsp, 1088
; i = 5
	mov dword [rbp - 4], 5
	lea rdi, [rbp - 272]
	mov esi, 256
	lea rdx, [rel src_fmt]
	mov ecx, [rbp - 4]
	xor eax, eax
	call snprintf wrt ..plt
	lea rdi, [rbp - 272]
	lea rsi, [rel src_name]
	call strcmp wrt ..plt
	test eax, eax
	jnz .not_orig
	jmp .check
.not_orig:
	sub dword [rbp - 4], 1
.check:
	cmp dword [rbp - 4], 0
	jl .done
	lea rdi, [rbp - 544]
	mov esi, 256
	lea rdx, [rel src_fmt]
	mov ecx, [rbp - 4]
	xor eax, eax
	call snprintf wrt ..plt
	lea rdi, [rbp - 544]
	lea rsi, [rel mode_w]
	call fopen wrt ..plt
	test rax, rax
	jz .done
	mov [rbp - 552], rax
	mov rdi, [rbp - 552]
	lea rsi, [rel fmt]
	lea rdx, [rel fmt]
	mov ecx, 10
	mov r8d, 9
	mov r9d, 34
	mov eax, [rbp - 4]
	sub rsp, 16
	mov [rsp], rax
	xor eax, eax
	call fprintf wrt ..plt
	add rsp, 16
	mov rdi, [rbp - 552]
	call fclose wrt ..plt
	lea rdi, [rbp - 816]
	mov esi, 256
	lea rdx, [rel bin_fmt]
	mov ecx, [rbp - 4]
	xor eax, eax
	call snprintf wrt ..plt
	lea rdi, [rbp - 1088]
	mov esi, 256
	lea rdx, [rel cmd_fmt]
	lea rcx, [rbp - 816]
	mov r8, rcx
	mov r9, rcx
	sub rsp, 32
	mov [rsp], rcx
	mov [rsp + 8], rcx
	mov [rsp + 16], rcx
	xor eax, eax
	call snprintf wrt ..plt
	add rsp, 32
	lea rdi, [rbp - 1088]
	call system wrt ..plt
.done:
	xor eax, eax
	mov rsp, rbp
	pop rbp
	ret

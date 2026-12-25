global _start

section .data
    msg     db  "Hello, world!", 10, 0

section .text

_start:
    ; print message
    mov     rax, 1    ; syscall write
    mov     rdi, 1
    mov     rsi, msg
    mov     rdx, 14
    syscall

    ; exit
    mov      rax, 60    ; syscall exit
    xor      rdi, rdi
    syscall

.global _start

.section .data
msg:
    .ascii "Hello, ARM!\n"
    len = . - msg

.section .text
_start:
    mov r0, #1          @ stdout
    ldr r1, =msg        @ message address
    ldr r2, =len        @ message length
    mov r7, #4          @ sys_write
    swi 0               @ syscall

    mov r0, #0          @ exit code
    mov r7, #1          @ sys_exit
    swi 0               @ syscall

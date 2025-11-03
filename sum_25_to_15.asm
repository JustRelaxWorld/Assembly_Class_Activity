;169649 KIMATHI AUSTIN MUTHOMI
;CLASS ACTIVITY

section .data
    result db 0

section .text
    global _start

_start:
    mov ecx, 25      ; Start value
    mov eax, 0       ; Accumulator

loop_start:
    add eax, ecx     ; Add current value
    dec ecx          ; Decrement
    cmp ecx, 14      ; Stop after 15
    jg loop_start

    ; Store result in result
    mov [result], eax

    
    mov eax, 1      ; sys_exit (exit)
    xor ebx, ebx    ; status 0
    int 0x80

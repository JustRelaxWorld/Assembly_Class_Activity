;169649 KIMATHI AUSTIN MUTHOMI
;CLASS ACTIVITY

section .data
    result db 0

section .text
    global _start

_start:
    mov ecx, 15      ; Start value
    mov eax, 0       ; Accumulator

loop_start:
    add eax, ecx     ; Add current value
    inc ecx          ; Increment
    cmp ecx, 26      ; Stop after 25
    jl loop_start

    ; Store result in result
    mov [result], eax

    mov eax, 1       ; sys_exit (exit)
    xor ebx, ebx     ; status 0
    int 0x80
;169649 KIMATHI AUSTIN MUTHOMI

section .text
    global factorial

; int factorial(int n)
factorial:
    push ebp
    mov ebp, esp
    mov eax, [ebp+8]    ; get n
    cmp eax, 1
    jbe .base_case      ; if n <= 1, return 1
    mov ecx, eax        ; ecx = n
    mov eax, 1          ; result = 1
.loop:
    mul ecx             ; eax *= ecx
    loop .loop          ; dec ecx, repeat if ecx != 0
    jmp .done
.base_case:
    mov eax, 1
.done:
    pop ebp
    ret


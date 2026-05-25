print_16:
    push ax                         ; save ax
    mov ah, 0x0E                    ; BIOS teletype output function

.print_loop:
    mov al, [bx]                    ; load the current character
    cmp al, 0                       ; check for null terminator
    je .print_done                  ; if null terminator, we're done
    int 0x10                        ; call BIOS to print the character
    inc bx                          ; move to the next character
    jmp .print_loop                 ; continue the loop

.print_done:
    pop ax                          ; restore ax
    ret                             ; return from the function
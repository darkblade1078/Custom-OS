print_hex:
    push dx                         ; save dx
    mov bx, HEX_OUT + 2             ; skip '0x' in buffer
    
    ; Clear the buffer
    mov byte [HEX_OUT + 2], '0'
    mov byte [HEX_OUT + 3], '0'
    mov byte [HEX_OUT + 4], '0'
    mov byte [HEX_OUT + 5], '0'
    
    mov cl, 12                      ; start at bit 12 (most significant nibble)

.hex_digit_loop:
    mov al, dh                      ; use dh for upper byte
    cmp cl, 8
    jge .shift_nibble
    mov al, dl                      ; use dl for lower byte
    
.shift_nibble:
    shr al, cl                      ; shift to get current nibble
    and al, 0x0F                    ; mask to 4 bits

    cmp al, 9                       ; check if 0-9
    jle .is_digit
    add al, 7                       ; convert to A-F

.is_digit:
    add al, '0'                     ; convert to ASCII
    mov [bx], al                    ; store in buffer
    inc bx                          ; next buffer position
    sub cl, 4                       ; next nibble
    jns .hex_digit_loop             ; loop until done

    mov bx, HEX_OUT                 ; point to buffer start
    call print                      ; print the string
    pop dx                          ; restore dx
    ret

HEX_OUT: db '0x0000', 0             ; buffer to hold hex output
disk_load:
    push dx                         ; save dx on the stack
    
    mov ah, 0x02                    ; BIOS read sectors function
    mov al, dh                      ; number of sectors to read
    mov ch, 0x00                    ; cylinder 0
    mov dh, 0x00                    ; head 0
    mov cl, 0x02                    ; sector 2 (first sector is 1)

    int 0x13                        ; call BIOS to read sectors

    jc disk_error                   ; if carry flag is set, there was an error

    pop dx                          ; restore dx
    cmp dh, al                      ; check if the number of sectors read matches requested
    jne disk_error                  ; if not, there was an error
    ret                             ; return from the function

disk_error:
    mov bx, DISK_ERROR_MSG           ; load error message address
    call print                      ; print the error message
    jmp $                           ; halt the system

DISK_ERROR_MSG: db 'Disk read error!', 0
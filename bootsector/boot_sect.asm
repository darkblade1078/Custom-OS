[org 0x7c00]

mov bp, 0x9000                  ; Set up stack segment
mov sp, bp                      ; Set up stack pointer

mov bx, MSG_REAL_MODE           ; Load the address of the message into BX
call print_16                   ; Print the message

call switch_to_pm               ; Switch to protected mode

jmp $

%include "16/print.asm"
%include "32/gdt.asm"
%include "32/print.asm"
%include "32/pm.asm"

[bits 32]

BEGIN_PM:
    mov ebx, MSG_PROT_MODE      ; Load the address of the message into EBX
    call print_32               ; Print the message in protected mode

    jmp $

MSG_REAL_MODE db "Started in 16-bit Mode", 0
MSG_PROT_MODE db "Started in 32-bit Mode", 0

times 510-($-$$) db 0          ; Pad the rest of the boot sector with zeros
dw 0xAA55                      ; Boot signature
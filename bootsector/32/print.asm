[bits 32]

VIDEO_MEMORY equ 0xb8000                ; Base address of video memory for text mode
WHITE_ON_BLACK equ 0x0f                 ; Attribute byte for white text on black background

print_32:
    pusha                               ; Save all general-purpose registers
    mov edx, VIDEO_MEMORY               ; Start of video memory

print_string_pm_loop:
    mov al, [ebx]                       ; Load the next character from the string into AL
    mov ah, WHITE_ON_BLACK              ; Set the attribute byte for white text on black background

    cmp al, 0                           ; Check if we've reached the null terminator
    je print_string_pm_done             ; If it's the null terminator, we're done printing

    mov [edx], ax                       ; Write the character and attribute to video memory
    add ebx, 1                          ; Move to the next video memory location
    add edx, 2                          ; Move to the next character position in video memory
    jmp print_string_pm_loop            ; Loop to process the next character

print_string_pm_done:
    popa
    ret
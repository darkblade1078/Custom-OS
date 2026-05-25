gdt_start:

gdt_null:
    dd 0x0                              ; Null descriptor
    dd 0x0

gdt_code:
    dw 0xffff                           ; Limit (0-15)
    dw 0x0                              ; (0-15)
    db 0x0                              ; (16-23)
    db 10011010b                        ; 1st flags: present, ring 0, code segment
    db 11001111b                        ; 2nd flags: granularity, 32-bit segment
    db 0x0                              ; (24-31)

gdt_data:
    dw 0xffff                           ; Limit (0-15)
    dw 0x0                              ; (0-15)
    db 0x0                              ; (16-23)
    db 10010010b                        ; 1st flags: present, ring 0, data segment
    db 11001111b                        ; 2nd flags: granularity, 32-bit segment
    db 0x0                              ; (24-31)

gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1          ; Limit (size of GDT - 1)
    dd gdt_start                        ; Base address of GDT


CODE_SEG equ gdt_code - gdt_start
DATA_SEG equ gdt_data - gdt_start
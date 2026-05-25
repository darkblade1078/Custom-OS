[bits 16]

switch_to_pm:
    cli                             ; Disable interrupts
    lgdt [gdt_descriptor]           ; Load the GDT descriptor

    mov eax, cr0                    ; Get current value of CR0
    or eax, 0x1                     ; Set the PE bit (Protection Enable)
    mov cr0, eax                    ; Write back to CR0

    jmp CODE_SEG:init_pm            ; Far jump to flush the instruction pipeline

[bits 32]
init_pm:
    mov ax, DATA_SEG                ; Load the data segment selector
    mov ds, ax                      ; Set DS
    mov ss, ax                      ; Set SS
    mov es, ax                      ; Set ES
    mov fs, ax                      ; Set FS
    mov gs, ax                      ; Set GS

    mov ebp, 0x90000                ; Set up stack segment
    mov esp, ebp                    ; Set up stack pointer

    call BEGIN_PM                   ; Call the main function in protected mode
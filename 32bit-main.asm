[org 0x7C00]
    mov bp, 0x9000
    mov sp, bp
    
    mov bx, MSG_RM
    call print

    call switch_to_pm
    jmp $

%include "boot_sect_print.asm"
%include "32bit-gdt.asm"
%include "32bit-print.asm"
%include "32bit-switch.asm"

[bits 32]
BEGIN_PM:
    mov ebx, MSG_PM
    call print_string_pm
    jmp $

MSG_RM db "Started in 16-bit real mode", 0
MSG_PM db "Started in 32-bit protected mode", 0

times 510 - ($-$$) db 0
dw 0xaa55
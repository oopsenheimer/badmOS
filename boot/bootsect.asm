[org 0x7C00]
KERNEL_OFFSET equ 0x1000

    mov [BOOT_DRIVE], dl
    mov bp, 0x9000
    mov sp, bp

    mov bx, MSG_RM
    call print
    call print_nl

    call load_kernel
    call switch_to_pm
    jmp $

%include "boot/print.asm"
%include "boot/print_hex.asm"
%include "boot/disk.asm"
%include "boot/gdt.asm"
%include "boot/32bit_print.asm"
%include "boot/switch_pm.asm"

[bits 16]
load_kernel:
    mov bx, MSG_KERNEL
    call print
    call print_nl

    mov bx, KERNEL_OFFSET
    mov dh, 2
    mov dl, [BOOT_DRIVE]
    call disk_load
    ret


[bits 32]
BEGIN_PM:
    mov ebx, MSG_PM
    call print_string_pm
    call KERNEL_OFFSET
    jmp $

BOOT_DRIVE db 0
MSG_RM db "Started in 16-bit Real Mode", 0
MSG_PM db "Started in 32-bit Protected Mode", 0
MSG_KERNEL db "Loading Kernel into memory", 0

times 510 - ($-$$) db 0
dw 0xaa55
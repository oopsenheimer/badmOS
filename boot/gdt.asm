gdt_start:

gdt_null:
    dd 0x0
    dd 0x0

gdt_code:
    dw 0xffff       ; Segment Limits (0-15)
    dw 0x0          ; Base (0-15)
    db 0x0          ; Base (16-23)
    db 10011010b    ; 1 st flags : ( present )1 ( privilege )00 ( descriptor type )1 
                    ; type flags : ( code )1 ( conforming )0 ( readable )1 ( accessed )0
    db 11001111b    ; 2 nd flags : ( granularity )1 (32 - bit default )1 (64 - bit seg )0 ( AVL )0 and Limtis (16-19)
    db 0x0          ; Base (24-31)

gdt_data:
    ; same as the code segement except TYPE FLAGS
    dw 0xffff       ; Segment Limits (0-15)
    dw 0x0          ; Base (0-15)
    db 0x0          ; Base (16-23)
    db 10010010b    ; 1 st flags : ( present )1 ( privilege )00 ( descriptor type )1 
                    ; type flags : ( code )0 ( expand down )0 ( writable )1 ( accessed )0
    db 11001111b    ; 2 nd flags : ( granularity )1 (32 - bit default )1 (64 - bit seg )0 ( AVL )0 and Limtis (16-19)
    db 0x0          ; Base (24-31)

gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1 ; Size of the GDT (the last valid address)
    dd gdt_start ; Start of the GDT

CODE_SEG equ gdt_code - gdt_start
DATA_SEG equ gdt_data - gdt_start
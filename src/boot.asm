[org 0x7c00]
bits 16

KERNEL_OFFSET equ 0x7e00
KERNEL_SECTORS equ 12

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7c00
    sti

    mov [BOOT_DRIVE], dl

    mov bx, KERNEL_OFFSET   ; RAM adresi
    mov cl, 2               ; 2. sektörden başla
    mov si, KERNEL_SECTORS  ; toplam okunacak sektör sayısı

load_loop:
    mov ah, 0x02
    mov al, 0x01            ; 1 sektör oku
    mov ch, 0x00
    mov dh, 0x00
    mov dl, [BOOT_DRIVE]
    int 0x13
    jc disk_error

    add bx, 512             ; sonraki RAM adresi
    inc cl                  ; sonraki sektör
    dec si
    jnz load_loop

    jmp 0x0000:KERNEL_OFFSET

disk_error:
    mov ah, 0x0e
    mov al, 'E'
    int 0x10
    jmp $

BOOT_DRIVE db 0

times 510-($-$$) db 0
dw 0xaa55

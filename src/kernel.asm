[org 0x7e00]
bits 16

jmp start

input_buffer   times 128 db 0
last_command   times 128 db 0
password_input times 32  db 0

password_value db '1234', 0
username_value db 'Nefise', 0

menu_index db 0

msg_login_top1 db '========================================', 0
msg_login_top2 db '        Nefise Mini OS - Login          ', 0
msg_login_top3 db '========================================', 0
msg_login_date db 'Tarih : 02.04.2026', 0
msg_login_time db 'Saat  : 19:30', 0
msg_login_user db 'Kullanici: ', 0
msg_pass       db 'Sifre giriniz: ', 0
msg_ok         db 'Giris basarili. Hosgeldin ', 0
msg_fail       db 'Hatali sifre!', 0
msg_lock1      db 'Cok fazla hatali giris.', 0
msg_lock2      db 'Sistem kilitlendi.', 0

msg_gui_top1 db '========================================', 0
msg_gui_top2 db '           NEFISE MINI OS GUI           ', 0
msg_gui_top3 db '========================================', 0
msg_gui_info db 'Ok tuslari ile sec, Enter ile ac.', 0

msg_menu_shell_sel db '> Shell', 0
msg_menu_shell     db '  Shell', 0
msg_menu_info_sel  db '> Sistem Bilgisi', 0
msg_menu_info      db '  Sistem Bilgisi', 0
msg_menu_about_sel db '> Hakkinda', 0
msg_menu_about     db '  Hakkinda', 0
msg_menu_exit_sel  db '> Cikis', 0
msg_menu_exit      db '  Cikis', 0

msg_shell_banner1 db '========================================', 0
msg_shell_banner2 db '         Nefise Mini OS Shell           ', 0
msg_shell_banner3 db '========================================', 0
msg_status        db '[Durum] Sistem hazir | Real Mode | 16-bit', 0
msg_prompt        db 'NefiseOS > ', 0

msg_unknown db 'Bilinmeyen komut', 0
msg_hello   db 'Merhaba Nefise!', 0
msg_about1  db 'Bu sistem BIOS interruptlari ile calisir.', 0
msg_about2  db 'Bootloader diskten kernel yukler ve calistirir.', 0
msg_about3  db 'Bu arayuz metin tabanli basit GUI mantigindadir.', 0
msg_ver     db 'Surum: Nefise Mini OS v0.9', 0
msg_color   db 'Ekran yenilendi.', 0
msg_time    db 'Saat: 19:30', 0
msg_date    db 'Tarih: 02.04.2026', 0
msg_info1   db 'Kernel: 16-bit Assembly', 0
msg_info2   db 'Mod: Real Mode', 0
msg_info3   db 'Girdi: BIOS INT 16h', 0
msg_info4   db 'Cikti: BIOS INT 10h', 0
msg_user    db 'Kullanici: ', 0
msg_logout  db 'Oturum kapatildi.', 0
msg_back    db 'Devam icin bir tusa basin...', 0
msg_shell_started db 'NefiseOS shell baslatildi.', 0
msg_shell_return  db 'Shell moduna donuldu.', 0

msg_files     db 'Dosyalar: notlar.txt, bilgi.txt, sistem.log', 0
msg_open_file db 'Ornek dosya acildi: notlar.txt', 0
msg_calc_help db 'Komutlar: topla, cikar, carp, bol', 0
msg_add_info  db 'Toplama islemi modulu hazirlandi.', 0
msg_sub_info  db 'Cikarma islemi modulu hazirlandi.', 0
msg_mul_info  db 'Carpma islemi modulu hazirlandi.', 0
msg_div_info  db 'Bolme islemi modulu hazirlandi.', 0

msg_help1   db 'Komutlar:', 0
msg_help2   db 'menu      -> GUI menuyu gosterir', 0
msg_help3   db 'yardim    -> tum komutlari listeler', 0
msg_help4   db 'merhaba   -> selamlama mesaji', 0
msg_help5   db 'temizle   -> ekrani temizler', 0
msg_help6   db 'yeniden   -> sistemi yeniden baslatir', 0
msg_help7   db 'hakkinda  -> sistem aciklamasi', 0
msg_help8   db 'versiyon  -> surum bilgisi', 0
msg_help9   db 'echo ...  -> yazilan metni tekrar basar', 0
msg_help10  db 'renk      -> ekrani yeniler', 0
msg_help11  db 'saat      -> saat bilgisini gosterir', 0
msg_help12  db 'bilgi     -> teknik bilgi gosterir', 0
msg_help13  db 'kullanici -> aktif kullaniciyi gosterir', 0
msg_help14  db 'cikis     -> giris ekranina doner', 0
msg_help15  db 'tarih     -> tarih bilgisini gosterir', 0
msg_help16  db 'desktop   -> GUI menuyu acar', 0
msg_help17  db 'dosyalar  -> ornek dosya listesini gosterir', 0
msg_help18  db 'ac        -> ornek dosya acma mesaji', 0
msg_help19  db 'hesapla   -> hesap makinesi yardimi', 0
msg_help20  db 'topla     -> toplama islemi bilgisi', 0
msg_help21  db 'cikar     -> cikarma islemi bilgisi', 0
msg_help22  db 'carp      -> carpma islemi bilgisi', 0
msg_help23  db 'bol       -> bolme islemi bilgisi', 0

cmd_menu    db 'menu', 0
cmd_help    db 'yardim', 0
cmd_hello   db 'merhaba', 0
cmd_clear   db 'temizle', 0
cmd_reboot  db 'yeniden', 0
cmd_about   db 'hakkinda', 0
cmd_ver     db 'versiyon', 0
cmd_echo    db 'echo ', 0
cmd_color   db 'renk', 0
cmd_time    db 'saat', 0
cmd_info    db 'bilgi', 0
cmd_user    db 'kullanici', 0
cmd_exit    db 'cikis', 0
cmd_date    db 'tarih', 0
cmd_desktop db 'desktop', 0
cmd_files   db 'dosyalar', 0
cmd_open    db 'ac', 0
cmd_calc    db 'hesapla', 0
cmd_add     db 'topla', 0
cmd_sub     db 'cikar', 0
cmd_mul     db 'carp', 0
cmd_div     db 'bol', 0

start:
    call clear_screen
    call login_screen
    call gui_menu

main_loop:
    mov si, msg_prompt
    call print_string

    mov di, input_buffer
    call read_line

    mov si, input_buffer
    mov al, [si]
    cmp al, 0
    je main_loop

    mov si, input_buffer
    mov di, cmd_menu
    call strcmp
    cmp al, 1
    je do_menu

    mov si, input_buffer
    mov di, cmd_help
    call strcmp
    cmp al, 1
    je do_help

    mov si, input_buffer
    mov di, cmd_hello
    call strcmp
    cmp al, 1
    je do_hello

    mov si, input_buffer
    mov di, cmd_clear
    call strcmp
    cmp al, 1
    je do_clear

    mov si, input_buffer
    mov di, cmd_reboot
    call strcmp
    cmp al, 1
    je do_reboot

    mov si, input_buffer
    mov di, cmd_about
    call strcmp
    cmp al, 1
    je do_about

    mov si, input_buffer
    mov di, cmd_ver
    call strcmp
    cmp al, 1
    je do_version

    mov si, input_buffer
    mov di, cmd_color
    call strcmp
    cmp al, 1
    je do_color

    mov si, input_buffer
    mov di, cmd_time
    call strcmp
    cmp al, 1
    je do_time

    mov si, input_buffer
    mov di, cmd_info
    call strcmp
    cmp al, 1
    je do_info

    mov si, input_buffer
    mov di, cmd_user
    call strcmp
    cmp al, 1
    je do_user

    mov si, input_buffer
    mov di, cmd_exit
    call strcmp
    cmp al, 1
    je do_exit

    mov si, input_buffer
    mov di, cmd_date
    call strcmp
    cmp al, 1
    je do_date

    mov si, input_buffer
    mov di, cmd_desktop
    call strcmp
    cmp al, 1
    je do_desktop

    mov si, input_buffer
    mov di, cmd_files
    call strcmp
    cmp al, 1
    je do_files

    mov si, input_buffer
    mov di, cmd_open
    call strcmp
    cmp al, 1
    je do_open

    mov si, input_buffer
    mov di, cmd_calc
    call strcmp
    cmp al, 1
    je do_calc

    mov si, input_buffer
    mov di, cmd_add
    call strcmp
    cmp al, 1
    je do_add

    mov si, input_buffer
    mov di, cmd_sub
    call strcmp
    cmp al, 1
    je do_sub

    mov si, input_buffer
    mov di, cmd_mul
    call strcmp
    cmp al, 1
    je do_mul

    mov si, input_buffer
    mov di, cmd_div
    call strcmp
    cmp al, 1
    je do_div

    mov si, input_buffer
    mov di, cmd_echo
    call starts_with
    cmp al, 1
    je do_echo

    mov si, msg_unknown
    call print_string
    call new_line
    jmp main_loop

login_screen:
    mov cx, 3

.login_retry:
    call clear_screen

    mov si, msg_login_top1
    call print_string
    call new_line
    mov si, msg_login_top2
    call print_string
    call new_line
    mov si, msg_login_top3
    call print_string
    call new_line
    call new_line

    mov si, msg_login_date
    call print_string
    call new_line
    mov si, msg_login_time
    call print_string
    call new_line
    mov si, msg_login_user
    call print_string
    mov si, username_value
    call print_string
    call new_line
    call new_line

    mov si, msg_pass
    call print_string

    mov di, password_input
    call read_password

    mov si, password_input
    mov di, password_value
    call strcmp
    cmp al, 1
    je .login_ok

    call new_line
    mov si, msg_fail
    call print_string
    call new_line
    call new_line

    dec cx
    jz .locked
    jmp .login_retry

.locked:
    mov si, msg_lock1
    call print_string
    call new_line
    mov si, msg_lock2
    call print_string
    call new_line
.lock_hang:
    jmp .lock_hang

.login_ok:
    call new_line
    mov si, msg_ok
    call print_string
    mov si, username_value
    call print_string
    call new_line
    call new_line
    ret

gui_menu:
    mov byte [menu_index], 0

.gui_loop:
    call draw_gui
    mov ah, 0x00
    int 0x16

    cmp ah, 0x48
    je .up_key

    cmp ah, 0x50
    je .down_key

    cmp al, 13
    je .enter_key

    jmp .gui_loop

.up_key:
    mov al, [menu_index]
    cmp al, 0
    je .gui_loop
    dec byte [menu_index]
    jmp .gui_loop

.down_key:
    mov al, [menu_index]
    cmp al, 3
    je .gui_loop
    inc byte [menu_index]
    jmp .gui_loop

.enter_key:
    mov al, [menu_index]
    cmp al, 0
    je .open_shell
    cmp al, 1
    je .open_info
    cmp al, 2
    je .open_about
    cmp al, 3
    je .open_exit
    jmp .gui_loop

.open_shell:
    call clear_screen
    call draw_shell_home
    jmp main_loop

.open_info:
    call clear_screen
    mov si, msg_info1
    call print_string
    call new_line
    mov si, msg_info2
    call print_string
    call new_line
    mov si, msg_info3
    call print_string
    call new_line
    mov si, msg_info4
    call print_string
    call new_line
    call new_line
    mov si, msg_back
    call print_string
    mov ah, 0x00
    int 0x16
    jmp .gui_loop

.open_about:
    call clear_screen
    mov si, msg_about1
    call print_string
    call new_line
    mov si, msg_about2
    call print_string
    call new_line
    mov si, msg_about3
    call print_string
    call new_line
    call new_line
    mov si, msg_back
    call print_string
    mov ah, 0x00
    int 0x16
    jmp .gui_loop

.open_exit:
    call clear_screen
    call login_screen
    mov byte [menu_index], 0
    jmp .gui_loop

draw_gui:
    call clear_screen

    mov si, msg_gui_top1
    call print_string
    call new_line
    mov si, msg_gui_top2
    call print_string
    call new_line
    mov si, msg_gui_top3
    call print_string
    call new_line
    call new_line

    mov si, msg_gui_info
    call print_string
    call new_line
    call new_line

    mov al, [menu_index]
    cmp al, 0
    je .shell_sel
    mov si, msg_menu_shell
    call print_string
    jmp .after_shell
.shell_sel:
    mov si, msg_menu_shell_sel
    call print_string
.after_shell:
    call new_line

    mov al, [menu_index]
    cmp al, 1
    je .info_sel
    mov si, msg_menu_info
    call print_string
    jmp .after_info
.info_sel:
    mov si, msg_menu_info_sel
    call print_string
.after_info:
    call new_line

    mov al, [menu_index]
    cmp al, 2
    je .about_sel
    mov si, msg_menu_about
    call print_string
    jmp .after_about
.about_sel:
    mov si, msg_menu_about_sel
    call print_string
.after_about:
    call new_line

    mov al, [menu_index]
    cmp al, 3
    je .exit_sel
    mov si, msg_menu_exit
    call print_string
    jmp .after_exit
.exit_sel:
    mov si, msg_menu_exit_sel
    call print_string
.after_exit:
    call new_line

    ret

draw_shell_home:
    mov si, msg_shell_banner1
    call print_string
    call new_line
    mov si, msg_shell_banner2
    call print_string
    call new_line
    mov si, msg_shell_banner3
    call print_string
    call new_line
    mov si, msg_status
    call print_string
    call new_line
    call new_line
    mov si, msg_shell_started
    call print_string
    call new_line
    call new_line
    ret

do_menu:
    call gui_menu
    jmp main_loop

do_help:
    mov si, msg_help1
    call print_string
    call new_line
    mov si, msg_help2
    call print_string
    call new_line
    mov si, msg_help3
    call print_string
    call new_line
    mov si, msg_help4
    call print_string
    call new_line
    mov si, msg_help5
    call print_string
    call new_line
    mov si, msg_help6
    call print_string
    call new_line
    mov si, msg_help7
    call print_string
    call new_line
    mov si, msg_help8
    call print_string
    call new_line
    mov si, msg_help9
    call print_string
    call new_line
    mov si, msg_help10
    call print_string
    call new_line
    mov si, msg_help11
    call print_string
    call new_line
    mov si, msg_help12
    call print_string
    call new_line
    mov si, msg_help13
    call print_string
    call new_line
    mov si, msg_help14
    call print_string
    call new_line
    mov si, msg_help15
    call print_string
    call new_line
    mov si, msg_help16
    call print_string
    call new_line
    mov si, msg_help17
    call print_string
    call new_line
    mov si, msg_help18
    call print_string
    call new_line
    mov si, msg_help19
    call print_string
    call new_line
    mov si, msg_help20
    call print_string
    call new_line
    mov si, msg_help21
    call print_string
    call new_line
    mov si, msg_help22
    call print_string
    call new_line
    mov si, msg_help23
    call print_string
    call new_line
    jmp main_loop

do_hello:
    mov si, msg_hello
    call print_string
    call new_line
    jmp main_loop

do_clear:
    call clear_screen
    call draw_shell_home
    jmp main_loop

do_reboot:
    int 0x19
    jmp $

do_about:
    mov si, msg_about1
    call print_string
    call new_line
    mov si, msg_about2
    call print_string
    call new_line
    mov si, msg_about3
    call print_string
    call new_line
    jmp main_loop

do_version:
    mov si, msg_ver
    call print_string
    call new_line
    jmp main_loop

do_color:
    call clear_screen
    mov si, msg_color
    call print_string
    call new_line
    call new_line
    call draw_shell_home
    jmp main_loop

do_time:
    mov si, msg_time
    call print_string
    call new_line
    jmp main_loop

do_date:
    mov si, msg_date
    call print_string
    call new_line
    jmp main_loop

do_info:
    mov si, msg_info1
    call print_string
    call new_line
    mov si, msg_info2
    call print_string
    call new_line
    mov si, msg_info3
    call print_string
    call new_line
    mov si, msg_info4
    call print_string
    call new_line
    jmp main_loop

do_user:
    mov si, msg_user
    call print_string
    mov si, username_value
    call print_string
    call new_line
    jmp main_loop

do_exit:
    mov si, msg_logout
    call print_string
    call new_line
    call new_line
    call login_screen
    call gui_menu
    jmp main_loop

do_desktop:
    call gui_menu
    call clear_screen
    call draw_shell_home
    mov si, msg_shell_return
    call print_string
    call new_line
    jmp main_loop

do_files:
    mov si, msg_files
    call print_string
    call new_line
    jmp main_loop

do_open:
    mov si, msg_open_file
    call print_string
    call new_line
    jmp main_loop

do_calc:
    mov si, msg_calc_help
    call print_string
    call new_line
    jmp main_loop

do_add:
    mov si, msg_add_info
    call print_string
    call new_line
    jmp main_loop

do_sub:
    mov si, msg_sub_info
    call print_string
    call new_line
    jmp main_loop

do_mul:
    mov si, msg_mul_info
    call print_string
    call new_line
    jmp main_loop

do_div:
    mov si, msg_div_info
    call print_string
    call new_line
    jmp main_loop

do_echo:
    mov si, input_buffer
    add si, 5
    call print_string
    call new_line
    jmp main_loop

print_string:
.print_next:
    lodsb
    cmp al, 0
    je .done
    mov ah, 0x0e
    int 0x10
    jmp .print_next
.done:
    ret

new_line:
    mov ah, 0x0e
    mov al, 13
    int 0x10
    mov al, 10
    int 0x10
    ret

read_password:
    mov bx, di

.read_char:
    mov ah, 0x00
    int 0x16

    cmp al, 13
    je .enter

    cmp al, 8
    je .backspace

    cmp al, 32
    jb .read_char

    cmp bx, password_input + 30
    jae .read_char

    mov [bx], al
    inc bx

    mov ah, 0x0e
    mov al, '*'
    int 0x10
    jmp .read_char

.backspace:
    cmp bx, di
    je .read_char

    dec bx
    mov byte [bx], 0

    mov ah, 0x0e
    mov al, 8
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 8
    int 0x10
    jmp .read_char

.enter:
    mov byte [bx], 0
    ret

read_line:
    mov bx, di

.read_char:
    mov ah, 0x00
    int 0x16

    cmp ah, 0x48
    je .load_last

    cmp al, 13
    je .enter

    cmp al, 8
    je .backspace

    cmp al, 32
    jb .read_char

    cmp bx, input_buffer + 126
    jae .read_char

    mov [bx], al
    inc bx

    mov ah, 0x0e
    int 0x10
    jmp .read_char

.load_last:
    cmp bx, di
    jne .read_char

    mov si, last_command

.copy_last:
    lodsb
    cmp al, 0
    je .read_char

    cmp bx, input_buffer + 126
    jae .read_char

    mov [bx], al
    inc bx

    mov ah, 0x0e
    int 0x10
    jmp .copy_last

.backspace:
    cmp bx, di
    je .read_char

    dec bx
    mov byte [bx], 0

    mov ah, 0x0e
    mov al, 8
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 8
    int 0x10
    jmp .read_char

.enter:
    mov byte [bx], 0

    mov si, di
    mov di, last_command

.save_last:
    lodsb
    mov [di], al
    inc di
    cmp al, 0
    jne .save_last

    call new_line
    ret

strcmp:
.compare_loop:
    mov al, [si]
    mov bl, [di]

    cmp al, bl
    jne .not_equal

    cmp al, 0
    je .equal

    inc si
    inc di
    jmp .compare_loop

.equal:
    mov al, 1
    ret

.not_equal:
    mov al, 0
    ret

starts_with:
.prefix_loop:
    mov al, [di]
    cmp al, 0
    je .match

    mov ah, [si]
    cmp ah, al
    jne .no_match

    inc si
    inc di
    jmp .prefix_loop

.match:
    mov al, 1
    ret

.no_match:
    mov al, 0
    ret

clear_screen:
    mov ax, 0x0003
    int 0x10
    ret

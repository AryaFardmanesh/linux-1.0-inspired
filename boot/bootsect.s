;
; boot/bootsect.asm - BIOS boot sector
;
; Part of the linux-1.0-inspired project.
; An educational x86 bootloader inspired by Linux 1.0.
;
; Originally inspired by the Linux 1.0 boot sector.
; Rewritten for educational purposes.
;
; Copyright (C) 2026  Arya Fardmanesh
;
; This file is free software; you can redistribute it and/or
; modify it under the terms of the GNU General Public License
; as published by the Free Software Foundation; either version 2
; of the License, or (at your option) any later version.
;

[org 0]
[bits 16]

start:
	mov [cs:boot_drive], dl
	jmp main

boot_drive:
	db 0

main:
	mov al, 'A'
	call print_char

self_relocation:
	cli

	; Boot sector origin
	mov ax, 0x07C0
	mov ds, ax
	xor si, si

	; Boot sector destination
	mov ax, 0x9000
	mov es, ax
	xor di, di

	mov cx, 256 ; Equal 512 bytes (boot sector size)
	cld
	rep movsw

	jmp 0x9000:step_2

step_2:
	mov ax, cs
	mov ds, ax
	mov es, ax

	mov ss, ax
	mov sp, 0xFFFE

	sti

	mov al, '2'
	call print_char

step_3:
	mov ax, 0x9000
	mov es, ax
	mov bx, 0x0200

	mov ah, 0x2
	mov al, 0x2

	xor ch, ch
	mov cl, 0x2

	xor dh, dh
	mov dl, [boot_drive]

	int 0x13
	jc failed_read_setup

	mov al, '3'
	call print_char

	jmp halt_loop

failed_read_setup:
	mov al, 'F'
	call print_char

	jmp halt_loop

halt_loop:
	hlt
	jmp halt_loop

;
; void print_char(char al);
;
print_char:
	mov ah, 0x0E
	xor bh, bh
	int 0x10
	ret

end_sector:
	times 510 - ($ - $$) db 0
	dw 0xAA55

; ; Global variables
; %define SYSSIZE    DEF_SYSSEG
; %define SETUPSECS  4
; %define BOOTSEG    0x07C0
; %define INITSEG    DEF_INITSEG
; %define SETUPSEG   DEF_SETUPSEG
; %define SYSSEG     DEF_SYSSEG

; %ifndef SVGA_MODE
; %define SVGA_MODE ASK_VGA
; %endif
; %ifndef RAMDISK
; %define RAMDISK 0
; %endif 
; %ifndef CONFIG_ROOT_RDONLY
; %define CONFIG_ROOT_RDONLY 0
; %endif

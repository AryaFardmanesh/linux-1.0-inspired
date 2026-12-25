%ifndef _UTILS_8086
%define _UTILS_8086

;
; void halt_loop(void);
;
; halt_loop:
; 	hlt
; 	jmp halt_loop
; ---------------- end halt_loop ----------------

;
; void putchr(char al)
;
putchr:
	mov ah, 0x0E
	xor bh, bh
	int 0x10
	ret
; ---------------- end putchr ----------------

;
; void putstr(char *si)
;
putstr:
	push ax
	push bx
	push si

	mov ah, 0x0E
	xor bh, bh

.loop:
	mov al, [si]

	test al, al
	jz .done

	int 0x10

	inc si
	jmp .loop

.done:
	pop si
	pop bx
	pop ax
	ret
; ---------------- end putstr ----------------

;
; void putreg(word_t ax);
;
putreg:
	ret
; ---------------- end putreg ----------------

%endif

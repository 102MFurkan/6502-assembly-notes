; ============================================================
; Week 3 - Split byte into nibbles (MOS 6502)
; ------------------------------------------------------------
; Goal    : Split the byte at $30 into its low and high nibble
; Memory  : $0030 -> input byte ($A5)
;           $0031 -> low nibble  (result, expected $05)
;           $0032 -> high nibble (result, expected $0A)
; Method  : AND with %00001111 masks the low nibble. For the
;           high nibble, the byte is shifted right 4 times
;           (LSR shifts in 0, so no CLC is needed).
; Tool    : Visual 6502 simulator
; ============================================================

	.data $0030
	.byte $A5 ;input byte

	.code $0200
	lda $30
	pha		; keep a copy, AND destroys the high nibble
	and #%00001111	; mask: keep low nibble only
	sta $31		; store low nibble
	pla
	lsr
	lsr
	lsr
	lsr
	sta $32		; store high nibble
	brk

	end

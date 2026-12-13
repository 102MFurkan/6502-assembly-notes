; ============================================================
; Week 4b - Count Non-negative / Negative Bytes, forward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Same as the backward version, walking from the lowest
;           address to the highest
; Memory  : $0020        -> array size (5)
;           $0021-$0025  -> elements ($A5, $20, $E8, $3C, $91)
;           $0040        -> count of non-negative elements
;           $0041        -> count of negative elements
; Method  : X counts up 1..size. The loop ends when X equals the
;           size stored at $20 (checked with CPX).
; Expected: $0040 = 02, $0041 = 03
; Tool    : Visual 6502 simulator
; ============================================================

		.data $0020
		.byte 05, $A5, $20, $E8, $3C, $91
	
		.data $0040
		.byte 0, 0 	; $40 = non-negative count, $41 = negative count
	
		.code $0200
		ldx #00

loop		inx
		lda $20,x
		bmi neg
		inc $40
		jmp next		; skip the negative counter
neg		inc $41
next	cpx $20
		bne loop
		brk
	
		end

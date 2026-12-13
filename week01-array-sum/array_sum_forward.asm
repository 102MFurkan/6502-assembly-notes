; ============================================================
; Week 1b - Array Sum, forward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Sum the array from the lowest address to the highest
; Memory  : $0020        -> array size (5)
;           $0021-$0025  -> array elements (10, 15, 20, 25, 30)
;           $0040        -> result (sum)
; Method  : X is the index, counting up 1..size. The loop ends
;           when X equals the size stored at $20.
; Expected: $0040 = 100 ($64)
; Tool    : Visual 6502 simulator
; ============================================================

		.data $0020
		.byte 05, 10, 15, 20, 25, 30
	
		.data $0040
		.byte 0		;store sum here
	
		.code $0200
		lda #00		;clear a register
		ldx #00

add		clc
		inx
		adc $20,x
		cpx $20 	;at $20 is sizeof_arr
		bne add
		sta $40		;store the result
		brk
	
		end

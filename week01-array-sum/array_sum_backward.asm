; ============================================================
; Week 1 - Array Sum (MOS 6502)
; ------------------------------------------------------------
; Goal    : Sum the elements of an array stored in memory
; Memory  : $0020        -> array size (5)
;           $0021-$0025  -> array elements (10, 15, 20, 25, 30)
;           $0040        -> result (sum)
; Method  : X is used as both loop counter and index; the array
;           is summed back to front using zero page indexed
;           addressing (adc $20,x).
; Expected: $0040 = 100 ($64)
; Tool    : Visual 6502 simulator
; ============================================================

		.data $0020
		.byte 05, 10, 15, 20, 25, 30
	
		.data $0040
		.byte 0	;store sum here
	
		.code $0200
		lda #00	;clr a register
		ldx $20	;arr[0] is sizeof_arr
	
add		clc
		adc $20,x
		dex
		bne add
		sta $40
		brk
	
		end

; ============================================================
; Week 4 - Count Non-negative / Negative Bytes, backward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Count how many array elements are negative (bit 7 = 1,
;           read as signed bytes) and how many are not
; Memory  : $0020        -> array size (5)
;           $0021-$0025  -> elements ($A5, $20, $E8, $3C, $91)
;           $0040        -> count of non-negative elements
;           $0041        -> count of negative elements
; Method  : X counts down from size to 1. LDA copies bit 7 of the
;           loaded byte into the N flag, so BMI alone tells the sign.
; Expected: $0040 = 02, $0041 = 03
; Tool    : Visual 6502 simulator
; ============================================================

			.data $0020
			.byte 05, $A5, $20, $E8, $3C, $91
		
			.data $0040
			.byte 0, 0		; $40 = non-negative count, $41 = negative count
		
			.code $0200
			ldx $20			; X = array size, used as counter

loop		lda $20,x
			bmi neg
			inc $40
			jmp next		; skip the negative counter
neg			inc $41
next		dex
			bne loop
			brk
	
			end

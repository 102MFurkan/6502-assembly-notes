; ============================================================
; Week 5b - Count Zero Bits in an Array, forward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Same as the backward version, walking from the lowest
;           address to the highest
; Memory  : $0020        -> array size (5, becomes 6 at the end)
;           $0021-$0025  -> elements (binary values below)
;           $0026        -> result, appended after the last element
;           $0080        -> running bit counter (scratch)
; Method  : X counts up 1..size; the outer loop ends when X equals
;           the size stored at $20 (CPX). The inner bit loop is
;           identical to the backward version.
; Expected: $0026 = $16 (22 zero bits), $0020 = 06
; Tool    : Visual 6502 simulator
; ============================================================

		.data $0020
		.byte 05, %10100101, %11001000, %00100111, %01011010, %00010011
	
		.code $0200
		lda #00
		sta $80		; clear the bit counter
		ldx #00

outer		inx
		ldy #08
		lda $20,x
inner		asl
		bcs skip
		inc $80
skip		dey
		bne inner
		cpx $20
		bne outer

		inc $20
		ldx $20
		lda $80
		sta $20,x		; append the result
		brk

	end

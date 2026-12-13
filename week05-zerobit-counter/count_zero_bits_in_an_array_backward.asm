; ============================================================
; Week 5 - Count Zero Bits in an Array, backward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Count the 0 bits across all array elements, then
;           append the result to the end of the array
; Memory  : $0020        -> array size (5, becomes 6 at the end)
;           $0021-$0025  -> elements (binary values below)
;           $0026        -> result, appended after the last element
;           $0080        -> running bit counter (scratch)
; Method  : Outer loop walks the array from size down to 1 (X).
;           Inner loop shifts the byte left 8 times (Y); ASL moves
;           bit 7 into carry, and the counter is incremented when
;           carry is clear (the bit was 0).
; Expected: $0026 = $16 (22 zero bits), $0020 = 06
; Tool    : Visual 6502 simulator
; ============================================================

		.data $0020
		.byte 05, %10100101, %11001000, %00100111, %01011010, %00010011
	
		.code $0200
		lda #00
		sta $80		; clear the bit counter
		ldx $20		; X = array size, outer loop counter

outer		ldy #08	
		lda $20,x
inner		asl
		bcs skip
		inc $80
skip		dey
		bne inner
		dex
		bne outer

		inc $20
		ldx $20
		lda $80
		sta $20,x
		brk
	
		end

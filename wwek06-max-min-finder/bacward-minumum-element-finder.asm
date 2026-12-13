; ============================================================
; Week 6 - Array Minimum, backward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Find the smallest element (unsigned) and append it
;           to the end of the array
; Memory  : $0020        -> array size (5, becomes 6 at the end)
;           $0021-$0025  -> elements ($75, $6D, $E0, $10, $05)
;           $0026        -> result, appended after the last element
; Method  : A holds the running minimum, starting at $FF. X walks
;           the array from size down to 1. CMP sets carry when
;           A >= arr[X]; if carry is clear, A is already smaller
;           and stays, otherwise arr[X] replaces it.
; Expected: $0026 = $05, $0020 = 06
; Tool    : Visual 6502 simulator
; ============================================================

	.data $0020
	.byte 05, $75, $6D, $E0, $10, $05

	.code $0200
	ldx $20			; X = array size, loop counter
	lda #$FF		; A = running minimum, start at the largest value

search	cmp $20,x
	bcc stay
	lda $20,x
stay	dex
	bne search

	inc $20
	ldx $20
	sta $20,x
	brk

	end

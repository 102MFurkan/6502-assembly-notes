; ============================================================
; Week 6 - Array Maximum, forward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Find the largest element (unsigned) and append it
;           to the end of the array
; Memory  : $0020        -> array size (5, becomes 6 at the end)
;           $0021-$0025  -> elements ($75, $6D, $E0, $10, $05)
;           $0026        -> result, appended after the last element
; Method  : A holds the running maximum, starting at $00. X counts
;           up 1..size; the loop ends when X equals the size
;           stored at $20 (CPX). CMP sets carry when A >= arr[X];
;           if carry is set, A stays, otherwise arr[X] replaces it.
; Expected: $0026 = $E0, $0020 = 06
; Tool    : Visual 6502 simulator
; ============================================================

	.data $0020
	.byte 05, $75, $6D, $E0, $10, $05

	.code $0200
	ldx #00
	lda #$00		; A = running maximum, start at the smallest value

search	inx
	cmp $20,x
	bcs stay
	lda $20,x
stay	cpx $20
	bne search

	inc $20
	ldx $20
	sta $20,x		; append the maximum
	brk

	end

; ============================================================
; Week 2b - Array Copy, forward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Copy the array elements from $21-$25 to $41-$45,
;           walking from the lowest address to the highest
; Memory  : $0020        -> array size (5)
;           $0021-$0025  -> source elements (10, 15, 20, 25, 30)
;           $0040-$0045  -> destination (initially zero)
; Method  : X counts up 1..size. The loop ends when X equals
;           the size stored at $20 (checked with CPX).
; Expected: $0041-$0045 = 0A 0F 14 19 1E
; Tool    : Visual 6502 simulator
; ============================================================

		.data $0020
		.byte 05, 10, 15, 20, 25, 30
	
		.data $0040
		.byte 0, 0, 0, 0, 0, 0
	
		.code $0200
		LDX #00

loop		INX
		LDA $20,X
		STA $40,X
		CPX $20
		BNE loop
		BRK
	
		END

; ============================================================
; Week 2 - Array Copy, backward (MOS 6502)
; ------------------------------------------------------------
; Goal    : Copy the array elements from $21-$25 to $41-$45
; Memory  : $0020        -> array size (5)
;           $0021-$0025  -> source elements (10, 15, 20, 25, 30)
;           $0040-$0045  -> destination (initially zero)
; Method  : X is both loop counter and index, counting down
;           from size to 1. Zero page indexed addressing is used
;           for both the load (LDA $20,X) and the store (STA $40,X).
; Expected: $0041-$0045 = 0A 0F 14 19 1E
;           ($0040 stays 0, the size byte is not copied)
; Tool    : Visual 6502 simulator
; ============================================================

		.data $0020
		.byte 05, 10, 15, 20, 25, 30
	
		.data $0040
		.byte 0, 0, 0, 0, 0, 0
	
		.code $0200
		LDX $20		; X = array size, used as counter

loop		LDA $20,X
		STA $40,X
		DEX
		BNE loop
		BRK
	
		END

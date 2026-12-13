; ============================================================
; Week 7 - LED Binary Counter (MOS 6502)
; ------------------------------------------------------------
; Goal    : Count up in binary on 8 LEDs, one step per delay
; Hardware: 8 LEDs on PIA port B
;           $0402 -> port B (DDRB or ORB, selected by bit 2 of CRB)
;           $0403 -> CRB (control register B)
; Method  : Port B is configured as all outputs, then INC is applied
;           directly to the port register, so the counter lives in
;           the port itself and A is not needed. The value wraps
;           from $FF to $00.
; Note    : Which LED is bit 0 depends on the board wiring.
; Tool    : <simulator / board you used>
; ============================================================

		.code $0200
		lda #00
		sta $0403		; CRB bit 2 = 0: $0402 selects the DDR
		lda #$FF
		sta $0402		; DDRB = all outputs
		lda #04
		sta $0403		; CRB 2th bit = 1: $0402 selects the output register (ORB)
	
		lda #00
		sta $0402		; start with all LEDs off
count		inc $0402		; next binary value, wraps from $FF to $00
		jsr wait
		jmp count

wait		ldx #$FF		; outer delay counter
wait2		ldy #$01		; inner delay counter
loop		dey
		bne loop
		dex
		bne wait2
		rts
	
		end

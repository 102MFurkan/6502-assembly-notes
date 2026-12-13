; ============================================================
; Week 7b - LED Sweep, bit 7 to bit 0 (MOS 6502)
; ------------------------------------------------------------
; Goal    : Light a single LED and move it from bit 7 to bit 0,
;           then start over
; Hardware: 8 LEDs on PIA port B ($0402 = port B, $0403 = CRB)
; Method  : A holds the LED pattern. ROR shifts it one position
;           right and moves the old bit 0 into carry. The carry
;           stays 0 until the last LED ($01) is shifted out, so
;           BCS detects the end of the sweep.
; Tool    : <simulator / board you used>
; ============================================================

  	.code $0200
  	lda #00
  	sta $0403		; CRB bit 2 = 0: $0402 selects the DDR
  	lda #$FF
  	sta $0402		; DDRB = all outputs
  	lda #04
  	sta $0403		; CRB 2th bit = 1: $0402 selects the output register

start	  lda #$80		; leftmost LED (bit 7)
	  clc
show	  sta $0402
  	ror
  	bcs start
  	jmp show
  	brk
  	end

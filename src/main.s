.include "globals.inc"

.include "header.inc"

.segment "STARTUP"

.code
	.export Main
	.proc Main
			ldx PPUSTATUS
			ldx #$3f
			stx PPUADDR
			ldx #$00
			stx PPUADDR
			lda #$00
			sta PPUDATA
			lda #%0001_1110
			sta PPUMASK

		@Forever:
			jmp @Forever
	.endproc

	.proc NmiHandler
			rti
	.endproc

	.import ResetHandler

	.proc IrqHandler
			rti
	.endproc

.segment "VECTORS"
	.addr NmiHandler, ResetHandler, IrqHandler

.segment "CHARS"

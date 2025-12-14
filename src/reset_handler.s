.include "globals.inc"

.code
	.import Main

	.export ResetHandler
	.proc ResetHandler
			sei
			cld
			ldx #%0100_0000
			stx $4017
			ldx #$ff
			txs
			inx
			stx PPUCTRL
			stx PPUMASK
			stx $4010
			bit PPUSTATUS

		@WaitForVblank1:
			bit PPUSTATUS
			bpl @WaitForVblank1
			txa

		@ClearRam:
			sta $00, x
			sta $100, x
			sta $200, x
			sta $300, x
			sta $400, x
			sta $500, x
			sta $600, x
			sta $700, x
			inx
			bne @ClearRam

		@WaitForVblank2:
			bit PPUSTATUS
			bpl @WaitForVblank2

			jmp Main
	.endproc

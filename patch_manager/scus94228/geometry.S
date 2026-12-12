/* The call at 0x8001edd8 follows selection of the draw environment and
 * initialisation of its native packet and sprite cursors. Keep the two
 * alternating lifetimes and change only the storage the new frame uses.
 * The sprite records grow down from the top of the same arena. The old
 * packet addresses and the game's ordering tables stay live for DMA.
 * The original camera setup takes k1 from the hook's delay slot. */
	.set noreorder
	.set noat
	.equ	spyro_winding_max, 4096
	.equ	spyro_arena_first, 0x80820000
	.equ	spyro_arena_second, 0x80890000
	.equ	spyro_arena_size, 0x60000
	.text
	.globl spyro_frame
spyro_frame:
	lui	$t0, 0x8007
	addiu	$t1, $t0, 0x6ee0
	subu	$t1, $a2, $t1
	beqz	$t1, select_arena
	 addiu	$t3, $zero, 0x84
	bne	$t1, $t3, camera
	 nop
select_arena:
	beqz	$t1, set_frame
	 lui	$t2, %hi(spyro_arena_first)
	lui	$t2, %hi(spyro_arena_second)
set_frame:
	lui	$t4, %hi(spyro_arena_size)
	addu	$t4, $t4, $t2
	sw	$t2, 0x57b0($t0)
	sw	$t4, 0x5780($t0)
	sw	$t4, 0x56fc($t0)
	sw	$t4, 0x5710($t0)
	/* Start a new frame's budget. The core also checks the gap between
	 * the game's packet cursor and its descending sprite records. */
	ori	$t2, $zero, spyro_winding_max
	lui	$t3, %hi(spyro_winding_budget)
	sw	$t2, %lo(spyro_winding_budget)($t3)
camera:
	j	0x80033c50
	 nop
spyro_frame_end:

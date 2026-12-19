###########################################################
Third Codeset Chain (BOOST -> BOOST2 in Syriinge heap) [Sauz/Claude]
###########################################################
# Must be the LAST code in this codeset. Jumps the code handler into the
# third codeset that MultiGCT.asm loaded into the Syriinge heap.
.RESET
* 22550008 00000000
PULSE
{
	lis r15, 0x8055
	lwz r15, 8(r15)		# start of the loaded GCT
	li r4, 8			# skip its 8-byte header
	blr
}
.RESET

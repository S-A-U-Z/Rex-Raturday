#############################################################################################
[Rex] L-Load characters use their own costume count on the CSS v1.0
# SlotEx keeps the CSS icon's character in muCharKind and the L-Load in selectedPoke (+0x1F0).
# The costume wrap-around asked for the icon character's costume count, so an L-Load with
# fewer costumes than its base (Daisy, Dark Pit, Ken, Zack...) had blank slots, and one with
# more (Roxas) could not reach its last costumes.
#############################################################################################
# muSelCharPlayerArea's getCharColorNum thunk: r3 = player area, r4 = muCharKind.
# Callers: setCharKind, setPlayerKind, incCharColorNo, decCharColorNo.
HOOK @ $806939BC
{
  lwz r12, 0x1F0(r3)                 # selectedPoke (active sub-slot index)
  lis r11, 0x8069                    # \ SlotEx table pointer (LocalMemoryAddrLoc in SlotEx.asm)
  lwz r11, 0x48C8(r11)               # /
  rlwinm r0, r4, 2, 0, 29            # char ID * 4
  add r0, r0, r12                    # + sub-slot
  lbzx r3, r11, r0                   # ID of the active sub-slot character
  cmplwi r3, 0xFF                    # no SlotEx entry?
  bne+ %END%
  mr r3, r4                          # Original Instruction
}
# setPoke3 (L pressed): if the costume index doesn't exist for the new character, go back to costume 0.
# r3 = player area, r29 = new sub-slot character ID.
HOOK @ $80694A84
{
  lwz r31, 0x1BC(r3)                 # Original Instruction: current costume index
  lis r11, 0x817D                    # \
  rlwimi r11, r29, 4, 20, 27         # | CSSSlot costume array of the new character
  lwz r11, 0x2C68(r11)               # / (CharDataTable, as in UnboundedTeamEngine.asm)
  addi r12, r31, 0x1
  mtctr r12
  subi r11, r11, 0x2
loop:
  lbzu r0, 0x2(r11)
  cmplwi r0, 0xC                     # terminator at or before our index?
  bc 0, 2, loop
  bne+ %END%
  li r31, 0x0
  stw r31, 0x1BC(r3)
}

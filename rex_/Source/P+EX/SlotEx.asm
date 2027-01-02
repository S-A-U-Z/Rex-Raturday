########################################################################
[P+Ex] SlotsEX Rewrite v1.0.3 L-Load variant [MarioDox, GerraRReal, QuickLava, Squidgy, L-Load hijack by MarioDox]
# v1.0.3 - Update muCharKind when SlotEx fighter is chosen with
# Melee Random
########################################################################
.BA<- Table
.GOTO->Table_Skip
Table:
	word[242] |
0x00A10000, 0x01A60101, 0x023F0202, 0x03A50303,  | # Mario, Donkey Kong, Link, Samus
0x04800404, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Zero Suit Samus, Yoshi, Kirby, Fox
0xFFFFFFFF, 0xFFFFFFFF, 0x0A470A0A, 0xFFFFFFFF,  | # Pikachu, Luigi, Captain Falcon, Ness
0x0C300C0C, 0x0D5E0D0D, 0x0E5D0E0E, 0xFFFFFFFF,  | # Bowser, Peach, Zelda, Sheik
0x108F1010, 0xFFFFFFFF, 0xFFFFFFFF, 0x13A71313,  | # Ice Climbers, Marth, Mr. Game & Watch, Falco
0x14A41414, 0x15351515, 0x169B1616, 0xFFFFFFFF,  | # Ganondorf, Wario, Meta Knight, Pit
0xFFFFFFFF, 0x19A81919, 0xFFFFFFFF, 0xFFFFFFFF,  | # Olimar, Lucas, Diddy Kong, Unknown
0x1C941C1C, 0xFFFFFFFF, 0xFFFFFFFF, 0x1FB21F1F,  | # Charizard, Squirtle, Ivysaur, King Dedede
0x20A32020, 0xFFFFFFFF, 0xFFFFFFFF, 0x239C2323,  | # Lucario, Ike, R.O.B., Jigglypuff
0xFFFFFFFF, 0x25882525, 0xFFFFFFFF, 0x278A2727,  | # Toon Link, Wolf, Snake, Sonic
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Lyn, Unknown
0xFFFFFFFF, 0x2D952D2D, 0x2E9F2E2E, 0xFFFFFFFF,  | # Unknown, Roy, Mewtwo, Knuckles
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Giga Bowser, Mega Man X, Ridley, Waluigi
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Isaac, Wario, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Red Alloy, Blue Alloy, Yellow Alloy, Green Alloy
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Lyn, Sami, Dr. Mario, Young Link
0x40C44040, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Dark Samus, Pichu, Metal Sonic, Bomberman
0x44264444, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Big Boss, Ken, Phantom Ganon, Blood Falcon
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0x4B844B4B,  | # Unknown, Unknown, Unknown, Lucina
0xFFFFFFFF, 0x4DBD4D4D, 0xFFFFFFFF, 0x4F974F4F,  | # Dr. Luigi, Shadow, Nu-13, Cloud
0x50985050, 0xFFFFFFFF, 0x52455252, 0xFFFFFFFF,  | # Dark Pit, Sukapon, Ryu, Ninten
0x54995454, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Dry Bowser, Geno, Elizabeth, Navarre
0xFFFFFFFF, 0x59AD5959, 0xFFFFFFFF, 0xFFFFFFFF,  | # Alph, Chrom, Shulk, Yu Narukami
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Squall, Toon Zelda, Daisy, Knuckle Joe
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Louie, Corrin, Sceptile, Little Mac
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # PAC-MAN, Toad, Blaziken, Zero
0xFFFFFFFF, 0xFFFFFFFF, 0x6A6B6C6D, 0xFFFFFFFF,  | # Black Knight, Masked Man, Red Alloy, Blue Alloy
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Yellow Alloy, Green Alloy, Robin, Sans
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Isabelle, Palutena, Zeraora, Tails
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0x77787777,  | # Bandana Dee, Sub-Zero, Sandbag, Simon
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0x7BB07B7B,  | # Richter, Black Shadow, Metal Face, Terry
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Fierce Deity, Joker, VectorMan, Wii Fit Trainer
0x80A58080, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Zero Suit Samus, Roxas, Excitebiker, Mega Man
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Lucina, Deathborn, Hero, Fancy Pants
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Wolf, Mythra, Super Sonic, Sephiroth
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Kumatora, Mach Rider, Pyra, Ice Climber
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Banjo-Kazooie, Incineroar, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Mega Charizard X, Roy, Goemon, Zack
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Dark Pit (Ultimate), Giga Dry Bowser, Bayonetta, Meta Knight
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Big Jigglypuff, Silver, Unknown, Mega Mewtwo Y
0xFFFFFFFF, 0xFFFFFFFF, 0xA281A2A2, 0xFFFFFFFF,  | # Unknown, Metal Mario, Sora, Mega Lucario
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Ganondorf, Suitless Samus, Giant D.K., Falco
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Lucas, Unknown, Unknown, King K. Rool
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Alucard, Chrom, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Rock, Unknown, King Dedede (Ultimate), Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Shovel Knight
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Greninja, Unknown, Unknown, Kazuya Mishima
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Super Shadow, Unknown, Master Chief
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Primid, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Dark Samus, Unknown, Unknown, Sol Badguy
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Dragon King, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF,  | # Unknown, Unknown, Unknown, Unknown
0xFFFFFFFF, 0xFFFFFFFF # Unknown, Unknown

Table_Skip:
.BA -> $806948C8                                    # Note: this address is typically in the range of the "exchangePoke3ToGmCharKind" function!
.alias LocalMemoryAddrLoc = 0x806948C8              # We return early from that function with this code, so the remaining memory there is safe to use!
.alias MaxCharCount = 242
.alias TableLengthInBytes = 968
.RESET
.macro lwd(<reg>, <addr>)
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     <reg>, temp_Hi
    lwz     <reg>, temp_Lo(<reg>)
}
.macro PTSlotCompareBody(<idReg>, <CRField>)
{
  .alias tmp1 = <CRField> + <CRField>
  .alias tmp2 = tmp1 + tmp1
  .alias eqBit = tmp2 + 2

  %lwd(r11, LocalMemoryAddrLoc)      # Get table pointer...
  rlwinm r12, <idReg>, 2, 0, 29      # ... quadruple incoming char ID to get offset to table entry...
  add r11, r11, r12                  # ... and add that to the table address to get the target entry address.
  lbz r12, 0x03(r11)                 # Grab the final byte of the entry...
  cmplwi cr<CRField>, r12, 0xFF      # ... compare it against 0xFF...
  crnor eqBit, eqBit, eqBit          # ... and flip CR0's EQ bit, so the following branch fires if r12 *is* 0xFF (ie. PT slot not requested)!
}

# Restore vBrawl Zelda/Shiek & PT Behavior
# Leave these commented out if you're using a build which separates the sub-slot characters into their own CSS Slots (eg. most PM/P+/P+Ex builds)
# op beq 0xC @ $80697EEC             # \
# op beq 0xC @ $80697F58             # / Restore switching between Zelda/Sheik on CSS
# op bgt 0x98 @ $80693D20            # Restores vBrawl Return to CSS behavior (PT Pokemon -> PT, Sheik -> Zelda, ZSS -> Samus)

# Adjusts a read from the PT ID Array to use our table, while also freeing up the rest of the function body
# for our use in storing stuff. In particular we store the address for our table in the freed space, very useful lol
HOOK @ $806948C4                # [0x00 bytes into symbol "exchangePoke3ToGmCharKind/[muSelCharPlayerArea]/mu_selcha" @ 0x806948C4, Ghidra: $806A0160]
{
  %lwd(r4, LocalMemoryAddrLoc)       # Get table pointer...
  addi r4, r4, 0x6C                  # ... and point to PT's entry (at offset 0x1B * 4 = 0x6C).
  lbzx r3, r4, r3                    # Grab the requested ID from the list...
  blr                                # ... then return!
}

# Replaces: op cmpwi cr1, r29, RED	@ $80694A34
HOOK @ $80694A34                # [0x30 bytes into symbol "setPoke3/[muSelCharPlayerArea]/mu_selchar_player_area.o" @ 0x80694A04, Ghidra: $806A02D0]
{
  %PTSlotCompareBody(r29, 1)
}
op lbzx r29, r11, r4 @ $80694a80     # LBZX the new ID from the character's table entry address, as was set up in the previous hook!
op b 0x40 @ $80694A3C                # Ensure we actually proceed with applying the ID from the table if a valid entry was detected!

# Replaces: op cmpwi r4, RED	@ $806948F4
HOOK @ $806948F4                # [0x20 bytes into symbol "exchangeCharKindDetail/[muSelCharPlayerArea]/mu_selchar_p" @ 0x806948D4, Ghidra: $806A0190]
{
  %PTSlotCompareBody(r4, 0)
}
op b 0x14 @ $806948E0                # \
op b 0x98 @ $80693D20                # / [R+] Zelda and Samus use the table too (vanilla sent them to the Sheik / ZSS switch). 2nd line: return to CSS keeps Sheik, ZSS and the PT Pokemon as they are.
op lbzx r4, r11, r0 @ $80694928      # LBZX the new ID from the character's table entry address, as was set up in the previous hook!

# Replaces: op cmpwi r28, RED	@ $806965B4
HOOK @ $806965B4                # [0x44 bytes into symbol "sendSystemCharKind/[muSelCharPlayerArea]/mu_selchar_playe" @ 0x80696570, Ghidra: $806A1E50]
{
  %PTSlotCompareBody(r28, 0)
}
op b 0x14 @ $806965A0                # \
op nop @ $806965B0                   # / [R+] Same for sendSystemCharKind, so Samus and Zelda L-loads reach the match.
op lbzx r28, r11, r0 @ $806965E8     # LBZX the new ID from the character's table entry address, as was set up in the previous hook!

# Reset selectedPoke when moving between character slots on the CSS!
# Ensures selected sub-slot isn't maintained across characters with this system enabled.
HOOK @ $80697040                # [0xE0 bytes into symbol "setCharKind/[muSelCharPlayerArea]/mu_selchar_player_area_" @ 0x80696F60, Ghidra: $806A28DC]
{
  mr r4, r3                          # Restore Original Instruction
  li r3, 0x00                        # \
  stw r3, 0x1F0(r30)                 # / Zero out selectedPoke.
}

# Handles Getting Coll Type!
#HOOK @ $80697B9C                # [0x94 bytes into symbol "getCollKind/[muSelCharPlayerArea]/mu_selchar_player_area_" @ 0x80697B08, Ghidra: $806A3438]
#{
#  subic r10, r0, 0x9                 # Subtract 9 from the case ID so that PT's case ID is now 0.
#  cmplwi r10, 0x3                    # \
#  bgt+ exit                          # / Then exit if the resulting value isn't between 0 and 3 (PT and the mons)
#
#  %lwd(r11, LocalMemoryAddrLoc)      # Grab the table address.
#  lwz r12, 0x1B8(r19)                # First, grab the active character slot...
#  rlwinm r12, r12, 2, 0, 29          # ... quadruple it to get the offset to the associated table entry...
#  add r11, r11, r12                  # ... and add it to the table address to get its address.
#
#  lbz r9, 0x00(r11)                  # Load the parent ID into r9...
#  lbzx r10, r11, r10                 # ... and the active sub-slot ID into r10!
#
#exit:
#  rlwinm r0, r0, 2, 0, 29            # Restore Original Instruction
#}
op cmplw r4, r9     @ $80697FBC # \
op cmplw r3, r10    @ $80697FCC # / Case 9:  PT Parent Slot
op cmplw r4, r9     @ $8069802C # \
op cmplw r3, r10    @ $8069803C # / Case 10: PT 1st Child Slot
op cmplw r4, r9     @ $8069809C # \
op cmplw r3, r10    @ $806980AC # / Case 11: PT 2nd Child Slot
op cmplw r4, r9     @ $8069810C # \
op cmplw r3, r10    @ $8069811C # / Case 12: PT 3rd Child Slot

# Handles CSS Return Slot IDs!
HOOK @ $80693D1C                # [0x04 bytes into symbol "initCharKind/[muSelCharPlayerArea]/mu_selchar_player_area" @ 0x80693D18, Ghidra: $8069F5B8]
{
  subi r12, r4, 0x28
  cmplwi r12, 0x1
  ble exit

  # [R+] A character with its own icon on the current roster stays as it is (EX Only / L-Loads Only rosters).
  lis r6, 0x9013                     # \ Roster file: icon count at 0x9012C80C, icon list at 0x9012C810
  lhz r7, -0x37F4(r6)                # /
  subi r6, r6, 0x37F1
ownIconLoop:
  subic. r7, r7, 0x1
  blt- noOwnIcon
  lbzu r8, 0x1(r6)
  cmplw r8, r4
  bne+ ownIconLoop
  b exit
noOwnIcon:

  %lwd(r11, LocalMemoryAddrLoc)      # Get table pointer...
  subi r11, r11, 0x4                 # ... and set it up for our loop!
  li r12, MaxCharCount               # \ Set the count register up to limit the number
  mtctr r12                          # / of character entries we'll attempt to read in our loop.
charEntryLoopHead:
  li r10, 0x0                        # Reset sub-slot index!
  lbzu r12, 0x4(r11)                 # Load the first byte of the current character entry...
  cmplwi r12, 0xFF                   # ... and check if it's null!
  beq+ skipChecks                    # If it is the slot is inactive, skip checking the following bytes!
  cmplw r12, r4                      # Additionally, compare the loaded ID with the incoming one...
  beq- skipChecks                    # ... and if they're equal, skip the other checks!

subSlotLoopHead:
  addi r10, r10, 0x1                 # Increment sub-slot index...
  lbzx r5, r11, r10                  # ... and load the associated byte from this entry!
  cmplw r5, r4                       # Compare the loaded byte with the incoming ID...
  beq- entryMatch                    # ... and if they match, jump to the match label!
  cmplwi r10, 0x3                    # \
  blt+ subSlotLoopHead               # / If we didn't match, restart the loop if there are still sub-slots to check!
  b skipChecks                       # If we failed to find a match altogether, ensure we skip past the match found code.

  entryMatch:
  # [R+] Only accept this base character if its icon is on the current roster; otherwise keep looking.
  lis r6, 0x9013
  lhz r7, -0x37F4(r6)
  subi r6, r6, 0x37F1
  cmpwi r7, 0x0                      # \ No roster loaded: accept (original behaviour)
  beq- baseOnRoster                  # /
baseIconLoop:
  subic. r7, r7, 0x1
  blt- skipChecks
  lbzu r8, 0x1(r6)
  cmplw r8, r12
  bne+ baseIconLoop
baseOnRoster:
  mr r4, r12                         # If we *did* find a match, then overwrite r4 with the first byte's ID!

  skipChecks:
  cmplw r12, r4                      # Compare the loaded value with the original ID.
  bc 0, 2, charEntryLoopHead         # Only repeat loop if there are still entries to check AND the last check failed!

  bne+ exit                          # Re-use the previous check to exit early if we didn't find a match!
  stw r10, 0x1F0(r3)                 # Otherwise, store the matching sub-slot index in the selectedPoke field.
  
  exit:
  cmplwi r0, 0x1B                    # Restore Original Instruction
}

# Allow Slots with the same Char ID to use the same Costume if they have different sub-slot IDs.
HOOK @ $80696FCC                # [0x6C bytes into symbol "setCharKind/[muSelCharPlayerArea]/mu_selchar_player_area_" @ 0x80696F60, Ghidra: $806A2868]
{
  cmplw r31, r0                    # Restore Original Instruction: Compare our Char ID with Opposing Port's
  bne+ %END%                       # If they're not, we can just skip out of the code.
  lwz r11, 0x1F0(r30)              # \
  lwz r12, 0x1F0(r4)               # / Otherwise, instead grab their sub-slot IDs...
  cmplw r11, r12                   # ... and compare with those instead!
}
HOOK @ $80698408                # [0xC0 bytes into symbol "setPlayerKind/[muSelCharPlayerArea]/mu_selchar_player_are" @ 0x80698348, Ghidra: $806A3D44]
{
  cmplw r30, r0                    # Restore Original Instruction: Compare our Char ID with Opposing Port's
  bne+ %END%                       # If they're not, we can just skip out of the code.
  lwz r11, 0x1F0(r3)               # \
  lwz r12, 0x1F0(r6)               # / Otherwise, instead grab their sub-slot IDs...
  cmplw r11, r12                   # ... and compare with those instead!
}
HOOK @ $806984A8                # [0x160 bytes into symbol "setPlayerKind/[muSelCharPlayerArea]/mu_selchar_player_are" @ 0x80698348, Ghidra: $806A3CA4]
{
  cmplw r30, r0                    # Restore Original Instruction: Compare our Char ID with Opposing Port's
  bne+ %END%                       # If they're not, we can just skip out of the code.
  lwz r11, 0x1F0(r28)              # \
  lwz r12, 0x1F0(r5)               # / Otherwise, instead grab their sub-slot IDs...
  cmplw r11, r12                   # ... and compare with those instead!
}
HOOK @ $8069A2AC                # [0x80 bytes into symbol "incCharColorNo/[muSelCharPlayerArea]/mu_selchar_player_ar" @ 0x8069A22C, Ghidra: $806A5B48]
{
  cmplw r30, r0                    # Restore Original Instruction: Compare our Char ID with Opposing Port's
  bne+ %END%                       # If they're not, we can just skip out of the code.
  lwz r11, 0x1F0(r31)              # \
  lwz r12, 0x1F0(r5)               # / Otherwise, instead grab their sub-slot IDs...
  cmplw r11, r12                   # ... and compare with those instead!
}
HOOK @ $8069A3BC                # [0x7C bytes into symbol "decCharColorNo/[muSelCharPlayerArea]/mu_selchar_player_ar" @ 0x8069A340, Ghidra: $806A5C58]
{
  cmplw r30, r0                    # Restore Original Instruction: Compare our Char ID with Opposing Port's
  bne+ %END%                       # If they're not, we can just skip out of the code.
  lwz r11, 0x1F0(r31)              # \
  lwz r12, 0x1F0(r5)               # / Otherwise, instead grab their sub-slot IDs...
  cmplw r11, r12                   # ... and compare with those instead!
}
HOOK @ $80684E8C                # [0xC0 bytes into symbol "changeDuplicateCharColor/[muSelCharTask]/mu_selchar.o" @ 0x80684DCC, Ghidra: $80690728]
{
  cmplw r28, r4                    # Compare our Char ID with Opposing Port's
  bne+ exit                        # If they're not, we can just skip out of the code.
  lwz r11, 0x1F0(r25)              # \
  lwz r12, 0x1F0(r3)               # / Otherwise, instead grab their sub-slot IDs...
  sub r12, r11, r12                # ... get the difference between those values...
  add r4, r4, r12                  # ... and add it to the opposing ID, so if the sub-IDs were different, the main IDs will be too!
exit:
  stw r4, 0x00(r6)                 # Restore Original Instruction
}

# Handle Melee Random Coin Placement for Sub-Slot Characters 
HOOK @ $8068AE28                # [0x64 bytes into symbol "buttonProcInFaceArea/[muSelCharTask]/mu_selchar.o" @ 0x8068ADC4, Ghidra: $806966C4
{
  subi r12, r4, 0x28                 # r4 contains the current muCharKind
  cmplwi r12, 0x1
  ble exit

  # [R+] A character with its own icon on the current roster stays as it is (EX Only / L-Loads Only rosters).
  lis r6, 0x9013                     # \ Roster file: icon count at 0x9012C80C, icon list at 0x9012C810
  lhz r7, -0x37F4(r6)                # /
  subi r6, r6, 0x37F1
ownIconLoop:
  subic. r7, r7, 0x1
  blt- noOwnIcon
  lbzu r8, 0x1(r6)
  cmplw r8, r4
  bne+ ownIconLoop
  b exit
noOwnIcon:

  %lwd(r11, LocalMemoryAddrLoc)      # Get table pointer...
  subi r11, r11, 0x4                 # ... and set it up for our loop!
  li r12, MaxCharCount               # \ Set the count register up to limit the number
  mtctr r12                          # / of character entries we'll attempt to read in our loop.
charEntryLoopHead:
  li r10, 0x0                        # Reset sub-slot index!
  lbzu r12, 0x4(r11)                 # Load the first byte of the current character entry...
  cmplwi r12, 0xFF                   # ... and check if it's null!
  beq+ skipChecks                    # If it is the slot is inactive, skip checking the following bytes!
  cmplw r12, r4                      # Additionally, compare the loaded ID with the incoming one...
  beq- skipChecks                    # ... and if they're equal, skip the other checks!

subSlotLoopHead:
  addi r10, r10, 0x1                 # Increment sub-slot index...
  lbzx r5, r11, r10                  # ... and load the associated byte from this entry!
  cmplw r5, r4                       # Compare the loaded byte with the incoming ID...
  beq- entryMatch                    # ... and if they match, jump to the match label!
  cmplwi r10, 0x3                    # \
  blt+ subSlotLoopHead               # / If we didn't match, restart the loop if there are still sub-slots to check!
  b skipChecks                       # If we failed to find a match altogether, ensure we skip past the match found code.

  entryMatch:
  # [R+] Only accept this base character if its icon is on the current roster; otherwise keep looking.
  lis r6, 0x9013
  lhz r7, -0x37F4(r6)
  subi r6, r6, 0x37F1
  cmpwi r7, 0x0                      # \ No roster loaded: accept (original behaviour)
  beq- baseOnRoster                  # /
baseIconLoop:
  subic. r7, r7, 0x1
  blt- skipChecks
  lbzu r8, 0x1(r6)
  cmplw r8, r12
  bne+ baseIconLoop
baseOnRoster:
  mr r4, r12                         # If we *did* find a match, then overwrite r4 with the first byte's ID!

  skipChecks:
  cmplw r12, r4                      # Compare the loaded value with the original ID.
  bc 0, 2, charEntryLoopHead         # Only repeat loop if there are still entries to check AND the last check failed!

  bne+ exit                          # Re-use the previous check to exit early if we didn't find a match!
  stw r10, 0x1F0(r28)                 # Otherwise, store the matching sub-slot index in the selectedPoke field.
  stw r4, 0x1B8(r28)                 # Otherwise, store the found ID in muCharKind

  exit:
  li r4, 0  # original instruction
}

## L-Load hijack by MarioDox
HOOK @ $80689b28                    # buttonProc/[muSelCharTask]
{
  lwz r0,0x54(r1)                   # gets pressed input for this frame
  rlwinm. r12,r0,0,25,25            # isolate 6th bit, which is used for triggers, L is 0x40
  beq- %END%

  # checks if you're holding a coin, if so, gets the related port instead of your own
  lwz r3,0xA0(r30)                  # current coin value
  cmpwi r3,0x0
  beq- getCurrentPort
  lis r12,0x8069                    # \
  ori r12,r12,0xE634                # | getCoinNo/[muSelCharCoin] 
  mtctr r12                         # |
  bctrl                             # /
  rlwinm r0,r3,2,0,29               # \
  add r3,r24,r0                     # | gets relative muSelCharPlayerArea of coin
  lwz r28,0x44(r3)                  # /
  b checkIndex

getCurrentPort:
  lwz r3,0x1B0(r26)                 # \ get muSelCharPlayerArea
  rlwinm r3,r3,2,0,29               # |
  add r3,r24,r3                     # |
  lwz r28,0x44(r3)                  # /

checkIndex:
  lwz r4,0x1F0(r28)                 # gets poke3
  cmplwi r4,0x3                     # can't go past max!
  bge- resetPoke3
  addi r4,r4,0x1
  b checkIfPoke3
resetPoke3:
  li r4,0x0
  b setPoke3
checkIfPoke3:
  %lwd(r11,LocalMemoryAddrLoc)      # access table
  lwz r12,0x1B8(r28)                # get current char
  rlwinm r12,r12,2,0,29             # quadruple to get its offset in table
  add r11,r11,r12                   # add it get the full address
  lbzx r12,r4,r11                   # get the subslot char of the char's entry in the table
  cmplwi r12,0xFF                   # \ check if not set
  beq- nullEntry                    # /
  lbz r5,0x0(r11)                   # get base slot from the table's entry
  cmplw r5,r12                      # \ check if identical
  bne- setPoke3                     # /
identicalEntry:
  cmplwi r4,0x1                     # \ check upcoming poke3 index
  ble- end                          # / if first entry, then it doesn't have L-Loads
  li r4,0x0                         # alternatively, it's going back to 0, as it has no more alternates!
  b setPoke3
nullEntry:
  cmplwi r4,0x1                     # \ check upcoming poke3 index
  ble- end                          # / if first entry, then it doesn't have L-Loads
setPoke3:
  mr r3,r28
  lis r12,0x8069                    # \
  ori r12,r12,0x4A04                # | setPoke3/[muSelCharPlayerArea] 
  mtctr r12                         # |
  bctrl                             # /

  mr r3,r28
  lis r12,0x8069                    # \
  ori r12,r12,0xA4DC                # | dispCharPicEffect/[muSelCharPlayerArea] 
  mtctr r12                         # | we're cool like that, we need the flash
  bctrl                             # /
end:
  lwz r0,0x54(r1)                   # original op
}
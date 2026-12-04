####################################################
Classic and All-Star Results Music Table [DukeItOut]
####################################################
HOOK @ $806E0980		# Classic Mode
{
	lbz r0, 0x33(r15)	# Get the character ID, original operation
	rlwinm r0, r0, 1, 0, 30	# Multiply by 2
	lis r3, 0x806E		# \ Get pointer to table
	lwz r3, 0x0988(r3)	# /
	lhzx r3, r3, r0		# Get 16-bit value for the song ID
	oris r0, r3, 0xFF00	# For unknown reasons, having FF in the two highest digits is used for verification
}
HOOK @ $806E3650		# All-Star Mode
{
	lbz r0, 0x98(r6)	# Get the character ID
	rlwinm r0, r0, 1, 0, 30	# Multiply by 2
	lis r3, 0x806E		# \ Get pointer to table
	lwz r3, 0x0988(r3)	# /
	lhzx r3, r3, r0		# Get 16-bit value for the song ID
	oris r0, r3, 0xFF00	# For unknown reasons, having FF in the two highest digits is used for verification
}
op b 0x8 @ $806E0984	# Skip operation afterwards since we are using a different load method
	.BA<-ClassicResultsTable
	.BA->$806E0988
	.GOTO->SkipResultsTable
ClassicResultsTable:
	half[208] |
0xF000, 0x272D, 0x2739, 0x2748,  | # Mario, Donkey Kong, Link, Samus
0x2748, 0x2750, 0x275A, 0x2763,  | # Zero Suit Samus, Yoshi, Kirby, Fox
0x2770, 0xF03F, 0x277A, 0x278F,  | # Pikachu, Luigi, Captain Falcon, Ness
0xF03E, 0x271A, 0x273B, 0x273B,  | # Bowser, Peach, Zelda, Sheik
0x27C9, 0x27C9, 0x27C9, 0x280F,  | # Ice Climbers, Unknown, Unknown, Marth
0x27D4, 0x2765, 0xF015, 0x27A2,  | # Mr. Game & Watch, Falco, Ganondorf, Wario
0x275C, 0x27C0, 0x279F, 0x2796,  | # Meta Knight, Pit, Olimar, Lucas
0x272D, 0x276E, 0x276E, 0x276E,  | # Diddy Kong, Unknown, Charizard, Unknown
0x276E, 0x276E, 0x276E, 0x2758,  | # Squirtle, Unknown, Ivysaur, King Dedede
0x2776, 0x278D, 0x27C4, 0x276F,  | # Lucario, Ike, R.O.B., Jigglypuff
0x273E, 0x276B, 0x27EC, 0xF002,  | # Toon Link, Wolf, Snake, Sonic
0x281D, 0x27A2, 0x0000, 0x0000,  | # Giga Bowser, Wario, Unknown, Unknown
0x0000, 0x0000, 0x2788, 0xF000,  | # Unknown, Unknown, Roy, Mewtwo
0x2787, 0xF001, 0xF000, 0xF017,  | # Lyn, Knuckles, Dr. Mario, Mega Man X
0x2749, 0x2727, 0x27DC, 0x0000,  | # Ridley, Waluigi, Isaac, Sami
0x0000, 0x0000, 0x0000, 0xF004,  | # Unknown, Unknown, Unknown, Young Link
0xF005, 0x280E, 0xF006, 0xF007,  | # Dark Samus, Pichu, Metal Sonic, Bomberman
0xF02B, 0xF008, 0xF016, 0x277D,  | # Big Boss, Ken, Phantom Ganon, Blood Falcon
0x0000, 0x0000, 0x0000, 0xF033,  | # Unknown, Unknown, Unknown, Lucina
0xF000, 0xF003, 0xF00A, 0xF00C,  | # Dr. Luigi, Shadow, Nu-13, Cloud
0xF00E, 0xF039, 0xF009, 0xF037,  | # Dark Pit, Sukapon, Ryu, Ninten
0xF02D, 0xF035, 0xF036, 0x2784,  | # Dry Bowser, Geno, Elizabeth, Navarre
0xF025, 0xF00B, 0xF027, 0xF012,  | # Alph, Chrom, Shulk, Yu Narukami
0xF040, 0xF02E, 0xF029, 0xF02F,  | # Squall, Toon Zelda, Daisy, Knuckle Joe
0xF02A, 0xF01B, 0x2772, 0xF026,  | # Louie, Corrin, Sceptile, Little Mac
0xF028, 0x271B, 0xF03C, 0xFF67,  | # PAC-MAN, Toad, Blaziken, Zero
0x278A, 0xF04F, 0x26FC, 0x26FC,  | # Black Knight, Masked Man, Red Alloy, Blue Alloy
0x26FC, 0x26FC, 0xF00B, 0xF01C,  | # Yellow Alloy, Green Alloy, Robin, Sans
0xF011, 0xF00F, 0xF010, 0xF014,  | # Isabelle, Palutena, Zeraora, Tails
0xF019, 0xF022, 0x2711, 0xF021,  | # Bandana Dee, Sub-Zero, Sandbag, Simon
0xF023, 0x277C, 0xF024, 0xF038,  | # Richter, Black Shadow, Metal Face, Terry
0xF032, 0xF013, 0xF030, 0xF031,  | # Fierce Deity, Joker, VectorMan, Wii Fit Trainer
0x2748, 0xF000, 0xF0AF, 0xFF42,  | # Zero Suit Samus, Roxas, Excitebiker, Mega Man
0xF033, 0x277F, 0xF059, 0xF0A9,  | # Lucina, Deathborn, Hero, Fancy Pants
0x276B, 0xF01D, 0x27FA, 0xF00D,  | # Wolf, Mythra, Super Sonic, Sephiroth
0x2797, 0x0000, 0xF01D, 0x0000,  | # Kumatora, Unknown, Pyra, Unknown
0x0000, 0xF034, 0xF045, 0x0000,  | # Unknown, Banjo-Kazooie, Incineroar, Unknown
0x276E, 0x2788, 0x0000, 0xF00C,  | # Mega Charizard X, Roy, Unknown, Zack
0x0000, 0x281D, 0xF041, 0x275C,  | # Unknown, Giga Dry Bowser, Bayonetta, Meta Knight
0x276F, 0xF01A, 0x0000, 0xF000,  | # Big Jigglypuff, Silver, Unknown, Mega Mewtwo Y
0x0000, 0xF01E, 0xF01F, 0x2776,  | # Unknown, Metal Mario, Sora, Mega Lucario
0xF015, 0xF020, 0x272D, 0x2765,  | # Ganondorf, Suitless Samus, Giant D.K., Falco
0x2796, 0xF031, 0x0000, 0x272D,  | # Lucas, Unknown, Unknown, King K. Rool
0xF042, 0xF00B, 0x0000, 0x0000,  | # Alucard, Chrom, Unknown, Unknown
0xF05C, 0x0000, 0x0000, 0x0000,  | # Rock, Unknown, King Dedede (Ultimate), Unknown
0x0000, 0x0000, 0x0000, 0xF04A,  | # Unknown, Unknown, Unknown, Shovel Knight
0xF03A, 0x0000, 0x0000, 0xF043,  | # Greninja, Unknown, Unknown, Kazuya Mishima
0x0000, 0x27FA, 0x0000, 0xF05B,  | # Unknown, Super Shadow, Unknown, Master Chief
0x2822, 0x0000, 0x0000, 0x0000,  | # Primid, Unknown, Unknown, Unknown
0xF005, 0x0000, 0x0000, 0xF03B,  | # Dark Samus, Unknown, Unknown, Sol Badguy
0x0000, 0x0000, 0x0000, 0x0000,  | # Unknown, Unknown, Unknown, Unknown
0x27ED, 0x0000, 0x0000, 0x0000 # Dragon King, Unknown, Unknown, Unknown

# Original table at $80702418
SkipResultsTable:
	.RESET
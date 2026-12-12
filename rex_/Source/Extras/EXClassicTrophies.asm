#######################################################################
Clone Classic & All-Star Result Data V1.21 [ds22, Dantarion, DukeItOut]
#######################################################################
# Note: Cosmetic slots for clone/ex characters exceeding 
# 50/0x32 need to alter code at 806C148C if they are to have Classic Congrats screens
#
# Useful trophy IDs for general modders that stumble across this asm file:
#
# 0x145 = Mewtwo
# 0x113 = Isaac
# 0x10A = Lyn
# 0x116 = Shadow
# 0x0FF = Waluigi
# 0x1A8 = Toad
# 0x1E6 = Dark Samus
# 0x224 = Blood Falcon
# 0x225 = Black Shadow
# 0x22C = Roy (Ashnard in Brawl)
# 0x24E = Knuckles
#
# To find more, locate figdisp.pac and rummage through the texture data
# Convert the decimal value to hex to get the trophy ID
####################################################################################
.alias Roy_Slot = 0x32
.alias Mewtwo_Slot = 0x33
.alias Lyn_Slot = 0x34
.alias Knuckles_Slot = 0x35
.alias Dr_Mario_Slot = 0x36
.alias Giga_Bowser_Slot = 0x2C
.alias Giga_Dry_Slot = 0x99
.alias Wario_Man_Slot = 0x2D
.alias Ridley_Slot = 0x38
.alias Waluigi_Slot = 0x39
.alias Isaac_Slot = 0x3A
.alias Young_Slot = 0x3F
.alias Dark_Samus_Slot = 0x40
.alias Pichu_Slot = 0x41
.alias Metal_Sonic_Slot = 0x42
.alias Bomberman_Slot = 0x43
.alias Sans_Slot = 0x6F
.alias Big_Boss_Slot = 0x44
.alias Blood_Falcon_Slot = 0x47
.alias Lucina_Slot = 0x4B
.alias Dr_Luigi_Slot = 0x4C
.alias Shadow_Slot = 0x4D
.alias Nu_Slot = 0x4E
.alias Cloud_Slot = 0x4F
.alias Zack_Slot = 0x97
.alias Dark_Pit_Slot = 0x50
.alias Sukapon_Slot = 0x51
.alias Ninten_Slot = 0x53 #example addition. this is ninten's brawlex slotConfig ID, self explanatory.
.alias Dry_Slot = 0x54
.alias Geno_Slot = 0x55
.alias Navarre_Slot = 0x57
.alias Shulk_Slot = 0x5A
.alias Yu_Slot = 0x5B
.alias Toon_Zelda_Slot = 0x5D
.alias Daisy_Slot = 0x5E
.alias Knuckle_Joe_Slot = 0x5F
.alias Louie_Slot = 0x60
.alias Alph_Slot = 0x58
.alias Sceptile_Slot = 0x62
.alias Little_Mac_Slot = 0x63
.alias Pac_Man_Slot = 0x64
.alias Toad_Slot = 0x65
.alias Blaziken_Slot = 0x66
.alias Black_Knight_Slot = 0x68
.alias Masked_Man_Slot = 0x69
.alias Isabelle_Slot = 0x70
.alias Palutena_Slot = 0x71
.alias Zeraora_Slot = 0x72
.alias Tails_Slot = 0x73
.alias BWD_Slot = 0x74
.alias Sandbag_Slot = 0x76
.alias Black_Shadow_Slot = 0x79
.alias Metal_Face_Slot = 0x7A
.alias Vectorman_Slot = 0x7E
.alias X_Slot = 0x37
.alias Zero_Slot = 0x67
.alias WFT_Slot = 0x7F
.alias Heels_Slot = 0x80
.alias Ult_Lucina_Slot = 0x84
.alias Deathborn_Slot = 0x85
.alias Pikachu_Libre_Slot = 0x87
.alias Ult_Wolf_Slot = 0x88
.alias Super_Sonic_Slot = 0x8A
.alias Super_Shadow_Slot = 0xBD
.alias Kumatora_Slot = 0x8C
.alias Banjo_Slot = 0x91
.alias Ult_Roy_Slot = 0x95
.alias BrawlMK_Slot = 0x9B
.alias FatD_Slot = 0x9C
.alias Silver_Slot = 0x9D
.alias Metal_Mario_Slot = 0xA1
.alias Sword_Slot = 0xA4
.alias Giant_Slot = 0xA6
.alias Ult_Falco_Slot = 0xA7
.alias Ult_Lucas_Slot = 0xA8
.alias Suitless_Slot = 0xA5
.alias K_Rool_Slot = 0xAB
.alias Kazuya_Slot = 0xBB
.alias Chief_Slot = 0xBF
.alias Primid_Slot = 0xC0
.alias Ult_Damus_Slot = 0xC4
.alias RobinM_Slot = 0x6E
.alias CorrinF_Slot = 0x61
.alias Ryu_Slot = 0x52
.alias Ken_Slot = 0x45
.alias Bayo_Slot = 0x9A
.alias Simon_Slot = 0x77
.alias Richter_Slot = 0x78
.alias Incineroar_Slot = 0x92
.alias Joker_Slot = 0x7D
.alias Hero_Slot = 0x86
.alias Terry_Slot = 0x7B
.alias Rock_Slot = 0xB0
.alias Pyra_Slot = 0x8E
.alias Mythra_Slot = 0x89
.alias Sephiroth_Slot = 0x8B
.alias Sora_Slot = 0xA2
.alias Sol_Slot = 0xC7
.alias Phantom_Slot = 0x46
.alias Squall_Slot = 0x5C
.alias Oni_Slot = 0x7C
.alias Shovel_Slot = 0xB7
.alias Eliza_Slot = 0x56
.alias SubZero_Slot = 0x75
.alias Alucard_Slot = 0xAC
.alias Dragon_King_Slot = 0xCC
.alias MMY_Slot = 0x9F
.alias M_Lucario_Slot = 0xA3
.alias M_Lucario_Trophy = 0x4B
.alias MCX_Slot = 0x94
.alias MCX_Trophy = 0x43
.alias Charizard_Slot = 0x1D
.alias Squirtle_Slot = 0x1F
.alias Ivysaur_Slot = 0x20
.alias Mewtwo_Trophy = 0x292
.alias Roy_Trophy = 0x2A1
.alias Lyn_Trophy = 0x2A2
.alias Knuckles_Trophy = 0x2A9
.alias Giga_Bowser_Trophy = 0x17
.alias Giga_Bowser_Trophy_AllStar = 0x68
.alias Giga_Dry_Trophy = 0x288
.alias Wario_Man_Trophy = 0x29
.alias Wario_Man_Trophy_AllStar = 0x6F
.alias Ridley_Trophy = 0x290
.alias Ridley_Trophy_AllStar = 0x290
.alias Waluigi_Trophy = 0x285
.alias Isaac_Trophy = 0x2AE
.alias Young_Trophy = 0x277
.alias Dark_Samus_Trophy = 0x291
.alias Charizard_Trophy = 0x75
.alias Squirtle_Trophy = 0x75
.alias Ivysaur_Trophy = 0x75
.alias Super_Sonic_Trophy = 0x5B
.alias Super_Sonic_Trophy_AllStar = 0x7B
.alias Super_Shadow_Trophy = 0x2AA
.alias Super_Shadow_Trophy_AllStar = 0x2AA
.alias Kumatora_Trophy = 0x29C
.alias Sandbag_Trophy = 0x2DB
.alias Isabelle_Trophy = 0x2A6
.alias Knuckle_Joe_Trophy = 0x28F
.alias Little_Mac_Trophy = 0x2A7
.alias Shadow_Trophy = 0x2AA
.alias Shadow_Trophy_AllStar = 0x2AA
.alias Toad_Trophy = 0x284
.alias Zeraora_Trophy = 0x297
.alias Pichu_Trophy = 0x293
.alias Blaziken_Trophy = 0x295
.alias Toon_Zelda_Trophy = 0x28D
.alias Blood_Falcon_Trophy = 0x299
.alias Black_Shadow_Trophy = 0x298
.alias Palutena_Trophy = 0x29E
.alias Dr_Mario_Trophy = 0x286
.alias Metal_Sonic_Trophy = 0x2AB
.alias Bomberman_Trophy = 0x2C1
.alias Sans_Trophy = 0x2D6
.alias Big_Boss_Trophy = 0x2AD
.alias Black_Knight_Trophy = 0x2A3
.alias Masked_Man_Trophy = 0x29D
.alias Louie_Trophy = 0x2A4
.alias Alph_Trophy = 0x2A5
.alias WFT_Trophy = 0x2B3
.alias Tails_Trophy = 0x2A8
.alias Silver_Trophy = 0x2AC
.alias Nu_Trophy = 0x2C6
.alias Daisy_Trophy = 0x279
.alias Dry_Trophy = 0x288
.alias Metal_Mario_Trophy = 0x28A
.alias Suitless_Trophy = 0x7
.alias Heels_Trophy = 0x2F
.alias FatD_Trophy = 0x53
.alias Sword_Trophy = 0x27
.alias Ult_Wolf_Trophy = 0x57
.alias Lucas_Trophy = 0x3D
.alias BrawlMK_Trophy = 0x2B
.alias Ult_Falco_Trophy = 0x25
.alias Banjo_Trophy = 0x2BD
.alias BWD_Trophy = 0x28E
.alias Geno_Trophy = 0x289
.alias Yu_Trophy = 0x2BA
.alias Sukapon_Trophy = 0x2B4
.alias K_Rool_Trophy = 0x28B
.alias Deathborn_Trophy = 0x29A
.alias Metal_Face_Trophy = 0x2B6
.alias DK_Trophy = 0x3
.alias DK_Trophy_AllStar = 0x5E
.alias Primid_Trophy = 0x171
.alias Primid_Trophy_AllStar = 0x18B
.alias Sceptile_Trophy = 0x294
.alias Lucina_Trophy = 0x2B0
.alias Ult_Lucina_Trophy = 0x2B0
.alias Shulk_Trophy = 0x2B5
.alias Navarre_Trophy = 0x2A0
.alias Kazuya_Trophy = 0x2C8
.alias Chief_Trophy = 0x2D3
.alias Dr_Luigi_Trophy = 0x287
.alias Dark_Pit_Trophy = 0x29F
.alias Pac_Man_Trophy = 0x2C7
.alias Cloud_Trophy = 0x2C9
.alias Zack_Trophy = 0x2CA
.alias Vectorman_Trophy = 0x2BC
.alias X_Trophy = 0x2C2
.alias Zero_Trophy = 0x2C3
.alias RobinM_Trophy = 0x2AF
.alias Ryu_Trophy = 0x2C4
.alias Ken_Trophy = 0x2C5
.alias Bayo_Trophy = 0x2B9
.alias CorrinF_Trophy = 0x2B2
.alias Simon_Trophy = 0x2BE
.alias Richter_Trophy = 0x2BF
.alias Incineroar_Trophy = 0x296
.alias Joker_Trophy = 0x2BB
.alias Hero_Trophy = 0x2CD
.alias Terry_Trophy = 0x2CF
.alias Rock_Trophy = 0x2D0
.alias Pyra_Trophy = 0x2B7
.alias Mythra_Trophy = 0x2B8
.alias Sephiroth_Trophy = 0x2CB
.alias Sora_Trophy = 0x2CE
.alias Sol_Trophy = 0x2D2
.alias Phantom_Trophy = 0x28C
.alias Squall_Trophy = 0x2CC
.alias Oni_Trophy = 0x278
.alias Shovel_Trophy = 0x2D5
.alias Eliza_Trophy = 0x2D4
.alias SubZero_Trophy = 0x2D1
.alias Alucard_Trophy = 0x2C0
.alias Dragon_King_Trophy = 0x2DD
.alias ZakoRed_Slot = 0x6A
.alias ZakoRed_Trophy = 0x2D7
.alias ZakoBlue_Slot = 0x6B
.alias ZakoBlue_Trophy = 0x2D8
.alias ZakoYellow_Slot = 0x6C
.alias ZakoYellow_Trophy = 0x2D9
.alias ZakoGreen_Slot = 0x6D
.alias ZakoGreen_Trophy = 0x2DA
.alias CHROMULT_Slot = 0xAD
.alias Chrom_Slot = 0x59
.alias CHROMULT_Trophy = 0x2B1
.alias Chrom_Trophy = 0x2B1
.alias Megaman_Slot = 0x83
.alias Megaman_Trophy = 0x2DC
.alias Greninja_Slot = 0xB8
.alias Greninja_Trophy = 0x2DE
.alias Excitebiker_Slot = 0x82
.alias Excitebiker_Trophy = 0x102
.alias Excitebiker_Trophy_AllStar = 0x102

.alias Ninten_Trophy = 0x29B #example addition, this is the ID of the trophy, obtained through converting the decimal value for the trophy we have cloned to hex.

op b 0x34 @ $806E29DC	#Disables vBrawl Classic Mode trophy replacement behavior for the Poke Trio.

HOOK @ $800791F0		# Music-related?
{
  lwz r12, 0x170(r3)
  cmpwi r12, 0x0;  beq- loc_0x14
  mr r3, r12;  b %END%
loc_0x14:
  lwz r3, 0x194(r3)
}
HOOK @ $806E29D0
{
	cmpwi r28, 0x2B;  ble+ GotTrophy
	li r29, Excitebiker_Trophy;cmpwi r28, Excitebiker_Slot;beq+ GotTrophy # if it's Excitebiker's P+Ex slot
	li r29, Greninja_Trophy;cmpwi r28, Greninja_Slot;beq+ GotTrophy # if it's Greninja's P+Ex slot
	li r29, Megaman_Trophy;cmpwi r28, Megaman_Slot;beq+ GotTrophy # if it's Megaman's P+Ex slot
	li r29, CHROMULT_Trophy;cmpwi r28, CHROMULT_Slot;beq+ GotTrophy # if it's CHROMULT's P+Ex slot
	li r29, Chrom_Trophy;cmpwi r28, Chrom_Slot;beq+ GotTrophy # if it's Chrom's P+Ex slot
	li r29, ZakoGreen_Trophy;cmpwi r28, ZakoGreen_Slot;beq+ GotTrophy # if it's ZakoGreen's P+Ex slot
	li r29, ZakoYellow_Trophy;cmpwi r28, ZakoYellow_Slot;beq+ GotTrophy # if it's ZakoYellow's P+Ex slot
	li r29, ZakoBlue_Trophy;cmpwi r28, ZakoBlue_Slot;beq+ GotTrophy # if it's ZakoBlue's P+Ex slot
	li r29, ZakoRed_Trophy;cmpwi r28, ZakoRed_Slot;beq+ GotTrophy # if it's ZakoRed's P+Ex slot
	li r29, Mewtwo_Trophy;  cmpwi r28, Mewtwo_Slot;  beq+ GotTrophy # If it's Mewtwo's PM slot
	li r29, Roy_Trophy; 	  cmpwi r28, Roy_Slot;	   beq+ GotTrophy # If it's Roy's PM slot
	li r29, Lyn_Trophy; 	  cmpwi r28, Lyn_Slot;	   beq+ GotTrophy # If it's Lyn's slot
	li r29, Knuckles_Trophy;cmpwi r28, Knuckles_Slot;beq+ GotTrophy # if it's Knuckles' P+ slot
	li r29, Dr_Mario_Trophy; 	  cmpwi r28, Dr_Mario_Slot;	   beq+ GotTrophy
	li r29, Giga_Bowser_Trophy;cmpwi r28, Giga_Bowser_Slot;beq+ GotTrophy # if it's Giga Bowser's slot
	li r29, Giga_Dry_Trophy; 	  cmpwi r28, Giga_Dry_Slot;	   beq+ GotTrophy
	li r29, Wario_Man_Trophy;cmpwi r28, Wario_Man_Slot;beq+ GotTrophy # if it's Wario-Man's slot
	li r29, Ridley_Trophy;cmpwi r28, Ridley_Slot;beq+ GotTrophy # if it's Ridley's P+Ex slot
	li r29, Waluigi_Trophy;cmpwi r28, Waluigi_Slot;beq+ GotTrophy # if it's Waluigi's P+Ex slot
	li r29, Isaac_Trophy; 	  cmpwi r28, Isaac_Slot;	   beq+ GotTrophy
	li r29, Young_Trophy; 	  cmpwi r28, Young_Slot;	   beq+ GotTrophy
	li r29, Dark_Samus_Trophy;cmpwi r28, Dark_Samus_Slot;beq+ GotTrophy # if it's Dark Samus' P+Ex slot
	li r29, Pichu_Trophy; 	  cmpwi r28, Pichu_Slot;	   beq+ GotTrophy
	li r29, Metal_Sonic_Trophy; 	  cmpwi r28, Metal_Sonic_Slot;	   beq+ GotTrophy
	li r29, Bomberman_Trophy; 	  cmpwi r28, Bomberman_Slot;	   beq+ GotTrophy
	li r29, Sans_Trophy; 	  cmpwi r28, Sans_Slot;	   beq+ GotTrophy
	li r29, Big_Boss_Trophy; 	  cmpwi r28, Big_Boss_Slot;	   beq+ GotTrophy
	li r29, Blood_Falcon_Trophy; 	  cmpwi r28, Blood_Falcon_Slot;	   beq+ GotTrophy
	li r29, Lucina_Trophy; 	  cmpwi r28, Lucina_Slot;	   beq+ GotTrophy
	li r29, Ult_Lucina_Trophy; 	  cmpwi r28, Ult_Lucina_Slot;	   beq+ GotTrophy
	li r29, Dr_Luigi_Trophy; 	  cmpwi r28, Dr_Luigi_Slot;	   beq+ GotTrophy
	li r29, Shadow_Trophy; 	  cmpwi r28, Shadow_Slot;	   beq+ GotTrophy
	li r29, Nu_Trophy; 	  cmpwi r28, Nu_Slot;	   beq+ GotTrophy
	li r29, Sukapon_Trophy; 	  cmpwi r28, Sukapon_Slot;	   beq+ GotTrophy
	
	 # example addition below, basically means "give this trophy if the slot equals this".
	li r29, Ninten_Trophy; 	  cmpwi r28, Ninten_Slot;	   beq+ GotTrophy
	
	li r29, Dark_Pit_Trophy; 	  cmpwi r28, Dark_Pit_Slot;	   beq+ GotTrophy
	
	li r29, Dry_Trophy; 	  cmpwi r28, Dry_Slot;	   beq+ GotTrophy
	li r29, Vectorman_Trophy; cmpwi r28, Vectorman_Slot;	beq+ GotTrophy
	li r29, X_Trophy; 	      cmpwi r28, X_Slot;	  beq+ GotTrophy
	li r29, Zero_Trophy; 	  cmpwi r28, Zero_Slot;	   beq+ GotTrophy
	li r29, Geno_Trophy; 	  cmpwi r28, Geno_Slot;	   beq+ GotTrophy
	li r29, Navarre_Trophy; 	  cmpwi r28, Navarre_Slot;	   beq+ GotTrophy
	li r29, Shulk_Trophy; 	  cmpwi r28, Shulk_Slot;	   beq+ GotTrophy
	li r29, Yu_Trophy; 	  cmpwi r28, Yu_Slot;	   beq+ GotTrophy
	li r29, Toon_Zelda_Trophy; 	  cmpwi r28, Toon_Zelda_Slot;	   beq+ GotTrophy
	li r29, Daisy_Trophy; 	  cmpwi r28, Daisy_Slot;	   beq+ GotTrophy
	li r29, Knuckle_Joe_Trophy; 	  cmpwi r28, Knuckle_Joe_Slot;	   beq+ GotTrophy
	li r29, Louie_Trophy; 	  cmpwi r28, Louie_Slot;	   beq+ GotTrophy
	li r29, Alph_Trophy;	  cmpwi r28, Alph_Slot;	   beq+ GotTrophy
	li r29, Sceptile_Trophy; 	  cmpwi r28, Sceptile_Slot;	   beq+ GotTrophy
	li r29, Little_Mac_Trophy; 	  cmpwi r28, Little_Mac_Slot;	   beq+ GotTrophy
	li r29, Toad_Trophy; 	  cmpwi r28, Toad_Slot;	   beq+ GotTrophy
	li r29, Blaziken_Trophy; 	  cmpwi r28, Blaziken_Slot;	   beq+ GotTrophy
	li r29, Black_Knight_Trophy; 	  cmpwi r28, Black_Knight_Slot;	   beq+ GotTrophy
	li r29, Masked_Man_Trophy; 	  cmpwi r28, Masked_Man_Slot;	   beq+ GotTrophy
	li r29, Isabelle_Trophy; 	  cmpwi r28, Isabelle_Slot;	   beq+ GotTrophy
	li r29, Palutena_Trophy; 	  cmpwi r28, Palutena_Slot;	   beq+ GotTrophy
	li r29, Zeraora_Trophy; 	  cmpwi r28, Zeraora_Slot;	   beq+ GotTrophy
	li r29, Tails_Trophy; 	  cmpwi r28, Tails_Slot;	   beq+ GotTrophy
	li r29, BWD_Trophy; 	  cmpwi r28, BWD_Slot;	   beq+ GotTrophy
	li r29, Sandbag_Trophy; 	  cmpwi r28, Sandbag_Slot;	   beq+ GotTrophy
	li r29, Black_Shadow_Trophy; 	  cmpwi r28, Black_Shadow_Slot;	   beq+ GotTrophy
	li r29, Metal_Face_Trophy; 	  cmpwi r28, Metal_Face_Slot;	   beq+ GotTrophy
	li r29, WFT_Trophy; 	  cmpwi r28, WFT_Slot;	   beq+ GotTrophy
	li r29, Deathborn_Trophy; 	  cmpwi r28, Deathborn_Slot;	   beq+ GotTrophy
	li r29, Suitless_Trophy; 	  cmpwi r28, Suitless_Slot;	   beq+ GotTrophy
	li r29, Heels_Trophy; 	  cmpwi r28, Heels_Slot;	   beq+ GotTrophy
	li r29, Lucina_Trophy; 	  cmpwi r28, Ult_Lucina_Slot;	   beq+ GotTrophy
	li r29, Ult_Wolf_Trophy; 	  cmpwi r28, Ult_Wolf_Slot;	   beq+ GotTrophy
	li r29, Super_Sonic_Trophy; 	  cmpwi r28, Super_Sonic_Slot;	   beq+ GotTrophy
	li r29, Super_Shadow_Trophy; 	  cmpwi r28, Super_Shadow_Slot;	   beq+ GotTrophy
	li r29, Banjo_Trophy; 	  cmpwi r28, Banjo_Slot;	   beq+ GotTrophy
	li r29, Roy_Trophy; 	  cmpwi r28, Ult_Roy_Slot;	   beq+ GotTrophy
	li r29, BrawlMK_Trophy; 	  cmpwi r28, BrawlMK_Slot;	   beq+ GotTrophy
	li r29, FatD_Trophy; 	  cmpwi r28, FatD_Slot;	   beq+ GotTrophy
	li r29, Silver_Trophy; 	  cmpwi r28, Silver_Slot;	   beq+ GotTrophy
	li r29, Metal_Mario_Trophy; 	  cmpwi r28, Metal_Mario_Slot;	   beq+ GotTrophy
	li r29, Sword_Trophy; 	  cmpwi r28, Sword_Slot;	   beq+ GotTrophy
	li r29, DK_Trophy; 	  cmpwi r28, Giant_Slot;	   beq+ GotTrophy
	li r29, Ult_Falco_Trophy; 	  cmpwi r28, Ult_Falco_Slot;	   beq+ GotTrophy
	li r29, Lucas_Trophy; 	  cmpwi r28, Ult_Lucas_Slot;	   beq+ GotTrophy
	li r29, CHROMULT_Trophy;  cmpwi r28, Chrom_Slot; 	   beq+ GotTrophy
	li r29, M_Lucario_Trophy; cmpwi r28, M_Lucario_Slot;   beq+ GotTrophy
	li r29, Mewtwo_Trophy;	  cmpwi r28, MMY_Slot; 		   beq+ GotTrophy
	li r29, MCX_Trophy;  	  cmpwi r28, MCX_Slot;  	   beq+ GotTrophy
	li r29, CorrinF_Trophy;	  cmpwi r28, CorrinF_Slot;	   beq+ GotTrophy
	li r29, RobinM_Trophy;	  cmpwi r28, RobinM_Slot;	   beq+ GotTrophy
	li r29, Ryu_Trophy;	  	  cmpwi r28, Ryu_Slot;	       beq+ GotTrophy
	li r29, Ken_Trophy;	  	  cmpwi r28, Ken_Slot;	       beq+ GotTrophy
	li r29, Bayo_Trophy;	  cmpwi r28, Bayo_Slot;	 	   beq+ GotTrophy
	li r29, Joker_Trophy;	  cmpwi r28, Joker_Slot;	   beq+ GotTrophy
	li r29, Terry_Trophy;	  cmpwi r28, Terry_Slot;	   beq+ GotTrophy
	li r29, Rock_Trophy;	  cmpwi r28, Rock_Slot; 	   beq+ GotTrophy
	li r29, Pac_Man_Trophy;	  cmpwi r28, Pac_Man_Slot; 	   beq+ GotTrophy
	li r29, Cloud_Trophy;	  cmpwi r28, Cloud_Slot; 	   beq+ GotTrophy
	li r29, Zack_Trophy;	  cmpwi r28, Zack_Slot;		   beq+ GotTrophy
	li r29, Squall_Trophy;	  cmpwi r28, Squall_Slot;	   beq+ GotTrophy
	li r29, Simon_Trophy;	  cmpwi r28, Simon_Slot;	   beq+ GotTrophy
	li r29, Richter_Trophy;	  cmpwi r28, Richter_Slot;	   beq+ GotTrophy
	li r29, Incineroar_Trophy;	cmpwi r28, Incineroar_Slot;	  beq+ GotTrophy
	li r29, Hero_Trophy;	  cmpwi r28, Hero_Slot; 	   beq+ GotTrophy
	li r29, Sephiroth_Trophy; cmpwi r28, Sephiroth_Slot;   beq+ GotTrophy
	li r29, Mythra_Trophy;	  cmpwi r28, Mythra_Slot; 	   beq+ GotTrophy
	li r29, Pyra_Trophy;	  cmpwi r28, Pyra_Slot; 	   beq+ GotTrophy
	li r29, Sora_Trophy;	  cmpwi r28, Sora_Slot; 	   beq+ GotTrophy
	li r29, Sol_Trophy;	 	  cmpwi r28, Sol_Slot;  	   beq+ GotTrophy
	li r29, Phantom_Trophy;	  cmpwi r28, Phantom_Slot; 	   beq+ GotTrophy
	li r29, SubZero_Trophy;	  cmpwi r28, SubZero_Slot; 	   beq+ GotTrophy
	li r29, Oni_Trophy;	  	  cmpwi r28, Oni_Slot; 	 	   beq+ GotTrophy
	li r29, Eliza_Trophy;	  cmpwi r28, Eliza_Slot;	   beq+ GotTrophy
	li r29, Shovel_Trophy;	  cmpwi r28, Shovel_Slot;	   beq+ GotTrophy
	li r29, Alucard_Trophy;	  cmpwi r28, Alucard_Slot;	   beq+ GotTrophy
	li r29, Dragon_King_Trophy;	  cmpwi r28, Dragon_King_Slot;	   beq+ GotTrophy
	li r29, K_Rool_Trophy; 	  cmpwi r28, K_Rool_Slot;	   beq+ GotTrophy
	li r29, Kazuya_Trophy; 	  cmpwi r28, Kazuya_Slot;	   beq+ GotTrophy
	li r29, Kumatora_Trophy;  cmpwi r28, Kumatora_Slot;	   beq+ GotTrophy
	li r29, Chief_Trophy; 	  cmpwi r28, Chief_Slot;	   beq+ GotTrophy
	li r29, Primid_Trophy; 	  cmpwi r28, Primid_Slot;	   beq+ GotTrophy
	li r29, Dark_Samus_Trophy;    cmpwi r28, Ult_Damus_Slot;	   beq+ GotTrophy
	li r29, 0x1 # Default to Mario!!!
	GotTrophy:
	rlwinm r3, r29, 0, 16, 31
}
HOOK @ $806E47D8
{
	cmpwi r4, Squirtle_Slot; beq- SquirtleTrophy
	cmpwi r4, Ivysaur_Slot; beq- IvysaurTrophy
	cmpwi r4, Charizard_Slot; beq- CharizardTrophy
	cmpwi r4, 0x2B;  ble+ GotTrophy
	li r26, Excitebiker_Trophy_AllStar;cmpwi r4, Excitebiker_Slot;beq+ GotTrophy # if it's Excitebiker's P+Ex slot
	li r26, Giga_Bowser_Trophy_AllStar;cmpwi r4, Giga_Bowser_Slot; beq+ GotTrophy # if it's Giga Bowser's slot
	li r26, Wario_Man_Trophy_AllStar;cmpwi r4, Wario_Man_Slot; beq+ GotTrophy # if it's Wario-Man's slot
	li r26, DK_Trophy_AllStar;cmpwi r4, Giant_Slot; beq+ GotTrophy # if it's Wario-Man's slot
	li r26, Super_Sonic_Trophy_AllStar;cmpwi r4, Super_Sonic_Slot; beq+ GotTrophy # if it's Wario-Man's slot
	li r26, Super_Shadow_Trophy_AllStar;cmpwi r4, Super_Shadow_Slot; beq+ GotTrophy # if it's Wario-Man's slot
	li r26, Shadow_Trophy_AllStar;cmpwi r4, Shadow_Slot; beq+ GotTrophy # if it's Wario-Man's slot
	li r26, Ridley_Trophy_AllStar;cmpwi r4, Ridley_Slot; beq+ GotTrophy # if it's Ridley's P+Ex slot
	li r26, Primid_Trophy_AllStar;cmpwi r4, Primid_Slot; beq+ GotTrophy # if it's Wario-Man's slot
	li r26, 0x95 # Default to Smash Ball!!!
	b GotTrophy
	SquirtleTrophy:
	li r26, Squirtle_Trophy; b gotTrophy
	IvysaurTrophy:
	li r26, Ivysaur_Trophy; b GotTrophy
	CharizardTrophy:
	li r26, Charizard_Trophy
	GotTrophy:
	rlwinm r3, r26, 0, 16, 31
}

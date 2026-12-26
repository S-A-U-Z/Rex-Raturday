######################################
Classic Mode Randomizer [MarioDox]
######################################
# set up for REX, as it has its own roster's random exposed in always accessible memory.

.alias addr_randomAmount = 0x9012C80E
.alias addr_randomList = 0x9012C910

.macro lhd(<reg>, <addr>) #uses r12 as register as you can't get stuff from r0
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     r12, temp_Hi
    lhz     <reg>, temp_Lo(r12)
}
.macro lwi(<reg>, <val>)
{
    .alias  temp_Hi = <val> / 0x10000
    .alias  temp_Lo = <val> & 0xFFFF
    lis     <reg>, temp_Hi
    ori     <reg>, <reg>, temp_Lo
}

CODE @ $806f8680	#sqGetPatchCHKind
{
	stwu r1,-0x40(r1)
	mflr r0
	stw r0,0x44(r1)
    	%lhd(r3, addr_randomAmount)
	lis r12,0x8003					# \
	ori r12,r12,0xfc7c				# |
	mtctr r12					# |
	bctrl						# / randi
	%lwi(r12, addr_randomList)
	lbzx r3,r12,r3
	lis r12,0x800a					# \
	ori r12,r12,0xf80c				# |
	mtctr r12					# | (CSSSlotID > SlotID)
	bctrl						# / exchangeMuSelchkind2GmCharacterKind/[muMenu]	
end:
	lwz r0,0x44(r1)
	mtlr r0
	addi r1,r1,0x40
	blr
}

# stage rando
# based off Project+/StageTable.asm

HOOK @ $806e0c14		# setStageSetting/[sqSingleSimple]
{
	lhzx r4,r4,r0		# original op
	cmpwi r4,0x38		# is target test?
	beq- %END%
	mr r30,r3
loop:
	lis r12,0x800a		# \ stage count
	lbz r3,0xf673(r12)	# /
	lis r12,0x8003					# \
	ori r12,r12,0xfc7c				# |
	mtctr r12					# |
	bctrl						# / randi
	lis r12,0x8049		# \ TABLE_STAGES start
	ori r12,r12,0x5D00	# |
	lwz r12,0x0(r12)	# /
	mulli r3,r3,0x2
	lbzx r4,r12,r3
	cmpwi r4,0xFF		# null stage
	beq- loop
	cmpwi r4,0x00		# null stage
	beq- loop
	cmpwi r4,0x37		# training room, we hate those
	beq- loop
end:
	mr r3,r30
	lwz r7,0xE0(r15)	
}

# quick bandaid to fix opponent fighters on 242 slots having always color 1.
# this is due to exchangeGmCharacterKindToMuCharKind not being compensated for 242.
op li r3,0x0 @ $806e1174	# setStageSetting/[sqSingleSimple]

# all star uses the char request above, although it's unnecessary due to being able to patch pt with the mons now.
op nop @ $806e3a04		# setupAllstarSetting/[sqSingleAllstar]
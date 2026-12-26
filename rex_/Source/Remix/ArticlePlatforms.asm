Article Can Spawn Stage Collision (Mario's Fireball) [Eon, Exul Anima]

HOOK @ $809E8268
{

    lwz r3, 0x60(r31)		# \
    lwz r3, 0xD8(r3)		#  \
    lwz r3, 0x64(r3)		#   > Load the value encoded at article's sition LA-Basic[31].
    lwz r3, 0x20(r3)		#  /
	lwz r3, 0x30(r3)		# /

	lis r11, 0x4153			# \ Loads identifying signature to check if article wants stage collision. Signature is ASCII "ASC" (Article Stage Collision).
	ori r11, r11, 0x4300	# /
	and r10, r3, r11, 0   	# Checks for signature in upper 2 bytes of LA-Basic[31] via masking.
    cmplw r10, r11          # \ If signature is not correct, branch to end. Otherwise continue.
	bne end					# /

	andi. r5, r3, 0xFF		# \ Extract number for file index within the Etc archive.

	## NOTE:
	## The accepted syntax for the stage collision generation function goes Collision Data[X][Group Y], where X is the ID of the collision file and Y is the group of the article associated with it.
	## Note that Y in this implementation is automatically acquired by another function, so there is no need to define it here. (It will always be 1 anyway because that is the ID of Mario's fireball.)


    lwz r3, 0x60(r31)
    lwz r3, 0xD8(r3)
    lwz r3, 0x0(r3) 
    lwz r12, 0x8(r3)
    lwz r12, 0x18(r12)
    mtctr r12
    bctrl					# Get main Resource ID.
    
    lwz r12, 0x0(r3)
    lwz r12, 0x44(r12)
    mtctr r12
    bctrl					# Get Etc archive file index.
    
    mr r4, r3
    lwz r3, 0x60(r31)		# r31 in this case being a chars main index.
    lwz r3, 0xD8(r3)
    lwz r3, 0x10(r3)
    

    # these 4 values are what ICs final smash had, idk the meaning of them
    li r6, 0x1F            
    li r7, 0
    li r8, 0
    li r9, 0
    
    # spawns in the collision
    lwz r12, 0x8(r3)
    lwz r12, 0x20(r12)
    mtctr r12
    bctrl
    

    # set rotY value to 0(ish) 
    lwz r3, 0x60(r31)
    lwz r3, 0xD8(r3)
    lwz r3, 0xC(r3)
    li r0, 0x0080
    stw r0, 0x10(r1)
    lfs f1, 0x10(r1)  
    lwz r12, 0x0(r3)
    lwz r12, 0x30(r12)
    mtctr r12 
    bctrl

    # tell game to realise its rotY is 0
    lwz r3, 0x60(r31)
    lwz r3, 0xD8(r3)
    lwz r3, 0xC(r3)
    lwz r12, 0x0(r3)
    lwz r12, 0x54(r12)
    mtctr r12 
    bctrl

end:
    stfs f0, 0x14(r30)		# Original instruction.

}
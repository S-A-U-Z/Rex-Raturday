############################################################################################
Game and Watch Costume Code [Sammi Husky, Desi] (TE numbering (00-19/20-29/30+) by MarioDox)
############################################################################################
HOOK @ $8084D0A4
{
#Checks if the character is Mr.Game and Watch. if it isn't, end the code.
cmpwi r31, 0x12
bne- end

#Stack Frame
stw r7, 0x2F0 (r1)

#Load Filename's CostumeID and Check if 00 (Prevents editing of Dark/Special Costumes)
lhz r7, -0x5(r6)
cmpwi r7, 0x3030
bne- restore

#Costumes 20-29 use 01 File
#If the CostumeID is less than 20, the Filename is not changed. Otherwise, Filename is 01.
cmpwi r23, 20
blt- 0x8
li r7, 0x3031

#If the CostumeID is less than 30, the Filename is not changed. Otherwise, Filename is 02.
cmpwi r23, 30
blt- 0x8
li r7, 0x3032

#Costumes 40 & higher use 03 File
#If the CostumeID is less than 40, the Filename is not changed. Otherwise, Filename is 03.
cmpwi r23, 40
blt- 0x8
li r7, 0x3033

#Costumes 50 & higher use 04 File
#If the CostumeID is less than 40, the Filename is not changed. Otherwise, Filename is 03.
cmpwi r23, 50
blt- 0x8
li r7, 0x3034

#Store Filename
sth r7, -0x5(r6)

restore:
lwz r7, 0x2F0 (r1)

end:
li r4, 3

#CostumeID 00-19 will load 00, 20-29 will load 01, 30-39 will load 02, 40-49 will load 03, 50+ will load 04
}

#############################
Sticker Size-changing removal (BEX clones fix) [MarioDox]
#############################
op b 0x2d8 @ $8081d134

#######################################
Total Trophy/Sticker Count Modifier [RedipsTheCooler]
#######################################
int 645 @ $8059ce40 # The total amount of trophies.
int 700 @ $8059ce44 # The total amount of stickers.

#######################################################################
Mute Announcer for specific character victories v.1 [MarioDox]
#######################################################################
HOOK @ $800eb184
{
  mr r4, r3				#|
  lwz r0, 0x00B8 (r30)		#|
  lwz r3, -0x4250 (r13)		#|
  mulli r0, r0, 684		#|
  add r9, r31, r0			#\ write slot id
  lbz r0, 0x0024 (r9)		#/
  cmpwi r0, 0xBB			# SLOT CHECK (Kazuya)

  lwz r3, -0x4250 (r13)		# \ original operation
  li r4, 8261			# /
  
}
op beq 0x154 @ $800eb188 # if above returns true, skip to end of function

##################################
CSS Cursor Wrap Around [MarioDox]
##################################
HOOK @ $8069d5e0 #procMove/[muSelCharHand]
{
    lfs		f4, 0x0(r30) #minX
    lfs		f5, 0x4(r30) #maxX
min:
    fcmpo	cr0, f3, f4
    bgt+	max
    lfs		f3, -0x50(r30) #0.75
    fsubs	f3, f5, f3
    b		end
max:
    fcmpo	cr0, f3, f5
    blt+	end
    lfs		f3, -0x50(r30) #0.75
    fadds	f3, f4, f3
end:
    stfs     f3, 0x90(r29) #original OP, writes cursor X pos
}

#######################################
Coin lost on death 50% > 25% [MarioDox]
#######################################
op srawi r29, r0, 2 @ $8087dcd0

#########################################
Per Fighter Death SFX skipper  [MarioDox]
#########################################
# Code exists due to being unable to stop the sound with normal methods without consequences.

.macro skip(<ftKind>)
{
	cmpwi 	r4, <ftKind>
	beq-	skip
}

HOOK @ $8087c4ec	#initStatus/[ftStatusUniqProcessDead]
{
	lwz r3,0xD8(r27)		# original op
	lwz r4,0x8(r27)			# soModuleAccesser->stageObjectPtr
	lwz r4,0x110(r4)		# fighter->ftKind

	# LIST START

	%skip(0x9B)				# Brawl Meta Knight
	%skip(0xCC)				# Dragon King

	# LIST END

	b %END%
skip:
	lis r12,0x8087			# \ offset just right after the sound call
	ori r12,r12,0xc514		# /
	mtctr r12
	bctr	
}

##################################################################################################
Smash Balls can't break with a loaded FS and Smash Balls break immediately in training [MarioDox]
##################################################################################################
HOOK @ $809a2ab4		#onPreDamageCheck/[itSmashBallCustomizer]
{
	mr r31,r4					# save BaseItem
	lis r3,0x8062 					# \ ftManager
	ori r3,r3,0x9a00 				# /
	lis r12,0x8081 					# \ ftManager::isProcessTechnique (this checks if there's a loaded FS)
	ori r12,r12,0x4d70 				# |
	mtctr r12					# |
	bctrl						# /
	cmpwi r3,0x1					# there's a loaded FS?
	beq- skip
	lis r12,0x805B					# \
	lwz r12,0x50AC(r12)				# |
	lwz r12,0x10(r12)				# |
	lwz r12,0x0(r12)				# |
	lwz r12,0x0(r12)				# / get Scene name
	lis r3,0x7371					# sq
	ori r3,r3,0x5472				# Tr(aining)
	cmpw r3,r12
	bne- end
	mr r3,r31
	lis r4,0x2200					# \ RA-BIT
	ori r4,r4,0x0002				# / 2 (isDead flag)
	lwz r3,0x60(r3)					# \
	lwz r3,0xD8(r3)					# |
	lwz r3,0x64(r3)					# | soWorkManageModuleImpl
	lwz r12,0x0(r3)					# |
	lwz r12,0x50(r12)				# | onFlag
	mtctr r12					# |
	bctrl						# /
	lwz r31,0x3C(r26)				# original op (originally r6)
	cmpwi r30,0xFF					# impossible cmp
	b %END%
skip:
	mr r3,r31
	lis r4,0x1100					# \ LA-FLOAT
	ori r4,r4,0x0006				# / 6 (hp)
	lwz r3,0x60(r3)					# \
	lwz r3,0xD8(r3)					# |
	lwz r3,0x64(r3)					# | soWorkManageModuleImpl
	lwz r12,0x0(r3)					# |
	lwz r12,0x38(r12)				# | getFloat
	mtctr r12					# |
	bctrl						# /
	lfs f0,0x28(r26)				# get damage dealt
	fcmpu cr0, f0, f1				# is the damage higher than the health?
	blt- end
	mr r3,r31
	lfs f1,0x18(r13)				# 1.0f
	fadds f1,f1,f0					# new health value: damage dealt + 1
	lis r4,0x1100					# \ LA-FLOAT
	ori r4,r4,0x0006				# / 6 (hp)
	lwz r3,0x60(r3)					# \
	lwz r3,0xD8(r3)					# |
	lwz r3,0x64(r3)					# | soWorkManageModuleImpl
	lwz r12,0x0(r3)					# |
	lwz r12,0x3C(r12)				# | setFloat
	mtctr r12					# |
	bctrl						# /
	lis r12,0x809a
	ori r12,r12,0x2b48
	mtctr r12
	bctr
end:
	cmpwi r30,10					# previous cmp to be restored
	lwz r31,0x3C(r26)				# original op (originally r6)
}

############################################################
Camera zoom ins locked if already zoomed in and through disableZoom [MarioDox]
############################################################
# somehow there's a safety check only on zoom out but not zoom in
# note, this is should be only applied to camera zoom ins on subjects, e.g. moveset calls
HOOK @ $807bc7f4		#zoomIn/[cameraSubject]
{
	mr r5,r3			# save CameraController
	lis r12,0x8009		# \
	ori r12,r12,0xd2c8	# |
	mtctr r12			# |
	bctrl				# / isDisableZoom/[CameraController] (only snake FS uses this)
	cmpwi r3,0x1
	beq- skip
	mr r3,r5
	lwz r0,0x40(r3)		# CameraController->currentControllerKind
	cmpwi r0,0xb		# is CameraController_Tech (zoomed in from characters) ?
	bne- end
skip:
	lis r12,0x807b		# \
	ori r12,r12,0xc808	# |
	mtctr r12			# |
	bctr				# / skip the zoom in
end:
	fmr f1,f31			# original op
}

#####################################
Trophy Category Expansion [MarioDox]
#####################################
# NOTE: Code got moved to sora_menu_main.rel.

# categories don't appear unless there's a trophy in them.
# Type categories' strings now got moved to index 100+, instead of index 23. Their index id wise in common3 is unchanged.
.alias maxSeriesCategories = 80
.alias maxTypeCategories = 9

# this is the only one that is in main.dol. Rest is disabled in GCT.
op li r0, maxSeriesCategories @ $800acc84

#op cmpwi r31, maxSeriesCategories @ $8114a3b4
#op cmpwi r29, maxSeriesCategories @ $81149ed0
#op cmpwi r31, maxTypeCategories @ $8114a494
#op cmpwi r29, maxTypeCategories @ $81149fd0

#op addi r5,r5,100 @ $81149904    # type category string index offset (23 > 100)
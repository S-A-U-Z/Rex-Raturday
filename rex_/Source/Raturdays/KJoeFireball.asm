###########################################################################################
[Raturdays] Knuckle Joe fireball direction + charge aura/loss + muted fireball sounds [Claude]
###########################################################################################
# Re-hooks BaseItem::processGameProc @ $80994d74 (runs every frame for every item; Stamina.asm also hooks it).
# v3: was @ $80994e4c, which only runs for items in the dead area (blast zone), so it never ran in flight.
# Appended AFTER the existing BOOST/NETBOOST codes so it wins; ends with Stamina's two original lines.
.alias g_ftDataCommon							= 0x80B88268
.alias g_ftManager                          	= 0x80B87C28
.alias ftManager__getFighter                	= 0x80814f20
.alias ftManager__getPlayerNo					= 0x80815ad0
.alias ftManager__getOwner						= 0x808159e4
.alias ftManager__lostCoin						= 0x808169ec
.alias g_ftEntryManager                     	= 0x80B87c48
.alias ftEntryManager__getEntity            	= 0x80823b24
.alias ftEntryManager__getEntryIdFromTaskId 	= 0x80823f90
.alias ftOwner__isDropOnlyBill					= 0x8081d788
.alias g_itManager                          	= 0x80B8B7F4
.alias itManager__createItem					= 0x809b1a18
.alias itManager__createMoney					= 0x809b433c
.alias BaseItem__setScale 						= 0x8099a228
.alias BaseItem__warp 							= 0x80998814
.alias BaseItem__getCreaterItem             	= 0x8099302c
.alias BaseItem__getParam						= 0x80997270
.alias g_Stage									= 0x80B8A428
.alias g_ftStatusUniqProcessDead				= 0x80b8989c
.alias ftStatusUniqProcessDead__decCoin			= 0x8087dc18
.alias soExternalValueAccesser__getStatusKind 	= 0x80797608
.alias soExternalValueAccesser__getWorkFlag  	= 0x80797710
.alias soExternalValueAccesser__getWorkInt		= 0x807976d8
.alias soValueAccesser__getConstantFloat 		= 0x80796c6c
.alias g_IfMngr									= 0x805A02D0   
.alias IfPlayer__setDamageState 				= 0x800e3684
.alias g_GameGlobal                         	= 0x805a00E0
.alias g_ecMgr									= 0x805a0148
.alias ecMgr__setEffect 						= 0x8005F7E0
.alias gfTask__getTask							= 0x8002dc40
.alias randf									= 0x8003fb64
.alias _float_1_0								= 0x80AD7DCC

.alias STAGEEX_COLOR_OVERLAY					= 0x8053F00C

.macro lf(<freg>, <reg>, <addr>)
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     <reg>, temp_Hi
    lfs     <freg>, temp_Lo(<reg>)
}
.macro lfu(<freg>, <reg>, <addr>)
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     <reg>, temp_Hi
    lfsu    <freg>, temp_Lo(<reg>)
}
.macro lwd(<reg>, <addr>)
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     <reg>, temp_Hi
    lwz     <reg>, temp_Lo(<reg>)
}
.macro lwdu(<reg1>, <reg2>, <addr>)
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     <reg2>, temp_Hi
    lwzu    <reg1>, temp_Lo(<reg2>)
}
.macro lwi(<reg>, <val>)
{
    .alias  temp_Hi = <val> / 0x10000
    .alias  temp_Lo = <val> & 0xFFFF
    lis     <reg>, temp_Hi
    ori     <reg>, <reg>, temp_Lo
}
.macro call(<addr>)
{
  	%lwi(r12, <addr>)
  	mtctr r12
  	bctrl    
}
.macro branch(<addr>)
{
    %lwi(r12, <addr>)
    mtctr r12
    bctr
}
HOOK @ $80994d74	# BaseItem::processGameProc (r3 = dead-area check result, r31 = item)
{
	# ---- [Raturdays] Knuckle Joe fireball: write its direction (LA-Basic[20]); hold still while 'dying' ----
	# Joe's fireballs = ItemEx fighter items cloning itKind 0x3E with subvariant 0x20-0x2B.
	# Item LA-Basic[21] (work id 0x10000015) = 1 -> dying: speed cleared every frame (trail fades in place).
	stwu r1, -0x60(r1)
	mflr r0
	stw r0, 0x64(r1)
	stmw r28, 0x40(r1)
	stw r3, 0x38(r1)		# keep the dead-area result
	lwz r12, 0x8C4(r31)		# baseItem->itVariation
	rlwinm r11, r12, 0, 24, 31
	cmpwi r11, 0x3E
	bne+ kjEnd
	rlwinm r11, r12, 24, 20, 31	# (variation >> 8) & 0xFFF = 0x1XX
	cmpwi r11, 0x120
	blt+ kjEnd
	cmpwi r11, 0x12B
	bgt+ kjEnd
	lwz r30, 0x60(r31)		# moduleAccesser
	lwz r30, 0xD8(r30)		# moduleEnumeration
	li r4, 1				# \ workManageModule.setInt(1, LA-Basic[19]) = test marker (hook reached)
	%lwi(r5, 0x10000013)		# |
	addi r3, r31, 0x2aac		# |
	lwz r12, 0x0(r3)		# |
	lwz r12, 0x1C(r12)		# |
	mtctr r12			# |
	bctrl				# /
	addi r3, r31, 0x2aac		# \ workManageModule.getInt(LA-Basic[21])
	%lwi(r4, 0x10000015)		# |
	lwz r12, 0x0(r3)		# |
	lwz r12, 0x18(r12)		# |
	mtctr r12			# |
	bctrl				# /
	cmpwi r3, 1
	bne+ kjMove
	lwz r3, 0x7C(r30)		# \ kineticModule->clearSpeedAll()
	lwz r12, 0x0(r3)		# |
	lwz r12, 0x2C(r12)		# |
	mtctr r12			# |
	bctrl				# /
	b kjEnd
kjMove:
	li r0, -1			# \ AttributeFlag = all
	sth r0, 0x10(r1)		# /
	addi r3, r1, 0x18		# \ speed = kineticModule->getSumSpeed3f(all)
	lwz r4, 0x7C(r30)		# |
	addi r5, r1, 0x10		# |
	lwz r12, 0x0(r4)		# |
	lwz r12, 0x40(r12)		# |
	mtctr r12			# |
	bctrl				# /
	lfs f1, 0x18(r1)		# x
	lfs f2, 0x1C(r1)		# y
	fmuls f3, f1, f1
	fmadds f3, f2, f2, f3
	%lwi(r12, 0x38D1B717)		# 0.0001
	stw r12, 0x30(r1)
	lfs f4, 0x30(r1)
	fcmpo cr0, f3, f4
	bge+ kjMoving
	li r4, 2				# \ workManageModule.setInt(2, LA-Basic[19]) = test marker (speed reads 0)
	%lwi(r5, 0x10000013)		# |
	addi r3, r31, 0x2aac		# |
	lwz r12, 0x0(r3)		# |
	lwz r12, 0x1C(r12)		# |
	mtctr r12			# |
	bctrl				# /
	b kjEnd
kjMoving:
	lwz r3, 0xC(r30)		# \ lr = postureModule->getLr()
	lwz r12, 0x0(r3)		# |
	lwz r12, 0x2C(r12)		# |
	mtctr r12			# |
	bctrl				# /
	lfs f2, 0x18(r1)
	fmuls f2, f2, f1		# forward speed = x * lr (negative = going back toward the thrower)
	lfs f1, 0x1C(r1)		# y
	%call(0x80400b38)		# atan2(y, forward) (radians, positive = up)
	%lwi(r12, 0xC0747645)		# -57.29578 / 15: in 15-degree steps, positive = nose down (as the GFX tilt)
	stw r12, 0x30(r1)
	lfs f0, 0x30(r1)
	fmuls f1, f1, f0
	%lwi(r12, 0x41C40000)		# + 24.5 (round to nearest, keep positive)
	stw r12, 0x30(r1)
	lfs f0, 0x30(r1)
	fadds f1, f1, f0
	fctiwz f1, f1
	stfd f1, 0x30(r1)
	lwz r4, 0x34(r1)		# 12..36
	cmpwi r4, 24
	blt+ kjB
	subi r4, r4, 24
kjB:
	addi r4, r4, 1			# direction code 1..24 (1 = straight ahead, 7 = straight down, 13 = back, 19 = up)
	%lwi(r5, 0x10000014)		# \ workManageModule.setInt(code, LA-Basic[20]); the item's PSA turns its effects
	addi r3, r31, 0x2aac		# |
	lwz r12, 0x0(r3)		# |
	lwz r12, 0x1C(r12)		# |
	mtctr r12			# |
	bctrl				# /
kjEnd:
	lwz r3, 0x38(r1)
	lmw r28, 0x40(r1)
	lwz r0, 0x64(r1)
	mtlr r0
	addi r1, r1, 0x60
	stw r3, 0x14(r1)	# Stamina: store check dead area
	cmpwi r3, 0		# Original operation
}

HOOK @ $80839218	# Fighter::processFixPosition (every frame, every fighter; r3 = fighter)
{
	# ---- [Raturdays] Knuckle Joe (ftKind 0x5F): stored full fireball charge -> 3 charge auras that follow him ----
	# Shown while LA-Bit[101] (0x12000065) is on (Joe is in the charge action) or the charge LA-Float[29]
	# (0x1100001D) is >= 240 (stored full charge). The aura (0x01040025) loops forever once detached, so the code spawns
	# 3 (offset + turned), moves them to him every frame (setPos) and kills them when the charge is used / he charges.
	stwu r1, -0xC0(r1)
	stw r0, 0x8(r1)
	mflr r0
	stw r0, 0xC4(r1)
	stmw r3, 0xC(r1)
	mr r31, r3
	lwz r4, 0x10C(r31)		# \ ftEntryManager->getEntity(fighter->entryId)
	%lwd(r3, g_ftEntryManager)	# |
	%call(ftEntryManager__getEntity)	# /
	cmpwi r3, 0
	beq- jtEnd
	lwz r12, 0x30(r3)		# entry->instances[0].kind
	cmpwi r12, 0x5F
	bne+ jtEnd
	lwz r30, 0x60(r31)		# moduleAccesser
	lwz r30, 0xD8(r30)		# moduleEnumeration
	lwz r29, 0x64(r30)		# workManageModule
	# -- charge loss: on death / rebirth, and when grabbed or hit out of the charging (hold) phase --
	mr r3, r31
	%call(0x80797608)		# soExternalValueAccesser::getStatusKind(fighter)
	mr r26, r3
	cmpwi r26, 0xBD			# Dead
	beq- jtReset
	cmpwi r26, 0xBE			# Rebirth
	beq- jtReset
	cmpwi r26, 0x112		# still in the neutral B charge action
	beq+ jtKeep
	mr r3, r29			# isFlag(LA-Bit[102]) = was in the charging phase (PSA sets it every hold frame)
	%lwi(r4, 0x12000066)
	lwz r12, 0x0(r3)
	lwz r12, 0x4C(r12)
	mtctr r12
	bctrl
	rlwinm. r3, r3, 0, 24, 31
	beq+ jtKeep
	mr r3, r29			# offFlag(LA-Bit[102]): handled
	%lwi(r4, 0x12000066)
	lwz r12, 0x0(r3)
	lwz r12, 0x54(r12)
	mtctr r12
	bctrl
	cmpwi r26, 0x3D			# Capture_Pulled .. Damage_Fall = grabbed or hit out of it
	blt+ jtKeep			# (fire, rolls, dodges keep the charge)
	cmpwi r26, 0x49
	bgt+ jtKeep
jtReset:
	mr r3, r29			# offFlag(LA-Bit[102])
	%lwi(r4, 0x12000066)
	lwz r12, 0x0(r3)
	lwz r12, 0x54(r12)
	mtctr r12
	bctrl
	li r0, 0			# setFloat(0.0, LA-Float[29]) = charge gone
	stw r0, 0x9C(r1)
	lfs f1, 0x9C(r1)
	mr r3, r29
	%lwi(r4, 0x1100001D)
	lwz r12, 0x0(r3)
	lwz r12, 0x3C(r12)
	mtctr r12
	bctrl
jtKeep:
	bl jtData			# r28 = data: 3 aura handles, then per aura (x offset, y offset, z rotation)
	word 0
	word 0
	word 0
	word 0x00000000
	word 0x40C00000
	word 0x00000000
	word 0x3F99999A
	word 0x40E00000
	word 0x42F00000
	word 0xBF99999A
	word 0x40A66666
	word 0x43700000
jtData:
	mflr r28
	li r27, 0			# want the auras?
	mr r3, r29			# isFlag(LA-Bit[101]) = in the charge action -> auras (v8: the charge action's own
	%lwi(r4, 0x12000065)		#   attached aura on 'bone -2' made Ratura's water flicker)
	lwz r12, 0x0(r3)
	lwz r12, 0x4C(r12)
	mtctr r12
	bctrl
	rlwinm. r3, r3, 0, 24, 31
	bne- jtYes
	mr r3, r29			# getFloat(LA-Float[29]) = charge
	%lwi(r4, 0x1100001D)
	lwz r12, 0x0(r3)
	lwz r12, 0x38(r12)
	mtctr r12
	bctrl
	%lwi(r12, 0x43700000)		# 240.0 = full
	stw r12, 0x9C(r1)
	lfs f0, 0x9C(r1)
	fcmpo cr0, f1, f0
	blt+ jtGo
jtYes:
	li r27, 1
	addi r3, r1, 0x80		# base = fighter position (feet)
	mr r4, r31
	%call(0x807973e8)		# soExternalValueAccesser::getPos
jtGo:
	li r25, 0			# aura index
jtLoop:
	slwi r24, r25, 2
	add r24, r24, r28		# r24 = &handle[i]
	mulli r23, r25, 12
	add r23, r23, r28
	addi r23, r23, 12		# r23 = &params[i]
	lwz r26, 0(r24)
	cmpwi r27, 0
	bne- jtWant
	cmpwi r26, 0
	beq+ jtNext
	lwz r3, 0x88(r30)		# effectModule->kill(handle, true, true)
	mr r4, r26
	li r5, 1
	li r6, 1
	lwz r12, 0x0(r3)
	lwz r12, 0x60(r12)
	mtctr r12
	bctrl
	li r0, 0
	stw r0, 0(r24)
	b jtNext
jtWant:
	lfs f1, 0x80(r1)		# pos = base + (x, y, 0)
	lfs f0, 0(r23)
	fadds f1, f1, f0
	stfs f1, 0x90(r1)
	lfs f1, 0x84(r1)
	lfs f0, 4(r23)
	fadds f1, f1, f0
	stfs f1, 0x94(r1)
	lfs f1, 0x88(r1)
	stfs f1, 0x98(r1)
	cmpwi r26, 0
	beq- jtSpawn
	lwz r3, 0x88(r30)		# effectModule->isExistEffect(handle) (gone after a KO etc.)
	mr r4, r26
	lwz r12, 0x0(r3)
	lwz r12, 0x84(r12)
	mtctr r12
	bctrl
	rlwinm. r3, r3, 0, 24, 31
	beq- jtSpawn
	lwz r3, 0x88(r30)		# effectModule->setPos(handle, &pos)
	mr r4, r26
	addi r5, r1, 0x90
	lwz r12, 0x0(r3)
	lwz r12, 0x78(r12)
	mtctr r12
	bctrl
	b jtNext
jtSpawn:
	li r0, 0			# rot = (0, 0, z)
	stw r0, 0xA0(r1)
	stw r0, 0xA4(r1)
	lwz r0, 8(r23)
	stw r0, 0xA8(r1)
	%lwi(r12, 0x3F800000)		# scale 1.0
	stw r12, 0x9C(r1)
	lfs f1, 0x9C(r1)
	lwz r3, 0x88(r30)		# effectModule->req(0x01040025 = the charge aura, &pos, &rot, 0, -1, 1.0)
	%lwi(r4, 0x01040025)
	addi r5, r1, 0x90
	addi r6, r1, 0xA0
	li r7, 0
	li r8, -1
	lwz r12, 0x0(r3)
	lwz r12, 0x20(r12)
	mtctr r12
	bctrl
	stw r3, 0(r24)
jtNext:
	addi r25, r25, 1
	cmpwi r25, 3
	blt+ jtLoop
jtEnd:
	lmw r3, 0xC(r1)
	lwz r0, 0xC4(r1)
	mtlr r0
	lwz r0, 0x8(r1)
	addi r1, r1, 0xC0
	lwz r28, 0x60(r3)		# Original operation
}

HOOK @ $807612c8	# soSoundModuleImpl::playSE (r3 = sound module; first instruction of the function)
{
	# ---- [Raturdays] Knuckle Joe fireballs play no sounds of their own ----
	# The Tails scope-shot clone plays a bounce/landing sound from an item sound set Joe doesn't have loaded, so
	# a random menu sound came out. Joe plays the deploy sound himself, so the item's sounds are just dropped.
	# module +0x40 = moduleAccesser, +0x8 = owner StageObject; Joe fireball = itKind (+0x8C0) 0x3E and variation
	# (+0x8C4) low byte 0x3E with subvariant 0x20..0x2B.
	lwz r12, 0x40(r3)
	cmpwi r12, 0
	beq- snOk
	lwz r12, 0x8(r12)
	cmpwi r12, 0
	beq- snOk
	lwz r11, 0x8C0(r12)
	cmpwi r11, 0x3E
	bne+ snOk
	lwz r11, 0x8C4(r12)
	rlwinm r12, r11, 0, 24, 31
	cmpwi r12, 0x3E
	bne+ snOk
	rlwinm r11, r11, 24, 20, 31
	cmpwi r11, 0x120
	blt+ snOk
	cmpwi r11, 0x12B
	bgt+ snOk
	li r3, -1			# no sound, no handle
	blr				# return straight to playSE's caller
snOk:
	stwu r1, -0x20(r1)		# Original operation
}

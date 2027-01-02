##########################################################
Windboxes add onto Knockback based on Triprate [MarioDox]
##########################################################
# 3.0 = additive
# 4.0 = capped additive, can't add more than it gives
##########################################################
HOOK @ $8076da20 #setupSpeedDamage/[soDamageTransactorActor]
{
    lwz		r12, 0x44(r30)		#\
    lwz 	r12, 0x40(r12) 		#| read hitbox data
    lwz 	r12, 0x6C(r12) 		#/ trip rate
    lis 	r5, 0x4040 		# = 3.0
    cmpw 	r12, r5
    beq- 	additive
    lis 	r5, 0x4080 		# = 4.0
    cmpw 	r12, r5
    beq- 	capped
    b 		default
additive:
    fmr 	f1, f5
    fmr 	f0, f2
    b 		%END%
capped:
    lis		r5,0x80AD
    lfs		f30,0x7638(r5)		# global 0.0 variable
    fcmpo       cr0, f5, f30 		# is the windbox pushing negatively? f30 = 0.0 here
    blt-        capped_XLeft
    beq-	%END%			# don't do anything if they're identical
capped_XRight:
    fcmpo	cr0, f6, f5 		# is the current speed stronger than our force?
    bge-        capped_Xreset
    fabs 	f1, f6
    fsubs       f1, f5, f1
    fcmpo 	cr0, f5, f1 		# if the gained speed goes over, then cap it back
    blt- 	capped_Y
    fmr 	f1, f5
    b 		capped_Y
capped_XLeft:
    fcmpo	cr0, f6, f5 		# is the current speed stronger than our force?
    ble-        capped_Xreset
    fabs 	f1, f6
    fadds       f1, f5, f1
    fcmpo 	cr0, f5, f1 		# if the gained speed goes over, then cap it back
    bgt- 	capped_Y
    fmr 	f1, f5
    b 		capped_Y
capped_Xreset:
    fmr		f1, f30
capped_Y:
    fcmpo       cr0, f2, f30 		# is the windbox pushing negatively? f30 = 0.0 here
    blt-        capped_YDown
    beq-	%END%			# don't do anything if they're identical
capped_YUp:
    fcmpo	cr0, f3, f2 		# is the current speed stronger than our force?
    bge-        capped_Yreset
    fabs 	f0, f3
    fsubs       f0, f2, f0
    fcmpo 	cr0, f2, f0 		# if the gained speed goes over, then cap it back
    blt- 	%END%
    fmr 	f0, f2
    b 		%END%
capped_YDown:
    fcmpo	cr0, f3, f2 		# is the current speed stronger than our force?
    ble-        capped_Yreset
    fabs 	f0, f3
    fadds       f0, f2, f0
    fcmpo 	cr0, f2, f0 		# if the gained speed goes over, then cap it back
    bgt- 	%END%
    fmr 	f0, f2
    b 		%END%
capped_Yreset:
    fmr		f0, f30
    b 		%END%
default:
    fsubs	f1, f5, f6
    fsubs	f0, f2, f3
}
op nop @ $8076da24

#####################################################
Projectiles and items can stick anywhere [MarioDox]
#####################################################
# makes it so only fighters are affected by the "can't stick"/"no walljump" flag

HOOK @ $80734904				#attach/[soGroundModuleImpl]
{
	stw r3,0x5C(r1)				# risky, but save soGroundModuleImpl in the stack, as all references to it after get lost
	lwz r3,0x28(r3)				# original op
}

.macro checkKind()
{
	lwz r3,0x5C(r1)				# get the soGroundModule that was saved in the stack
	lwz r3,0x54(r3)				# soGroundModuleImpl->moduleAccesser
	lwz r3,0x8(r3)				# soModuleAccesser->stageObjectPtr
	lwz r12,0x3C(r3)			# \
	lwz r12,0xA4(r12)           # | soGetKind
	mtctr r12					# |
	bctrl						# /
	cmpwi r3,0x0				# is a fighter?
	beq- default
	li r0,0x0					# set this register to 0, as the next command flips it
	b %END%
default:
	rlwinm r0,r0,25,31,31		# original op, gets flag
}

HOOK @ $80734a0c				#attach/[soGroundModuleImpl]
{
	%checkKind()
}

HOOK @ $80734b20				#attach/[soGroundModuleImpl]
{
	%checkKind()
}

HOOK @ $80734c34				#attach/[soGroundModuleImpl]
{
	%checkKind()
}

HOOK @ $80734d48				#attach/[soGroundModuleImpl]
{
	%checkKind()
}
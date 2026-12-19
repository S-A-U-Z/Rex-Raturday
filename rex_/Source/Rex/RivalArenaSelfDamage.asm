##########################################################################################
Rival Arena: Self-Damage Rules v1.0 [Sauz]
#
# Only active on Rival Arena (stage slot 0x68). Everything else in the build is untouched.
#  - Landing a hit adds its damage to the ATTACKER's percent. The victim takes no percent.
#    Projectiles, thrown items and summons credit the fighter that owns them.
#    Shield hits never reach this code, so they add nothing.
#  - Throws work the same way (thrower gains the damage).
#  - Hitting yourself (own bombs, explosives...) subtracts that damage instead (floor 0%).
#  - PSA "add damage" commands (recoil / self-damage / healing moves) are inverted.
#  - Healing items and heal effects are inverted (they raise percent).
#  - Knockback is calculated as if the victim were at KB_Percent (+ the hit's damage,
#    matching how vanilla uses post-hit percent).
#  - If the attacker is at 200%+ when a hit or throw connects, it launches with 1000 KB.
#
# Hook map (sora_melee, P+ 1.01 addresses):
#   807698DC notifyEventCollisionHit      redirect hit damage to attacker / self-hit subtract
#   80769E98 notifyEventCollisionHit2nd   fixed percent for knockback (hits)
#   8076A068 notifyEventCollisionHit2nd   200% instakill (hits)
#   80768D94 setForceDamage               redirect throw damage to thrower
#   80768E0C setForceDamage               fixed percent for knockback (throws)
#   80768FDC setForceDamage               200% instakill (throws)
#   8076AC74/8076ADE8 notifyEventAnimCmd  invert PSA add-damage
#   80769BDC heal                         invert healing
#   80769684 storeDamage                  never let percent go below 0
##########################################################################################
.alias StageID = 0x68
# Floats used below (upper halves): 0x4248 = 50.0 (KB percent), 0x4348 = 200.0, 0x447a = 1000.0

# --- Hit damage goes to the attacker -------------------------------------------------------
HOOK @ $807698DC		# soDamageModuleImpl::notifyEventCollisionHit
{
  stwu r1, -0x30(r1)
  stw r3, 0x10(r1)			# damage log entry
  stfs f0, 0x14(r1)			# victim's pending damage before this hit
  lis r12, 0x805A				# \
  lwz r12, 0xE0(r12)			# | g_GameGlobal->modeMelee->stageID
  lwz r12, 0x8(r12)			# |
  lhz r12, 0x1A(r12)			# /
  cmpwi r12, StageID;  bne+ RA1_normal	# Only on Rival Arena
  lwz r12, 0x3C(r28)			# \ victim StageObject
  lwz r12, 0x8(r12)			# /
  stw r12, 0x18(r1)
  lwz r0, 0x2C(r12)			# \
  rlwinm r0, r0, 17, 0, 8		# | object category (same test the game uses)
  srawi r0, r0, 24			# |
  cmpwi r0, 0xA;  bne- RA1_normal		# / 0xA = Fighter
  lwz r3, 0xC(r31)			# task ID of whatever hit us
  lis r12, 0x8002;  ori r12, r12, 0xDC40	# gfTask::getTask
  mtctr r12;  bctrl
  cmpwi r3, 0;  beq- RA1_normal
  li r4, 0x3C
  lis r5, 0x80AE;  addi r5, r5, -0x0F18		# StageObject type info
  lis r6, 0x80AE;  addi r6, r6, -0x0D28		# gfTask type info
  li r7, 1
  lis r12, 0x803F;  ori r12, r12, 0x0F44	# __dynamic_cast
  mtctr r12;  bctrl
  cmpwi r3, 0;  beq- RA1_normal
  lis r12, 0x8079;  ori r12, r12, 0x75B0	# soExternalValueAccesser::getTeamOwnerId
  mtctr r12;  bctrl
  lis r12, 0x8002;  ori r12, r12, 0xDC40	# gfTask::getTask
  mtctr r12;  bctrl
  cmpwi r3, 0;  beq- RA1_normal
  lwz r0, 0x2C(r3)			# \
  rlwinm r0, r0, 17, 0, 8		# | object category (same test the game uses)
  srawi r0, r0, 24			# |
  cmpwi r0, 0xA;  bne- RA1_normal		# / 0xA = Fighter
  li r4, 0x3C
  lis r5, 0x80AE;  addi r5, r5, 0x5860		# Fighter type info
  lis r6, 0x80AE;  addi r6, r6, -0x0D28		# gfTask type info
  li r7, 0
  lis r12, 0x803F;  ori r12, r12, 0x0F44	# __dynamic_cast
  mtctr r12;  bctrl
  cmpwi r3, 0;  beq- RA1_normal
  lwz r12, 0x18(r1)
  cmpw r3, r12;  beq- RA1_self		# hit by our own attack
  lwz r3, 0x60(r3)			# \ Fighter->moduleAccessor
  lwz r3, 0xD8(r3)			# | ->moduleEnumeration
  lwz r3, 0x38(r3)			# / ->soDamageModuleImpl
  fmr f1, f31				# this hit's damage
  li r4, 0
  lwz r12, 0x8(r3);  lwz r12, 0x4C(r12)	# soDamageModuleImpl::addDamage (attacker)
  mtctr r12;  bctrl
  lfs f0, 0x14(r1)			# victim's pending damage unchanged
  b RA1_done
RA1_self:
  lfs f0, 0x14(r1)
  fsubs f0, f0, f31			# self-hit subtracts
  b RA1_done
RA1_normal:
  lfs f0, 0x14(r1)
  fadds f0, f0, f31			# Original operation
RA1_done:
  lwz r3, 0x10(r1)
  addi r1, r1, 0x30
}

# --- Knockback uses a fixed percent (hits) -------------------------------------------------
HOOK @ $80769E98		# soDamageModuleImpl::notifyEventCollisionHit2nd
{
  fmr f28, f1				# Original operation (f28 = hit damage)
  lis r12, 0x805A				# \
  lwz r12, 0xE0(r12)			# | g_GameGlobal->modeMelee->stageID
  lwz r12, 0x8(r12)			# |
  lhz r12, 0x1A(r12)			# /
  cmpwi r12, StageID;  bne+ %END%	# Only on Rival Arena
  stwu r1, -0x10(r1)
  lis r12, 0x4248;  stw r12, 0x8(r1);  lfs f0, 0x8(r1)
  addi r1, r1, 0x10
  fadds f27, f0, f28			# percent used by the knockback formula
}

# --- 200% instakill (hits) -----------------------------------------------------------------
HOOK @ $8076A068		# soDamageModuleImpl::notifyEventCollisionHit2nd, after knockback clamp
{
  stwu r1, -0x20(r1)
  lis r12, 0x805A				# \
  lwz r12, 0xE0(r12)			# | g_GameGlobal->modeMelee->stageID
  lwz r12, 0x8(r12)			# |
  lhz r12, 0x1A(r12)			# /
  cmpwi r12, StageID;  bne+ RA3_end	# Only on Rival Arena
  lwz r3, 0xC(r25)			# task ID of whatever hit us
  lis r12, 0x8002;  ori r12, r12, 0xDC40	# gfTask::getTask
  mtctr r12;  bctrl
  cmpwi r3, 0;  beq- RA3_end
  li r4, 0x3C
  lis r5, 0x80AE;  addi r5, r5, -0x0F18		# StageObject type info
  lis r6, 0x80AE;  addi r6, r6, -0x0D28		# gfTask type info
  li r7, 1
  lis r12, 0x803F;  ori r12, r12, 0x0F44	# __dynamic_cast
  mtctr r12;  bctrl
  cmpwi r3, 0;  beq- RA3_end
  lis r12, 0x8079;  ori r12, r12, 0x75B0	# soExternalValueAccesser::getTeamOwnerId
  mtctr r12;  bctrl
  lis r12, 0x8002;  ori r12, r12, 0xDC40	# gfTask::getTask
  mtctr r12;  bctrl
  cmpwi r3, 0;  beq- RA3_end
  lwz r0, 0x2C(r3)			# \
  rlwinm r0, r0, 17, 0, 8		# | object category (same test the game uses)
  srawi r0, r0, 24			# |
  cmpwi r0, 0xA;  bne- RA3_end		# / 0xA = Fighter
  li r4, 0x3C
  lis r5, 0x80AE;  addi r5, r5, 0x5860		# Fighter type info
  lis r6, 0x80AE;  addi r6, r6, -0x0D28		# gfTask type info
  li r7, 0
  lis r12, 0x803F;  ori r12, r12, 0x0F44	# __dynamic_cast
  mtctr r12;  bctrl
  cmpwi r3, 0;  beq- RA3_end
  lwz r12, 0x3C(r23)			# \ victim StageObject
  lwz r12, 0x8(r12)			# /
  cmpw r3, r12;  beq- RA3_end		# no instakill on yourself
  lwz r3, 0x60(r3)			# \ Fighter->moduleAccessor
  lwz r3, 0xD8(r3)			# | ->moduleEnumeration
  lwz r3, 0x38(r3)			# / ->soDamageModuleImpl
  li r4, 0
  lwz r12, 0x8(r3);  lwz r12, 0x50(r12)	# soDamageModuleImpl::getDamage (attacker)
  mtctr r12;  bctrl
  lis r12, 0x4348;  stw r12, 0x8(r1);  lfs f0, 0x8(r1)
  fcmpo cr0, f1, f0;  blt+ RA3_end
  lis r12, 0x447A;  stw r12, 0x8(r1);  lfs f27, 0x8(r1)
RA3_end:
  addi r1, r1, 0x20
  lwz r12, 0(r24)			# Original operation
}

# --- Throw damage goes to the thrower ------------------------------------------------------
HOOK @ $80768D94		# soDamageModuleImpl::setForceDamage
{
  stwu r1, -0x30(r1)
  stw r3, 0x10(r1)
  stfs f0, 0x14(r1)
  lis r12, 0x805A				# \
  lwz r12, 0xE0(r12)			# | g_GameGlobal->modeMelee->stageID
  lwz r12, 0x8(r12)			# |
  lhz r12, 0x1A(r12)			# /
  cmpwi r12, StageID;  bne+ RA5_normal	# Only on Rival Arena
  lwz r0, 0x2C(r20)			# \
  rlwinm r0, r0, 17, 0, 8		# | object category (same test the game uses)
  srawi r0, r0, 24			# |
  cmpwi r0, 0xA;  bne- RA5_normal		# / 0xA = Fighter
  lwz r12, 0x3C(r19)			# \ victim StageObject
  lwz r12, 0x8(r12)			# /
  cmpw r20, r12;  beq- RA5_normal
  lwz r3, 0x60(r20)			# \ Fighter->moduleAccessor
  lwz r3, 0xD8(r3)			# | ->moduleEnumeration
  lwz r3, 0x38(r3)			# / ->soDamageModuleImpl
  fmr f1, f28				# throw damage
  li r4, 0
  lwz r12, 0x8(r3);  lwz r12, 0x4C(r12)	# soDamageModuleImpl::addDamage (thrower)
  mtctr r12;  bctrl
  lfs f0, 0x14(r1)
  b RA5_done
RA5_normal:
  lfs f0, 0x14(r1)
  fadds f0, f0, f28			# Original operation
RA5_done:
  lwz r3, 0x10(r1)
  addi r1, r1, 0x30
}

# --- Knockback uses a fixed percent (throws) -----------------------------------------------
HOOK @ $80768E0C		# soDamageModuleImpl::setForceDamage
{
  fmr f29, f1				# Original operation
  lis r12, 0x805A				# \
  lwz r12, 0xE0(r12)			# | g_GameGlobal->modeMelee->stageID
  lwz r12, 0x8(r12)			# |
  lhz r12, 0x1A(r12)			# /
  cmpwi r12, StageID;  bne+ %END%	# Only on Rival Arena
  stwu r1, -0x10(r1)
  lis r12, 0x4248;  stw r12, 0x8(r1);  lfs f0, 0x8(r1)
  addi r1, r1, 0x10
  fadds f29, f0, f28			# fixed percent + throw damage
}

# --- 200% instakill (throws) ---------------------------------------------------------------
HOOK @ $80768FDC		# soDamageModuleImpl::setForceDamage, after knockback clamp
{
  stwu r1, -0x20(r1)
  lis r12, 0x805A				# \
  lwz r12, 0xE0(r12)			# | g_GameGlobal->modeMelee->stageID
  lwz r12, 0x8(r12)			# |
  lhz r12, 0x1A(r12)			# /
  cmpwi r12, StageID;  bne+ RA6_end	# Only on Rival Arena
  lwz r0, 0x2C(r20)			# \
  rlwinm r0, r0, 17, 0, 8		# | object category (same test the game uses)
  srawi r0, r0, 24			# |
  cmpwi r0, 0xA;  bne- RA6_end		# / 0xA = Fighter
  lwz r12, 0x3C(r19)
  lwz r12, 0x8(r12)
  cmpw r20, r12;  beq- RA6_end
  lwz r3, 0x60(r20)			# \ Fighter->moduleAccessor
  lwz r3, 0xD8(r3)			# | ->moduleEnumeration
  lwz r3, 0x38(r3)			# / ->soDamageModuleImpl
  li r4, 0
  lwz r12, 0x8(r3);  lwz r12, 0x50(r12)	# soDamageModuleImpl::getDamage (thrower)
  mtctr r12;  bctrl
  lis r12, 0x4348;  stw r12, 0x8(r1);  lfs f0, 0x8(r1)
  fcmpo cr0, f1, f0;  blt+ RA6_end
  lis r12, 0x447A;  stw r12, 0x8(r1);  lfs f28, 0x8(r1)
RA6_end:
  addi r1, r1, 0x20
  stfs f28, 0xC(r29)			# Original operation
}

# --- PSA add-damage (recoil, self-damage, healing moves) is inverted -----------------------
HOOK @ $8076AC74		# soDamageModuleImpl::notifyEventAnimCmd
{
  fmr f1, f31				# Original operation
  lis r11, 0x805A				# \
  lwz r11, 0xE0(r11)			# | g_GameGlobal->modeMelee->stageID
  lwz r11, 0x8(r11)			# |
  lhz r11, 0x1A(r11)			# /
  cmpwi r11, StageID;  bne+ %END%	# Only on Rival Arena
  fneg f1, f1
}
HOOK @ $8076ADE8		# soDamageModuleImpl::notifyEventAnimCmd
{
  fmr f1, f31				# Original operation
  lis r11, 0x805A				# \
  lwz r11, 0xE0(r11)			# | g_GameGlobal->modeMelee->stageID
  lwz r11, 0x8(r11)			# |
  lhz r11, 0x1A(r11)			# /
  cmpwi r11, StageID;  bne+ %END%	# Only on Rival Arena
  fneg f1, f1
}

# --- Healing raises percent ----------------------------------------------------------------
HOOK @ $80769BDC		# soDamageModuleImpl::heal
{
  fmr f30, f1				# Original operation
  lis r12, 0x805A				# \
  lwz r12, 0xE0(r12)			# | g_GameGlobal->modeMelee->stageID
  lwz r12, 0x8(r12)			# |
  lhz r12, 0x1A(r12)			# /
  cmpwi r12, StageID;  bne+ %END%	# Only on Rival Arena
  fneg f30, f1
}

# --- Percent never drops below 0 -----------------------------------------------------------
HOOK @ $80769684		# soDamageModuleImpl::storeDamage
{
  fadds f1, f2, f1			# Original operation
  lis r3, 0x805A				# \
  lwz r3, 0xE0(r3)			# | g_GameGlobal->modeMelee->stageID
  lwz r3, 0x8(r3)			# |
  lhz r3, 0x1A(r3)			# /
  cmpwi r3, StageID;  bne+ %END%	# Only on Rival Arena
  fsubs f2, f1, f1			# 0.0
  fcmpo cr0, f1, f2;  bge+ %END%
  fmr f1, f2
}

###############################################
Flashing Lights on Hit toggle [MarioDox]
###############################################
.include "Source/CM_Addons/AddonAliases.asm"

.macro lwd(<reg>, <addr>)
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     <reg>, temp_Hi
    lwz     <reg>, temp_Lo(<reg>)
}

HOOK @ $8085bef8	# reqEffectScreen/[ftDamageEffectorImpl]
{
	%lwd(r12,FLSLGHIT_ONOFF_LOC)
	lwz r12, 0x8(r12)
	cmplwi r12,0x1			# enabled
	beq- default
	b %END%				# the next branch is "not-equal", it will be satisfied if the option is disabled
default:
	fcmpo cr0,f31,f1		# original op
}
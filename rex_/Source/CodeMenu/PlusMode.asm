################################
Plus Mode [GeraRReal, QuickLava]
################################
# Companion code to the Code Menu Toggle that makes it so the game forces alternate files.
# In this instance, this is for Project+.
.alias CodeMenuStart = 0x804E
.alias CodeMenuHeader = 0x031C

.macro thing()
{
	lis r12, CodeMenuStart
	lwz r12, CodeMenuHeader(r12)
	lwz r12, 8(r12)
	cmpwi r12, 0x0
	beq OriginalFunction
	lis r4, 0x506C
	ori r4, r4, 0x7573
	stw r4, -3(r6)
	lis r4, 0x2E70
	ori r4, r4, 0x6163
	stw r4, 1(r6)
	lis r4, 0x0000
	ori r4, r4, 0x0000
	stb r4, 5(r6)
	addi r3, r3, 4
CheckIfExists:
	mr r14, r3
	mr r15, r6
	sub r3, r6, r3
	addi r3, r3, 5
	lis r12, 0x8001
	ori r12, r12, 0xF59C        # checkModSDFile from FilePatchCode.asm
	mtctr r12
	bctrl
	mr r6, r15
	cmpwi r3, 0                 # The file exists
	mr r3, r14
	beq OriginalFunction
Restore:
	lis r4, 0x0000
	ori r4, r4, 0x0000
	stw r4, 1(r6)
	stw r4, 5(r6)
	lis r4, 0x2E70
	ori r4, r4, 0x6163
	stw r4, -3(r6)
}

HOOK @ $8084C708 ## PSA
{
	%thing()
OriginalFunction:
	stw r24, 8(r1)
}

HOOK @ $8084D0A0 ## Costume
{
	%thing()
OriginalFunction:
	stw r24, 8(r1)
}

HOOK @ $8084D1D4 ## Motion
{
	%thing()
OriginalFunction:
	stw r24, 8(r1)
}

HOOK @ $8084D2B0 ## Ect
{
	%thing()
OriginalFunction:
	stw r24, 8(r1)
}
HOOK @ $8084D388 ## MotionEct
{
	%thing()
OriginalFunction:
	stw r24, 8(r1)
}

HOOK @ $8057390c ## QuickLava's Hidden Alt Sets
{
	%thing()
OriginalFunction:
	addi r3, r1, 0x34
}
ICs Clone Patches [Eon]
.macro checkPartner(<arg1>)
{
    cmpwi r0, <arg1>
}
.macro assignPartner(<fighterID>, <CSSSlot>, <subFighterID>)
{
    li r0, <CSSSlot>
    mulli r0, r0, 0x10
    add r3, r3, r0
    li r0, <subFighterID>
    mulli r0, r0, 0x4
    add r3, r3, r0
    li r0, <fighterID>
    stw r0, 0x0(r3)
}


HOOK @ $8081DF1C #init/[ftEntry]
{
  mr r0, r4
  %checkPartner(0x42)                      # <--- ID
  beq ICsClone

  #%checkPartner(0x45) #example extension
  #beq ICsClone

  subi r0, r4, 3
  cmplwi r0, 42
  b %end%

ICsClone:
    li r0, 2
    stb r0, 0xE(r27)
    
exit:
    lis r12, 0x8081
    ori r12, r12, 0xDF8C
    mtctr r12
    bctr 
}

HOOK @ $8082E7FC #__ct/[ftInput]
{
  %checkPartner(0x10) #original Nana
  beq %end%
  
  %checkPartner(0x42) #first clone        # <--- ID
  beq %end%
  
}

PULSE
{
	lis r3,0x817C
	ori r3, r3, 0x8680
  %assignPartner(0x42, 0x42, 1) #fighter ID, CSS Slot ID, subFighterID (0 = base, 1 = second fighter) <- ID
	blr
}


CODE @ $80814FF8 #getSubFighter
{
  lbz r0, 0xE(r3)
  cmpwi r0, 2
}
CODE @ $80815138 #isSubFighterActivate
{
  lbz r0, 0xE(r3)
  cmpwi r0, 2
}
CODE @ $808151E0 #isSubFighterDead
{
  lbz r0, 0xE(r3)
  cmpwi r0, 2
}
CODE @ $80815374 #isSubFighterPositionAccessible
{
  lbz r0, 0xE(r3)
  cmpwi r0, 2
}



Partner AI fixes [Eon]

HOOK @ $8082e888 #partner uses base char for AI, catches problems elsewhere easier
{
  cmpwi r30, 0xF
  beq vanilla
clone:
  mr r7, r30
  b %end%
vanilla:
  li r7, 0x10
}

.macro checkPartner(<arg1>)
{

   mr r3, r30
   li r4, 1
   li r5, <arg1>
   lis r12, 0x8091
   ori r12, r12, 0x60C0
   mtctr r12
   bctrl
}
HOOK @ $80904790
{
   cmpwi r3, 0
   bne %end%
   %checkPartner(0x42)                                      <--- ID
   cmpwi r3, 0

   #bne %end%
   #%checkPartner(0x44) #example extension for more clones
   #cmpwi r3, 0
}
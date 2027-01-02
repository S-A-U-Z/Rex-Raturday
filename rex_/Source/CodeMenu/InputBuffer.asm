
###########################################################
Per Player and Per Name Input Buffer V2.0 [Desiac, R+]
#
# 2.0: Each name now has its own buffer (0-5), set with the
#      "BUFFER" row of CSS Custom Controls.
#      The value for each player is settled once, when the
#      match is set up, and kept in the match settings:
#        1. Code Menu "Input Buffer", if it isn't 0
#        2. The buffer of the player's name
#        3. 0 (the Damage Gauge 3-frame rule still applies)
#      Nothing can change it during the match, and replays
#      keep it because they save the match settings.
###########################################################
.alias CodeMenuStart  = 0x804E
.alias CodeMenuHeader = 0x02C4       #Offset of word containing location of the player 1 toggle. Source is compiled with headers for this.
.alias TagSize        = 0x124
.alias TagBuffer      = 0x121        #Buffer byte in each name's record. First of 3 bytes the game never uses, right after the controls (0xF4-0x120).
.alias NoTag          = 0x78

#Names are reset by copying 0x2D bytes of default controls. Copy 1 more (a 0), so a new name can't inherit the buffer of a deleted one.
op li r5, 0x2E @ $8004D270
op li r5, 0x2E @ $8004D3AC
op li r5, 0x2E @ $8004D548

#Match setup, right after the controls of each name are loaded and right before the replay copies the match settings.
#Not reached when watching a replay, so the recorded values are used there.
HOOK @ $8095FF5C
{
  lis r10, CodeMenuStart
  lis r11, 0x805A
  lwz r11, 0xE0(r11)
  lwz r11, 0x28(r11)          #Name records
  mr r12, r31                 #Match settings
  li r9, 4
  mtctr r9
playerLoop:
  lwz r8, CodeMenuHeader(r10) #\ Code Menu Input Buffer of this player
  lbz r9, 0xB(r8)             #/
  cmpwi r9, 0
  bne storeBuffer             #Anything other than 0 overrides the name
  lbz r8, 0xB0(r12)           #Name index (0x98 + 0x18)
  cmplwi r8, NoTag
  bge storeBuffer             #No name = 0
  mulli r8, r8, TagSize
  add r8, r8, r11
  lbz r9, TagBuffer(r8)
  cmplwi r9, 5
  ble storeBuffer
  li r9, 0                    #Not a value the menu can save
storeBuffer:
  lbz r8, 0xE5(r12)           #\ 0x4D (+ 0x98). Player 1's lowest two bits are ALC and the 3-frame buffer (see L-Cancel.asm),
  rlwimi r8, r9, 2, 24, 29    #| so this uses the six above them.
  stb r8, 0xE5(r12)           #/
  addi r12, r12, 0x5C
  addi r10, r10, 4
  bdnz playerLoop
  lbz r0, 0x8(r31)            #Original operation
}

HOOK @ $8085B788
{
  lwz r4, 0x2C(r31)
  lwz r4, 0xF4(r4)            #Player ID
  cmplwi r4, 3
  bgt storeBuffer             #Not one of the four players
  mulli r4, r4, 0x5C
  lis r12, 0x805A
  lwz r12, 0xE0(r12)
  lwz r12, 0x8(r12)           #Match settings
  add r12, r12, r4
  lbz r12, 0xE5(r12)
  rlwinm. r12, r12, 30, 2, 31
  beq storeBuffer             #0 keeps the original buffer
  mr r3, r12
storeBuffer:
  stw r3, 0x15C(r31)          #Original operation
}

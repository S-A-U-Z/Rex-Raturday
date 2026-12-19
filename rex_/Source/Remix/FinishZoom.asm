############################################
!Ultimate-Style Hitlag (Hitstop) [Exul Anima]
############################################

## NOTE:
## During hitlag in Ultimate, animations of characters and other objects interacting with the hit don't freeze like in previous titles, but instead get ridiculously slowed down.
## This was done so that slow motion during Special/Finish Zoom is possible even when the characters should be otherwise frozen in place for hitlag to sell the effect.
## Slowdown instead of freezing is a VERY subtle visual change. At normal gameplay speed it's practically imperceptible and has no bearing on gameplay since physics is locked for those in hitlag anyway.
##
## As of current this feature doesn't work, as it messes up the ability of hitlag to hold characters in place.
## This will be fixed in the future to make Finish Zoom feature complete.

HOOK @ $8070F8A8
{
    cmplwi r30, 0x1             # \ This is set to 1 if the currently processed entity is a fighter or fighter-adjacent entity (2nd Ice Climber, Waddle-Dees/Doos, etc).
    bne end                     # /

isFighter:
    lwz r12, 0xD8(r29)          # \ Base pointer to be used.
    lwz r12, 0x44(r12)          # /
    lwz r10, 0x10(r12)          # Current hitstop frames.
    lbz r9, 0xA(r12)            # Hitstop flag.
    lwz r12, 0x14(r29)          # \
    lfs f13, 0x4C(r12)          #  > Load current animation speed (0x4C) and frame (0x40).
    lfs f12, 0x40(r12)          # /
    cmplwi r9, 0x0              # \
    beq notStarted              #  > Check if flag indicates hitstop has started yet.
    bgt inProgress              # /

    ## NOTE:
    ## r9  = hitstop flag
    ## r10 = current hitstop frames
    ## r11 = scratch register
    ## r12 = scratch register
    ## ----------------------------------
    ## f12 = current animation frame
    ## f13 = current animation speed

notStarted:
    cmplwi r10, 0x1             # \ Check if there are any frames of hitstop remaining.
    ble end                     # /

aboutToStart:
    lwz r12, 0xD8(r29)          # \
    lwz r12, 0x44(r12)          #  > Store animation speed from before hitstop.
    stfs f13, 0xB0(r12)         # /
    lwz r12, 0xD8(r29)          # \
    lwz r12, 0x44(r12)          #  > Store animation frame from before hitstop.
    stfs f12, 0xB4(r12)         # /
    lis r12, 0x3E00             # \
    ori r12, r12, 0x0000        #  \ Load 1/32 as float value.
    stw r12, -0x18(r1)          #  /
    lfs f13, -0x18(r1)          # /

    lis r11, 0x9018             # \ Load flag for if Finish Zoom is occurring.
    lwz r11, -0xCD0(r11)        # /
    cmplwi r11, 0x1             # \ If Finish Zoom is not active, load 1/256 for float value.
    bnel notZoomConstant        # /

    lwz r12, 0x14(r29)          # \ Replace current animation speed.
    stfs f13, 0x4C(r12)         # /
    li r9, 0x1                  # \
    lwz r12, 0xD8(r29)          #  \ Denote flag for hitstop in progress.
    lwz r12, 0x44(r12)          #  /
    stb r9, 0xA(r12)            # /

    lwz r4, 0xD8(r29)           # 
    lis r3, -0x7F52             # 
    lfs f1, 0x4D80(r3)          # 
    lwz r3, 0x8(r4)             # 
    lwz r12, 0x0(r3)            # 
    lwz r12, 0x18(r12)          # 
    mtctr r12                   # 
    bctrl                       # Update animation frame

    ba 0x70F8C8                 # Branch to different codepath where animation isn't frozen during hitstop.

inProgress:
    cmplwi r10, 0x1             # \ If there are about to be no more frames of hitstop, branch to code for if hitstop is ending.
    ble isEnding                # /
    lis r12, 0x3E00             # \
    ori r12, r12, 0x0000        #  \ Load 1/32 as float value.
    stw r12, -0x18(r1)          #  /
    lfs f13, -0x18(r1)          # /

    lis r11, 0x9018             # \ Load flag for if Finish Zoom is occurring.
    lwz r11, -0xCD0(r11)        # /
    cmplwi r11, 0x1             # \ If Finish Zoom is not active, load 1/256 for float value.
    bnel notZoomConstant        # /

    lwz r12, 0x14(r29)          # \ Replace current animation speed.
    stfs f13, 0x4C(r12)         # /

    lwz r4, 0xD8(r29)           # 
    lis r3, -0x7F52             # 
    lfs f1, 0x4D80(r3)          # 
    lwz r3, 0x8(r4)             # 
    lwz r12, 0x0(r3)            # 
    lwz r12, 0x18(r12)          # 
    mtctr r12                   # 
    bctrl                       # Update animation frame
    
    ba 0x70F8C8                 # Branch to different codepath where animation isn't frozen during hitstop.

isEnding:
    lwz r12, 0xD8(r29)          # \
    lwz r12, 0x44(r12)          #  > Load stored animation speed from before hitstop.
    lfs f13, 0xB0(r12)          # /
    lwz r12, 0xD8(r29)          # \
    lwz r12, 0x44(r12)          #  > Load stored animation frame from before hitstop.
    lfs f12, 0xB4(r12)          # /
    li r11, 0x0                 # \
    stw r11, 0xB0(r12)          #  > Reset stored animation speed and frame values to zero.
    stw r11, 0xB4(r12)          # /
    lwz r12, 0x14(r29)          # \ Restore animation speed from before hitstop.
    stfs f13, 0x4C(r12)         # /
    lwz r12, 0x14(r29)          # \ Restore animation frame from before hitstop.
    stfs f12, 0x40(r12)         # /
    li r9, 0x0                  # \
    lwz r12, 0xD8(r29)          #  \ Denote flag for hitstop being ended.
    lwz r12, 0x44(r12)          #  /
    stb r9, 0xA(r12)            # /
    b end

notZoomConstant:
    lis r12, 0x3B80             # \
    ori r12, r12, 0x0000        #  \ Load 1/256 as float value for animation speed.
    stw r12, -0x18(r1)          #  /
    lfs f13, -0x18(r1)          # /
    blr

    ## NOTE:
    ## How this code (roughly) works:
    ## Check if hitlag is occurring.
    ##
    ## CASE 0:
    ## If not in hitlag (flag == 0x00 AND remaining hitlag frames == 0):
    ## Skip everything, no altered behavior
    ##
    ## CASE 1:
    ## If hitlag needs to start (flag == 0x00 AND remaining hitlag frames > 0):
    ## Store original animation speed
    ## Replace animation speed with 1/256 (or 1/32 if in Finish Zoom)
    ## Store original animation frame
    ## Denote hitlag now in progress (flag = 0x01)
    ##
    ## CASE 2:
    ## If hitlag now in progress (flag == 0x01 AND remaining hitlag frames > 0):
    ## Skip storing original animation speed since it's already stored
    ## Replace animation speed with 1/256 (or 1/32 if in Finish Zoom)
    ## Skip storing original animation frame since it's already stored
    ##
    ## CASE 3:
    ## If hitlag is about to end (flag == 0x01 AND remaining hitlag frames == 0):
    ## Restore original animation speed
    ## Restore original animation frame
    ## Denote hitlag is about to end (flag = 0x00)

end:
    lwz r3, 0xD8(r29)   # Original instruction.
}

#######################################
Ultimate-Style Finish Zoom [Exul Anima]
#######################################

HOOK @ $8087633C
{
    ## NOTE:
    ## The prologue and epilogue of this function and code for determining lethality of the current launch trajectory is borrowed from the Code Menu.
    ## "[CM: DrawDI] Set Trajectory Buffers" in CodeMenu.asm is where this aforementioned code comes from.
    ## Check the Code Menu source for the borrowed portion's documentation.
    ## All original code made specifically for the functionality in this source file is documented as usual.

    /* Back up registers. */

    stw r0, -0x4(r1)
    mflr r0
    stw r0, 0x4(r1)
    mfctr r0
    stw r0, -0x8(r1)
    mr r11, r1                  # \ Save FPRs.
    bla 0x3F1254                # /
    stwu r1, -0x200(r1)
    stmw r3, 0x8(r1)
    mr r21, r11                 # Store previous stack pointer.
    li r14, 0x1
    lis r3, 0x804e
    lwz r3, 0x644(r3)
    rlwinm r4, r3, 16, 16, 31   # (Mask: 0xffff0000)
    cmplwi r4, 0xcccc
    bne loc_0x02C
    li r14, 0x0
loc_0x02C:
    cmpwi r14, 0x0
    beq loc_0x035
    lwz r14, 0x0(r3)
    cmpw r14, r30
    beq loc_0x034
loc_0x031:
    lwzu r14, 0x8(r3)
    cmplwi r14, 0x0
    beq loc_0x035
    cmpw r14, r30
    bne+ loc_0x031
loc_0x034:
    lwz r14, 0x4(r3)
loc_0x035:
    cmpwi r14, 0x0
    beq epilogue
    lis r28, 0x805c
    lbz r28, -0x75f5(r28)
    lfs f7, 0x2c(r14)
    lfs f9, 0x30(r14)
    lfs f10, 0xc(r31)           # \ Fix detection of knockback X,Y values on freezing moves.
    lfs f11, 0x10(r31)          # /
    lwz r15, 0x64(r14)
    lwz r31, 0x8(r15)
    lis r3, 0x66
    ori r3, r3, 0xffff
    stw r3, 0x8(r31)
    li r3, 0x0
    stw r3, 0xc(r31)
    stw r3, 0x14(r31)
    addi r3, r31, 0x14
    stw r3, 0x0(r31)
    li r25, 0x0
    cmpwi r25, 0x2
    bge epilogue
loc_0x04A:
    lwz r15, 0xC(r14)           # \
    lfs f5, 0xC(r15)            #  > Fix detection of fighter X,Y position on freezing moves.
    lfs f6, 0x10(r15)           # /
    lwz r30, 0x4(r14)
    li r3, 0x0
    stw r3, -0x10(r1)
    lfs f8, -0x10(r1)

    /* CalcTrajectory() */

    lwz r3, -0x41a8(r13)
    lfs f19, 0x158(r3)
    lfs f20, 0x15c(r3)
    lfs f17, 0x160(r3)
    lfs f18, 0x164(r3)
    cmpwi r30, 0x200            # KO prediction function iterations.
    ble initTestKO
    li r30, 0x200               # The higher the iterations, the greater distances it can predict across.

initTestKO:
    cmpwi r30, 0x0
    ble loc_0x09C
loopTestKO:
    stfs f5, 0x80(r1)           # \
    stfs f6, 0x84(r1)           #  \
    li r4, 0x0                  #   > Store previous step's coordinates.
    stw r4, 0x88(r1)            #  /
    stw r4, 0x8C(r1)            # /

    fmuls f0, f10, f10
    fmuls f2, f11, f11
    fadds f12, f0, f2
    fmr f1, f12
    bla 0x3db58
    fmuls f0, f1, f12
    lis r3, 0xbd50
    ori r3, r3, 0xe560
    stw r3, -0x10(r1)
    lfs f2, -0x10(r1)
    fadds f2, f0, f2
    fdivs f0, f2, f0
    lis r3, 0xbf80
    stw r3, -0x10(r1)
    lfs f2, -0x10(r1)
    fadds f0, f0, f2
    fmuls f12, f10, f0
    fmuls f13, f11, f0
    fadds f10, f10, f12
    fadds f11, f11, f13
    fadds f5, f5, f10
    fadds f6, f6, f8
    fadds f6, f6, f11
    fadds f8, f8, f7

    stfs f5, 0x90(r1)           # \
    stfs f6, 0x94(r1)           #  \
    li r4, 0x0                  #   > Store current step's coordinates.
    stw r4, 0x98(r1)            #  /
    stw r4, 0x9C(r1)            # /
    
    psq_l f22, 0x80(r1), 0, 0   # \
    psq_l f23, 0x90(r1), 0, 0   #  \ Get direction vector of launch.
    ps_sub f23, f23, f22        #  /
    psq_st f23, 0x90(r1), 0, 0  # /

    /* Save FPRs. */

    stfd f0, -0x98(r21)
    stfd f1, -0x100(r21)
    stfd f2, -0x108(r21)
    stfd f3, -0x110(r21)
    stfd f4, -0x118(r21)
    stfd f5, -0x120(r21)
    stfd f6, -0x128(r21)
    stfd f7, -0x130(r21)
    stfd f8, -0x138(r21)
    stfd f9, -0x140(r21)
    stfd f10, -0x148(r21)
    stfd f11, -0x150(r21)
    stfd f12, -0x158(r21)
    stfd f13, -0x160(r21)
    stfd f14, -0x168(r21)
    
    addi r3, r1, 0x80           # Previous step's coordinates.
    addi r4, r1, 0x90           # Current step's coordinates.
    li r5, 0x1                  # Unknown. Set to 1.
    li r6, 0x0                  # Unknown. Set to 0.
    li r7, 0x0                  # Unknown. Set to 0.
    li r8, 0x1                  # Layer mask. Unsure of the settings, set to 1.
    bla 0x932600                # stRayCheck/[Vec3f]/st_utility.o
    cmplwi r3, 0x1              # \ If a floor, wall, or ceiling is in the way, Finish Zoom fails.
    beq epilogue                # /

    /* Restore FPRs. */

    lfd f0, -0x98(r21)
    lfd f1, -0x100(r21)
    lfd f2, -0x108(r21)
    lfd f3, -0x110(r21)
    lfd f4, -0x118(r21)
    lfd f5, -0x120(r21)
    lfd f6, -0x128(r21)
    lfd f7, -0x130(r21)
    lfd f8, -0x138(r21)
    lfd f9, -0x140(r21)
    lfd f10, -0x148(r21)
    lfd f11, -0x150(r21)
    lfd f12, -0x158(r21)
    lfd f13, -0x160(r21)
    lfd f14, -0x168(r21)

    fcmpu cr0, f8, f9
    bge loc_0x084
    fmr f8, f9
loc_0x084:
    li r3, 0x1
    fcmpu cr0, f6, f17
    ble loc_0x08D
    lis r4, 0x4019
    ori r4, r4, 0x999a
    stw r4, -0x10(r1)
    lfs f12, -0x10(r1)
    fcmpu cr0, f11, f12
    bgt loc_0x094
loc_0x08D:
    fcmpu cr0, f5, f19
    blt loc_0x094
    fcmpu cr0, f5, f20
    bgt loc_0x094
    fcmpu cr0, f6, f18
    blt loc_0x094
    li r3, 0x0
loc_0x094:
    cmpwi r3, 0x1			    # If trajectory crosses blast zone
    bne nonlethalLaunch
    b lethalLaunch
nonlethalLaunch:
    subi r30, r30, 0x1
    cmpwi r30, 0x0
    bgt+ loopTestKO             # End of calculation loop
loc_0x09C:
    lwz r31, 0x10(r14)
    lfs f10, 0x8(r31)
    lfs f11, 0xc(r31)

    addi r25, r25, 0x1
    cmpwi r25, 0x2
    blt+ loc_0x04A
    b epilogue

lethalLaunch:

    /* Error checking for infinity or NaN knockback values. */

    stfs f0, -0x20(r1)          # \
    lwz r12, -0x20(r1)          #  \
    andis. r12, r12, 0x7F80     #   > If the exponent bits are all on, then the number is an infinity or NaN.
    lis r11, 0x7F80             #  /
    cmplw r12, r11              # /
    beq epilogue                # Exit if so.

    /* Check if this is a stock match. */

	lis r12, 0x9018             # \ Load rule mode
	lbz r12, -0xC9E(r12)        # /
	cmpwi r12, 1                # \ Only stock matches check stock counts!
	bne+ epilogue               # /
	
    /* Check if only 2 players remain in the current match, only in modes other than VS. */

    bla 0x02D018                # getInstance/[gfSceneManager].
    lwz r3, 0x10(r3)            # Load currentSequence (10th offset from scene manager) into r3.
    lwz r3, 0x0(r3)             # \ Load address of currentSequence name into r3 and save for later.
    mr r11, r3                  # /

    lis r4, 0x8070              # \ Load address of string "sqVsMelee" into r4.
    ori r4, r4, 0x17E0          # /
    bla 0x3FA3FC                # strcmp/string.o
    cmpwi r3, 0x0               # \ If sequence name strings match, skip.
    beq stocks                  # /

    mr r3, r11                  # Restore address of currentSequence name to r3.
    lis r4, 0x8070              # \ Load address of string "sqSpMelee" into r4.
    ori r4, r4, 0x17F8          # /
    bla 0x3FA3FC                # strcmp/string.o
    cmpwi r3, 0x0               # \ If sequence name strings match, skip.
    beq stocks                  # /
    b notVS                     # Otherwise continue: this is not VS or Special VS.

notVS:
    cmplwi r18,0x0              # \ Safety check when damage action is called from non damage sources
    beq epilogue                # /
    lwz r3, 0x70(r18)           # \
    lwz r3, 0x20(r3)            #  \ Get player ID.
    lwz r3, 0xC(r3)             #  /
    lhz r3, 0x2(r3)             # /
    mulli r3, r3, 0x244         # \
    lis r4, 0x8062              #  \
    ori r4, r4, 0x3324          #   > Use as multiple of offset to get base fighter offset.
    add r3, r3, r4              #  /
    lwz r3, 0x0(r3)             # /
    mr r7, r3                   # Preserve offset for comparison.
    bla 0x797520                # \ Get team number of player.
    mr r8, r3                   # /

    li r30, 0x6                 # Loop 7 times for up to 7 fighters in a match.
    lis r25, 0x8062             # \ Base pointer for player match attributes.
    ori r25, r25, 0x3324        # /
    li r9, 0x0                  # Loop accumulator counting how many valid fighters checked.
loopCheckPlayers:
    mr r12, r25                 # Copy base pointer.
    lwz r11, 0x0(r12)           # \
    lis r10, 0x8000             #  \
    cmplw r11, r10              #   \
    blt notPlayer               #    > Sanity check on pointers. If these are invalid then the currently checked player doesn't exist.
    lis r10, 0x9400             #   /
    cmplw r11, r10              #  /
    bgt notPlayer               # /
    lbz r11, -0x2A(r12)         # \
    cmplwi r11, 0x1             #  \ If the character is transformed, use transformed character offset.
    bne noTransf                #  /
    addi r12, r12, 0x8          # /
noTransf:
    subi r11, r25, 0xC          # \
    lwz r11, 0x0(r11)           #  \
    lwz r11, 0x44(r11)          #   > If player is out of the match, skip.
    cmplwi r11, 0x0             #  /
    beq notPlayer               # /

    cmplw r7, r3                # \ If player checked is themself, skip.
    beq notPlayer               # /
    lwz r3, 0x0(r12)            # StageObject *
    bla 0x797520                # Get team number of player.
    cmplw r8, r3                # \ If not on the same team as hit player, doesn't count.
    beq notPlayer               # /

    addi r9, r9, 0x1            # Increment fighter accumulator.
notPlayer:
    cmplwi r30, 0x0             # Check if loop is done.
    addi r25, r25, 0x244        # Increase base pointer by this offset.
    subi r30, r30, 0x1          # Decrement loop iterator.
    bgt+ loopCheckPlayers       # If loop is not done, repeat loop.
    cmplwi r9, 0x1              # \ If 2 valid fighters remain in the match then continue.
    ble stocks                  # /
    b epilogue                  # Otherwise cancel Finish Zoom.

    /* Check if player being hit is on last stock. */

stocks:
    cmplwi r18,0x0              # \ Safety check when damage action is called from non damage sources
    beq epilogue                # /
    lwz r3, 0x70(r18)           # \
    lwz r3, 0x20(r3)            #  \ Get player ID.
    lwz r3, 0xC(r3)             #  /
    lhz r3, 0x2(r3)             # /
    mulli r3, r3, 0x244         # \
    lis r4, 0x8062              #  \
    ori r4, r4, 0x3318          #   \ Use as multiple of offset to get stocks for currently hit player.
    add r3, r3, r4              #   /
    lwz r3, 0x0(r3)             #  /
    lwz r3, 0x44(r3)            # /
    cmplwi r3, 0x1              # \ Continue only if the currently hit player has 1 stock remaining.
    bne epilogue                # /

    /* Check how long it's been since the player being hit was last hit with a Finish Zoom. */

    ## NOTE: All times are in frames independent of gameplay speed.

    lis r12, 0x9018             # \ Get time saved since last Finish Zoom occurred.
    lwz r12, -0xCCC(r12)        # /
    lis r11, 0xCCCC             # \
    ori r11, r11, 0xCCCC        #  \
    cmplw r12, r11              #   \
    bne notFirstZoom            #    > If timer is uninitialized (i.e. the first Finish Zoom of the current game session), set to zero.
    li r11, 0x0                 #   /
    lis r12, 0x9018             #  /
    stw r11, -0xCCC(r12)        # /
notFirstZoom:
    lis r12, 0x9018             # \ Get time saved since last Finish Zoom occurred.
    lwz r12, -0xCCC(r12)        # /
    lis r11, 0x805B             # \ Get current world timer to compare against.
    lwz r11, 0x5014(r11)        # /
    sub r12, r11, r12           # \ If the currently hit player has been hit by a Finish Zoom in the last 120 frames, another one cannot occur.
    cmplwi r12, 0x78            # / This fixes extremely rapid invocation of Finish Zoom from fake multihits, which can make the engine unstable.
    blt epilogue                # Branch if under the threshold.
    lis r12, 0x9018             # \ Otherwise store time for future comparison.
    stw r11, -0xCCC(r12)        # /

    /* Set Finish Zoom global flag and request slow motion start. */

    li r3, 0x1                  # \
    lis r12, 0x9018             #  > Set flag for if Finish Zoom is occurring.
    stw r3, -0xCD0(r12)         # /
    li r3, 0x9                  # Finish Zoom slowdown factor (slows game to 1/9 speed).
    bla 0x033360                # Slow down game.

    /* Add hitstop frames. */

    li r30, 0x6                 # Loop 7 times for up to 7 fighters in a match.
    lis r25, 0x8062             # \ Base pointer for player match attributes.
    ori r25, r25, 0x3324        # /
    li r9, 0x1                  # Loop accumulator counting how many valid fighters checked.
loopAddHitstop:
    mr r12, r25                 # Copy base pointer.
    lwz r11, 0x0(r12)           # \
    lis r10, 0x8000             #  \
    cmplw r11, r10              #   \
    blt noHitstop               #    > Sanity check on pointers. If these are invalid then the currently checked player doesn't exist.
    lis r10, 0x9400             #   /
    cmplw r11, r10              #  /
    bgt noHitstop               # /

    ## NOTE:
    ## Characters that transform into another character (Zelda -> Sheik, Wario -> Warioman, Bowser -> Giga Bowser, Samus -> Zero Suit Samus)
    ## have their attributes placed at a different offset within the fighter data structure. Adjust as needed.

    lbz r11, -0x2A(r12)         # \
    cmplwi r11, 0x1             #  \ If the character is transformed, use transformed character offset.
    bne noTransform             #  /
    addi r12, r12, 0x8          # /

noTransform:
    subi r11, r25, 0xC          # \
    lwz r11, 0x0(r11)           #  \
    lwz r11, 0x44(r11)          #   > If player is out of the match, skip.
    cmplwi r11, 0x0             #  /
    beq noHitstop               # /
    
    lwz r11, 0x0(r12)           # \
    lwz r11, 0x60(r11)          #  \
    lwz r11, 0xD8(r11)          #   \ Set hitlag of current move to 6 for 6 x 9 = 54 frames of slow-mo goodness for Finish Zoom.
    lwz r11, 0x44(r11)          #   /
    li r8, 0x6                  #  /
    stw r8, 0x10(r11)           # /
    li r8, 0xC0                 # \ Enable hitlag.
    stb r8, 0x1C(r11)           # /

    mr r11, r12                 # \
    lwz r11, 0x0(r11)           #  \
    lwz r11, 0x60(r11)          #   > Pointer chain to get to ECB data.
    lwz r11, 0xD8(r11)          #  /
    lwz r11, 0xC(r11)           # /
    lfs f13, 0x10(r11)          # Y coordinate of base of ECB.
    lfs f12, 0xC(r11)           # X coordinate of middle of ECB.

    li r10, -0x10               # \
    mullw r10, r10, r9          #  \
    stfsx f12, r1, r10          #   > Store X,Y coordinates on the stack.
    addi r10, r10, 0x4          #  /
    stfsx f13, r1, r10          # /
    addi r10, r10, 0x4          # \
    li r8, 0x0                  #  > Store Z coordinate as 0.0 since we're on a 2D plane.
    stwx r8, r1, r10            # /
    addi r10, r10, 0x4          # \
    subi r8, r9, 0x1            #  > Store ID of player iterated on.
    stwx r8, r1, r10            # /

    addi r9, r9, 0x1            # Increment fighter accumulator.
    cmplwi r9, 0x2              # \ If 2 valid fighters have already been encountered then break the loop early.
    bgt cameraZoom              # /

noHitstop:
    cmplwi r30, 0x0             # Check if loop is done.
    addi r25, r25, 0x244        # Increase base pointer by this offset.
    subi r30, r30, 0x1          # Decrement loop iterator.
    bgt+ loopAddHitstop         # If loop is not done, repeat loop.

    /* Zoom in camera. */

cameraZoom:
    lfs f10, -0x20(r1)          # \
    lfs f11, -0x1C(r1)          #  \ Get coordinates of both fighters.
    lfs f12, -0x10(r1)          #  /
    lfs f13, -0xC(r1)           # /
    
    fsubs f8, f10, f12          # \
    fsubs f9, f11, f13          #  \
    fmuls f8, f8, f8            #   \
    fmuls f9, f9, f9            #    \ # Find the distance apart the fighters are from each other.
    fadds f8, f8, f9            #    /
    frsqrte f8, f8              #   /
    frsp f8, f8                 #  /
    fres f8, f8                 # /
    lis r9, 0x4220              # \
    stw r9, -0x30(r1)           #  \
    lfs f9, -0x30(r1)           #   \ If the fighters are greater than 40 units apart, zoom only on the victim.
    fcmpo cr0, f8, f9           #   / Otherwise zoom in between them.
    bgt initZoom                #  /
    b zoomBetween               # /

zoomBetween:
    lwz r3, 0xD8(r18)           # \ Load address of soCameraModuleImpl.
    lwz r3, 0x60(r3)            # /

    lwz r9, 0xD8(r18)           # \ Pointer chain to get to ECB data.
    lwz r9, 0xC(r9)             # /
    lfs f9, 0x10(r9)            # Y coordinate of base of ECB.
    lfs f8, 0xC(r9)             # X coordinate of middle of ECB.

    fcmpo cr0, f8, f10          # \
    bnel flipCoords             #  \ If first pair of coordinates is not the hit opponent's coordinates, swap the pairs.
    fcmpo cr0, f9, f11          #  /
    bnel flipCoords             # /
    fsubs f8, f12, f10          # \ Get X and Y distances away from attacker.
    fsubs f9, f13, f11          # /
    lis r9, 0x3F00              # \
    stw r9, -0x40(r1)           #  \
    lfs f11, -0x40(r1)          #   > Halve the distances.
    fmuls f8, f8, f11           #  /
    fmuls f9, f9, f11           # /
    stfs f8, -0x30(r1)          # \ Store median coordinates.
    stfs f9, -0x2C(r1)          # /
    li r9, 0x0                  # \
    stw r9, -0x28(r1)           #  > Store Z and W coordinates as zeroes.
    stw r9, -0x24(r1)           # /
    subi r4, r1, 0x30           # Address of coordinates to adjust the camera by.
    li r5, 0x0                  # Time to move the range in frames.
    bla 0x7BD46C                # addCameraRangeOffset/[soCameraModuleImpl]/so_camera_module_impl.o
    b initZoom

flipCoords:
    mflr r25
    ps_merge00 f12, f10, f12    # \ Swap f10 and f12.
    ps_merge11 f10, f12, f12    # /
    ps_merge00 f13, f11, f13    # \ Swap f11 and f13.
    ps_merge11 f11, f13, f13    # /
    mtlr r25
    blr

initZoom:
    bla 0x7BD5E4                # Undo any camera zoom already in effect.
    li r9, 0x0                  # \
    stw r9, -0x30(r1)           #  > Coordinates in screen space to zoom to.
    stw r9, -0x2C(r1)           # /
    lwz r3, 0xD8(r18)           # \ Load address of soCameraModuleImpl.
    lwz r3, 0x60(r3)            # /
    li r4, 0x2                  # Length of time for the camera to zoom, in frames.
    li r5, 0x0                  # Camera ID. Set to zero.
    mr r6, r1                   # \ Address of coordinates.
    subi r6, r6, 0x30           # /
    lis r8, 0x3F80              # \
    stw r8, -0x40(r1)           #  > Zoom intensity.
    lfs f1, -0x40(r1)           # /
    bla 0x7BD578                # zoomIn/[soCameraModuleImpl]/(so_camera_module_impl.o)
    bla 0x09BE74                # \ Prevent anything else from messing with the Finish Zoom while it occurs.
    bla 0x09D250                # /

    /* Get attacker.*/

GFX_AttackerCol:
    lwz r3, 0xD8(r18)           # \ victim moduleAccesser
    lwz r3, 0x38(r3)            # / soDamageModuleImpl
    lwz r12, 0x8(r3)            # \ 
    lwz r12, 0x88(r12)          #  \ getDamageLog
    mtctr r12                   #  /
    bctrl                       # /
    mr r6, r3
    lwz r3, 0x3C(r6)            # soDamageLog->attackerTaskId (always player even if indirect)
    cmpwi r3, 0x0
    beq- GFXFailsafe            # not a player, so it uses the victim's port color!
    lwz r5, 0x80(r6)            # > soDamageAttackerInfo->indirectTaskId
    bla 0x02DC40                # gfTask::getTask()
    cmpwi r3, 0x0
    beq- GFXFailsafe
    mr r4, r3
    lwz r12,0x3C(r4)            # \
    lwz r12,0xA4(r12)           #  \ soGetKind
    mtctr r12                   #  /
    bctrl                       # /
    cmpwi r3, 0x0               # is a fighter?
    beq- GFX_AttackerSet
    cmpwi r3, 0x2               # is an article?
    beq- GFX_AttackerGetOwner
    cmpwi r3, 0x4               # is an item?
    bne- GFXFailsafe            # if not, just use the victim's color!
GFX_AttackerGetOwner:
    lwz r3, 0x60(r4)            # \
    lwz r3, 0xD8(r3)            #  \
    lwz r3, 0x18(r3)            #   \  soTeamModuleImpl
    lwz r12, 0x0(r3)            #    >
    lwz r12, 0x28(r12)          #   / getTeamOwnerId
    mtctr r12                   #  /
    bctrl                       # /
    bla 0x02DC40                # gfTask::getTask()
    mr r4, r3
    cmpwi r3, 0x0
    beq- GFXFailsafe
GFX_AttackerSet:
    lwz r3, 0x60(r4)            # moduleAccesser
    cmplwi r3, 0x0              # [2026-11-01] crash fix: some attacker tasks have no moduleAccesser
    bne+ GFXAnmIdx
GFXFailsafe:
    mr r3, r18                  # no attacker found, we use the victim's moduleAccesser

    /* Get port color of chosen player */

GFXAnmIdx:
    li r4,0x5225                # value 21029 = Player Color Kind
    li r5,0x0                   # unknown, set to 0x0
    lis r12, 0x8079             # \ [2026-11-01] getValueInt/[soValueAccesser] via its real 0x8 address. "bla 0x797104"
    ori r12, r12, 0x7104        # |  runs it from the 0x00 mirror, where a plugin hook inside it (relative branch)
    mtctr r12                   # |  ends up in mirror code and crashes on the last hit.
    bctrl                       # /
    mr r5,r3
    mr r6,r3
    mr r7,r3
    mr r8,r3
    mr r9,r3
    bla 0x0606A8                # preSetAnmIdx/[ecMgr]

GFX:
    /* Spawn in Finish Zoom GFX. */

    li r5, 0x0                  # \
    stw r5, 0x80(r1)            #  \
    stw r5, 0x84(r1)            #   \ GFX location, set to all zeroes.
    stw r5, 0x88(r1)            #   /
    stw r5, 0x8C(r1)            #  /
    addi r5, r1, 0x80           # /
    li r6, 0x0                  # \
    stw r6, 0x90(r1)            #  \
    stw r6, 0x94(r1)            #   \ GFX rotation, set to all zeroes.
    stw r6, 0x98(r1)            #   /
    stw r6, 0x9C(r1)            #  /
    addi r6, r1, 0x90           # /
    lis r8, 0x3F00              # \
    stw r8, -0x40(r1)           #  > GFX scale set to half.
    lfs f1, -0x40(r1)           # /

    lis r4, 0x009F              # \ ID for Finish Zoom GFX.
    ori r4,r4, 0x0001           # /
    li r7, 0x0                  # \ Unknown, set to 0x0.
    li r8, 0x0                  # /
    lwz r3, 0xD8(r18)           # \ soEffectModuleImpl
    lwz r3, 0x88(r3)            # /
    bla 0x7A3230                # req2D/[soEffectModuleImpl]/so_effect_module_impl.o

    /* Fade background to black void behind GFX to make it pop! */

    lis r3, 0x805A              # \ Get efScreen struct.
    lwz r3, 0x140(r3)           # /
    li r4, 0x0                  # Set layers to fade only the stage, but not characters or GFX.
    li r5, 0x0                  # Unsure what this does, keeping it at 0.
    lis r6, 0x4000              # \
    stw r6, -0x20(r1)           #  > Set fade in timer to 2 frames.
    lfs f1, -0x20(r1)           # /
    li r6, 0xFF                 # \
    stw r6, -0x100(r1)          #  > Set fade color to black.
    subi r6, r1, 0x100          # /
    bla 0x05E0FC                # requestFill/[efScreen]/ef_screen.o

    lis r3, 0x8067				# \ Address of layer visibility settings, as per Code Menu.
    ori r3, r3, 0x2F40			# /
    li r4, 0x0					# Set to stage layer.
    li r5, 0x0					# Make disappear.
    bla 0x00D234                # Call setLayerDispStatus/[gfSceneRoot]/gf_3d_scene.o to hide stage.

    /* Make HUD disappear. */

    lis r3, 0x8067              # \ Address of layer visibility settings, as per Code Menu.
    ori r3, r3, 0x2F40          # /
    li r4, 0x8                  # Set to HUD layer.
    li r5, 0x0                  # Make disappear.
    bla 0x00D234                # Call setLayerDispStatus/[gfSceneRoot]/gf_3d_scene.o to hide HUD.

    /* Play Finish Zoom SFX. */

SFX:
    li r4, 0x2C                 # SFX ID
    li r5, 0x0                  # \
    li r6, 0x0                  #  > Other arguments set to zero.
    li r7, 0x0                  # /
    lwz r3, 0x44(r18)           # \ soDamageModule -> moduleAccesser
    lwz r3, 0x3C(r3)            # /
    lwz r3, 0xD8(r3)            # \ soSoundModuleImpl
    lwz r3, 0x50(r3)            # /
    lwz r12, 0x0(r3)            # \
    lwz r12, 0x1C(r12)          #  \ playSE
    mtctr r12                   #  /
    bctrl                       # /

    /* Restore register contents. */

epilogue:
    lmw r3, 0x8(r1)
    addi r1, r1, 0x200
    mr r11, r1                  # \ Restore FPRs.
    bla 0x3F12A0                # /
    lwz r0, -0x8(r1)
    mtctr r0
    lwz r0, 0x4(r1)
    mtlr r0
    lwz r0, -0x4(r1)

    lis r12, 0x8088             # \ Address of hook in initStatus/[ftStatusUniqProcessIce]/ft_status_uniq_process_ice.o
    ori r12, r12, 0xB470        # /
    mflr r11                    # \
    cmplw r12, r11              #  > If originally accessed from that hook, branch back there. Otherwise continue.
    bne notIceDamage            # /
    lfd f29, 0xA0(r1)           # Original instruction.
    blr
notIceDamage:
    psq_l f31, 0x58(r1), 0, 0   # Original instruction.
}

op bla 0x87633C @ $8088B46C     # Redirect this hook to the main injection.

HOOK @ $8088AE88
{
    mr r30, r4                  # Original instruction.
    lis r12, 0x804E             # \
    lwz r12, 0x644(r12)         #  \
    lwz r12, 0xC(r12)           #   \
    cmplwi r12, 0x0             #    > Give ice attacks from players and player-adjacent entities a knockback testing iterator.
    beq %END%                   #   /
    li r11, 0x200               #  /
    stw r11, 0x4(r12)           # /
}

HOOK @ $80771F24
{
    lis r5, 0x9018              # \ Load flag for if Finish Zoom is occurring.
    lwz r5, -0xCD0(r5)          # /
    cmplwi r5, 0x1              # \ If Finish Zoom isn't occurring, resume normal execution.
    beq unFinishedZoom          # /
    li r6, 0x0                  # Original instruction.
    b %END%
unfinishedZoom:
    ba 0x772044                 # If Finish Zoom is occurring, skip hitlag cancellation.
}

HOOK @ $8070F7BC
{
    li r4, 0x6                  # Loop 7 times for up to 7 fighters in a match.
    lis r6, 0x8062              # \ Base pointer for player match attributes.
    ori r6, r6, 0x3324          # /
    li r5, 0x1                  # Loop accumulator counting how many valid fighters checked.
loopCheckHitstop:
    mr r12, r6                  # Copy base pointer.
    lwz r11, 0x0(r12)           # \
    lis r10, 0x8000             #  \
    cmplw r11, r10              #   \
    blt skipFighter             #    > Sanity check on pointers. If these are invalid then the currently checked player doesn't exist.
    lis r10, 0x9400             #   /
    cmplw r11, r10              #  /
    bgt skipFighter             # /

    lbz r11, -0x2A(r12)         # \
    cmplwi r11, 0x1             #  \ If the character is transformed, use transformed character offset.
    bne noTransform             #  /
    addi r12, r12, 0x8          # /

noTransform:
    subi r11, r6, 0xC           # \
    lwz r11, 0x0(r11)           #  \
    lwz r11, 0x44(r11)          #   > If player is out of the match, skip.
    cmplwi r11, 0x0             #  /
    beq skipFighter             # /
    
    lwz r11, 0x0(r12)           # \
    lwz r11, 0x60(r11)          #  \
    lwz r11, 0xD8(r11)          #   > Get hitlag value.
    lwz r11, 0x44(r11)          #  /
    lwz r11, 0x10(r11)          # /
    cmplwi r11, 0x0             # \ If hitlag is still occurring, skip.
    bgt skipFighter             # /

    addi r5, r5, 0x1            # Increment fighter accumulator.
    cmplwi r5, 0x1              # \ If 2 valid fighters have already been encountered then break the loop early.
    bgt noHitstopRemaining      # /

skipFighter:
    cmplwi r4, 0x0              # Check if loop is done.
    addi r6, r6, 0x244          # Increase base pointer by this offset.
    subi r4, r4, 0x1            # Decrement loop iterator.
    bgt+ loopCheckHitstop       # If loop is not done, repeat loop.
    b unFinishedZoom            # If loop completes and hitlag is still occurring on any of the fighters remaining, do not end Finish Zoom.

noHitstopRemaining:
    lis r12, 0x9018             # \ Load flag for if Finish Zoom is occurring.
    lwz r11, -0xCD0(r12)        # /
    cmplwi r11, 0x1             # \ If Finish Zoom is finished, undo its slow motion effects.
    bne unFinishedZoom          # /

    li r11, 0x0                 # \ Reset Finish Zoom flag.
    stw r11, -0xCD0(r12)        # /

    bla 0x09BE74                # \ Allow editing the camera zoom.
    bla 0x09D2B0                # /
    bla 0x7BD5E4                # Undo camera zoom.

    li r7, 0x6                  # Times to loop fade request removal.
removeFadeLoop:
    lis r3, 0x805A              # \ Get efScreen struct.
    lwz r3, 0x140(r3)           # /
    lis r4, 0x3F80              # \
    stw r4, -0x20(r1)           #  > Set fade in timer to 1 frame.
    lfs f1, -0x20(r1)           # /
    mr r4, r7                   # \
    stb r4, -0x20(r1)           #  > Set flag to end fade.
    subi r4, r1, 0x20           # /
    bla 0x05E3C8                # Undo any background fade already occurring.
    subi r7, r7, 0x1            # \
    cmpwi r7, 0x0               #  > Loop several times to ensure all fade requests get removed.
    bge removeFadeLoop          # /

    lis r3, 0x8067				# \ Address of layer visibility settings, as per Code Menu.
    ori r3, r3, 0x2F40			# /
    li r4, 0x0					# Set to stage layer.
    li r5, 0x1					# Make reappear.
    bla 0x00D234                # Call setLayerDispStatus/[gfSceneRoot]/gf_3d_scene.o to restore stage.

    lis r3, 0x8067              # \ Address of layer visibility settings, as per Code Menu.
    ori r3, r3, 0x2F40          # /
    li r4, 0x8                  # Set to HUD layer.
    li r5, 0x1                  # Make reappear.
    bla 0x00D234                # Call setLayerDispStatus/[gfSceneRoot]/gf_3d_scene.o to restore HUD.

    li r12, 0x0                 # \
    stw r12, -0x10(r1)          #  > Provide a pointer to word value zero.
    subi r3, r1, 0x10           # /
    bla 0x0333B8                # Restore game speed multiplier to normal.

unFinishedZoom:
    lwz r3, 0xD8(r29)           # Original instruction.
}

    /* Govern pause menu visibility during Finish Zoom. */

HOOK @ $800DC9F0
{
    lis r12, 0x9018             # \
    lwz r12, -0xCD0(r12)        #  \ If not in Finish Zoom, ignore.
    cmplwi r12, 0x1             #  /
    bne end                     # /
    lis r3, 0x8067              # \ Address of layer visibility settings, as per Code Menu.
    ori r3, r3, 0x2F40          # /
    li r4, 0x8                  # Set to HUD layer.
    li r5, 0x1                  # Make reappear.
    bla 0x00D234                # Call setLayerDispStatus/[gfSceneRoot]/gf_3d_scene.o to restore HUD.
end:
    li r0, 0x1                  # Original instruction.
}

HOOK @ $80107DF0
{
    lis r12, 0x9018             # \
    lwz r12, -0xCD0(r12)        #  \ If not in Finish Zoom, ignore.
    cmplwi r12, 0x1             #  /
    bne end                     # /
    lis r3, 0x8067              # \ Address of layer visibility settings, as per Code Menu.
    ori r3, r3, 0x2F40          # /
    li r4, 0x8                  # Set to HUD layer.
    li r5, 0x1                  # Make reappear.
    bla 0x00D234                # Call setLayerDispStatus/[gfSceneRoot]/gf_3d_scene.o to restore HUD.
end:
    li r0, 0x1                  # Original instruction.
}

HOOK @ $800DCA34
{
    lis r12, 0x9018             # \
    lwz r12, -0xCD0(r12)        #  \ If not in Finish Zoom, ignore.
    cmplwi r12, 0x1             #  /
    bne end                     # /
    lis r3, 0x8067              # \ Address of layer visibility settings, as per Code Menu.
    ori r3, r3, 0x2F40          # /
    li r4, 0x8                  # Set to HUD layer.
    li r5, 0x0                  # Make disappear.
    bla 0x00D234                # Call setLayerDispStatus/[gfSceneRoot]/gf_3d_scene.o to hide HUD.
end:
    li r0, 0x0                  # Original instruction.
}

HOOK @ $80107E34
{
    lis r12, 0x9018             # \
    lwz r12, -0xCD0(r12)        #  \ If not in Finish Zoom, ignore.
    cmplwi r12, 0x1             #  /
    bne end                     # /
    lis r3, 0x8067              # \ Address of layer visibility settings, as per Code Menu.
    ori r3, r3, 0x2F40          # /
    li r4, 0x8                  # Set to HUD layer.
    li r5, 0x0                  # Make disappear.
    bla 0x00D234                # Call setLayerDispStatus/[gfSceneRoot]/gf_3d_scene.o to hide HUD.
end:
    li r0, 0x0                  # Original instruction.
}


##############################################################################################
Work Module Commands For Positioning [Dr.Flux]'s Article-Based Custom HUD Elements v2.0 [Exul Anima]
##############################################################################################

	## WARNING:
	## THIS CODE REQUIRES "New Work Module Command Table [Eon]" FOUND IN Maths.ASM.
	## WITHOUT THIS PREREQUISITE YOUR GAME ***WILL*** CRASH.

.alias maxPlayers = 0x3     # Maximum player character count the game can handle minus 1 (for example, a value of 3 denotes a maximum of 4 players). This value governs much about how this whole code iterates.

	## NOTE:
	## Brawl and Project M/+ currently max out at 4 players, but just in case more players are implemented (following the same conventions as the base game), this code is extensible by simply changing this value.


/* Write work command ID to table. */

	.BA<-Cmd58
* 42100000 00000008         # BA+=8 to abuse Pulse command as an easy way to write a block of code.
	.BA->$80543020          # Work Command ID: 12580300

	.BA<-Cmd59
* 42100000 00000008         # BA+=8 to abuse Pulse command as an easy way to write a block of code.
	.BA->$80543024          # Work Command ID: 12590100

	.RESET
	.GOTO->end


.macro getInt(<arg>, <stackFrameSize>)			# Reads integer value from specified argument to r3.
{
	addi r3, r1, 0xC8
	addi r3, r3, <stackFrameSize>
	li r4, <arg>
	lis r12, 0x8077
	ori r12, r12, 0xDFDC
	mtctr r12
	bctrl
}

.macro getFloat(<arg>, <stackFrameSize>)		# Reads float value from specified argument to f1.
{
	addi r3, r1, 0xC8
	addi r3, r3, <stackFrameSize>
	li r4, <arg>
	lis r12, 0x8077
	ori r12, r12, 0xE0CC
	mtctr r12
	bctrl
}

.macro getBool(<arg>, <stackFrameSize>)			# Reads Boolean value from specified argument to r3.
{
	addi r3, r1, 0xC8
	addi r3, r3, <stackFrameSize>
	li r4, <arg>
	lis r12, 0x8077
	ori r12, r12, 0xE1F0
	mtctr r12
	bctrl
}

.macro setInt(<arg>, <stackFrameSize>)			# Writes integer value to specified argument from r0.
{
	li r4, <arg>
	addi r3, r1, 0xC8
	addi r3, r3, <stackFrameSize>
	lwz r12, 0x0(r3)
	lwz r12, 0x10(r12)
	mtctr r12
	bctrl
	lwz r4, 0x4(r3)
	mr r3, r28
	lwz r12, 0x0(r28)
	lwz r12, 0x1C(r12)
	mtctr r12
	bctrl
}

.macro setFloat(<arg>, <stackFrameSize>)		# Writes float value to specified argument from f1.
{
	li r4, <arg>
	addi r3, r1, 0xC8
	addi r3, r3, <stackFrameSize>
	lwz r12, 0x0(r3)
	lwz r12, 0x10(r12)
	mtctr r12
	bctrl
	lwz r4, 0x4(r3)
	mr r3, r28
	lwz r12, 0x0(r28)
	lwz r12, 0x3C(r12)
	mtctr r12
	bctrl
}

.macro setBoolTrue(<arg>, <stackFrameSize>)		# Sets Boolean value to true.
{
	li r4, <arg>
	addi r3, r1, 0xC8
	addi r3, r3, <stackFrameSize>
	lwz r12, 0x0(r3)
	lwz r12, 0x10(r12)
	mtctr r12
	bctrl
	lwz r4, 0x4(r3)
	mr r3, r28
	lwz r12, 0x0(r28)
	lwz r12, 0x50(r12)
	mtctr r12
	bctrl
}

.macro setBoolFalse(<arg>, <stackFrameSize>)	# Sets Boolean value to false.
{
	li r4, <arg>
	addi r3, r1, 0xC8
	addi r3, r3, <stackFrameSize>
	lwz r12, 0x0(r3)
	lwz r12, 0x10(r12)
	mtctr r12
	bctrl
	lwz r4, 0x4(r3)
	mr r3, r28
	lwz r12, 0x0(r28)
	lwz r12, 0x54(r12)
	mtctr r12
	bctrl
}

##################################
## == HUD Position & Opacity == ##
##################################

Cmd58:
PULSE
{
/* Setup duty. */

#stackFrameSize = 0x30

	mflr r0					# \ Backup (push) contents of link register to the stack.
	stw r0, 0x204(r1)		# /
	
	stwu r1, -0x30(r1)      # Make new stack frame with a size of 0x30 (for 8 registers r24 - r31).
	stmw r24, 0x8(r1)		# Backup (push) registers to the stack.


/* Get resynced player slot number. */

	%getInt(0, 0x30)        # Get slot number.
	mr r11, r3				# Save slot number to excess register.
	andis. r4, r3, 0xFFFF	# Mask out lower halfword of 2nd argument.
	beq skip_resync			# \ If upper halfword is not zero then 2nd argument is the currently checked player's LA-Basic[0]: move LA-Basic[0] value to r4 as 2nd argument. Otherwise skip slot resync.
	mr r4, r3				# /
	lis r3, 0x80B8			# \ Load ftManager base pointer (currently unsure of this but the decomp seems to imply it) into r3 as 1st argument.
	lwz r3, 0x7C28(r3)		# /
	lis r12, 0x8081			# \
	ori r12, r12, 0x5A90	#  \ Call function getHeapSlotNo/[ftFighterBuildData]/(ft_fighter_build_data.o).
	mtctr r12				#  /
	bctrl					# /
skip_resync:				# If the 1st argument isn't LA-Basic[0], then the HUD slot 
	cmpwi r3, maxPlayers	# \ Failsafe for if the slot number is manually input.
	bgt command58_end		# /
	andi. r31, r3, 0xFFFF	# Mask out upper halfword and store result to r31.
	
	mr r10, r28				# Specifically back up a pointer required for returning work command arguments.

	## NOTE:
	## Massively simplified player slot resyncing code from version 1.2 and prior.
	/*** Implemented as of version 2.0 ***/


/* Test if player exists. */

	lis r27, 0x8062         # \ Load address for start of pointer chains for all player variables.
	ori r27, r27, 0x3324    # /
	mulli r29, r31, 0x244   # Calculate offset to start of correct player variable pointer chain.
	add r27, r27, r29       # Add offset in r29 to base offset to the variable pointer chain in r27.
	lwz r29, 0x0(r27)       # Loads first pointer in chain.
	lis r30, 0x8100         # \
	and r29, r29, r30, 0    #  > Compares upper byte of r27 to 0x81, and if they're equal then a valid pointer exists, thus the character being checked for must exist.
	cmplw r30, r29          # /
	bne command58_end		# If player existence check fails skip to end.


/* Calculate address of start of player's LA-Basic variables. */

	lwz r28, 0x0(r27)       # Load first pointer in chain.
	lis r30, 0x8100         # \
	and r28, r28, r30, 0    #  > Compares upper byte of r29 to 0x81, and if they're equal then a valid pointer exists, thus the character must exist.
	cmplw r30, r28          # /
	bne command58_end		# If the character does not exist then skip to the end. Otherwise continue.

	## NOTE: 
	## A pointer check is done here again because all checks thus far have been on the initial and maximum slots.
	## Not doing this leaves the transposed slot sometimes unchecked and risks a null pointer crash from attempting to access a nonexistent character.
	## This likely has been made redundant with the massive streamlining of the player slot resyncing code, but until thuroughly tested this will stay.
	/*** Implemented as of version 1.2 ***/


/* Assigns HUD X position based on slot value. */

	lwz r27, 0x0(r27)       # \
	lwz r27, 0x60(r27)      #  \
	lwz r27, 0xD8(r27)      #   > Follow pointer chain to LA variables.
	lwz r27, 0x64(r27)      #  /  
	lwz r27, 0x20(r27)      # / < Switches to using r28 from here because this intermediate value in r27 will be used again to get other LA variables with fewer instructions.

	lwz r28, 0xC(r27)       # Argument `d` specifies which LA variables to access (0xC for Basic, 0x14 for Float, 0x1C for Bit). In this case, we choose LA-Basic.
	lwz r28, 0xBC(r28)      # `d` argument depends on which number variable is being accessed: d = [desired LA-Basic] * 0x4. In this case LA-Basic[47] (which stores swapped slot IDs during Manaphy summon).

	lis r30, 0xFFFF         # \ Load a register with 0xFFFFFFFF.
	ori r30, r30, 0xFFFF    # /
	cmplw r28, r30          # \ Compare LA-Basic[47] to 0xFFFFFFFF. If equal branch to default case handler.
	beq default_handler     # /
	cmpwi r28, 0x0          # \ Compare LA-Basic[47] to 0x00000000. If equal branch to default case handler.
	beq default_handler     # /
	mr r3, r11				# Restore value in r11 to r3. 
	andis. r4, r3, 0xFFFF	# Mask out lower halfword of 2nd argument.
	beq default_handler		# \ If upper halfword is not zero then 2nd argument is currently checked player's LA-Basic[0]: move LA-Basic[0] value to r4 as 2nd argument. Otherwise skip slot resync.
	mr r4, r28				# /
	lis r3, 0x80B8			# \ Load ftManager base pointer (currently unsure of this but the decomp seems to imply it) into r3 as 1st argument.
	lwz r3, 0x7C28(r3)		# /
	lis r12, 0x8081			# \
	ori r12, r12, 0x5A90	#  \ Call function getHeapSlotNo/[ftFighterBuildData]/(ft_fighter_build_data.o).
	mtctr r12				#  /
	bctrl					# / 
	andi. r28, r3, 0xFFFF	# \ Otherwise clear upper 2 bytes in LA-Basic[47] value to acquire correct HUD slot number and branch to fetching the X value.
	b fetch_x_pos           # /

default_handler:
	mr r28, r31             # Use default slot ID, which happens to be the lower halfword of the input LA-Basic[0]. Then continue to fetching X position as normal.

fetch_x_pos:
	mulli r30, r28, 0x30    # \
	lis r26, 0x805A         #  \
	ori r26, r26, 0x02DC    #   \
	lwz r26, 0x0(r26)       #    > Load HUD X position float into f1.
	lwz r26, 0xE8(r26)      #   /
	addi r30, r30, 0x20C    #  /
	lfsx f1, r26, r30       # /


/* Retrieve HUD opacity. */

HUD_opacity:
	lis r27, 0x805A			# \
	ori r27, r27, 0x02D0	#  > Load base pointer for normal variant chain to HUD opacities.
	lwz r27, 0x0(r27)		# /
	srwi r29, r27, 28		# \ Check if valid address in MEM1.
	cmpwi r29, 0x8			# /
	li r29, 0x4				# \ Calculate initial offset in words. 
	mullw r29, r29, r28		# /
	bne SSE_HUD_opacity		# If this is invalid then use the SSE variant.
	addi r29, r29, 0x4C		# \
	lwzx r27, r29, r27		#  > Fetch HUD opacity.
	lfs f2, 0x558(r27)		# /
	b command58_end			# Branch to end of command.
SSE_HUD_opacity:
	lis r27, 0x805A			# \
	ori r27, r27, 0x0320	#  > Load base pointer for SSE variant chain to HUD opacities.
	lwz r27, 0x0(r27)		# /
	srwi r30, r27, 28		# \ Check if valid address in MEM1
	cmpwi r30, 0x8			# /
	fmr f2, f0				# \ If neither are valid go to command end (this should only happen on loading characters, if at all).
	bne command58_end		# /
	addi r29, r29, 0xE8		# \
	lwzx r27, r29, r27		#  > Fetch HUD opacity.
	lfs f2, 0x558(r27)		# /

	## NOTE:
	## Opacity is normalized from 0 (not faded) to 1 (maximum fade).  
	## To get the non-normalized value (the raw alpha component going from 0 to 255 decimal) use this formula:
	## nonNormalized_opacity = ((Normalized_opacity - 1) * -192) + 64
	/*** Implemented as of version 2.0 ***/


/* Cleanup duty. */

command58_end:
	mr r28, r10             # Restore a pointer required for returning work command arguments.
	%setFloat(1, 0x30)    	# Store HUD X position into chosen LA-Float.
	fmr f1, f2				# \ Store HUD opacity range into chosen LA-Float.
	%setFloat(2, 0x30)    	# /

	## NOTE:
	## Both the HUD X position and LA-Float variables are stored in single-precision floating point format.


	lmw r24, 0x8(r1)        # Restore r24 - r31 from the stack frame.
	addi r1, r1, 0x30       # Destroy (pop) the stack frame.
	
	lwz r0, 0x204(r1)       # \ Restore (pop) contents of link register from the stack.
	mtlr r0                 # /
	li r3, 1				# Return value indicating success!
	blr                     # Return to main code.
}

###########################
## == Pause Detection == ##
###########################

Cmd59:
PULSE
{
/* Setup duty. */

#stackFrameSize = 0x0

	mflr r0					# \ Backup (push) contents of link register to the stack.
	stw r0, 0x204(r1)		# /


	/* Get flag to check if game is about to pause. */
	lis r12, 0x805B			# \
	ori r12, r12, 0x50C4	#  \ Get and mask out pause bits.
	lwz r12, 0x0(r12)		#  /
	andis. r12, r12, 0x180	# /
	bne pause_flag_true		# \
	%setBoolFalse(0, 0x0)	#  \
	b command59_end			#   > If pause bits are set to 0 (game is not paused), set pause flag Boolean to false, otherwise set to true (is about to pause).
pause_flag_true:			#  /
	%setBoolTrue(0, 0x0)	# /


/* Cleanup duty. */

command59_end:
	lwz r0, 0x204(r1)       # \ Restore (pop) contents of link register from the stack.
	mtlr r0                 # /
	li r3, 1				# Return value indicating success!
	blr                     # Return to main code.
}

end:

CODE @ $80823BBC
{
	li r0, 0x1              # Done for Manaphy compatability. See NOTE for details.

	## NOTE:
	## The way this code detects if the Manaphy Pokemon's Heart Swap move that swaps players' characters is in effect is by checking if LA-Basic[47] is not equal to 0x00000000 or 0xFFFFFFFF (unused/invalid).
	## When Heart Swap is in effect the swapped HUD ID is stored in this variable, so the code checks here to see if it has a valid ID, and if so uses that instead of its own.
	## However, LA-Basic[0] (where the HUD ID is normally located) has an extremely slim chance of also becoming equal to 0x00000000.
	## This is due to the upper half-word (an accumulator counting how many player entities have spawned since boot, including during victory screens for some reason) rolling back to 0x0000 from 0xFFFF.
	## This allows for the very rare chance that, should the game spawn enough player entities and be on the first loaded player slot, LA-Basic[0] will also equal 0x00000000.
	## Since LA-Basic[47] when invalid can also be 0x00000000, this would make it impossible for the code to tell if Heart Swap has occurred in this edge case.
	## This injection changes the accumulator to roll back to 0x0001 instead of 0x0000 from 0xFFFF, so that the upper half-word of LA-Basic[0] never equals 0x0000 and prevents this problem from occurring.
	/*** Implemented as of version 1.1 ***/

}

	## HOW COMMAND 12580300 "HUD Position & Opacity" WORKS:
	## 
	## Due to how the game loads in character entities, the internal order each player is loaded (internally referred to as heap slots) does not always correspond to the player number they are assigned (i.e. Player 1 loads in the second heap).
	## This quirk is present almost every mode aside from VS-based modes. As a result, for the custom HUD to be positioned properly, it must be able to discern when the player order and heap order are out of sync.
	## 
	## Prior to version 2.0, this was done by comparing the first address of each player slot's pointer chain used to get values, as they will always be in load order in memory.
	## Thus they can be compared against the order of the base address in each player's pointer chain (which is always in player order) to resync the internal heap slots with the visual player order.
	##
	## In versions 2.0 and higher, this process is automatically handled by an already-existing function utilizing a different, more reliable method.
	## Nevertheless this documentation could prove beneficial for those wanting to do other things relating to load order desyncs.
	## 
	## Below are graphical represenations to visualize all currently known states of desync. Horizontal axis represents visual player order, while vertical represents interally loaded heap slot order.
	## Positions further up and to the right represent larger address values. 
	## Player order is numbered P1 - P4, and heap order is numbered HEAP 0 to HEAP 3, with possible future player expansion denoted by (...) ellipses.
	## 
	## == Perfect sync that occurs in VS Mode, Custom Brawl, Multi-Man Brawl, and in rest areas of Classic Mode, All-Star Mode, and Subspace Emissary's Great Maze. ==
	## 
	##          +                        .
	##          ^                      .
	##      ... |                    .
	##          |                  .
	##   HEAP 3 |               []
	##          | 
	##   HEAP 2 |           []
	##          | 
	##   HEAP 1 |       []
	##          | 
	##   HEAP 0 |   []
	##          | 
	##         [-]------------------------> +
	##              P1  P2  P3  P4  ...
	## 
	## == Desync that occurs during Training Mode, 1-player Stadium Modes (such as Home-Run Contest and Break the Targets), and in Subspace Emissary platforming levels. ==
	## 
	##          +                        .
	##          ^                      .
	##      ... |                    .
	##          |                  .
	##   HEAP 3 |               []
	##          | 
	##   HEAP 2 |           []
	##          | 
	##   HEAP 1 |   []
	##          | 
	##   HEAP 0 |       []
	##          | 
	##         [-]------------------------> +
	##              P1  P2  P3  P4  ...
	## 
	## == Desync that occurs during 4-player battles in Event Matches, Classic Mode, All-Star Mode, and Subspace Emissary VS stages. ==
	## 
	##          +                        .
	##          ^                      .
	##      ... |                    .
	##          |                  .
	##   HEAP 3 |   []
	##          | 
	##   HEAP 2 |       []
	##          | 
	##   HEAP 1 |           []
	##          | 
	##   HEAP 0 |               []
	##          | 
	##         [-]------------------------> +
	##              P1  P2  P3  P4  ...
	##
	## 	## == Desync that occurs during 3-player battles in Event Matches, Classic Mode, All-Star Mode, and Subspace Emissary VS stages. ==
	## 
	##          +                        .
	##          ^                      .
	##      ... |                    .
	##          |                  .
	##   HEAP 3 |               []
	##          | 
	##   HEAP 2 |   []
	##          | 
	##   HEAP 1 |           []
	##          | 
	##   HEAP 0 |       []
	##          | 
	##         [-]------------------------> +
	##              P1  P2  P3  P4  ...
	## 
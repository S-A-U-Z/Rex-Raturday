#####################################################################
CSS Music Unswap Fix [MarioDox, original by PyotrLuzhin, SammiHusky]
#####################################################################
# comes from "Source/Project+/BootToCSS.asm", CSS wouldn't change music otherwise, weirdly enough
# unneeded if BootToCSS is enabled
op b 0x10 @ $80078E14


#######################################################
EX CSS ROSTER address patch [MarioDox, Exul Anima]
#######################################################
# Moves where CSSRoster.dat/css.bx is loaded and allocated in memory. 
# Patch is done in Gecko format to avoid adding lines modifying function addresses inside sora_menu_sel_character.rel
#######################################################
.alias addr_file = 0x9012C800 #MEM2
.alias addr_fighterAmount = 0x9012C80C #+0xC
.alias addr_randomAmount = 0x9012C80E #+0xE
.alias addr_fighterList = 0x9012C810 #+0x10
.alias addr_randomList = 0x9012C910 #+0x110

.macro lhd(<reg>, <addr>) #uses r12 as register as you can't get stuff from r0
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     r12, temp_Hi
    lhz     <reg>, temp_Lo(r12)
}
.macro lbd(<reg>, <addr>) #uses r12 as register as you can't get stuff from r0
{
    .alias  temp_Lo = <addr> & 0xFFFF
    .alias  temp_Hi_ = <addr> / 0x10000
    .alias  temp_r = temp_Lo / 0x8000
    .alias  temp_Hi = temp_Hi_ + temp_r
    lis     r12, temp_Hi
    lbz     <reg>, temp_Lo(r12)
}
.macro lwi(<reg>, <val>)
{
    .alias  temp_Hi = <val> / 0x10000
    .alias  temp_Lo = <val> & 0xFFFF
    lis     <reg>, temp_Hi
    ori     <reg>, <reg>, temp_Lo
}

HOOK @ $8068311c #initProc/[muSelCharTask]
{
    %lwi(r5, addr_file)
}

HOOK @ $806857ec #initPlayerArea/[muSelCharTask]
{
    %lhd(r4, addr_randomAmount)
}

HOOK @ $8068582c #initPlayerArea/[muSelCharTask]
{
    %lwi(r3, addr_randomList)
    add     r3, r3, r0
    lbz     r3, 0x0(r3)
}

HOOK @ $80685b5c #initPlayerArea/[muSelCharTask]
{
    %lhd(r4, addr_randomAmount)
}

HOOK @ $80685ba0 #initPlayerArea/[muSelCharTask]
{
    %lwi(r3, addr_randomList)
    add     r3, r3, r0
    lbz     r3, 0x0(r3)
}

HOOK @ $8068e6f4 #createCommonModel/[muSelCharTask]
{
    %lhd(r4, addr_fighterAmount)
}

HOOK @ $8068ec48 #getFaceSize/[muSelCharTask]
{
    %lhd(r5, addr_fighterAmount)
}

HOOK @ $8068ff38 #faceIconMain/[muSelCharTask]
{
    %lhd(r0, addr_fighterAmount)
}

HOOK @ $8068ff90 #dispFaceIcon/[muSelCharTask]
{
    %lhd(r29, addr_fighterAmount)
}

HOOK @ $80690014 #dispFaceIcon/[muSelCharTask]
{
    %lhd(r4, addr_fighterAmount)
}

HOOK @ $806900d0 #dispFaceIcon/[muSelCharTask]
{
    %lwi(r21, addr_fighterList)
}

HOOK @ $80690318 #getCharListIdx/[muSelCharTask]
{
    %lhd(r0, addr_fighterAmount)
}

HOOK @ $80690334 #getCharListIdx/[muSelCharTask] #forced to use r12 instead of r0
{
    %lwi(r12, addr_fighterList)
    lbzx    r0, r5, r12
}

HOOK @ $8069144c #getCollCharKind/[muSelCharTask]
{
    %lwi(r3, addr_fighterList)
    add     r3, r3, r0
    lbz     r3, 0x0(r3)
}

HOOK @ $8069145c #getCollCharKind/[muSelCharTask]
{
    %lhd(r0, addr_fighterAmount)
}
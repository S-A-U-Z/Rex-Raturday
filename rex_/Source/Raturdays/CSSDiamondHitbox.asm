#####################################################################
R+ CSS diamond icon hitboxes v3 "chainlink" [Claude, 2026-12-08]
#####################################################################
# getCollCharKind/[muSelCharTask] (sora_menu_sel_char.rel, icon loop at 0x806913E8).
# v1/v2 (2026-12-05) replaced the vanilla colL/colR rectangle test with a diamond test (06 patch at
# 0x806913FC). v3 (CSS coins stage 2: icons float, tilt and roll) is a C2 hook at the same spot: the
# lattice diamond centred on the icon's drawn centre, sized by the rotation-invariant bone distance,
# 3% oversize so neighbouring diamonds always overlap a hair (no gaps, no nearest-icon fallback).
# Raw Gecko built from the GNU assembly below (powerpc-linux-gnu-as -mregnames -many; objcopy -O binary;
# BrawlModding\Rebrand\code\gecko.py). Source: BrawlModding\Rebrand\code\hit3.S

* C26913FC 00000018
* 48000019 3F000000
* 3FC00000 40FD70A4
* 40C33333 409F494B
* 7D8802A6 C0010008
* C021000C C0410010
* C0610014 EC810028
* ECA21828 ECC40132
* ECC5317A FCE03034
* C12C0000 ED0701F2
* ED0801B2 ED080272
* C12C0004 ED094028
* ECE70232 ECC601F2
* C12C0010 ECC60272
* ED00082A C13B0000
* ED29482A ED094028
* FD004210 ED42182A
* C13B0004 ED29482A
* ED495028 FD405210
* C12C0008 ED080272
* C12C000C ED0A427A
* FC083040 3D808069
* 618C1444 40810008
* 618C1454 7D8903A6
* 4E800420 00000000

# # R+ CSS hit test v3 "chainlink"  [Claude, 2026-12-08]
# # C2 hook at 0x806913FC in getCollCharKind's icon loop (replaces CSSDiamondHitbox v2's 06 patch and
# # the v1 gap fallback at 0x80691468). After the vanilla call to 0x800B68F0 the icon's colL/colR
# # rectangle is at 8(r1): {L, R, T, B}; cursor (x, y) at 0(r27).
# # The icons now float and roll, so the two bones turn with the icon. The hit diamond is the CSS
# # lattice diamond (6.1 x 7.92 lattice units) centred on the icon's drawn centre (the bones' midpoint,
# # exact under rotation) and scaled by the bones' distance (rotation invariant: |colR - colL| =
# # 9.99682 units * scale), 3% oversize so neighbours always overlap a hair instead of leaving gaps.
# #   inside  <=>  |2x - (L+R)| * 7.92 + |2y - (T+B)| * 6.1  <=  (6.1 * 7.92 * 1.03 / 9.99682) * len
# # Inside: vanilla match path 0x80691444 (r28 = icon index; CSSFix maps it). Outside: next icon 0x80691454.
#     bl      1f
#     .float  0.5, 1.5, 7.92, 6.1, 4.977697
# 1:  mflr    r12
#     lfs     f0, 8(r1)               # L
#     lfs     f1, 0xC(r1)             # R
#     lfs     f2, 0x10(r1)            # T
#     lfs     f3, 0x14(r1)            # B
#     fsubs   f4, f1, f0
#     fsubs   f5, f2, f3
#     fmuls   f6, f4, f4
#     fmadds  f6, f5, f5, f6          # len^2
#     frsqrte f7, f6
#     lfs     f9, 0(r12)
#     fmuls   f8, f7, f7
#     fmuls   f8, f8, f6
#     fmuls   f8, f8, f9
#     lfs     f9, 4(r12)
#     fsubs   f8, f9, f8
#     fmuls   f7, f7, f8              # 1/len (one Newton step)
#     fmuls   f6, f6, f7              # len
#     lfs     f9, 16(r12)
#     fmuls   f6, f6, f9              # right-hand side
#     fadds   f8, f0, f1
#     lfs     f9, 0(r27)
#     fadds   f9, f9, f9
#     fsubs   f8, f9, f8
#     fabs    f8, f8                  # |2x - (L+R)|
#     fadds   f10, f2, f3
#     lfs     f9, 4(r27)
#     fadds   f9, f9, f9
#     fsubs   f10, f9, f10
#     fabs    f10, f10                # |2y - (T+B)|
#     lfs     f9, 8(r12)
#     fmuls   f8, f8, f9
#     lfs     f9, 12(r12)
#     fmadds  f8, f10, f9, f8
#     fcmpo   cr0, f8, f6
#     lis     r12, 0x8069
#     ori     r12, r12, 0x1444        # inside: vanilla match path
#     ble     2f
#     ori     r12, r12, 0x1454        # outside: next icon (0x1444 | 0x1454 = 0x1454)
# 2:  mtctr   r12
#     bctr

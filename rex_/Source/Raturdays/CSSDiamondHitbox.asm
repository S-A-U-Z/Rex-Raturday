#####################################################################
R+ CSS diamond icon hitboxes v2 [Claude, 2026-12-05]
#####################################################################
# getCollCharKind/[muSelCharTask] (sora_menu_sel_char.rel, loop at 0x806913E8).
# Vanilla tests the cursor against the rectangle between bones colL/colR of
# MenSelchrFaceI_TopN ({minX,maxX,maxY,minY} at 0x8(r1)). R+ puts colL/colR at
# icon centre -/+ (half x step, row step), so the rectangle's midpoint is still the
# icon centre (the game also uses it to place the puck when returning to the CSS),
# and this replaces the rectangle test with a diamond test (paired singles):
#   (W,H) = (R-L, T-B), (dx2,dy2) = 2*cursor - (L+R, T+B)
#   inside if |dx2|*H + |dy2|*W <= W*H
# The diamonds tile the CSS lattice exactly, so the hitboxes are flush. Branches to
# the loop's "next icon" (0x80691454) when outside; falls into the vanilla match path
# (which CSSFix hooks at 0x8069144C) when inside.
#   psq_l f0,8(r1) (L,R)  psq_l f1,0x10(r1) (T,B)  psq_l f2,0(r27) (px,py)
#   ps_merge00 f3,f0,f1  ps_merge11 f4,f0,f1  ps_add f5,f3,f4  ps_sub f6,f4,f3
#   ps_add f7,f2,f2  ps_sub f7,f7,f5  ps_abs f7,f7  ps_abs f6,f6  ps_merge10 f8,f6,f6
#   ps_mul f7,f7,f8  ps_sum0 f7,f7,f7,f7  ps_mul f8,f6,f8  fcmpo cr0,f7,f8  bgt- 0x80691454  nop
* 066913FC 00000048
* E0010008 E0210010
* E05B0000 10600C20
* 10800CE0 10A3202A
* 10C41828 10E2102A
* 10E72828 10E03A10
* 10C03210 110634A0
* 10E70232 10E739D4
* 11060232 FC074040
* 41810018 60000000

#####################################################################
R+ CSS coins stage 2: icons float, tilt and roll; placed pucks follow their icon and are 20% smaller [Claude, 2026-12-08]
#####################################################################
# Settings picked in the motion preview (Rebrand\tools\coins.json): bob 0.09 u / 190 f,
# tilt 7.5 deg / 205 f (X) and 281 f (Y), in-plane roll 2.5 deg / 330 f, phases fully out of sync.
# Placed pucks (no holder) are carried by the icon under them; the last line patches the placed-puck
# scale constant in the module's data (0x806A1088, 0.6 -> 0.48; used only when a puck has no holder).
# Visual only. Uses no game RNG. Its frame counter lives in this code's data (identical on every
# netplay client) and resets whenever the CSS task changes.
# The hit diamonds follow the icons as drawn (colL/colR are bones of the icon model); the hit test
# itself is CSSDiamondHitbox.asm v3 (chainlink: lattice diamonds, 3% oversize, no gaps).
# Raw Gecko (C2) built from the GNU assembly below with powerpc-linux-gnu-as:
#   powerpc-linux-gnu-as -mregnames -many float.S; objcopy -O binary -j .text
# Source files: BrawlModding\Rebrand\code\float.S, gecko.py

* C2687C04 00000084
* 9421FF40 7C0802A6
* 900100C4 BF0100A0
* 48000049 00000000
* 00000000 3DB851EC
* 3E060A92 3D32B8BA
* 40333333 C0066666
* 00000000 3F800000
* 38C90FDB 00BE00CD
* 0119014A 9E3761C9
* CF7943ED 3F000000
* 3FC00000 41100000
* 7FC802A6 807E0004
* 7C03F800 41820010
* 93FE0004 38000000
* 901E0000 83BE0000
* 3BBD0001 93BE0000
* 3B400000 5744083C
* 38840028 7C9E222E
* 7CBD2396 7CA521D6
* 7CA5E850 54A5801E
* 7CA52396 5746103A
* 38C60008 7CA1312E
* 3B5A0001 2C1A0004
* 4180FFCC C01E0020
* D0010058 D001005C
* D0010060 C01E001C
* D001004C D0010050
* D0010054 3C004330
* 90010030 90010028
* 38000000 90010034
* 3B800000 3D809013
* A00CC80C 7C1C0000
* 40800154 5783103A
* 7C63FA14 8063016C
* 8363000C 3B400000
* 5744083C 38840030
* 7C9E222E 7C84E1D6
* 5484043E 5746103A
* 38A60008 7CA1282E
* 7C842A14 9081002C
* C8210028 C8010030
* FC210028 C01E0024
* EC210032 38610038
* 3881003C 3D808003
* 618CFEA4 7D8903A6
* 4E800421 5746103A
* 38C60018 C0010038
* 7C01352E 3B5A0001
* 2C1A0004 4180FF94
* C01E000C C021001C
* EC210032 D0210040
* C0210020 EC210032
* D0210044 C01E0010
* C0210024 EC210032
* D0210048 38610064
* 38810058 38A10040
* 38C1004C 3D808003
* 618CF0FC 7D8903A6
* 4E800421 C05E0014
* C07E0018 C0810064
* C0A10068 EC8400B2
* EC8520FA EC822028
* D0810070 C0810074
* C0A10078 EC8400B2
* EC8520FA EC832028
* C0BE0008 C0C10018
* EC8521BA D0810080
* C0810084 C0A10088
* EC8400B2 EC8520FA
* FC802050 D0810090
* 7F63DB78 38800000
* 38A10064 3D80801A
* 618CAF04 7D8903A6
* 4E800421 3B9C0001
* 4BFFFEA4 3B800000
* 801F0648 7C1C0000
* 408001A8 5783103A
* 7C63FA14 80630044
* 834301AC 801A0010
* 2C000000 40820184
* 835A0004 C19A003C
* C17A0040 C13E0014
* C15E0018 3C007F00
* 90010040 C1A10040
* 3B200000 3B600000
* 3D809013 A00CC80C
* 7C1B0000 4080006C
* 5763103A 7C63FA14
* 8063016C 8063000C
* C003003C C0230040
* C0430048 EC000272
* EC0102BA EC00102A
* C023004C C0430050
* C0630058 EC210272
* EC220ABA EC21182A
* EC006028 EC215828
* EC000032 EC01007A
* FC006840 4080000C
* FDA00090 7C791B78
* 3B7B0001 4BFFFF8C
* 2C190000 418200DC
* C019003C C039004C
* C059005C EC600032
* EC61187A EC6218BA
* C09E0040 EC8400F2
* FC0D2040 408000B4
* FCA01834 C0DE0038
* ECE50172 ECE700F2
* ECE701B2 C0DE003C
* ECE63828 ECA501F2
* ECC30172 3B600000
* 57632036 7C83CA14
* 7CC30A14 5765103A
* 7CE5D214 7CA5F214
* C004003C EC200272
* EC000172 D0060008
* C0040040 EC200ABA
* EC000172 D006000C
* C0040044 EC000172
* D0060010 C0040018
* C0450014 EC001028
* EC26083A C007003C
* EC21002A D0260014
* 3B7B0001 2C1B0003
* 4180FF98 807A000C
* 38800000 38A10008
* 3D80801A 618CAF04
* 7D8903A6 4E800421
* 3B9C0001 4BFFFE54
* BB0100A0 800100C4
* 7C0803A6 382100C0
* 80010024 00000000
* 046A1088 3EF5C28F

# ---------- float.S
# # R+ CSS coins stage 2: per-icon float, tilt and in-plane roll  [Claude, 2026-12-08]
# # C2 hook at 0x80687C04: the common exit of muSelCharTask's per-frame update (0x806876D4), reached on
# # every path, after faceIconMain and after the state cases; one of them (0x80688BA8 -> 0x8068C804)
# # re-positions resting pucks every frame (spreads them apart, clamps, setPos), so the puck follow has
# # to run after it. Original instruction: lwz r0,0x24(r1). r31 = muSelCharTask.
# # For icon i: scn = *(*(task + 0x16C + 4i) + 0xC) is the icon's ScnObj, attached to the posN
# # node of the layout model (dispFaceIcon). Its local matrix is set every frame:
# #   rotate (rx, ry, rz) about the icon centre (2.8, -2.1) and lift by bob.
# # Oscillators (frames): bob 190, tilt X 205, tilt Y 281, roll 330. Phases per slot:
# # (i * mult_k) & 0xFFFF of a turn. Angles stay in [0, 4pi) (no overflow in sincos).
# # Objects are read without null checks, like the vanilla code does (icons, areas, pucks always exist).
# # Visual only: no game RNG; frame counter lives in this code's data, reset when the task changes.
# # Calls: sincos 0x8003FEA4 (f1 rad, r3 &sin, r4 &cos), SRT matrix 0x8003F0FC (r3 out, r4 scale,
# # r5 rot, r6 trans), ScnObj::SetMtx 0x801AAF04 (r3 obj, r4 0 = local, r5 mtx).
#     .set FR, 0xC0
#     stwu    r1, -FR(r1)
#     mflr    r0
#     stw     r0, FR+4(r1)
#     stmw    r24, 0xA0(r1)
#     bl      data_end
# data:
#     .long   0                   # +0  frame counter
#     .long   0                   # +4  last task
#     .float  0.09                # +8  bob (units)
#     .float  0.1308997           # +12 tilt (7.5 deg)
#     .float  0.0436332           # +16 roll (2.5 deg)
#     .float  2.8                 # +20 icon centre x
#     .float  -2.1                # +24 icon centre y
#     .float  0.0                 # +28 (centre z; also the zero for trans)
#     .float  1.0                 # +32
#     .float  9.5873799e-5        # +36 2pi / 65536
#     .short  190, 205, 281, 330  # +40 periods
#     .short  40503, 25033, 53113, 17389   # +48 phase multipliers
#     .float  0.5, 1.5, 9.0       # +56 rsqrt Newton, +64 follow radius^2 (3 lattice units)
# data_end:
#     mflr    r30
#     lwz     r3, 4(r30)
#     cmpw    r3, r31
#     beq     1f
#     stw     r31, 4(r30)
#     li      r0, 0
#     stw     r0, 0(r30)
# 1:  lwz     r29, 0(r30)
#     addi    r29, r29, 1
#     stw     r29, 0(r30)
#     # N_k = ((t mod P_k) << 16) / P_k  -> 0x08..0x14
#     li      r26, 0
# 2:  slwi    r4, r26, 1
#     addi    r4, r4, 40
#     lhzx    r4, r30, r4
#     divwu   r5, r29, r4
#     mullw   r5, r5, r4
#     subf    r5, r5, r29
#     slwi    r5, r5, 16
#     divwu   r5, r5, r4
#     slwi    r6, r26, 2
#     addi    r6, r6, 8
#     stwx    r5, r1, r6
#     addi    r26, r26, 1
#     cmpwi   r26, 4
#     blt     2b
#     # scale (1,1,1) at 0x58, trans (0,0,0) at 0x4C, magic double at 0x30
#     lfs     f0, 32(r30)
#     stfs    f0, 0x58(r1)
#     stfs    f0, 0x5C(r1)
#     stfs    f0, 0x60(r1)
#     lfs     f0, 28(r30)
#     stfs    f0, 0x4C(r1)
#     stfs    f0, 0x50(r1)
#     stfs    f0, 0x54(r1)
#     lis     r0, 0x4330
#     stw     r0, 0x30(r1)
#     stw     r0, 0x28(r1)
#     li      r0, 0
#     stw     r0, 0x34(r1)
#     li      r28, 0                      # i
# loop:
#     lis     r12, 0x9013
#     lhz     r0, -0x37F4(r12)            # roster count at 0x9012C80C
#     cmpw    r28, r0
#     bge     coins                       # icons done: on to the pucks
#     slwi    r3, r28, 2
#     add     r3, r3, r31
#     lwz     r3, 0x16C(r3)
#     lwz     r27, 0xC(r3)
#     li      r26, 0                      # oscillator k
# osc:
#     slwi    r4, r26, 1
#     addi    r4, r4, 48
#     lhzx    r4, r30, r4
#     mullw   r4, r4, r28
#     clrlwi  r4, r4, 16
#     slwi    r6, r26, 2
#     addi    r5, r6, 8
#     lwzx    r5, r1, r5
#     add     r4, r4, r5
#     stw     r4, 0x2C(r1)
#     lfd     f1, 0x28(r1)
#     lfd     f0, 0x30(r1)
#     fsub    f1, f1, f0
#     lfs     f0, 36(r30)
#     fmuls   f1, f1, f0
#     addi    r3, r1, 0x38
#     addi    r4, r1, 0x3C
#     lis     r12, 0x8003
#     ori     r12, r12, 0xFEA4
#     mtctr   r12
#     bctrl
#     slwi    r6, r26, 2
#     addi    r6, r6, 0x18
#     lfs     f0, 0x38(r1)
#     stfsx   f0, r1, r6
#     addi    r26, r26, 1
#     cmpwi   r26, 4
#     blt     osc
#     # rot = (tilt*s1, tilt*s2, roll*s3)
#     lfs     f0, 12(r30)
#     lfs     f1, 0x1C(r1)
#     fmuls   f1, f1, f0
#     stfs    f1, 0x40(r1)
#     lfs     f1, 0x20(r1)
#     fmuls   f1, f1, f0
#     stfs    f1, 0x44(r1)
#     lfs     f0, 16(r30)
#     lfs     f1, 0x24(r1)
#     fmuls   f1, f1, f0
#     stfs    f1, 0x48(r1)
#     addi    r3, r1, 0x64
#     addi    r4, r1, 0x58
#     addi    r5, r1, 0x40
#     addi    r6, r1, 0x4C
#     lis     r12, 0x8003
#     ori     r12, r12, 0xF0FC
#     mtctr   r12
#     bctrl
#     # pivot about the centre (cx, cy, 0) and add the bob
#     lfs     f2, 20(r30)                 # cx
#     lfs     f3, 24(r30)                 # cy
#     lfs     f4, 0x64(r1)                # m00
#     lfs     f5, 0x68(r1)                # m01
#     fmuls   f4, f4, f2
#     fmadds  f4, f5, f3, f4
#     fsubs   f4, f2, f4
#     stfs    f4, 0x70(r1)                # m03
#     lfs     f4, 0x74(r1)                # m10
#     lfs     f5, 0x78(r1)                # m11
#     fmuls   f4, f4, f2
#     fmadds  f4, f5, f3, f4
#     fsubs   f4, f3, f4
#     lfs     f5, 8(r30)                  # bob amp
#     lfs     f6, 0x18(r1)                # s0
#     fmadds  f4, f5, f6, f4
#     stfs    f4, 0x80(r1)                # m13
#     lfs     f4, 0x84(r1)                # m20
#     lfs     f5, 0x88(r1)                # m21
#     fmuls   f4, f4, f2
#     fmadds  f4, f5, f3, f4
#     fneg    f4, f4
#     stfs    f4, 0x90(r1)                # m23
#     mr      r3, r27
#     li      r4, 0
#     addi    r5, r1, 0x64
#     lis     r12, 0x801A
#     ori     r12, r12, 0xAF04
#     mtctr   r12
#     bctrl
# next:
#     addi    r28, r28, 1
#     b       loop
# # ---------- placed pucks ride along with the icon they sit on
# # Pucks: area i = *(task + 0x44 + 4i) (count at task+0x648), puck = area+0x1AC, holder hand = puck+0x10,
# # model wrapper = puck+4 (MuObject: ScnObj +0xC, pos +0x3C; setPos 0x800B6838 sets local = T(pos), no rotation).
# # A held puck is positioned by the game every frame; a resting one keeps its last matrix, so it is rebuilt
# # here each frame from pos, carried by the nearest icon (drawn centre within 3 lattice units):
# #   icon world W = P L (P = node: translation t, uniform scale s; L = this code's local, translation l),
# #   so P*c = W_t - s*l + s*c. The puck keeps its own centre and gets the icon centre's movement and
# #   the icon's orientation (it floats in front of the icon, so rotating it about the icon centre would
# #   swing it sideways):  new = [ W3x3/s | pos + W3x3*c + s*l - s*c ].
# coins:
#     li      r28, 0
# cloop:
#     lwz     r0, 0x648(r31)
#     cmpw    r28, r0
#     bge     done
#     slwi    r3, r28, 2
#     add     r3, r3, r31
#     lwz     r3, 0x44(r3)
#     lwz     r26, 0x1AC(r3)
#     lwz     r0, 0x10(r26)
#     cmpwi   r0, 0
#     bne     cnext                       # held
#     lwz     r26, 4(r26)
#     lfs     f12, 0x3C(r26)              # puck x
#     lfs     f11, 0x40(r26)              # puck y
#     lfs     f9, 20(r30)
#     lfs     f10, 24(r30)
#     lis     r0, 0x7F00
#     stw     r0, 0x40(r1)
#     lfs     f13, 0x40(r1)               # best d^2
#     li      r25, 0
#     li      r27, 0
# iloop:
#     lis     r12, 0x9013
#     lhz     r0, -0x37F4(r12)
#     cmpw    r27, r0
#     bge     isel
#     slwi    r3, r27, 2
#     add     r3, r3, r31
#     lwz     r3, 0x16C(r3)
#     lwz     r3, 0xC(r3)
#     lfs     f0, 0x3C(r3)
#     lfs     f1, 0x40(r3)
#     lfs     f2, 0x48(r3)
#     fmuls   f0, f0, f9
#     fmadds  f0, f1, f10, f0
#     fadds   f0, f0, f2
#     lfs     f1, 0x4C(r3)
#     lfs     f2, 0x50(r3)
#     lfs     f3, 0x58(r3)
#     fmuls   f1, f1, f9
#     fmadds  f1, f2, f10, f1
#     fadds   f1, f1, f3
#     fsubs   f0, f0, f12
#     fsubs   f1, f1, f11
#     fmuls   f0, f0, f0
#     fmadds  f0, f1, f1, f0
#     fcmpo   cr0, f0, f13
#     bge     inext
#     fmr     f13, f0
#     mr      r25, r3
# inext:
#     addi    r27, r27, 1
#     b       iloop
# isel:
#     cmpwi   r25, 0
#     beq     cnext
#     lfs     f0, 0x3C(r25)
#     lfs     f1, 0x4C(r25)
#     lfs     f2, 0x5C(r25)
#     fmuls   f3, f0, f0
#     fmadds  f3, f1, f1, f3
#     fmadds  f3, f2, f2, f3              # s^2
#     lfs     f4, 64(r30)
#     fmuls   f4, f4, f3
#     fcmpo   cr0, f13, f4
#     bge     cnext                       # not on an icon
#     frsqrte f5, f3
#     lfs     f6, 56(r30)
#     fmuls   f7, f5, f5
#     fmuls   f7, f7, f3
#     fmuls   f7, f7, f6
#     lfs     f6, 60(r30)
#     fsubs   f7, f6, f7
#     fmuls   f5, f5, f7                  # k = 1/s
#     fmuls   f6, f3, f5                  # s
#     li      r27, 0                      # row r: out = k*W_r | pos_r + W_r0*cx + W_r1*cy + s*(l_r - c_r)
# 2:  slwi    r3, r27, 4
#     add     r4, r3, r25
#     add     r6, r3, r1
#     slwi    r5, r27, 2
#     add     r7, r5, r26
#     add     r5, r5, r30
#     lfs     f0, 0x3C(r4)
#     fmuls   f1, f0, f9                  # W_r0*cx
#     fmuls   f0, f0, f5
#     stfs    f0, 0x08(r6)
#     lfs     f0, 0x40(r4)
#     fmadds  f1, f0, f10, f1             # + W_r1*cy
#     fmuls   f0, f0, f5
#     stfs    f0, 0x0C(r6)
#     lfs     f0, 0x44(r4)
#     fmuls   f0, f0, f5
#     stfs    f0, 0x10(r6)
#     lfs     f0, 0x18(r4)                # l_r
#     lfs     f2, 20(r5)                  # c_r
#     fsubs   f0, f0, f2
#     fmadds  f1, f6, f0, f1              # + s*(l_r - c_r)
#     lfs     f0, 0x3C(r7)                # pos_r
#     fadds   f1, f1, f0
#     stfs    f1, 0x14(r6)
#     addi    r27, r27, 1
#     cmpwi   r27, 3
#     blt     2b
#     lwz     r3, 0xC(r26)
#     li      r4, 0
#     addi    r5, r1, 0x08
#     lis     r12, 0x801A
#     ori     r12, r12, 0xAF04
#     mtctr   r12
#     bctrl
# cnext:
#     addi    r28, r28, 1
#     b       cloop
# done:
#     lmw     r24, 0xA0(r1)
#     lwz     r0, FR+4(r1)
#     mtlr    r0
#     addi    r1, r1, FR
#     lwz     r0, 0x24(r1)                # original instruction

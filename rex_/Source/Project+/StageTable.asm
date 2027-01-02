Stage Select Screen Table Data

.BA<-TABLE_STAGES
.BA->$80495D00
.BA<-TABLE_1
.BA->$80495D04
.BA<-TABLE_2
.BA->$80495D08
.BA<-TABLE_3
.BA->$80495D0C
.BA<-TABLE_4
.BA->$80495D10
.BA<-TABLE_5
.BA->$80495D14
.GOTO->SkipStageTables

TABLE_1:
	byte[10] |
0x0F,  | # High_Charity
0x05,  | # Green_Hill_Zone
0x0E,  | # Ratura
0x13,  | # Fancy_Ruins
0x0A,  | # Dive_to_the_Heart
0x03,  | # Lumine_Hall
0x0C,  | # REX
0x00,  | # Battlefield
0x08,  | # Pokemon_Stadium_2
0x09 # Malt_Shop

TABLE_2:
	byte[10] |
0x11,  | # Metal_Cavern
0x06,  | # Yoshis_Story
0x07,  | # Dream_Land
0x02,  | # Q_bert
0x10,  | # Golden_Temple
0x12,  | # Kanto_Tour
0x01,  | # No_Destination
0x04,  | # Brinstar
0x0D,  | # Rival_Arena
0x0B # Hammer_Express

TABLE_3:
TABLE_4:


TABLE_5:


TABLE_STAGES:
	half[20] |
0x0101, 0x0202, 0x0707, 0x0C0C,  | # Battlefield, No_Destination, Q_bert, Lumine_Hall
0x1F19, 0x231D, 0x2A33, 0x2D36,  | # Brinstar, Green_Hill_Zone, Yoshis_Story, Dream_Land
0x2E3B, 0x4D2D, 0x4F2F, 0x5944,  | # Pokemon_Stadium_2, Malt_Shop, Dive_to_the_Heart, Hammer_Express
0x5E49, 0x6859, 0x7263, 0x7569,  | # REX, Rival_Arena, Ratura, High_Charity
0x776B, 0x796D, 0x8074, 0x766A # Golden_Temple, Metal_Cavern, Kanto_Tour, Fancy_Ruins

SkipStageTables:
.RESET

byte 0x0A @ $806B929C # Page 1
byte 0x0A @ $806B92A4 # Page 2
byte 00 @ $80496002 # Page 3
byte 00 @ $80496003 # Page 4
byte 00 @ $80496004 # Page 5
byte 0x14 @ $800AF673 # Stage Count
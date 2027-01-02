R+ HD TEXTURES
==============

This folder goes in Dolphin's User\Load\Textures and must stay named RSBE01.
Turn on "Load Custom Textures" in Graphics > Advanced.

The folders follow the SD card's pf folder:

  Fighter\     Character models, one folder per character
  info\        In-match HUD and the battle portraits (SD: info and info2)
  item\        Items and assist trophies
  menu\        Character select portraits, Subspace character select,
               Classic mode intro, strap screen
  menu2\       Character select, stage select, main menu, title screen,
               name entry, event match, Subspace screens
  stage\       Stages and the results screen
  system\      Fonts and effects used everywhere
  Not on SD (Brawl disc)\
               Textures that match nothing on the SD card. They come from the
               Project M packs and are probably for files read from the Brawl disc.

FILE NAMES
Dolphin finds a texture by its file name (tex1_...), so never rename those files.
You can move them between folders freely. To see what a file is, search for its
name in "Texture index.csv": it lists the texture's name in the game and the SD
card file that uses it.

A texture used in several places is stored once, in the folder where it is
mostly seen. Never keep two copies of the same file name: Dolphin only loads one.

Keep the "ID-REX ... .txt" files here (they are meant to be empty). They make the textures load
when the game is started from those launchers.

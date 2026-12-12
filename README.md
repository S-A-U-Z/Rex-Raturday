Download this launcher for use with brawl online: 
https://drive.google.com/file/d/1-nj6AsOSPYC34NdVy6QCdpgC9Mc7yKaj/view?usp=sharing

REX Raturdays on Brawl Online (Other Games / Brawl Mods tab)
=============================================================

When you add (or edit) the game in Brawl Online, use:

  Disc:      your Super Smash Bros. Brawl (USA) Rev 1 ISO
  
  Launcher:  this folder\REX Rauncher (Brawl Online).elf
  
  SD card:   ..\user\Wii\EditedSD.raw

What this gives you:
  - Boots straight to the character select screen (no strap screen, no
    opening movie, no main menu). Hold a shield button while booting to go
    to Training instead.
  - No "create a save file?" prompt: Brawl Online copies the clean P+
    template save in Wii\title\... (next to this file) into the game's save
    the first time it sees this build.
  - Items off, P+'s default name tags (NoTap, etc.), and default sound /
    My Music settings on every launch.
  - Nothing is ever saved: tags, rules and settings changed during a session
    last until the game closes, then reset on the next launch.

How it works:
  - "REX Rauncher (Brawl Online).elf" is the normal REX Rauncher with one
    change: it loads sd:/rex_/NETPLAY.GCT (the netplay codeset: Boot to CSS,
    strap skip) instead of RSBE01.GCT. Offline play is unchanged.
  - The netplay codeset has "[Rex] Netplay/Brawl Online: Never Write Save
    Data" (rex_\Source\Extras\Netplay.asm), which makes Brawl take its own
    "saving is off" path.

# [Rex] Re-applies the tag-based costume fix to the Code Menu sources.
# The Code Menu builders (and BrawlInstaller) regenerate CodeMenu.asm / Net-CodeMenu.asm,
# which brings back the original setTagCostume. compile_all_codesets.bat runs this first.
# The fix: the tag is read from the CSS selection data (g_GameGlobal 0x805A00E0 -> +0x10 selCharData -> +0xC4 + port*0x5C)
# instead of the index recorded when a tag is picked on the CSS. Same instruction count.
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$reps = @(
  @("`tlis r29, 0x804e`r`n`tori r29, r29, 0x774`r`n`tlbzx r29, r29, r8`r`n`tcmpwi r29, 0x78`r`n`tbge loc_0x068`r`n",
    "`tlis r29, 0x805a                 # [Rex] tag read from the CSS selection data: g_GameGlobal->selCharData`r`n`tlwz r29, 0xe0(r29)`r`n`tlwz r29, 0x10(r29)`r`n`tmulli r27, r8, 0x5c`r`n`tadd r29, r29, r27`r`n"),
  @("`tmulli r31, r29, 0x124`r`n`tlis r30, 0x9017`r`n`tori r30, r30, 0x2e20`r`n`tlhzux r31, r30, r31`r`n",
    "`tli r26, 0x6                     # [Rex] up to 5 tag characters`r`n`taddi r30, r29, 0xc4             # [Rex] playersInitData[port].name (0xB8 + 0x0C)`r`n`tnop`r`n`tlhz r31, 0x0(r30)`r`n"),
  @("loc_0x048:`r`n`tli r29, 0x14`r`n`tcmpwi r29, 0x21`r`n`tbge loc_0x051`r`n",
    "loc_0x048:`r`n`tli r29, 0x14`r`n`tsubic. r26, r26, 0x1`r`n`tbeq loc_0x054`r`n")
)
foreach ($f in @('Source\CodeMenu\CodeMenu.asm', 'Source\Netplay\Net-CodeMenu.asm')) {
  $t = [IO.File]::ReadAllText((Join-Path $PSScriptRoot $f))
  $changed = $false
  foreach ($r in $reps) { if ($t.Contains($r[0])) { $t = $t.Replace($r[0], $r[1]); $changed = $true } }
  if ($changed) { [IO.File]::WriteAllText((Join-Path $PSScriptRoot $f), $t); "tag costume fix applied to $f" }
  else { "tag costume fix already in $f" }
}

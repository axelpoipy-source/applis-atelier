# Installe (ou met a jour) les applis d'atelier et cree les raccourcis sur le bureau.
$ErrorActionPreference = 'Stop'
$src     = Split-Path -Parent $MyInvocation.MyCommand.Path
$bureau  = [Environment]::GetFolderPath('Desktop')
$dest    = Join-Path $bureau 'Applis atelier'
New-Item -ItemType Directory -Force -Path $dest | Out-Null
foreach ($d in 'fiche-debit','commandes','icones') {
  Copy-Item -Path (Join-Path $src $d) -Destination $dest -Recurse -Force
}
New-Item -ItemType Directory -Force -Path (Join-Path $dest 'heures') | Out-Null
Copy-Item -Force -Path (Join-Path $src 'heures\Appli heures.html') -Destination (Join-Path $dest 'heures')
Copy-Item -Force -Path (Join-Path $src 'Mettre a jour les applis.bat') -Destination $bureau
$sh = New-Object -ComObject WScript.Shell
$applis = @(
  @{ Nom = 'Fiche de débit';    Html = 'fiche-debit\Fiche de debit.html';    Ico = 'icones\fiche-debit.ico' },
  @{ Nom = 'Commandes matière'; Html = 'commandes\Commandes matiere.html';    Ico = 'icones\commandes-matiere.ico' },
  @{ Nom = 'Heures de fabrication'; Html = 'heures\Appli heures.html'; Ico = 'icones\heures-fabrication.ico' }
)
foreach ($a in $applis) {
  Remove-Item -Force -ErrorAction SilentlyContinue (Join-Path $bureau ($a.Nom + '.url'))
  $lnk = $sh.CreateShortcut((Join-Path $bureau ($a.Nom + '.lnk')))
  $lnk.TargetPath   = Join-Path $dest $a.Html
  $lnk.IconLocation = (Join-Path $dest $a.Ico) + ',0'
  $lnk.Description  = $a.Nom
  $lnk.Save()
}
Write-Host ''
Write-Host 'Applis installees dans :' $dest -ForegroundColor Green
Write-Host 'Raccourcis crees sur le bureau : Fiche de debit, Commandes matiere, Heures de fabrication' -ForegroundColor Green
Write-Host 'Vos donnees (fournisseurs, historique) sont gardees.'

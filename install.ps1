# Instala lo necesario para el CTF CyberSecTuc en Windows: Python, Git y Wireshark.
# Uso: powershell -ExecutionPolicy Bypass -File install.ps1

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "No encontre winget. Instala o actualiza 'Instalador de aplicacion' (App Installer) desde Microsoft Store y volve a correr el script." -ForegroundColor Red
    exit 1
}

$apps = @(
    @{ Id = 'Python.Python.3.13';            Nombre = 'Python' },
    @{ Id = 'Git.Git';                       Nombre = 'Git (incluye Git Bash)' },
    @{ Id = 'WiresharkFoundation.Wireshark'; Nombre = 'Wireshark' }
)

$fallas = @()
foreach ($a in $apps) {
    Write-Host "`n== $($a.Nombre)" -ForegroundColor Cyan
    winget install -e --id $a.Id --accept-package-agreements --accept-source-agreements
    # 0 = instalado, -1978335189 = ya estaba instalado
    if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne -1978335189) { $fallas += $a.Nombre }
}

Write-Host ""
if ($fallas.Count) {
    Write-Host "No se pudo instalar: $($fallas -join ', ')" -ForegroundColor Yellow
    exit 1
}
Write-Host "Listo. Cerra y volve a abrir la terminal para que encuentre python y git." -ForegroundColor Green

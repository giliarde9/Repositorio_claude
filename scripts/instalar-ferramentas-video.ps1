# Instala as ferramentas de vídeo no Windows (PowerShell).
# Requisitos: Node.js 22+, Git para Windows, FFmpeg e Python 3.10+.
# Atalho: irm https://raw.githubusercontent.com/giliarde9/Repositorio_claude/main/scripts/instalar-ferramentas-video.ps1 | iex
# Uso: powershell -ExecutionPolicy Bypass -File scripts\instalar-ferramentas-video.ps1
$Dest = if ($env:VIDEO_TOOLS_DIR) { $env:VIDEO_TOOLS_DIR } else { Join-Path $HOME "video-tools" }
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
Set-Location $Dest

Write-Host "==> Skills globais do Claude Code (HyperFrames e OpenFilm)"
npx -y skills add heygen-com/hyperframes -g --skill '*' --agent claude-code --copy -y
npx -y skills add openfilm/openfilm -g --skill '*' --agent claude-code --copy -y

Write-Host "==> Herk Edit Kit em $Dest\herk-edit-kit"
if (-not (Test-Path herk-edit-kit)) { git clone --depth 1 https://github.com/nateherkai/herk-edit-kit.git }
Push-Location herk-edit-kit
npm ci --onnxruntime-node-install-cuda=skip
if ($LASTEXITCODE -eq 0) { npm run setup } else { Write-Host "!! Herk Edit Kit: npm ci falhou" }
Pop-Location

Write-Host "==> OpenMontage em $Dest\OpenMontage"
if (-not (Test-Path OpenMontage)) { git clone --depth 1 https://github.com/OpenMontageInc/OpenMontage.git }
Push-Location OpenMontage
python -m venv .venv
& .\.venv\Scripts\python.exe -m pip install -r requirements.txt
& .\.venv\Scripts\python.exe -m pip install piper-tts
Push-Location remotion-composer; npm install; Pop-Location
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
Pop-Location

Write-Host "==> rea-video em $Dest\rea-video (programa + skill)"
if (-not (Test-Path rea-video)) { git clone --depth 1 https://github.com/JuneYaooo/rea-video.git }
# O instalador do rea-video roda no Git Bash (vem junto com o Git para Windows)
bash rea-video/scripts/install_skill.sh
if ($LASTEXITCODE -ne 0) { Write-Host "!! rea-video: instalação falhou" }
Set-Location $Dest

Write-Host ""
Write-Host "Pronto. Coloque suas chaves de API em:"
Write-Host "  $Dest\herk-edit-kit\.env"
Write-Host "  $Dest\OpenMontage\.env"

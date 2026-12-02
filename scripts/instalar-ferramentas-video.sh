#!/usr/bin/env bash
# Instala as ferramentas de vídeo no seu computador (Mac ou Linux).
# Requisitos: Node.js 22+, Git, FFmpeg, Python 3.10+ e make.
# Atalho: curl -fsSL https://raw.githubusercontent.com/giliarde9/Repositorio_claude/main/scripts/instalar-ferramentas-video.sh | bash
# Uso: bash scripts/instalar-ferramentas-video.sh
set -u
DEST="${VIDEO_TOOLS_DIR:-$HOME/video-tools}"
mkdir -p "$DEST" && cd "$DEST" || exit 1

echo "==> Skills globais do Claude Code (HyperFrames e OpenFilm) em ~/.claude/skills"
npx -y skills add heygen-com/hyperframes -g --skill '*' --agent claude-code --copy -y
npx -y skills add openfilm/openfilm -g --skill '*' --agent claude-code --copy -y

echo "==> Herk Edit Kit em $DEST/herk-edit-kit"
[ -d herk-edit-kit ] || git clone --depth 1 https://github.com/nateherkai/herk-edit-kit.git
(cd herk-edit-kit && npm ci --onnxruntime-node-install-cuda=skip && npm run setup) || echo "!! Herk Edit Kit: setup falhou"

echo "==> OpenMontage em $DEST/OpenMontage"
[ -d OpenMontage ] || git clone --depth 1 https://github.com/OpenMontageInc/OpenMontage.git
(cd OpenMontage && make setup) || echo "!! OpenMontage: setup falhou"

echo "==> rea-video em $DEST/rea-video (programa + skill)"
[ -d rea-video ] || git clone --depth 1 https://github.com/JuneYaooo/rea-video.git
bash rea-video/scripts/install_skill.sh || echo "!! rea-video: instalação falhou"

echo
echo "Pronto. Coloque suas chaves de API em:"
echo "  $DEST/herk-edit-kit/.env"
echo "  $DEST/OpenMontage/.env"

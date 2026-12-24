#!/usr/bin/env bash
# ==============================================================================
# Cloud Nike — Script de Instalação do Servidor (Ubuntu 24.04 + GPU NVIDIA)
# ==============================================================================
# O que este script faz:
#   1. Instala dependências básicas (curl, jq, wget, xdg-utils)
#   2. Verifica se existe GPU NVIDIA / driver carregado
#   3. Instala e ativa o Tailscale (rede privada segura para o Android)
#   4. Instala o Sunshine (servidor compatível com Moonlight Android)
#   5. Instala o Steam e o Heroic Games Launcher (Flatpak) opcionalmente
#
# Como usar no servidor via SSH (ou pelo Termux no Android):
#   chmod +x setup-server.sh
#   ./setup-server.sh
# ==============================================================================
set -euo pipefail

echo "=============================================="
echo "  Cloud Nike — Configurando Servidor GPU"
echo "=============================================="

echo "[1/5] Atualizando sistema e instalando ferramentas..."
sudo apt-get update -y
sudo apt-get install -y curl jq wget ca-certificates software-properties-common

echo "[2/5] Verificando GPU NVIDIA..."
if command -v nvidia-smi >/dev/null 2>&1; then
  nvidia-smi --query-gpu=name,memory.total,driver_version --format=csv,noheader || true
else
  echo "AVISO: nvidia-smi não encontrado. Verifique se você alugou uma instância COM GPU NVIDIA."
  echo "Para jogos pesados, é necessário driver NVIDIA + codificação NVENC."
fi

echo "[3/5] Instalando Tailscale..."
if ! command -v tailscale >/dev/null 2>&1; then
  curl -fsSL https://tailscale.com/install.sh | sh
fi
echo "Para conectar à sua rede privada Android, execute: sudo tailscale up"

echo "[4/5] Baixando e instalando Sunshine (última versão Ubuntu 24.04)..."
DEB_URL="$(curl -fsSL https://api.github.com/repos/LizardByte/Sunshine/releases/latest \
  | jq -r '.assets[].browser_download_url' \
  | grep -E 'ubuntu.*24\.04.*amd64\.deb|24\.04.*amd64\.deb' \
  | head -n 1 || true)"

if [[ -n "$DEB_URL" ]]; then
  echo "Baixando: $DEB_URL"
  wget -q --show-progress -O /tmp/sunshine.deb "$DEB_URL"
  sudo apt-get install -y /tmp/sunshine.deb
  rm -f /tmp/sunshine.deb
else
  echo "Não foi possível localizar automaticamente o pacote .deb para Ubuntu 24.04."
  echo "Consulte: https://docs.lizardbyte.dev/projects/sunshine/latest/md_docs_2getting__started.html"
fi

echo "[5/5] Verificando Steam..."
if ! command -v steam >/dev/null 2>&1; then
  echo "Para instalar o Steam em Ubuntu amd64, ative multiverse e rode:"
  echo "  sudo dpkg --add-architecture i386"
  echo "  sudo apt-get update && sudo apt-get install -y steam-installer"
fi

echo ""
echo "=============================================="
echo "  Instalação concluída!"
echo "=============================================="
echo "Próximos passos no servidor + Android:"
echo "  1. Rode 'sudo tailscale up' e faça login com a mesma conta do celular."
echo "  2. Anote o IP Tailscale do servidor: 'tailscale ip -4'"
echo "  3. Na sessão gráfica do servidor (X11/Wayland), inicie: sunshine"
echo "  4. Abra https://<IP-TAILSCALE>:47990 no navegador do celular e crie usuário/senha."
echo "  5. No app Moonlight (Android), adicione <IP-TAILSCALE> e digite o PIN no painel."
echo "  6. Lembre-se: ao terminar de jogar, DESLIGUE/DESTRUA a instância na nuvem!"

# Cloud Nike — Site para GitHub Pages (PWA Android)

Esta pasta está pronta para hospedar o **site/launcher Cloud Nike** de graça no **GitHub Pages** e instalar na tela inicial do **Android** como aplicativo.

> **Importante:** O GitHub Pages é um servidor gratuito **apenas para o site (interface HTML/CSS/JS)**. Ele **não** possui placa de vídeo (GPU) para rodar jogos pesados de PC.
> Para jogar os jogos de verdade pelo celular, o app inclui atalhos para **Xbox Cloud Gaming** (`xbox.com/pt-br/play`), **GeForce NOW (ABYA)** (`abya.com/gfn/pt-BR`) e configuração para o seu servidor **Sunshine + Moonlight**.

## Arquivos incluídos
- `index.html` — launcher Cloud Nike completo (fundo estilo console, 30 capas PC, troca de capa pela galeria, modo demo touch, calculadora de servidor e checklist Android).
- `manifest.json` — configuração PWA para instalar no Android.
- `sw.js` — cache offline para abrir rápido no celular.
- `icon-192.png` e `icon-512.png` — ícones do aplicativo.
- `server/setup-windows.ps1` — script PowerShell para configurar uma VM/PC Windows com Tailscale + Sunshine + Steam.
- `server/setup-server.sh` — script Bash para configurar Ubuntu 24.04 com GPU NVIDIA.

## Como publicar grátis no GitHub Pages (pelo celular ou PC)
1. Crie um repositório público no GitHub (ex.: `cloud-nike`).
2. Envie todos os arquivos desta pasta para a raiz do repositório (branch `main`).
3. Vá em **Settings → Pages**.
4. Em **Source**, escolha **Deploy from a branch**, selecione `main` e `/ (root)`, depois clique em **Save**.
5. Aguarde ~1 minuto e abra o link `https://<seu-usuario>.github.io/cloud-nike/` no Chrome do Android.
6. No menu do Chrome, toque em **Adicionar à tela inicial / Instalar aplicativo**!

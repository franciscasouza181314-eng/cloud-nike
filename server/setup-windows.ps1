# ==============================================================================
# Cloud Nike — Setup Windows (VM GPU ou PC Windows) para Moonlight + Sunshine
# ==============================================================================
# Como usar:
#   1. Abra o PowerShell como Administrador na máquina Windows.
#   2. Execute:
#      Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
#      .\setup-windows.ps1
# ==============================================================================

$ErrorActionPreference = "Continue"

Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "  Cloud Nike — Configurando Servidor Windows" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan

# Verifica se está rodando como Administrador
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
  Write-Host "AVISO: Execute o PowerShell como Administrador para instalar os programas corretamente." -ForegroundColor Yellow
}

function Install-WithWinget {
  param([string]$Id, [string]$Name, [string]$FallbackUrl)
  if (Get-Command winget -ErrorAction SilentlyContinue) {
    Write-Host "Instalando $Name via winget ($Id)..." -ForegroundColor Green
    winget install -e --id $Id --accept-package-agreements --accept-source-agreements
  } else {
    Write-Host "winget não encontrado neste Windows. Baixe $Name manualmente em: $FallbackUrl" -ForegroundColor Yellow
  }
}

Write-Host "`n[1/4] Verificando placa de vídeo (GPU)..." -ForegroundColor Cyan
Get-CimInstance Win32_VideoController | Select-Object Name, DriverVersion | Format-Table -AutoSize

Write-Host "[2/4] Instalando Tailscale (rede privada segura com seu Android)..." -ForegroundColor Cyan
Install-WithWinget -Id "Tailscale.Tailscale" -Name "Tailscale" -FallbackUrl "https://tailscale.com/download/windows"

Write-Host "[3/4] Instalando Sunshine (host oficial do Moonlight)..." -ForegroundColor Cyan
Install-WithWinget -Id "LizardByte.Sunshine" -Name "Sunshine" -FallbackUrl "https://github.com/LizardByte/Sunshine/releases/latest"

Write-Host "[4/4] Instalando Steam (opcional, para baixar seus jogos)..." -ForegroundColor Cyan
Install-WithWinget -Id "Valve.Steam" -Name "Steam" -FallbackUrl "https://store.steampowered.com/about/"

Write-Host "`n==============================================" -ForegroundColor Cyan
Write-Host "  Configuração concluída!" -ForegroundColor Green
Write-Host "==============================================" -ForegroundColor Cyan

# Se o Tailscale já estiver instalado, mostra o IP se conectado
if (Get-Command tailscale -ErrorAction SilentlyContinue) {
  $tsIp = (tailscale ip -4 2>$null)
  if ($tsIp) {
    Write-Host "IP Tailscale detectado: $tsIp" -ForegroundColor Green
    Write-Host "1. Salve este IP na aba Servidor do Cloud Nike."
    Write-Host "2. Adicione $tsIp no app Moonlight no Android."
    Write-Host "3. Aprove o PIN em https://localhost:47990 (ou https://${tsIp}:47990)."
  } else {
    Write-Host "1. Abra o Tailscale no Windows e entre com a MESMA conta do seu celular Android."
    Write-Host "2. Depois rode 'tailscale ip -4' para ver o IP do servidor."
    Write-Host "3. Abra https://localhost:47990 para criar login no Sunshine e parear o PIN do Moonlight."
  }
} else {
  Write-Host "Reinicie o PowerShell após instalar o Tailscale e Sunshine para finalizar o pareamento."
}

Write-Host "`nDica: se for VM paga por hora, lembre-se de DESLIGAR a máquina ao terminar de jogar!" -ForegroundColor Yellow

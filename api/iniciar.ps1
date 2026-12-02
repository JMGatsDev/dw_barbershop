# Sobe a API local do DW Barbershop (json_rest_server) na porta 8080.
# Na primeira vez, cria config.yaml e database.json a partir dos modelos *.example.*.
# Uso: powershell -ExecutionPolicy Bypass -File api\iniciar.ps1

$ErrorActionPreference = 'Stop'
$pasta = $PSScriptRoot
$porta = 8080
$utf8 = New-Object Text.UTF8Encoding $false

function Test-Porta {
    try {
        $c = New-Object Net.Sockets.TcpClient
        $c.Connect('127.0.0.1', $porta)
        $c.Close()
        return $true
    } catch { return $false }
}

if (Test-Porta) {
    Write-Host "API ja esta rodando na porta $porta."
    exit 0
}

if (-not (Get-Command dart -ErrorAction SilentlyContinue)) {
    throw 'Comando dart nao encontrado. Instale o Flutter e coloque-o no PATH.'
}

$instalado = (dart pub global list 2>$null) -match '^json_rest_server '
if (-not $instalado) {
    Write-Host 'Instalando o json_rest_server (so na primeira vez)...'
    dart pub global activate json_rest_server | Out-Null
}

$config = Join-Path $pasta 'config.yaml'
if (-not (Test-Path $config)) {
    $bytes = New-Object byte[] 32
    [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
    $chave = -join ($bytes | ForEach-Object { $_.ToString('x2') })
    $texto = [IO.File]::ReadAllText((Join-Path $pasta 'config.example.yaml'))
    $texto = $texto.Replace('TROCADA_PELO_INICIAR_PS1', $chave)
    [IO.File]::WriteAllText($config, $texto, $utf8)
    Write-Host 'config.yaml criado com uma chave nova.'
}

$banco = Join-Path $pasta 'database.json'
if (-not (Test-Path $banco)) {
    Copy-Item (Join-Path $pasta 'database.example.json') $banco
    Write-Host 'database.json criado vazio.'
}

Write-Host "Subindo a API em http://localhost:$porta (Ctrl+C para parar)..."
Push-Location $pasta
try {
    dart pub global run json_rest_server run
} finally {
    Pop-Location
}

# Sobe a API local (em outra janela, se ainda não estiver rodando) e roda o app.
# Uso: powershell -ExecutionPolicy Bypass -File rodar.ps1 [-ApiUrl <url>] [argumentos do flutter run]
#   Emulador Android (padrão): http://10.0.2.2:8080
#   Celular físico: -ApiUrl http://<ip-do-pc-na-rede>:8080

# Sem bloco param(): assim argumentos do flutter como -d não são confundidos com
# parâmetros do PowerShell. Só -ApiUrl é lido aqui; o resto vai para o flutter run.
$ApiUrl = 'http://10.0.2.2:8080'
$FlutterArgs = @()
for ($i = 0; $i -lt $args.Count; $i++) {
    if ($args[$i] -eq '-ApiUrl' -and $i + 1 -lt $args.Count) {
        $ApiUrl = $args[$i + 1]
        $i++
    } else {
        $FlutterArgs += $args[$i]
    }
}

$ErrorActionPreference = 'Stop'
$porta = 8080

function Test-Porta {
    try {
        $c = New-Object Net.Sockets.TcpClient
        $c.Connect('127.0.0.1', $porta)
        $c.Close()
        return $true
    } catch { return $false }
}

if (-not (Test-Porta)) {
    Write-Host 'Abrindo a API em outra janela...'
    Start-Process powershell -ArgumentList @(
        '-NoExit', '-ExecutionPolicy', 'Bypass',
        '-File', (Join-Path $PSScriptRoot 'api\iniciar.ps1')
    )
    $limite = (Get-Date).AddSeconds(90)
    while (-not (Test-Porta)) {
        if ((Get-Date) -gt $limite) { throw 'A API não respondeu na porta 8080 em 90 s. Veja a janela dela.' }
        Start-Sleep -Seconds 1
    }
}
Write-Host "API no ar. App vai usar $ApiUrl"

Set-Location $PSScriptRoot
flutter run "--dart-define=API_URL=$ApiUrl" @FlutterArgs

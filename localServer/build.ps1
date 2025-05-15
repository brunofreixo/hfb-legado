# Build.ps1 - Gera o .exe do servidor

# Tenta matar o processo se estiver rodando
Get-Process -Name "ServidorSenhas" -ErrorAction SilentlyContinue | ForEach-Object {
    Write-Output "Matando processo ServidorSenhas (PID: $($_.Id))"
    $_ | Stop-Process -Force
}

# Instala dependências necessárias
pip install pyinstaller fastapi uvicorn

# Limpa builds anteriores
Remove-Item -Path "dist", "build" -Recurse -ErrorAction Ignore

# Gera o executável incluindo as pastas auxiliares (exceto config.json)
pyinstaller --onefile --name "ServidorSenhas" --windowed server.py `
  --add-data "audios;audios" `
  --add-data "print_files;print_files"

# Copia o config.json para fora do .exe (junto do .exe)
Copy-Item -Path "config.json" -Destination ".\dist\config.json"

# Mensagem final
Write-Output "`n✅ Executável gerado em: $((Resolve-Path .\dist\ServidorSenhas.exe).Path)`n"

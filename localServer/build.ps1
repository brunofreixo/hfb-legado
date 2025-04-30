# Build.ps1 - Gera o .exe do servidor

# Instala dependências (se necessário)
pip install pyinstaller fastapi uvicorn

# Limpa builds anteriores
Remove-Item -Path "dist", "build" -Recurse -ErrorAction Ignore

# Gera o executável
pyinstaller --onefile --name "ServidorSenhas" --windowed server.py

# Mensagem final
Write-Output "`n✅ Executável gerado em: $((Resolve-Path .\dist\ServidorSenhas.exe).Path)`n"
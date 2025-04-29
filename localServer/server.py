from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import uvicorn
import os
import winsound
import logging

app = FastAPI()

# Configura CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["POST", "GET"],
)

class SenhaRequest(BaseModel):
    senha: str
    local: str  # Adicionado campo local conforme necessidade

# Configurações
PRINTER_NAME = "ZDesigner GK420d (EPL)"
AUDIO_FOLDER = "C:\\audios"
LOG_FILE = "impressao.log"

# Configuração de logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler(LOG_FILE),
        logging.StreamHandler()
    ]
)

@app.get("/")
def home():
    return {"status": "Servidor rodando!"}

def imprimir_como_zebra_designer(senha: str, local: str):
    """Função para impressão no formato exato do Zebra Designer 3"""
    zpl_content = f"""I8,A,001
Q0001,0
q863
rN
S5
D10
ZT
JF
OC1
R127,0
f100
N
A32,40,0,4,2,2,N,"Hospital Federal "
A96,84,0,4,2,2,N,"de Bonsucesso"
A191,218,0,4,2,2,N,"{senha}"
A191,158,0,4,2,2,N,"{local}"
A97,324,0,4,1,1,N,"Grupo Hospitalar Conceição"
X0,405,1,0,406
P1
"""
    
    temp_file = os.path.join(os.environ['TEMP'], 'senha.prn')
    try:
        with open(temp_file, 'w', encoding='utf-8') as f:
            f.write(zpl_content)
        
        os.system(f'copy /B "{temp_file}" "\\\\localhost\\{PRINTER_NAME}"')
        logging.info(f"Senha {senha} impressa para {local}")
        
    except Exception as e:
        logging.error(f"Erro ao imprimir: {str(e)}")
        raise
    finally:
        if os.path.exists(temp_file):
            os.remove(temp_file)

@app.post("/imprimir")
async def imprimir_senha(request: SenhaRequest):
    try:
        imprimir_como_zebra_designer(request.senha, request.local)
        
        return {
            "status": "success",
            "message": f"Senha {request.senha} impressa para {request.local}",
            "printer": PRINTER_NAME
        }
    
    except Exception as e:
        logging.error(f"Erro no endpoint /imprimir: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"Erro ao imprimir senha: {str(e)}"
        )

@app.get("/teste-impressao")
async def teste_impressao():
    """Rota para teste com valores padrão"""
    try:
        imprimir_como_zebra_designer("TESTE001", "RECEPCAO")
        return {"status": "success", "message": "Teste de impressão enviado"}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/tocar_audio")
async def tocar_audio(nome_arquivo: str):
    try:
        caminho_audio = os.path.join(AUDIO_FOLDER, nome_arquivo)
        if not os.path.exists(caminho_audio):
            logging.warning(f"Arquivo de áudio não encontrado: {nome_arquivo}")
            return {"status": "error", "message": "Arquivo de áudio não encontrado."}
        
        winsound.PlaySound(caminho_audio, winsound.SND_FILENAME | winsound.SND_ASYNC)
        logging.info(f"Áudio {nome_arquivo} tocado com sucesso")
        return {"status": "success", "message": f"Áudio {nome_arquivo} tocando."}
    
    except Exception as e:
        logging.error(f"Erro ao tocar áudio: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

if __name__ == "__main__":
    uvicorn.run(
        app,
        host="0.0.0.0",
        port=8000,
        log_config=None,
        reload=False
    )
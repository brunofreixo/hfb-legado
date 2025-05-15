from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import uvicorn
import os
import json
import winsound
import logging
import sys

app = FastAPI()

AUDIO_FOLDER = "C:\\audios"
LOG_FILE = "impressao.log"

# Configura CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["POST", "GET"],
)

class SenhaRequest(BaseModel):
    senha: str
    local: str  # Adicionado campo local conforme necessidade

class EtiquetaRequest(BaseModel):
    nome_do_paciente: str
    numero_do_prontuario: str
    data_entrada: str
    data_nascimento: str
    local: str
    hora_entrada: str

# Configuração de logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s',
    handlers=[
        logging.FileHandler(LOG_FILE),
        logging.StreamHandler()
    ]
)

# Configurações
def carregar_config():
    import sys
    base_dir = os.path.dirname(sys.executable) if getattr(sys, 'frozen', False) else os.path.dirname(os.path.abspath(__file__))
    config_path = os.path.join(base_dir, 'config.json')

    if not os.path.exists(config_path):
        # Cria um config de exemplo se não existir
        default_config = {
            "SENHA_PRINTER_NAME": "NOME_DA_IMPRESSORA_DE_SENHA",
            "ETIQUETA_PRINTER_NAME": "NOME_DA_IMPRESSORA_DE_ETIQUETAS"
        }
        with open(config_path, 'w', encoding='utf-8') as f:
            json.dump(default_config, f, indent=2)
        print(f"⚠️ Arquivo '{config_path}' criado com configurações padrão. Edite para configurar as impressoras.")
        logging.warning("Configuração padrão criada. Edite o config.json antes de usar a impressão.")
        return default_config  # <- continua com default mesmo assim

    with open(config_path, 'r', encoding='utf-8') as f:
        return json.load(f)

config = carregar_config()

SENHA_PRINTER_NAME = config["SENHA_PRINTER_NAME"]
ETIQUETA_PRINTER_NAME = config["ETIQUETA_PRINTER_NAME"]

@app.get("/")
def home():
    return {"status": "Servidor rodando!"}

def imprimir_como_zebra_designer(senha: str, local: str):
    """Função para impressão no formato Zebra Designer 3 a partir do arquivo senha_atendimento.prn"""
    import os

    # Defina o encoding usado pelo ZebraDesigner (cp850 costuma funcionar bem)
    encoding = 'cp850'

    # Caminho base do template (suporta execução via PyInstaller)
    if getattr(sys, 'frozen', False):
        base_path = sys._MEIPASS
    else:
        base_path = os.path.dirname(os.path.abspath(__file__))

    template_path = os.path.join(base_path, 'print_files', 'senha_atendimento.prn')

    try:
        with open(template_path, 'r', encoding=encoding) as f:
            template = f.read()

        zpl_content = template.replace("{senha}", senha).replace("{local}", local)

        temp_file = os.path.join(os.environ['TEMP'], 'senha.prn')
        with open(temp_file, 'w', encoding=encoding) as f:
            f.write(zpl_content)

        os.system(f'copy /B "{temp_file}" "\\\\localhost\\{SENHA_PRINTER_NAME}"')
        logging.info(f"Senha {senha} impressa para {local}")

    except Exception as e:
        logging.error(f"Erro ao imprimir: {str(e)}")
        raise

    finally:
        if os.path.exists(temp_file):
            os.remove(temp_file)

def imprimir_etiqueta_zebra_designer(nome_do_paciente: str, numero_do_prontuario: str, data_entrada: str, data_nascimento: str, local: str, hora_entrada: str):
    import os

    # Defina o encoding compatível com ZebraDesigner
    # encoding = 'cp1252'
    encoding = 'cp850'
    
    # Caminho base para o arquivo .prn, adaptando para EXE empacotado
    if getattr(sys, 'frozen', False):
        base_path = sys._MEIPASS  # PyInstaller extraction temp folder
    else:
        base_path = os.path.dirname(os.path.abspath(__file__))
    
    template_path = os.path.join(base_path, 'print_files', 'etiqueta_identificacao.prn')

    # Ler template com encoding correto
    with open(template_path, 'r', encoding=encoding) as f:
        template = f.read()

    # Fazer os replaces no conteúdo do template
    zpl_content = template.replace("{nome_do_paciente}", nome_do_paciente)\
                          .replace("{numero_do_prontuario}", numero_do_prontuario)\
                          .replace("{data_entrada}", data_entrada)\
                          .replace("{data_nascimento}", data_nascimento)\
                          .replace("{local}", local)\
                          .replace("{hora_entrada}", hora_entrada)

    # Caminho temporário para salvar arquivo final
    temp_file = os.path.join(os.environ['TEMP'], 'etiqueta.prn')

    try:
        with open(temp_file, 'w', encoding=encoding) as f:
            f.write(zpl_content)

        # Comando para enviar o arquivo para a impressora
        os.system(f'copy /B "{temp_file}" "\\\\localhost\\{ETIQUETA_PRINTER_NAME}"')

        logging.info(f"Etiqueta {numero_do_prontuario} impressa as {data_entrada} | {hora_entrada} para {local}")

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
            "printer": ETIQUETA_PRINTER_NAME
        }
    
    except Exception as e:
        logging.error(f"Erro no endpoint /imprimir: {str(e)}")
        raise HTTPException(
            status_code=500,
            detail=f"Erro ao imprimir senha: {str(e)}"
        )

@app.post("/imprimir-etiqueta")
async def imprimir_senha(request: EtiquetaRequest):
    try:
        imprimir_etiqueta_zebra_designer(
            request.nome_do_paciente,
            request.numero_do_prontuario,
            request.data_entrada,
            request.data_nascimento,
            request.local,
            request.hora_entrada
        )
        
        return {
            "status": "success",
            "message": f"({request.data_entrada} {request.hora_entrada}) Etiqueta do prontuário {request.numero_do_prontuario} impressa.",
            "printer": ETIQUETA_PRINTER_NAME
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

@app.get("/teste-impressao-etiqueta")
async def teste_impressao():
    """Rota para teste com valores padrão"""
    try:
        imprimir_etiqueta_zebra_designer("Paciente de Teste da etiqueta", "123456-789", "15/05/2025", "19/02/1997", "Emergência", "10:00")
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
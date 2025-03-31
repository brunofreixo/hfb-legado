import time
import pyperclip
from reportlab.pdfgen import canvas
import win32print
import os

# Função para gerar um PDF formatado
def gerar_pdf(texto):
    pdf_path = "senha.pdf"
    c = canvas.Canvas(pdf_path)
    
    c.setFont("Helvetica-Bold", 36)
    c.drawCentredString(300, 700, "SENHA")
    c.setFont("Helvetica", 32)
    c.drawCentredString(300, 600, texto)
    c.setFont("Helvetica", 24)
    c.drawCentredString(300, 500, time.strftime("%H:%M:%S"))

    c.showPage()
    c.save()
    return pdf_path

# Função para abrir o PDF antes de imprimir
def visualizar_pdf(pdf_path):
    os.startfile(pdf_path)  # Abre o arquivo no visualizador padrão

# Função para monitorar o clipboard e gerar a senha
def monitorar_clipboard():
    ultima_senha = ""
    while True:
        texto = pyperclip.paste().strip()
        if texto and texto != ultima_senha:
            print(f"Senha gerada: {texto}")
            pdf_path = gerar_pdf(texto)  # Gera o PDF formatado
            visualizar_pdf(pdf_path)  # Abre o PDF antes de imprimir
            ultima_senha = texto
            time.sleep(5)

if __name__ == "__main__":
    print("Monitorando clipboard...")
    monitorar_clipboard()

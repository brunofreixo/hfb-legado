<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd"> 
<html xml:lang="pt-br" lang="pt-br" xmlns="http://www.w3.org/1999/xhtml"> 
<head> 
   <meta http-equiv="content-type" content="text/html; charset=utf-8" />
   <title>Upload</title>
</head>
<!-- #include file = "upload_funcoes.asp" -->
<%
erro = "nao"

hora = hour(Now)
minuto = minute(Now)
segundo = second(Now)

	if len(segundo) < 2 then
		segundo = "0" & segundo
	end if
	if len(minuto) < 2 then
		minuto = "0" & minuto
	end if
	if len(hora) < 2 then
		hora = "0" & hora
	end if

dia = day(Now)
mes = month(Now)
ano = year(Now)

   if len(dia) < 2 then
      dia = "0" & dia
   end if
   if len(mes) < 2 then
      mes = "0" & mes
   end if

horaH = hora & ":" & minuto
dataH = dia & "/" & mes & "/" & ano

' Chamando Funções, que fazem o Upload funcionar

byteCount = Request.TotalBytes

RequestBin = Request.BinaryRead(byteCount)

Set UploadRequest = CreateObject("Scripting.Dictionary")

BuildUploadRequest RequestBin

' Recuperando os Dados Digitados ----------------------
'codigo = UploadRequest.Item("codigo").Item("Value")
'tipo = UploadRequest.Item("tipo").Item("Value")
'competencia = UploadRequest.Item("competencia").Item("Value")
'response.write descricao & "<BR><BR>"

' Tipo de arquivo que esta sendo enviado
'tipo_FILE1 = UploadRequest.Item("FILE1").Item("ContentType")

' Caminho completo dos arquivos enviados
caminho_FILE1 = UploadRequest.Item("FILE1").Item("FileName")

'Nome dos arquivos enviados
nome_FILE1 = Right(caminho_FILE1,Len(caminho_FILE1)-InstrRev(caminho_FILE1,"\"))
'response.write "nome_FILE1: " & nome_FILE1 & "<br>"

' Conteudo binario dos arquivos enviados
FILE1 = UploadRequest.Item("FILE1").Item("Value") 

' pasta onde as imagens serao guardadas
'pasta = "C:\repositories\bruno.barreto\Github\HFBWeb_Movimenta\upload\"
pasta = Server.Mappath("upload/")

arrayext = split(nome_FILE1,".")
'response.write ubound(arrayext) & "<br>"
ext = arrayext(ubound(arrayext))
nome_FILE1 = "paciente_esus." & ext
nome_arq = "paciente_esus." & ext
'response.write nome_FILE1 & "<br>"

' Fazendo o Upload do arquivo selecionado

if FILE1 <> "" then

	Set ScriptObject = Server.CreateObject("Scripting.FileSystemObject")
	'response.write pasta & "\" & nome_FILE1
	Set MyFile = ScriptObject.CreateTextFile(pasta & "\" & nome_FILE1)

	For i = 1 to LenB(FILE1)

		MyFile.Write chr(AscB(MidB(FILE1,i,1)))

	Next

	MyFile.Close

end if


	response.write("<script>")
	response.write("window.alert ('Arquivo carregado com sucesso!');")
	response.write("window.location.href='paciente-checkesus.asp?arquivo=sim';")
	response.write("</script>")

%>
</body>
</html>
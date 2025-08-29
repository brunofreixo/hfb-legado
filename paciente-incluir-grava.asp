<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <link rel="stylesheet" href="dist/css/hfb.css">
  <title>HFB  WEB  | Prescrição Incluir</title>
</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    
<%
	abre_conexao()
	pega_data()
    
	responsavel_telefone = request.form("responsavel_telefone")
	nome = trim(request.form("nome"))
	nomesocial = request.form("nomesocial")
	nomesocial = trim(request.form("nomesocial"))
	sexo = request.form("sexo")
	etnia = request.form("etnia")
	cpf = request.form("cpf")
	cns = request.form("cns")
	telefone = request.form("telefone")
	nome_mae = request.form("nome_mae")
	responsavel = request.form("responsavel")
	data_nasc = request.form("data_nasc")
	endereco = request.form("rua")
	numero = request.form("nm")
	complemento = request.form("cp")
	bairro = request.form("br")
	cidade = request.form("cd")
	uf = request.form("uf")
	cep = request.form("cep")
	prontuario = request.form("prontuario")
	boletim = request.form("boletim")
	
	if boletim = "" Then
		erro = "sim"
		response.write "<script>"
		response.write "window.alert('Favor inserir o número do boletim!')"
		response.write "window.history.go(-1);"
		response.write "</script>"
	end if
	caracteristica = request.form("caracteristica")
	semidentificacao = request.form("semidentificacao")

	if cns = "" Then
	   cns = 0
	End if
	if cpf = "" Then
	   cpf = 0
	End if
	
	if erro <> "sim" then
		' Limpeza de dados
		cpf = Replace(cpf, ".", "")
		cns = Replace(cns, ".", "")
		cpf = Replace(cpf, "-", "")
		telefone = Replace(telefone, "(", "")
		telefone = Replace(telefone, ")", "")
		telefone = Replace(telefone, "-", "")
		telefone = Replace(telefone, " ", "")


		sqlstmt = "SELECT codigo FROM pacientes WHERE (prontuario <> 0 AND prontuario = " & prontuario & ")"
		set rsquery = conn.execute(sqlstmt)

		if rsquery.eof then

			sqlstmt = "INSERT INTO pacientes (" & _
			  "responsavel_telefone, sexo, nome, nome_social, cpf, cns, " & _
			  "telefone, etnia, responsavel, nome_mae, data_nasc, endereco, " & _
			  "numero, complemento, bairro, cidade, uf, cep, " & _
			  "prontuario, boletim, data_cadastro, hora_cadastro, " & _
			  "cod_usuario_cadastro" & _
			  ") VALUES (" & _
			  "'" & responsavel_telefone & "','" & sexo & "','" & nome & "', " & _
			  "'" & nomesocial & "','" & cpf & "', " & cns & ", " & _
			  "'" & telefone & "', '" & etnia & "','" & responsavel & "', " & _
			  "'" & nome_mae & "', '" & data_nasc & "', " & _
			  "'" & endereco & "', '" & numero & "', " & _
			  "'" & complemento & "', '" & bairro & "', " & _
			  "'" & cidade & "', '" & uf & "', '" & cep & "', " & _
			  "'" & prontuario & "', '" & boletim & "', " & _
			  "'" & wDataAtual & "','" & wHoraAtual & "', " & _
			  session("codigo") & ")"

			set rsquery = conn.execute(sqlstmt)

			if semidentificacao = "sim" then
				sqlstmt = "SELECT codigo FROM pacientes WHERE nome='" & nome & "'"
				'set rsquery = conn.execute(sqlstmt)

				prontuario = rsquery("codigo") & "SI"

				sqlstmt = "UPDATE pacientes SET prontuario='" & prontuario & "' WHERE codigo=" & rsquery("codigo")
				'set rsquery = conn.execute(sqlstmt)
				
			end if
			
			sqlstmt = "SELECT codigo FROM pacientes WHERE nome='" & nome & "' and prontuario='" & prontuario & "' and  boletim='" & boletim & "'"
			set rsquery = conn.execute(sqlstmt)

			sqlstmt = "INSERT INTO movimentacao_boletim (cod_paciente, boletim, data, hora, cod_usuario) VALUES (" & rsquery("codigo") & ", " & boletim & ", '" & wDataAtual & "', '" & wHoraAtual & "', " & Session("codigo") & ")"
			conn.Execute(sqlstmt)


			If requestFromAtendimento = False then
				AndGoTo "paciente.asp"
			else
				showAlertAndGoTo "Inserido com sucesso!", "atendimento.asp"
			end if
		else
			showAlertAndGoTo "Paciente já cadastrado!", "paciente.asp"
		end if
	end if

	fecha_conexao()
%>
</body>
</html>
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
    
	responsavel_telefone = request.form("responsavel_telefone")
	nome = request.form("nome")
	nomesocial = request.form("nomesocial")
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
	caracteristica = request.form("caracteristica")

	cpf = Replace(cpf, ".", "")
	cpf = Replace(cpf, "-", "")
	cns = Replace(cns, ".", "")
	telefone = Replace(telefone, "(", "")
	telefone = Replace(telefone, ")", "")
	telefone = Replace(telefone, "-", "")
	telefone = Replace(telefone, "", "")

	

	sqlstmt = "select codigo from pacientes where cpf ='"  & cpf & "'"
	'set rsquery = conn.execute(sqlstmt)


	'if rsquery.eof then
<<<<<<< Updated upstream
	sqlstmt = "insert into pacientes (nome, nome_social, cpf, cns, telefone, responsavel, nome_mae, data_nasc, endereco, numero, complemento, bairro, cidade, uf, cep, prontuario, boletim) values ('" & nome & "', '" & nomesocial & "','" & cpf & "', '" & cns & "', '" & telefone & "', '" & responsavel & "', '" & nome_mae & "', '" & data_nasc & "', '" & endereco & "', '" & numero & "', '" & complemento & "', '" & bairro & "', '" & cidade & "', '" & uf & "', '" & cep & "', '" & prontuario & "', '" & boletim & "')"
=======
	sqlstmt = "insert into pacientes (nome, nome_social, cpf, cns, telefone, responsavel, nome_mae, data_nasc, endereco, numero, complemento, bairro, cidade, uf, cep, prontuario, boletim, responsavel_telefone , caracteristica) values ('" & nome & "', '" & nomesocial & "','" & cpf & "', '" & cns & "', '" & telefone & "', '" & responsavel & "', '" & nome_mae & "', '" & data_nasc & "', '" & endereco & "', '" & numero & "', '" & complemento & "', '" & bairro & "', '" & cidade & "', '" & uf & "', '" & cep & "', '" & prontuario & "' , '" & boletim & "' , '" & responsavel_telefone & "', '" & caracteristica & "')"
>>>>>>> Stashed changes
		set rsquery = conn.execute(sqlstmt)
		
		showAlertAndGoTo "Inserido com sucesso!", "paciente.asp"
	'else

	'	showAlertAndGoTo "paciente já cadastrada!", "paciente.asp"

	'end if

fecha_conexao()
%>
</body>
</html>
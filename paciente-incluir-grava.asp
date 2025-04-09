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
	semidentificacao = request.form("semidentificacao")

	' Limpeza de dados
	cpf = Replace(cpf, ".", "")
	cpf = Replace(cpf, "-", "")
	telefone = Replace(telefone, "(", "")
	telefone = Replace(telefone, ")", "")
	telefone = Replace(telefone, "-", "")
	telefone = Replace(telefone, " ", "")

	' Tratamento do CNS
	if trim(cns) = "" then
		cnsSQL = "NULL"
	else
		cns = Replace(cns, ".", "")
		cnsSQL = "'" & cns & "'"
	end if

	sqlstmt = "SELECT codigo FROM pacientes WHERE prontuario = '" & prontuario & "' and nome='" & nome & "'"
	set rsquery = conn.execute(sqlstmt)

	if rsquery.eof then
		sqlstmt = "INSERT INTO pacientes (responsavel_telefone, nome, nome_social, cpf, cns, telefone, responsavel, nome_mae, data_nasc, endereco, numero, complemento, bairro, cidade, uf, cep, prontuario, boletim, data_cadastro, hora_cadastro, cod_usuario_cadastro) VALUES ('" & responsavel_telefone & "','" & nome & "', '" & nomesocial & "','" & cpf & "', " & cnsSQL & ", '" & telefone & "', '" & responsavel & "', '" & nome_mae & "', '" & data_nasc & "', '" & endereco & "', '" & numero & "', '" & complemento & "', '" & bairro & "', '" & cidade & "', '" & uf & "', '" & cep & "', '" & prontuario & "', '" & boletim & "','" & wDataAtual & "','" & wHoraAtual & "'," & session("codigo") & ")"
		set rsquery = conn.execute(sqlstmt)

		if semidentificacao = "sim" then
			sqlstmt = "SELECT codigo FROM pacientes WHERE nome='" & nome & "'"
			set rsquery = conn.execute(sqlstmt)

			prontuario = rsquery("codigo") & "SI"

			sqlstmt = "UPDATE pacientes SET prontuario='" & prontuario & "' WHERE codigo=" & rsquery("codigo")
			set rsquery = conn.execute(sqlstmt)
		end if
		
		showAlertAndGoTo "Inserido com sucesso!", "paciente.asp"
	else
		showAlertAndGoTo "Paciente já cadastrada!", "paciente.asp"
	end if

	fecha_conexao()
%>
</body>
</html>
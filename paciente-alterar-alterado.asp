<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Leito Incluir</title>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
	abre_conexao()

	responsavel_telefone = request.form("responsavel_telefone")	
	codigo = request.form("codigo")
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
	
<<<<<<< Updated upstream
		sqlstmt = "UPDATE pacientes SET caracteristica= '"& caracteristica &"', nome='" & nome & "', nome_social='" & nomesocial & "', prontuario="& prontuario &", cpf=" & cpf & ", cns=" & cns & ", data_nasc ='" & data_nasc  & "', responsavel ='" & responsavel & "',nome_mae='" & nome_mae & "', telefone='" & telefone & "', endereco ='" & endereco & "',numero="& numero &" , complemento='" & complemento & "' , bairro='" & bairro & "', cidade='" & cidade & "', uf='" & uf & "',cep='" & cep & "',boletim= '" & boletim & "' ,responsavel_telefone= '" & responsavel_telefone & "'  WHERE codigo= " & codigo 
=======
		sqlstmt = "UPDATE pacientes SET  caracteristica= '"& caracteristica &"', nome='" & nome & "', nome_social='" & nomesocial & "', prontuario="& prontuario &", cpf=" & cpf & ", cns=" & cns & ", data_nasc ='" & data_nasc  & "', responsavel ='" & responsavel & "',nome_mae='" & nome_mae & "', telefone='" & telefone & "', endereco ='" & endereco & "',numero="& numero &" , complemento='" & complemento & "' , bairro='" & bairro & "', cidade='" & cidade & "', uf='" & uf & "',cep='" & cep & "',boletim= '" & boletim & "' ,responsavel_telefone= '" & responsavel_telefone & "'  WHERE codigo= " & codigo 
>>>>>>> Stashed changes
		response.write sqlstmt & "<br>"
		set rsquery = conn.execute(sqlstmt)

		If Err.Number <> 0 Then
       		Response.Write "Erro: " & Err.Description
   		Else
			showAlertAndGoTo "Alterado com sucesso!", "paciente.asp"		
		End If

	fecha_conexao()
%>
</body>
</html>
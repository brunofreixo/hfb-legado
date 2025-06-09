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
pega_data()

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
teste = request.form("teste")


cpf = Replace(cpf, ".", "")
cpf = Replace(cpf, "-", "")
cns = Replace(cns, ".", "")
telefone = Replace(telefone, "(", "")
telefone = Replace(telefone, ")", "")
telefone = Replace(telefone, "-", "")


If Trim(cns) = "" Then
    cns_sql = "NULL"
Else
    cns_sql = "'" & cns & "'"
End If

if teste = "sim" then

	sqlstmt = "select boletim from movimentacao_boletim where boletim=" & boletim
	set rsquery = conn.execute(sqlstmt)
	
	if rsquery.eof then
		sqlstmt = "UPDATE pacientes SET boletim = " & boletim & " WHERE codigo = " & codigo
		conn.Execute(sqlstmt)

		sqlstmts = "INSERT INTO movimentacao_boletim (cod_paciente, boletim, data, hora, cod_usuario) VALUES (" & codigo & ", " & boletim & ", '" & wDataAtual & "', '" & wHoraAtual & "', " & Session("codigo") & ")"
		conn.Execute(sqlstmts)
	
		msg = "Boletim inserido com sucesso!"
		link = "paciente-alterar.asp?pid=" & codigo
	Else
		msg = "Número de boletim já está cadastrado!"
		link = "paciente-alterar.asp?pid=" & codigo
	end if
else

	sqlstmt = "UPDATE pacientes SET "
    if caracteristica <> "" Then
        sqlstmt = sqlstmt & " caracteristica='" & caracteristica & "', "
        set rsquery = conn.execute(sqlstmt)
    end if
    sqlstmt = sqlstmt & " nome='" & nome & "', nome_social='" & nomesocial & "', prontuario='" & prontuario & "', cpf='" & cpf & "', cns=" & cns_sql & ", data_nasc='" & data_nasc & "', responsavel='" & responsavel & "', nome_mae='" & nome_mae & "', telefone='" & telefone & "', endereco='" & endereco & "', numero=" & numero & ", complemento='" & complemento & "', bairro='" & bairro & "', cidade='" & cidade & "', uf='" & uf & "', cep='" & cep & "', boletim='" & boletim & "', responsavel_telefone='" & responsavel_telefone & "', data_cadastro='" & wDataAtual & "', hora_cadastro='" & wHoraAtual & "', cod_usuario_cadastro=" & session("codigo") & " WHERE codigo=" & codigo
    set rsquery = conn.execute(sqlstmt)

	msg = "Dados alterado com sucesso!"
	link = "paciente-alterar.asp?pid=" & codigo
End if


If Err.Number <> 0 Then
    Response.Write "Erro: " & Err.Description
Else
    showAlertAndGoTo msg, link
End If

fecha_conexao()
%>


</body>
</html>
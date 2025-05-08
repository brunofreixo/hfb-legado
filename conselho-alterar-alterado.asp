<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <title>HFB WEB | Conselho Alterar</title>
</head>
<body>
<%
  abre_conexao()

  codigo = Request.Form("codigo")
  nome = Replace(Request.Form("conselho"), "'", "''")
  sigla = Replace(Request.Form("sigla"), "'", "''")

  If codigo <> "" And nome <> "" Then
    sqlstmt = "UPDATE conselho SET nome = '" & nome & "', sigla = '" & sigla & "' WHERE codigo = " & codigo
    conn.Execute(sqlstmt)

    If Err.Number <> 0 Then
      Response.Write "Erro: " & Err.Description
    Else
      showAlertAndGoTo "Alterado com sucesso!", "conselho.asp"
    End If
  Else
    showAlertAndGoTo "Dados incompletos!", "conselho.asp"
  End If

  fecha_conexao()
%>
</body>
</html>

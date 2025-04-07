<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>

<!--#INCLUDE file="helpers/PageAuthorization.asp" -->
<!--#INCLUDE file="crud/db-atendimento-core.asp" -->
<!--#INCLUDE file="md5.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">
    <script src="plugins/jquery/jquery.min.js"></script>
  <title>HFB WEB | Movimentacao Incluir</title>
</head>
<% 
  cod_paciente = request.form("paciente") 
  nome_paciente = request.form("nome_paciente") 
%>

<!--
<script>
  $.ajax({
    url: "<%=configData("HttpEndpoint")%>/notify-new-patient",
    type: "POST",
    contentType: "application/json",
    data: JSON.stringify({
      patient: {
        id: <%= cod_paciente %>,
        name: "<%= nome_paciente %>",
        entrada: "<%= data_hora %>"
      }
    }),
    success: function(response) {
      console.log("Paciente notificado com sucesso:", response);
      window.location.href='atendimento-identificacao.asp';
    },
    error: function(xhr, status, error) {
      console.log("Erro na requisição:", error);
    }
  });
</script> -->

<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
  <%
    If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
      Dim data, codigo_fila_pai, codigo_paciente
      Set data = Server.CreateObject("Scripting.Dictionary")
      codigo_fila_pai = Request.Form("parent_id")
      codigo_paciente = Request.Form("paciente")

      If codigo_fila_pai = "" Then
          codigo_fila_pai = NULL
      End If

      data.Add "cod_atendimento", GerarID(codigo_paciente)
      data.add "cod_paciente", codigo_paciente
      data.add "data", PegarDataAtual() 
      data.add "hora", PegarHoraAtual() 
      data.add "cod_fila_atual", 1 'TODO: pegar do banco código da primeira fila
      data.add "status_na_fila", 1 'TODO: pegar do banco status da fila

      If Insert_Atendimento(data) Then 'TODO: Usar o sweetAlert para mensagem mais amigável.
                              ' verificar a abordagem do chatgpt para não precisar fazer redirect
          showAlertAndGoTo "Sucesso na inserção!", "atendimento-identificacao.asp"
      Else
          showAlertAndGoTo "Erro na inserção!", "atendimento-identificacao.asp"
      End If
    End If

    '   abre_conexao()
        
    '     sqlstmt = "insert into atendimento (cod_paciente, data_hora) values (" & cod_paciente & ", '" & data_hora & "')"
    '     response.write sqlstmt & "<br>"
    '     set rsquery = conn.execute(sqlstmt)

    ' fecha_conexao()
  %>
</body>
</html>
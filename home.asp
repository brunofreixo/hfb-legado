<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<%
Response.Expires = 0
Response.ExpiresAbsolute = Now() - 1
Response.AddHeader "pragma", "no-cache"
Response.AddHeader "cache-control", "no-cache"
Response.CacheControl = "no-cache"
%>
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | HOME</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css"> 
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- BS Stepper -->
  <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
  <%
  abre_conexao()
  %>
  <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->

    <div class="home-content-wrapper">
      <div class="background-farmacia-container">
        <img class="background-farmacia-img" src="dist/img/emergencia.jpg">
      </div>
    </div>

  <!--#INCLUDE file="footer.asp" -->
    <aside class="control-sidebar control-sidebar-dark"></aside>
</div>

<script src="plugins/jquery/jquery.min.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<script src="dist/js/common.js"></script>
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="dist/js/adminlte.min.js"></script>
<script>
  window.addEventListener("DOMContentLoaded", function() {
    showConfirmation({ 
      confirmText: "Ok", 
      cancelText: "Cancelar", 
      width: '600',
      confirmColor: "#28a745",
      title: "Aviso Importante (04 a 08 de Agosto)", 
      html: "Este aviso está sendo exibido para todos os funcionários procurarem o treinamento do sistema (HFBWEB) e assinarem a lista de confirmação.<br><br>\n\n" +
            "<strong>PROFISSIONAIS SEM TREINAMENTO:</strong> solicitar o treinamento na Secretaria da Emergência;<br><br>\n\n" +
            "<strong>PROFISSIONAIS COM TREINAMENTO, SEM ASSINATURA:</strong> dirijam-se à Secretaria da Emergência para efetuarem a assinatura;<br><br>\n\n" +
            "Caso já tenha assinado a lista de treinamento, não será necessário tomar nenhuma ação adicional.<br><br>\n\n" +
            "Agradecemos pela colaboração de todos.<br><br>\n\n" +
            "<strong>(TREINAMENTO SOMENTE DAS 08:00 ÀS 15:30 HORAS)</strong>",
    });
  });
</script>

<%
fecha_conexao()
%>
</body>
</html>
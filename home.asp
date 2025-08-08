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
<style>
.aviso-importante {
  position: absolute;
  top: 10%;
  left: 30%;
  width: 40%;
  background-color: white; /* Fundo branco semi-transparente */
  padding: 20px;
  border-radius: 8px;
  font-family: Arial, sans-serif;
  box-shadow: 0 0 10px rgba(0,0,0,0.2);
}
</style>
</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
  <%
  abre_conexao()
  %>
  <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->

<div class="home-content-wrapper" style="position: relative;">
  <div class="background-farmacia-container">
    <img class="background-farmacia-img" src="dist/img/emergencia.jpg" >
  </div>

  <div class="aviso-importante">
    <h3>Aviso Importante</h3>
    <p>Informamos que todos os usuários devem solicitar o treinamento do sistema (HFBWEB) e assinar a lista de confirmação disponível na Secretaria da Emergência.</p>

    <p><strong>PROFISSIONAIS SEM TREINAMENTO:</strong> solicitar o treinamento na Secretaria da Emergência;</p>

    <p><strong>PROFISSIONAIS COM TREINAMENTO MAS SEM ASSINATURA:</strong> Dirijam-se à Secretaria da Emergência para efetuarem a assinatura;</p>

    <p>Caso já tenha assinado a lista de treinamento, não será necessário tomar nenhuma ação adicional.</p>

    <p><strong>(TREINAMENTO DE SEGUNDA À SEXTA DAS 08:00 ÀS 15:30 HORAS)</strong></p>

    <p><em>Agradecemos pela colaboração de todos.</em></p>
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

<%
fecha_conexao()
%>
</body>
</html>
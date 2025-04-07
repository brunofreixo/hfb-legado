<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Alterar Usuários </title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- daterange picker -->
  <link rel="stylesheet" href="plugins/daterangepicker/daterangepicker.css">
  <!-- iCheck for checkboxes and radio inputs -->
  <link rel="stylesheet" href="plugins/icheck-bootstrap/icheck-bootstrap.min.css">
  <!-- Bootstrap Color Picker -->
  <link rel="stylesheet" href="plugins/bootstrap-colorpicker/css/bootstrap-colorpicker.min.css">
  <!-- Tempusdominus Bootstrap 4 -->
  <link rel="stylesheet" href="plugins/tempusdominus-bootstrap-4/css/tempusdominus-bootstrap-4.min.css">
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
  <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
  <!-- Bootstrap4 Duallistbox -->
  <link rel="stylesheet" href="plugins/bootstrap4-duallistbox/bootstrap-duallistbox.min.css">
  <!-- BS Stepper -->
  <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
  <!-- dropzonejs -->
  <link rel="stylesheet" href="plugins/dropzone/min/dropzone.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">


  
<script language="JavaScript">

function lancarUsuario() 
{
	if(confirm(' Deseja Finalizar?'))
		document.form.action = "usuario-alterar-alterado.asp";
	else
		return false;
}
</script>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
    <%
    abre_conexao()

    sqlstmt = "select * from usuarios where codigo=" & request("pid")
    set rsquery = conn.execute(sqlstmt)
    %>
    <!--#INCLUDE file="nav.asp" -->
    <!--#INCLUDE file="aside.asp" -->

    <div class="content-wrapper">
        <!-- Content Header (Page header) -->
        <section class="content-header">
          <div class="container-fluid">
            <div class="row mb-3">
              <div class="col-sm-6">
                <h1>Alterar Usuários</h1>
              </div>
            </div>
      
            <div class="row">
              <div class="col-12">
                <div class="card card-success">
                    <div class="card-header">
                        <h3 class="card-title">Alteração</h3>
                    </div>
                    <div class="card-body">
                        <form name="form" method="post">
                            <input type="hidden" name="codigo" value="<%response.write request("pid")%>">
                            
                            <div class="row g-3">
                                <div class="col-md-5">
                                    <label for="nome">Nome</label>
                                    <input type="text" id="nome" class="rcbfocus form-control" placeholder="Digite seu nome" name="nome" value="<%response.write rsquery("nome")%>"/>
                                </div>
                                <div class="col-md-2">
                                    <label for="cpf">CPF</label>
                                    <input type="text" id="cpf" class="rcbfocus form-control" name="cpf" placeholder="XXX.XXX.XXX-XX" oninput="formatarCPF(this)" value="<%response.write FormatCPF(rsquery("cpf"))%>">
                                </div>
                                <div class="col-md-2">
                                    <label for="coren">COREM</label>
                                    <input type="text" id="coren" class="rcbfocus form-control" placeholder="Digite seu COREM" name="coren" oninput="formatarCOREN(this)" value="<%response.write FormatCOREN(rsquery("coren"))%>"/>
                                </div>
                                <div class="col-md-2">
                                    <label for="crm">CRM</label>
                                    <input type="text" id="crm" class="rcbfocus form-control" placeholder="Digite seu CRM" name="crm" oninput="formatarCRM(this)" value="<%response.write FormatCRM(rsquery("crm"))%>"/>
                                </div>
                            </div>
                            
                            <div class="row g-3 mt-2">
                                <div class="col-md-4">
                                    <label for="usuario">Usuário</label>
                                    <input type="text" id="usuario" class="rcbfocus form-control" placeholder="Digite seu usuário" name="usuario" value="<%response.write rsquery("usuario")%>"/>
                                </div>
                                <div class="col-md-4">
                                    <label for="email">Email</label>
                                    <input type="text" id="email" class="rcbfocus form-control" placeholder="Digite seu email" name="email" value="<%response.write rsquery("email")%>"/>
                                </div>
                                <div class="col-md-2">
                                    <label for="senha">Nova Senha</label>
                                    <input type="password" id="senha" class="rcbfocus form-control" placeholder="Digite sua senha" name="senha"/>
                                </div>
                                <div class="col-md-2">
                                    <label for="senhanova">Confirme Senha</label>
                                    <input type="password" id="senhanova" class="rcbfocus form-control" placeholder="Confirme sua senha" name="senhanova"/>
                                </div>
                            </div>
                            <div class="row g-3 mt-2">
                                <div class="col-md-2">
                                    <label for="perfil">Perfil</label>
                                        <select class="form-control" name="cod_perfil">
                                        <option value="0"></option>
                                        <%
                                        sqlstmt = "select * from usuario_perfil"
                                        set rsquery1 = conn.execute(sqlstmt)

                                        while not rsquery1.eof
                                        %>
                                         <option <% if rsquery("codigo_perfil") = rsquery1("codigo")  then response.write "selected" end if%> value="<%response.write rsquery1("codigo")%>"><%response.write rsquery1("perfil")%></option>
                                        <%
                                        rsquery1.movenext
                                        wend
                                        %>
                                    </select>
                                </div>
                                <div style="top:30px;" class="col-md-3  ">
                                    <input type="checkbox" id="adm" name="adm" <% if rsquery("adm") = "S" then response.Write "checked" end if %> />
                                    <label for="adm" class="ms-2">Administrador</label>
                                </div>
                            </div>
                            <div class="row mt-3">
                                <div class="col-md-12" align="right">
                                    <button onclick="lancarUsuario();" class="btn btn-info">Alterar</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </section>
      </div>
      

    <!--#INCLUDE file="footer.asp" -->

  <aside class="control-sidebar control-sidebar-dark"></aside>

</div>


<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- Bootstrap4 Duallistbox -->
<script src="plugins/bootstrap4-duallistbox/jquery.bootstrap-duallistbox.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>
<script src="plugins/inputmask/jquery.inputmask.min.js"></script>
<!-- date-range-picker -->
<script src="plugins/daterangepicker/daterangepicker.js"></script>
<!-- bootstrap color picker -->
<script src="plugins/bootstrap-colorpicker/js/bootstrap-colorpicker.min.js"></script>
<!-- Tempusdominus Bootstrap 4 -->
<script src="plugins/tempusdominus-bootstrap-4/js/tempusdominus-bootstrap-4.min.js"></script>
<!-- Bootstrap Switch -->
<script src="plugins/bootstrap-switch/js/bootstrap-switch.min.js"></script>
<!-- BS-Stepper -->
<script src="plugins/bs-stepper/js/bs-stepper.min.js"></script>
<!-- dropzonejs -->
<script src="plugins/dropzone/min/dropzone.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<!-- Custom HFB/GHC team specific script -->
<script src="js/script.js"></script>
<!-- Page specific script -->
<script>
  $(function () {
    //Initialize Select2 Elements
    $('.select2').select2()

    //Initialize Select2 Elements
    $('.select2bs4').select2({
      theme: 'bootstrap4'
    })

  })

</script>

<script>
  function formatarCPF(campo) {
    // Remove todos os caracteres não numéricos
    let cpf = campo.value.replace(/\D/g, "");

    // Limita o CPF a 11 dígitos
    if (cpf.length > 11) {
        cpf = cpf.substring(0, 11);
    }

    // Formata o CPF (XXX.XXX.XXX-XX)
    if (cpf.length > 9) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3, 6) + "." + cpf.substring(6, 9) + "." + cpf.substring(9, 11);
    } else if (cpf.length > 6) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3, 6) + "." + cpf.substring(6);
    } else if (cpf.length > 3) {
        cpf = cpf.substring(0, 3) + "." + cpf.substring(3);
    }

    // Atualiza o valor do campo
    campo.value = cpf;

    // Valida se o CPF está completo
    if (cpf.length === 14) { // 11 dígitos + 3 pontos + 1 hífen
        document.getElementById("erroCPF").textContent = ""; // Limpa a mensagem de erro
    } else {
        document.getElementById("erroCPF").textContent = "CPF inválido. Digite 11 dígitos.";
    }
}
</script>
<script>
  function formatarCOREN(campo) {
      // Remove caracteres não alfanuméricos
      let coren = campo.value.replace(/[^a-zA-Z0-9]/g, "");

      // Garante que os dois primeiros caracteres sejam letras (UF)
      let uf = coren.substring(0, 2).toUpperCase().replace(/[^A-Z]/g, "");

      // Garante que a parte numérica tenha no máximo 6 dígitos
      let numero = coren.substring(2).replace(/\D/g, "").substring(0, 6);

      // Garante que os últimos caracteres sejam letras (categoria)
      let categoria = coren.substring(8).toUpperCase().replace(/[^A-Z]/g, "").substring(0, 3);

      // Monta a string formatada
      let corenFormatado = uf;
      if (numero.length > 0) corenFormatado += "-" + numero;
      if (categoria.length > 0) corenFormatado += "-" + categoria;

      // Atualiza o valor do campo
      campo.value = corenFormatado;

      // Validação: COREN deve ter exatamente o formato esperado (UF-123456-CAT)
      if (corenFormatado.length === 13) {
          document.getElementById("erroCOREN").textContent = ""; // Limpa erro
      } else {
          document.getElementById("erroCOREN").textContent = "COREN inválido. Formato: UF-123456-CAT";
      }
  }
</script>

<script>
  function formatarCRM(campo) {
      // Remove todos os caracteres não alfanuméricos
      let crm = campo.value.replace(/[^a-zA-Z0-9]/g, "");

      // Separa a parte numérica (até 6 dígitos) e a UF (2 letras)
      let numero = crm.substring(0, 6).replace(/\D/g, ""); // Apenas números
      let uf = crm.substring(6, 8).toUpperCase().replace(/[^A-Z]/g, ""); // Apenas letras

      // Monta o CRM formatado
      let crmFormatado = numero;
      if (uf.length > 0) crmFormatado += "-" + uf;

      // Atualiza o valor do campo
      campo.value = crmFormatado;

      // Validação: CRM deve ter de 4 a 6 dígitos + UF
      if (numero.length >= 4 && numero.length <= 6 && uf.length === 2) {
          document.getElementById("erroCRM").textContent = ""; // Limpa erro
      } else {
          document.getElementById("erroCRM").textContent = "CRM inválido. Formato: 123456-UF";
      }
  }
</script>
<%
    Function FormatCPF(cpf)
       
        If Len(cpf) = 11 Then
           FormatCPF = Mid(cpf, 1, 3) & "." & Mid(cpf, 4, 3) & "." & Mid(cpf, 7, 3) & "-" & Mid(cpf, 10, 2)
        Else
           FormatCPF = cpf
        End If
    End Function

    Function FormatCRM(crm)
                
         If Len(crm) = 8 Then
            FormatCRM = Mid(crm, 1, 6) & "-" & Mid(crm, 7, 8) 
         Else
            FormatCRM = crm
         End If
    End Function  

    Function FormatCOREN(coren)
                
          If Len(coren) = 11 Then
              Formatcoren = Mid(coren, 1, 2) & "-" & Mid(coren, 3, 8) & "-" & Mid(coren, 9, 11) 
          Else
              Formatcoren = coren
          End If
    End Function  
                  
%>
<%
fecha_conexao()
%>
</body>
</html>
<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Recurso Alterar</title>

    <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- Select2 -->
  <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
  <link rel="stylesheet" href="plugins/select2-bootstrap4-theme/select2-bootstrap4.min.css">
  <!-- BS Stepper -->
  <link rel="stylesheet" href="plugins/bs-stepper/css/bs-stepper.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
	<link rel="stylesheet" href="dist/css/hfb.css">
    <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">

  <script language="JavaScript">
    function alterarRecurso() 
    {
      if(confirm('Deseja finalizar essa operação?'))
        document.form.action = "recurso-alterar-alterado.asp";
		document.form.submit(); // envie o formulário manualmente
    }
  </script>


</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
  <%
  abre_conexao()
  
	sqlstmt = "SELECT codigo, pagina, recurso, descricao FROM recursos "
	sqlstmt = sqlstmt & " WHERE codigo=" & request("pid")
	set rsquery = conn.execute(sqlstmt)
  %>
  <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->

  <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1>Alterar Recursos </h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
				<li class="breadcrumb-item">Home</li>
				<li class="breadcrumb-item active">Recusos</li>
				<li class="breadcrumb-item active">Alteração</li>
            </ol>
          </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

    <!-- Main content -->
    <section class="content">
      <div class="container-fluid">
        <div class="card card-success">
          <div class="card-header">
            <h3 class="card-title">Alteração</h3>
          </div>
          <!-- /.card-header -->
          <div class="card-body">
            <form name="form" method="post">
				<input type="hidden" name="codigo" value="<%response.write rsquery("codigo")%>">
				<div class="col-md-12 colum">
					<div class="row">
						<div class="col-md-9">
							<div class="row">
								<div class="col-md-6">
									<label>Página</label>
									<select name="pagina" class="rcbfocus form-control" required>
										<option value="">-- Selecione a página --</option>
										<%
										' Caminho da pasta onde o arquivo .ASP está
										path = Server.MapPath(".")

										' Cria o objeto FileSystemObject
										Set fso = Server.CreateObject("Scripting.FileSystemObject")
										Set folder = fso.GetFolder(path)

										' Loop pelos arquivos
										For Each file In folder.Files
											If LCase(Right(file.Name, 4)) = ".asp" Then
										%>
											<option value="<%response.write file.Name%>" <%if rsquery("pagina") = file.Name then response.write "selected" end if%>><%response.write file.Name%></option>
										<%
											End If
										Next

										' Limpeza
										Set folder = Nothing
										Set fso = Nothing
										%>
									</select>
								</div>
								<div class="col-md-6">
									<label>Recurso</label>
									<input type="text" class="rcbfocus form-control" placeholder="Nome do recurso" name="recurso" required oninput="this.value = filtrarTexto(this.value)" value="<%response.write rsquery("recurso")%>">
								</div>
								<div class="col-md-12">
									<label>Descrição</label>
									<textarea class="rcbfocus form-control" name="descricao" placeholder="Informe um descritivo sobre o recurso" rows="5"><%response.write rsquery("descricao")%></textarea>
								</div>
							</div>
						</div>
						<div class="col-md-3">
							<label for="perfilSelect">Perfis</label>
							<select name="perfil" id="perfilSelect" multiple class="form-control select2">
								<%
								sqlstmt1 = "SELECT P.codigo, P.nome, "
								sqlstmt1 = sqlstmt1 & " CASE WHEN EXISTS (SELECT 1 FROM recurso_permissao RP WHERE RP.codigo_perfil = P.codigo AND RP.codigo_recurso = " & rsquery("codigo") & ") THEN 'S' ELSE 'N' END AS possui_recurso "
								sqlstmt1 = sqlstmt1 & " FROM perfil P "
								sqlstmt1 = sqlstmt1 & " ORDER BY P.nome "
								set rsquery1 = conn.execute(sqlstmt1)
								'response.write sqlstmt1
								while not rsquery1.eof
								%>
									<option value="<%response.write rsquery1("codigo")%>" <%if rsquery1("possui_recurso") = "S" then response.write "selected" end if%>><%response.write rsquery1("nome")%></option>
								<%
									rsquery1.movenext
								wend
								%>
							</select>
						</div>
						<div class="col-md-12" align="center">
							<button type="button" onclick="alterarRecurso();" class="btn btn-info">Alterar</button>
						</div>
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
<!-- ./wrapper -->

<!-- jQuery -->
<script src="plugins/jquery/jquery.min.js"></script>
<!-- Bootstrap 4 -->
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<!-- Select2 -->
<script src="plugins/select2/js/select2.full.min.js"></script>
<!-- InputMask -->
<script src="plugins/moment/moment.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>

<!-- JavaScript para marcar/desmarcar todos -->
<script>
$(document).ready(function() {
    $('#perfilSelect').select2({
        placeholder: 'Selecione os perfis',
        allowClear: true
    });
});

//NÃO ACEITAR CARACTER ESPECIAL
function filtrarTexto(valor) {
    // Permite letras, números, espaços e hífen
    return valor.replace(/[^a-zA-Z0-9 \-]/g, '').toLowerCase();
}
</script>

<%
fecha_conexao()
%>
</body>
</html>
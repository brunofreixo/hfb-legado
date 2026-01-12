<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="anti-cache.asp" -->
<!--#INCLUDE file="environment.asp" -->
<!DOCTYPE HTML>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>HFB WEB | Retirar Desfecho</title>

    <!-- Google Font: Source Sans Pro -->
	<link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
	<!-- Font Awesome -->
	<link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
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

<script>
async function apagarDesfecho() {
    const form = document.forms['boletim'];
    const tipos = form.elements['tipo'];

    // Validação "pelo menos um marcado"
    let algumMarcado = false;
    for (let chk of tipos) {
        if (chk.checked) {
            algumMarcado = true;
            break;
        }
    }

    // Define ou limpa a mensagem de erro no primeiro checkbox
    if (!algumMarcado) {
        tipos[0].setCustomValidity("Selecione pelo menos um tipo");
    } else {
        tipos[0].setCustomValidity("");
    }

    // Agora roda a validação HTML5 normal
    if (!form.checkValidity()) {
        form.reportValidity(); 
        return; 
    }

    // Verifica se CryptoJS está disponível
    if (typeof CryptoJS === 'undefined') {
        alert('Biblioteca CryptoJS não carregada');
        return;
    }

    // Valores para mensagem
    const boletimValor = form.elements['boletim'].value;
    const tiposSelecionados = [...tipos].filter(chk => chk.checked).map(chk => chk.value);
    const tipoTexto = tiposSelecionados.join(" e ").toUpperCase();

    // Confirmação
    const result = await Swal.fire({
        title: 'CONFIRMAÇÃO',
        html: `Deseja realmente apagar <b>${tipoTexto}</b> do<br>Boletim <b>${boletimValor}</b>?<br><br>Essa operação é <b>irreversível</b>.`,
        icon: 'warning',
        showCancelButton: true,
        confirmButtonText: 'OK',
        cancelButtonText: 'Cancelar',
        confirmButtonColor: '#28a745',
        cancelButtonColor: '#d33',
        width: '500px'
    });
    
    if (!result.isConfirmed) {
        return;
    }
    
    // Gera hash SHA-256 da senha
    const senha = form.elements['senha'].value;
    const passwordHash = CryptoJS.SHA256(senha).toString();
    
    // Cria campo hidden para enviar o hash
    let hiddenField = document.getElementById('passwordHash');
    if (!hiddenField) {
        hiddenField = document.createElement('input');
        hiddenField.type = 'hidden';
        hiddenField.id = 'passwordHash';
        hiddenField.name = 'passwordHash';
        form.appendChild(hiddenField);
    }
    hiddenField.value = passwordHash;
    
    // Submete formulário
    form.action = "retirar-desfecho-movimentacao.asp"; 
    form.submit();
}
</script>

</head>
<body class="<%response.Write(environment)%> hold-transition sidebar-mini layout-fixed">
<div class="wrapper">
  <%
  if session("usuario") <> "pericles.pilger" and session("usuario") <> "andre.barros" and session("usuario") <> "andre.santos" and session("usuario") <> "veronica.costa" and session("usuario") <> "bruno.barreto" and session("usuario") <> "adriana.barbosa" then
	response.redirect "home.asp"
  end if
  abre_conexao()
  pega_data()
  
	if request.form("boletim") <> "" then

		' Valida senha via API Node.js (BCrypt)
		Dim xhr, jsonBody, responseText, passwordHash
		passwordHash = request.form("passwordHash")
		
		If passwordHash = "" Then
			erro = "sim"
		Else
			Set xhr = Server.CreateObject("MSXML2.ServerXMLHTTP.6.0")
			jsonBody = "{""usuario"":""" & session("usuario") & """,""passwordHash"":""" & passwordHash & """}"
			
			xhr.open "POST", "<%= configData("HttpEndpoint") %>api/usuario/auth/validate", False
			xhr.setRequestHeader "Content-Type", "application/json"
			
			On Error Resume Next
			xhr.send jsonBody
			
			If Err.Number <> 0 Then
				erro = "sim"
			Else
				responseText = xhr.responseText
				
				' Verifica se a validação foi bem-sucedida
				If InStr(responseText, """valid"":true") > 0 Then
					' Senha válida - executa operações
			if instr(request.form("tipo"),"desfecho") > 0 then
			
				desfecho = "sim"
		
				sqlstmt = "update movimentacoes set data_saida = null, hora_saida = null, cod_cid_saida=null, cod_usuario_aih=null , data_aih=null, hora_aih=null, aih=null, desfecho=null, cod_saida=null where boletim=" & request.form("boletim")
				'response.write "SQL: " & sqlstmt
				set rsquery = conn.execute(sqlstmt)
				
				sqlstmt = "select codigo from movimentacoes where boletim=" & request.form("boletim")
				set rsquery = conn.execute(sqlstmt)
				
				if not rsquery.eof then
				
					sqlstmt = "INSERT INTO zera_desfecho (boletim, data, hora, cod_usuario, tipo, observacao) VALUES ('" & request.form("boletim") & "', '" & wDataAtual & "', '" & wHoraAtual & "', " & session("codigo") & ", 'DESFECHO', '" & request.form("observacao") & "')"
					set rsquery = conn.execute(sqlstmt)
				
				else
					
					desfecho = "não"
				
				end if
	
			end if
			if instr(request.form("tipo"),"saida") > 0 then
			
				saida = "sim"
			
				sqlstmt = "update movimentacoes set data_fim = null, hora_fim = null, cod_movimentacao=null, leito_saida=null,obs_movimentacao=null,cod_usuario_fim_log=null where boletim=" & request.form("boletim")
				'response.write "SQL: " & sqlstmt
				set rsquery = conn.execute(sqlstmt)
				
				sqlstmt = "select codigo from movimentacoes where boletim=" & request.form("boletim")
				set rsquery = conn.execute(sqlstmt)
				
				if not rsquery.eof then
				
					sqlstmt = "INSERT INTO zera_desfecho (boletim, data, hora, cod_usuario, tipo, observacao) VALUES ('" & request.form("boletim") & "', '" & wDataAtual & "', '" & wHoraAtual & "', " & session("codigo") & ", 'SAÍDA', '" & request.form("observacao") & "')"
					set rsquery = conn.execute(sqlstmt)
					
				else
					
					saida = "não"
				
				end if
		
			end if
		End If ' Senha válida
	End If ' Erro API
	On Error Goto 0
	End If ' passwordHash vazio
	end if ' boletim != ""
  %>
  <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->

  <div class="content-wrapper">
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1>Apagar desfecho/saída (movimentação)</h1>
          </div>
          <div class="col-sm-6">
            <ol class="breadcrumb float-sm-right">
				<li class="breadcrumb-item">Home</li>
				<li class="breadcrumb-item active">Apagar</li>
            </ol>
          </div>
        </div>
      </div>
    </section>

    <!-- Main content -->
    <section class="content">
		<div class="container-fluid">
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Apagar informações</h3>
				</div>
				<div class="card-body">
					<form name="boletim" method="post">
						<div class="row">
							<div class="col-md-3">
      					      <input type="number" class="rcbfocus form-control" name="boletim" placeholder="Digite o Boletim" required>
							</div>
							<div class="col-md-3">
      					      <input type="password" class="rcbfocus form-control" name="senha" placeholder="Digite sua senha para confirmar" required>
							</div>
							<div class="col-md-3">
								<div class="custom-control custom-checkbox">
								  <input class="custom-control-input" type="checkbox" id="customRadio1" name="tipo" value="desfecho">
								  <label for="customRadio1" class="custom-control-label">Desfecho</label>
								</div>
								<div class="custom-control custom-checkbox">
								  <input class="custom-control-input" type="checkbox" id="customRadio2" name="tipo" value="saida">
								  <label for="customRadio2" class="custom-control-label">Saída (movimentação)</label>
								</div>
							</div>
							<div class="col-md-3" align="right">
								<button type="button" onclick="apagarDesfecho();" class="btn btn-info">Apagar</button>
							</div>
							<div class="col-md-12">
								<textarea name="observacao" class="rcbfocus form-control" placeholder="Informe a observação para reabertura do boletim" required></textarea>
							</div>
						</div>
					</form>
				</div>
				<div class="card-body">
					<div class="row">
						<div class="col-md-4">
							<%
							if erro = "sim" then
							%>
							<div class="alert alert-danger alert-dismissible">
							  <h5><i class="icon fas fa-ban"></i> Senha digitada incorreta!!!</h5>
							  <%response.write wDataAtual & " " & wHoraAtual%>
							</div>
							<%
							else
								if desfecho = "sim" then
								%>
								<div class="alert alert-success alert-dismissible">
									<h5><i class="icon fas fa-check"></i>Desfecho apagado do boletim <b><%=request.form("boletim")%></b>!</h5>
									<%response.write wDataAtual & " " & wHoraAtual%>
								</div>
								<%
								else
									if desfecho = "não" then
									%>
										<div class="alert alert-warning alert-dismissible">
											<h5><i class="icon fas fa-exclamation-triangle"></i>Desfecho não efetuado.</h5>
											Não existe o boletim <b><%=request.form("boletim")%></b>!<br>
											<%response.write wDataAtual & " " & wHoraAtual%>
										</div>
									<%
									end if
								end if
								if saida = "sim" then
								%>
								<div class="alert alert-success alert-dismissible">
									<h5><i class="icon fas fa-check"></i>Saída apagada do boletim <b><%=request.form("boletim")%></b>!</h5>
									<%response.write wDataAtual & " " & wHoraAtual%>
								</div>
								<%
								else
									if saida = "não" then
									%>
										<div class="alert alert-warning alert-dismissible">
											<h5><i class="icon fas fa-exclamation-triangle"></i>Saída não efetuada.</h5>
											Não existe o boletim <b><%=request.form("boletim")%></b>!<br>
											<%response.write wDataAtual & " " & wHoraAtual%>
										</div>
									<%
									end if
								end if
							end if
							%>
						</div>
					</div>
				</div>
			</div>
			<div class="card card-success">
				<div class="card-header">
					<h3 class="card-title">Histórico</h3>
				</div>
				<div class="card-body">
					<div class="row">
						<div class="col-md-12">
							<table id="example1" class="table table-bordered table-striped">
								<thead>
									<tr>
										<th>Data</th>
										<th>Hora</th>
										<th>Boletim</th>
										<th>Tipo</th>
										<th>Usuário</th>
										<th>Observação</th>
									</tr>
								</thead>
								<tbody>
								<%
								sqlstmt = "select ZD.*, U.nome from zera_desfecho ZD LEFT JOIN usuarios U ON ZD.cod_usuario=U.codigo"
								set rsquery = conn.execute(sqlstmt)
								
								while not rsquery.eof
								%>
									<tr>
										<td><%response.write mid(rsquery("data"),7,4)&"-"&mid(rsquery("data"),4,2)&"-"&mid(rsquery("data"),1,2)%></td>
										<td><%response.write rsquery("hora")%></td>
										<td><%response.write rsquery("boletim")%></td>
										<td><%response.write rsquery("tipo")%></td>
										<td><%response.write rsquery("nome")%></td>
										<td><%response.write rsquery("observacao")%></td>
									</tr>
								<%
								rsquery.movenext
								wend
								%>
								</tbody>
							</table>
						</div>
					</div>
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
<!-- DataTables  & Plugins -->
<script src="plugins/datatables/jquery.dataTables.min.js"></script>
<script src="plugins/datatables-fixedcolumns/js/dataTables.fixedColumns.min.js"></script>
<script src="plugins/datatables-bs4/js/dataTables.bootstrap4.min.js"></script>
<script src="plugins/datatables-responsive/js/dataTables.responsive.min.js"></script>
<script src="plugins/datatables-responsive/js/responsive.bootstrap4.min.js"></script>
<script src="plugins/datatables-buttons/js/dataTables.buttons.min.js"></script>
<script src="plugins/datatables-buttons/js/buttons.bootstrap4.min.js"></script>
<script src="plugins/jszip/jszip.min.js"></script>
<script src="plugins/pdfmake/pdfmake.min.js"></script>
<script src="plugins/pdfmake/vfs_fonts.js"></script>
<script src="plugins/datatables-buttons/js/buttons.html5.min.js"></script>
<script src="plugins/datatables-buttons/js/buttons.print.min.js"></script>
<script src="plugins/datatables-buttons/js/buttons.colVis.min.js"></script>
<!-- AdminLTE App -->
<script src="dist/js/adminlte.min.js"></script>
<!-- CryptoJS para SHA-256 -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/crypto-js/4.2.0/crypto-js.min.js"></script>

<script>
  $(function () {
    var table = $("#example1")
    .DataTable({
      "columnDefs":[
        {
        targets: 0,
              render: function(data, type, row) {
            if (type === 'display' || type === 'filter') {
                var parts = data.split('-');
                return parts[2] + '/' + parts[1] + '/' + parts[0];
            }
          return data; 
          }
        },
    ],
      "responsive": true, "lengthChange": false, "autoWidth": false,
      "buttons": ["excel", "pdf", "print"],
	  "order": [[0, "desc"], [1, "desc"]],
    })
    .buttons()
    .container()
    .appendTo('#example1_wrapper .col-md-6:eq(0)');
    
    $('#example1 tfoot th')
    .each(function (i) 
    {
        var el = $(this);
        
        var title = $('#example1 thead th')
            .eq($(this).index())
            .text();
        
        var filtrable = el.attr('filtrable') === "true";
        
        if(filtrable)
        {
          $(this).html(
            '<input type="text" placeholder="aaa ' + title + '" data-index="' + i + '" />'
          );
        }
    });

    console.log($('#example1 tfoot input'));

    $('#example1_wrapper').on('keyup', 'tfoot input', function () {

      $("#example1").DataTable()
        .column($(this).data('index'))
        .search(this.value)
        .draw();
    });

  });
</script>
<script src="dist/js/common.js"></script>
<script src="plugins/sweetalert2/sweetalert2.all.min.js"></script>
<link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
<script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>

<%
fecha_conexao()
%>
</body>
</html>
<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Paciente</title>

  <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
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

  <!-- Content Wrapper. Contains page content -->
  <div class="content-wrapper">
    <!-- Content Header (Page header) -->
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-9">
            <h1>Pacientes</h1>
          </div>
          <div class="col-sm-3">
            <ol class="breadcrumb float-sm-right">
              <li class="breadcrumb-item">Home</li>
              <li class="breadcrumb-item active">Pacientes</li>
            </ol>
          </div>
		  <div class="col-sm-12" align="right">
			<form action="paciente-incluir.asp" method="post">
				<button type="submit" class="btn btn-info">Incluir</button>
			</form>
		  </div>
        </div>
      </div><!-- /.container-fluid -->
    </section>

    <!-- Main content -->
    <section class="content">
      <div class="container-fluid">
        <div class="row">
          <div class="col-12">

            <div class="card">
              <div class="card card-success">

              <div class="card-header">
                <h3 class="card-title">Pacientes</h3>
              </div>
              <!-- /.card-header -->

              <%
                  ' Função para formatar o telefone
                  Function formata(telefone)
                  
                  telefone = Replace(telefone, " ", "")

                      ' Verifica se o telefone tem o formato correto (contando os números)
                      If Len(telefone) = 11 Then
                          ' Formata o telefone como (DDD) XXXXX-XXXX
                          formata = "(" & Mid(telefone, 1, 2) & ") " & Mid(telefone, 3, 5) & "-" & Mid(telefone, 8, 4)
                      ElseIf Len(telefone) = 10 Then
                          ' Formata o telefone como (DDD) XXXX-XXXX
                          formata = "(" & Mid(telefone, 1, 2) & ") " & Mid(telefone, 3, 4) & "-" & Mid(telefone, 7, 4)
                      Else
                          ' Caso o número de telefone não tenha o formato esperado, retorna o telefone sem formatação
                          formata = telefone
                      End If
                  End Function

                  ' Função para formatar o CPF
                  Function FormatCPF(cpf)
                      cpf = Replace(cpf, ".", "")
                      cpf = Replace(cpf, "-", "")
                      If Len(cpf) = 11 Then
                          FormatCPF = Mid(cpf, 1, 3) & "." & Mid(cpf, 4, 3) & "." & Mid(cpf, 7, 3) & "-" & Mid(cpf, 10, 2)
                      Else
                          FormatCPF = cpf
                      End If
                  End Function
                  
                  ' Função para formatar o CNS
                  Function FormatCNS(cns)
                      cns = Replace(cns, ". ", "")
                      If Len(cns) = 15 Then
                          FormatCNS = Mid(cns, 1, 4) & "." & Mid(cns, 5, 4) & "." & Mid(cns, 9, 5) & "." & Mid(cns, 14, 2)
                      Else
                          FormatCNS = cns
                      End If
                  End Function
                  %>

              <div class="card-body">
                <table id="example1" class="table table-bordered table-striped">
                  <thead>
                    <tr>
                      <th>Nome</th>
                      <th>CPF</th>
                      <th>CNS</th>
                      <th>Nascimento</th>
                      <th>Responsável</th>
                      <th>Nome Da Mãe</th>
                      <th>Contato</th>
                      <th>Detalhes</th>
                    </tr>
                  </thead>
                  <tbody>
				  <%
				  sqlstmt = "SELECT codigo, cpf, telefone, nome_mae, responsavel, cns, nome, data_nasc  FROM pacientes"
				  set rsquery = conn.execute(sqlstmt)
				  
				  while not rsquery.eof
				  %>
					<tr>
					  <td><%response.write rsquery("nome")%></td>
            <td><%response.write FormatCPF(rsquery("cpf"))%></td> <!-- Formata o CPF -->
            <td><%response.write FormatCNS(rsquery("cns"))%></td> <!-- Formata o CNS -->
            <td><%response.write rsquery("data_nasc")%></td>
            <td><%response.write rsquery("responsavel")%></td>
            <td><%response.write rsquery("nome_mae")%></td>
				    <td><%response.write Formata(rsquery("telefone"))%></td> <!-- Aplica a formatação do telefone -->
            <td>
              <a href="paciente-alterar.asp?pid=<%response.write rsquery("codigo")%>"><i class="fas fa-edit"></i></a>
							<a class=" fas fa-procedures" href="movimentacao-incluir.asp?pid=<%response.write rsquery("codigo")%>"></a>
						</div>
            </td>
					</tr>
				  <%
				  rsquery.movenext
				  Response.Flush
				  Response.clear
				  wend
				  %>
        </tbody>
                </table>
              </div>
              <!-- /.card-body -->
            </div>
            <!-- /.card -->
             </div>
          </div>
          <!-- /.col -->
        </div>
        <!-- /.row -->
      </div>
      <!-- /.container-fluid -->
    </section>
    <!-- /.content -->
  </div>
  <!-- /.content-wrapper -->
  
<!--#INCLUDE file="footer.asp" -->

<%
fecha_conexao()
%>

  <!-- Control Sidebar -->
  <aside class="control-sidebar control-sidebar-dark">
    <!-- Control sidebar content goes here -->
  </aside>
  <!-- /.control-sidebar -->
</div>
<!-- ./wrapper -->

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
<!-- Page specific script -->
<script>
  $(function () {
    var table = $("#example1")
    .DataTable({
      "columnDefs":[
        {
        targets: 7,
       
        },
    ],
      "responsive": true, "lengthChange": false, "autoWidth": false,
      "buttons": [
        {extend: "pdf",
                text: "Exportar PDF",
                customize: function (doc) {
					 // Define a orientação para paisagem
                    doc.pageOrientation = 'landscape';

                    // Ajusta margens do documento
                    doc.pageMargins = [10, 20, 40, 20]; // [esquerda, topo, direita, baixo]

                    // Ajusta a largura das colunas automaticamente
                    doc.defaultStyle.alignment = "left";

                    // Evita que o texto ultrapasse os limites da página
                    doc.content[1].table.widths = Array(doc.content[1].table.body[0].length + 1).join('*').split('');
                }
			}, "copy", "csv", "excel", "print", "colvis"] ,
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
            '<input type="text" placeholder="Filtrar ' + title + '" data-index="' + i + '" />'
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

    // $('#example2').DataTable({
    //   "paging": true,
    //   "lengthChange": false,
    //   "searching": true,
    //   "ordering": true,
    //   "info": true,
    //   "autoWidth": false,
    //   "responsive": true,
    // });
  });
</script>

</body>
</html>
<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>HFB WEB | Paciente E-SUS</title>
<!-- Google Font: Source Sans Pro -->
<link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
<!-- Font Awesome -->
<link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- Ionicons -->
  <link rel="stylesheet" href="https://code.ionicframework.com/ionicons/2.0.1/css/ionicons.min.css">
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
	flag = request.form("flag")
	
	Function IdadeAnosMeses(dataNasc,datacad)
		Dim hoje, anos, meses
		hoje = datacad

		If Not IsDate(dataNasc) Then
			IdadeAnosMeses = "-"
			Exit Function
		End If

		anos = DateDiff("yyyy", dataNasc, hoje)
		If Month(hoje) < Month(dataNasc) Or (Month(hoje) = Month(dataNasc) And Day(hoje) < Day(dataNasc)) Then
			anos = anos - 1
		End If

		meses = Month(hoje) - Month(dataNasc)
		If Day(hoje) < Day(dataNasc) Then
			meses = meses - 1
		End If
		If meses < 0 Then
			meses = meses + 12
		End If

		IdadeAnosMeses = anos & " anos e " & meses & " meses"
	End Function
	%>
	
 <!--#INCLUDE file="nav.asp" -->
  <!--#INCLUDE file="aside.asp" -->
	
	<div class="content-wrapper">
		<section class="content-header">
			<div class="container-fluid">
				<div class="row mb-2">
					<div class="col-sm-9">
						<h1>Pacientes Check E-SUS</h1>
					</div>
					<div class="col-sm-3">
						<ol class="breadcrumb float-sm-right">
							<li class="breadcrumb-item">Home</li>
							<li class="breadcrumb-item">Pacientes</li>
							<li class="breadcrumb-item active">Check E-SUS</li>
						</ol>
					</div>
					<div class="col-sm-12" align="right">
						<form action="paciente.asp" method="post">
							<button type="submit" class="btn btn-info">Voltar</button>
						</form>
					</div>
				</div>
			</div>
		</section>
		
		<!-- Main content -->
		<section class="content">
			<div class="container-fluid">
				<div class="row">
					<div class="col-12">
						<div class="card card-success">
							<div class="card-header">
								<h3 class="card-title">Check E-SUS</h3>
							</div>
								<!-- /.card-header -->
							<div class="card-body">
								<h2>Carga de arquivo</h2>
								<div class="row">
									<div class="col-12">
										<form ACTION="upload_paciente_esus.asp" METHOD="POST" ENCtype="multipart/form-data">
											<div class="vali-form">
												<div class="col-md-12">
													<input type="FILE" SIZE="40" NAME="FILE1" required>
													<input type="SUBMIT" VALUE="Anexar arquivo" class="btn btn-sm btn-info">
												</div>
											</div>
										</form>
									</div>
								</div>
							</div>
							
							
							<%if request("arquivo") = "sim" then%>
							
								<hr>
							<form name="filtros" method="post">
								<div class="card-body">
									<div class="container-fluid"> 
										<div class="row">

											<div class="col-lg-3 col-6">
												<!-- small box -->
												<div class="small-box bg-info">
													<div class="inner">
														<h3 id="valor-x">-</h3>
														<p>Registros</p>
													</div>
													<div class="icon">
														<i class="ion ion-person-add"></i>
													</div>
													<a class="small-box-footer link-light link-underline-opacity-0 link-underline-opacity-50-hover">
														<button 
															type="submit" 
															name="flag" 
															value=""
															style="all: unset; color: white; cursor: pointer; text-decoration: underline;">
															ver planilha
														</button>
													</a>
												</div>
											</div>
											
											<!-- ./col -->
											<div class="col-lg-3 col-6">
												<!-- small box -->
												<div class="small-box bg-success">
													<div class="inner">
														<h3 id="valor-y">-</h3>
														<p>Com classificação</p>
													</div>
													<div class="icon">
														<i class="ion ion-checkmark"></i>
													</div>
													<a class="small-box-footer link-light link-underline-opacity-0 link-underline-opacity-50-hover">
														<button 
															type="submit" 
															name="flag" 
															value="Comclassificacao"
															style="all: unset; color: white; cursor: pointer; text-decoration: underline;">
															ver planilha
														</button>
													</a>
												</div>
											</div>

											<!-- ./col -->
											<div class="col-lg-3 col-6">
												<!-- small box -->
												<div class="small-box bg-warning">
													<div class="inner">
														<h3 id="valor-z">-</h3>
														<p>Sem classificação</p>
													</div>
													<div class="icon">
														<i class="ion ion-backspace"></i>
													</div>
													<a class="small-box-footer link-light link-underline-opacity-0 link-underline-opacity-50-hover">
														<button 
															type="submit" 
															name="flag" 
															value="Semclassificacao"
															style="all: unset; color: white; cursor: pointer; text-decoration: underline;">
															ver planilha
														</button>
													</a>
												</div>
											</div>

											<!-- ./col -->
											<div class="col-lg-3 col-6">
												<!-- small box -->
												<div class="small-box bg-danger">
													<div class="inner">
														<h3 id="valor-w">-</h3>
														<p>Sem cadastro</p>
													</div>
													<div class="icon">
														<i class="ion ion-close"></i>
													</div>
													<a class="small-box-footer link-light link-underline-opacity-0 link-underline-opacity-50-hover">
														<button 
															type="submit" 
															name="flag" 
															value="Semcadastro"
															style="all: unset; color: white; cursor: pointer; text-decoration: underline;">
															ver planilha
														</button>
													</a>
												</div>
											</div>
											<!-- ./col -->
										</div>
									</div>
								</div>
							</form>
								<hr>
							
								<%
								Set FSO = Server.CreateObject("Scripting.FileSystemObject")
								caminho = Server.Mappath("upload/paciente_esus.csv")
								'response.write caminho // para teste
								
								Set TXT = FSO.OpenTextFile(caminho)
								
								linha = txt.readLINE
								linha = txt.readLINE
								linha = txt.readLINE
								linha = txt.readLINE
								
								totalreg = 0
								do while (not txt.AtEndOfStream)
								
									linha = txt.readLINE
									arrayLinha = Split(linha, ";", -1, 1) // le os valores em arrays[n] separados pelo ";"
									
									datacad = arrayLinha(0)
									boletim = arrayLinha(1)
									prontuario = arrayLinha(2)
									nome = arrayLinha(3)
									emergencia = arrayLinha(8)
									
									if instr(emergencia,"EMERGENCIA") < 1 then
										response.write "<script>"
										response.write "window.alert ('Layout de arquivo incorreto!');"
										response.write "</script>"
										exit do
									end if
									
									if totalreg > 0 then
										boletimT = boletimT & "," & boletim
									else
										boletimT = boletim
									end if
									
									totalreg = totalreg+1
									
								loop
								'response.write boletimT & "<br>"
								%>
							
								<div class="card-body">
									<h2>Relatório</h2>
									<table id="example1" class="table table-bordered table-striped">
										<thead>
											<tr>
												<th>Data</th>
												<th>Hora</th>
												<th>Nome</th>
												<th>Idade</th>
												<th>Prontuário</th>
												<th>Boletim</th>
												<th>Class.</th>
												<th>Evolu.</th>
												<th>Desfe.</th>
												<th>Saída</th>
											</tr>
										</thead>
										<tbody>
											<%
											boletinsArray = Array(boletimT) ' Exemplo
											' Monta a string tipo "123,456,789,532,333"
											boletinsList = Join(boletinsArray, ",")
											sqlstmt = "SELECT P.nome, P.prontuario, M.boletim, MB.data, MB.hora, P.data_nasc, M.codigo, count(ME.cod_evolucao) as tevolucao, M.data_saida, M.data_fim "
											sqlstmt = sqlstmt & " FROM pacientes P" 
											sqlstmt = sqlstmt & " LEFT JOIN movimentacao_boletim MB ON P.boletim = MB.boletim "
											sqlstmt = sqlstmt & " LEFT JOIN movimentacoes M ON MB.boletim = M.boletim "
											sqlstmt = sqlstmt & " LEFT JOIN movimentacao_evolucao ME ON ME.cod_movimentacao = M.codigo "
											sqlstmt = sqlstmt & " WHERE M.boletim IN (" & boletinsList & ")"
											sqlstmt = sqlstmt & " GROUP BY P.nome, P.prontuario, P.boletim, MB.data, MB.hora, P.data_nasc, M.codigo, M.data_saida, M.data_fim"
									
											response.write sqlstmt & "<BR>"
											set rsquery = conn.execute(sqlstmt)
											
											semmov = 0
											commov = 0

											'response.write "FLAG: " & flag 
											
											if flag <> "Semcadastro" then
											'--------- SEM CADASTO N'

												while not rsquery.eof
													
													Select Case True
														case not isnull(rsquery("codigo"))
															commov = commov+1
														case else
															semmov = semmov+1
													end select

													if (flag = "" or flag = "Comclassificacao") and not isnull(rsquery("codigo")) then
												%>
														<tr>
															<td><%response.write mid(rsquery("data_cadastro"),7,4)&"-"&mid(rsquery("data_cadastro"),4,2)&"-"&mid(rsquery("data_cadastro"),1,2)%></td>
															<td><%response.write rsquery("hora_cadastro")%></td>
															<td><%response.write rsquery("nome")%></td>
															<td>
															<%
															response.write IdadeAnosMeses(rsquery("data_nasc"),datacad)
															%>
															</td>
															<td><%response.write rsquery("prontuario")%></td>
															<td><%response.write rsquery("boletim")%></td>
															<td><a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>" target="_blank">VER</a></td>
															<td><%response.write rsquery("tevolucao")%></td>
															<td><%response.write rsquery("data_saida")%></td>
															<td><%response.write rsquery("data_fim")%></td>
														</tr>
												<%
													end if
													if (flag = "" or flag = "Semclassificacao") and isnull(rsquery("codigo")) then
												%>
														<tr>
															<td><%response.write mid(rsquery("data_cadastro"),7,4)&"-"&mid(rsquery("data_cadastro"),4,2)&"-"&mid(rsquery("data_cadastro"),1,2)%></td>
															<td><%response.write rsquery("hora_cadastro")%></td>
															<td><%response.write rsquery("nome")%></td>
															<td>
															<%
															response.write IdadeAnosMeses(rsquery("data_nasc"),datacad)
															%>
															</td>
															<td><%response.write rsquery("prontuario")%></td>
															<td><%response.write rsquery("boletim")%></td>
															<td><a href="movimentacao-ver.asp?pid=<%response.write rsquery("codigo")%>" target="_blank">VER</a></td>
															<td><%response.write rsquery("tevolucao")%></td>
															<td><%response.write rsquery("data_saida")%></td>
															<td><%response.write rsquery("data_fim")%></td>
														</tr>
												<%
													end if
													boletimE = rsquery("boletim")
													'response.write "replace: " & boletimT & "-" & boletimE & "-<br>"
													boletimT = replace(boletimT,trim(boletimE),"")
												rsquery.movenext
												Response.Flush
												Response.clear
												wend

											else

												while not rsquery.eof
													if isnull(rsquery("codigo")) then
														semmov = semmov+1
													else
														commov = commov+1
													end if
													boletimE = rsquery("boletim")
													boletimT = replace(boletimT,trim(boletimE),"")
												rsquery.movenext
												wend

											end if
											
											'response.write boletimT
											boletimA = split(boletimT,",")
											
											txt.close
											
											Set TXT = FSO.OpenTextFile(caminho)
									
											linha = txt.readLINE
											linha = txt.readLINE
											linha = txt.readLINE
											linha = txt.readLINE
											
											totalsem = 0
											for x=0 to ubound(boletimA)
											
												if boletimA(x) <> "" then
													do while (not txt.AtEndOfStream)
												
														linha = txt.readLINE
														arrayLinha = Split(linha, ";", -1, 1) // le os valores em arrays[n] separados pelo ";"
														
														data = arrayLinha(0)
														boletim = arrayLinha(1)
														prontuario = arrayLinha(2)
														nome = arrayLinha(3)
														idadea = arrayLinha(4)
														idadem = arrayLinha(5)
														
														if boletim = boletimA(x) then
															exit do
														end if
														
													loop

													if flag = "Semcadastro" OR flag = "" then
													'--------------SE <> CLASSIFICACAO'
													
												%>
													<tr>
														<td><%response.write mid(data,7,4)&"-"&mid(data,4,2)&"-"&mid(data,1,2)%></td>
														<td>-</td>
														<td><%response.write nome%></td>
														<td><%response.write idadea & " anos e " & idadem & " meses"%></td>
														<td><%response.write prontuario%></td>
														<td><%response.write boletimA(x)%></td>
														<td>-</td>
														<td>-</td>
														<td>-</td>
														<td>-</td>
													</tr>
												<%
													end if

													totalsem = totalsem+1
												end if
											next
											%>
										</tbody>
									</table>
									<%
									porcenttotalreg = 100
									porcentcommov = commov*100/totalreg
									porcentsemmov = semmov*100/totalreg
									porcenttotalsem = totalsem*100/totalreg
									%>
									<script>
										// Enviar os valores para as caixas lá em cima
										document.addEventListener("DOMContentLoaded", function () {
											document.getElementById("valor-x").innerText = "<%response.write totalreg & " (" & porcenttotalreg & "%)"%>";
											document.getElementById("valor-y").innerText = "<%response.write commov & " (" & formatnumber(porcentcommov,2) & "%)"%>";
											document.getElementById("valor-z").innerText = "<%response.write semmov & " (" & formatnumber(porcentsemmov,2) & "%)"%>";
											document.getElementById("valor-w").innerText = "<%response.write totalsem & " (" & formatnumber(porcenttotalsem,2) & "%)"%>";
										});
									</script>
								</div>
							<%end if%>
							
						</div>
					</div>
				</div>
			</div>
		</section>
		
	</div>
  
	<!--#INCLUDE file="footer.asp" -->
	
	<%
	fecha_conexao()
	%>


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
<!-- Page specific script -->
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
		} ,"copy", "csv", "excel", 
		{extend: "print",
                text: "Imprimir",
				title: "HFBWEB | Paciente E-SUS",
				messageTop: "<h3>Relatório</h3>",
				messageBottom: "Emitido em: " + new Date().toLocaleString('pt-BR'),
			}
		, "colvis"],
		 "order": [[0, "desc"], [1, "desc"]],
    })
    .buttons()
    .container()
    .appendTo('#example1_wrapper .col-md-6:eq(0)');
    


  });
</script>

</body>
</html>
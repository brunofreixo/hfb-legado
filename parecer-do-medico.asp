<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Paciente Alterar</title>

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

<style>
        @media print {
            body {
                zoom: 80%;
            }
            form {
                width: 100%;
                font-size: 20px;
            }
            input, select, textarea {
                font-size: 19px;
            }
            .no-print {
                display: none;
            }
        }
        form {
            margin: auto;
        }
</style>

</head>
<body class=" <% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
<%
abre_conexao()

' Captura o parâmetro "pid" da URL
codigo_parecer = Request.QueryString("pid")

    sqlstmt = "SELECT MP.codigo, MP.parecer, MP.data, MP.prioridade,  U2.crm, MP.hora, MP.justificativa, MP.data_parecer, MP.hora_parecer, MP.data_medico, MP.hora_medico, MP.observacao, MP.parecer_medico, E.especialidade, U.nome, U2.nome as nomemedico, U3.nome as nomeparecer "
    sqlstmt = sqlstmt & " FROM movimentacao_parecer MP "
    sqlstmt = sqlstmt & " LEFT JOIN especialidades E on MP.cod_especialidade=E.codigo "
    sqlstmt = sqlstmt & " LEFT JOIN usuarios U ON MP.cod_usuario = U.codigo "
    sqlstmt = sqlstmt & " LEFT JOIN usuarios U2 ON MP.cod_usuario_medico = U2.codigo "
    sqlstmt = sqlstmt & " LEFT JOIN usuarios U3 ON MP.cod_usuario_parecer = U3.codigo "
    sqlstmt = sqlstmt & " WHERE MP.codigo = " & codigo_parecer
    Set rsquery = conn.Execute(sqlstmt)

%>
<%
abre_conexao()
pega_data()

codigo = request("pid")

sqlstmt = "SELECT M.data_saida, M.classificacao, M.data_entrada, M.hora_entrada, M.turno_entrada, M.observacao, M.alergia, M.medicacao, M.cod_unidade_entrada, M.cod_leito_entrada, M.cod_cid_entrada, P.nome, P.prontuario, P.boletim, P.cpf, P.data_nasc, P.cns, P.nome_mae, P.responsavel, P.telefone, P.prontuario, P.boletim, O.origem, QP.queixa, MS.pa, MS.fc, MS.fr, MS.tax, MS.sato2, MS.hgt, MS.dor "
sqlstmt = sqlstmt & " FROM movimentacoes M "
sqlstmt = sqlstmt & " LEFT JOIN pacientes P ON M.cod_paciente = P.codigo "
sqlstmt = sqlstmt & " LEFT JOIN origens O ON M.cod_origem = O.codigo "
sqlstmt = sqlstmt & " LEFT JOIN queixa_principal QP ON M.cod_queixa = QP.codigo "
sqlstmt = sqlstmt & " LEFT JOIN movimentacao_sinais MS ON M.codigo = MS.cod_movimentacao "
sqlstmt = sqlstmt & " WHERE M.codigo = " & codigo
'response.write sqlstmt & "<br>"
set rsquery2 = conn.execute(sqlstmt)
%>

<!--#INCLUDE file="logo.asp" -->

<div class="container">
    <h4>Paciente</h4>
       <div class="informacoes">
            <div class="row">
                <div class="col-md-6">
                    <label><strong>Nome</strong></label> <%response.write rsquery2("nome")%>
                </div>
               
                <div class="col-md-3">
								<label>Prontuário:</label>
								<%response.write rsquery2("prontuario")%>
							</div>
							<div class="col-md-3">
								<label>Boletim:</label>
								<%response.write rsquery2("boletim")%>
							</div>
							<div class="col-md-6">
								<label>CPF:</label>
								<%
								cpf = rsquery2("cpf")
								if cdbl(cpf) <> 0 then
									if len(cpf) = 10 then
										cpf = "0" & cpf
									else
										if len(cpf) = 9 then
											cpf = "00" & cpf
										end if
									end if
									response.write mid(cpf,1,3) & "." & mid(cpf,4,3) & "." & mid(cpf,7,3) & "-" & mid(cpf,10,2)
								end if
								%>
							</div>
                            <div class="col-md-3">
								<label>Data de Nascimento:</label>
								<%response.write rsquery2("data_nasc")%>
				</div>
        </div>

  <hr>

    <h4 >Parecer Médico</h4>
    <form name="parecer<%response.write rsquery("codigo")%>">
        <input type="hidden" name="codmovimentacao" value="<%response.write codigo%>">
        <input type="hidden" name="codparecer" value="<%response.write rsquery("codigo")%>">
        <div class="informacoes">
            <div class="row">
                  <div class="col-md-6">
                    <label><strong>Nome:</strong></label> <%response.write rsquery("nomemedico")%>
                </div>
                  <div class="col-md-6">
                    <label><strong>CRM:</strong></label> <%response.write rsquery("crm")%>
                </div>
                <div class="col-md-6">
                    <label><strong>Especialidade:</strong></label> <%response.write rsquery("especialidade")%>
                </div>
                   <div class="col-md-6">
                    <label><strong>prioridade:</strong></label> <%response.write rsquery("prioridade")%>
                </div>
                <div class="col-md-6">
                    <label><strong>Data:</strong></label> <%response.write rsquery("data") & " " & rsquery("hora")%>
                </div>
            </div>
        </div>

        <div class="observacao">
            <label><strong>Observação:</strong></label>
            <%
            if rsquery("data_parecer") = "" or isnull(rsquery("data_parecer")) then
                dataparecer = "-"
                horaparecer = ""
                usuarioparecer = "-"
            %>
                <textarea class="form-control" name="observacao" placeholder="Observações adicionais a serem inseridas" rows="6" readonly><%response.write rsquery("observacao")%></textarea>
            <%
            else
                dataparecer = rsquery("data_parecer")
                horaparecer = rsquery("hora_parecer")
                usuarioparecer = rsquery("nomeparecer")
            %>
                <p><%response.write replace(rsquery("observacao"),chr(13),"<br>")%></p>
            <%
            end if
            %>
            <div class="row">
                <div class="col-md-6">
                    <label><strong>Data:</strong></label> <%response.write dataparecer & " " & horaparecer%>
                </div>
                <div class="col-md-6">
                    <label><strong>Usuário:</strong></label> <%response.write usuarioparecer%>
                </div>
            </div>
        </div>

        <hr>

        <div class="parecer-medico">
            <label><strong>Parecer Médico:</strong></label>
            <%
            if rsquery("data_medico") = "" or isnull(rsquery("data_medico")) then
                datamedico = "-"
                horamedico = ""
                usuariomedico = "-"
            %>
                <textarea class="form-control" name="parecer_medico" placeholder="Parecer com informações do médico responsável" rows="6" readonly><%response.write rsquery("parecer_medico")%></textarea>
            <%
            else
                datamedico = rsquery("data_medico")
                horamedico = rsquery("hora_medico")
                usuariomedico = rsquery("nomemedico")
            %>
                <p><%response.write replace(rsquery("parecer_medico"),chr(13),"<br>")%></p>
            <%
            end if
            %>
            <div class="row">
                <div class="col-md-6">
                    <label><strong>Data:</strong></label> <%response.write datamedico & " " & horamedico%>
                </div>
                <div class="col-md-6">
                    <label><strong>Usuário:</strong></label> <%response.write usuariomedico%>
                </div>
            </div>
        </div>
    </form>
</div>

<style>
    .formulario-impressao {
        font-family: Arial, sans-serif;
        padding: 20px;
        border: 1px solid #ccc;
        max-width: 800px;
        margin: 0 auto;
    }
    .formulario-impressao h4 {
        text-align: center;
        margin-bottom: 20px;
    }
    .formulario-impressao label {
        font-weight: bold;
    }
    .formulario-impressao textarea {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        background-color: #f9f9f9;
    }
    .formulario-impressao p {
        padding: 10px;
        border: 1px solid #ccc;
        background-color: #f9f9f9;
    }
    .formulario-impressao .row {
        margin-bottom: 15px;
    }
    .formulario-impressao hr {
        margin: 20px 0;
        border: 0;
        border-top: 1px solid #ccc;
    }
</style>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


<%
fecha_conexao()
%>
</body>
</html>
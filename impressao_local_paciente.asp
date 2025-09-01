<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE HTML>
<html>
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>HFB WEB | Evolução Médica</title>
	<link rel="stylesheet" href="dist/css/adminlte.min.css">
	<link rel="stylesheet" href="dist/css/hfb.css">

<style> 
    @media print {
        @page {
            size: landscape; 
            margin: 10mm; 
        }

        body {
            font-size: 16px;
        }

        .sidebar, .navbar, .footer {
            display: none !important;
        }
 
        .container {
            width: 100%;
        }
    }
</style>
</head>
<body class=" hold-transition sidebar-mini">

<!--#INCLUDE file="logo.asp" -->
<div class="wrapper">
    <%
    abre_conexao()
    pega_data()

    codigo = request("pid")
    unidade = request("unidade")
    leito = request("leito")
    

    sqlstmt = "SELECT L.leito, M.boletim, M.alergia, M.data_entrada, U.unidade, P.nome, P.prontuario, P.data_nasc "
    sqlstmt = sqlstmt & " FROM movimentacoes M "
    sqlstmt = sqlstmt & " LEFT JOIN pacientes P on M.cod_paciente = P.codigo "
    sqlstmt = sqlstmt & " JOIN MOVIMENTACAO_UNIDADES mu ON mu.CODIGO = (SELECT MAX(mu2.CODIGO) FROM MOVIMENTACAO_UNIDADES mu2 WHERE mu2.COD_MOVIMENTACAO = m.CODIGO) "
    sqlstmt = sqlstmt & " LEFT JOIN unidades U on MU.cod_unidade = U.codigo "
    sqlstmt = sqlstmt & " LEFT JOIN leitos L on MU.cod_leito = L.codigo "
    sqlstmt = sqlstmt & " WHERE M.codigo = " & codigo
    'response.write sqlstmt & "<br>"
    Set rsquery = conn.Execute(sqlstmt)

    alergia = rsquery("alergia")

    %>

    <div class="container" style="font-size: 35px;">
        <div style="position: relative;"  class="container">
        <div align="center">
            <strong><% response.write rsquery("unidade") & " - LEITO: " & rsquery("leito") %></strong>
        </div>
            <hr>

            <div class="informacoes" >
                <div class="COLUMN">
                    <div>
                        <label>NOME:</label> <%response.write rsquery("nome")%>
                    </div>
                    <div>
                        <label>DATA DE NASCIMENTO:</label>
                        <span id="dataNascimento" data-nasc="<%response.write rsquery("data_nasc") %>">
                        <%response.write rsquery("data_nasc")%>
                    </div>
                    <div id="idade">
                        <label>IDADE:</label>
                        <span id="idadeCalculada"></span>
                    </div>
                    <div>
                        <label>PRONTUÁRIO:</label>
                        <%response.write rsquery("prontuario")%>
                    </div>
                    <div>
                        <label>DATA ENTRADA:</label>
                        <%response.write rsquery("data_entrada")%>
                    </div>
                    <div>
                        <label>ALERGIA:</label>
                        <%IF alergia = "" or ucase(trim(alergia)) = "NEGA" THEN  %>
                            NÃO
                        <%ELSE%>
							SIM - <%response.write alergia%>
                        <%END IF%>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <script src="dist/js/paciente/form.js"></script>
<%
fecha_conexao()
%>
</body>
</html>
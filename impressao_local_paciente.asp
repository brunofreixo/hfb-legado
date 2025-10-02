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
<script>  
  function calcularIdade(dataNasc) {
    // Verifica se a data é válida
    if (!dataNasc || dataNasc === '00/00/0000' || dataNasc.trim() === '') {
      return 'Data inválida';
    }

    // Converte a data do formato dd/mm/aaaa para aaaa-mm-dd (que o Date do JS entende)
    let partes = dataNasc.split('/');
    if (partes.length !== 3) return 'Formato inválido';
    
    let dataFormatada = `${partes[2]}-${partes[1]}-${partes[0]}`;
    let dataNascObj = new Date(dataFormatada);
    
    // Verifica se a data é inválida
    if (isNaN(dataNascObj.getTime())) return 'Data inválida';

    let hoje = new Date();
    let idadeAnos = hoje.getFullYear() - dataNascObj.getFullYear();
    let idadeMeses = hoje.getMonth() - dataNascObj.getMonth();
    let idadeDias = hoje.getDate() - dataNascObj.getDate();

    // Ajusta a idade se ainda não fez aniversário este ano
    if (idadeMeses < 0 || (idadeMeses === 0 && idadeDias < 0)) {
      idadeAnos--;
      idadeMeses += 12;
      if (idadeDias < 0) {
        idadeMeses--;
      }
    }

    // Ajusta os dias negativos
    if (idadeDias < 0) {
      let ultimoDiaMesAnterior = new Date(hoje.getFullYear(), hoje.getMonth(), 0).getDate();
      idadeDias = ultimoDiaMesAnterior - dataNascObj.getDate() + hoje.getDate();
    }

    // Formata o resultado
    let resultado = [];
    if (idadeAnos > 0) resultado.push(idadeAnos + " ano" + (idadeAnos !== 1 ? "s" : ""));
    if (idadeMeses > 0) resultado.push(idadeMeses + " mes" + (idadeMeses !== 1 ? "es" : ""));
    if (idadeDias > 0 || resultado.length === 0) resultado.push(idadeDias + " dia" + (idadeDias !== 1 ? "s" : ""));
    
    return resultado.join(", ");
  }

  // Executa quando a página carrega
  document.addEventListener('DOMContentLoaded', function() {
    let dataNascElement = document.querySelector("#dataNascimento");
    let dataNasc = dataNascElement.textContent.replace('Data de Nascimento:', '').trim();
    
    // Calcula e exibe a idade
    let idadeCalculada = calcularIdade(dataNasc);
    document.getElementById("idadeCalculada").textContent = idadeCalculada;
  });
</script>
    <script src="dist/js/paciente/form.js"></script>
<%
fecha_conexao()
%>
</body>
</html>
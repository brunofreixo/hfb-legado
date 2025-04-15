<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->

<!DOCTYPE HTML>
<html>
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title>HFB WEB | Movimentação Incluir</title>

        <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
        <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
        <link rel="stylesheet" href="plugins/select2/css/select2.min.css">
        <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
        <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
        <link rel="stylesheet" href="dist/css/adminlte.min.css">
        <link rel="stylesheet" href="dist/css/hfb.css">
        <link rel="stylesheet" href="dist/css/atendimento/atendimento-painel-senhas.css">


        <script language="JavaScript">
            const WebSocketUri = "<%= configData("WebSocketUri") %>";
            const HttpEndpoint = "<%= configData("HttpEndpoint") %>";
        </script>
    </head>
    <body class="<% response.Write(environment) %> hold-transition sidebar-mini">

        <div class="main-container">
            <!-- Área principal (75%) -->
            <div class="content-area">
                <div class="logo-container">
                    <img src="dist/img/novalogo.png" alt="GHC" class="logo-ghc">
                </div>
                
                <div class="senha-display">
                    <h1 class="instrucao">SENHA CHAMADA</h1>
                    <div class="senha-atual" id="senhaAtual">---</div>
                    <div class="local-atual" id="localAtual">Aguardando chamada</div>
                </div>
                
                <div class="rodape">
                    <i class="fas fa-hospital mr-2"></i> Grupo Hospitalar Conceição
                </div>
            </div>
            
            <!-- Barra lateral (25%) -->
            <div class="sidebar">
                <!--#INCLUDE file="componente-relogio.asp" -->
                <h3 class="mb-3">Últimas senhas chamadas:</h3>
                <div class="senhas-recentes" id="senhasRecentes">
                    <!-- Itens serão adicionados dinamicamente -->
                </div>
            </div>
        </div>

        <link rel="stylesheet" href="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/themes/smoothness/jquery-ui.css">
        <script src="plugins/jquery/jquery.min.js"></script>
        <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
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
        <script src="dist/js/adminlte.min.js"></script>
        <script src="https://ajax.googleapis.com/ajax/libs/jqueryui/1.12.1/jquery-ui.min.js"></script>
        <script src="dist/js/painel-senhas.js"></script>
        <script>
        /* Brazilian initialisation for the jQuery UI date picker plugin. */
        /* Written by Leonildo Costa Silva (leocsilva@gmail.com). */
        jQuery(function($){
            $.datepicker.regional['pt-BR'] = {
                closeText: 'Fechar',
                prevText: '&#x3c;Anterior',
                nextText: 'Pr&oacute;ximo&#x3e;',
                currentText: 'Hoje',
                monthNames: ['Janeiro','Fevereiro','Mar&ccedil;o','Abril','Maio','Junho',
                'Julho','Agosto','Setembro','Outubro','Novembro','Dezembro'],
                monthNamesShort: ['Jan','Fev','Mar','Abr','Mai','Jun',
                'Jul','Ago','Set','Out','Nov','Dez'],
                dayNames: ['Domingo','Segunda-feira','Ter&ccedil;a-feira','Quarta-feira','Quinta-feira','Sexta-feira','Sabado'],
                dayNamesShort: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
                dayNamesMin: ['Dom','Seg','Ter','Qua','Qui','Sex','Sab'],
                weekHeader: 'Sm',
                dateFormat: 'dd/mm/yy',
                firstDay: 0,
                isRTL: false,
                showMonthAfterYear: false,
                yearSuffix: ''};
            $.datepicker.setDefaults($.datepicker.regional['pt-BR']);
        });
        $(function() {
        $( "#dataini" ).datepicker();
        $( "#datafim" ).datepicker();
        });
        </script>
    </body>
</html>
<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Emissão de Senha</title>
    <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
    <link rel="stylesheet" href="dist/css/adminlte.min.css">
    <link rel="stylesheet" href="dist/css/atendimento/atendimento-painel-acolhimento.css">
    <script src="plugins/jquery/jquery.min.js"></script>
    <script language="JavaScript">
        const WebSocketUri = "<%= configData("WebSocketUri") %>";
        const HttpEndpoint = "<%= configData("HttpEndpoint") %>";
        const PyClientAgent = "<%= configData("PyClientAgent") %>";
    </script>
</head>
<body>
    <div class="painel-emissao">
        <div class="logo-container">
            <img src="dist/img/novalogo.png" alt="GHC" class="logo-ghc">
        </div>
        
        <h1 class="instrucao">
            PRESSIONE O TECLADO ABAIXO
        </h1>
        <br>
        <h1 class="subInstrucao"> 
            Para retirar uma senha
        <h1>

        <h2 id="senhaDisplay">
        </h2>
        
        <!--<button class="btn btn-emitir" onclick="OnButtonPress()">
            <i class="fas fa-ticket-alt mr-2"></i> EMITIR SENHA
        </button> -->

        <div class="icone-setas">
            <i class="fas fa-chevron-down"></i>
        </div>
        
        <div class="rodape mt-5">
            <i class="fas fa-hospital mr-2"></i> Grupo Hospitalar Conceição
        </div>
    </div>

    <script>
        $(document).keypress(function(e) {
            if (!$('.btn-emitir').prop('disabled')) {
                OnButtonPress();
            }
        });
    </script>
    <script src="dist/js/apiClient.js"></script>
    <script src="dist/js/common-service.js"></script>
    <script src="dist/js/atendimento/localServerApi.js"></script>
    <script src="dist/js/atendimento/atendimento-painel-acolhimento.js"></script>
    <script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
    <!--<script src="dist/js/atendimento/atendimento.js"></script> -->
    <!--<script src="dist/js/atendimento/atendimento-common.js"></script>-->
</body>
</html>
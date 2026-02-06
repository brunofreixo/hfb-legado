<!DOCTYPE HTML>
<html>
	<head>
		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1">
		<title>HFB WEB | Javascript</title>

        <link rel="stylesheet" href="dist/css/adminlte.min.css">
        <link rel="stylesheet" href="plugins/toastr/toastr.min.css">

        <script src="plugins/jquery/jquery.min.js"></script>
        <script src="plugins/toastr/toastr.min.js"></script>
    </head>    

    <body class="hold-transition sidebar-mini layout-fixed">
        <button type="button" class="btn btn-info" id="botaoInfo">
            Botão Info
        </button>

        <button type="button" class="btn btn-warning" id="botaoWarning">
            Botão Warning
        </button>

        <button type="button" class="btn btn-danger" id="botaoDanger">
            Botão Danger
        </button>

        <button type="button" class="btn btn-success" id="botaoSuccess">
            Botão Success
        </button>

        <script>
            var info = document.getElementById("botaoInfo");
            var warning = document.getElementById("botaoWarning");
            var danger = document.getElementById("botaoDanger");
            var success = document.getElementById("botaoSuccess");

            // por addEventListener
            info.addEventListener ("click", function () {
                toastr.info("Botão INFO");
            });

            warning.addEventListener("click", function () {
                toastr.warning("Botão WARNING");
            })

            // por onclick
            danger.onclick = function () {
                toastr.error("Botão DANGER");
            }
            
            success.onclick = function () {
                toastr.success("Botão SUCESSO");
            }

        </script>
    </body>
</html>
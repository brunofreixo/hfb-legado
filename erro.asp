<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ops! Algo deu errado</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8d7da;
            color: #721c24;
            text-align: center;
            padding: 50px;
        }
        .container {
            max-width: 600px;
            margin: auto;
            background: #ffffff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
        h1 {
            font-size: 24px;
        }
        p {
            font-size: 16px;
        }
        .error-box {
            background: #f8d7da;
            padding: 15px;
            border-left: 5px solid #721c24;
            margin-top: 20px;
        }
    </style>
</head>
    <body>

    <div class="container">
        <h1>❌ Erro no sistema</h1>
        <p>Infelizmente ocorreu um erro ao processar sua solicitação.</p>
        
        <div class="error-box">
            <strong>Mensagem de erro:</strong>
            <p><%= Request.QueryString("msg") %></p>
        </div>

        <p>Se o problema persistir, entre em contato com o suporte técnico.</p>
        <a href="javascript:history.back()">🔙 Voltar</a>
    </div>

    </body>
</html>

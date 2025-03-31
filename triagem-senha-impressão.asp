<%
    Randomize
    Dim senha, hora
    senha = Int((9999 - 1000 + 1) * Rnd + 1000) ' Gera número aleatório entre 1000 e 9999
    hora = Time ' Hora atual do servidor
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Senha</title>
        <style>
            body { text-align: center; font-size: 24px; font-family: Arial, sans-serif; }
        </style>
    </head>
    <body onload="window.print(); setTimeout(window.close, 1000);">
        <h1>SENHA</h1>
        <p>N° <%= senha %></p>
        <p><%= hora %></p>
    </body>
</html>

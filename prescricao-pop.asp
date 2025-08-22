<%
' No início do arquivo, após a conexão com o banco
If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
    If Request.Form("action") = "add_prescription" Then
        ' Processar os dados da prescrição
        codigo_medicamento = Request.Form("medi_camento")
        dose = Request.Form("dose")
        medida = Request.Form("medida")
        via = Request.Form("via")
        intervalo = Request.Form("intervalo")
        unidade_tempo = Request.Form("unidade_tempo")
        duracao = Request.Form("duracao")
        observacao = Request.Form("observacao")
        
        ' Inserir no banco de dados
        sql = "INSERT INTO prescricoes (...) VALUES (...)"
        conn.Execute(sql)
    End If
End If
%>
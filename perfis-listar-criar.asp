<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!--#INCLUDE file="crud/crud-perfil.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Perfis</title>
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
</head>
<body>
  <div class="wrapper">
    <!--#INCLUDE file="nav.asp" -->
		<!--#INCLUDE file="aside.asp" -->
    <div class="content-wrapper">
      <section class="content-header">
        <div class="container-fluid">
          <div class="row mb-2">
            <div class="col-sm-9">
              <h1>Perfis</h1>
            </div>
          </div>
        </div>
      </section>
      <section class="content">
        <div class="container-fluid">
          <div class="row">
            <div class="col-12">
              <div class="card card-success">
                <div class="card-header">
                  <h3 class="card-title">Lista de Perfis</h3>
                </div>
                <div class="card-body">
                  <form method="post">
                    <div class="form-group">
                      <label for="nome">Nome do Perfil</label>
                      <input type="text" name="nome" id="nome" class="form-control" required>
                    </div>
                    <button type="submit" class="btn btn-info">Novo Perfil</button>
                  </form>
                </div>
                <div class="card-body">
                  <table class="table table-bordered table-striped">
                    <thead>
                      <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Ações</th>
                      </tr>
                    </thead>
                    <tbody>
                      <%
                        Dim perfis
                        perfis = Perfil_List_All()

                        Sub ExibirPerfis(resultSet, index)
                          Dim id, nome
                          id = resultSet(0, index)
                          nome = resultSet(1, index)
                      %>
                          <tr>
                              <td><%= id %></td>
                              <td><%= nome %></td>
                              <td>
                                  <a href="perfis-editar.asp?id=<%= id %>">
                                      <i class="fas fa-edit"></i>
                                  </a>
                              </td>
                          </tr>
                      <%
                        End Sub
                        If IsArrayEmpty(perfis) Then
                            ' Response.Write "<tr><td colspan='3'>Nenhum dado disponível</td></tr>"
                        Else
                            ForEachRow perfis, GetRef("ExibirPerfis")
                        End If
                      %>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
    <%
      If Request.ServerVariables("REQUEST_METHOD") = "POST" Then
        Dim nome
        nome = Request.Form("nome")

        If Perfil_Insert(nome) Then 'TODO: Usar o sweetAlert para mensagem mais amigável.
                                ' verificar a abordagem do chatgpt para não precisar fazer redirect
            showAlertAndGoTo "Sucesso na inserção!", "perfis-listar-criar.asp"
        Else
            showAlertAndGoTo "Erro na inserção!", "perfis-listar-criar.asp"
        End If
      End If
    %>
  </div>
  <!--#INCLUDE file="footer.asp" -->
</body>
</html>

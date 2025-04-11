<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001" %>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="crud/crud-permissao.asp" -->
<!--#INCLUDE file="crud/crud-common.asp" -->
<!--#INCLUDE file="helpers/IterationHelpers.asp" -->
<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Permissões</title>
   <!-- Google Font: Source Sans Pro -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- DataTables -->
  <link rel="stylesheet" href="plugins/datatables-bs4/css/dataTables.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-fixedcolumns/css/fixedColumns.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-responsive/css/responsive.bootstrap4.min.css">
  <link rel="stylesheet" href="plugins/datatables-buttons/css/buttons.bootstrap4.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">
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
              <h1>Permissões</h1>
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
                  <h3 class="card-title">Lista de Permissões</h3>
                </div>
                <div class="card-body">
                  <form method="post">
                    <div class="form-group">
                      <label for="nome">Nome da Permissão</label>
                      <input type="text" name="nome" id="nome" class="form-control" required>
                    </div>
                    <button type="submit" class="btn btn-info">Nova Permissão</button>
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
                        Dim permissoes
                        permissoes = Permissao_List_All()

                        Sub ExibirPermissoes(resultSet, index)
                          Dim id, nome
                          id = resultSet(0, index)
                          nome = resultSet(1, index)
                      %>
                          <tr>
                              <td><%= id %></td>
                              <td><%= nome %></td>
                              <td>
                                  <a href="permissao-editar.asp?id=<%= id %>">
                                      <i class="fas fa-edit"></i>
                                  </a>
                              </td>
                          </tr>
                      <%
                        End Sub
                        If IsArrayEmpty(permissoes) Then
                            ' Response.Write "<tr><td colspan='3'>Nenhum dado disponível</td></tr>"
                        Else
                            ForEachRow permissoes, GetRef("ExibirPermissoes")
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

        If Permissao_Insert(nome) Then 'TODO: Usar o sweetAlert para mensagem mais amigável.
                                ' verificar a abordagem do chatgpt para não precisar fazer redirect
            showAlertAndGoTo "Sucesso na inserção!", "permissao-listar-criar.asp"
        Else
            showAlertAndGoTo "Erro na inserção!", "permissao-listar-criar.asp"
        End If
      End If
    %>
      <!--#INCLUDE file="footer.asp" -->

  </div>
</body>
</html>
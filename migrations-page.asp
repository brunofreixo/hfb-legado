<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->

<%
' Abre a conexão corretamente
abre_conexao()

' Cria tabela se não existir
Function VerifyAndCreateMigrationsTable()
    Dim sql, rs
    sql = "SHOW TABLES LIKE 'migrations'"
    Set rs = conn.Execute(sql)
    If rs.EOF Then
        conn.Execute("CREATE TABLE migrations (" & _
            "id INT AUTO_INCREMENT PRIMARY KEY, " & _
            "name VARCHAR(255) NOT NULL, " & _
            "executed_at DATETIME DEFAULT CURRENT_TIMESTAMP, " & _
            "status VARCHAR(20) DEFAULT 'success', " & _
            "error_message TEXT)")
    End If
    rs.Close
End Function

' Executa migrations se o botão for pressionado
If Request.Form("rodar_migrations") <> "" Then
    Server.Execute("migrations-runner.asp")
End If
%>

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>HFB WEB | Gerenciar Migrations</title>

  <!-- Google Font -->
  <link rel="stylesheet" href="plugins/fonts-googleapis/fonts.googleapis.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="plugins/fontawesome-free/css/all.min.css">
  <!-- AdminLTE -->
  <link rel="stylesheet" href="dist/css/adminlte.min.css">
  <link rel="stylesheet" href="dist/css/hfb.css">
</head>
<body class="<% response.Write(environment) %> hold-transition sidebar-mini">
<div class="wrapper">
  <!-- Navegação -->
  <!--#INCLUDE file="nav.asp" -->
  <!-- Sidebar -->
  <!--#INCLUDE file="aside.asp" -->

  <!-- Conteúdo Principal -->
  <div class="content-wrapper">
    <section class="content-header">
      <div class="container-fluid">
        <div class="row mb-2">
          <div class="col-sm-6">
            <h1>Gerenciar Migrations</h1>
          </div>
        </div>
      </div>
    </section>

    <section class="content">
      <div class="card">
        <div class="card-header">
          <h3 class="card-title">Histórico de Migrations</h3>
        </div>
        <div class="card-body table-responsive p-0" style="max-height: 400px;">
          <table class="table table-striped table-head-fixed">
            <thead>
              <tr>
                <th>Migration</th>
                <th>Data de Execução</th>
                <th>Status</th>
              </tr>
            </thead>
            <tbody>
              <%
                VerifyAndCreateMigrationsTable()
                Dim rs
                Set rs = conn.Execute("SELECT name, executed_at, status FROM migrations ORDER BY executed_at DESC")
                Do While Not rs.EOF
              %>
              <tr>
                <td><%= rs("name") %></td>
                <td><%= rs("executed_at") %></td>
                <td>
                <%
                    Dim badgeClass
                    If Not IsNull(rs("status")) And LCase(rs("status")) = "success" Then
                        badgeClass = "badge-success"
                    Else
                        badgeClass = "badge-danger"
                    End If
                    %>
                    <span class="badge <%= badgeClass %>"><%= rs("status") %></span>
                </td>
              </tr>
              <% rs.MoveNext
                Loop
                rs.Close
              %>
            </tbody>
          </table>
        </div>
        <div class="card-footer">
          <form method="post" action="migrations-page.asp">
            <button type="submit" name="rodar_migrations" value="Rodar Migrations" class="btn btn-primary">Rodar Migrations</button>
          </form>
        </div>
      </div>
    </section>
  </div>

  <!-- Rodapé -->
  <!--#INCLUDE file="footer.asp" -->

  <aside class="control-sidebar control-sidebar-dark"></aside>
</div>

<!-- Scripts -->
<script src="plugins/jquery/jquery.min.js"></script>
<script src="plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
<script src="dist/js/adminlte.min.js"></script>

<%
  fecha_conexao()
%>
</body>
</html>
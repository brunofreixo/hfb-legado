<!--#INCLUDE file="alert.asp" -->

 <%
 ' 'TODO: Esse tipo de lógica deveria estar em um arquivo "common.asp" ou algo do genero, importado em todos os asps.
 ' 'Esse "common.asp" deve ter uma série de verificações para evitar reimportar páginas de maneira repetida
 ' 'Digo isso pois jamais pensaria em procurar a verificação da session ativa no "nav.asp", mesmo que ele esteja
 ' 'em todas as páginas.
 '
 %>

  <!-- Navbar -->
  <nav class="main-header navbar navbar-expand navbar-white navbar-light">
    <!-- Left navbar links -->
    <ul class="navbar-nav">
      <li class="nav-item">
        <a class="nav-link" data-widget="pushmenu" href="#" role="button"><i class="fas fa-bars"></i></a>
      </li>
      <li class="nav-item d-none d-sm-inline-block">
        <a href="home.asp" class="nav-link">Home</a>
      </li>

        <!-- Right navbar links -->
    </ul>
    <ul class="navbar-nav ml-auto">
      <%
        If Session("usuario") = "bruno.barreto" Or Session("usuario") = "ramon.xavier" Or Session("usuario") = "andre.santos" Or Session("usuario") = "pericles.pilger" Or Session("usuario") = "andre.barros" Or Session("usuario") = "veronica.costa" Then 'VERIFICAR RECURSO HABILITADO
      %>
        <li class="nav-item">
          <%
          If Request.Form("perfil") <> "" Then
            Session("codigo_perfil") = CInt(Request.Form("perfil"))
          End If
          %>
          <form name="atualiza_perfil" method="post">
            <select name="perfil" class="form-control" onchange="this.form.submit();">
              <%
              abre_conexao()

              sqlPer = "select codigo, nome from perfil order by nome"
              Set rsPer = conn.execute(sqlPer)

              While Not rsPer.eof
              %>
                <option value="<%response.write rsPer("codigo")%>" <%
   If rsPer("codigo") = Session("codigo_perfil") Then Response.Write "selected" End If
 %>><%
  Response.Write rsPer("nome")
%></option>
              <%
              rsPer.MoveNext
              Wend

              fecha_conexao()
              %>
            </select>
          </form>
        </li>
      <%
        End If
      %>
      <li style="cursor: pointer;"class="nav-item text-center">
        <a class="nav-link" data-toggle="modal" data-target="#modal-funcoes">
          <i class="fas fa-book"></i><br>
          <span style="font-size: 12px; position: relative; top: -10px;"><b>Normas de Uso</b></span>
        </a>
      </li>
    </ul>
  </nav>
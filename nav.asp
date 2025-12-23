<!--#INCLUDE file="alert.asp" -->
<!--#INCLUDE file="helpers/ExpiredSession.asp" -->

 <%
' 'TODO: Esse tipo de lógica deveria estar em um arquivo "common.asp" ou algo do genero, importado em todos os asps.
' 'Esse "common.asp" deve ter uma série de verificações para evitar reimportar páginas de maneira repetida
' 'Digo isso pois jamais pensaria em procurar a verificação da session ativa no "nav.asp", mesmo que ele esteja
' 'em todas as páginas.
' %>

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
      <%If session("usuario") = "bruno.barreto" or session("usuario") = "ramon.xavier" or session("usuario") = "andre.santos" or session("usuario") = "pericles.pilger" or session("usuario") = "andre.barros" or session("usuario") = "veronica.costa" Then 'VERIFICAR RECURSO HABILITADO%>
        <li class="nav-item">
          <%
          if request.form("perfil") <> "" then
            session("codigo_perfil") = cint(request.form("perfil"))
          end if
          %>
          <form name="atualiza_perfil" method="post">
            <select name="perfil" class="form-control" onchange="this.form.submit();">
              <%
              abre_conexao()
              
              sqlPer = "select codigo, nome from perfil order by nome"
              set rsPer = conn.execute(sqlPer)
              
              while not rsPer.eof
              %>
                <option value="<%response.write rsPer("codigo")%>" <%if rsPer("codigo") = session("codigo_perfil") then response.write "selected" end if%>><%response.write rsPer("nome")%></option>
              <%
              rsPer.movenext
              wend
              
              fecha_conexao()
              %>
            </select>
          </form>
        </li>
      <%end if%>
      <li style="cursor: pointer;"class="nav-item text-center">
        <a class="nav-link" data-toggle="modal" data-target="#modal-funcoes">
          <i class="fas fa-book"></i><br>
          <span style="font-size: 12px; position: relative; top: -10px;"><b>Normas de Uso</b></span>
        </a>
      </li>
    </ul>
  </nav>

<!--#INCLUDE file="termos.asp" -->


<%
recursos = List_recursos("navegador.asp", Session("codigo_perfil"))
%>
<style>
/* quando o menu fixa */
.fixed-nav {
    position: fixed;
    top: 0;
    left: calc(250px + 15px); /* largura do sidebar + gap */
    right: 15px;              /* igual margem container */
    z-index: 1030;
}

/* compensa altura do menu fixo quando rolar até um id */
[id] {
  scroll-margin-top: 150px; /* altura do menu fixo + folga */
}

/* animação de piscar */
@keyframes blink-bg {
  0%   { background-color: #edb100; }
  50%  { background-color: transparent; }
  100% { background-color: #edb100; }
}
.highlight {
  animation: blink-bg 1s ease-in-out 1;  /* 1 vez */
}
</style>

<div id="nav-bar" class="card-body nav-bar">
  <div class="card card-success callout callout-success modal-content p-3">
    <div class="row align-items-center">
      <div class="col-md-8">
        <button onclick="scrollAndHighlight('#evolucao')" class="btn btn-success">EVOLUÇÃO</button>
        <button onclick="scrollAndHighlight('#cid2')" class="btn btn-success">HD</button>
        <button onclick="scrollAndHighlight('#destino')" class="btn btn-success">DESTINO</button>
        <button onclick="scrollAndHighlight('#parecer')" class="btn btn-success">PARECER</button>
        <button onclick="scrollAndHighlight('#procedimento')" class="btn btn-success">PROCEDIMENTO</button>
        <button onclick="scrollAndHighlight('#dieta')" class="btn btn-success">DIETA</button>
        <button onclick="scrollAndHighlight('#prescricao')" class="btn btn-success">PRESCRIÇÃO</button>
        <button onclick="scrollAndHighlight('#cuidados')" class="btn btn-success">CUIDADOS</button>
        <!-- <button onclick="scrollAndHighlight('#notificacao')" class="btn btn-success">NOTIFICAÇÃO</button> -->
      </div>
      <div class="col-md-4 text-right">
		<%If Exibe_recurso(recursos, "botao-andamento") Then%>
			<button class="btn btn-success" style="background-color:#155724;border-color:#155724;" onclick="window.location.href='movimentacao-andamento.asp?pid=<%=codigo%>'">Andamento</button>
		<%end if%>
		<%If Exibe_recurso(recursos, "botao-desfecho") Then%>
			<button class="btn btn-success" style="background-color:#155724;border-color:#155724;" onclick="window.location.href='movimentacao-desfecho.asp?pid=<%=codigo%>'">Desfecho</button>
		<%end if%>
        <button class="btn btn-success" style="background-color:#155724;border-color:#155724;" onclick="window.location.href='movimentacao-ver.asp?pid=<%=codigo%>'">Visualizar</button>
      </div>
    </div>
  </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", function() {
  const nav = document.getElementById("nav-bar");
  const navOffsetTop = nav.offsetTop;

  window.addEventListener("scroll", function() {
    if (window.scrollY > navOffsetTop) {
      nav.classList.add("fixed-nav");
      document.body.style.paddingTop = nav.offsetHeight + "px";
    } else {
      nav.classList.remove("fixed-nav");
      document.body.style.paddingTop = "0";
    }
  });
});

// função corrigida
function scrollAndHighlight(hash) {
  const target = document.querySelector(hash);
  if (!target) return;

  const nav = document.getElementById("nav-bar");
  const offset = nav.offsetHeight + 8; // sempre calcula como fixo
  const top = target.getBoundingClientRect().top + window.pageYOffset - offset;

  window.scrollTo({ top, behavior: "smooth" });

  // piscar
  target.classList.remove("highlight");
  void target.offsetWidth;
  target.classList.add("highlight");
}
</script>
<%
recursos = List_recursos(Request.ServerVariables("SCRIPT_NAME"), Session("codigo_perfil")) 'INCLUIR PARA VERIFICAÇÂO DE RECURSOS
%>

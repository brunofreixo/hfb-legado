
<style>
.fixed-nav {
    position: fixed;
    top: 0;
    width: 85%;
    z-index: 1; 
}

</style>

<div id="nav-bar" class="card-body nav-bar">
    <div class="card card-success callout callout-success modal-content p-3">
        <div class="row align-items-center">
            <div class="col-md-9">
                <button onclick="location.href='#sinais-vitais'" class="btn btn-success">EVOLUÇÃO</button>
                <button onclick="location.href='#evolucao'" class="btn btn-success">CID</button>
                <button onclick="location.href='#cid2'" class="btn btn-success">DESTINO</button>
                <button onclick="location.href='#destino'" class="btn btn-success">PARECER</button>
                <button onclick="location.href='#parecer'" class="btn btn-success">PROCEDIMENTO</button>
                <button onclick="location.href='#parecer'" class="btn btn-success">DIETA</button>
                <button onclick="location.href='#dieta'" class="btn btn-success">PRESCRIÇÃO</button>
                <button onclick="location.href='#prescricao'" class="btn btn-success">CUIDADOS</button>
            </div>
            <div class="col-md-3">
            <button class="btn btn-success" style="background-color: #155724; border-color: #155724;"onclick="window.location.href='movimentacao-andamento.asp?pid=<%=codigo%>'">Andamento</button>
            <button class="btn btn-success" style="background-color: #155724; border-color: #155724;"onclick="window.location.href='movimentacao-desfecho.asp?pid=<%=codigo%>'">Desfecho</button>
            <button class="btn btn-success" style="background-color: #155724; border-color: #155724;"onclick="window.location.href='movimentacao-ver.asp?pid=<%=codigo%>'">Visualizar</button>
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
            document.body.style.paddingTop = nav.offsetHeight + "px"; // evita que o conteúdo suba
        } else {
            nav.classList.remove("fixed-nav");
            document.body.style.paddingTop = "0";
        }
    });
});
</script>
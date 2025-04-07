<!-- TODO: Verificar a melhor forma de criar esse componente -->
<style>
.hora-container {
    height: 20vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-size: 3rem;
    font-weight: bold;
    background-color: #495057;
    border-radius: 8px;
    margin-bottom: 1rem;
}
</style>

<script>
    // Inicializar relógio
    function atualizarRelogio() {
        const now = new Date();
        const horas = now.getHours().toString().padStart(2, '0');
        const minutos = now.getMinutes().toString().padStart(2, '0');
        const segundos = now.getSeconds().toString().padStart(2, '0');
        document.getElementById('horaAtual').textContent = `${horas}:${minutos}:${segundos}`;
    }
    setInterval(atualizarRelogio, 1000);
    atualizarRelogio();
</script>

<div class="hora-container" id="horaAtual">00:00:00</div>
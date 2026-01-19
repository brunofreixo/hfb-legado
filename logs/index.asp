<%@ Language="VBScript" %>
<!--#INCLUDE file="../environment.asp" -->
<%
    Dim pageTitle, apiLogsUrl
    pageTitle = "Sistema de Logs - HFBWeb Movimentação"
    
    ' Usar LogsEndpoint do environment.asp
    apiLogsUrl = configData("LogsEndpoint")
    If apiLogsUrl = "" Then
        apiLogsUrl = configData("HttpEndpoint")
    End If
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %></title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    
    <style>
        .log-viewer {
            background: #1e1e1e;
            color: #d4d4d4;
            font-family: 'Consolas', 'Monaco', monospace;
            font-size: 12px;
            max-height: 500px;
            overflow-y: auto;
            border-radius: 5px;
        }
        
        .log-line {
            padding: 5px 10px;
            border-bottom: 1px solid #333;
            word-wrap: break-word;
        }
        
        .log-line:hover {
            background: #2d2d30;
        }
        
        .level-ERROR { color: #ff6b6b; }
        .level-WARN { color: #ffd93d; }
        .level-INFO { color: #6bcf7f; }
        .level-DEBUG { color: #74b9ff; }
        .level-FATAL { 
            color: #ffffff; 
            background: #d63031; 
            font-weight: bold; 
        }
        
        .timestamp { 
            color: #a0a0a0; 
            font-size: 10px; 
        }
        
        .log-message { 
            margin-left: 10px; 
        }
        
        .log-data {
            color: #ce9178;
            margin-left: 20px;
            font-size: 11px;
        }
        
        .live-indicator {
            display: inline-block;
            width: 10px;
            height: 10px;
            background: #28a745;
            border-radius: 50%;
            animation: pulse 1.5s infinite;
        }
        
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.5; }
            100% { opacity: 1; }
        }
        
        /* Custom styles for log viewer */
        .log-entry {
            font-family: 'Courier New', monospace;
            font-size: 0.9em;
        }
    </style>
</head>

<body class="bg-light">
    <!-- Navbar simples -->
    <nav class="navbar navbar-dark bg-dark">
        <div class="container-fluid">
            <span class="navbar-brand mb-0 h1">
                <i class="fas fa-file-alt me-2"></i>
                Sistema de Logs - HFBWeb Movimentação
            </span>
            <div class="d-flex">
                <a href="../" class="btn btn-outline-light btn-sm me-2">
                    <i class="fas fa-arrow-left"></i> Voltar
                </a>
                <button class="btn btn-outline-light btn-sm" onclick="refreshLogs()">
                    <i class="fas fa-sync-alt"></i> Atualizar
                </button>
            </div>
        </div>
    </nav>

    <!-- Content Wrapper -->
    <div class="container-fluid mt-4">
                    
                    <!-- Informações do Sistema -->
                    <div class="alert alert-info">
                        <h5><i class="fas fa-info-circle me-2"></i>Sistema de Logs</h5>
                        <p class="mb-0">
                            Monitore os logs da aplicação Node.js em tempo real. 
                            Sistema integrado com Nginx (Node.js) + IIS (ASP).
                        </p>
                    </div>

                    <!-- Estatísticas -->
                    <div class="row mb-4">
                        <div class="col-lg-3 col-6">
                            <div class="card bg-info text-white">
                                <div class="card-body text-center">
                                    <h3 id="totalFiles">-</h3>
                                    <p class="mb-0">Total de Arquivos</p>
                                    <i class="fas fa-files fa-2x mt-2"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-3 col-6">
                            <div class="card bg-success text-white">
                                <div class="card-body text-center">
                                    <h3 id="totalSize">-</h3>
                                    <p class="mb-0">Tamanho Total</p>
                                    <i class="fas fa-hdd fa-2x mt-2"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-3 col-6">
                            <div class="card bg-warning text-dark">
                                <div class="card-body text-center">
                                    <h3 id="totalLines">-</h3>
                                    <p class="mb-0">Linhas Estimadas</p>
                                    <i class="fas fa-lines fa-2x mt-2"></i>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-3 col-6">
                            <div class="card bg-danger text-white">
                                <div class="card-body text-center">
                                    <p id="lastUpdate" class="h3">-</p>
                                    <p class="mb-0">Última Atualização</p>
                                    <i class="fas fa-clock fa-2x mt-2"></i>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <!-- Painel de Controle -->
                        <div class="col-md-4">
                            <!-- Filtros -->
                            <div class="card">
                                <div class="card-header">
                                    <h3 class="card-title">
                                        <i class="fas fa-filter me-2"></i>Filtros e Controles
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <div class="form-group mb-3">
                                        <label class="form-label">Arquivo de Log</label>
                                        <select class="form-select" id="logFileSelect">
                                            <option value="app.log">app.log (Principal)</option>
                                            <option value="error.log">error.log (Apenas Erros)</option>
                                        </select>
                                    </div>

                                    <div class="form-group mb-3">
                                        <label class="form-label">Nível</label>
                                        <select class="form-select" id="levelFilter">
                                            <option value="">Todos os níveis</option>
                                            <option value="ERROR">ERROR</option>
                                            <option value="WARN">WARN</option>
                                            <option value="INFO">INFO</option>
                                            <option value="DEBUG">DEBUG</option>
                                            <option value="FATAL">FATAL</option>
                                        </select>
                                    </div>

                                    <div class="form-group mb-3">
                                        <label class="form-label">Buscar Texto</label>
                                        <input type="text" class="form-control" id="searchFilter" 
                                               placeholder="Buscar nas mensagens...">
                                    </div>

                                    <div class="form-group mb-3">
                                        <label class="form-label">Número de Linhas</label>
                                        <select class="form-select" id="linesCount">
                                            <option value="50">50 linhas</option>
                                            <option value="100" selected>100 linhas</option>
                                            <option value="200">200 linhas</option>
                                            <option value="500">500 linhas</option>
                                        </select>
                                    </div>

                                    <div class="d-grid gap-2">
                                        <button class="btn btn-primary" onclick="loadLogs()">
                                            <i class="fas fa-search me-2"></i>Carregar Logs
                                        </button>

                                        <button class="btn btn-success" onclick="toggleLiveLogs()">
                                            <i class="fas fa-play me-2"></i><span id="liveButtonText">Iniciar Tempo Real</span>
                                        </button>
                                    </div>
                                </div>
                            </div>

                            <!-- Lista de Arquivos -->
                            <div class="card mt-3">
                                <div class="card-header d-flex justify-content-between align-items-center">
                                    <h3 class="card-title">
                                        <i class="fas fa-folder me-2"></i>Arquivos de Log
                                    </h3>
                                    <button class="btn btn-sm btn-outline-primary" onclick="loadLogFiles()">
                                        <i class="fas fa-sync"></i>
                                    </button>
                                </div>
                                <div class="card-body p-0">
                                    <div id="logFilesList" class="list-group list-group-flush">
                                        <div class="list-group-item text-center">
                                            <div class="spinner-border spinner-border-sm" role="status">
                                                <span class="visually-hidden">Carregando...</span>
                                            </div>
                                            Carregando arquivos...
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Visualizador de Logs -->
                        <div class="col-md-8">
                            <div class="card">
                                <div class="card-header d-flex justify-content-between align-items-center">
                                    <h3 class="card-title">
                                        <i class="fas fa-terminal me-2"></i>
                                        Visualizador de Logs
                                        <span class="live-indicator ms-2" title="Status da conexão"></span>
                                    </h3>
                                    <div>
                                        <button class="btn btn-sm btn-outline-danger me-2" onclick="clearCurrentLog()">
                                            <i class="fas fa-trash"></i> Limpar
                                        </button>
                                        <button class="btn btn-sm btn-outline-success" onclick="downloadCurrentLog()">
                                            <i class="fas fa-download"></i> Download
                                        </button>
                                    </div>
                                </div>
                                <div class="card-body p-0">
                                    <div id="logViewer" class="log-viewer">
                                        <div class="p-4 text-center text-muted">
                                            <i class="fas fa-file-alt fa-3x mb-3"></i>
                                            <p>Clique em "Carregar Logs" para visualizar os logs</p>
                                        </div>
                                    </div>
                                </div>
                                <div class="card-footer">
                                    <small class="text-muted">
                                        <span id="logInfo">Pronto para carregar logs</span>
                                    </small>
                                </div>
                            </div>
                        </div>
                    </div>
        </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        const API_BASE_URL = '<%= apiLogsUrl %>/api/logs';
        let liveLogsEventSource = null;
        let isLiveMode = false;

        // Carregamento inicial
        document.addEventListener('DOMContentLoaded', function() {
            loadLogFiles();
            loadLogStats();
        });

        // Carregar estatísticas dos logs
        async function loadLogStats() {
            try {
                const response = await fetch(`${API_BASE_URL}/stats`);
                const result = await response.json();
                
                if (result.success) {
                    const data = result.data;
                    document.getElementById('totalFiles').textContent = data.totalFiles;
                    document.getElementById('totalSize').textContent = data.totalSize;
                    document.getElementById('totalLines').textContent = data.estimatedLines.toLocaleString();
                    document.getElementById('lastUpdate').innerHTML = 
                        '<small>' + new Date().toLocaleString('pt-BR') + '</small>';
                }
            } catch (error) {
                console.error('Erro ao carregar estatísticas:', error);
                showToast('Erro ao carregar estatísticas dos logs', 'error');
            }
        }

        // Carregar lista de arquivos
        async function loadLogFiles() {
            try {
                const response = await fetch(`${API_BASE_URL}`);
                const result = await response.json();
                
                if (result.success) {
                    const filesList = document.getElementById('logFilesList');
                    filesList.innerHTML = '';
                    
                    result.data.forEach(file => {
                        const item = document.createElement('div');
                        item.className = 'list-group-item list-group-item-action';
                        item.style.cursor = 'pointer';
                        item.innerHTML = `
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <h6 class="mb-1">${file.name}</h6>
                                    <small class="text-muted">${file.modifiedLocal}</small>
                                </div>
                                <span class="badge bg-primary">${file.size}</span>
                            </div>
                        `;
                        item.onclick = () => selectLogFile(file.name);
                        filesList.appendChild(item);
                    });
                }
            } catch (error) {
                console.error('Erro ao carregar arquivos:', error);
                document.getElementById('logFilesList').innerHTML = 
                    '<div class="list-group-item text-danger">Erro ao carregar arquivos</div>';
            }
        }

        // Selecionar arquivo de log
        function selectLogFile(fileName) {
            document.getElementById('logFileSelect').value = fileName;
            loadLogs();
        }

        // Carregar logs
        async function loadLogs() {
            const fileName = document.getElementById('logFileSelect').value;
            const level = document.getElementById('levelFilter').value;
            const search = document.getElementById('searchFilter').value;
            const lines = document.getElementById('linesCount').value;
            
            const logViewer = document.getElementById('logViewer');
            logViewer.innerHTML = '<div class="p-4 text-center"><div class="spinner-border" role="status"></div><p class="mt-2">Carregando logs...</p></div>';
            
            try {
                const params = new URLSearchParams({
                    lines: lines,
                    fromEnd: 'true'
                });
                
                if (level) params.append('level', level);
                if (search) params.append('search', search);
                
                const response = await fetch(`${API_BASE_URL}/${fileName}/content?${params}`);
                const result = await response.json();
                
                if (result.success) {
                    displayLogs(result.data);
                    document.getElementById('logInfo').textContent = 
                        `${result.data.returnedLines} de ${result.data.totalLines} linhas | Arquivo: ${result.data.fileName}`;
                } else {
                    logViewer.innerHTML = '<div class="p-4 text-center text-danger">Erro ao carregar logs</div>';
                }
            } catch (error) {
                console.error('Erro ao carregar logs:', error);
                logViewer.innerHTML = '<div class="p-4 text-center text-danger">Erro de conexão com o servidor de logs</div>';
            }
        }

        // Exibir logs
        function formatTimestamp(ts) {
            if (!ts) return '';
            // Se for número ou string numérica
            if (!isNaN(ts) && ts.toString().length > 10) {
                return new Date(Number(ts)).toLocaleString('pt-BR');
            }
            return ts;
        }

        function displayLogs(data) {
            const logViewer = document.getElementById('logViewer');
            logViewer.innerHTML = '';
            
            if (data.lines.length === 0) {
                logViewer.innerHTML = '<div class="p-4 text-center text-muted">Nenhum log encontrado com os filtros aplicados</div>';
                return;
            }
            
            data.lines.forEach(line => {
                const logLine = document.createElement('div');
                logLine.className = `log-line level-${line.level}`;
                
                let dataContent = '';
                if (Object.keys(line.data).length > 0) {
                    dataContent = `<div class="log-data">${JSON.stringify(line.data, null, 2)}</div>`;
                }
                
                logLine.innerHTML = `
                    <span class="timestamp">[${formatTimestamp(line.timestamp)}]</span>
                    <span class="fw-bold">${line.level}:</span>
                    <span class="log-message">${line.message}</span>
                    ${dataContent}
                `;
                
                logViewer.appendChild(logLine);
            });
            
            // Auto scroll para o final
            logViewer.scrollTop = logViewer.scrollHeight;
        }

        // Logs em tempo real
        function toggleLiveLogs() {
            if (isLiveMode) {
                stopLiveLogs();
            } else {
                startLiveLogs();
            }
        }

        function startLiveLogs() {
            const fileName = document.getElementById('logFileSelect').value;
            
            try {
                liveLogsEventSource = new EventSource(`${API_BASE_URL}/live?fileName=${fileName}`);
                
                liveLogsEventSource.onmessage = function(event) {
                    const data = JSON.parse(event.data);
                    displayLogs({ lines: data.logs, fileName: fileName, totalLines: data.logs.length, returnedLines: data.logs.length });
                };
                
                liveLogsEventSource.onerror = function(error) {
                    console.error('Erro no EventSource:', error);
                    stopLiveLogs();
                    showToast('Conexão com logs ao vivo perdida', 'error');
                };
                
                isLiveMode = true;
                document.getElementById('liveButtonText').innerHTML = '<i class="fas fa-stop me-2"></i>Parar Tempo Real';
                document.querySelector('.live-indicator').style.background = '#28a745';
                
                showToast('Logs em tempo real iniciados', 'success');
            } catch (error) {
                console.error('Erro ao iniciar logs ao vivo:', error);
                showToast('Erro ao iniciar logs em tempo real', 'error');
            }
        }

        function stopLiveLogs() {
            if (liveLogsEventSource) {
                liveLogsEventSource.close();
                liveLogsEventSource = null;
            }
            
            isLiveMode = false;
            document.getElementById('liveButtonText').innerHTML = '<i class="fas fa-play me-2"></i>Iniciar Tempo Real';
            document.querySelector('.live-indicator').style.background = '#6c757d';
            
            showToast('Logs em tempo real parados', 'info');
        }

        // Download do log atual
        function downloadCurrentLog() {
            const fileName = document.getElementById('logFileSelect').value;
            window.open(`${API_BASE_URL}/${fileName}/download`, '_blank');
            showToast('Download iniciado', 'success');
        }

        // Limpar log atual
        async function clearCurrentLog() {
            const fileName = document.getElementById('logFileSelect').value;
            
            if (confirm(`Tem certeza que deseja limpar o arquivo ${fileName}?\\nUm backup será criado automaticamente.`)) {
                try {
                    const response = await fetch(`${API_BASE_URL}/${fileName}/clear`, {
                        method: 'DELETE'
                    });
                    
                    const result = await response.json();
                    
                    if (result.success) {
                        showToast(`Arquivo limpo! Backup: ${result.data.backup}`, 'success');
                        loadLogs();
                        loadLogFiles();
                        loadLogStats();
                    } else {
                        showToast('Erro ao limpar arquivo: ' + result.message, 'error');
                    }
                } catch (error) {
                    showToast('Erro de conexão ao limpar arquivo', 'error');
                    console.error(error);
                }
            }
        }

        // Função auxiliar para exibir toast
        function showToast(message, type = 'info') {
            // Implementação simples de toast com Bootstrap
            const bgClass = type === 'error' ? 'bg-danger' : `bg-${type}`;
            const toastContainer = $('#toast-container');
            if (toastContainer.length === 0) {
                $('body').append('<div id="toast-container" class="position-fixed top-0 end-0 p-3" style="z-index: 1055;"></div>');
            }
            
            const toast = $(`
                <div class="toast" role="alert" aria-live="assertive" aria-atomic="true">
                    <div class="toast-header ${bgClass} text-white">
                        <strong class="me-auto">Sistema de Logs</strong>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="toast"></button>
                    </div>
                    <div class="toast-body">${message}</div>
                </div>
            `);
            
            $('#toast-container').append(toast);
            const toastElement = new bootstrap.Toast(toast[0]);
            toastElement.show();
            
            setTimeout(() => toast.remove(), 5000);
        }

        // Atualizar tudo
        function refreshLogs() {
            loadLogs();
            loadLogFiles();
            loadLogStats();
        }

        // Auto-refresh a cada 30 segundos se não estiver em modo live
        setInterval(() => {
            if (!isLiveMode) {
                loadLogStats();
            }
        }, 30000);
    </script>
</body>
</html>
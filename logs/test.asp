<%@ Language="VBScript" %>
<!--#INCLUDE file="../environment.asp" -->
<%
    Dim pageTitle
    pageTitle = "Sistema de Logs - HFBWeb Movimentação"
    
    ' Usar LogsEndpoint do environment.asp
    Dim apiLogsUrl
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
    </style>
</head>

<body class="bg-light">
    <nav class="navbar navbar-dark bg-dark">
        <div class="container-fluid">
            <span class="navbar-brand mb-0 h1">
                <i class="fas fa-file-alt me-2"></i>
                Sistema de Logs - HFBWeb Movimentação
            </span>
            <div class="d-flex">
                <span id="connectionStatus" class="text-light me-3">
                    <span class="live-indicator"></span> Teste Conexão
                </span>
                <button class="btn btn-outline-light btn-sm" onclick="refreshLogs()">
                    <i class="fas fa-sync-alt"></i> Atualizar
                </button>
            </div>
        </div>
    </nav>

    <div class="container-fluid mt-4">
        <!-- Informações do Sistema -->
        <div class="alert alert-warning">
            <h5><i class="fas fa-exclamation-triangle me-2"></i>Modo de Teste</h5>
            <p class="mb-0">
                Esta é uma versão simplificada para teste. Sem includes ou dependências externas.
                API configurada para: <strong><%= apiLogsUrl %></strong>
            </p>
        </div>

        <!-- Estatísticas -->
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h6 class="card-title">
                            <i class="fas fa-files text-primary"></i> Total de Arquivos
                        </h6>
                        <h4 id="totalFiles">-</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h6 class="card-title">
                            <i class="fas fa-hdd text-success"></i> Tamanho Total
                        </h6>
                        <h4 id="totalSize">-</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h6 class="card-title">
                            <i class="fas fa-lines text-warning"></i> Status API
                        </h6>
                        <h4 id="apiStatus">Testando...</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card">
                    <div class="card-body text-center">
                        <h6 class="card-title">
                            <i class="fas fa-clock text-info"></i> Última Verificação
                        </h6>
                        <h6 id="lastUpdate">-</h6>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <!-- Painel de Controle -->
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title">
                            <i class="fas fa-cog me-2"></i>Teste de Conexão
                        </h5>
                    </div>
                    <div class="card-body">
                        <button class="btn btn-primary w-100 mb-2" onclick="testConnection()">
                            <i class="fas fa-plug me-2"></i>Testar API Node.js
                        </button>
                        
                        <button class="btn btn-success w-100 mb-2" onclick="loadLogs()">
                            <i class="fas fa-download me-2"></i>Carregar Logs
                        </button>
                        
                        <hr>
                        
                        <div class="mb-3">
                            <label class="form-label">Arquivo de Log</label>
                            <select class="form-select" id="logFileSelect">
                                <option value="app.log">app.log</option>
                                <option value="error.log">error.log</option>
                            </select>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label">Número de Linhas</label>
                            <select class="form-select" id="linesCount">
                                <option value="50">50 linhas</option>
                                <option value="100" selected>100 linhas</option>
                            </select>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Visualizador de Logs -->
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        <h5 class="card-title">
                            <i class="fas fa-terminal me-2"></i>
                            Visualizador de Logs (Teste)
                        </h5>
                    </div>
                    <div class="card-body p-0">
                        <div id="logViewer" class="log-viewer">
                            <div class="p-4 text-center text-muted">
                                <i class="fas fa-file-alt fa-3x mb-3"></i>
                                <p>Clique em "Testar API" para verificar a conexão com o Node.js</p>
                                <p>URL da API: <code><%= apiLogsUrl %>/api/logs</code></p>
                            </div>
                        </div>
                    </div>
                    <div class="card-footer">
                        <small class="text-muted">
                            <span id="logInfo">Aguardando teste de conexão...</span>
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

        // Teste de conexão com a API
        async function testConnection() {
            const apiStatus = document.getElementById('apiStatus');
            const logViewer = document.getElementById('logViewer');
            
            apiStatus.textContent = 'Testando...';
            apiStatus.className = 'text-warning';
            
            logViewer.innerHTML = '<div class="p-4 text-center"><div class="spinner-border" role="status"></div><p class="mt-2">Testando conexão com API...</p></div>';
            
            try {
                const response = await fetch(`${API_BASE_URL}/stats`, {
                    method: 'GET',
                    headers: {
                        'Accept': 'application/json',
                    }
                });
                
                if (response.ok) {
                    const result = await response.json();
                    
                    apiStatus.textContent = '✅ Online';
                    apiStatus.className = 'text-success';
                    
                    document.getElementById('totalFiles').textContent = result.data.totalFiles || 0;
                    document.getElementById('totalSize').textContent = result.data.totalSize || '0 KB';
                    document.getElementById('lastUpdate').textContent = new Date().toLocaleString('pt-BR');
                    
                    logViewer.innerHTML = `
                        <div class="p-4 text-success">
                            <h5><i class="fas fa-check-circle me-2"></i>Conexão Estabelecida!</h5>
                            <p>API Node.js está funcionando corretamente.</p>
                            <p><strong>Arquivos encontrados:</strong> ${result.data.totalFiles}</p>
                            <p><strong>Tamanho total:</strong> ${result.data.totalSize}</p>
                            <hr>
                            <button class="btn btn-primary" onclick="loadLogs()">Carregar Logs Agora</button>
                        </div>
                    `;
                    
                    document.getElementById('logInfo').textContent = 'Conexão OK - Pronto para carregar logs';
                } else {
                    throw new Error(`HTTP ${response.status}: ${response.statusText}`);
                }
            } catch (error) {
                console.error('Erro na conexão:', error);
                
                apiStatus.textContent = '❌ Offline';
                apiStatus.className = 'text-danger';
                
                logViewer.innerHTML = `
                    <div class="p-4 text-danger">
                        <h5><i class="fas fa-exclamation-triangle me-2"></i>Erro de Conexão</h5>
                        <p><strong>Erro:</strong> ${error.message}</p>
                        <p><strong>URL tentada:</strong> ${API_BASE_URL}/stats</p>
                        <hr>
                        <h6>Possíveis causas:</h6>
                        <ul>
                            <li>Servidor Node.js não está rodando</li>
                            <li>Porta 3000 não está disponível</li>
                            <li>Configuração de CORS</li>
                            <li>Firewall bloqueando conexão</li>
                        </ul>
                        <button class="btn btn-warning" onclick="testConnection()">Tentar Novamente</button>
                    </div>
                `;
                
                document.getElementById('logInfo').textContent = `Erro: ${error.message}`;
            }
        }

        // Carregar logs
        async function loadLogs() {
            const fileName = document.getElementById('logFileSelect').value;
            const lines = document.getElementById('linesCount').value;
            const logViewer = document.getElementById('logViewer');
            
            logViewer.innerHTML = '<div class="p-4 text-center"><div class="spinner-border" role="status"></div><p class="mt-2">Carregando logs...</p></div>';
            
            try {
                const params = new URLSearchParams({
                    lines: lines,
                    fromEnd: 'true'
                });
                
                const response = await fetch(`${API_BASE_URL}/${fileName}/content?${params}`);
                const result = await response.json();
                
                if (result.success) {
                    displayLogs(result.data);
                    document.getElementById('logInfo').textContent = 
                        `${result.data.returnedLines} de ${result.data.totalLines} linhas | Arquivo: ${result.data.fileName}`;
                } else {
                    throw new Error(result.message || 'Erro desconhecido');
                }
            } catch (error) {
                console.error('Erro ao carregar logs:', error);
                logViewer.innerHTML = `
                    <div class="p-4 text-danger">
                        <h5><i class="fas fa-exclamation-triangle me-2"></i>Erro ao Carregar Logs</h5>
                        <p><strong>Erro:</strong> ${error.message}</p>
                        <button class="btn btn-primary" onclick="testConnection()">Testar Conexão Primeiro</button>
                    </div>
                `;
            }
        }

        // Exibir logs
        function displayLogs(data) {
            const logViewer = document.getElementById('logViewer');
            logViewer.innerHTML = '';
            
            if (data.lines.length === 0) {
                logViewer.innerHTML = '<div class="p-4 text-center text-muted">Nenhum log encontrado</div>';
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
                    <span class="timestamp">[${line.timestamp}]</span>
                    <span class="fw-bold">${line.level}:</span>
                    <span class="log-message">${line.message}</span>
                    ${dataContent}
                `;
                
                logViewer.appendChild(logLine);
            });
            
            logViewer.scrollTop = logViewer.scrollHeight;
        }

        // Atualizar
        function refreshLogs() {
            testConnection();
        }

        // Executar teste inicial
        document.addEventListener('DOMContentLoaded', function() {
            setTimeout(testConnection, 1000);
        });
    </script>
</body>
</html>
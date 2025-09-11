/* websocketClient.js: Cliente simples de WebSocket com callbacks por ação */
(function(window) {
    var socketClient = {};
    var ws = null;
    var websocketConfig = { url: null, retryInterval: 1000, maxInterval: 30000, enableUnlimitedRetires: false, maxRetries: 5, handlers: {} };

    let retryCount = 0;
    // Inicializa cliente com URL e callbacks
    socketClient.init = function(options) {
      websocketConfig.url = options.url;
      websocketConfig.retryInterval = options.retryInterval || websocketConfig.retryInterval;
      websocketConfig.handlers = options.handlers || {};
      websocketConfig.enableUnlimitedRetires = options.enableUnlimitedRetires || websocketConfig.enableUnlimitedRetires;
      connect();
    };
  
    function connect() 
    {
      if (!websocketConfig.url) {
        console.error('WebSocket URL não configurada');
        return;
      }
      ws = new WebSocket(websocketConfig.url);
  
      ws.onopen = function() {
        websocketConfig.retryInterval = 1000;
        websocketConfig.retryCount = 0;
        console.log('WebSocket conectado');
        if (websocketConfig.handlers.open) websocketConfig.handlers.open();
      };
  
      ws.onmessage = function(event) {
        try {
          var data = JSON.parse(event.data);
          var handler = websocketConfig.handlers[data.action];
          if (typeof handler === 'function') {
            handler(data.payload, data);
          } else if (websocketConfig.handlers.message) {
            // handler genérico
            websocketConfig.handlers.message(data);
          }
        } catch (e) {
          console.error('Erro processando mensagem WS', e);
        }
      };
  
      ws.onerror = function(err) {
        console.error('WebSocket erro', err);
        if (websocketConfig.handlers.error) websocketConfig.handlers.error(err);
      };
  
      ws.onclose = function() {
        console.warn('WebSocket fechado, reconectando em ' + websocketConfig.retryInterval + 'ms');

        if(!enableUnlimitedRetires)
        {
          if (retryCount < websocketConfig.maxRetries) 
          {
            retryConnection()
          }
          else
          {
            showPopup({ title: "Conexão com o Servidor falhou", icon: "error", text: "Múltiplas tentativas de conexão falharam. Por favor, recarregue a página ou procure o setor de TI." });
          }
        }
        else
        {
          retryConnection()
        }
      };
    }

    function retryConnection()
    {
      retryCount++;
      if (websocketConfig.handlers.close)
        websocketConfig.handlers.close();

      setTimeout(connect, websocketConfig.retryInterval);
      websocketConfig.retryInterval = Math.min(websocketConfig.maxInterval, websocketConfig.retryInterval * 2);
    }
  
    // Envia ação + payload
    socketClient.send = function(action, payload) {
      if (ws && ws.readyState === WebSocket.OPEN) {
        ws.send(JSON.stringify({ action: action, payload: payload }));
      } else {
        console.error('WebSocket não conectado');
      }
    };
  
    window.websocketClient = socketClient;
})(window);
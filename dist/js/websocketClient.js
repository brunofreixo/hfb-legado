/* websocketClient.js: Cliente simples de WebSocket com callbacks por ação */
(function(window) {
    var socketClient = {};
    var ws = null;
    var config = { url: null, retryInterval: 1000, maxInterval: 30000, maxRetries: 5, handlers: {} };

    let retryCount = 0;
    // Inicializa cliente com URL e callbacks
    socketClient.init = function(options) {
      config.url = options.url;
      config.retryInterval = options.retryInterval || config.retryInterval;
      config.handlers = options.handlers || {};
      connect();
    };
  
    function connect() 
    {
      if (!config.url) {
        console.error('WebSocket URL não configurada');
        return;
      }
      ws = new WebSocket(config.url);
  
      ws.onopen = function() {
        config.retryInterval = 1000;
        config.retryCount = 0;
        console.log('WebSocket conectado');
        if (config.handlers.open) config.handlers.open();
      };
  
      ws.onmessage = function(event) {
        try {
          var data = JSON.parse(event.data);
          var handler = config.handlers[data.action];
          if (typeof handler === 'function') {
            handler(data.payload, data);
          } else if (config.handlers.message) {
            // handler genérico
            config.handlers.message(data);
          }
        } catch (e) {
          console.error('Erro processando mensagem WS', e);
        }
      };
  
      ws.onerror = function(err) {
        console.error('WebSocket erro', err);
        if (config.handlers.error) config.handlers.error(err);
      };
  
      ws.onclose = function() {
        console.warn('WebSocket fechado, reconectando em ' + config.retryInterval + 'ms');
        if (retryCount < config.maxRetries) 
        {
          retryCount++;
          if (config.handlers.close)
            config.handlers.close();

          setTimeout(connect, config.retryInterval);
          config.retryInterval = Math.min(config.maxInterval, config.retryInterval * 2);
        }
        else
        {
          showPopup({ title: "Conexão com o Servidor falhou", icon: "error", text: "Múltiplas tentativas de conexão falharam. Por favor, recarregue a página ou procure o setor de TI." });
        }
      };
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
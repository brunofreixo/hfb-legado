/* websocketClient.js: Cliente simples de WebSocket com callbacks por ação */
(function(window) {
    var socketClient = {};
    var ws = null;
    var config = { url: null, retryInterval: 5000, handlers: {} };
  
    // Inicializa cliente com URL e callbacks
    socketClient.init = function(options) {
      config.url = options.url;
      config.retryInterval = options.retryInterval || config.retryInterval;
      config.handlers = options.handlers || {};
      connect();
    };
  
    function connect() {
      if (!config.url) {
        console.error('WebSocket URL não configurada');
        return;
      }
      ws = new WebSocket(config.url);
  
      ws.onopen = function() {
        console.log('WebSocket conectado');
        if (config.handlers.open) config.handlers.open();
      };
  
      ws.onmessage = function(event) {
        try {
          var data = JSON.parse(event.data);
          // Se existir handler para a ação, chama-o
          var h = config.handlers[data.action];
          if (typeof h === 'function') {
            h(data.payload, data);
          } else if (config.handlers.message) {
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
        if (config.handlers.close) config.handlers.close();
        setTimeout(connect, config.retryInterval);
      };
    }
  
    // Envia ação + payload ao servidor
    socketClient.send = function(action, payload) {
      if (ws && ws.readyState === WebSocket.OPEN) {
        ws.send(JSON.stringify({ action: action, payload: payload }));
      } else {
        console.error('WebSocket não conectado');
      }
    };
  
    window.websocketClient = socketClient;
  })(window);  
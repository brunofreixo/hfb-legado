(function(window) {
    var apiClient = {};
  
    function isValueValid(value) {
      return value != null && value !== '';
    }
  
    function filterEmptyValues(obj) {
      var filtered = {};
      for (var key in obj) {
        if (obj.hasOwnProperty(key) && isValueValid(obj[key])) {
          filtered[key] = obj[key];
        }
      }
      return filtered;
    }
  
    // Método GET
    apiClient.get = function(url) {
      return fetch(url, { method: 'GET' })
        .then(function(response) {
          if (!response.ok) throw new Error('HTTP ' + response.status);
          return response.json();
        });
    };
  
    // Método POST
    apiClient.post = function(url, data, opts) {
      return sendWithBody('POST', url, data, opts);
    };
  
    // Método PUT
    apiClient.put = function(url, data, opts) {
      return sendWithBody('PUT', url, data, opts);
    };
  
    // Método DELETE
    apiClient.delete = function(url, data, opts) {
      return sendWithBody('DELETE', url, data, opts);
    };
  
    // Função interna para enviar body em POST/PUT/DELETE
    function sendWithBody(method, url, data, opts) {
      opts = opts || {};
      var filteredData = filterEmptyValues(data || {});
      var isJson    = !!opts.json;
      var headers   = { 'Content-Type': isJson
                        ? 'application/json; charset=UTF-8'
                        : 'application/x-www-form-urlencoded; charset=UTF-8' };
      var body = isJson
        ? JSON.stringify(filteredData)
        : (new URLSearchParams(filteredData)).toString();
  
      return fetch(url, {
        method: method,
        headers: headers,
        body: body
      })
      .then(function(response) {
        if (!response.ok) {
          throw new Error('HTTP ' + response.status + ': ' + response.statusText);
        }
        return response.json();
      })
      .then(function(json) {
        // Se existir flag 'success', valide-a
        if (typeof json.success !== 'undefined' && !json.success) {
          throw new Error(json.message || 'Operação falhou');
        }
        return json;
      });
    }
  
    // Expõe no global
    window.apiClient = apiClient;
})(window);  
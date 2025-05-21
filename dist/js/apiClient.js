(function(window) {
    var apiClient = {};
    var baseUrl = '';
  
    /**
     * Configura a URL base para todas as requisições.
     * @param {string} urlBase - Ex: 'https://api.meuservidor.com'
     */
    apiClient.setBaseUrl = function(urlBase) {
      baseUrl = urlBase || '';
    };
  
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
  
    function buildUrl(path) {
      // Se path já for absoluto, retorna direto
      if (/^https?:\/\//i.test(path)) return path;
      // Garante que baseUrl não tenha '/' no fim e path comece com '/'
      var _base = baseUrl.replace(/\/+$/, '');
      var _path = path.charAt(0) === '/' ? path : '/' + path;
      return _base + _path;
    }
  
    // GET sem body
    apiClient.get = function(path) {
      var url = buildUrl(path);
      return fetch(url, { method: 'GET' })
        .then(function(response) {
          if (!response.ok) throw new Error('HTTP ' + response.status);
          return response.json();
        });
    };
  
    // POST
    apiClient.post = function(path, data, opts) {
      return sendWithBody('POST', path, data, opts);
    };
  
    // PUT
    apiClient.put = function(path, data, opts) {
      return sendWithBody('PUT', path, data, opts);
    };
  
    // DELETE
    apiClient.delete = function(path, data, opts) {
      return sendWithBody('DELETE', path, data, opts);
    };
  
    function sendWithBody(method, path, data, opts) {
      opts = opts || {};
      var url = buildUrl(path);
      var filteredData = filterEmptyValues(data || {});
      var isJson = !!opts.json;
      var headers = {
        'Content-Type': isJson
          ? 'application/json; charset=UTF-8'
          : 'application/x-www-form-urlencoded; charset=UTF-8'
      };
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
        if (typeof json.success !== 'undefined' && !json.success) {
          throw new Error(json.message || 'Operação falhou');
        }
        return json;
      });
    }
  
    // Expor globalmente
    window.apiClient = apiClient;
  })(window);
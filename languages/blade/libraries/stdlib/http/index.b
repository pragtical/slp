import http

/**
 * Sets the default request headers for the current module instance.
 *
 * This function returns HttpClient in order to allow for idiomatic
 * chaining such as:
 *
 * ```blade
 * import http
 * echo http.set_headers({
 *   'Authorization': 'Bearer SomeAPIBearerToken',
 *   'Host': 'example.com',
 * }).get('http://example.com/current-user').body.to_string()
 * ```
 *
 * @param dict headers
 * @returns HttpClient
 * @raises  Exception
 */
def set_headers(headers) {}

/**
 * Sends an Http GET request and returns an HttpResponse
 * or throws one of SocketException or Exception if it fails.
 *
 * @param string url
 * @param dict? headers
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def get(url, headers) {}

/**
 * Sends an Http POST request and returns an HttpResponse.
 *
 * @param string url
 * @param string|bytes|nil data
 * @param dict? headers
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def post(url, data, headers) {}

/**
 * Sends an Http PUT request and returns an HttpResponse.
 *
 * @param string url
 * @param string|bytes|nil data
 * @param dict? headers
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def put(url, data, headers) {}

/**
 * Sends an Http PATCH request and returns an HttpResponse.
 *
 * @param string url
 * @param string|bytes|nil data
 * @param dict? headers
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def patch(url, data, headers) {}

/**
 * Sends an Http DELETE request and returns an HttpResponse.
 *
 * @param string url
 * @param dict? headers
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def delete(url, headers) {}

/**
 * Sends an Http OPTIONS request and returns an HttpResponse.
 *
 * @param string url
 * @param dict? headers
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def options(url, headers) {}

/**
 * Sends an Http TRACE request and returns an HttpResponse.
 *
 * @param string url
 * @param dict? headers
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def trace(url, headers) {}

/**
 * Sends an Http HEAD request and returns an HttpResponse.
 *
 * @param string url
 * @param dict? headers
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def head(url, headers) {}

/**
 * Returns the default shared client.
 *
 * @returns HttpClient
 */
def client() {}

/**
 * Creates an new HttpServer instance.
 *
 * @param int port
 * @param string address
 * @returns HttpServer
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def server(port, address) {}

/**
 * Creates an new TLSServer instance.
 *
 * @param int port
 * @param string? host
 * @returns TLSServer
 * @throws Exception, SocketException, HttpException
 */
def tls_server(port, host) {}

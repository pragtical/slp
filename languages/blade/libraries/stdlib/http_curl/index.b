import http_curl

/**
 * Sets the request headers for the current module instance.
 *
 * This function returns HttpClient in order to allow for idiomatic
 * chaining such as:
 *
 * ```blade
 * import http_curl
 * echo http_curl.set_headers({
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
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def get(url) {}

/**
 * Sends an Http POST request and returns an HttpResponse.
 *
 * @param string url
 * @param string|bytes|nil data
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def post(url, data) {}

/**
 * Sends an Http PUT request and returns an HttpResponse.
 *
 * @param string url
 * @param string|bytes|nil data
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def put(url, data) {}

/**
 * Sends an Http DELETE request and returns an HttpResponse.
 *
 * @param string url
 * @returns HttpResponse
 * @raises  Exception
 * @raises  SocketException
 * @raises  HttpException
 */
def delete(url) {}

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
 * Returns the default client.
 *
 * @returns HttpClient
 */
def client() {}

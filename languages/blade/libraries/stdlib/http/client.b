import http.client

/**
 * Handles http requests.
 *
 * @note This client do not currently support the compress, deflate and gzip transfer encoding.
 */
class HttpClient {

  /**
   * The user agent of the client used to make the request.
   * Default value &mdash; `Blade HTTP Client/1.0`.
   * @type string
   */
  var user_agent

  /**
   * Indicates if we receive a redirect from a server, this flag tells us whether
   * we should follow it or not. Default value is `true`.
   * @type bool
   */
  var follow_redirect

  /**
   * Indicates if the site you're connecting to uses a different host name that what
   * they have mentioned in their server certificate's commonName (or subjectAltName)
   * fields, connection will fail. You can skip this check by setting to true, but this
   * will make the connection less secure.
   * @type bool
   */
  var verify_hostname

  /**
   * Indicates if you want to connect to a site who isn't using a certificate that is
   * signed by one of the certs in the CA bundle you have, you can skip the verification
   * of the server's certificate. This makes the connection A LOT LESS SECURE.
   * @type bool
   */
  var verify_peer

  /**
   * Import `http.client` and use `client.cookie_file`.
   */
  var cookie_file

  /**
   * The site that refers us to the current site
   * @type string
   */
  var referer

  /**
   * If you have a CA cert for the server stored someplace else than in the default bundle.
   * @type string
   */
  var ca_cert

  /**
   * The connect timeout duration in milliseconds. Default value is 60,000 (1 minute).
   * @type number
   */
  var connect_timeout

  /**
   * The receive timeout duration in milliseconds. Default value is 2,000 (2 seconds).
   * @type number
   */
  var receive_timeout

  /**
   * A dictionary of headers sent along with the request.
   * @type dict
   */
  var headers

  /**
   * Indicates whether to remove the expect header or not only applies to requests with
   * files in the body
   * @type bool
   */
  var no_expect

  /**
   * If the _base_url_ param is set, all calls to HTTP method functions will automatically
   * prepend requested url with the base url if they do not start with the base url.
   *
   * @param string? base_url: The base url for the HTTP client requests
   * @constructor
   */
  HttpClient(base_url) {}

  /**
   * Sends an Http request and returns a HttpResponse.
   *
   * @param string uri
   * @param string? method: Default value is `GET`.
   * @param string|dict|nil data
   * @param dict? headers: To override the instance options.
   *    This can be very useful if you want to reuse the same
   *    instance for multiple requests and headers scenarios.
   * @param dict? client request options
   * @returns HttpResponse
   * @raises  SocketException
   * @raises  Exception
   */
  send_request(uri, method, data, headers, options) {}

  /**
   * Sends an Http GET request and returns an HttpResponse.
   *
   * @param string url
   * @param dict? headers
   * @returns HttpResponse
   * @raises  Exception
   * @raises  SocketException
   * @raises  HttpException
   */
  get(url, headers) {}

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
  post(url, data, headers) {}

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
  put(url, data, headers) {}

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
  patch(url, data, headers) {}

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
  delete(url, headers) {}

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
  options(url, headers) {}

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
  trace(url, headers) {}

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
  head(url, headers) {}

}

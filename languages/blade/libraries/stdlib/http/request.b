import http.request

/**
 * Http request handler and object.
 *
 * @serializable
 * @printable
 */
class HttpRequest {

  /**
   * The original request URL as sent in the raw request.
   * @type string
   */
  var request_uri

  /**
   * The requested path or file. E.g. if the Request URI is `/users?sort=desc`,
   * then the path is `/users`.
   * @type string
   */
  var path

  /**
   * The HTTP method of the request: GET (the default), POST, PUT, etc.
   * @type string
   */
  var method

  /**
   * The hostname derived from the `Host` header or the first instance of
   * `X-Forwarded-Host` if set.
   * @type string
   */
  var host

  /**
   * The IP address of the remote client that initiated the request.
   * @type string
   */
  var ip

  /**
   * The IPv6 address of the remote client that initiated the request.
   * @type string
   */
  var ipv6

  /**
   * A dictionary containing the headers sent with the request.
   * @type dictionary
   */
  var headers

  /**
   * A dictionary containing the entries of the URI query string.
   * @type dictionary
   */
  var queries

  /**
   * A list or dictionary containing the cookies sent with the request.
   * @type {list|dictionary}
   */
  var cookies

  /**
   * A dictionary containing all data submitted in the request body.
   * @type dictionary
   */
  var body

  /**
   * A dictionary containing the data of all files uploaded in the request.
   * @type dictionary
   */
  var files

  /**
   * The HTTP version used for the request.
   * @type string
   */
  var http_version

  /**
   * Parses a raw HTTP request string into a correct HttpRequest.
   *
   * @param string raw_data
   * @param Socket|TLSSocket|nil client
   * @returns boolean
   */
  parse(raw_data, client) {}

  /**
   * Send HTTP requests to the given uri for the given method
   * and data (if given).
   *
   * @param url uri
   * @param string method
   * @param string|bytes|dict|nil data
   * @param dict? headers
   * @params dict? options
   */
  send(uri, method, data, headers, options) {}

  /**
   * Returns the request as a string.
   */
  to_string() {}

  /**
   * Returns the request as a JSON object.
   */
  to_json() {}

}

import http_curl.response

/**
 * Represents the response to an Http request.
 *
 * @serializable
 * @printable
 */
class HttpResponse {

  /**
   * The HTTP version of the response
   * @type string
   */
  var version

  /**
   * The HTTP response status code
   * @type number
   */
  var status

  /**
   * The HTTP response headers
   * @type dictionary
   */
  var headers

  /**
   * Total time taken for the HTTP request that generated this HttpResponse to complete
   * @type number
   */
  var time_taken

  /**
   * The number of times the HTTP request that generated this HttpResponse was redirected.
   * @type number
   */
  var redirects

  /**
   * The final URL that provided the HttpResponse. This will sometimes differ from the
   * original request URI.
   * @type string
   */
  var responder

  /**
   * The content of the HTTP response as bytes
   * @type bytes
   */
  var body

  /**
   * The cookies to be sent back to the client
   * @type list
   */
  var cookies

  /**
   * Import `http_curl.response` and use `instance.HttpResponse(body, status, headers, cookies, version, time_taken, redirects, responder)`.
   * @param string body
   * @param int status
   * @param dict headers
   * @param list[string] cookies
   * @param string version
   * @param number time_taken
   * @param int redirects
   * @param string responder
   * @constructor
   */
  HttpResponse(body, status, headers, cookies, version, time_taken, redirects, responder) {}

  /**
   * Writes data to the response stream.
   *
   * > This method should be prefered over writing directly to the body
   * > property to prevent unexpected behaviors.
   *
   * @param string|bytes data
   */
  write(data) {}

  /**
   * Writes a json encoded data to the response stream and sets the response
   * `Content-Type` to `application/json`. If the status code is given, the
   * response will be sent with the given status code.
   *
   * @param any data
   * @param number? status_code
   */
  json(data, status_code) {}

  /**
   * Writes a file into the response stream and sets the `Content-Type` to the
   * correct mimetype for the file. If the status code is given, the
   * response will be sent with the given status code.
   *
   * @param string path
   * @param number? status_code
   */
  file(path, status_code) {}

  /**
   * Sets a cookie to be send back to a client with the given _key_ and _value_.
   * When other parameters are given, they are used to construct a correct Set-Cookie
   * header based on their named properties.
   *
   * @param string key
   * @param string value
   * @param string? domain
   * @param string? path
   * @param string? expires
   * @param bool? secure
   * @param string? extras
   */
  set_cookie(key, value, domain, path, expires, secure, extras) {}

  /**
   * Redirects the client to a new location. This function simultaneously sets
   * the `Location` header and returns a 30x status code. If the `status`
   * parameter is not given, the function defaults to `302`.
   *
   * @param string location
   * @param string? status
   * @note When supplying a status, it must be a 30x
   * @throw HttpException
   */
  redirect(location, status) {}

  /**
   * Sets the content type of the HTTP response.
   *
   * @param string mimetype
   */
  content_type(mimetype) {}

}

import http.response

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
   * The final URL that provided the HttpResponse. This will sometimes
   * differ from the original request URI.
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
   * The SSL certificate for the secure connection. This is only available
   * when visiting HTTPS/SSL/TLS secured websites.
   *
   * @type dict|nil
   */
  var certificate

  /**
   * Import `http.response` and use `instance.HttpResponse(body, status, headers, cookies, version, time_taken, redirects, responder)`.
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
   * > This method should be preferred over writing directly to the body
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
   * A shorthand method that renders a template using  Blade's template
   * module default settings.
   *
   * Follow the [template module documentation](https://bladelang.org/standard/template)
   * to know more about setting up your project to render from templates.
   *
   * > **NOTE**
   * >
   * > The default template root directory is a directory called
   * > "templates" in the current working directory. To use render, ensure
   * > that the directory exists as the template instance used for `render()`
   * > does not have the `auto_init` parameter set to true. This is intentional
   * > to discourage misuse and/or unintended behaviors.
   *
   * Support for template rendering in HttpResponse class is lazy loaded and
   * will not be enabled until the first attempt to render a template. This
   * helps reduce the overhead for use cases where rending is never needed.
   *
   * @param string path
   * @param dict? variables
   */
  render(path, variables) {}

  /**
   * Sets the content type of the HTTP response.
   *
   * @param string mimetype
   */
  content_type(mimetype) {}

  /**
   * Returns the response details in a string
   */
  to_string() {}

  /**
   * Returns the body of an HTTP response as a string or an empty
   * string if the response is empty.
   *
   * @returns string
   */
  as_text() {}

  /**
   * Returns the body of an HTTP response as a dictionary.
   *
   * > **NOTE:**
   * >
   * > Call this method only if you're certain that the response
   * > is a JSON response or have set the header `Accepts` and/or
   * > `Content-Type` to accept only `application/json` responses
   * > only because the method will raise and Exception if the
   * > response does not contain a valid JSON in the body.
   *
   * @returns string
   * @raises Exception
   */
  as_dict() {}

  /**
   * Returns the response as a JSON object
   */
  to_json() {}

}

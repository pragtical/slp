import url

/**
 * Exception thrown when a url is malformed
 */
class UrlMalformedException < Exception {

  /**
   * Import `url` and use `instance.UrlMalformedException(message)`.
   * @param string message
   * @constructor
   */
  UrlMalformedException(message) {}

}

/**
 * The Url class provides functionalities for parsing and processing URLs.
 *
 * @serializable
 * @printable
 */
class Url {

  /**
   * The url scheme e.g. http, https, ftp, tcp etc.
   */
  var scheme

  /**
   * The host information contained in the url
   */
  var host

  /**
   * The port information contained in the url whenever the url doesn't
   * indicate, we try to make a best guess based on the scheme.
   */
  var port

  /**
   * The path of the URL.
   * @default /
   */
  var path

  /**
   * Hash information contained in the url and it's beginning is indicated by the
   * hash (#) sign. This value is especially relevant to some http/https urls
   * and are usually references to the content of the document
   * at the given url
   */
  var hash

  /**
   * Query/Search information contained in the url and it's beginning is indicated by the
   * question (?) sign. This value is especially relevant to some http/https urls and are
   * usually used to convey data to endpoint based on the GET method.
   */
  var query

  /**
   * Username information for authentication are sometimes embedded in urls. When such information
   * exist, this property holds the information
   */
  var username

  /**
   * Password information for authentication are sometimes embedded in urls. When such information
   * exist, this property holds the information
   */
  var password

  /**
   * `true` if the url contains the :// section. `false` otherwise.
   */
  var has_slash

  /**
   * `true` if the original url contains a path segment even if its just an `/` and false if the
   * path value of `/` was implied.
   * @type bool
   */
  var empty_path

  /**
   * Import `url` and use `instance.Url(scheme, host, port, path, query, hash, username, password, has_slash, empty_path)`.
   * @param string scheme
   * @param string host
   * @param string? port
   * @param string? path
   * @param string? query
   * @param string? hash
   * @param string? username
   * @param string? password
   * @param bool? has_slash
   * @param bool? empty_path
   * @constructor
   */
  Url(scheme, host, port, path, query, hash, username, password, has_slash, empty_path) {}

  /**
   * Returns the url authority.
   *
   * The authority component is preceded by a double slash ("//") and is
   * terminated by the next slash ("/"), question mark ("?"), or number
   * sign ("#") character, or by the end of the URI.
   *
   * @note mailto scheme does not have an authority. For this reason, mailto schemes return an empty string as authority.
   * @returns string
   */
  authority() {}

  /**
   * Returns true if the host of the url is a valid ipv4 address
   * and false otherwise.
   *
   * @returns bool
   */
  host_is_ipv4() {}

  /**
   * Returns true if the host of the url is a valid ipv6 address
   * and false otherwise.
   *
   * @returns bool
   */
  host_is_ipv6() {}

  /**
   * Returns absolute url string of the url object.
   *
   * @returns string
   */
  absolute_url() {}

  /**
   * Returns a string representation of the url object. This will
   * only be the same as the absolute url if the original string is
   * an absolute url.
   *
   * @returns string
   */
  to_string() {}

}

/**
 * URL-encodes a string
 *
 * This function is convenient when encoding a string to be used in
 * a query part of a URL, as a convenient way to pass variables to
 * the next page.
 *
 * If strict mode is enabled, space character is encoded with the
 * percent (%) sign in order to conform with RFC 3986. Otherwise,
 * is is encoded with the plus (+) sign in order to align with
 * the default encoding used by modern browsers.
 *
 * @param string url
 * @param bool? strict: Default value is `false`
 * @returns string
 */
def encode(url, strict) {}

/**
 * Decodes URL-encoded string. This function decodes any %## encoding in the given
 * string and plus symbols ('+') to a space character.
 *
 * @param string url
 * @returns string
 */
def decode(url) {}

/**
 * Parses given url string into a Url object. If the strict argument is
 * set to `true`, the parser will raise an Exception when it encounters
 * a malformed url.
 *
 * @param string url
 * @param bool? strict: Default value is `false`
 * @returns Url
 */
def parse(url, strict) {}

import haxe.http.HttpMethod;

/** HTTP defines methods (sometimes referred to as verbs) to indicate the desired action to be performed on the identified resource. What this resource represents, whether pre-existing data or data that is generated dynamically, depends on the implementation of the server. */
class HttpMethod {

  /** The CONNECT method converts the request connection to a transparent TCP/IP tunnel, usually to facilitate SSL-encrypted communication (HTTPS) through an unencrypted HTTP proxy. */
  var Connect: HttpMethod = "CONNECT"

  /** The DELETE method deletes the specified resource. */
  var Delete: HttpMethod = "DELETE"

  /** The GET method requests a representation of the specified resource. */
  var Get: HttpMethod = "GET"

  /** The HEAD method asks for a response identical to that of a GET request, but without the response body. This is useful for retrieving meta-information written in response headers, without having to transport the entire content. */
  var Head: HttpMethod = "HEAD"

  /** The OPTIONS method returns the HTTP methods that the server supports for the specified URL. This can be used to check the functionality of a web server by requesting * instead of a specific resource. */
  var Options: HttpMethod = "OPTIONS"

  /** The PATCH method applies partial modifications to a resource. */
  var Patch: HttpMethod = "PATCH"

  /** The POST method requests that the server accept the entity enclosed in the request as a new subordinate of the web resource identified by the URI. */
  var Post: HttpMethod = "POST"

  /** The PUT method requests that the enclosed entity be stored under the supplied URI. If the URI refers to an already existing resource, it is modified; if the URI does not point to an existing resource, then the server can create the resource with that URI. */
  var Put: HttpMethod = "PUT"

  /** The TRACE method echoes the received request so that a client can see what (if any) changes or additions have been made by intermediate servers. */
  var Trace: HttpMethod = "TRACE"

}

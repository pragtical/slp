import haxe.http.HttpJs;

/** Import `haxe.http.HttpJs` to access its members. */
class HttpJs {

  /** Makes a synchronous request to url. */
  static function requestUrl(url:String): String

  /** Use `HttpJs.new(url:String)` in the `haxe.http.HttpJs` API. */
  function new(url:String): Void

  /** Use `HttpJs.async:Bool` in the `haxe.http.HttpJs` API. */
  var async: Bool

  /** Use `HttpJs.responseHeaders:Map<String, String>` in the `haxe.http.HttpJs` API. */
  var responseHeaders: Map<String, String>

  /** Use `HttpJs.withCredentials:Bool` in the `haxe.http.HttpJs` API. */
  var withCredentials: Bool

  /** Cancels this Http request if request has been called and a response has not yet been received. */
  function cancel(): Void

}

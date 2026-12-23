import haxe.http.HttpBase;
/** This class can be used to handle Http requests consistently across platforms. There are two intended usages: */
class HttpBase {

  /** The url of `this` request. It is used only by the `request()` method and can be changed in order to send the same request to different target Urls. */
  var url: String

  /** Sends `this` Http request to the Url specified by `this.url`. */
  function request(post = false): Void
}

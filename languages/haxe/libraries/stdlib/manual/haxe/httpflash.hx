import haxe.Http.HttpFlash;

/** Import `haxe.Http.HttpFlash` to access its members. */
class HttpFlash {

  /** Use `HttpFlash.new(url:String)` in the `haxe.Http.HttpFlash` API. */
  function new(url:String): Void

  /** Cancels this Http request if request has been called and a response has not yet been received. */
  function cancel(): Void

}

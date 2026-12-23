import haxe.http.HttpBase;

/** This class can be used to handle Http requests consistently across platforms. There are two intended usages: */
class HttpBase {

  /** Creates a new Http instance with url as parameter. */
  function new(url:String): Void

  /** Use `HttpBase.responseBytes:Null<Bytes>` in the `haxe.http.HttpBase` API. */
  var responseBytes: Null<Bytes>

  /** Use `HttpBase.responseData:Null<String>` in the `haxe.http.HttpBase` API. */
  var responseData: Null<String>

  /** The url of this request. It is used only by the request() method and can be changed in order to send the same request to different target Urls. */
  var url: String

  /** Use `HttpBase.addHeader(header:String, value:String):Void` in the `haxe.http.HttpBase` API. */
  function addHeader(header:String, value:String): Void

  /** Use `HttpBase.addParameter(name:String, value:String):Void` in the `haxe.http.HttpBase` API. */
  function addParameter(name:String, value:String): Void

  /** This method is called upon a successful request, with data containing the result String. */
  function onBytes(data:Bytes): Void

  /** This method is called upon a successful request, with data containing the result String. */
  function onData(data:String): Void

  /** This method is called upon a request error, with msg containing the error description. */
  function onError(msg:String): Void

  /** This method is called upon a Http status change, with status being the new status. */
  function onStatus(status:Int): Void

  /** Sends this Http request to the Url specified by this.url. */
  function request(?post:Bool): Void

  /** Sets the header identified as name to value value. */
  function setHeader(name:String, value:String): Void

  /** Sets the parameter identified as name to value value. */
  function setParameter(name:String, value:String): Void

  /** Sets the post data of this Http request to data bytes. */
  function setPostBytes(data:Null<Bytes>): Void

  /** Sets the post data of this Http request to data string. */
  function setPostData(data:Null<String>): Void

}

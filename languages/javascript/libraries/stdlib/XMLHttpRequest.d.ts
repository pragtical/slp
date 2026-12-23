/**
 * **`XMLHttpRequest`** (XHR) objects are used to interact with servers. You can retrieve data from a URL without having to do a full page refresh. This enables a Web page to update just part of a page without disrupting what the user is doing.
 */
declare class XMLHttpRequest extends XMLHttpRequestEventTarget {

  /**
   * Assign a callback for the `readystatechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/XMLHttpRequest/readystatechange_event)
   */
  onreadystatechange: ((this: XMLHttpRequest, ev: Event) => any) | null;

  /**
   * The **`XMLHttpRequest.readyState`** property returns the state an XMLHttpRequest client is in. An XHR client exists in one of the following states:
   */
  readyState: number;

  /**
   * The XMLHttpRequest **`response`** property returns the response's body content as an ArrayBuffer, a Blob, a Document, a JavaScript Object, or a string, depending on the value of the request's responseType property.
   */
  response: any;

  /**
   * The read-only XMLHttpRequest property **`responseText`** returns the text received from a server following a request being sent.
   */
  responseText: string;

  /**
   * The XMLHttpRequest property **`responseType`** is an enumerated string value specifying the type of data contained in the response.
   */
  responseType: XMLHttpRequestResponseType;

  /**
   * The read-only **`XMLHttpRequest.responseURL`** property returns the serialized URL of the response or the empty string if the URL is null. If the URL is returned, any URL fragment present in the URL will be stripped away. The value of responseURL will be the final URL obtained after any redirects.
   */
  responseURL: string;

  /**
   * The **`XMLHttpRequest.responseXML`** read-only property returns a Document containing the HTML or XML retrieved by the request; or null if the request was unsuccessful, has not yet been sent, or if the data can't be parsed as XML or HTML.
   */
  responseXML: Document | null;

  /**
   * The read-only **`XMLHttpRequest.status`** property returns the numerical HTTP status code of the XMLHttpRequest's response.
   */
  status: number;

  /**
   * The read-only **`XMLHttpRequest.statusText`** property returns a string containing the response's status message as returned by the HTTP server. Unlike XMLHttpRequest.status which indicates a numerical status code, this property contains the text of the response status, such as "OK" or "Not Found". If the request's readyState is in UNSENT or OPENED state, the value of statusText will be an empty string.
   */
  statusText: string;

  /**
   * The **`XMLHttpRequest.timeout`** property is an unsigned long representing the number of milliseconds a request can take before automatically being terminated. The default value is 0, which means there is no timeout. Timeout shouldn't be used for synchronous XMLHttpRequests requests used in a document environment or it will throw an InvalidAccessError exception. When a timeout happens, a timeout event is fired.
   */
  timeout: number;

  /**
   * The XMLHttpRequest **`upload`** property returns an XMLHttpRequestUpload object that can be observed to monitor an upload's progress.
   */
  upload: XMLHttpRequestUpload;

  /**
   * The **`XMLHttpRequest.withCredentials`** property is a boolean value that indicates whether or not cross-site Access-Control requests should be made using credentials such as cookies, authentication headers or TLS client certificates. Setting withCredentials has no effect on same-origin requests.
   */
  withCredentials: boolean;

  /**
   * The **`XMLHttpRequest.abort()`** method aborts the request if it has already been sent. When a request is aborted, its readyState is changed to XMLHttpRequest.UNSENT (0) and the request's status code is set to 0.
   */
  abort(): void;

  /**
   * The XMLHttpRequest method **`getAllResponseHeaders()`** returns all the response headers, separated by CRLF, as a string, or returns null if no response has been received.
   */
  getAllResponseHeaders(): string;

  /**
   * The XMLHttpRequest method **`getResponseHeader()`** returns the string containing the text of a particular header's value.
   */
  getResponseHeader(name: string): string | null;

  /**
   * The XMLHttpRequest method **`open()`** initializes a newly-created request, or re-initializes an existing one.
   */
  open(method: string, url: string | URL): void;

  /**
   * The `XMLHttpRequest` method `open()` initializes a newly-created request, or re-initializes an existing one.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/XMLHttpRequest/open)
   */
  open(method: string, url: string | URL, async: boolean, username?: string | null, password?: string | null): void;

  /**
   * The XMLHttpRequest method **`overrideMimeType()`** specifies a MIME type other than the one provided by the server to be used instead when interpreting the data being transferred in a request.
   */
  overrideMimeType(mime: string): void;

  /**
   * The XMLHttpRequest method **`send()`** sends the request to the server.
   */
  send(body?: Document | XMLHttpRequestBodyInit | null): void;

  /**
   * The XMLHttpRequest method **`setRequestHeader()`** sets the value of an HTTP request header. When using setRequestHeader(), you must call it after calling open(), but before calling send(). If this method is called several times with the same header, the values are merged into one single request header.
   */
  setRequestHeader(name: string, value: string): void;

  /**
   * Named value for unsent on `XMLHttpRequest`. Compare against `XMLHttpRequest.UNSENT` to avoid depending on the numeric code.
   */
  UNSENT: 0;

  /**
   * Named value for opened on `XMLHttpRequest`. Compare against `XMLHttpRequest.OPENED` to avoid depending on the numeric code.
   */
  OPENED: 1;

  /**
   * Named value for received on `XMLHttpRequest`. Compare against `XMLHttpRequest.HEADERS_RECEIVED` to avoid depending on the numeric code.
   */
  HEADERS_RECEIVED: 2;

  /**
   * Named value for loading on `XMLHttpRequest`. Compare against `XMLHttpRequest.LOADING` to avoid depending on the numeric code.
   */
  LOADING: 3;

  /**
   * Named value for done on `XMLHttpRequest`. Compare against `XMLHttpRequest.DONE` to avoid depending on the numeric code.
   */
  DONE: 4;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: XMLHttpRequest, ev: XMLHttpRequestEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: XMLHttpRequest, ev: XMLHttpRequestEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `XMLHttpRequest`. Use it to inspect the instance API.
   */
  static prototype: XMLHttpRequest;

  /**
   * Construct an instance with `new XMLHttpRequest()`.
   *
   * **`XMLHttpRequest`** (XHR) objects are used to interact with servers. You can retrieve data from a URL without having to do a full page refresh. This enables a Web page to update just part of a page without disrupting what the user is doing.
   */
  constructor();

  /**
   * Named value for unsent on `XMLHttpRequest`. Compare against `XMLHttpRequest.UNSENT` to avoid depending on the numeric code.
   */
  static UNSENT: 0;

  /**
   * Named value for opened on `XMLHttpRequest`. Compare against `XMLHttpRequest.OPENED` to avoid depending on the numeric code.
   */
  static OPENED: 1;

  /**
   * Named value for received on `XMLHttpRequest`. Compare against `XMLHttpRequest.HEADERS_RECEIVED` to avoid depending on the numeric code.
   */
  static HEADERS_RECEIVED: 2;

  /**
   * Named value for loading on `XMLHttpRequest`. Compare against `XMLHttpRequest.LOADING` to avoid depending on the numeric code.
   */
  static LOADING: 3;

  /**
   * Named value for done on `XMLHttpRequest`. Compare against `XMLHttpRequest.DONE` to avoid depending on the numeric code.
   */
  static DONE: 4;
}

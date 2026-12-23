/**
 * The **`Request`** interface of the Fetch API represents a resource request.
 */
declare class Request extends Body {

  /**
   * The **`cache`** read-only property of the Request interface contains the cache mode of the request. It controls how the request will interact with the browser's HTTP cache.
   */
  cache: RequestCache;

  /**
   * The **`credentials`** read-only property of the Request interface reflects the value given to the Request() constructor in the credentials option. It determines whether or not the browser sends credentials with the request, as well as whether any Set-Cookie response headers are respected.
   */
  credentials: RequestCredentials;

  /**
   * The **`destination`** read-only property of the Request interface returns a string describing the type of content being requested.
   */
  destination: RequestDestination;

  /**
   * The **`headers`** read-only property of the Request interface contains the Headers object associated with the request.
   */
  headers: Headers;

  /**
   * The **`integrity`** read-only property of the Request interface contains the subresource integrity value of the request.
   */
  integrity: string;

  /**
   * The **`keepalive`** read-only property of the Request interface contains the request's keepalive setting (true or false), which indicates whether the browser will keep the associated request alive if the page that initiated it is unloaded before the request is complete.
   */
  keepalive: boolean;

  /**
   * The **`method`** read-only property of the Request interface contains the request's method (GET, POST, etc.)
   */
  method: string;

  /**
   * The **`mode`** read-only property of the Request interface contains the mode of the request (e.g., cors, no-cors, same-origin, or navigate.) This is used to determine if cross-origin requests lead to valid responses, and which properties of the response are readable.
   */
  mode: RequestMode;

  /**
   * The **`redirect`** read-only property of the Request interface contains the mode for how redirects are handled.
   */
  redirect: RequestRedirect;

  /**
   * The **`referrer`** read-only property of the Request interface is set by the user agent to be the referrer of the Request. (e.g., client, no-referrer, or a URL.)
   */
  referrer: string;

  /**
   * The **`referrerPolicy`** read-only property of the Request interface returns the referrer policy, which governs what referrer information, sent in the Referer header, should be included with the request.
   */
  referrerPolicy: ReferrerPolicy;

  /**
   * The read-only **`signal`** property of the Request interface returns the AbortSignal associated with the request.
   */
  signal: AbortSignal;

  /**
   * The **`url`** read-only property of the Request interface contains the URL of the request.
   */
  url: string;

  /**
   * The **`clone()`** method of the Request interface creates a copy of the current Request object.
   */
  clone(): Request;

  /**
   * Prototype shared by instances of `Request`. Use it to inspect the instance API.
   */
  static prototype: Request;

  /**
   * Construct an instance with `new Request(input, init)`.
   *
   * The **`Request`** interface of the Fetch API represents a resource request.
   */
  constructor(input: RequestInfo | URL, init?: RequestInit);
}

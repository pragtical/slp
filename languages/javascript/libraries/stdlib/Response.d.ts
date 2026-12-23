/**
 * The **`Response`** interface of the Fetch API represents the response to a request.
 */
declare class Response extends Body {

  /**
   * The **`headers`** read-only property of the Response interface contains the Headers object associated with the response.
   */
  headers: Headers;

  /**
   * The **`ok`** read-only property of the Response interface contains a Boolean stating whether the response was successful (status in the range 200-299) or not.
   */
  ok: boolean;

  /**
   * The **`redirected`** read-only property of the Response interface indicates whether or not the response is the result of a request you made which was redirected.
   */
  redirected: boolean;

  /**
   * The **`status`** read-only property of the Response interface contains the HTTP status codes of the response.
   */
  status: number;

  /**
   * The **`statusText`** read-only property of the Response interface contains the status message corresponding to the HTTP status code in Response.status.
   */
  statusText: string;

  /**
   * The **`type`** read-only property of the Response interface contains the type of the response. The type determines whether scripts are able to access the response body and headers.
   */
  type: ResponseType;

  /**
   * The **`url`** read-only property of the Response interface contains the URL of the response. The value of the url property will be the final URL obtained after any redirects.
   */
  url: string;

  /**
   * The **`clone()`** method of the Response interface creates a clone of a response object, identical in every way, but stored in a different variable.
   */
  clone(): Response;

  /**
   * Prototype shared by instances of `Response`. Use it to inspect the instance API.
   */
  static prototype: Response;

  /**
   * Construct an instance with `new Response(body, init)`.
   *
   * The **`Response`** interface of the Fetch API represents the response to a request.
   */
  constructor(body?: BodyInit | null, init?: ResponseInit);

  /**
   * The **`error()`** static method of the Response interface returns a new Response object associated with a network error.
   */
  static error(): Response;

  /**
   * The **`json()`** static method of the Response interface returns a Response that contains the provided JSON data as body, and a Content-Type header which is set to application/json. The response status, status message, and additional headers can also be set.
   */
  static json(data: any, init?: ResponseInit): Response;

  /**
   * The **`redirect()`** static method of the Response interface returns a Response resulting in a redirect to the specified URL.
   */
  static redirect(url: string | URL, status?: number): Response;
}

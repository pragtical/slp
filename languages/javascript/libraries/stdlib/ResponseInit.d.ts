/**
 * Pass an options object to `new Response()`. Supported fields include `headers`, `status` and `statusText`.
 */
declare class ResponseInit {

  /**
   * Any headers you want to add to your response, contained within a `Headers` object or object literal of `String` key/value pairs (see HTTP headers for a reference).
   */
  headers: HeadersInit;

  /**
   * The status code for the response.
   */
  status: number;

  /**
   * The status message associated with the status code, such as `"OK"`.
   */
  statusText: string;
}

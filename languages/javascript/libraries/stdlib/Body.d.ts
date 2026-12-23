/**
 * Body interface. Members include `body`, `bodyUsed`, `arrayBuffer` and `blob`.
 */
declare class Body {

  /**
   * The `body` read-only property of the `Request` interface contains a `ReadableStream` with the body contents that have been added to the request. Note that a request using the `GET` or `HEAD` method cannot have a body and `null` is returned in these cases.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Request/body)
   */
  body: ReadableStream<Uint8Array<ArrayBuffer>> | null;

  /**
   * The `bodyUsed` read-only property of the `Request` interface is a boolean value that indicates whether the request body has been read yet.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Request/bodyUsed)
   */
  bodyUsed: boolean;

  /**
   * The `arrayBuffer()` method of the `Request` interface reads the request body and returns it as a promise that resolves with an `ArrayBuffer`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Request/arrayBuffer)
   */
  arrayBuffer(): Promise<ArrayBuffer>;

  /**
   * The `blob()` method of the `Request` interface reads the request body and returns it as a promise that resolves with a `Blob`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Request/blob)
   */
  blob(): Promise<Blob>;

  /**
   * The `bytes()` method of the `Request` interface reads the request body and returns it as a promise that resolves with a `Uint8Array`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Request/bytes)
   */
  bytes(): Promise<Uint8Array<ArrayBuffer>>;

  /**
   * The `formData()` method of the `Request` interface reads the request body and returns it as a promise that resolves with a `FormData` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Request/formData)
   */
  formData(): Promise<FormData>;

  /**
   * The `json()` method of the `Request` interface reads the request body and returns it as a promise that resolves with the result of parsing the body text as `JSON`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Request/json)
   */
  json(): Promise<any>;

  /**
   * The `text()` method of the `Request` interface reads the request body and returns it as a promise that resolves with a `String`. The response is _always_ decoded using UTF-8.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Request/text)
   */
  text(): Promise<string>;
}

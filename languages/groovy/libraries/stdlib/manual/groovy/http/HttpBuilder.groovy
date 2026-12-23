import groovy.http.HttpBuilder;

/** Use `groovy.http.HttpBuilder` to access these members. */
class HttpBuilder {

  /** Sets the absolute base URI used for relative requests. */
  void baseUri(Object value);

  /** Provides direct access to the underlying HttpClient.Builder for advanced configuration (authenticator, SSL context, proxy, cookie handler, etc.). */
  void clientConfig(@DelegatesTo(value=HttpClient.Builder, strategy=Closure.DELEGATE_FIRST)Closure<?> configurer);

  /** Asks for a compressed response: buffered requests send Accept-Encoding: gzip, deflate, unless the request sets its own Accept-Encoding header. The header is sent on every redirect hop. */
  void compression(boolean value);

  /** Confines every request to the configured baseUri. Absolute request URIs pointing at another origin, and relative URIs that walk above the base path (e.g. via .. or a leading /), are rejected with a SecurityException instead of being executed. */
  void confineToBaseUri(boolean value);

  /** Sets the client connect timeout. */
  void connectTimeout(Duration value);

  /** Enables or disables automatic redirect following. When enabled, at most five hops are followed, rewriting methods like HttpClient.Redirect#NORMAL: 301/302 downgrade POST to GET (dropping the body), 303 downgrades everything except HEAD to GET, and 307/308 preserve the method and body. */
  void followRedirects(boolean value);

  /** Adds a default header to every request. */
  void header(String name, Object value);

  /** Adds multiple default headers to every request. */
  void headers(Map<String, ?> values);

  /** Sets the default request timeout. */
  void requestTimeout(Duration value);

  /** Executes a synchronous DELETE request. */
  HttpResult delete(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes an asynchronous DELETE request. */
  CompletableFuture<HttpResult> deleteAsync(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes a synchronous GET request. */
  HttpResult get(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes an asynchronous GET request. */
  CompletableFuture<HttpResult> getAsync(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes an asynchronous streaming GET request. */
  CompletableFuture<HttpStreamResult> getStreamAsync(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Creates an HttpBuilder from the supplied configuration closure. */
  static HttpBuilder http(@DelegatesTo(value=Config, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Creates an HttpBuilder with only a base URI configured. */
  static HttpBuilder http(String baseUri);

  /** Executes a synchronous PATCH request. */
  HttpResult patch(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes an asynchronous PATCH request. */
  CompletableFuture<HttpResult> patchAsync(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes a synchronous POST request. */
  HttpResult post(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes an asynchronous POST request. */
  CompletableFuture<HttpResult> postAsync(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes an asynchronous streaming POST request. */
  CompletableFuture<HttpStreamResult> postStreamAsync(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes a synchronous PUT request. */
  HttpResult put(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes an asynchronous PUT request. */
  CompletableFuture<HttpResult> putAsync(Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes a synchronous request with the supplied HTTP method. */
  HttpResult request(String method, Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Executes an asynchronous request with the supplied HTTP method. */
  CompletableFuture<HttpResult> requestAsync(String method, Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

  /** Uses the default string body handler for buffered requests. */
  void asString();

  /** Sets the request body without further serialization. */
  void body(Object value);

  /** Sets the request body to raw bytes. */
  void bytes(byte[] value);

  /** Encodes map entries as application/x-www-form-urlencoded and sets a default content type. */
  void form(Map<String, ?> values);

  /** Serializes the given value as JSON and sets a default content type. */
  void json(Object value);

  /** Adds a query parameter to the current request. */
  void query(String name, Object value);

  /** Adds multiple query parameters to the current request. */
  void query(Map<String, ?> values);

  /** Sets the request body to the string form of the supplied value. */
  void text(Object value);

  /** Sets the timeout for the current request. */
  void timeout(Duration value);

  /** Streams the response body without buffering. Returns an HttpStreamResult whose bodyAsPublisher() delivers List<ByteBuffer> chunks as they arrive enabling for await (chunk in result.bodyAsPublisher()) via the FlowPublisherAdapter. */
  CompletableFuture<HttpStreamResult> streamAsync(String method, Object uri, @DelegatesTo(value=RequestSpec, strategy=Closure.DELEGATE_FIRST)Closure<?> spec);

}

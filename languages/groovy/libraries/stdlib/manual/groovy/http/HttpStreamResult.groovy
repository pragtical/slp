import groovy.http.HttpStreamResult;

/** Use `groovy.http.HttpStreamResult` to access these members. */
class HttpStreamResult {

  /** Returns the response body as a publisher of newline-terminated strings. Useful for line-oriented streaming protocols (NDJSON, SSE without event framing, log tails). Trailing partial lines are emitted on completion. */
  Flow.Publisher<String> bodyAsLinePublisher(Charset charset);

  /** Returns the response body as a publisher of List<ByteBuffer> chunks, exactly as JDK HttpResponse.BodyHandlers.ofPublisher() provides it. */
  Flow.Publisher<List<ByteBuffer>> bodyAsPublisher();

  /** Returns the response body as a publisher of decoded strings, one per arriving chunk. Each emitted string corresponds to one upstream HTTP frame (often a complete SSE event or a JSON line, but boundaries are not guaranteed). Use bodyAsLinePublisher for line-aligned delivery. */
  Flow.Publisher<String> bodyAsTextPublisher(Charset charset);

  /** Subscribes downstream and mediates demand through a line-aware subscription. */
  @Overridevoid subscribe(Flow.Subscriber<? super String> downstream);

  /** Subscribes downstream and inserts a mapping subscriber between both ends. */
  @Overridevoid subscribe(Flow.Subscriber<? super Object> downstream);

  /** Completes downstream once the upstream publisher completes. */
  @Overridevoid onComplete();

  /** Forwards the terminal error unless this subscriber has already completed. */
  @Overridevoid onError(Throwable t);

  /** Maps the upstream item before emitting it downstream. */
  @Overridevoid onNext(Object item);

  /** Stores the upstream subscription and forwards it downstream unchanged. */
  @Overridevoid onSubscribe(Subscription s);

}

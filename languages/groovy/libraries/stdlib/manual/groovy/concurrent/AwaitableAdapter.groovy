import groovy.concurrent.AwaitableAdapter;

/** Use `groovy.concurrent.AwaitableAdapter` to access these members. */
class AwaitableAdapter {

  /** Returns true if this adapter can convert instances of the given type to Awaitable (single-value async result). */
  boolean supportsAwaitable(Class<?> type);

  /** Returns true if this adapter can convert instances of the given type to an Iterable for for await loops. Defaults to false; override for multi-value async types (e.g., Reactor Flux, RxJava Observable). */
  boolean supportsIterable(Class<?> type);

  /** Converts the given source object to an Awaitable. Called only when supportsAwaitable returned true. */
  <T> public Awaitable<T> toAwaitable(Object source);

  /** Converts the given source object to an Iterable. Called only when supportsIterable returned true. The returned iterable typically blocks on next() until the next element is available with virtual threads this is efficient. */
  <T> public Iterable<T> toIterable(Object source);

}

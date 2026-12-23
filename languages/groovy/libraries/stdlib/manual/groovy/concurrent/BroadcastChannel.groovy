import groovy.concurrent.BroadcastChannel;

/** Use `groovy.concurrent.BroadcastChannel` to access these members. */
class BroadcastChannel {

  /** Returns a Flow.Publisher view of this broadcast channel. Each call to Flow.Publisher#subscribe(Flow.Subscriber) on the returned publisher creates a new AsyncChannel subscriber under the hood, draining values to the downstream subscriber according to its requested demand. */
  Flow.Publisher<T> asPublisher();

  /** Closes this broadcast channel and all subscriber channels. Idempotent. A later close(Throwable) does not add a failure. */
  void close();

  /** Closes this broadcast channel because cause failed the producer. */
  boolean close(Throwable cause);

  /** Creates a new broadcast channel. */
  <T> public static BroadcastChannel<T> create();

  /** Returns the failure passed to close(Throwable), or null when this broadcast is open or was closed normally. */
  Throwable getCloseCause();

  /** Returns the number of current subscribers. */
  int getSubscriberCount();

  /** Returns true if this broadcast channel has been closed. */
  boolean isClosed();

  /** Sends a value to all current subscribers. */
  Awaitable<Void> send(T value);

  /** Creates a new subscriber channel. The returned AsyncChannel will receive all values sent to this broadcast from this point forward. Each subscriber is independent values are buffered per subscriber. */
  AsyncChannel<T> subscribe();

  /** Creates a new subscriber channel with the specified buffer capacity. */
  AsyncChannel<T> subscribe(int bufferSize);

}

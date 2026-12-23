import groovy.concurrent.Agent;

/** Use `groovy.concurrent.Agent` to access these members. */
class Agent {

  /** Returns a Flow.Publisher that emits the agent's value after every successful update. The publisher is hot and per-subscriber: */
  Flow.Publisher<T> changes();

  /** Creates an agent with the given initial value, using a single-thread executor for serialized updates. */
  <T> public static Agent<T> create(T initialValue);

  /** Creates an agent backed by the given pool for update execution. Updates are still serialized (only one at a time), but they run on the pool's threads. */
  <T> public static Agent<T> create(T initialValue, Pool pool);

  /** Returns the current value. This is a non-blocking snapshot read. */
  T get();

  /** Returns the current value as an Awaitable. The awaitable completes after all previously queued updates have been applied, ensuring a consistent read. */
  Awaitable<T> getAsync();

  /** Queues an update function to be applied to the current value. The function receives the current value and returns the new value. */
  void send(Function<T, T> updateFn);

  /** Queues an update function and returns an Awaitable that completes with the new value after the update is applied. */
  Awaitable<T> sendAndGet(Function<T, T> updateFn);

  /** Shuts down the agent's update executor. No further updates will be accepted. Pending updates are executed before shutdown completes. The changes publisher (if any subscribers attached) is closed after pending updates drain, signalling onComplete to all live subscribers. Calling shutdown() more than once is a no-op. */
  void shutdown();

  /** Returns the current value in a diagnostic form. */
  String toString();

}

import groovy.concurrent.AsyncChannel;

/** Use `groovy.concurrent.AsyncChannel` to access these members. */
class AsyncChannel {

  /** Creates a timer channel that fires once duration has elapsed; see after(long). */
  static AsyncChannel<Instant> after(Duration duration);

  /** Creates a timer channel: a capacity-1 channel that delivers a single value, the Instant at which it fired, once millis has elapsed from this call, and then closes. */
  static AsyncChannel<Instant> after(long millis);

  /** Closes this channel. Idempotent. */
  boolean close();

  /** Closes this channel because cause failed the producer. */
  boolean close(Throwable cause);

  /** Creates an unbuffered (rendezvous) channel. */
  <T> public static AsyncChannel<T> create();

  /** Creates a channel with the specified buffer capacity. */
  <T> public static AsyncChannel<T> create(int capacity);

  /** Returns a new channel that passes only elements matching the predicate. The result closes when this channel does. A failure from this channel or from predicate is retained, so for await throws it. */
  AsyncChannel<T> filter(Predicate<T> predicate);

  /** Returns the number of values currently buffered. */
  int getBufferedSize();

  /** Returns this channel's buffer capacity. */
  int getCapacity();

  /** Returns the failure passed to close(Throwable), or null when this channel is open, was closed normally, or does not retain a cause. */
  Throwable getCloseCause();

  /** Returns true if this channel has been closed. */
  boolean isClosed();

  /** Returns a new channel that transforms each element using the function. The result closes when this channel does. A failure from this channel or from transform is retained, so for await throws it. */
  <R> public AsyncChannel<R> map(Function<T, R> transform);

  /** Returns a new channel that receives values from both this channel and other. Values are interleaved as they arrive. */
  AsyncChannel<T> merge(AsyncChannel<? extends T> other);

  /** Sends item to out. */
  <T> private public static boolean offer(AsyncChannel<? super T> out, T item);

  /** Starts a producer for a new unbuffered channel. */
  <T> public static AsyncChannel<T> produce(Consumer<? super Producer<T>> body);

  /** Starts a producer for a new channel of the given capacity. See produce(Consumer). */
  <T> public static AsyncChannel<T> produce(int capacity, Consumer<? super Producer<T>> body);

  /** Returns the channel this producer sends to. */
  AsyncChannel<T> getChannel();

  /** Sends value and waits until it is buffered or delivered. */
  void send(T value);

  /** Reads source until it closes, step returns false, or step throws, then runs close. A close of source keeps that close's cause, and null means a normal close. A throwable from step is the failure to retain. A closed output is not one of those: step reports it by returning false (see offer), and that output's own close is left as it is. */
  <T> private public static void pump(AsyncChannel<? extends T> source, Predicate<T> step, Consumer<Throwable> close);

  /** Receives the next value from this channel. */
  Awaitable<T> receive();

  /** Forwards in to out. A failure first lets sibling finish values it has already taken or that are already buffered, then closes out. A normal end closes out only after every input has ended the same way. */
  <T> private public static void relay(AsyncChannel<? extends T> in, AsyncChannel<T> out, AtomicInteger openInputs, MergeRelay self, MergeRelay sibling);

  /** Runs body and closes channel. The body can throw an Error or a checked exception; that failure has to close the channel on this thread rather than escape the executor. */
  <T> private public static void runProducer(AsyncChannel<T> channel, Producer<T> producer, Consumer<? super Producer<T>> body);

  /** Sends a value through this channel. */
  Awaitable<Void> send(T value);

  /** Returns two new channels: elements matching the predicate go to the first, non-matching to the second. Both close when this channel does, and both retain a failure from this channel or from predicate. Closing one result stops the split and closes the other normally; a failure close of one result is not copied onto the other. */
  List<AsyncChannel<T>> split(Predicate<T> predicate);

  /** Returns a new channel that receives all values from this channel while also sending a copy of each value to the tap channel. Useful for logging, monitoring, or forking a side pipeline. A closed tap is ignored and the pass-through continues. A failure from this channel is retained on the result. */
  AsyncChannel<T> tap(AsyncChannel<T> tap);

}

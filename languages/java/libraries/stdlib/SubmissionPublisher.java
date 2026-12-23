import java.util.concurrent.SubmissionPublisher;

/**
 * A `Flow.Publisher` that asynchronously issues submitted (non-null) items to current subscribers until it is closed.
 */
public class SubmissionPublisher extends Publisher, AutoCloseable {

  /**
   * Creates a new SubmissionPublisher using the given Executor for async delivery to subscribers, with the given maximum buffer size for each subscriber, and, if non-null, the given handler invoked when any Subscriber throws an exception in method `onNext`.
   * @param executor the executor to use for async delivery, supporting creation of at least one independent thread
   * @param handler if non-null, procedure to invoke upon exception thrown in method `onNext`
   * @throws NullPointerException if executor is null
   * @throws IllegalArgumentException if maxBufferCapacity not positive
   */
  public SubmissionPublisher(Executor executor, int maxBufferCapacity, BiConsumer<? super Subscriber<? super T>, ? super Throwable> handler);

  /**
   * Creates a new SubmissionPublisher using the given Executor for async delivery to subscribers, with the given maximum buffer size for each subscriber, and no handler for Subscriber exceptions in method `onNext`.
   * @param executor the executor to use for async delivery, supporting creation of at least one independent thread
   * @throws NullPointerException if executor is null
   * @throws IllegalArgumentException if maxBufferCapacity not positive
   */
  public SubmissionPublisher(Executor executor, int maxBufferCapacity);

  /**
   * Creates a new SubmissionPublisher using the `ForkJoinPool#commonPool()` for async delivery to subscribers, with maximum buffer capacity of `Flow#defaultBufferSize`, and no handler for Subscriber exceptions in method `onNext`.
   */
  public SubmissionPublisher();

  /**
   * Adds the given Subscriber unless already subscribed.
   * @param subscriber the subscriber
   * @throws NullPointerException if subscriber is null
   */
  public void subscribe(Subscriber<? super T> subscriber);

  /**
   * Publishes the given item to each current subscriber by asynchronously invoking its `onNext` method, blocking uninterruptibly while resources for any subscriber are unavailable.
   * @param item the (non-null) item to publish
   * @return the estimated maximum lag among subscribers
   * @throws IllegalStateException if closed
   * @throws NullPointerException if item is null
   * @throws RejectedExecutionException if thrown by Executor
   */
  public int submit(T item);

  /**
   * Publishes the given item, if possible, to each current subscriber by asynchronously invoking its `onNext` method.
   * @param item the (non-null) item to publish
   * @param onDrop if non-null, the handler invoked upon a drop to a subscriber, with arguments of the subscriber and item; if it returns true, an offer is re-attempted (once)
   * @return if negative, the (negative) number of drops; otherwise an estimate of maximum lag
   * @throws IllegalStateException if closed
   * @throws NullPointerException if item is null
   * @throws RejectedExecutionException if thrown by Executor
   */
  public int offer(T item, BiPredicate<Subscriber<? super T>, ? super T> onDrop);

  /**
   * Publishes the given item, if possible, to each current subscriber by asynchronously invoking its `onNext` method, blocking while resources for any subscription are unavailable, up to the specified timeout or until the caller thread is interrupted, at which point the given handler (if non-null) is invoked, and if it returns true, retried once.
   * @param item the (non-null) item to publish
   * @param timeout how long to wait for resources for any subscriber before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @param onDrop if non-null, the handler invoked upon a drop to a subscriber, with arguments of the subscriber and item; if it returns true, an offer is re-attempted (once)
   * @return if negative, the (negative) number of drops; otherwise an estimate of maximum lag
   * @throws IllegalStateException if closed
   * @throws NullPointerException if item is null
   * @throws RejectedExecutionException if thrown by Executor
   */
  public int offer(T item, long timeout, TimeUnit unit, BiPredicate<Subscriber<? super T>, ? super T> onDrop);

  /**
   * Unless already closed, issues `onComplete` signals to current subscribers, and disallows subsequent attempts to publish.
   */
  public void close();

  /**
   * Unless already closed, issues `onError` signals to current subscribers with the given error, and disallows subsequent attempts to publish.
   * @param error the `onError` argument sent to subscribers
   * @throws NullPointerException if error is null
   */
  public void closeExceptionally(Throwable error);

  /**
   * Returns true if this publisher is not accepting submissions.
   * @return true if closed
   */
  public boolean isClosed();

  /**
   * Returns the exception associated with `closeExceptionally`, or null if not closed or if closed normally.
   * @return the exception, or null if none
   */
  public Throwable getClosedException();

  /**
   * Returns true if this publisher has any subscribers.
   * @return true if this publisher has any subscribers
   */
  public boolean hasSubscribers();

  /**
   * Returns the number of current subscribers.
   * @return the number of current subscribers
   */
  public int getNumberOfSubscribers();

  /**
   * Returns the Executor used for asynchronous delivery.
   * @return the Executor used for asynchronous delivery
   */
  public Executor getExecutor();

  /**
   * Returns the maximum per-subscriber buffer capacity.
   * @return the maximum per-subscriber buffer capacity
   */
  public int getMaxBufferCapacity();

  /**
   * Returns a list of current subscribers for monitoring and tracking purposes, not for invoking `Flow.Subscriber` methods on the subscribers.
   * @return list of current subscribers
   */
  public List<Subscriber<? super T>> getSubscribers();

  /**
   * Returns true if the given Subscriber is currently subscribed.
   * @param subscriber the subscriber
   * @return true if currently subscribed
   * @throws NullPointerException if subscriber is null
   */
  public boolean isSubscribed(Subscriber<? super T> subscriber);

  /**
   * Returns an estimate of the minimum number of items requested (via `request`) but not yet produced, among all current subscribers.
   * @return the estimate, or zero if no subscribers
   */
  public long estimateMinimumDemand();

  /**
   * Returns an estimate of the maximum number of items produced but not yet consumed among all current subscribers.
   * @return the estimate
   */
  public int estimateMaximumLag();

  /**
   * Processes all published items using the given Consumer function.
   * @param consumer the function applied to each onNext item
   * @return a CompletableFuture that is completed normally when the publisher signals onComplete, and exceptionally upon any error or cancellation
   * @throws NullPointerException if consumer is null
   */
  public CompletableFuture<Void> consume(Consumer<? super T> consumer);
}

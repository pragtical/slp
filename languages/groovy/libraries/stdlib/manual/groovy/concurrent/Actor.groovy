import groovy.concurrent.Actor;

/** Use `groovy.concurrent.Actor` to access these members. */
class Actor {

  /** Stops this actor. Equivalent to stop(). */
  void close();

  /** Returns the actor whose handler is currently executing on this thread. */
  <T> public static Actor<T> currentSelf();

  /** Returns true while the actor is accepting new sends. */
  boolean isActive();

  /** Returns true once the worker has fully exited i.e. the queue and any stashed messages have been processed (or rejected, in the case of stashed sendAndGet replies). Always false while isActive() is true; becomes true some time after stop() is called, once draining completes. */
  boolean isTerminated();

  /** Registers a handler invoked when the message processor throws. */
  Actor<T> onError(BiConsumer<Throwable, ? super T> handler);

  /** Context-aware variant of onError(BiConsumer). The handler receives an ActorContext that can be used to stop the actor via ctx.self().stop(). */
  Actor<T> onError(TriConsumer<ActorContext<T>, Throwable, ? super T> handler);

  /** Creates a stateless reactor actor. Each message is passed to the handler function, and the return value becomes the reply for sendAndGet callers. */
  <T, R> public static Actor<T> reactor(Function<T, R> handler);

  /** Creates a stateless reactor actor with explicit ActorOptions controlling the mailbox and executor. */
  <T, R> public static Actor<T> reactor(Function<T, R> handler, ActorOptions options);

  /** Context-aware variant of reactor(Function). The handler receives an ActorContext alongside the message and can stop the actor via ctx.self().stop(). */
  <T, R> public static Actor<T> reactor(ReactorHandler<T, R> handler);

  /** Context-aware variant of reactor(Function, ActorOptions). */
  <T, R> public static Actor<T> reactor(ReactorHandler<T, R> handler, ActorOptions options);

  /** Sends a message to this actor. The message is queued and processed asynchronously. Fire-and-forget no reply is expected. */
  void send(T message);

  /** Sends a message and returns an Awaitable that completes with the reply. For reactors, the reply is the handler's return value. For stateful actors, the reply is the new state. */
  <R> public Awaitable<R> sendAndGet(T message);

  /** Creates a stateful actor. The handler receives the current state and the message, and returns the new state. For sendAndGet callers, the new state is the reply. */
  <T, S> public static Actor<T> stateful(S initialState, BiFunction<S, T, S> handler);

  /** Creates a stateful actor with explicit ActorOptions controlling the mailbox and executor. */
  <T, S> public static Actor<T> stateful(S initialState, BiFunction<S, T, S> handler, ActorOptions options);

  /** Context-aware variant of stateful(Object, BiFunction). The handler receives an ActorContext alongside the state and message and can stop the actor via ctx.self().stop(). */
  <T, S> public static Actor<T> stateful(S initialState, StatefulHandler<S, T> handler);

  /** Context-aware variant of stateful(Object, BiFunction, ActorOptions). */
  <T, S> public static Actor<T> stateful(S initialState, StatefulHandler<S, T> handler, ActorOptions options);

  /** Stops this actor gracefully. Messages already in the queue are processed before the actor shuts down. New sends after stop throw IllegalStateException. */
  void stop();

}

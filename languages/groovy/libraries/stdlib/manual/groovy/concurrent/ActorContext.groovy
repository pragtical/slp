import groovy.concurrent.ActorContext;

/** Use `groovy.concurrent.ActorContext` to access these members. */
class ActorContext {

  /** Replaces the handler used to process subsequent messages on a reactor actor. The swap takes effect on the next message the current handler invocation completes normally, including binding any sendAndGet reply and firing onError on failure. */
  <R> public void become(ReactorHandler<T, R> newHandler);

  /** Replaces the handler used to process subsequent messages on a stateful actor. The current state value is preserved verbatim and passed unchanged to the new handler. The swap takes effect on the next message. */
  <S> public void become(StatefulHandler<S, T> newHandler);

  /** Schedules a recurring self-send: the given message is delivered to this actor starting after initialDelay, then again every interval thereafter (fixed-rate). Cancellation stops further firings; an already-dispatched message in the mailbox is unaffected. */
  Cancellable scheduleAtFixedRate(T message, Duration initialDelay, Duration interval);

  /** Schedules a one-shot self-send: the given message is delivered to this actor after the given delay, via the same dispatch path as Actor.send (mailbox bound respected, onError fires on handler failure, etc.). */
  Cancellable scheduleOnce(T message, Duration delay);

  /** Returns the actor whose handler is currently executing. */
  Actor<T> self();

  /** Defers the message currently being processed. The message is moved out of the dispatch path: any sendAndGet reply remains unbound, any state change computed by the current handler is discarded, and the message is re-delivered when unstashAll() is later called. */
  void stash();

  /** Re-injects all stashed messages at the head of the mailbox in the order they were originally stashed (FIFO). Subsequent dispatches will see the unstashed messages before any messages that other senders have queued in the meantime. */
  void unstashAll();

}

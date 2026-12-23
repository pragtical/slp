import groovy.concurrent.ReactorHandler;

/** Use `groovy.concurrent.ReactorHandler` to access these members. */
class ReactorHandler {

  /** Processes a single message and returns the reply. */
  R apply(ActorContext<T> ctx, T message);

}

import groovy.concurrent.StatefulHandler;

/** Use `groovy.concurrent.StatefulHandler` to access these members. */
class StatefulHandler {

  /** Processes a single message and returns the new state. */
  S apply(ActorContext<T> ctx, S state, T message);

}

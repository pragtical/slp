import groovy.concurrent.Cancellable;

/** Use `groovy.concurrent.Cancellable` to access these members. */
class Cancellable {

  /** Attempts to cancel the scheduled action. Returns true if cancellation prevented at least one further firing, false if the action had already fired (one-shot), had already been cancelled, or could not be cancelled. */
  boolean cancel();

  /** Returns true if this scheduled action has been cancelled. */
  boolean isCancelled();

}

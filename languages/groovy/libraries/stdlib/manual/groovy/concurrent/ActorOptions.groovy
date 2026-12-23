import groovy.concurrent.ActorOptions;

/** Use `groovy.concurrent.ActorOptions` to access these members. */
class ActorOptions {

  /** Returns true if the mailbox is bounded. */
  boolean isBounded();

  /** Returns true if the stash buffer is bounded. */
  boolean isStashBounded();

  /** Returns a copy of these options configured with a bounded mailbox of the given capacity and overflow strategy. */
  ActorOptions withBoundedMailbox(int capacity, ActorOptions.Overflow strategy);

  /** Returns a copy of these options with thread-local currentSelf support toggled. When enabled, the actor publishes itself into a thread-local for the duration of each handler dispatch so that Actor.currentSelf returns the executing actor. */
  ActorOptions withCurrentSelf(boolean enabled);

  /** Returns a copy of these options configured to use the given executor for the actor's processing loop. Pass null to revert to the default async executor. */
  ActorOptions withExecutor(Executor executor);

  /** Returns a copy of these options configured with a bounded stash buffer of the given capacity and overflow strategy. Unbounded by default set a bound when the actor accepts messages from a source whose volume you do not control and the actor may stay in a stashing phase indefinitely. */
  ActorOptions withStashBound(int capacity, ActorOptions.StashOverflow strategy);

}

import groovy.concurrent.ChannelSelect;

/** Use `groovy.concurrent.ChannelSelect` to access these members. */
class ChannelSelect {

  /** An offer that commits once duration has elapsed from the start of the select call it takes part in; see after(long). */
  static ChannelSelect.Offer after(Duration duration);

  /** An offer that commits once millis has elapsed from the start of the select() call it takes part in: a timeout as a branch of the choice, rather than an exception thrown around it by Awaitable.orTimeout. It commits with the Instant at which it fired. */
  static ChannelSelect.Offer after(long millis);

  /** Returns a select over the same offers that chooses fairly among offers that are ready at the same time. */
  ChannelSelect fair();

  /** Creates a select over receives from the given channels. */
  @SafeVarargspublic static ChannelSelect from(AsyncChannel<?> channels);

  /** Returns a copy of this offer guarded by condition: the precondition written onto the branch itself, as occam, Ada, Erlang and Kotlin write it, rather than passed positionally to ChannelSelect.select. */
  ChannelSelect.Offer when(BooleanSupplier condition);

  /** Creates a select over the given offers, which may mix sends and receives. */
  static ChannelSelect offers(ChannelSelect.Offer offers);

  /** Returns a select over the same offers that chooses uniformly at random among offers that are ready at the same time. */
  ChannelSelect random();

  /** An offer to receive the next value from channel: an input guard, the branch a plain from(AsyncChannel...) select is made of. */
  static ChannelSelect.Offer receive(AsyncChannel<?> channel);

  /** The channel the committed offer transferred over: the one received from, or the one sent to. Lets a branch be recognised by identity rather than by position, which suits a select whose offers are assembled dynamically. A timer offer transfers over no channel of the caller's, so for a timeout this is null: a select that carries a timer offer and dispatches on the channel must test isTimeout() first, and dereference the channel only when that is false. */
  AsyncChannel<?> getChannel();

  /** The zero-based index of the offer that committed. */
  int getIndex();

  /** The transferred value: what arrived, for a receive offer; what was sent, for a send offer; the Instant it fired, for a timer offer. */
  <T> public T getValue();

  /** Whether the committed offer was a send (an output guard). */
  boolean isSend();

  /** Whether the committed offer was a timer created by ChannelSelect.after: the select timed out, and getValue() is the instant at which it did. */
  boolean isTimeout();

  /** Returns a diagnostic representation of this selection result. */
  String toString();

  /** Waits for the first offer that can complete. */
  Awaitable<Result> select();

  /** Waits for the first offer that can complete among those its precondition enables: the guarded choice of the CSP literature, where a branch is masked off for this call without disturbing the others. */
  Awaitable<Result> select(boolean enabled);

  /** An offer to transfer value into channel: an output guard. It commits when the channel can accept the value a waiting receiver takes it, or buffer space holds it and a committed offer behaves exactly like channel.send(value). A retired offer has no effect on the channel. */
  <V> public static ChannelSelect.Offer send(AsyncChannel<V> channel, V value);

}

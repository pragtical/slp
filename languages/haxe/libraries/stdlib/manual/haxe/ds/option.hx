import haxe.ds.Option;

/** An Option is a wrapper type which can either have a value (Some) or not a value (None). */
enum Option {

  /** Wrap a value in an option. Use `case Some(value)` to bind it in a switch expression. */
  Some(v:T);

  /** Represents an absent value. Handle `None` alongside `Some(value)` when matching an option. */
  None;

}

// A library to merge existing V contexts.
module onecontext

  // canceled is the error returned when the cancel function is called on a merged context
  pub const canceled

  // cancel cancels the merged context with the given error, closing
  // the done channel and propagating cancellation to the underlying context.
  pub fn (s OneContext) cancel(err IError)

  // deadline returns the earliest deadline among all merged contexts,
  // or none if no context has a deadline set.
  pub fn (s OneContext) deadline() ?time.Time

  // done returns the done channel, which is closed when the merged context is canceled.
  pub fn (s OneContext) done() chan int

  // err returns the error from the merged context, or `none` if not yet canceled.
  pub fn (s OneContext) err() IError

  // run starts listening for cancellation signals from all merged contexts.
  pub fn (s OneContext) run()

  // run_multiple_contexts spawns a listener that cancels the merged context
  // when the given context is done.
  pub fn (s OneContext) run_multiple_contexts(mut ctx context.Context)

  // run_two_contexts spawns a listener that cancels the merged context
  // when either of the two given contexts is done.
  pub fn (s OneContext) run_two_contexts(mut ctx1 context.Context, mut ctx2 context.Context)

  // str returns a string representation of the OneContext.
  pub fn (s OneContext) str() string

  // value looks up a value by key across all merged contexts, returning
  // the first match found or none if no context holds the key.
  pub fn (s OneContext) value(key context.Key) ?context.Any

  // merge allows to merge multiple contexts
  // it returns the merged context
  pub fn merge(ctx context.Context, ctxs ...context.Context) (context.Context, context.CancelFn)

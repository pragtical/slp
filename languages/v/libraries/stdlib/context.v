// This module defines the Context type, which carries deadlines, cancellation signals, and other request-scoped values across API boundaries and between processes.
module context

  // str returns a string describing the Context.
  pub fn (s BackgroundContext) str() string

  // deadline always returns none for a CancelContext, since it has no deadline.
  pub fn (s CancelContext) deadline() ?time.Time

  // done returns the done channel, which is closed when this context is canceled.
  pub fn (s CancelContext) done() chan int

  // err returns `canceled` after the context has been canceled, or `none` if not yet canceled.
  pub fn (s CancelContext) err() IError

  // str returns a string representation of the CancelContext,
  // showing the parent context name suffixed with '.with_cancel'.
  pub fn (s CancelContext) str() string

  // value returns the CancelContext itself if the key matches the cancel context key,
  // otherwise delegates to the parent context.
  pub fn (s CancelContext) value(key Key) ?Any

  // cancel cancels the context. If remove_from_parent is true, it also removes
  // this context from its parent's children list. The err is recorded as the cause.
  pub fn (s CauseContext) cancel(remove_from_parent bool, err IError)

  // deadline returns the deadline for the context, or none if no deadline is set.
  pub fn (s CauseContext) deadline() ?time.Time

  // done returns a channel that is closed when the context is canceled.
  pub fn (s CauseContext) done() chan int

  // err returns the error that canceled the context, or none if not canceled.
  pub fn (s CauseContext) err() IError

  // str returns a string representation of the context (e.g. 'EmptyContext.with_cancel_cause').
  pub fn (s CauseContext) str() string

  // value returns the cause context itself when the key matches cause_context_key,
  // otherwise delegates to the embedded cancel context.
  pub fn (s CauseContext) value(key Key) ?Any

  // str returns the built-in context's string representation. For a Context implementation
  // defined outside this module, it returns the concrete implementation type name.
  pub fn (s Context) str() string

  // deadline returns none, since an EmptyContext has no deadline.
  pub fn (s EmptyContext) deadline() ?time.Time

  // done returns an open channel that is never closed, since an EmptyContext can
  // never be canceled. Selecting on the returned channel blocks forever.
  // The same channel instance is returned on every call for a given EmptyContext.
  pub fn (s EmptyContext) done() chan int

  // err returns none, since an EmptyContext is never canceled.
  pub fn (s EmptyContext) err() IError

  // str returns a string describing the Context.
  pub fn (s EmptyContext) str() string

  // value returns none, since an EmptyContext carries no values.
  pub fn (s EmptyContext) value(key Key) ?Any

  // cancel cancels the timer context by delegating to the embedded CancelContext
  // and optionally removing itself from its parent's children.
  pub fn (s TimerContext) cancel(remove_from_parent bool, err IError)

  // deadline returns the deadline for this context.
  pub fn (s TimerContext) deadline() ?time.Time

  // done returns the done channel from the embedded CancelContext.
  pub fn (s TimerContext) done() chan int

  // err returns the error from the embedded CancelContext.
  pub fn (s TimerContext) err() IError

  // str returns a string representation of the TimerContext, showing the
  // parent context name, the deadline time, and the duration remaining.
  pub fn (s TimerContext) str() string

  // value returns the value associated with the given key by delegating
  // to the embedded CancelContext.
  pub fn (s TimerContext) value(key Key) ?Any

  // str returns a string describing the Context.
  pub fn (s TodoContext) str() string

  // deadline returns the deadline from the parent context.
  pub fn (s ValueContext) deadline() ?time.Time

  // done returns the done channel from the parent context.
  pub fn (s ValueContext) done() chan int

  // err returns the error from the parent context.
  pub fn (s ValueContext) err() IError

  // str returns a string representation of the ValueContext,
  // showing the parent context name suffixed with '.with_value'.
  pub fn (s ValueContext) str() string

  // value returns the value associated with this context for the given key.
  // If the key matches the one stored in this ValueContext, its value is returned.
  // Otherwise, the lookup is delegated to the parent context.
  pub fn (s ValueContext) value(key Key) ?Any

  // background returns an empty Context. It is never canceled, has no
  // values, and has no deadline. It is typically used by the main function,
  // initialization, and tests, and as the top-level Context for incoming
  // requests.
  pub fn background() Context

  // cause returns the cause of the context's cancellation.
  // If ctx was canceled via CancelCauseFunc with a non-none cause, that cause is
  // returned. Otherwise, cause returns ctx.err() (i.e. canceled or
  // deadline_exceeded).
  pub fn cause(ctx Context) IError
  // Return an empty context for a call site that has no suitable parent yet. Pass the caller’s context once it becomes available so cancellation can propagate.
  pub fn todo() Context

  // with_cancel returns a copy of parent with a new done channel. The returned
  // context's done channel is closed when the returned cancel function is called
  // or when the parent context's done channel is closed, whichever happens first.
  //
  // Canceling this context releases resources associated with it, so code should
  // call cancel as soon as the operations running in this Context complete.
  pub fn with_cancel(mut parent Context) (Context, CancelFn)

  // with_cancel_cause behaves like with_cancel but returns a CancelCauseFunc
  // instead of a CancelFn. Calling the returned function with a non-none error
  // records that error as the cause, retrievable via cause(ctx). Calling it with
  // none is identical to a plain cancel.
  //
  // For example:
  // ```v ignore
  // mut bg := context.background()
  // mut ctx, cancel := context.with_cancel_cause(mut bg)
  // defer { cancel(none) }
  // cancel(my_err)
  // assert context.cause(ctx).str() == my_err.str()
  // ```
  pub fn with_cancel_cause(mut parent Context) (Context, CancelCauseFunc)

  // with_deadline returns a copy of the parent context with the deadline adjusted
  // to be no later than d. If the parent's deadline is already earlier than d,
  // with_deadline(parent, d) is semantically equivalent to parent. The returned
  // context's Done channel is closed when the deadline expires, when the returned
  // cancel function is called, or when the parent context's Done channel is
  // closed, whichever happens first.
  //
  // Canceling this context releases resources associated with it, so code should
  // call cancel as soon as the operations running in this Context complete.
  pub fn with_deadline(mut parent Context, d time.Time) (Context, CancelFn)

  // with_deadline_cause behaves like with_deadline but accepts a cause error that
  // is recorded when the deadline fires (instead of the generic deadline_exceeded).
  // If cancel is called before the deadline, that cancellation takes effect instead.
  pub fn with_deadline_cause(mut parent Context, d time.Time, deadline_cause IError) (Context, CancelFn)

  // with_timeout returns with_deadline(parent, time.now().add(timeout)).
  //
  // Canceling this context releases resources associated with it, so code should
  // call cancel as soon as the operations running in this Context complete
  pub fn with_timeout(mut parent Context, timeout time.Duration) (Context, CancelFn)

  // with_timeout_cause is a convenience wrapper around with_deadline_cause using
  // a relative duration instead of an absolute time.
  pub fn with_timeout_cause(mut parent Context, timeout time.Duration, deadline_cause IError) (Context, CancelFn)

  // with_value returns a copy of parent in which the value associated with key is
  // val.
  //
  // Use context Values only for request-scoped data that transits processes and
  // APIs, not for passing optional parameters to functions.
  //
  // The provided key must be comparable and should not be of type
  // string or any other built-in type to avoid collisions between
  // packages using context. Users of with_value should define their own
  // types for keys
  pub fn with_value(parent Context, key Key, value Any) Context

  // Any represents a generic type for the ValueContext
  pub interface Any
  // Implement this contract for canceler operations.
  pub interface Canceler

  // `Context` is an interface that defined the minimum required functionality
  // for a Context.
  //
  // `deadline()` returns the time when work done on behalf of this context
  // should be canceled. deadline returns none when no deadline is
  // set. Successive calls to deadline return the same results.
  //
  // `value(key)` returns an Optional that wraps the value associated with this context for key.
  // It returns none if no value is associated with key. Successive calls to Value with
  // the same key returns the same result.
  //
  // Use context values only for request-scoped data that transits
  // processes and API boundaries, not for passing optional parameters to
  // functions.
  //
  // A key identifies a specific value in a Context. Functions that wish
  // to store values in Context typically allocate a key in a global
  // variable then use that key as the argument to context.with_value and
  // Context.value. A key can be any type that supports equality;
  // modules should define keys as an unexported type to avoid
  // collisions.
  //
  // `done()` returns a channel that's closed when work done on behalf of this
  // context should be canceled. done may return a closed channel if this context can
  // never be canceled. Successive calls to done return the same value.
  // The close of the done channel may happen asynchronously,
  // after the cancel function returns.
  //
  // with_cancel arranges for done to be closed when cancel is called;
  // with_deadline arranges for done to be closed when the deadline
  // expires; with_timeout arranges for done to be closed when the timeout
  // elapses.
  //
  // `err()` returns an IError based on some conditions
  // If done is not yet closed, err returns none.
  // If done is closed, err returns a non-none error explaining why:
  // canceled if the context was canceled
  // or deadline_exceeded if the context's deadline passed.
  // After err returns a non-none error, successive calls to err return the same error.
  pub interface Context

  // A CancelContext can be canceled. When canceled, it also cancels any children
  // that implement Canceler.
  pub struct CancelContext {
  }

  // An EmptyContext is never canceled, has no values.
  // The done_ch field is an open channel that is never closed, returned by done()
  // on every call. This mirrors Go's context.Background().Done() == nil behavior:
  // selecting on this channel blocks forever, meaning the context is never done.
  pub struct EmptyContext {
  }

  // A TimerContext carries a timer and a deadline. It embeds a CancelContext to
  // implement done and err. It implements cancel by stopping its timer then
  // delegating to CancelContext.cancel
  pub struct TimerContext {
  }

  // A ValueContext carries a key-value pair. It implements Value for that key and
  // delegates all other calls to the embedded Context.
  pub struct ValueContext {
  }

  // CancelCauseFunc is a cancel function that accepts an optional cause error.
  // Calling it with a non-none cause records that cause; calling it with none
  // is equivalent to calling a plain CancelFn.
  pub type CancelCauseFunc
  // Represents cancel function in `context`. Returned by `context.with_cancel()` and `context.with_deadline()`.
  pub type CancelFn

  // Key represents the type for the ValueContext key
  pub type Key

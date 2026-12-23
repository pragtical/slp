import haxe.coro.context.CallStackHandler;
/** A context element that builds the call stacks of exceptions thrown in coroutines. */
class CallStackHandler {

  /** Called when an exception is first encountered in a coroutine to process its stack trace. Returns the (potentially modified) exception. */
  function startException(context:Context, frame:IStackFrame, exception:Exception): Exception

  /** Called as an exception propagates up the coroutine continuation chain, to insert each continuation frame's stack item into the exception stack. */
  function buildCallStack(context:Context, frame:IStackFrame): Void
}

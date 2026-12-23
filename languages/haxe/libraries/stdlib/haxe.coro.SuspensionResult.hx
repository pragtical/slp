import haxe.coro.SuspensionResult;
/** `SuspensionResult` is the return type of coroutine calls. */
class SuspensionResult {

  /** The current state of the suspension. */
  var state: SuspensionState

  /** The result value of the coroutine, if any. */
  var result: Null<T>

  /** The error value of the coroutine, is any. */
  var error: Null<Exception>
}

using System.Threading.Tasks;

/// <summary>Provides methods for using `System.Threading.Tasks.Task` to implement the Asynchronous Programming Model pattern based on "Begin" and "End" methods.</summary>
public class TaskToAsyncResult {

  /// <summary>Creates a new `System.IAsyncResult` from the specified `System.Threading.Tasks.Task`, optionally invoking `callback` when the task has completed.</summary>
  /// <param name="task">The `System.Threading.Tasks.Task` to be wrapped in an `System.IAsyncResult`.</param>
  /// <param name="callback">The callback to be invoked upon `task`'s completion. If `null`, no callback will be invoked.</param>
  /// <param name="state">The state to be stored in the `System.IAsyncResult`.</param>
  /// <exception cref="T:System.ArgumentNullException">`task` is `null`.</exception>
  /// <returns>An `System.IAsyncResult` to represent the task's asynchronous operation. This instance will also be passed to `callback` when it's invoked.</returns>
  public static IAsyncResult Begin(Task task, AsyncCallback callback, object state);

  /// <summary>Waits for the `System.Threading.Tasks.Task` wrapped by the `System.IAsyncResult` returned by `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)` to complete.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` for which to wait.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not produced by a call to `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)`.</exception>
  public static void End(IAsyncResult asyncResult);

  /// <summary>Waits for the `System.Threading.Tasks.Task` wrapped by the `System.IAsyncResult` returned by `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)` to complete.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` for which to wait.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not produced by a call to `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)`.</exception>
  /// <returns>The result of the `System.Threading.Tasks.Task` wrapped by the `System.IAsyncResult`.</returns>
  public static TResult End<TResult>(IAsyncResult asyncResult);

  /// <summary>Extracts the underlying `System.Threading.Tasks.Task` from an `System.IAsyncResult` created by `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)`.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` created by `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not produced by a call to `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)`.</exception>
  /// <returns>The `System.Threading.Tasks.Task` wrapped by the `System.IAsyncResult`.</returns>
  public static Task Unwrap(IAsyncResult asyncResult);

  /// <summary>Extracts the underlying `System.Threading.Tasks.Task` from an `System.IAsyncResult` created by `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)`.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` created by `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not produced by a call to `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)`, or the `System.Threading.Tasks.Task` provided to `System.Threading.Tasks.TaskToAsyncResult.Begin(System.Threading.Tasks.Task,System.AsyncCallback,System.Object)` was used a generic type parameter that's different from the `TResult` supplied to this call.</exception>
  /// <returns>The `System.Threading.Tasks.Task` wrapped by the `System.IAsyncResult`.</returns>
  public static Task<TResult> Unwrap<TResult>(IAsyncResult asyncResult);
}

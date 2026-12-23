using System.Threading.Tasks;

/// <summary>Provides a set of static methods for `System.Threading.Tasks.Task`.</summary>
public class TaskExtensions {

  /// <summary>Creates a proxy `System.Threading.Tasks.Task` that represents the asynchronous operation of a `Task&lt;Task&gt;` (C#) or `Task (Of Task)` (Visual Basic).</summary>
  /// <param name="task">The `Task&lt;Task&gt;` (C#) or `Task (Of Task)` (Visual Basic) to unwrap.</param>
  /// <exception cref="T:System.ArgumentNullException">The exception that is thrown if the `task` argument is null.</exception>
  /// <returns>A Task that represents the asynchronous operation of the provided `System.Threading.Tasks.Task(Of Task)`.</returns>
  public static Task Unwrap(Task<Task> task);

  /// <summary>Creates a proxy `System.Threading.Tasks.Task` that represents the asynchronous operation of a `Task&lt;Task&lt;T&gt;&gt;` (C#) or `Task (Of Task(Of T))` (Visual Basic).</summary>
  /// <param name="task">The `Task&lt;Task&lt;T&gt;&gt;` (C#) or `Task (Of Task(Of T))` (Visual Basic) to unwrap.</param>
  /// <exception cref="T:System.ArgumentNullException">The exception that is thrown if the `task` argument is null.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation of the provided `Task&lt;Task&lt;T&gt;&gt;` (C#) or `Task (Of Task(Of T))` (Visual Basic).</returns>
  public static Task<TResult> Unwrap<TResult>(Task<Task<TResult>> task);
}

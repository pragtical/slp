using System.Threading.Tasks;

/// <summary>Represents an exception used to communicate task cancellation.</summary>
public class TaskCanceledException : OperationCanceledException {

  /// <summary>Gets the task associated with this exception.</summary>
  /// <returns>A reference to the `System.Threading.Tasks.Task` that is associated with this exception.</returns>
  public Task Task { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.TaskCanceledException` class with a system-supplied message that describes the error.</summary>
  public TaskCanceledException();

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.TaskCanceledException` class with a specified message that describes the error.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public TaskCanceledException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.TaskCanceledException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public TaskCanceledException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.TaskCanceledException` class with a specified error message, a reference to the inner exception that is the cause of this exception, and the `System.Threading.CancellationToken` that triggered the cancellation.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  /// <param name="token">The cancellation token that triggered the cancellation.</param>
  public TaskCanceledException(string message, Exception innerException, CancellationToken token);

  /// <summary>Initializes a new instance of the `System.Threading.Tasks.TaskCanceledException` class with a reference to the `System.Threading.Tasks.Task` that has been canceled.</summary>
  /// <param name="task">A task that has been canceled.</param>
  public TaskCanceledException(Task task);
}

using System.Threading.Tasks;

/// <summary>Represents an asynchronous operation.</summary>
public class Task {

  /// <summary>Gets the state object supplied when the `System.Threading.Tasks.Task` was created, or null if none was supplied.</summary>
  /// <returns>An `System.Object` that represents the state data that was passed in to the task when it was created.</returns>
  public object AsyncState { get; }

  /// <summary>Gets a task that has already completed successfully.</summary>
  /// <returns>The successfully completed task.</returns>
  public static Task CompletedTask { get; }

  /// <summary>Gets the `System.Threading.Tasks.TaskCreationOptions` used to create this task.</summary>
  /// <returns>The `System.Threading.Tasks.TaskCreationOptions` used to create this task.</returns>
  public TaskCreationOptions CreationOptions { get; }

  /// <summary>Returns the ID of the currently executing `System.Threading.Tasks.Task`.</summary>
  /// <returns>An integer that was assigned by the system to the currently-executing task.</returns>
  public static Nullable<int> CurrentId { get; }

  /// <summary>Gets the `System.AggregateException` that caused the `System.Threading.Tasks.Task` to end prematurely. If the `System.Threading.Tasks.Task` completed successfully or has not yet thrown any exceptions, this will return `null`.</summary>
  /// <returns>The `System.AggregateException` that caused the `System.Threading.Tasks.Task` to end prematurely.</returns>
  public AggregateException Exception { get; }

  /// <summary>Provides access to factory methods for creating and configuring `System.Threading.Tasks.Task` and `System.Threading.Tasks.Task` instances.</summary>
  /// <returns>A factory object that can create a variety of `System.Threading.Tasks.Task` and `System.Threading.Tasks.Task` objects.</returns>
  public static TaskFactory Factory { get; }

  /// <summary>Gets an ID for this `System.Threading.Tasks.Task` instance.</summary>
  /// <returns>The identifier that is assigned by the system to this `System.Threading.Tasks.Task` instance.</returns>
  public int Id { get; }

  /// <summary>Gets whether this `System.Threading.Tasks.Task` instance has completed execution due to being canceled.</summary>
  /// <returns>`true` if the task has completed due to being canceled; otherwise `false`.</returns>
  public bool IsCanceled { get; }

  /// <summary>Gets a value that indicates whether the task has completed.</summary>
  /// <returns>`true` if the task has completed (that is, the task is in one of the three final states: `System.Threading.Tasks.TaskStatus.RanToCompletion`, `System.Threading.Tasks.TaskStatus.Faulted`, or `System.Threading.Tasks.TaskStatus.Canceled`); otherwise, `false`.</returns>
  public bool IsCompleted { get; }

  /// <summary>Gets whether the task ran to completion.</summary>
  /// <returns>`true` if the task ran to completion; otherwise `false`.</returns>
  public bool IsCompletedSuccessfully { get; }

  /// <summary>Gets whether the `System.Threading.Tasks.Task` completed due to an unhandled exception.</summary>
  /// <returns>`true` if the task has thrown an unhandled exception; otherwise `false`.</returns>
  public bool IsFaulted { get; }

  /// <summary>Gets the `System.Threading.Tasks.TaskStatus` of this task.</summary>
  /// <returns>The current `System.Threading.Tasks.TaskStatus` of this task instance.</returns>
  public TaskStatus Status { get; }

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action.</summary>
  /// <param name="action">The delegate that represents the code to execute in the task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is `null`.</exception>
  public Task(Action action);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action and `System.Threading.CancellationToken`.</summary>
  /// <param name="action">The delegate that represents the code to execute in the task.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that the new task will observe.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is null.</exception>
  public Task(Action action, CancellationToken cancellationToken);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action and creation options.</summary>
  /// <param name="action">The delegate that represents the code to execute in the task.</param>
  /// <param name="cancellationToken">The `System.Threading.Tasks.TaskFactory.CancellationToken` that the new task will observe.</param>
  /// <param name="creationOptions">The `System.Threading.Tasks.TaskCreationOptions` used to customize the task's behavior.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskCreationOptions`.</exception>
  public Task(Action action, CancellationToken cancellationToken, TaskCreationOptions creationOptions);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action and creation options.</summary>
  /// <param name="action">The delegate that represents the code to execute in the task.</param>
  /// <param name="creationOptions">The `System.Threading.Tasks.TaskCreationOptions` used to customize the task's behavior.</param>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskCreationOptions`.</exception>
  public Task(Action action, TaskCreationOptions creationOptions);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action and state.</summary>
  /// <param name="action">The delegate that represents the code to execute in the task.</param>
  /// <param name="state">An object representing data to be used by the action.</param>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is null.</exception>
  public Task(Action<object> action, object state);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action, state, and `System.Threading.CancellationToken`.</summary>
  /// <param name="action">The delegate that represents the code to execute in the task.</param>
  /// <param name="state">An object representing data to be used by the action.</param>
  /// <param name="cancellationToken">The `System.Threading.Tasks.TaskFactory.CancellationToken` that the new task will observe.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is null.</exception>
  public Task(Action<object> action, object state, CancellationToken cancellationToken);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action, state, and options.</summary>
  /// <param name="action">The delegate that represents the code to execute in the task.</param>
  /// <param name="state">An object representing data to be used by the action.</param>
  /// <param name="cancellationToken">The `System.Threading.Tasks.TaskFactory.CancellationToken` that the new task will observe.</param>
  /// <param name="creationOptions">The `System.Threading.Tasks.TaskCreationOptions` used to customize the task's behavior.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskCreationOptions`.</exception>
  public Task(Action<object> action, object state, CancellationToken cancellationToken, TaskCreationOptions creationOptions);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action, state, and options.</summary>
  /// <param name="action">The delegate that represents the code to execute in the task.</param>
  /// <param name="state">An object representing data to be used by the action.</param>
  /// <param name="creationOptions">The `System.Threading.Tasks.TaskCreationOptions` used to customize the task's behavior.</param>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskCreationOptions`.</exception>
  public Task(Action<object> action, object state, TaskCreationOptions creationOptions);

  /// <summary>Configures an awaiter used to await this `System.Threading.Tasks.Task`.</summary>
  /// <param name="continueOnCapturedContext">`true` to attempt to marshal the continuation back to the original context captured; otherwise, `false`.</param>
  /// <returns>An object used to await this task.</returns>
  public ConfiguredTaskAwaitable ConfigureAwait(bool continueOnCapturedContext);

  /// <summary>Configures an awaiter used to await this `System.Threading.Tasks.Task`.</summary>
  /// <param name="options">Options used to configure how awaits on this task are performed.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `options` argument specifies an invalid value.</exception>
  /// <returns>An object used to await this task.</returns>
  public ConfiguredTaskAwaitable ConfigureAwait(ConfigureAwaitOptions options);

  /// <summary>Creates a continuation that receives caller-supplied state information and executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the task completes. When run, the delegate is passed the completed task and a caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <returns>A new continuation task.</returns>
  public Task ContinueWith(Action<Task,object> continuationAction, object state);

  /// <summary>Creates a continuation that receives caller-supplied state information and a cancellation token and that executes asynchronously when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task,object> continuationAction, object state, CancellationToken cancellationToken);

  /// <summary>Creates a continuation that receives caller-supplied state information and a cancellation token and that executes when the target `System.Threading.Tasks.Task` completes. The continuation executes based on a set of specified conditions and uses a specified scheduler.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task,object> continuationAction, object state, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation that receives caller-supplied state information and executes when the target `System.Threading.Tasks.Task` completes. The continuation executes based on a set of specified conditions.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task,object> continuationAction, object state, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation that receives caller-supplied state information and executes asynchronously when the target `System.Threading.Tasks.Task` completes. The continuation uses a specified scheduler.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task,object> continuationAction, object state, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task> continuationAction);

  /// <summary>Creates a continuation that receives a cancellation token and executes asynchronously when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="cancellationToken">The `System.Threading.Tasks.TaskFactory.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created the token has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is null.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task> continuationAction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation that executes when the target task competes according to the specified `System.Threading.Tasks.TaskContinuationOptions`. The continuation receives a cancellation token and uses a specified scheduler.</summary>
  /// <param name="continuationAction">An action to run according to the specified `continuationOptions`. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="cancellationToken">The `System.Threading.Tasks.TaskFactory.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created the token has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is null. -or- The `scheduler` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task> continuationAction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes when the target task completes according to the specified `System.Threading.Tasks.TaskContinuationOptions`.</summary>
  /// <param name="continuationAction">An action to run according to the specified `continuationOptions`. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task> continuationAction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes. The continuation uses a specified scheduler.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`. -or- The `scheduler` argument is null.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task> continuationAction, TaskScheduler scheduler);

  /// <summary>Creates a continuation that receives caller-supplied state information and executes asynchronously when the target `System.Threading.Tasks.Task` completes and returns a value.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,object,TResult> continuationFunction, object state);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes and returns a value. The continuation receives caller-supplied state information and a cancellation token.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,object,TResult> continuationFunction, object state, CancellationToken cancellationToken);

  /// <summary>Creates a continuation that executes based on the specified task continuation options when the target `System.Threading.Tasks.Task` completes and returns a value. The continuation receives caller-supplied state information and a cancellation token and uses the specified scheduler.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,object,TResult> continuationFunction, object state, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes based on the specified task continuation options when the target `System.Threading.Tasks.Task` completes. The continuation receives caller-supplied state information.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,object,TResult> continuationFunction, object state, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes. The continuation receives caller-supplied state information and uses a specified scheduler.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,object,TResult> continuationFunction, object state, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes and returns a value.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is null.</exception>
  /// <returns>A new continuation task.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,TResult> continuationFunction);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes and returns a value. The continuation receives a cancellation token.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="cancellationToken">The `System.Threading.Tasks.TaskFactory.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed. -or- The `System.Threading.CancellationTokenSource` that created the token has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is null.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation that executes according to the specified continuation options and returns a value. The continuation is passed a cancellation token and uses a specified scheduler.</summary>
  /// <param name="continuationFunction">A function to run according to the specified `continuationOptions.` When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="cancellationToken">The `System.Threading.Tasks.TaskFactory.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed. -or- The `System.Threading.CancellationTokenSource` that created the token has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is null. -or- The `scheduler` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes according to the specified continuation options and returns a value.</summary>
  /// <param name="continuationFunction">A function to run according to the condition specified in `continuationOptions`. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes and returns a value. The continuation uses a specified scheduler.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is null. -or- The `scheduler` argument is null.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWith<TResult>(Func<Task,TResult> continuationFunction, TaskScheduler scheduler);

  /// <summary>Creates a task that completes after a specified number of milliseconds.</summary>
  /// <param name="millisecondsDelay">The number of milliseconds to wait before completing the returned task, or -1 to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `millisecondsDelay` argument is less than -1.</exception>
  /// <returns>A task that represents the time delay.</returns>
  public static Task Delay(int millisecondsDelay);

  /// <summary>Creates a cancellable task that completes after a specified number of milliseconds.</summary>
  /// <param name="millisecondsDelay">The number of milliseconds to wait before completing the returned task, or -1 to wait indefinitely.</param>
  /// <param name="cancellationToken">A cancellation token to observe while waiting for the task to complete.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `millisecondsDelay` argument is less than -1.</exception>
  /// <exception cref="T:System.OperationCanceledException">The task has been canceled. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task has been canceled.</exception>
  /// <returns>A task that represents the time delay.</returns>
  public static Task Delay(int millisecondsDelay, CancellationToken cancellationToken);

  /// <summary>Creates a task that completes after a specified time interval.</summary>
  /// <param name="delay">The time span to wait before completing the returned task, or `Timeout.InfiniteTimeSpan` to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`delay` represents a negative time interval other than `Timeout.InfiniteTimeSpan`. -or- The `delay` argument's `System.TimeSpan.TotalMilliseconds` property is greater than 4294967294 on .NET 6 and later versions, or `System.Int32.MaxValue` on all previous versions.</exception>
  /// <returns>A task that represents the time delay.</returns>
  public static Task Delay(TimeSpan delay);

  /// <summary>Creates a cancellable task that completes after a specified time interval.</summary>
  /// <param name="delay">The time span to wait before completing the returned task, or `Timeout.InfiniteTimeSpan` to wait indefinitely.</param>
  /// <param name="cancellationToken">A cancellation token to observe while waiting for the task to complete.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`delay` represents a negative time interval other than `Timeout.InfiniteTimeSpan`. -or- The `delay` argument's `System.TimeSpan.TotalMilliseconds` property is greater than 4294967294 on .NET 6 and later versions, or `System.Int32.MaxValue` on all previous versions.</exception>
  /// <exception cref="T:System.OperationCanceledException">The task has been canceled. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task has been canceled.</exception>
  /// <returns>A task that represents the time delay.</returns>
  public static Task Delay(TimeSpan delay, CancellationToken cancellationToken);

  /// <summary>Creates a task that completes after a specified time interval.</summary>
  /// <param name="delay">The `System.TimeSpan` to wait before completing the returned task, or `System.Threading.Timeout.InfiniteTimeSpan` to wait indefinitely.</param>
  /// <param name="timeProvider">The `System.TimeProvider` with which to interpret `delay`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`delay` represents a negative time interval other than `System.Threading.Timeout.InfiniteTimeSpan`. -or- `delay`'s `System.TimeSpan.TotalMilliseconds` property is greater than 4294967294.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `timeProvider` argument is `null`.</exception>
  /// <returns>A task that represents the time delay.</returns>
  public static Task Delay(TimeSpan delay, TimeProvider timeProvider);

  /// <summary>Creates a cancellable task that completes after a specified time interval.</summary>
  /// <param name="delay">The `System.TimeSpan` to wait before completing the returned task, or `System.Threading.Timeout.InfiniteTimeSpan` to wait indefinitely.</param>
  /// <param name="timeProvider">The `System.TimeProvider` with which to interpret `delay`.</param>
  /// <param name="cancellationToken">A cancellation token to observe while waiting for the task to complete.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`delay` represents a negative time interval other than `System.Threading.Timeout.InfiniteTimeSpan`. -or- `delay`'s `System.TimeSpan.TotalMilliseconds` property is greater than 4294967294.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `timeProvider` argument is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the time delay.</returns>
  public static Task Delay(TimeSpan delay, TimeProvider timeProvider, CancellationToken cancellationToken);

  /// <summary>Releases all resources used by the current instance of the `System.Threading.Tasks.Task` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">The task is not in one of the final states: `System.Threading.Tasks.TaskStatus.RanToCompletion`, `System.Threading.Tasks.TaskStatus.Faulted`, or `System.Threading.Tasks.TaskStatus.Canceled`.</exception>
  public void Dispose();

  /// <summary>Creates a `System.Threading.Tasks.Task` that's completed due to cancellation with a specified cancellation token.</summary>
  /// <param name="cancellationToken">The cancellation token with which to complete the task.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Cancellation has not been requested for `cancellationToken`; its `System.Threading.CancellationToken.IsCancellationRequested` property is `false`.</exception>
  /// <returns>The canceled task.</returns>
  public static Task FromCanceled(CancellationToken cancellationToken);

  /// <summary>Creates a `System.Threading.Tasks.Task` that's completed due to cancellation with a specified cancellation token.</summary>
  /// <param name="cancellationToken">The cancellation token with which to complete the task.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Cancellation has not been requested for `cancellationToken`; its `System.Threading.CancellationToken.IsCancellationRequested` property is `false`.</exception>
  /// <returns>The canceled task.</returns>
  public static Task<TResult> FromCanceled<TResult>(CancellationToken cancellationToken);

  /// <summary>Creates a `System.Threading.Tasks.Task` that has completed with a specified exception.</summary>
  /// <param name="exception">The exception with which to complete the task.</param>
  /// <returns>The faulted task.</returns>
  public static Task FromException(Exception exception);

  /// <summary>Creates a `System.Threading.Tasks.Task` that's completed with a specified exception.</summary>
  /// <param name="exception">The exception with which to complete the task.</param>
  /// <returns>The faulted task.</returns>
  public static Task<TResult> FromException<TResult>(Exception exception);

  /// <summary>Creates a `System.Threading.Tasks.Task` that's completed successfully with the specified result.</summary>
  /// <param name="result">The result to store into the completed task.</param>
  /// <returns>The successfully completed task.</returns>
  public static Task<TResult> FromResult<TResult>(TResult result);

  /// <summary>Gets an awaiter used to await this `System.Threading.Tasks.Task`.</summary>
  /// <returns>An awaiter instance.</returns>
  public TaskAwaiter GetAwaiter();

  /// <summary>Queues the specified work to run on the thread pool and returns a `System.Threading.Tasks.Task` object that represents that work.</summary>
  /// <param name="action">The work to execute asynchronously.</param>
  /// <exception cref="T:System.ArgumentNullException">The `action` parameter was `null`.</exception>
  /// <returns>A task that represents the work queued to execute in the ThreadPool.</returns>
  public static Task Run(Action action);

  /// <summary>Queues the specified work to run on the thread pool and returns a `System.Threading.Tasks.Task` object that represents that work. A cancellation token allows the work to be cancelled if it has not yet started.</summary>
  /// <param name="action">The work to execute asynchronously.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the work if it has not yet started. `System.Threading.Tasks.Task.Run(System.Action,System.Threading.CancellationToken)` does not pass `cancellationToken` to `action`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `action` parameter is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The task has been canceled. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with `cancellationToken` was disposed.</exception>
  /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task has been canceled.</exception>
  /// <returns>A task that represents the work queued to execute in the thread pool.</returns>
  public static Task Run(Action action, CancellationToken cancellationToken);

  /// <summary>Queues the specified work to run on the thread pool and returns a proxy for the task returned by `function`.</summary>
  /// <param name="function">The work to execute asynchronously.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` parameter was `null`.</exception>
  /// <returns>A task that represents a proxy for the task returned by `function`.</returns>
  public static Task Run(Func<Task> function);

  /// <summary>Queues the specified work to run on the thread pool and returns a proxy for the task returned by `function`. A cancellation token allows the work to be cancelled if it has not yet started.</summary>
  /// <param name="function">The work to execute asynchronously.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the work if it has not yet started. `System.Threading.Tasks.Task.Run(System.Func{System.Threading.Tasks.Task},System.Threading.CancellationToken)` does not pass `cancellationToken` to `action`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` parameter was `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The task has been canceled. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with `cancellationToken` was disposed.</exception>
  /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task has been canceled.</exception>
  /// <returns>A task that represents a proxy for the task returned by `function`.</returns>
  public static Task Run(Func<Task> function, CancellationToken cancellationToken);

  /// <summary>Runs the `System.Threading.Tasks.Task` synchronously on the current `System.Threading.Tasks.TaskScheduler`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` instance has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.Tasks.Task` is not in a valid state to be started. It may have already been started, executed, or canceled, or it may have been created in a manner that doesn't support direct scheduling.</exception>
  public void RunSynchronously();

  /// <summary>Runs the `System.Threading.Tasks.Task` synchronously on the `System.Threading.Tasks.TaskScheduler` provided.</summary>
  /// <param name="scheduler">The scheduler on which to attempt to run this task inline.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` instance has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.Tasks.Task` is not in a valid state to be started. It may have already been started, executed, or canceled, or it may have been created in a manner that doesn't support direct scheduling.</exception>
  public void RunSynchronously(TaskScheduler scheduler);

  /// <summary>Queues the specified work to run on the thread pool and returns a proxy for the `Task(TResult)` returned by `function`. A cancellation token allows the work to be cancelled if it has not yet started.</summary>
  /// <param name="function">The work to execute asynchronously.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` parameter was `null`.</exception>
  /// <returns>A `Task(TResult)` that represents a proxy for the `Task(TResult)` returned by `function`.</returns>
  public static Task<TResult> Run<TResult>(Func<Task<TResult>> function);

  /// <summary>Queues the specified work to run on the thread pool and returns a proxy for the `Task(TResult)` returned by `function`.</summary>
  /// <param name="function">The work to execute asynchronously.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the work if it has not yet started. `System.Threading.Tasks.Task.Run(System.Func{System.Threading.Tasks.Task{}},System.Threading.CancellationToken)` does not pass `cancellationToken` to `action`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` parameter was `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The task has been canceled. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with `cancellationToken` was disposed.</exception>
  /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task has been canceled.</exception>
  /// <returns>A `Task(TResult)` that represents a proxy for the `Task(TResult)` returned by `function`.</returns>
  public static Task<TResult> Run<TResult>(Func<Task<TResult>> function, CancellationToken cancellationToken);

  /// <summary>Queues the specified work to run on the thread pool and returns a `System.Threading.Tasks.Task` object that represents that work. A cancellation token allows the work to be cancelled if it has not yet started.</summary>
  /// <param name="function">The work to execute asynchronously.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` parameter is `null`.</exception>
  /// <returns>A task object that represents the work queued to execute in the thread pool.</returns>
  public static Task<TResult> Run<TResult>(Func<TResult> function);

  /// <summary>Queues the specified work to run on the thread pool and returns a `Task(TResult)` object that represents that work.</summary>
  /// <param name="function">The work to execute asynchronously.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to cancel the work if it has not yet started. `System.Threading.Tasks.Task.Run(System.Func{},System.Threading.CancellationToken)` does not pass `cancellationToken` to `action`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` parameter is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The task has been canceled. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` associated with `cancellationToken` was disposed.</exception>
  /// <exception cref="T:System.Threading.Tasks.TaskCanceledException">The task has been canceled.</exception>
  /// <returns>A `Task(TResult)` that represents the work queued to execute in the thread pool.</returns>
  public static Task<TResult> Run<TResult>(Func<TResult> function, CancellationToken cancellationToken);

  /// <summary>Starts the `System.Threading.Tasks.Task`, scheduling it for execution to the current `System.Threading.Tasks.TaskScheduler`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` instance has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.Tasks.Task` is not in a valid state to be started. It may have already been started, executed, or canceled, or it may have been created in a manner that doesn't support direct scheduling.</exception>
  public void Start();

  /// <summary>Starts the `System.Threading.Tasks.Task`, scheduling it for execution to the specified `System.Threading.Tasks.TaskScheduler`.</summary>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` with which to associate and execute this task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.Tasks.Task` is not in a valid state to be started. It may have already been started, executed, or canceled, or it may have been created in a manner that doesn't support direct scheduling.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` instance has been disposed.</exception>
  /// <exception cref="T:System.Threading.Tasks.TaskSchedulerException">The scheduler was unable to queue this task.</exception>
  public void Start(TaskScheduler scheduler);

  /// <summary>Waits for the `System.Threading.Tasks.Task` to complete execution.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.AggregateException">The task was canceled. The `System.AggregateException.InnerExceptions` collection contains a `System.Threading.Tasks.TaskCanceledException` object. -or- An exception was thrown during the execution of the task. The `System.AggregateException.InnerExceptions` collection contains information about the exception or exceptions.</exception>
  public void Wait();

  /// <summary>Waits for the `System.Threading.Tasks.Task` to complete execution within a specified number of milliseconds.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.AggregateException">The task was canceled. The `System.AggregateException.InnerExceptions` collection contains a `System.Threading.Tasks.TaskCanceledException` object. -or- An exception was thrown during the execution of the task. The `System.AggregateException.InnerExceptions` collection contains information about the exception or exceptions.</exception>
  /// <returns>`true` if the `System.Threading.Tasks.Task` completed execution within the allotted time; otherwise, `false`.</returns>
  public bool Wait(int millisecondsTimeout);

  /// <summary>Waits for the `System.Threading.Tasks.Task` to complete execution. The wait terminates if a timeout interval elapses or a cancellation token is canceled before the task completes.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">A cancellation token to observe while waiting for the task to complete.</param>
  /// <exception cref="T:System.OperationCanceledException">The `cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.AggregateException">The task was canceled. The `System.AggregateException.InnerExceptions` collection contains a `System.Threading.Tasks.TaskCanceledException` object. -or- An exception was thrown during the execution of the task. The `System.AggregateException.InnerExceptions` collection contains information about the exception or exceptions.</exception>
  /// <returns>`true` if the `System.Threading.Tasks.Task` completed execution within the allotted time; otherwise, `false`.</returns>
  public bool Wait(int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Waits for the `System.Threading.Tasks.Task` to complete execution. The wait terminates if a cancellation token is canceled before the task completes.</summary>
  /// <param name="cancellationToken">A cancellation token to observe while waiting for the task to complete.</param>
  /// <exception cref="T:System.OperationCanceledException">The `cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The task has been disposed.</exception>
  /// <exception cref="T:System.AggregateException">The task was canceled. The `System.AggregateException.InnerExceptions` collection contains a `System.Threading.Tasks.TaskCanceledException` object. -or- An exception was thrown during the execution of the task. The `System.AggregateException.InnerExceptions` collection contains information about the exception or exceptions.</exception>
  public void Wait(CancellationToken cancellationToken);

  /// <summary>Waits for the `System.Threading.Tasks.Task` to complete execution within a specified time interval.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.AggregateException">The task was canceled. The `System.AggregateException.InnerExceptions` collection contains a `System.Threading.Tasks.TaskCanceledException` object. -or- An exception was thrown during the execution of the task. The `System.AggregateException.InnerExceptions` collection contains information about the exception or exceptions.</exception>
  /// <returns>`true` if the `System.Threading.Tasks.Task` completed execution within the allotted time; otherwise, `false`.</returns>
  public bool Wait(TimeSpan timeout);

  /// <summary>Waits for the `System.Threading.Tasks.Task` to complete execution.</summary>
  /// <param name="timeout">The time to wait, or `System.Threading.Timeout.InfiniteTimeSpan` to wait indefinitely</param>
  /// <param name="cancellationToken">A `System.Threading.CancellationToken` to observe while waiting for the task to complete.</param>
  /// <exception cref="T:System.AggregateException">The `System.Threading.Tasks.Task` was canceled -or- an exception was thrown during the execution of the `System.Threading.Tasks.Task`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out -or- timeout is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `cancellationToken` was canceled.</exception>
  /// <returns>`true` if the `System.Threading.Tasks.Task` completed execution within the allotted time; otherwise, `false`.</returns>
  public bool Wait(TimeSpan timeout, CancellationToken cancellationToken);

  /// <summary>Waits for all of the provided `System.Threading.Tasks.Task` objects to complete execution unless the wait is cancelled.</summary>
  /// <param name="tasks">A collection of tasks on which to wait.</param>
  /// <param name="cancellationToken">A token to observe while waiting for the tasks to complete.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a `null` element.</exception>
  /// <exception cref="T:System.ObjectDisposedException">One or more of the `System.Threading.Tasks.Task` objects in tasks has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.AggregateException">At least one of the `System.Threading.Tasks.Task` instances was canceled. If a task was canceled, the `System.AggregateException` contains an `System.OperationCanceledException` in its `System.AggregateException.InnerExceptions` collection.</exception>
  public static void WaitAll(IEnumerable<Task> tasks, CancellationToken cancellationToken = default);

  /// <summary>Waits for all of the provided `System.Threading.Tasks.Task` objects to complete execution.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument contains a `null` element.</exception>
  /// <exception cref="T:System.AggregateException">At least one of the `System.Threading.Tasks.Task` instances was canceled. -or- An exception was thrown during the execution of at least one of the `System.Threading.Tasks.Task` instances.</exception>
  public static void WaitAll(ReadOnlySpan<Task> tasks);

  /// <summary>Waits for all of the provided `System.Threading.Tasks.Task` objects to complete execution.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <exception cref="T:System.ObjectDisposedException">One or more of the `System.Threading.Tasks.Task` objects in `tasks` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <exception cref="T:System.AggregateException">At least one of the `System.Threading.Tasks.Task` instances was canceled. If a task was canceled, the `System.AggregateException` exception contains an `System.OperationCanceledException` exception in its `System.AggregateException.InnerExceptions` collection. -or- An exception was thrown during the execution of at least one of the `System.Threading.Tasks.Task` instances.</exception>
  public static void WaitAll(params Task[] tasks);

  /// <summary>Waits for all of the provided `System.Threading.Tasks.Task` objects to complete execution within a specified number of milliseconds.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">One or more of the `System.Threading.Tasks.Task` objects in `tasks` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">At least one of the `System.Threading.Tasks.Task` instances was canceled. If a task was canceled, the `System.AggregateException` contains an `System.OperationCanceledException` in its `System.AggregateException.InnerExceptions` collection. -or- An exception was thrown during the execution of at least one of the `System.Threading.Tasks.Task` instances.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <returns>`true` if all of the `System.Threading.Tasks.Task` instances completed execution within the allotted time; otherwise, `false`.</returns>
  public static bool WaitAll(Task[] tasks, int millisecondsTimeout);

  /// <summary>Waits for all of the provided `System.Threading.Tasks.Task` objects to complete execution within a specified number of milliseconds or until the wait is cancelled.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">A `System.Threading.Tasks.TaskFactory.CancellationToken` to observe while waiting for the tasks to complete.</param>
  /// <exception cref="T:System.ObjectDisposedException">One or more of the `System.Threading.Tasks.Task` objects in `tasks` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">At least one of the `System.Threading.Tasks.Task` instances was canceled. If a task was canceled, the `System.AggregateException` contains an `System.OperationCanceledException` in its `System.AggregateException.InnerExceptions` collection. -or- An exception was thrown during the execution of at least one of the `System.Threading.Tasks.Task` instances.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `cancellationToken` was canceled.</exception>
  /// <returns>`true` if all of the `System.Threading.Tasks.Task` instances completed execution within the allotted time; otherwise, `false`.</returns>
  public static bool WaitAll(Task[] tasks, int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Waits for all of the provided `System.Threading.Tasks.Task` objects to complete execution unless the wait is cancelled.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <param name="cancellationToken">A `System.Threading.Tasks.TaskFactory.CancellationToken` to observe while waiting for the tasks to complete.</param>
  /// <exception cref="T:System.OperationCanceledException">The `cancellationToken` was canceled.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">At least one of the `System.Threading.Tasks.Task` instances was canceled. If a task was canceled, the `System.AggregateException` contains an `System.OperationCanceledException` in its `System.AggregateException.InnerExceptions` collection. -or- An exception was thrown during the execution of at least one of the `System.Threading.Tasks.Task` instances.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <exception cref="T:System.ObjectDisposedException">One or more of the `System.Threading.Tasks.Task` objects in `tasks` has been disposed.</exception>
  public static void WaitAll(Task[] tasks, CancellationToken cancellationToken);

  /// <summary>Waits for all of the provided cancellable `System.Threading.Tasks.Task` objects to complete execution within a specified time interval.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">One or more of the `System.Threading.Tasks.Task` objects in `tasks` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.AggregateException">At least one of the `System.Threading.Tasks.Task` instances was canceled. If a task was canceled, the `System.AggregateException` contains an `System.OperationCanceledException` in its `System.AggregateException.InnerExceptions` collection. -or- An exception was thrown during the execution of at least one of the `System.Threading.Tasks.Task` instances.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <returns>`true` if all of the `System.Threading.Tasks.Task` instances completed execution within the allotted time; otherwise, `false`.</returns>
  public static bool WaitAll(Task[] tasks, TimeSpan timeout);

  /// <summary>Waits for any of the provided `System.Threading.Tasks.Task` objects to complete execution.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <returns>The index of the completed `System.Threading.Tasks.Task` object in the `tasks` array.</returns>
  public static int WaitAny(params Task[] tasks);

  /// <summary>Waits for any of the provided `System.Threading.Tasks.Task` objects to complete execution within a specified number of milliseconds.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <returns>The index of the completed task in the `tasks` array argument, or -1 if the timeout occurred.</returns>
  public static int WaitAny(Task[] tasks, int millisecondsTimeout);

  /// <summary>Waits for any of the provided `System.Threading.Tasks.Task` objects to complete execution within a specified number of milliseconds or until a cancellation token is cancelled.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">A `System.Threading.Tasks.TaskFactory.CancellationToken` to observe while waiting for a task to complete.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `cancellationToken` was canceled.</exception>
  /// <returns>The index of the completed task in the `tasks` array argument, or -1 if the timeout occurred.</returns>
  public static int WaitAny(Task[] tasks, int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Waits for any of the provided `System.Threading.Tasks.Task` objects to complete execution unless the wait is cancelled.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <param name="cancellationToken">A `System.Threading.Tasks.TaskFactory.CancellationToken` to observe while waiting for a task to complete.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <exception cref="T:System.OperationCanceledException">The `cancellationToken` was canceled.</exception>
  /// <returns>The index of the completed task in the `tasks` array argument.</returns>
  public static int WaitAny(Task[] tasks, CancellationToken cancellationToken);

  /// <summary>Waits for any of the provided `System.Threading.Tasks.Task` objects to complete execution within a specified time interval.</summary>
  /// <param name="tasks">An array of `System.Threading.Tasks.Task` instances on which to wait.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `System.TimeSpan.TotalMilliseconds` property of the `timeout` argument is a negative number other than -1, which represents an infinite time-out. -or- The `System.TimeSpan.TotalMilliseconds` property of the `timeout` argument is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` argument contains a null element.</exception>
  /// <returns>The index of the completed task in the `tasks` array argument, or -1 if the timeout occurred.</returns>
  public static int WaitAny(Task[] tasks, TimeSpan timeout);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes or when the specified `System.Threading.CancellationToken` has cancellation requested.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for a cancellation request.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task WaitAsync(CancellationToken cancellationToken);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes or when the specified timeout expires.</summary>
  /// <param name="timeout">The timeout after which the `System.Threading.Tasks.Task` should be faulted with a `System.TimeoutException` if it hasn't otherwise completed.</param>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task WaitAsync(TimeSpan timeout);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes, when the specified timeout expires, or when the specified `System.Threading.CancellationToken` has cancellation requested.</summary>
  /// <param name="timeout">The timeout after which the `System.Threading.Tasks.Task` should be faulted with a `System.TimeoutException` if it hasn't otherwise completed.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for a cancellation request.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task WaitAsync(TimeSpan timeout, CancellationToken cancellationToken);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes or when the specified timeout expires.</summary>
  /// <param name="timeout">The timeout after which the `System.Threading.Tasks.Task` should be faulted with a `System.TimeoutException` if it hasn't otherwise completed.</param>
  /// <param name="timeProvider">The `System.TimeProvider` with which to interpret `timeout`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `timeProvider` argument is `null`.</exception>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task WaitAsync(TimeSpan timeout, TimeProvider timeProvider);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes, when the specified timeout expires, or when the specified `System.Threading.CancellationToken` has cancellation requested.</summary>
  /// <param name="timeout">The timeout after which the `System.Threading.Tasks.Task` should be faulted with a `System.TimeoutException` if it hasn't otherwise completed.</param>
  /// <param name="timeProvider">The `System.TimeProvider` with which to interpret `timeout`.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for a cancellation request.</param>
  /// <exception cref="T:System.ArgumentNullException">The `timeProvider` argument is `null`.</exception>
  /// <exception cref="T:System.TimeoutException">The timeout expired. This exception is stored into the returned task.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task WaitAsync(TimeSpan timeout, TimeProvider timeProvider, CancellationToken cancellationToken);

  /// <summary>Creates a task that will complete when all of the `System.Threading.Tasks.Task` objects in an enumerable collection have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument was `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` collection contained a `null` task.</exception>
  /// <returns>A task that represents the completion of all of the supplied tasks.</returns>
  public static Task WhenAll(IEnumerable<Task> tasks);

  /// <summary>Creates a task that will complete when all of the supplied tasks have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` task.</exception>
  /// <returns>A task that represents the completion of all of the supplied tasks.</returns>
  public static Task WhenAll(ReadOnlySpan<Task> tasks);

  /// <summary>Creates a task that will complete when all of the `System.Threading.Tasks.Task` objects in an array have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument was `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contained a `null` task.</exception>
  /// <returns>A task that represents the completion of all of the supplied tasks.</returns>
  public static Task WhenAll(params Task[] tasks);

  /// <summary>Creates a task that will complete when all of the `System.Threading.Tasks.Task` objects in an enumerable collection have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument was `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` collection contained a `null` task.</exception>
  /// <returns>A task that represents the completion of all of the supplied tasks.</returns>
  public static Task<TResult[]> WhenAll<TResult>(IEnumerable<Task<TResult>> tasks);

  /// <summary>Creates a task that will complete when all of the supplied tasks have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` task.</exception>
  /// <returns>A task that represents the completion of all of the supplied tasks.</returns>
  public static Task<TResult[]> WhenAll<TResult>(ReadOnlySpan<Task<TResult>> tasks);

  /// <summary>Creates a task that will complete when all of the `System.Threading.Tasks.Task` objects in an array have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument was `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contained a `null` task.</exception>
  /// <returns>A task that represents the completion of all of the supplied tasks.</returns>
  public static Task<TResult[]> WhenAll<TResult>(params Task<TResult>[] tasks);

  /// <summary>Creates a task that will complete when any of the supplied tasks have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument was `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contained a null task, or was empty.</exception>
  /// <returns>A task that represents the completion of one of the supplied tasks. The return task's Result is the task that completed.</returns>
  public static Task<Task> WhenAny(IEnumerable<Task> tasks);

  /// <summary>Creates a task that will complete when either of the supplied tasks have completed.</summary>
  /// <param name="task1">The first task to wait on for completion.</param>
  /// <param name="task2">The second task to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">`task1` or `task2` was `null`.</exception>
  /// <returns>A new task that represents the completion of one of the supplied tasks. Its `Result` is the task that completed first.</returns>
  public static Task<Task> WhenAny(Task task1, Task task2);

  /// <summary>Creates a task that will complete when any of the supplied tasks have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` task, or is empty.</exception>
  /// <returns>A task that represents the completion of one of the supplied tasks. The return Task's Result is the task that completed.</returns>
  public static Task<Task> WhenAny(ReadOnlySpan<Task> tasks);

  /// <summary>Creates a task that will complete when any of the supplied tasks have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument was null.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contained a null task, or was empty.</exception>
  /// <returns>A task that represents the completion of one of the supplied tasks. The return task's Result is the task that completed.</returns>
  public static Task<Task> WhenAny(params Task[] tasks);

  /// <summary>Creates a task that will complete when any of the supplied tasks have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument was `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contained a null task, or was empty.</exception>
  /// <returns>A task that represents the completion of one of the supplied tasks. The return task's Result is the task that completed.</returns>
  public static Task<Task<TResult>> WhenAny<TResult>(IEnumerable<Task<TResult>> tasks);

  /// <summary>Creates a task that will complete when either of the supplied tasks have completed.</summary>
  /// <param name="task1">The first task to wait on for completion.</param>
  /// <param name="task2">The second task to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">`task1` or `task2` was `null`.</exception>
  /// <returns>A task that represents the completion of one of the supplied tasks. The returned task's `TResult` is the task that completed first.</returns>
  public static Task<Task<TResult>> WhenAny<TResult>(Task<TResult> task1, Task<TResult> task2);

  /// <summary>Creates a task that will complete when any of the supplied tasks have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` task, or is empty.</exception>
  /// <returns>A task that represents the completion of one of the supplied tasks. The return Task's Result is the task that completed.</returns>
  public static Task<Task<TResult>> WhenAny<TResult>(ReadOnlySpan<Task<TResult>> tasks);

  /// <summary>Creates a task that will complete when any of the supplied tasks have completed.</summary>
  /// <param name="tasks">The tasks to wait on for completion.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` argument was null.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contained a null task, or was empty.</exception>
  /// <returns>A task that represents the completion of one of the supplied tasks. The return task's Result is the task that completed.</returns>
  public static Task<Task<TResult>> WhenAny<TResult>(params Task<TResult>[] tasks);

  /// <summary>Creates an `` that will yield the supplied tasks as those tasks complete.</summary>
  /// <param name="tasks">The tasks to iterate through as they complete.</param>
  /// <returns>An `` for iterating through the supplied tasks.</returns>
  public static IAsyncEnumerable<Task> WhenEach(IEnumerable<Task> tasks);

  /// <summary>Creates an `System.Collections.Generic.IAsyncEnumerable` that will yield the supplied tasks as those tasks complete.</summary>
  /// <param name="tasks">The task to iterate through when completed.</param>
  /// <exception cref="T:System.ArgumentNullException">`tasks` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`tasks` contains a `null`.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` for iterating through the supplied tasks.</returns>
  public static IAsyncEnumerable<Task> WhenEach(params Task[] tasks);

  /// <summary>Creates an `` that will yield the supplied tasks as those tasks complete.</summary>
  /// <param name="tasks">The tasks to iterate through as they complete.</param>
  /// <returns>An `` for iterating through the supplied tasks.</returns>
  public static IAsyncEnumerable<Task> WhenEach(ReadOnlySpan<Task> tasks);

  /// <summary>Creates an `` that will yield the supplied tasks as those tasks complete.</summary>
  /// <param name="tasks">The tasks to iterate through as they complete.</param>
  /// <returns>An `` for iterating through the supplied tasks.</returns>
  public static IAsyncEnumerable<Task<TResult>> WhenEach<TResult>(IEnumerable<Task<TResult>> tasks);

  /// <summary>Creates an `` that will yield the supplied tasks as those tasks complete.</summary>
  /// <param name="tasks">The tasks to iterate through as they complete.</param>
  /// <returns>An `` for iterating through the supplied tasks.</returns>
  public static IAsyncEnumerable<Task<TResult>> WhenEach<TResult>(params Task<TResult>[] tasks);

  /// <summary>Creates an `` that will yield the supplied tasks as those tasks complete.</summary>
  /// <param name="tasks">The tasks to iterate through as they complete.</param>
  /// <returns>An `` for iterating through the supplied tasks.</returns>
  public static IAsyncEnumerable<Task<TResult>> WhenEach<TResult>(ReadOnlySpan<Task<TResult>> tasks);

  /// <summary>Creates an awaitable task that asynchronously yields back to the current context when awaited.</summary>
  /// <returns>A context that, when awaited, will asynchronously transition back into the current context at the time of the await. If the current `System.Threading.SynchronizationContext` is non-null, it is treated as the current context. Otherwise, the task scheduler that is associated with the currently executing task is treated as the current context.</returns>
  public static YieldAwaitable Yield();
}

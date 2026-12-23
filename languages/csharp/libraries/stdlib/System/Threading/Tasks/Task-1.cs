using System.Threading.Tasks;

/// <summary>Represents an asynchronous operation that can return a value.</summary>
public class Task<TResult> : Task {

  /// <summary>Gets a factory method for creating and configuring `System.Threading.Tasks.Task` instances.</summary>
  /// <returns>A factory object that can create a variety of `System.Threading.Tasks.Task` objects.</returns>
  public static TaskFactory<TResult> Factory { get; }

  /// <summary>Gets the result value of this `System.Threading.Tasks.Task`.</summary>
  /// <exception cref="T:System.AggregateException">The task was canceled. The `System.AggregateException.InnerExceptions` collection contains a `System.Threading.Tasks.TaskCanceledException` object. -or- An exception was thrown during the execution of the task. The `System.AggregateException.InnerExceptions` collection contains information about the exception or exceptions.</exception>
  /// <returns>The result value of this `System.Threading.Tasks.Task`, which is of the same type as the task's type parameter.</returns>
  public TResult Result { get; }

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified function and state.</summary>
  /// <param name="function">The delegate that represents the code to execute in the task. When the function has completed, the task's `System.Threading.Tasks.Task.Result` property will be set to return the result value of the function.</param>
  /// <param name="state">An object representing data to be used by the action.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `function` argument is `null`.</exception>
  public Task(Func<object,TResult> function, object state);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action, state, and options.</summary>
  /// <param name="function">The delegate that represents the code to execute in the task. When the function has completed, the task's `System.Threading.Tasks.Task.Result` property will be set to return the result value of the function.</param>
  /// <param name="state">An object representing data to be used by the function.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to be assigned to the new task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `function` argument is `null`.</exception>
  public Task(Func<object,TResult> function, object state, CancellationToken cancellationToken);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action, state, and options.</summary>
  /// <param name="function">The delegate that represents the code to execute in the task. When the function has completed, the task's `System.Threading.Tasks.Task.Result` property will be set to return the result value of the function.</param>
  /// <param name="state">An object representing data to be used by the function.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to be assigned to the new task.</param>
  /// <param name="creationOptions">The `System.Threading.Tasks.TaskCreationOptions` used to customize the task's behavior.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskCreationOptions`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `function` argument is `null`.</exception>
  public Task(Func<object,TResult> function, object state, CancellationToken cancellationToken, TaskCreationOptions creationOptions);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified action, state, and options.</summary>
  /// <param name="function">The delegate that represents the code to execute in the task. When the function has completed, the task's `System.Threading.Tasks.Task.Result` property will be set to return the result value of the function.</param>
  /// <param name="state">An object representing data to be used by the function.</param>
  /// <param name="creationOptions">The `System.Threading.Tasks.TaskCreationOptions` used to customize the task's behavior.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskCreationOptions`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `function` argument is `null`.</exception>
  public Task(Func<object,TResult> function, object state, TaskCreationOptions creationOptions);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified function.</summary>
  /// <param name="function">The delegate that represents the code to execute in the task. When the function has completed, the task's `System.Threading.Tasks.Task.Result` property will be set to return the result value of the function.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `function` argument is `null`.</exception>
  public Task(Func<TResult> function);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified function.</summary>
  /// <param name="function">The delegate that represents the code to execute in the task. When the function has completed, the task's `System.Threading.Tasks.Task.Result` property will be set to return the result value of the function.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to be assigned to this task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `function` argument is `null`.</exception>
  public Task(Func<TResult> function, CancellationToken cancellationToken);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified function and creation options.</summary>
  /// <param name="function">The delegate that represents the code to execute in the task. When the function has completed, the task's `System.Threading.Tasks.Task.Result` property will be set to return the result value of the function.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new task.</param>
  /// <param name="creationOptions">The `System.Threading.Tasks.TaskCreationOptions` used to customize the task's behavior.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskCreationOptions`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `function` argument is `null`.</exception>
  public Task(Func<TResult> function, CancellationToken cancellationToken, TaskCreationOptions creationOptions);

  /// <summary>Initializes a new `System.Threading.Tasks.Task` with the specified function and creation options.</summary>
  /// <param name="function">The delegate that represents the code to execute in the task. When the function has completed, the task's `System.Threading.Tasks.Task.Result` property will be set to return the result value of the function.</param>
  /// <param name="creationOptions">The `System.Threading.Tasks.TaskCreationOptions` used to customize the task's behavior.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskCreationOptions`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `function` argument is `null`.</exception>
  public Task(Func<TResult> function, TaskCreationOptions creationOptions);

  /// <summary>Configures an awaiter used to await this `System.Threading.Tasks.Task`.</summary>
  /// <param name="continueOnCapturedContext">true to attempt to marshal the continuation back to the original context captured; otherwise, false.</param>
  /// <returns>An object used to await this task.</returns>
  public ConfiguredTaskAwaitable<TResult> ConfigureAwait(bool continueOnCapturedContext);

  /// <summary>Configures an awaiter used to await this `System.Threading.Tasks.Task`.</summary>
  /// <param name="options">Options used to configure how awaits on this task are performed.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `options` argument specifies an invalid value.</exception>
  /// <returns>An object used to await this task.</returns>
  public ConfiguredTaskAwaitable<TResult> ConfigureAwait(ConfigureAwaitOptions options);

  /// <summary>Creates a continuation that is passed state information and that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate is passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task<TResult>,object> continuationAction, object state);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task<TResult>,object> continuationAction, object state, CancellationToken cancellationToken);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task<TResult>,object> continuationAction, object state, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task<TResult>,object> continuationAction, object state, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation action.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task<TResult>,object> continuationAction, object state, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes asynchronously when the target task completes.</summary>
  /// <param name="continuationAction">An action to run when the antecedent `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <returns>A new continuation task.</returns>
  public Task ContinueWith(Action<Task<TResult>> continuationAction);

  /// <summary>Creates a cancelable continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate is passed the completed task as an argument.</param>
  /// <param name="cancellationToken">The cancellation token that is passed to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <returns>A new continuation task.</returns>
  public Task ContinueWith(Action<Task<TResult>> continuationAction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation that executes according the condition specified in `continuationOptions`.</summary>
  /// <param name="continuationAction">An action to run according the condition specified in `continuationOptions`. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task<TResult>> continuationAction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes according the condition specified in `continuationOptions`.</summary>
  /// <param name="continuationAction">An action to according the condition specified in `continuationOptions`. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task<TResult>> continuationAction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationAction">An action to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationAction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWith(Action<Task<TResult>> continuationAction, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,object,TNewResult> continuationFunction, object state);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,object,TNewResult> continuationFunction, object state, CancellationToken cancellationToken);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new task.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,object,TNewResult> continuationFunction, object state, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,object,TNewResult> continuationFunction, object state, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation that executes when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task and the caller-supplied state object as arguments.</param>
  /// <param name="state">An object representing data to be used by the continuation function.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ArgumentNullException">The `scheduler` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,object,TNewResult> continuationFunction, object state, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,TNewResult> continuationFunction);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,TNewResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation that executes according the condition specified in `continuationOptions`.</summary>
  /// <param name="continuationFunction">A function to run according the condition specified in `continuationOptions`. When run, the delegate will be passed as an argument this completed task.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new task.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,TNewResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation that executes according the condition specified in `continuationOptions`.</summary>
  /// <param name="continuationFunction">A function to run according the condition specified in `continuationOptions`. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="continuationOptions">Options for when the continuation is scheduled and how it behaves. This includes criteria, such as `System.Threading.Tasks.TaskContinuationOptions.OnlyOnCanceled`, as well as execution options, such as `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value for `System.Threading.Tasks.TaskContinuationOptions`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,TNewResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation that executes asynchronously when the target `System.Threading.Tasks.Task` completes.</summary>
  /// <param name="continuationFunction">A function to run when the `System.Threading.Tasks.Task` completes. When run, the delegate will be passed the completed task as an argument.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to associate with the continuation task and to use for its execution.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Threading.Tasks.Task` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `continuationFunction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <returns>A new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TNewResult> ContinueWith<TNewResult>(Func<Task<TResult>,TNewResult> continuationFunction, TaskScheduler scheduler);

  /// <summary>Gets an awaiter used to await this `System.Threading.Tasks.Task`.</summary>
  /// <returns>An awaiter instance.</returns>
  public TaskAwaiter<TResult> GetAwaiter();

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes or when the specified `System.Threading.CancellationToken` has cancellation requested.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for a cancellation request.</param>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task<TResult> WaitAsync(CancellationToken cancellationToken);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes or when the specified timeout expires.</summary>
  /// <param name="timeout">The timeout after which the `System.Threading.Tasks.Task` should be faulted with a `System.TimeoutException` if it hasn't otherwise completed.</param>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task<TResult> WaitAsync(TimeSpan timeout);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes, when the specified timeout expires, or when the specified `System.Threading.CancellationToken` has cancellation requested.</summary>
  /// <param name="timeout">The timeout after which the `System.Threading.Tasks.Task` should be faulted with a `System.TimeoutException` if it hasn't otherwise completed.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for a cancellation request.</param>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task<TResult> WaitAsync(TimeSpan timeout, CancellationToken cancellationToken);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes or when the specified timeout expires.</summary>
  /// <param name="timeout">The timeout after which the `System.Threading.Tasks.Task` should be faulted with a `System.TimeoutException` if it hasn't otherwise completed.</param>
  /// <param name="timeProvider">The `System.TimeProvider` with which to interpret `timeout`.</param>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task<TResult> WaitAsync(TimeSpan timeout, TimeProvider timeProvider);

  /// <summary>Gets a `System.Threading.Tasks.Task` that will complete when this `System.Threading.Tasks.Task` completes, when the specified timeout expires, or when the specified `System.Threading.CancellationToken` has cancellation requested.</summary>
  /// <param name="timeout">The timeout after which the `System.Threading.Tasks.Task` should be faulted with a `System.TimeoutException` if it hasn't otherwise completed.</param>
  /// <param name="timeProvider">The `System.TimeProvider` with which to interpret `timeout`.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to monitor for a cancellation request.</param>
  /// <returns>The `System.Threading.Tasks.Task` representing the asynchronous wait. It may or may not be the same instance as the current instance.</returns>
  public Task<TResult> WaitAsync(TimeSpan timeout, TimeProvider timeProvider, CancellationToken cancellationToken);
}

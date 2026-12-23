using System.Threading.Tasks;

/// <summary>Provides support for creating and scheduling `System.Threading.Tasks.Task` objects.</summary>
public class TaskFactory {

  /// <summary>Gets the default cancellation token for this task factory.</summary>
  /// <returns>The default task cancellation token for this task factory.</returns>
  public CancellationToken CancellationToken { get; }

  /// <summary>Gets the default task continuation options for this task factory.</summary>
  /// <returns>The default task continuation options for this task factory.</returns>
  public TaskContinuationOptions ContinuationOptions { get; }

  /// <summary>Gets the default task creation options for this task factory.</summary>
  /// <returns>The default task creation options for this task factory.</returns>
  public TaskCreationOptions CreationOptions { get; }

  /// <summary>Gets the default task scheduler for this task factory.</summary>
  /// <returns>The default task scheduler for this task factory.</returns>
  public TaskScheduler Scheduler { get; }

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the default configuration.</summary>
  public TaskFactory();

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the specified configuration.</summary>
  /// <param name="cancellationToken">The `System.Threading.Tasks.TaskFactory.CancellationToken` that will be assigned to tasks created by this `System.Threading.Tasks.TaskFactory` unless another CancellationToken is explicitly specified while calling the factory methods.</param>
  public TaskFactory(CancellationToken cancellationToken);

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the specified configuration.</summary>
  /// <param name="cancellationToken">The default `System.Threading.Tasks.TaskFactory.CancellationToken` that will be assigned to tasks created by this `System.Threading.Tasks.TaskFactory` unless another CancellationToken is explicitly specified while calling the factory methods.</param>
  /// <param name="creationOptions">The default `System.Threading.Tasks.TaskCreationOptions` to use when creating tasks with this TaskFactory.</param>
  /// <param name="continuationOptions">The default `System.Threading.Tasks.TaskContinuationOptions` to use when creating continuation tasks with this TaskFactory.</param>
  /// <param name="scheduler">The default `System.Threading.Tasks.TaskScheduler` to use to schedule any Tasks created with this TaskFactory. A null value indicates that TaskScheduler.Current should be used.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`. -or- The `continuationOptions` argument specifies an invalid value.</exception>
  public TaskFactory(CancellationToken cancellationToken, TaskCreationOptions creationOptions, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the specified configuration.</summary>
  /// <param name="creationOptions">The default `System.Threading.Tasks.TaskCreationOptions` to use when creating tasks with this TaskFactory.</param>
  /// <param name="continuationOptions">The default `System.Threading.Tasks.TaskContinuationOptions` to use when creating continuation tasks with this TaskFactory.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`. -or- The `continuationOptions` argument specifies an invalid value.</exception>
  public TaskFactory(TaskCreationOptions creationOptions, TaskContinuationOptions continuationOptions);

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the specified configuration.</summary>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` to use to schedule any tasks created with this TaskFactory. A null value indicates that the current TaskScheduler should be used.</param>
  public TaskFactory(TaskScheduler scheduler);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationAction">The action delegate to execute when all tasks in the `tasks` array have completed.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task ContinueWhenAll(Task[] tasks, Action<Task[]> continuationAction);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationAction">The action delegate to execute when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token to assign to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task ContinueWhenAll(Task[] tasks, Action<Task[]> continuationAction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationAction">The action delegate to execute when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token to assign to the new continuation task.</param>
  /// <param name="continuationOptions">A bitwise combination of the enumeration values that control the behavior of the new continuation task.</param>
  /// <param name="scheduler">The object that is used to schedule the new continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid `System.Threading.Tasks.TaskContinuationOptions` value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation task.</returns>
  public Task ContinueWhenAll(Task[] tasks, Action<Task[]> continuationAction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationAction">The action delegate to execute when all tasks in the `tasks` array have completed.</param>
  /// <param name="continuationOptions">A bitwise combination of the enumeration values that control the behavior of the new continuation task. The NotOn and OnlyOn members are not supported.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task ContinueWhenAll(Task[] tasks, Action<Task[]> continuationAction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TResult>(Task[] tasks, Func<Task[],TResult> continuationFunction);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token to assign to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TResult>(Task[] tasks, Func<Task[],TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token to assign to the new continuation task.</param>
  /// <param name="continuationOptions">A bitwise combination of the enumeration values that control the behavior of the new continuation task. The NotOn and OnlyOn members are not supported.</param>
  /// <param name="scheduler">The object that is used to schedule the new continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid `System.Threading.Tasks.TaskContinuationOptions` value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TResult>(Task[] tasks, Func<Task[],TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="continuationOptions">A bitwise combination of the enumeration values that control the behavior of the new continuation task. The NotOn and OnlyOn members are not supported.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TResult>(Task[] tasks, Func<Task[],TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationAction">The action delegate to execute when all tasks in the `tasks` array have completed.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task ContinueWhenAll<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Action<Task<TAntecedentResult>[]> continuationAction);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationAction">The action delegate to execute when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token to assign to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task ContinueWhenAll<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Action<Task<TAntecedentResult>[]> continuationAction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationAction">The action delegate to execute when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token to assign to the new continuation task.</param>
  /// <param name="continuationOptions">A bitwise combination of the enumeration values that control the behavior of the new continuation task. The NotOn and OnlyOn members are not supported.</param>
  /// <param name="scheduler">The object that is used to schedule the new continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid `System.Threading.Tasks.TaskContinuationOptions` value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation task.</returns>
  public Task ContinueWhenAll<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Action<Task<TAntecedentResult>[]> continuationAction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationAction">The action delegate to execute when all tasks in the `tasks` array have completed.</param>
  /// <param name="continuationOptions">A bitwise combination of the enumeration values that control the behavior of the new continuation task. The NotOn and OnlyOn members are not supported.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task ContinueWhenAll<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Action<Task<TAntecedentResult>[]> continuationAction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TAntecedentResult,TResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>[],TResult> continuationFunction);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token to assign to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TAntecedentResult,TResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>[],TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token to assign to the new continuation task.</param>
  /// <param name="continuationOptions">A bitwise combination of the enumeration values that control the behavior of the new continuation task. The NotOn and OnlyOn members are not supported.</param>
  /// <param name="scheduler">The object that is used to schedule the new continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TAntecedentResult,TResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>[],TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation task that starts when a set of specified tasks has completed.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="continuationOptions">A bitwise combination of the enumeration values that control the behavior of the new continuation task. The NotOn and OnlyOn members are not supported.</param>
  /// <exception cref="T:System.ObjectDisposedException">An element in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array is empty or contains a null value.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TAntecedentResult,TResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>[],TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationAction">The action delegate to execute when one task in the `tasks` array completes.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWhenAny(Task[] tasks, Action<Task> continuationAction);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationAction">The action delegate to execute when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationAction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty .</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWhenAny(Task[] tasks, Action<Task> continuationAction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationAction">The action delegate to execute when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">The `System.Threading.Tasks.TaskContinuationOptions` value that controls the behavior of the created continuation `System.Threading.Tasks.Task`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` that is used to schedule the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationAction` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid TaskContinuationOptions value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWhenAny(Task[] tasks, Action<Task> continuationAction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationAction">The action delegate to execute when one task in the `tasks` array completes.</param>
  /// <param name="continuationOptions">The `System.Threading.Tasks.TaskContinuationOptions` value that controls the behavior of the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationAction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid TaskContinuationOptions value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWhenAny(Task[] tasks, Action<Task> continuationAction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TResult>(Task[] tasks, Func<Task,TResult> continuationFunction);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TResult>(Task[] tasks, Func<Task,TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">The `System.Threading.Tasks.TaskContinuationOptions` value that controls the behavior of the created continuation `System.Threading.Tasks.Task`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` that is used to schedule the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid TaskContinuationOptions value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TResult>(Task[] tasks, Func<Task,TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="continuationOptions">The `System.Threading.Tasks.TaskContinuationOptions` value that controls the behavior of the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid TaskContinuationOptions value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TResult>(Task[] tasks, Func<Task,TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationAction">The action delegate to execute when one task in the `tasks` array completes.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationAction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWhenAny<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Action<Task<TAntecedentResult>> continuationAction);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationAction">The action delegate to execute when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationAction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWhenAny<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Action<Task<TAntecedentResult>> continuationAction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationAction">The action delegate to execute when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">The `System.Threading.Tasks.TaskContinuationOptions` value that controls the behavior of the created continuation `System.Threading.Tasks.Task`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` that is used to schedule the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationAction` is `null`. -or- paramref name="scheduler" /&gt; is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid `System.Threading.Tasks.TaskContinuationOptions` value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWhenAny<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Action<Task<TAntecedentResult>> continuationAction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationAction">The action delegate to execute when one task in the `tasks` array completes.</param>
  /// <param name="continuationOptions">The `System.Threading.Tasks.TaskContinuationOptions` value that controls the behavior of the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationAction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid TaskContinuationOptions value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task ContinueWhenAny<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Action<Task<TAntecedentResult>> continuationAction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TAntecedentResult,TResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>,TResult> continuationFunction);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a `null` value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TAntecedentResult,TResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>,TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">The `System.Threading.Tasks.TaskContinuationOptions` value that controls the behavior of the created continuation `System.Threading.Tasks.Task`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` that is used to schedule the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid TaskContinuationOptions value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TAntecedentResult,TResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>,TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation `System.Threading.Tasks.Task` that will be started upon the completion of any Task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="continuationOptions">The `System.Threading.Tasks.TaskContinuationOptions` value that controls the behavior of the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid TaskContinuationOptions value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TAntecedentResult,TResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>,TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync(Func<AsyncCallback,object,IAsyncResult> beginMethod, Action<IAsyncResult> endMethod, object state);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid TaskCreationOptions value.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync(Func<AsyncCallback,object,IAsyncResult> beginMethod, Action<IAsyncResult> endMethod, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that executes an end method action when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The IAsyncResult whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The action delegate that processes the completed `asyncResult`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync(IAsyncResult asyncResult, Action<IAsyncResult> endMethod);

  /// <summary>Creates a `System.Threading.Tasks.Task` that executes an end method action when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The IAsyncResult whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The action delegate that processes the completed `asyncResult`.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">paramref name="creationOptions" /&gt; specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync(IAsyncResult asyncResult, Action<IAsyncResult> endMethod, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that executes an end method action when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The IAsyncResult whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The action delegate that processes the completed `asyncResult`.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` that is used to schedule the task that executes the end method.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`. -or- `endMethod` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync(IAsyncResult asyncResult, Action<IAsyncResult> endMethod, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TResult>(Func<AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, object state);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TResult>(Func<AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync<TArg1>(Func<TArg1,AsyncCallback,object,IAsyncResult> beginMethod, Action<IAsyncResult> endMethod, TArg1 arg1, object state);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync<TArg1>(Func<TArg1,AsyncCallback,object,IAsyncResult> beginMethod, Action<IAsyncResult> endMethod, TArg1 arg1, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that executes an end method function when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The IAsyncResult whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The function delegate that processes the completed `asyncResult`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TResult>(IAsyncResult asyncResult, Func<IAsyncResult,TResult> endMethod);

  /// <summary>Creates a `System.Threading.Tasks.Task` that executes an end method function when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The IAsyncResult whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The function delegate that processes the completed `asyncResult`.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TResult>(IAsyncResult asyncResult, Func<IAsyncResult,TResult> endMethod, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that executes an end method function when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The IAsyncResult whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The function delegate that processes the completed `asyncResult`.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` that is used to schedule the task that executes the end method.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`. -or- `endMethod` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid TaskCreationOptions value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TResult>(IAsyncResult asyncResult, Func<IAsyncResult,TResult> endMethod, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TResult>(Func<TArg1,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, object state);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TResult>(Func<TArg1,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync<TArg1,TArg2>(Func<TArg1,TArg2,AsyncCallback,object,IAsyncResult> beginMethod, Action<IAsyncResult> endMethod, TArg1 arg1, TArg2 arg2, object state);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync<TArg1,TArg2>(Func<TArg1,TArg2,AsyncCallback,object,IAsyncResult> beginMethod, Action<IAsyncResult> endMethod, TArg1 arg1, TArg2 arg2, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TArg2,TResult>(Func<TArg1,TArg2,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, TArg2 arg2, object state);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TArg2,TResult>(Func<TArg1,TArg2,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, TArg2 arg2, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg3">The third argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync<TArg1,TArg2,TArg3>(Func<TArg1,TArg2,TArg3,AsyncCallback,object,IAsyncResult> beginMethod, Action<IAsyncResult> endMethod, TArg1 arg1, TArg2 arg2, TArg3 arg3, object state);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg3">The third argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task FromAsync<TArg1,TArg2,TArg3>(Func<TArg1,TArg2,TArg3,AsyncCallback,object,IAsyncResult> beginMethod, Action<IAsyncResult> endMethod, TArg1 arg1, TArg2 arg2, TArg3 arg3, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg3">The third argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TArg2,TArg3,TResult>(Func<TArg1,TArg2,TArg3,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, TArg2 arg2, TArg3 arg3, object state);

  /// <summary>Creates a `System.Threading.Tasks.Task` that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg3">The third argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">The TaskCreationOptions value that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">`beginMethod` is `null`. -or- `endMethod` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TArg2,TArg3,TResult>(Func<TArg1,TArg2,TArg3,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, TArg2 arg2, TArg3 arg3, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates and starts a task for the specified action delegate.</summary>
  /// <param name="action">The action delegate to execute asynchronously.</param>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task StartNew(Action action);

  /// <summary>Creates and starts a task for the specified action delegate and cancellation token.</summary>
  /// <param name="action">The action delegate to execute asynchronously.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task StartNew(Action action, CancellationToken cancellationToken);

  /// <summary>Creates and starts a task for the specified action delegate, cancellation token, creation options and state.</summary>
  /// <param name="action">The action delegate to execute asynchronously.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <param name="scheduler">The task scheduler that is used to schedule the created task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid TaskCreationOptions value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The started task.</returns>
  public Task StartNew(Action action, CancellationToken cancellationToken, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates and starts a task for the specified action delegate and creation options.</summary>
  /// <param name="action">The action delegate to execute asynchronously.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value.</exception>
  /// <returns>The started task.</returns>
  public Task StartNew(Action action, TaskCreationOptions creationOptions);

  /// <summary>Creates and starts a task for the specified action delegate and state.</summary>
  /// <param name="action">The action delegate to execute asynchronously.</param>
  /// <param name="state">An object containing data to be used by the `action` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `action` argument is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task StartNew(Action<object> action, object state);

  /// <summary>Creates and starts a task for the specified action delegate, state and cancellation token.</summary>
  /// <param name="action">The action delegate to execute asynchronously.</param>
  /// <param name="state">An object containing data to be used by the `action` delegate.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task StartNew(Action<object> action, object state, CancellationToken cancellationToken);

  /// <summary>Creates and starts a task for the specified action delegate, state, cancellation token, creation options and task scheduler.</summary>
  /// <param name="action">The action delegate to execute asynchronously.</param>
  /// <param name="state">An object containing data to be used by the `action` delegate.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <param name="scheduler">The task scheduler that is used to schedule the created task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` argument specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The started task.</returns>
  public Task StartNew(Action<object> action, object state, CancellationToken cancellationToken, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates and starts a task for the specified action delegate, state and creation options.</summary>
  /// <param name="action">The action delegate to execute asynchronously.</param>
  /// <param name="state">An object containing data to be used by the `action` delegate.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">`action` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value.</exception>
  /// <returns>The started task.</returns>
  public Task StartNew(Action<object> action, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates and starts a task of type `TResult` for the specified function delegate and state.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="state">An object containing data to be used by the `function` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">`function` is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew<TResult>(Func<object,TResult> function, object state);

  /// <summary>Creates and starts a task of type `TResult` for the specified function delegate, state and cancellation token.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="state">An object containing data to be used by the `function` delegate.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`function` is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew<TResult>(Func<object,TResult> function, object state, CancellationToken cancellationToken);

  /// <summary>Creates and starts a task of type `TResult` for the specified function delegate, state, cancellation token, creation options and task scheduler.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="state">An object containing data to be used by the `function` delegate.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <param name="scheduler">The task scheduler that is used to schedule the created task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`function` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew<TResult>(Func<object,TResult> function, object state, CancellationToken cancellationToken, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates and starts a task of type `TResult` for the specified function delegate, state and creation options.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="state">An object containing data to be used by the `function` delegate.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">`function` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew<TResult>(Func<object,TResult> function, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates and starts a task of type `TResult` for the specified function delegate.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew<TResult>(Func<TResult> function);

  /// <summary>Creates and starts a task of type `TResult` for the specified function delegate and cancellation token.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`function` is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew<TResult>(Func<TResult> function, CancellationToken cancellationToken);

  /// <summary>Creates and starts a task of type `TResult` for the specified function delegate, cancellation token, creation options and task scheduler.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <param name="scheduler">The task scheduler that is used to schedule the created task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The provided `System.Threading.CancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`function` is `null`. -or- `scheduler` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew<TResult>(Func<TResult> function, CancellationToken cancellationToken, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates and starts a task of type `TResult` for the specified function delegate and creation options.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">`function` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` specifies an invalid `System.Threading.Tasks.TaskCreationOptions` value. For more information, see the Remarks for `System.Threading.Tasks.TaskFactory.FromAsync(System.Func{System.AsyncCallback,System.Object,System.IAsyncResult},System.Action{System.IAsyncResult},System.Object,System.Threading.Tasks.TaskCreationOptions)`</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew<TResult>(Func<TResult> function, TaskCreationOptions creationOptions);
}

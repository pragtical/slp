using System.Threading.Tasks;

/// <summary>Provides support for creating and scheduling `System.Threading.Tasks.Task` objects.</summary>
public class TaskFactory<TResult> {

  /// <summary>Gets the default cancellation token for this task factory.</summary>
  /// <returns>The default cancellation token for this task factory.</returns>
  public CancellationToken CancellationToken { get; }

  /// <summary>Gets the `System.Threading.Tasks.TaskContinuationOptions` enumeration value for this task factory.</summary>
  /// <returns>One of the enumeration values that specifies the default continuation options for this task factory.</returns>
  public TaskContinuationOptions ContinuationOptions { get; }

  /// <summary>Gets the `System.Threading.Tasks.TaskCreationOptions` enumeration value for this task factory.</summary>
  /// <returns>One of the enumeration values that specifies the default creation options for this task factory.</returns>
  public TaskCreationOptions CreationOptions { get; }

  /// <summary>Gets the task scheduler for this task factory.</summary>
  /// <returns>The task scheduler for this task factory.</returns>
  public TaskScheduler Scheduler { get; }

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the default configuration.</summary>
  public TaskFactory();

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the default configuration.</summary>
  /// <param name="cancellationToken">The default cancellation token that will be assigned to tasks created by this `System.Threading.Tasks.TaskFactory` unless another cancellation token is explicitly specified when calling the factory methods.</param>
  public TaskFactory(CancellationToken cancellationToken);

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the specified configuration.</summary>
  /// <param name="cancellationToken">The default cancellation token that will be assigned to tasks created by this `System.Threading.Tasks.TaskFactory` unless another cancellation token is explicitly specified when calling the factory methods.</param>
  /// <param name="creationOptions">The default options to use when creating tasks with this `System.Threading.Tasks.TaskFactory`.</param>
  /// <param name="continuationOptions">The default options to use when creating continuation tasks with this `System.Threading.Tasks.TaskFactory`.</param>
  /// <param name="scheduler">The default scheduler to use to schedule any tasks created with this `System.Threading.Tasks.TaskFactory`. A null value indicates that `System.Threading.Tasks.TaskScheduler.Current` should be used.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` or `continuationOptions` specifies an invalid value.</exception>
  public TaskFactory(CancellationToken cancellationToken, TaskCreationOptions creationOptions, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the specified configuration.</summary>
  /// <param name="creationOptions">The default options to use when creating tasks with this `System.Threading.Tasks.TaskFactory`.</param>
  /// <param name="continuationOptions">The default options to use when creating continuation tasks with this `System.Threading.Tasks.TaskFactory`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`creationOptions` or `continuationOptions` specifies an invalid value.</exception>
  public TaskFactory(TaskCreationOptions creationOptions, TaskContinuationOptions continuationOptions);

  /// <summary>Initializes a `System.Threading.Tasks.TaskFactory` instance with the specified configuration.</summary>
  /// <param name="scheduler">The scheduler to use to schedule any tasks created with this `System.Threading.Tasks.TaskFactory`. A null value indicates that the current `System.Threading.Tasks.TaskScheduler` should be used.</param>
  public TaskFactory(TaskScheduler scheduler);

  /// <summary>Creates a continuation task that will be started upon the completion of a set of provided tasks.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`tasks` array is `null`. -or- The `continuationFunction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll(Task[] tasks, Func<Task[],TResult> continuationFunction);

  /// <summary>Creates a continuation task that will be started upon the completion of a set of provided tasks.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- `continuationFunction` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll(Task[] tasks, Func<Task[],TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation task that will be started upon the completion of a set of provided Tasks.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">One of the enumeration values that controls the behavior of the created continuation task. The `NotOn*` and `OnlyOn*` values are not valid.</param>
  /// <param name="scheduler">The scheduler that is used to schedule the created continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`continuationOptions` specifies an invalid value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll(Task[] tasks, Func<Task[],TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation task that will be started upon the completion of a set of provided Tasks.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="continuationOptions">One of the enumeration values that controls the behavior of the created continuation task. The `NotOn*` and `OnlyOn*` values are not valid.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll(Task[] tasks, Func<Task[],TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation task that will be started upon the completion of a set of provided tasks.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>[],TResult> continuationFunction);

  /// <summary>Creates a continuation task that will be started upon the completion of a set of provided tasks.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>[],TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation task that will be started upon the completion of a set of provided tasks.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">One of the enumeration values that controls the behavior of the created continuation task. The `NotOn*` and `OnlyOn*` values are not valid.</param>
  /// <param name="scheduler">The scheduler that is used to schedule the created continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>[],TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation task that will be started upon the completion of a set of provided tasks.</summary>
  /// <param name="tasks">The array of tasks from which to continue.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when all tasks in the `tasks` array have completed.</param>
  /// <param name="continuationOptions">One of the enumeration values that controls the behavior of the created continuation task. The `NotOn*` and `OnlyOn*` values are not valid.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAll<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>[],TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation task that will be started upon the completion of any task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value or is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAny(Task[] tasks, Func<Task,TResult> continuationFunction);

  /// <summary>Creates a continuation task that will be started upon the completion of any task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is null. -or- The `continuationFunction` argument is null.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAny(Task[] tasks, Func<Task,TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation task that will be started upon the completion of any task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">One of the enumeration values that controls the behavior of the created continuation task. The `NotOn*` and `OnlyOn*` values are not valid.</param>
  /// <param name="scheduler">The task scheduler that is used to schedule the created continuation task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid `System.Threading.Tasks.TaskContinuationOptions` value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAny(Task[] tasks, Func<Task,TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation task that will be started upon the completion of any task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="continuationOptions">One of the enumeration values that controls the behavior of the created continuation task. The `NotOn*` and `OnlyOn*` values are not valid.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid enumeration value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAny(Task[] tasks, Func<Task,TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a continuation task that will be started upon the completion of any task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>,TResult> continuationFunction);

  /// <summary>Creates a continuation task that will be started upon the completion of any task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new continuation task.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation task.</returns>
  public Task<TResult> ContinueWhenAny<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>,TResult> continuationFunction, CancellationToken cancellationToken);

  /// <summary>Creates a continuation task that will be started upon the completion of any task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new continuation task.</param>
  /// <param name="continuationOptions">One of the enumeration values that controls the behavior of the created continuation task. The `NotOn*` and `OnlyOn*` values are not valid.</param>
  /// <param name="scheduler">The `System.Threading.Tasks.TaskScheduler` that is used to schedule the created continuation `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`. -or- The `scheduler` argument is null.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid TaskContinuationOptions value.</exception>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed. -or- The `System.Threading.CancellationTokenSource` that created `cancellationToken` has already been disposed.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>,TResult> continuationFunction, CancellationToken cancellationToken, TaskContinuationOptions continuationOptions, TaskScheduler scheduler);

  /// <summary>Creates a continuation task that will be started upon the completion of any task in the provided set.</summary>
  /// <param name="tasks">The array of tasks from which to continue when one task completes.</param>
  /// <param name="continuationFunction">The function delegate to execute asynchronously when one task in the `tasks` array completes.</param>
  /// <param name="continuationOptions">One of the enumeration values that controls the behavior of the created continuation task. The `NotOn*` and `OnlyOn*` values are not valid.</param>
  /// <exception cref="T:System.ObjectDisposedException">One of the elements in the `tasks` array has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `tasks` array is `null`. -or- The `continuationFunction` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `continuationOptions` argument specifies an invalid enumeration value.</exception>
  /// <exception cref="T:System.ArgumentException">The `tasks` array contains a null value. -or- The `tasks` array is empty.</exception>
  /// <returns>The new continuation `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> ContinueWhenAny<TAntecedentResult>(Task<TAntecedentResult>[] tasks, Func<Task<TAntecedentResult>,TResult> continuationFunction, TaskContinuationOptions continuationOptions);

  /// <summary>Creates a task that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `beginMethod` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <returns>The created task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync(Func<AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, object state);

  /// <summary>Creates a task that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `beginMethod` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value.</exception>
  /// <returns>The created `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync(Func<AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a task that executes an end method function when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The function delegate that processes the completed `asyncResult`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `asyncResult` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <returns>A `System.Threading.Tasks.Task` that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync(IAsyncResult asyncResult, Func<IAsyncResult,TResult> endMethod);

  /// <summary>Creates a task that executes an end method function when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The function delegate that processes the completed `asyncResult`.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `asyncResult` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` argument specifies an invalid value.</exception>
  /// <returns>A task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync(IAsyncResult asyncResult, Func<IAsyncResult,TResult> endMethod, TaskCreationOptions creationOptions);

  /// <summary>Creates a task that executes an end method function when a specified `System.IAsyncResult` completes.</summary>
  /// <param name="asyncResult">The `System.IAsyncResult` whose completion should trigger the processing of the `endMethod`.</param>
  /// <param name="endMethod">The function delegate that processes the completed `asyncResult`.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <param name="scheduler">The task scheduler that is used to schedule the task that executes the end method.</param>
  /// <exception cref="T:System.ArgumentNullException">The `asyncResult` argument is `null`. -or- The `endMethod` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` parameter specifies an invalid value.</exception>
  /// <returns>The created task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync(IAsyncResult asyncResult, Func<IAsyncResult,TResult> endMethod, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates a task that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `beginMethod` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <returns>The created task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1>(Func<TArg1,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, object state);

  /// <summary>Creates a task that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `beginMethod` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` parameter specifies an invalid value.</exception>
  /// <returns>The created task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1>(Func<TArg1,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a task that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `beginMethod` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <returns>The created task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TArg2>(Func<TArg1,TArg2,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, TArg2 arg2, object state);

  /// <summary>Creates a task that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">An object that controls the behavior of the created `System.Threading.Tasks.Task`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `beginMethod` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` parameter specifies an invalid value.</exception>
  /// <returns>The created task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TArg2>(Func<TArg1,TArg2,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, TArg2 arg2, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates a task that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg3">The third argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `beginMethod` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <returns>The created task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TArg2,TArg3>(Func<TArg1,TArg2,TArg3,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, TArg2 arg2, TArg3 arg3, object state);

  /// <summary>Creates a task that represents a pair of begin and end methods that conform to the Asynchronous Programming Model pattern.</summary>
  /// <param name="beginMethod">The delegate that begins the asynchronous operation.</param>
  /// <param name="endMethod">The delegate that ends the asynchronous operation.</param>
  /// <param name="arg1">The first argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg2">The second argument passed to the `beginMethod` delegate.</param>
  /// <param name="arg3">The third argument passed to the `beginMethod` delegate.</param>
  /// <param name="state">An object containing data to be used by the `beginMethod` delegate.</param>
  /// <param name="creationOptions">An object that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `beginMethod` argument is `null`. -or- The `endMethod` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` parameter specifies an invalid value.</exception>
  /// <returns>The created task that represents the asynchronous operation.</returns>
  public Task<TResult> FromAsync<TArg1,TArg2,TArg3>(Func<TArg1,TArg2,TArg3,AsyncCallback,object,IAsyncResult> beginMethod, Func<IAsyncResult,TResult> endMethod, TArg1 arg1, TArg2 arg2, TArg3 arg3, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates and starts a task.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="state">An object that contains data to be used by the `function` delegate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew(Func<object,TResult> function, object state);

  /// <summary>Creates and starts a task.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="state">An object that contains data to be used by the `function` delegate.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The cancellation token source that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew(Func<object,TResult> function, object state, CancellationToken cancellationToken);

  /// <summary>Creates and starts a task.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="state">An object that contains data to be used by the `function` delegate.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <param name="scheduler">The task scheduler that is used to schedule the created task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The cancellation token source that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` parameter specifies an invalid value.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew(Func<object,TResult> function, object state, CancellationToken cancellationToken, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates and starts a task.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="state">An object that contains data to be used by the `function` delegate.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` parameter specifies an invalid value.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew(Func<object,TResult> function, object state, TaskCreationOptions creationOptions);

  /// <summary>Creates and starts a task.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew(Func<TResult> function);

  /// <summary>Creates and starts a task.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The cancellation token source that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew(Func<TResult> function, CancellationToken cancellationToken);

  /// <summary>Creates and starts a task.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="cancellationToken">The cancellation token that will be assigned to the new task.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <param name="scheduler">The task scheduler that is used to schedule the created task.</param>
  /// <exception cref="T:System.ObjectDisposedException">The cancellation token source that created `cancellationToken` has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`. -or- The `scheduler` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` parameter specifies an invalid value.</exception>
  /// <returns>The started task.</returns>
  public Task<TResult> StartNew(Func<TResult> function, CancellationToken cancellationToken, TaskCreationOptions creationOptions, TaskScheduler scheduler);

  /// <summary>Creates and starts a task.</summary>
  /// <param name="function">A function delegate that returns the future result to be available through the task.</param>
  /// <param name="creationOptions">One of the enumeration values that controls the behavior of the created task.</param>
  /// <exception cref="T:System.ArgumentNullException">The `function` argument is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `creationOptions` parameter specifies an invalid value.</exception>
  /// <returns>The started `System.Threading.Tasks.Task`.</returns>
  public Task<TResult> StartNew(Func<TResult> function, TaskCreationOptions creationOptions);
}

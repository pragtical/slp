using System.ComponentModel;

/// <summary>Executes an operation on a separate thread.</summary>
public class BackgroundWorker : Component {

  /// <summary>Gets a value indicating whether the application has requested cancellation of a background operation.</summary>
  /// <returns>`true` if the application has requested cancellation of a background operation; otherwise, `false`. The default is `false`.</returns>
  public bool CancellationPending { get; }

  /// <summary>Gets a value indicating whether the `System.ComponentModel.BackgroundWorker` is running an asynchronous operation.</summary>
  /// <returns>`true`, if the `System.ComponentModel.BackgroundWorker` is running an asynchronous operation; otherwise, `false`.</returns>
  public bool IsBusy { get; }

  /// <summary>Gets or sets a value indicating whether the `System.ComponentModel.BackgroundWorker` can report progress updates.</summary>
  /// <returns>`true` if the `System.ComponentModel.BackgroundWorker` supports progress updates; otherwise `false`. The default is `false`.</returns>
  public bool WorkerReportsProgress { get; set; }

  /// <summary>Gets or sets a value indicating whether the `System.ComponentModel.BackgroundWorker` supports asynchronous cancellation.</summary>
  /// <returns>`true` if the `System.ComponentModel.BackgroundWorker` supports cancellation; otherwise `false`. The default is `false`.</returns>
  public bool WorkerSupportsCancellation { get; set; }

  /// <summary>Occurs when `System.ComponentModel.BackgroundWorker.RunWorkerAsync` is called.</summary>
  public event DoWorkEventHandler DoWork;

  /// <summary>Occurs when `System.ComponentModel.BackgroundWorker.ReportProgress(System.Int32)` is called.</summary>
  public event ProgressChangedEventHandler ProgressChanged;

  /// <summary>Occurs when the background operation has completed, has been canceled, or has raised an exception.</summary>
  public event RunWorkerCompletedEventHandler RunWorkerCompleted;

  /// <summary>Initializes a new instance of the `System.ComponentModel.BackgroundWorker` class.</summary>
  public BackgroundWorker();

  /// <summary>Requests cancellation of a pending background operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.ComponentModel.BackgroundWorker.WorkerSupportsCancellation` is `false`.</exception>
  public void CancelAsync();

  /// <summary>Raises the `System.ComponentModel.BackgroundWorker.ProgressChanged` event.</summary>
  /// <param name="percentProgress">The percentage, from 0 to 100, of the background operation that is complete.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.ComponentModel.BackgroundWorker.WorkerReportsProgress` property is set to `false`.</exception>
  public void ReportProgress(int percentProgress);

  /// <summary>Raises the `System.ComponentModel.BackgroundWorker.ProgressChanged` event.</summary>
  /// <param name="percentProgress">The percentage, from 0 to 100, of the background operation that is complete.</param>
  /// <param name="userState">A unique `System.Object` indicating the user state. Returned as the `System.ComponentModel.ProgressChangedEventArgs.UserState` property of the `System.ComponentModel.ProgressChangedEventArgs`.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.ComponentModel.BackgroundWorker.WorkerReportsProgress` property is set to `false`.</exception>
  public void ReportProgress(int percentProgress, object userState);

  /// <summary>Starts execution of a background operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.ComponentModel.BackgroundWorker.IsBusy` is `true`.</exception>
  public void RunWorkerAsync();

  /// <summary>Starts execution of a background operation.</summary>
  /// <param name="argument">A parameter for use by the background operation to be executed in the `System.ComponentModel.BackgroundWorker.DoWork` event handler.</param>
  /// <exception cref="T:System.InvalidOperationException">`System.ComponentModel.BackgroundWorker.IsBusy` is `true`.</exception>
  public void RunWorkerAsync(object argument);
}

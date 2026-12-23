using System.ComponentModel;

/// <summary>Provides data for the `System.ComponentModel.BackgroundWorker.ProgressChanged` event.</summary>
public class ProgressChangedEventArgs : EventArgs {

  /// <summary>Gets the asynchronous task progress percentage.</summary>
  /// <returns>A percentage value indicating the asynchronous task progress.</returns>
  public int ProgressPercentage { get; }

  /// <summary>Gets a unique user state.</summary>
  /// <returns>A unique `System.Object` indicating the user state.</returns>
  public object UserState { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ProgressChangedEventArgs` class.</summary>
  /// <param name="progressPercentage">The percentage of an asynchronous task that has been completed.</param>
  /// <param name="userState">A unique user state.</param>
  public ProgressChangedEventArgs(int progressPercentage, object userState);
}

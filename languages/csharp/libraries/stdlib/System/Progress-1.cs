using System;

/// <summary>Provides an `System.IProgress` that invokes callbacks for each reported progress value.</summary>
public class Progress<T> {

  /// <summary>Raised for each reported progress value.</summary>
  public event EventHandler<T> ProgressChanged;

  /// <summary>Initializes the `System.Progress` object.</summary>
  public Progress();

  /// <summary>Initializes the `System.Progress` object with the specified callback.</summary>
  /// <param name="handler">A handler to invoke for each reported progress value. This handler will be invoked in addition to any delegates registered with the `System.Progress.ProgressChanged` event. Depending on the `System.Threading.SynchronizationContext` instance captured by the `System.Progress` at construction, it is possible that this handler instance could be invoked concurrently with itself.</param>
  /// <exception cref="T:System.ArgumentNullException">`handler` is `null` (`Nothing` in Visual Basic).</exception>
  public Progress(Action<T> handler);
}

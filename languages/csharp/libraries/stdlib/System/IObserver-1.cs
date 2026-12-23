using System;

/// <summary>Provides a mechanism for receiving push-based notifications.</summary>
public interface IObserver<T> {

  /// <summary>Notifies the observer that the provider has finished sending push-based notifications.</summary>
  public void OnCompleted();

  /// <summary>Notifies the observer that the provider has experienced an error condition.</summary>
  /// <param name="error">An object that provides additional information about the error.</param>
  public void OnError(Exception error);

  /// <summary>Provides the observer with new data.</summary>
  /// <param name="value">The current notification information.</param>
  public void OnNext(T value);
}

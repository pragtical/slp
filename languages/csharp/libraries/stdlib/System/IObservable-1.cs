using System;

/// <summary>Defines a provider for push-based notification.</summary>
public interface IObservable<T> {

  /// <summary>Notifies the provider that an observer is to receive notifications.</summary>
  /// <param name="observer">The object that is to receive notifications.</param>
  /// <returns>A reference to an interface that allows observers to stop receiving notifications before the provider has finished sending them.</returns>
  public IDisposable Subscribe(IObserver<T> observer);
}

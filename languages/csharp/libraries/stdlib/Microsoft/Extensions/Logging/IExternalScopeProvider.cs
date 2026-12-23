using Microsoft.Extensions.Logging;

/// <summary>Represents a storage of common scope data.</summary>
public interface IExternalScopeProvider {

  /// <summary>Executes callback for each currently active scope objects in order of creation. All callbacks are guaranteed to be called inline from this method.</summary>
  /// <param name="callback">The callback to be executed for every scope object.</param>
  /// <param name="state">The state object to be passed into the callback.</param>
  public void ForEachScope<TState>(Action<object,TState> callback, TState state);

  /// <summary>Adds scope object to the list.</summary>
  /// <param name="state">The scope object.</param>
  /// <returns>The `System.IDisposable` token that removes scope on dispose.</returns>
  public IDisposable Push(object state);
}

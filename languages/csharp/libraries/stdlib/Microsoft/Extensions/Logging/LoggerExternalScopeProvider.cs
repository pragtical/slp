using Microsoft.Extensions.Logging;

/// <summary>Default implementation of `Microsoft.Extensions.Logging.IExternalScopeProvider`.</summary>
public class LoggerExternalScopeProvider {

  /// <summary>Creates a new `Microsoft.Extensions.Logging.LoggerExternalScopeProvider`.</summary>
  public LoggerExternalScopeProvider();

  /// <summary>Call `ForEachScope(callback, state)`.</summary>
  public void ForEachScope<TState>(Action<object,TState> callback, TState state);

  /// <summary>Call `Push(state)` to obtain a `IDisposable` value.</summary>
  public IDisposable Push(object state);
}

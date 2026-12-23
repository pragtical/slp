using Microsoft.Extensions.Logging.Abstractions;

/// <summary>Minimalistic logger that does nothing.</summary>
public class NullLogger<T> {

  /// <summary>Returns an instance of `Microsoft.Extensions.Logging.Abstractions.NullLogger`.</summary>
  /// <returns>An instance of `Microsoft.Extensions.Logging.Abstractions.NullLogger`.</returns>
  public static NullLogger<T> Instance;

  /// <summary>Call `new NullLogger()`.</summary>
  public NullLogger();

  /// <summary>Call `BeginScope(state)` to obtain a `IDisposable` value.</summary>
  public IDisposable BeginScope<TState>(TState state);

  /// <summary>Call `IsEnabled(logLevel)` to obtain a `bool` value.</summary>
  public bool IsEnabled(LogLevel logLevel);

  /// <summary>Call `Log(logLevel, eventId, state, exception, formatter)`.</summary>
  public void Log<TState>(LogLevel logLevel, EventId eventId, TState state, Exception exception, Func<TState,Exception,string> formatter);
}

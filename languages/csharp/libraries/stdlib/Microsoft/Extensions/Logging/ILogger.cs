using Microsoft.Extensions.Logging;

/// <summary>Represents a type used to perform logging.</summary>
public interface ILogger {

  /// <summary>Begins a logical operation scope.</summary>
  /// <param name="state">The identifier for the scope.</param>
  /// <returns>An `System.IDisposable` that ends the logical operation scope on dispose.</returns>
  public IDisposable BeginScope<TState>(TState state);

  /// <summary>Checks if the given `logLevel` is enabled.</summary>
  /// <param name="logLevel">Level to be checked.</param>
  /// <returns>`true` if enabled.</returns>
  public bool IsEnabled(LogLevel logLevel);

  /// <summary>Writes a log entry.</summary>
  /// <param name="logLevel">The level at which to write the event.</param>
  /// <param name="eventId">The ID of the event.</param>
  /// <param name="state">The entry to be written. Can also be an object.</param>
  /// <param name="exception">The exception related to this entry.</param>
  /// <param name="formatter">The function to create a `System.String` message of the `state` and `exception`.</param>
  public void Log<TState>(LogLevel logLevel, EventId eventId, TState state, Exception exception, Func<TState,Exception,string> formatter);
}

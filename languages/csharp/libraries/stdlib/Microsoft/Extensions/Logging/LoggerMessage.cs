using Microsoft.Extensions.Logging;

/// <summary>Creates delegates that can be later cached to log messages in a performant way.</summary>
public class LoggerMessage {

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,Exception> Define(LogLevel logLevel, EventId eventId, string formatString);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <param name="options">The `Microsoft.Extensions.Logging.LogDefineOptions`.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,Exception> Define(LogLevel logLevel, EventId eventId, string formatString, LogDefineOptions options);

  /// <summary>Creates a delegate that can be invoked to create a log scope.</summary>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log scope.</returns>
  public static Func<ILogger,IDisposable> DefineScope(string formatString);

  /// <summary>Creates a delegate that can be invoked to create a log scope.</summary>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log scope.</returns>
  public static Func<ILogger,T1,IDisposable> DefineScope<T1>(string formatString);

  /// <summary>Creates a delegate that can be invoked to create a log scope.</summary>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log scope.</returns>
  public static Func<ILogger,T1,T2,IDisposable> DefineScope<T1,T2>(string formatString);

  /// <summary>Creates a delegate that can be invoked to create a log scope.</summary>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log scope.</returns>
  public static Func<ILogger,T1,T2,T3,IDisposable> DefineScope<T1,T2,T3>(string formatString);

  /// <summary>Creates a delegate that can be invoked to create a log scope.</summary>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log scope.</returns>
  public static Func<ILogger,T1,T2,T3,T4,IDisposable> DefineScope<T1,T2,T3,T4>(string formatString);

  /// <summary>Creates a delegate that can be invoked to create a log scope.</summary>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log scope.</returns>
  public static Func<ILogger,T1,T2,T3,T4,T5,IDisposable> DefineScope<T1,T2,T3,T4,T5>(string formatString);

  /// <summary>Creates a delegate that can be invoked to create a log scope.</summary>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log scope.</returns>
  public static Func<ILogger,T1,T2,T3,T4,T5,T6,IDisposable> DefineScope<T1,T2,T3,T4,T5,T6>(string formatString);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,Exception> Define<T1>(LogLevel logLevel, EventId eventId, string formatString);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <param name="options">The `Microsoft.Extensions.Logging.LogDefineOptions`.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,Exception> Define<T1>(LogLevel logLevel, EventId eventId, string formatString, LogDefineOptions options);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,Exception> Define<T1,T2>(LogLevel logLevel, EventId eventId, string formatString);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <param name="options">The `Microsoft.Extensions.Logging.LogDefineOptions`.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,Exception> Define<T1,T2>(LogLevel logLevel, EventId eventId, string formatString, LogDefineOptions options);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,T3,Exception> Define<T1,T2,T3>(LogLevel logLevel, EventId eventId, string formatString);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <param name="options">The `Microsoft.Extensions.Logging.LogDefineOptions`.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,T3,Exception> Define<T1,T2,T3>(LogLevel logLevel, EventId eventId, string formatString, LogDefineOptions options);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,T3,T4,Exception> Define<T1,T2,T3,T4>(LogLevel logLevel, EventId eventId, string formatString);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <param name="options">The `Microsoft.Extensions.Logging.LogDefineOptions`.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,T3,T4,Exception> Define<T1,T2,T3,T4>(LogLevel logLevel, EventId eventId, string formatString, LogDefineOptions options);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,T3,T4,T5,Exception> Define<T1,T2,T3,T4,T5>(LogLevel logLevel, EventId eventId, string formatString);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <param name="options">The `Microsoft.Extensions.Logging.LogDefineOptions`.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,T3,T4,T5,Exception> Define<T1,T2,T3,T4,T5>(LogLevel logLevel, EventId eventId, string formatString, LogDefineOptions options);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,T3,T4,T5,T6,Exception> Define<T1,T2,T3,T4,T5,T6>(LogLevel logLevel, EventId eventId, string formatString);

  /// <summary>Creates a delegate that can be invoked for logging a message.</summary>
  /// <param name="logLevel">The `Microsoft.Extensions.Logging.LogLevel`.</param>
  /// <param name="eventId">The event ID.</param>
  /// <param name="formatString">The named format string.</param>
  /// <param name="options">The `Microsoft.Extensions.Logging.LogDefineOptions`.</param>
  /// <returns>A delegate that, when invoked, creates a log message.</returns>
  public static Action<ILogger,T1,T2,T3,T4,T5,T6,Exception> Define<T1,T2,T3,T4,T5,T6>(LogLevel logLevel, EventId eventId, string formatString, LogDefineOptions options);
}

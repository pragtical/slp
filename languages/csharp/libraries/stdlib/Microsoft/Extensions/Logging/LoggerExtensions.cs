using Microsoft.Extensions.Logging;

/// <summary>ILogger extension methods for common scenarios.</summary>
public class LoggerExtensions {

  /// <summary>Formats the message and creates a scope.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to create the scope in.</param>
  /// <param name="messageFormat">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  /// <returns>A disposable scope object. Can be null.</returns>
  public static IDisposable BeginScope(ILogger logger, string messageFormat, params object[] args);

  /// <summary>Formats and writes a log message at the specified log level.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="logLevel">Entry will be written on this level.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void Log(ILogger logger, LogLevel logLevel, EventId eventId, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a log message at the specified log level.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="logLevel">Entry will be written on this level.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="message">Format string of the log message.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void Log(ILogger logger, LogLevel logLevel, EventId eventId, string message, params object[] args);

  /// <summary>Formats and writes a log message at the specified log level.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="logLevel">Entry will be written on this level.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void Log(ILogger logger, LogLevel logLevel, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a log message at the specified log level.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="logLevel">Entry will be written on this level.</param>
  /// <param name="message">Format string of the log message.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void Log(ILogger logger, LogLevel logLevel, string message, params object[] args);

  /// <summary>Formats and writes a critical log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogCritical(ILogger logger, EventId eventId, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a critical log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogCritical(ILogger logger, EventId eventId, string message, params object[] args);

  /// <summary>Formats and writes a critical log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogCritical(ILogger logger, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a critical log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogCritical(ILogger logger, string message, params object[] args);

  /// <summary>Formats and writes a debug log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogDebug(ILogger logger, EventId eventId, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a debug log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogDebug(ILogger logger, EventId eventId, string message, params object[] args);

  /// <summary>Formats and writes a debug log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogDebug(ILogger logger, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a debug log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogDebug(ILogger logger, string message, params object[] args);

  /// <summary>Formats and writes an error log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogError(ILogger logger, EventId eventId, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes an error log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogError(ILogger logger, EventId eventId, string message, params object[] args);

  /// <summary>Formats and writes an error log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogError(ILogger logger, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes an error log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogError(ILogger logger, string message, params object[] args);

  /// <summary>Formats and writes an informational log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogInformation(ILogger logger, EventId eventId, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes an informational log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogInformation(ILogger logger, EventId eventId, string message, params object[] args);

  /// <summary>Formats and writes an informational log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogInformation(ILogger logger, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes an informational log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogInformation(ILogger logger, string message, params object[] args);

  /// <summary>Formats and writes a trace log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogTrace(ILogger logger, EventId eventId, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a trace log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogTrace(ILogger logger, EventId eventId, string message, params object[] args);

  /// <summary>Formats and writes a trace log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogTrace(ILogger logger, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a trace log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogTrace(ILogger logger, string message, params object[] args);

  /// <summary>Formats and writes a warning log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogWarning(ILogger logger, EventId eventId, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a warning log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="eventId">The event id associated with the log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogWarning(ILogger logger, EventId eventId, string message, params object[] args);

  /// <summary>Formats and writes a warning log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="exception">The exception to log.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogWarning(ILogger logger, Exception exception, string message, params object[] args);

  /// <summary>Formats and writes a warning log message.</summary>
  /// <param name="logger">The `Microsoft.Extensions.Logging.ILogger` to write to.</param>
  /// <param name="message">Format string of the log message in message template format. Example: `"User {User} logged in from {Address}"`.</param>
  /// <param name="args">An object array that contains zero or more objects to format.</param>
  public static void LogWarning(ILogger logger, string message, params object[] args);
}

using Microsoft.Extensions.Logging;

/// <summary>Provides information to guide the production of a strongly typed logging method.</summary>
public class LoggerMessageAttribute : Attribute {

  /// <summary>Gets or sets the logging event ID for the logging method.</summary>
  public int EventId { get; set; }

  /// <summary>Gets or sets the logging event name for the logging method.</summary>
  public string EventName { get; set; }

  /// <summary>Gets or sets the logging level for the logging method.</summary>
  public LogLevel Level { get; set; }

  /// <summary>Gets or sets the message text for the logging method.</summary>
  public string Message { get; set; }

  /// <summary>Gets or sets the flag to skip IsEnabled check for the logging method.</summary>
  public bool SkipEnabledCheck { get; set; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Logging.LoggerMessageAttribute` class that's used to guide the production of a strongly typed logging method.</summary>
  public LoggerMessageAttribute();

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Logging.LoggerMessageAttribute` class that's used to guide the production of a strongly typed logging method.</summary>
  /// <param name="eventId">The log event ID.</param>
  /// <param name="level">The log level.</param>
  /// <param name="message">Format string of the log message.</param>
  public LoggerMessageAttribute(int eventId, LogLevel level, string message);

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Logging.LoggerMessageAttribute` class that's used to guide the production of a strongly typed logging method.</summary>
  /// <param name="level">The log level.</param>
  public LoggerMessageAttribute(LogLevel level);

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Logging.LoggerMessageAttribute` class that's used to guide the production of a strongly typed logging method.</summary>
  /// <param name="level">The log level.</param>
  /// <param name="message">Format string of the log message.</param>
  public LoggerMessageAttribute(LogLevel level, string message);

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Logging.LoggerMessageAttribute` class that's used to guide the production of a strongly typed logging method.</summary>
  /// <param name="message">Format string of the log message.</param>
  public LoggerMessageAttribute(string message);
}

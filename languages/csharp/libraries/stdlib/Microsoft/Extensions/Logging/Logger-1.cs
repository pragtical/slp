using Microsoft.Extensions.Logging;

/// <summary>Delegates to a new `Microsoft.Extensions.Logging.ILogger` instance using the full name of the given type, created by the provided `Microsoft.Extensions.Logging.ILoggerFactory`.</summary>
public class Logger<T> {

  /// <summary>Creates a new `Microsoft.Extensions.Logging.Logger`.</summary>
  /// <param name="factory">The factory.</param>
  public Logger(ILoggerFactory factory);
}

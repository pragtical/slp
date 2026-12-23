using Microsoft.Extensions.Logging;

/// <summary>ILoggerFactory extension methods for common scenarios.</summary>
public class LoggerFactoryExtensions {

  /// <summary>Creates a new `Microsoft.Extensions.Logging.ILogger` instance using the full name of the given `type`.</summary>
  /// <param name="factory">The factory.</param>
  /// <param name="type">The type.</param>
  /// <returns>The `Microsoft.Extensions.Logging.ILogger` that was created.</returns>
  public static ILogger CreateLogger(ILoggerFactory factory, Type type);

  /// <summary>Creates a new `Microsoft.Extensions.Logging.ILogger` instance using the full name of the given type.</summary>
  /// <param name="factory">The factory.</param>
  /// <returns>The `Microsoft.Extensions.Logging.ILogger` that was created.</returns>
  public static ILogger<T> CreateLogger<T>(ILoggerFactory factory);
}

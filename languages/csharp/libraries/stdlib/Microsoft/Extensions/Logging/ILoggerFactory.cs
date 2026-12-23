using Microsoft.Extensions.Logging;

/// <summary>Represents a type used to configure the logging system and create instances of `Microsoft.Extensions.Logging.ILogger` from the registered `Microsoft.Extensions.Logging.ILoggerProvider`s.</summary>
public interface ILoggerFactory {

  /// <summary>Adds an `Microsoft.Extensions.Logging.ILoggerProvider` to the logging system.</summary>
  /// <param name="provider">The `Microsoft.Extensions.Logging.ILoggerProvider`.</param>
  public void AddProvider(ILoggerProvider provider);

  /// <summary>Creates a new `Microsoft.Extensions.Logging.ILogger` instance.</summary>
  /// <param name="categoryName">The category name for messages produced by the logger.</param>
  /// <returns>The `Microsoft.Extensions.Logging.ILogger`.</returns>
  public ILogger CreateLogger(string categoryName);
}

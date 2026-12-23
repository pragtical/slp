using Microsoft.Extensions.Logging;

/// <summary>Represents a type that can create instances of `Microsoft.Extensions.Logging.ILogger`.</summary>
public interface ILoggerProvider {

  /// <summary>Creates a new `Microsoft.Extensions.Logging.ILogger` instance.</summary>
  /// <param name="categoryName">The category name for messages produced by the logger.</param>
  /// <returns>The instance of `Microsoft.Extensions.Logging.ILogger` that was created.</returns>
  public ILogger CreateLogger(string categoryName);
}

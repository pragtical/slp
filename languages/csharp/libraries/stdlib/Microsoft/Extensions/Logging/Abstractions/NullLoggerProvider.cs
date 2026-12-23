using Microsoft.Extensions.Logging.Abstractions;

/// <summary>Provider for the `Microsoft.Extensions.Logging.Abstractions.NullLogger`.</summary>
public class NullLoggerProvider {

  /// <summary>Returns an instance of `Microsoft.Extensions.Logging.Abstractions.NullLoggerProvider`.</summary>
  public static NullLoggerProvider Instance { get; }

  /// <summary>Call `CreateLogger(categoryName)` to obtain a `ILogger` value.</summary>
  public ILogger CreateLogger(string categoryName);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();
}

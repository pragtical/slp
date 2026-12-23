using Microsoft.Extensions.Logging.Abstractions;

/// <summary>An `Microsoft.Extensions.Logging.ILoggerFactory` used to create an instance of `Microsoft.Extensions.Logging.Abstractions.NullLogger` that logs nothing.</summary>
public class NullLoggerFactory {

  /// <summary>Returns the shared instance of `Microsoft.Extensions.Logging.Abstractions.NullLoggerFactory`.</summary>
  public static NullLoggerFactory Instance;

  /// <summary>Creates a new `Microsoft.Extensions.Logging.Abstractions.NullLoggerFactory` instance.</summary>
  public NullLoggerFactory();

  /// <summary>Call `AddProvider(provider)`.</summary>
  public void AddProvider(ILoggerProvider provider);

  /// <summary>Call `CreateLogger(name)` to obtain a `ILogger` value.</summary>
  public ILogger CreateLogger(string name);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();
}

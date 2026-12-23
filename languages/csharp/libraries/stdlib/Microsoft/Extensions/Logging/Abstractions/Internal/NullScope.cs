using Microsoft.Extensions.Logging.Abstractions.Internal;

/// <summary>An empty scope without any logic.</summary>
public class NullScope {

  /// <summary>Returns the shared instance of `Microsoft.Extensions.Logging.Abstractions.Internal.NullScope`.</summary>
  public static NullScope Instance { get; }

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();
}

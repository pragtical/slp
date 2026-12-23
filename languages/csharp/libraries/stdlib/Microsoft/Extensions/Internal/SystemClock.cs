using Microsoft.Extensions.Internal;

/// <summary>Provides access to the normal system clock.</summary>
public class SystemClock {

  /// <summary>Retrieves the current system time in UTC.</summary>
  public DateTimeOffset UtcNow { get; }

  /// <summary>Call `new SystemClock()`.</summary>
  public SystemClock();
}

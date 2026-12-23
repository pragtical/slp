using Microsoft.Extensions.Internal;

/// <summary>Abstracts the system clock to facilitate testing.</summary>
public interface ISystemClock {

  /// <summary>Retrieves the current system time in UTC.</summary>
  public DateTimeOffset UtcNow { get; }
}

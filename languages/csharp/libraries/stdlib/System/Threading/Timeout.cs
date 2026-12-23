using System.Threading;

/// <summary>Contains constants that specify infinite time-out intervals. This class cannot be inherited.</summary>
public class Timeout {

  /// <summary>A constant used to specify an infinite waiting period, for threading methods that accept an `System.Int32` parameter.</summary>
  public const int Infinite;

  /// <summary>A constant used to specify an infinite waiting period, for methods that accept a `System.TimeSpan` parameter.</summary>
  public static TimeSpan InfiniteTimeSpan;
}

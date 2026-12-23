using System.Diagnostics;

/// <summary>Provides a set of methods and properties that you can use to accurately measure elapsed time.</summary>
public class Stopwatch {

  /// <summary>Gets the frequency of the timer as the number of ticks per second. This field is read-only.</summary>
  public static long Frequency;

  /// <summary>Indicates whether the timer is based on a high-resolution performance counter. This field is read-only.</summary>
  public static bool IsHighResolution;

  /// <summary>Gets the total elapsed time measured by the current instance.</summary>
  /// <returns>A read-only `System.TimeSpan` representing the total elapsed time measured by the current instance.</returns>
  public TimeSpan Elapsed { get; }

  /// <summary>Gets the total elapsed time measured by the current instance, in milliseconds.</summary>
  /// <returns>A read-only long integer representing the total number of milliseconds measured by the current instance.</returns>
  public long ElapsedMilliseconds { get; }

  /// <summary>Gets the total elapsed time measured by the current instance, in timer ticks.</summary>
  /// <returns>A read-only long integer representing the total number of timer ticks measured by the current instance.</returns>
  public long ElapsedTicks { get; }

  /// <summary>Gets a value indicating whether the `System.Diagnostics.Stopwatch` timer is running.</summary>
  /// <returns>`true` if the `System.Diagnostics.Stopwatch` instance is currently running and measuring elapsed time for an interval; otherwise, `false`.</returns>
  public bool IsRunning { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Stopwatch` class.</summary>
  public Stopwatch();

  /// <summary>Gets the elapsed time since the `startingTimestamp` value retrieved using `System.Diagnostics.Stopwatch.GetTimestamp`.</summary>
  /// <param name="startingTimestamp">The timestamp marking the beginning of the time period.</param>
  /// <returns>A `System.TimeSpan` for the elapsed time between the starting timestamp and the time of this call.</returns>
  public static TimeSpan GetElapsedTime(long startingTimestamp);

  /// <summary>Gets the elapsed time between two timestamps retrieved using `System.Diagnostics.Stopwatch.GetTimestamp`.</summary>
  /// <param name="startingTimestamp">The timestamp marking the beginning of the time period.</param>
  /// <param name="endingTimestamp">The timestamp marking the end of the time period.</param>
  /// <returns>A `System.TimeSpan` for the elapsed time between the starting and ending timestamps.</returns>
  public static TimeSpan GetElapsedTime(long startingTimestamp, long endingTimestamp);

  /// <summary>Gets the current number of ticks in the timer mechanism.</summary>
  /// <returns>A long integer representing the tick counter value of the underlying timer mechanism.</returns>
  public static long GetTimestamp();

  /// <summary>Stops time interval measurement and resets the elapsed time to zero.</summary>
  public void Reset();

  /// <summary>Stops time interval measurement, resets the elapsed time to zero, and starts measuring elapsed time.</summary>
  public void Restart();

  /// <summary>Starts, or resumes, measuring elapsed time for an interval.</summary>
  public void Start();

  /// <summary>Initializes a new `System.Diagnostics.Stopwatch` instance, sets the elapsed time property to zero, and starts measuring elapsed time.</summary>
  /// <returns>A `System.Diagnostics.Stopwatch` that has just begun measuring elapsed time.</returns>
  public static Stopwatch StartNew();

  /// <summary>Stops measuring elapsed time for an interval.</summary>
  public void Stop();

  /// <summary>Returns the `System.Diagnostics.Stopwatch.Elapsed` time as a string.</summary>
  /// <returns>The elapsed time string in the same format used by `System.TimeSpan.ToString`.</returns>
  public string ToString();
}

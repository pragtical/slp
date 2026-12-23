using System;

/// <summary>Provides an abstraction for time.</summary>
public class TimeProvider {

  /// <summary>Gets a `System.TimeZoneInfo` object that represents the local time zone according to this `System.TimeProvider`'s notion of time.</summary>
  public TimeZoneInfo LocalTimeZone { get; }

  /// <summary>Gets a `System.TimeProvider` that provides a clock based on `System.DateTimeOffset.UtcNow`, a time zone based on `System.TimeZoneInfo.Local`, a high-performance time stamp based on `System.Diagnostics.Stopwatch`, and a timer based on `System.Threading.Timer`.</summary>
  public static TimeProvider System { get; }

  /// <summary>Gets the frequency of `System.TimeProvider.GetTimestamp` of high-frequency value per second.</summary>
  public long TimestampFrequency { get; }

  /// <summary>Creates a new `System.Threading.ITimer` instance, using `System.TimeSpan` values to measure time intervals.</summary>
  /// <param name="callback">A delegate representing a method to be executed when the timer fires. The method specified for callback should be reentrant, as it may be invoked simultaneously on two threads if the timer fires again before or while a previous callback is still being handled.</param>
  /// <param name="state">An object to be passed to the `callback`. This may be null.</param>
  /// <param name="dueTime">The amount of time to delay before `callback` is invoked. Specify `System.Threading.Timeout.InfiniteTimeSpan` to prevent the timer from starting. Specify `System.TimeSpan.Zero` to start the timer immediately.</param>
  /// <param name="period">The time interval between invocations of `callback`. Specify `System.Threading.Timeout.InfiniteTimeSpan` to disable periodic signaling.</param>
  /// <exception cref="T:System.ArgumentNullException">`callback` is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The number of milliseconds in the value of `dueTime` or `period` is negative and not equal to `System.Threading.Timeout.Infinite`, or is greater than `System.Int32.MaxValue`.</exception>
  /// <returns>The newly created `System.Threading.ITimer` instance.</returns>
  public ITimer CreateTimer(TimerCallback callback, object state, TimeSpan dueTime, TimeSpan period);

  /// <summary>Gets the elapsed time since the `startingTimestamp` value retrieved using `System.TimeProvider.GetTimestamp`.</summary>
  /// <param name="startingTimestamp">The timestamp marking the beginning of the time period.</param>
  /// <returns>A `System.TimeSpan` for the elapsed time between the starting timestamp and the time of this call.</returns>
  public TimeSpan GetElapsedTime(long startingTimestamp);

  /// <summary>Gets the elapsed time between two timestamps retrieved using `System.TimeProvider.GetTimestamp`.</summary>
  /// <param name="startingTimestamp">The timestamp marking the beginning of the time period.</param>
  /// <param name="endingTimestamp">The timestamp marking the end of the time period.</param>
  /// <returns>A `System.TimeSpan` for the elapsed time between the starting and ending timestamps.</returns>
  public TimeSpan GetElapsedTime(long startingTimestamp, long endingTimestamp);

  /// <summary>Gets a `System.DateTimeOffset` value that is set to the current date and time according to this `System.TimeProvider`'s notion of time based on `System.TimeProvider.GetUtcNow`, with the offset set to the `System.TimeProvider.LocalTimeZone`'s offset from Coordinated Universal Time (UTC).</summary>
  public DateTimeOffset GetLocalNow();

  /// <summary>Gets the current high-frequency value designed to measure small time intervals with high accuracy in the timer mechanism.</summary>
  /// <returns>A long integer representing the high-frequency counter value of the underlying timer mechanism.</returns>
  public long GetTimestamp();

  /// <summary>Gets a `System.DateTimeOffset` value whose date and time are set to the current Coordinated Universal Time (UTC) date and time and whose offset is Zero, all according to this `System.TimeProvider`'s notion of time.</summary>
  public DateTimeOffset GetUtcNow();
}

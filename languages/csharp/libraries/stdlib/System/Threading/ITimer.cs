using System.Threading;

/// <summary>Represents a timer that can have its due time and period changed.</summary>
public interface ITimer {

  /// <summary>Changes the start time and the interval between method invocations for a timer, using `System.TimeSpan` values to measure time intervals.</summary>
  /// <param name="dueTime">A `System.TimeSpan` representing the amount of time to delay before invoking the callback method specified when the `System.Threading.ITimer` was constructed. Specify `System.Threading.Timeout.InfiniteTimeSpan` to prevent the timer from restarting. Specify `System.TimeSpan.Zero` to restart the timer immediately.</param>
  /// <param name="period">The time interval between invocations of the callback method specified when the Timer was constructed. Specify `System.Threading.Timeout.InfiniteTimeSpan` to disable periodic signaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `dueTime` or `period` parameter, in milliseconds, is less than -1 or greater than 4294967294.</exception>
  /// <returns>`true` if the timer was successfully updated; otherwise, `false`.</returns>
  public bool Change(TimeSpan dueTime, TimeSpan period);
}

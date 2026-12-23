using System.Timers;

/// <summary>Generates an event after a set interval, with an option to generate recurring events.</summary>
public class Timer : Component {

  /// <summary>Gets or sets a Boolean indicating whether the `System.Timers.Timer` should raise the `System.Timers.Timer.Elapsed` event only once (`false`) or repeatedly (`true`).</summary>
  /// <returns>`true` if the `System.Timers.Timer` should raise the `System.Timers.Timer.Elapsed` event each time the interval elapses; `false` if it should raise the `System.Timers.Timer.Elapsed` event only once, after the first time the interval elapses. The default is `true`.</returns>
  public bool AutoReset { get; set; }

  /// <summary>Gets or sets a value indicating whether the `System.Timers.Timer` should raise the `System.Timers.Timer.Elapsed` event.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This property cannot be set because the timer has been disposed.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Timers.Timer.Interval` property was set to a value greater than `System.Int32.MaxValue` before the timer was enabled.</exception>
  /// <returns>`true` if the `System.Timers.Timer` should raise the `System.Timers.Timer.Elapsed` event; otherwise, `false`. The default is `false`.</returns>
  public bool Enabled { get; set; }

  /// <summary>Gets or sets the interval, expressed in milliseconds, at which to raise the `System.Timers.Timer.Elapsed` event.</summary>
  /// <exception cref="T:System.ArgumentException">The interval is less than or equal to zero. -or- The interval is greater than `System.Int32.MaxValue`, and the timer is currently enabled. (If the timer is not currently enabled, no exception is thrown until it becomes enabled.)</exception>
  /// <returns>The time, in milliseconds, between `System.Timers.Timer.Elapsed` events. The value must be greater than zero, and less than or equal to `System.Int32.MaxValue`. The default is 100 milliseconds.</returns>
  public double Interval { get; set; }

  /// <summary>Gets or sets the site that binds the `System.Timers.Timer` to its container in design mode.</summary>
  /// <returns>An `System.ComponentModel.ISite` interface representing the site that binds the `System.Timers.Timer` object to its container.</returns>
  public ISite Site { get; set; }

  /// <summary>Gets or sets the object used to marshal event-handler calls that are issued when an interval has elapsed.</summary>
  /// <returns>The `System.ComponentModel.ISynchronizeInvoke` representing the object used to marshal the event-handler calls that are issued when an interval has elapsed. The default is `null`.</returns>
  public ISynchronizeInvoke SynchronizingObject { get; set; }

  /// <summary>Occurs when the interval elapses.</summary>
  public event ElapsedEventHandler Elapsed;

  /// <summary>Initializes a new instance of the `System.Timers.Timer` class, and sets all the properties to their initial values.</summary>
  public Timer();

  /// <summary>Initializes a new instance of the `System.Timers.Timer` class, and sets the `System.Timers.Timer.Interval` property to the specified number of milliseconds.</summary>
  /// <param name="interval">The time, in milliseconds, between events. The value must be greater than zero and less than or equal to `System.Int32.MaxValue`.</param>
  /// <exception cref="T:System.ArgumentException">The value of the `interval` parameter is less than or equal to zero, or greater than `System.Int32.MaxValue`.</exception>
  public Timer(double interval);

  /// <summary>Initializes a new instance of the `System.Timers.Timer` class, setting the `System.Timers.Timer.Interval` property to the specified period.</summary>
  /// <param name="interval">The time between events. The value in milliseconds must be greater than zero and less than or equal to `System.Int32.MaxValue`.</param>
  public Timer(TimeSpan interval);

  /// <summary>Begins the run-time initialization of a `System.Timers.Timer` that is used on a form or by another component.</summary>
  public void BeginInit();

  /// <summary>Releases the resources used by the `System.Timers.Timer`.</summary>
  public void Close();

  /// <summary>Ends the run-time initialization of a `System.Timers.Timer` that is used on a form or by another component.</summary>
  public void EndInit();

  /// <summary>Starts raising the `System.Timers.Timer.Elapsed` event by setting `System.Timers.Timer.Enabled` to `true`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `System.Timers.Timer` is created with an interval equal to or greater than `System.Int32.MaxValue` + 1, or set to an interval less than zero.</exception>
  public void Start();

  /// <summary>Stops raising the `System.Timers.Timer.Elapsed` event by setting `System.Timers.Timer.Enabled` to `false`.</summary>
  public void Stop();
}

using System.Timers;

/// <summary>Provides data for the `System.Timers.Timer.Elapsed` event.</summary>
public class ElapsedEventArgs : EventArgs {

  /// <summary>Gets the date/time when the `System.Timers.Timer.Elapsed` event was raised.</summary>
  /// <returns>The time the `System.Timers.Timer.Elapsed` event was raised.</returns>
  public DateTime SignalTime { get; }

  /// <summary>Initializes a new instance of the `System.Timers.ElapsedEventArgs` class.</summary>
  /// <param name="signalTime">The time when the timer elapsed.</param>
  public ElapsedEventArgs(DateTime signalTime);
}

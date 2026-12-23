using System.Threading;

/// <summary>Represents a thread synchronization event that, when signaled, releases one single waiting thread and then resets automatically. This class cannot be inherited.</summary>
public class AutoResetEvent : EventWaitHandle {

  /// <summary>Initializes a new instance of the `System.Threading.AutoResetEvent` class with a Boolean value indicating whether to set the initial state to signaled.</summary>
  /// <param name="initialState">`true` to set the initial state to signaled; `false` to set the initial state to non-signaled.</param>
  public AutoResetEvent(bool initialState);
}

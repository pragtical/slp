using System.Threading;

/// <summary>Represents a thread synchronization event that, when signaled, must be reset manually. This class cannot be inherited.</summary>
public class ManualResetEvent : EventWaitHandle {

  /// <summary>Initializes a new instance of the `System.Threading.ManualResetEvent` class with a Boolean value indicating whether to set the initial state to signaled.</summary>
  /// <param name="initialState">`true` to set the initial state signaled; `false` to set the initial state to nonsignaled.</param>
  public ManualResetEvent(bool initialState);
}

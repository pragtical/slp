using System.Threading;

/// <summary>Enables multiple tasks to cooperatively work on an algorithm in parallel through multiple phases.</summary>
public class Barrier {

  /// <summary>Gets the number of the barrier's current phase.</summary>
  /// <returns>Returns the number of the barrier's current phase.</returns>
  public long CurrentPhaseNumber { get; }

  /// <summary>Gets the total number of participants in the barrier.</summary>
  /// <returns>Returns the total number of participants in the barrier.</returns>
  public int ParticipantCount { get; }

  /// <summary>Gets the number of participants in the barrier that haven't yet signaled in the current phase.</summary>
  /// <returns>Returns the number of participants in the barrier that haven't yet signaled in the current phase.</returns>
  public int ParticipantsRemaining { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Barrier` class.</summary>
  /// <param name="participantCount">The number of participating threads.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`participantCount` is less than 0 or greater than 32,767.</exception>
  public Barrier(int participantCount);

  /// <summary>Initializes a new instance of the `System.Threading.Barrier` class.</summary>
  /// <param name="participantCount">The number of participating threads.</param>
  /// <param name="postPhaseAction">The `System.Action` to be executed after each phase. null (Nothing in Visual Basic) may be passed to indicate no action is taken.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`participantCount` is less than 0 or greater than 32,767.</exception>
  public Barrier(int participantCount, Action<Barrier> postPhaseAction);

  /// <summary>Notifies the `System.Threading.Barrier` that there will be an additional participant.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">Adding a participant would cause the barrier's participant count to exceed 32,767. -or- The method was invoked from within a post-phase action.</exception>
  /// <returns>The phase number of the barrier in which the new participants will first participate.</returns>
  public long AddParticipant();

  /// <summary>Notifies the `System.Threading.Barrier` that there will be additional participants.</summary>
  /// <param name="participantCount">The number of additional participants to add to the barrier.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`participantCount` is less than 0. -or- Adding `participantCount` participants would cause the barrier's participant count to exceed 32,767.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method was invoked from within a post-phase action.</exception>
  /// <returns>The phase number of the barrier in which the new participants will first participate.</returns>
  public long AddParticipants(int participantCount);

  /// <summary>Releases all resources used by the current instance of the `System.Threading.Barrier` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">The method was invoked from within a post-phase action.</exception>
  public void Dispose();

  /// <summary>Notifies the `System.Threading.Barrier` that there will be one less participant.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The barrier already has 0 participants. -or- The method was invoked from within a post-phase action.</exception>
  public void RemoveParticipant();

  /// <summary>Notifies the `System.Threading.Barrier` that there will be fewer participants.</summary>
  /// <param name="participantCount">The number of additional participants to remove from the barrier.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The total participant count is less than the specified `participantCount`</exception>
  /// <exception cref="T:System.InvalidOperationException">The barrier already has 0 participants. -or- The method was invoked from within a post-phase action. -or- The current participant count is less than the specified participantCount.</exception>
  public void RemoveParticipants(int participantCount);

  /// <summary>Signals that a participant has reached the barrier and waits for all other participants to reach the barrier as well.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method was invoked from within a post-phase action, the barrier currently has 0 participants, or the barrier is signaled by more threads than are registered as participants.</exception>
  /// <exception cref="T:System.Threading.BarrierPostPhaseException">If an exception is thrown from the post phase action of a Barrier after all participating threads have called SignalAndWait, the exception will be wrapped in a BarrierPostPhaseException and be thrown on all participating threads.</exception>
  public void SignalAndWait();

  /// <summary>Signals that a participant has reached the barrier and waits for all other participants to reach the barrier as well, using a 32-bit signed integer to measure the timeout.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite`(-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method was invoked from within a post-phase action, the barrier currently has 0 participants, or the barrier is signaled by more threads than are registered as participants.</exception>
  /// <exception cref="T:System.Threading.BarrierPostPhaseException">If an exception is thrown from the post phase action of a Barrier after all participating threads have called SignalAndWait, the exception will be wrapped in a BarrierPostPhaseException and be thrown on all participating threads.</exception>
  /// <returns>`true` if all participants reached the barrier within the specified time; otherwise `false`.</returns>
  public bool SignalAndWait(int millisecondsTimeout);

  /// <summary>Signals that a participant has reached the barrier and waits for all other participants to reach the barrier as well, using a 32-bit signed integer to measure the timeout, while observing a cancellation token.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait, or `System.Threading.Timeout.Infinite`(-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method was invoked from within a post-phase action, the barrier currently has 0 participants, or the barrier is signaled by more threads than are registered as participants.</exception>
  /// <returns>`true` if all participants reached the barrier within the specified time; otherwise, `false`.</returns>
  public bool SignalAndWait(int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Signals that a participant has reached the barrier and waits for all other participants to reach the barrier, while observing a cancellation token.</summary>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method was invoked from within a post-phase action, the barrier currently has 0 participants, or the barrier is signaled by more threads than are registered as participants.</exception>
  public void SignalAndWait(CancellationToken cancellationToken);

  /// <summary>Signals that a participant has reached the barrier and waits for all other participants to reach the barrier as well, using a `System.TimeSpan` object to measure the time interval.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out, or it is greater than 32,767.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method was invoked from within a post-phase action, the barrier currently has 0 participants, or the barrier is signaled by more threads than are registered as participants.</exception>
  /// <returns>`true` if all other participants reached the barrier; otherwise, `false`.</returns>
  public bool SignalAndWait(TimeSpan timeout);

  /// <summary>Signals that a participant has reached the barrier and waits for all other participants to reach the barrier as well, using a `System.TimeSpan` object to measure the time interval, while observing a cancellation token.</summary>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <param name="cancellationToken">The `System.Threading.CancellationToken` to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">`cancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current instance has already been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method was invoked from within a post-phase action, the barrier currently has 0 participants, or the barrier is signaled by more threads than are registered as participants.</exception>
  /// <returns>`true` if all other participants reached the barrier; otherwise, `false`.</returns>
  public bool SignalAndWait(TimeSpan timeout, CancellationToken cancellationToken);
}

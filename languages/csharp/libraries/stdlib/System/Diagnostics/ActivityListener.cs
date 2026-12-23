using System.Diagnostics;

/// <summary>Allows listening to the start and stop activity events and gives the opportunity to decide creating an activity for sampling scenarios.</summary>
public class ActivityListener {

  /// <summary>Gets or sets the callback used to listen to the activity start event.</summary>
  /// <returns>An activity callback instance used to listen to the activity start event.</returns>
  public Action<Activity> ActivityStarted { get; set; }

  /// <summary>Gets or sets the callback used to listen to the activity stop event.</summary>
  /// <returns>An activity callback instance used to listen to the activity stop event.</returns>
  public Action<Activity> ActivityStopped { get; set; }

  /// <summary>Gets or sets the callback used to listen to `System.Diagnostics.Activity` events when exceptions are added.</summary>
  public ExceptionRecorder ExceptionRecorder { get; set; }

  /// <summary>Gets or sets the callback that allows deciding if activity object events that were created using the activity source object should be listened or not.</summary>
  /// <returns>`true` to listen events; `false` otherwise.</returns>
  public Func<ActivitySource,bool> ShouldListenTo { get; set; }

  /// <summary>Gets or sets the callback that is used to decide if creating `System.Diagnostics.Activity` objects with a specific data state is allowed.</summary>
  /// <returns>A sample activity instance.</returns>
  public SampleActivity<string> SampleUsingParentId { get; set; }

  /// <summary>Gets or sets the callback that is used to decide if creating `System.Diagnostics.Activity` objects with a specific data state is allowed.</summary>
  /// <returns>A sample activity instance.</returns>
  public SampleActivity<ActivityContext> Sample { get; set; }

  /// <summary>Construct a new activity listener object to start listening to the activity events.</summary>
  public ActivityListener();

  /// <summary>Call `RefreshSources()`.</summary>
  public void RefreshSources();

  /// <summary>Unregisters this activity listener object from listening to activity events.</summary>
  public void Dispose();
}

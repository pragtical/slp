using System.Diagnostics;

/// <summary>Provides APIs to create and start `System.Diagnostics.Activity` objects and to register `System.Diagnostics.ActivityListener` objects to listen to the `System.Diagnostics.Activity` events.</summary>
public class ActivitySource {

  /// <summary>Returns the activity source name.</summary>
  /// <returns>A string that represents the activity source name.</returns>
  public string Name { get; }

  /// <summary>Returns the activity source version.</summary>
  /// <returns>A string that represents the activity source version.</returns>
  public string Version { get; }

  /// <summary>Access the `object` property `ActivitySource.Scope`.</summary>
  public object Scope { get; }

  /// <summary>Gets the telemetry schema URL associated with the ActivitySource.</summary>
  public string TelemetrySchemaUrl { get; }

  /// <summary>Gets the tags associated with the ActivitySource.</summary>
  public IEnumerable<KeyValuePair<string,object>> Tags { get; }

  /// <summary>Initializes a new instance of `System.Diagnostics.ActivitySource` with the specified input name.</summary>
  /// <param name="name">The name of the ActivitySource object</param>
  public ActivitySource(string name);

  /// <summary>Constructs an activity source object with the specified `name`.</summary>
  /// <param name="name">The name of the activity source object.</param>
  /// <param name="version">The version of the component publishing the tracing info.</param>
  public ActivitySource(string name, string version = "");

  /// <summary>Initializes a new instance of `System.Diagnostics.ActivitySource` with the specified input name.</summary>
  /// <param name="name">The name of the ActivitySource object.</param>
  /// <param name="version">The version of the component publishing the tracing info.</param>
  /// <param name="tags">The optional ActivitySource tags.</param>
  public ActivitySource(string name, string version = "", IEnumerable<KeyValuePair<string,object>> tags = default);

  /// <summary>Initializes a new instance of `System.Diagnostics.ActivitySource` using the `System.Diagnostics.ActivitySourceOptions`.</summary>
  /// <param name="options">The `System.Diagnostics.ActivitySourceOptions` object to use for initializing the ActivitySource object.</param>
  public ActivitySource(ActivitySourceOptions options);

  /// <summary>Checks if there are any listeners for this activity source.</summary>
  /// <returns>`true` if there is a listener registered for this activity source; otherwise, `false`.</returns>
  public bool HasListeners();

  /// <summary>Creates a new `System.Diagnostics.Activity` object if there is any listener to the Activity, returns `null` otherwise.</summary>
  /// <param name="name">The operation name of the Activity</param>
  /// <param name="kind">The `System.Diagnostics.ActivityKind`</param>
  /// <returns>The created `System.Diagnostics.Activity` object or `null` if there are no listeners.</returns>
  public Activity CreateActivity(string name, ActivityKind kind);

  /// <summary>Creates a new `System.Diagnostics.Activity` object if there is any listener to the Activity, returns `null` otherwise. If the Activity object is created, it will not automatically start. Callers will need to call `System.Diagnostics.Activity.Start` to start it.</summary>
  /// <param name="name">The operation name of the Activity.</param>
  /// <param name="kind">The `System.Diagnostics.ActivityKind`</param>
  /// <param name="parentContext">The parent `System.Diagnostics.ActivityContext` object to initialize the created Activity object with.</param>
  /// <param name="tags">The optional tags list to initialize the created Activity object with.</param>
  /// <param name="links">The optional `System.Diagnostics.ActivityLink` list to initialize the created Activity object with.</param>
  /// <param name="idFormat">The default Id format to use.</param>
  /// <returns>The created `System.Diagnostics.Activity` object or `null` if there are no listeners.</returns>
  public Activity CreateActivity(string name, ActivityKind kind, ActivityContext parentContext, IEnumerable<KeyValuePair<string,object>> tags = default, IEnumerable<ActivityLink> links = default, ActivityIdFormat idFormat = 0);

  /// <summary>Creates a new `System.Diagnostics.Activity` object if there is any listener to the Activity, returns `null` otherwise.</summary>
  /// <param name="name">The operation name of the Activity.</param>
  /// <param name="kind">The `System.Diagnostics.ActivityKind`</param>
  /// <param name="parentId">The parent Id to initialize the created Activity object with.</param>
  /// <param name="tags">The optional tags list to initialize the created Activity object with.</param>
  /// <param name="links">The optional `System.Diagnostics.ActivityLink` list to initialize the created Activity object with.</param>
  /// <param name="idFormat">The default Id format to use.</param>
  /// <returns>The created `System.Diagnostics.Activity` object or `null` if there are no listeners.</returns>
  public Activity CreateActivity(string name, ActivityKind kind, string parentId, IEnumerable<KeyValuePair<string,object>> tags = default, IEnumerable<ActivityLink> links = default, ActivityIdFormat idFormat = 0);

  /// <summary>Creates and starts a new activity if there are active listeners for it, using the specified name and activity kind.</summary>
  /// <param name="name">The operation name of the activity.</param>
  /// <param name="kind">The activity kind.</param>
  /// <returns>The created activity object, if it had active listeners, or `null` if it has no event listeners.</returns>
  public Activity StartActivity(string name = "", ActivityKind kind = 0);

  /// <summary>Creates and starts a new activity if there are active listeners for it, using the specified name, activity kind, parent activity context, tags, optional activity link and optional start time.</summary>
  /// <param name="name">The operation name of the activity.</param>
  /// <param name="kind">The activity kind.</param>
  /// <param name="parentContext">The parent `System.Diagnostics.ActivityContext` object to initialize the created activity object with.</param>
  /// <param name="tags">The optional tags list to initialize the created activity object with.</param>
  /// <param name="links">The optional `System.Diagnostics.ActivityLink` list to initialize the created activity object with.</param>
  /// <param name="startTime">The optional start timestamp to set on the created activity object.</param>
  /// <returns>The created activity object, if it had active listeners, or `null` if it has no event listeners.</returns>
  public Activity StartActivity(string name, ActivityKind kind, ActivityContext parentContext, IEnumerable<KeyValuePair<string,object>> tags = default, IEnumerable<ActivityLink> links = default, DateTimeOffset startTime = default);

  /// <summary>Creates and starts a new activity if there are active listeners for it, using the specified name, activity kind, parent Id, tags, optional activity links and optional start time.</summary>
  /// <param name="name">The operation name of the activity.</param>
  /// <param name="kind">The activity kind.</param>
  /// <param name="parentId">The parent Id to initialize the created activity object with.</param>
  /// <param name="tags">The optional tags list to initialize the created activity object with.</param>
  /// <param name="links">The optional `System.Diagnostics.ActivityLink` list to initialize the created activity object with.</param>
  /// <param name="startTime">The optional start timestamp to set on the created activity object.</param>
  /// <returns>The created activity object, if it had active listeners, or `null` if it has no event listeners.</returns>
  public Activity StartActivity(string name, ActivityKind kind, string parentId, IEnumerable<KeyValuePair<string,object>> tags = default, IEnumerable<ActivityLink> links = default, DateTimeOffset startTime = default);

  /// <summary>Creates and starts a new `System.Diagnostics.Activity` object if there is any listener to the Activity events, returns `null` otherwise.</summary>
  /// <param name="kind">The `System.Diagnostics.ActivityKind`</param>
  /// <param name="parentContext">The parent `System.Diagnostics.ActivityContext` object to initialize the created Activity object with.</param>
  /// <param name="tags">The optional tags list to initialize the created Activity object with.</param>
  /// <param name="links">The optional `System.Diagnostics.ActivityLink` list to initialize the created Activity object with.</param>
  /// <param name="startTime">The optional start timestamp to set on the created Activity object.</param>
  /// <param name="name">The operation name of the Activity.</param>
  /// <returns>The created `System.Diagnostics.Activity` object or `null` if there are no listeners.</returns>
  public Activity StartActivity(ActivityKind kind, ActivityContext parentContext = default, IEnumerable<KeyValuePair<string,object>> tags = default, IEnumerable<ActivityLink> links = default, DateTimeOffset startTime = default, string name = "");

  /// <summary>Adds a listener to the activity starting and stopping events.</summary>
  /// <param name="listener">The activity listener object to use for listening to the activity events.</param>
  public static void AddActivityListener(ActivityListener listener);

  /// <summary>Disposes the activity source object, removes the current instance from the global list, and empties the listeners list.</summary>
  public void Dispose();
}

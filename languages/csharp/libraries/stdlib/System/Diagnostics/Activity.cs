using System.Diagnostics;

/// <summary>Represents an operation with context to be used for logging.</summary>
public class Activity {

  /// <summary>Gets or sets the flags (defined by the W3C ID specification) associated with the activity.</summary>
  /// <returns>the flags associated with the activity.</returns>
  public ActivityTraceFlags ActivityTraceFlags { get; set; }

  /// <summary>Gets a collection of key/value pairs that represents information that is passed to children of this `System.Diagnostics.Activity`.</summary>
  /// <returns>Information that's passed to children of this `System.Diagnostics.Activity`.</returns>
  public IEnumerable<KeyValuePair<string,string>> Baggage { get; }

  /// <summary>Gets or sets the current operation (`System.Diagnostics.Activity`) for the current thread. This flows across async calls.</summary>
  /// <returns>The current operation for the current thread.</returns>
  public static Activity Current { get; set; }

  /// <summary>Gets or sets the default ID format for the `System.Diagnostics.Activity`.</summary>
  public static ActivityIdFormat DefaultIdFormat { get; set; }

  /// <summary>Gets the duration of the operation.</summary>
  /// <returns>The delta between `System.Diagnostics.Activity.StartTimeUtc` and the end time if the `System.Diagnostics.Activity` has ended (`System.Diagnostics.Activity.Stop` or `System.Diagnostics.Activity.SetEndTime(System.DateTime)` was called), or `System.TimeSpan.Zero` if the `System.Diagnostics.Activity` has not ended and `System.Diagnostics.Activity.SetEndTime(System.DateTime)` was not called.</returns>
  public TimeSpan Duration { get; }

  /// <summary>Gets or sets a value that detrmines if the `System.Diagnostics.Activity.DefaultIdFormat` is always used to define the default ID format.</summary>
  /// <returns>`true` to always use the `System.Diagnostics.Activity.DefaultIdFormat`; otherwise, `false`.</returns>
  public static bool ForceDefaultIdFormat { get; set; }

  /// <summary>Gets an identifier that is specific to a particular request.</summary>
  /// <returns>The activity ID.</returns>
  public string Id { get; }

  /// <summary>Gets a value that indicates whether the parent context was created from remote propagation.</summary>
  public bool HasRemoteParent { get; }

  /// <summary>Gets or sets a value that indicates whether this activity should be populated with all the propagation information, as well as all the other properties, such as links, tags, and events.</summary>
  /// <returns>`true` if the activity should be populated; `false` otherwise.</returns>
  public bool IsAllDataRequested { get; set; }

  /// <summary>Gets a value that indicates whether this `System.Diagnostics.Activity` object is stopped or not.</summary>
  public bool IsStopped { get; }

  /// <summary>Gets the format for the `System.Diagnostics.Activity.Id`.</summary>
  /// <returns>The format for the `System.Diagnostics.Activity.Id`.</returns>
  public ActivityIdFormat IdFormat { get; }

  /// <summary>Gets the relationship between the activity, its parents, and its children in a trace.</summary>
  /// <returns>One of the enumeration values that indicate relationship between the activity, its parents, and its children in a trace.</returns>
  public ActivityKind Kind { get; }

  /// <summary>Gets the operation name.</summary>
  /// <returns>The name of the operation.</returns>
  public string OperationName { get; }

  /// <summary>Gets or sets the display name of the activity.</summary>
  /// <returns>A string that represents the activity display name.</returns>
  public string DisplayName { get; set; }

  /// <summary>Gets the activity source associated with this activity.</summary>
  public ActivitySource Source { get; }

  /// <summary>Gets the parent `System.Diagnostics.Activity` that created this activity.</summary>
  /// <returns>The parent of this `System.Diagnostics.Activity`, if it is from the same process, or `null` if this instance has no parent (it is a root activity) or if the parent is from outside the process.</returns>
  public Activity Parent { get; }

  /// <summary>Gets the ID of this activity's parent.</summary>
  /// <returns>The parent ID, if one exists, or `null` if it does not.</returns>
  public string ParentId { get; }

  /// <summary>Gets the parent's `System.Diagnostics.Activity.SpanId`.</summary>
  /// <returns>The parent's `System.Diagnostics.Activity.SpanId`.</returns>
  public ActivitySpanId ParentSpanId { get; }

  /// <summary>Access the `bool` property `Activity.HasRandomizedTraceId`.</summary>
  public bool HasRandomizedTraceId { get; }

  /// <summary>Gets a value that indicates whether the W3CIdFlags.Recorded flag is set.</summary>
  /// <returns>`true` if the W3CIdFlags.Recorded flag is set; otherwise, `false`.</returns>
  public bool Recorded { get; }

  /// <summary>Gets the root ID of this `System.Diagnostics.Activity`.</summary>
  /// <returns>The root ID, or `null` if the current instance has neither `System.Diagnostics.Activity.ParentId` nor `System.Diagnostics.Activity.Id`.</returns>
  public string RootId { get; }

  /// <summary>Gets the SPAN part of the `System.Diagnostics.Activity.Id`.</summary>
  /// <returns>The ID for the SPAN part of `System.Diagnostics.Activity.Id`, if the `System.Diagnostics.Activity` has the W3C format; otherwise, a zero `SpanId`.</returns>
  public ActivitySpanId SpanId { get; }

  /// <summary>Gets the time when the operation started.</summary>
  /// <returns>The UTC time that the operation started.</returns>
  public DateTime StartTimeUtc { get; }

  /// <summary>Gets status code of the current activity object.</summary>
  public ActivityStatusCode Status { get; }

  /// <summary>Gets the status description of the current activity object.</summary>
  public string StatusDescription { get; }

  /// <summary>Gets a collection of key/value pairs that represent information that will be logged along with the `System.Diagnostics.Activity` to the logging system.</summary>
  /// <returns>Information that will be logged along with the `System.Diagnostics.Activity` to the logging system.</returns>
  public IEnumerable<KeyValuePair<string,string>> Tags { get; }

  /// <summary>Gets the list of tags that represent information to log along with the activity. This information is not passed on to the children of this activity.</summary>
  /// <returns>A key-value pair enumeration of tags and objects.</returns>
  public IEnumerable<KeyValuePair<string,object>> TagObjects { get; }

  /// <summary>Gets the list of all the activity events attached to this activity.</summary>
  /// <returns>An enumeration of activity events attached to this activity. If the activity has no events, returns an empty enumeration.</returns>
  public IEnumerable<ActivityEvent> Events { get; }

  /// <summary>Gets the list of all the activity links attached to this activity.</summary>
  /// <returns>An enumeration of activity links attached to this activity. If the activity has no links, returns an empty enumeration.</returns>
  public IEnumerable<ActivityLink> Links { get; }

  /// <summary>Gets the TraceId part of the `System.Diagnostics.Activity.Id`.</summary>
  /// <returns>The ID for the TraceId part of the `System.Diagnostics.Activity.Id`, if the ID has the W3C format; otherwise, a zero TraceId.</returns>
  public ActivityTraceId TraceId { get; }

  /// <summary>Gets or sets the W3C `tracestate` header.</summary>
  /// <returns>The W3C `tracestate` header.</returns>
  public string TraceStateString { get; set; }

  /// <summary>When starting an Activity which does not have a parent context, the Trace Id will automatically be generated using random numbers. TraceIdGenerator can be used to override the runtime's default Trace Id generation algorithm.</summary>
  public static Func<ActivityTraceId> TraceIdGenerator { get; set; }

  /// <summary>Gets the context of the activity. Context becomes valid only if the activity has been started.</summary>
  /// <returns>The context of the activity, if the activity has been started; otherwise, returns the default context.</returns>
  public ActivityContext Context { get; }

  /// <summary>Occurs when the `System.Diagnostics.Activity.Current` value changes.</summary>
  public static event EventHandler<ActivityChangedEventArgs> CurrentChanged;

  /// <summary>Initializes a new instance of the `System.Diagnostics.Activity` class.</summary>
  /// <param name="operationName">The name of the operation.</param>
  public Activity(string operationName);

  /// <summary>Updates the `System.Diagnostics.Activity` to have a new baggage item with the specified key and value.</summary>
  /// <param name="key">The baggage key.</param>
  /// <param name="value">The baggage value.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity AddBaggage(string key, string value);

  /// <summary>Adds the specified activity event to the events list.</summary>
  /// <param name="e">The activity event to add.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity AddEvent(ActivityEvent e);

  /// <summary>Add an `System.Diagnostics.ActivityEvent` object containing the exception information to the `System.Diagnostics.Activity.Events` list.</summary>
  /// <param name="exception">The exception to add to the attached events list.</param>
  /// <param name="tags">The tags to add to the exception event.</param>
  /// <param name="timestamp">The timestamp to add to the exception event.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity AddException(Exception exception, in TagList tags = default, DateTimeOffset timestamp = default);

  /// <summary>Adds an `System.Diagnostics.ActivityLink` to the `System.Diagnostics.Activity.Links` list.</summary>
  /// <param name="link">The `System.Diagnostics.ActivityLink` to add.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity AddLink(ActivityLink link);

  /// <summary>Updates the `System.Diagnostics.Activity` to have a new tag with the provided `key` and `value`.</summary>
  /// <param name="key">The tag key.</param>
  /// <param name="value">The tag value.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity AddTag(string key, string value);

  /// <summary>Updates the activity to have a tag with an additional `key` and `value`.</summary>
  /// <param name="key">The tag key name.</param>
  /// <param name="value">The tag value mapped to the input key.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity AddTag(string key, object value);

  /// <summary>Adds or update the activity tag with the input key and value.</summary>
  /// <param name="key">The tag key name.</param>
  /// <param name="value">The tag value mapped to the input key.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity SetTag(string key, object value);

  /// <summary>Add or update the Activity baggage with the input key and value. If the input value is `null` - if the collection has any baggage with the same key, then this baggage will get removed from the collection. - otherwise, nothing will happen and the collection will not change. If the input value is not `null` - if the collection has any baggage with the same key, then the value mapped to this key will get updated with the new input value. - otherwise, the key and value will get added as a new baggage to the collection. Baggage item will be updated/removed only if it was originaly added to the current activity. Items inherited from the parents will not be changed/removed, new item would be added to current activity baggage instead.</summary>
  /// <param name="key">The baggage key name</param>
  /// <param name="value">The baggage value mapped to the input key</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity SetBaggage(string key, string value);

  /// <summary>Returns the value of a key-value pair added to the activity with `System.Diagnostics.Activity.AddBaggage(System.String,System.String)`.</summary>
  /// <param name="key">The baggage key.</param>
  /// <returns>The value of the key-value-pair item if it exists, or `null` if it does not exist.</returns>
  public string GetBaggageItem(string key);

  /// <summary>Returns the value of the Activity tag mapped to the input key. Returns `null` if that key does not exist.</summary>
  /// <param name="key">The tag key string.</param>
  /// <returns>The tag value mapped to the input key.</returns>
  public object GetTagItem(string key);

  /// <summary>Updates the `System.Diagnostics.Activity` to set its `System.Diagnostics.Activity.Duration` as the difference between `System.Diagnostics.Activity.StartTimeUtc` and the specified stop time.</summary>
  /// <param name="endTimeUtc">The UTC stop time.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity SetEndTime(DateTime endTimeUtc);

  /// <summary>Sets the ID format on this `System.Diagnostics.Activity` before it is started.</summary>
  /// <param name="format">One of the enumeration values that specifies the format of the `System.Diagnostics.Activity.Id` property.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity SetIdFormat(ActivityIdFormat format);

  /// <summary>Sets the parent ID using the W3C convention of a TraceId and a SpanId.</summary>
  /// <param name="traceId">The parent activity's TraceId.</param>
  /// <param name="spanId">The parent activity's SpanId.</param>
  /// <param name="activityTraceFlags">One of the enumeration values that specifies flags defined by the W3C standard that are associated with an activity.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity SetParentId(ActivityTraceId traceId, ActivitySpanId spanId, ActivityTraceFlags activityTraceFlags = 0);

  /// <summary>Updates this `System.Diagnostics.Activity` to indicate that the `System.Diagnostics.Activity` with an ID of `parentId` caused this `System.Diagnostics.Activity`.</summary>
  /// <param name="parentId">The ID of the parent operation.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity SetParentId(string parentId);

  /// <summary>Sets the start time of this `System.Diagnostics.Activity`.</summary>
  /// <param name="startTimeUtc">The `System.Diagnostics.Activity` start time in UTC.</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity SetStartTime(DateTime startTimeUtc);

  /// <summary>Sets the status code and description on the current activity object.</summary>
  /// <param name="code">The status code</param>
  /// <param name="description">The error status description</param>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity SetStatus(ActivityStatusCode code, string description = default);

  /// <summary>Starts the activity.</summary>
  /// <returns>`this` for convenient chaining.</returns>
  public Activity Start();

  /// <summary>Stops the activity.</summary>
  public void Stop();

  /// <summary>Stops the activity if it is already started and notifies any event listeners. Nothing will happen otherwise.</summary>
  public void Dispose();

  /// <summary>Attaches any custom object to this activity. If the specified `propertyName` was previously associated with another object, the property will be updated to be associated with the new `propertyValue` instead. It is recommended to use a unique property name to avoid conflicts with anyone using the same value.</summary>
  /// <param name="propertyName">The name to associate the value with.</param>
  /// <param name="propertyValue">The object to attach and map to the property name.</param>
  public void SetCustomProperty(string propertyName, object propertyValue);

  /// <summary>Returns the object mapped to the specified property name.</summary>
  /// <param name="propertyName">The name associated to the object.</param>
  /// <returns>The object mapped to the property name, if one is found; otherwise, `null`.</returns>
  public object GetCustomProperty(string propertyName);

  /// <summary>Enumerates the tags attached to this Activity object.</summary>
  /// <returns>`System.Diagnostics.Activity.Enumerator`.</returns>
  public Enumerator<KeyValuePair<string,object>> EnumerateTagObjects();

  /// <summary>Enumerates the `System.Diagnostics.ActivityEvent` objects attached to this Activity object.</summary>
  /// <returns>`System.Diagnostics.Activity.Enumerator`.</returns>
  public Enumerator<ActivityEvent> EnumerateEvents();

  /// <summary>Enumerates the `System.Diagnostics.ActivityLink` objects attached to this Activity object.</summary>
  /// <returns>`System.Diagnostics.Activity.Enumerator`.</returns>
  public Enumerator<ActivityLink> EnumerateLinks();

  /// <summary>Enumerates the data stored on an `System.Diagnostics.Activity` object.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    public T Current { get; }

    /// <summary>Returns an enumerator that iterates through the data stored on an Activity object.</summary>
    /// <returns>`System.Diagnostics.Activity.Enumerator`.</returns>
    public Enumerator<T> GetEnumerator();

    /// <summary>Advances the enumerator to the next element of the data.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}

using System.Diagnostics;

/// <summary>Encapsulates all the information that is sent to the activity listener, to make decisions about the creation of the activity instance, as well as its state. The possible generic type parameters are `System.Diagnostics.ActivityContext` or `System.String`.</summary>
public struct ActivityCreationOptions<T> {

  /// <summary>Gets the activity source that creates the activity.</summary>
  /// <returns>An activity source object.</returns>
  public ActivitySource Source { get; }

  /// <summary>Gets the name to use as OperationName of the activity that will get created.</summary>
  /// <returns>A string representing the activity name.</returns>
  public string Name { get; }

  /// <summary>Gets the activity kind that the activity will be created with.</summary>
  /// <returns>One of the enumeration values that represent an activity kind.</returns>
  public ActivityKind Kind { get; }

  /// <summary>Gets the parent context or parent Id that the activity will get created with.</summary>
  /// <returns>The parent of the activity, represented either as a `System.String` or as an `System.Diagnostics.ActivityContext`.</returns>
  public T Parent { get; }

  /// <summary>Gets the tags that the activity will be created with.</summary>
  /// <returns>A key-value pair enumeration of tags associated with the activity.</returns>
  public IEnumerable<KeyValuePair<string,object>> Tags { get; }

  /// <summary>Gets the enumeration of activity links that the activity will be created with.</summary>
  /// <returns>An enumeration of activity links.</returns>
  public IEnumerable<ActivityLink> Links { get; }

  /// <summary>Gets the collection that is used to add more tags during the sampling process. The added tags are also added to the created Activity if it is decided that it should be created by the `System.Diagnostics.ActivityListener` callbacks.</summary>
  /// <returns>The Activity tags collection.</returns>
  public ActivityTagsCollection SamplingTags { get; }

  /// <summary>Gets the trace Id to use in the Activity object if it is decided that it should be created by `System.Diagnostics.ActivityListener` callbacks.</summary>
  /// <returns>The trace Id.</returns>
  public ActivityTraceId TraceId { get; }

  /// <summary>Gets or initializes the trace state to use when creating the Activity.</summary>
  public string TraceState { get; set; }
}

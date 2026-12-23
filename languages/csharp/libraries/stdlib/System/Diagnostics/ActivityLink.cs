using System.Diagnostics;

/// <summary>Activities may be linked to zero or more activity context instances that are causally related. Activity links can point to activity contexts inside a single trace or across different traces. Activity links can be used to represent batched operations where an activity was initiated by multiple initiating activities, each representing a single incoming item being processed in the batch.</summary>
public struct ActivityLink {

  /// <summary>Retrieves the activity context inside this activity link.</summary>
  public ActivityContext Context { get; }

  /// <summary>Retrieves the key-value pair enumeration of tags attached to the activity context.</summary>
  /// <returns>An enumeration of tags attached to the activity context.</returns>
  public IEnumerable<KeyValuePair<string,object>> Tags { get; }

  /// <summary>Constructs a new activity link, which can be linked to an activity.</summary>
  /// <param name="context">The trace activity context.</param>
  /// <param name="tags">The key-value pair list of tags associated to the activity context.</param>
  public ActivityLink(ActivityContext context, ActivityTagsCollection tags = default);

  /// <summary>Indicates whether the current activity link is equal to another object.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the current activity link is equal to `obj`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current activity link is equal to another activity link.</summary>
  /// <param name="value">The activity link to compare.</param>
  /// <returns>`true` if the current activity link is equal to `value`; otherwise, `false`.</returns>
  public bool Equals(ActivityLink value);

  /// <summary>Provides a hash function for the current `ActivityLink` that's suitable for hashing algorithms and data structures, such as hash tables.</summary>
  /// <returns>A hash code for the current `ActivityLink`.</returns>
  public int GetHashCode();

  /// <summary>Enumerate the tags attached to this `System.Diagnostics.ActivityLink` object.</summary>
  /// <returns>`System.Diagnostics.Activity.Enumerator`.</returns>
  public Enumerator<KeyValuePair<string,object>> EnumerateTagObjects();
}

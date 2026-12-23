using System.Diagnostics;

/// <summary>Enumeration values used by `System.Diagnostics.ActivityListener` to indicate the amount of data to collect for the related `System.Diagnostics.Activity`. Requesting more data causes a greater performance overhead.</summary>
public enum ActivitySamplingResult {

  /// <summary>The activity object does not need to be created.</summary>
  None,

  /// <summary>The activity object needs to be created. It will have a Name, a Source, an Id and Baggage. Other properties are unnecessary and will be ignored by this listener.</summary>
  PropagationData,

  /// <summary>The activity object should be populated with all the propagation information and also all other properties such as Links, Tags, and Events. Using this value causes `System.Diagnostics.Activity.IsAllDataRequested` to return `true`.</summary>
  AllData,

  /// <summary>The activity object should be populated the same as the `System.Diagnostics.ActivitySamplingResult.AllData` case. Additionally, Activity.Recorded is set to `true`. For activities using the W3C trace ids, this sets a flag bit in the ID that will be propagated downstream requesting that the trace is recorded everywhere.</summary>
  AllDataAndRecorded,
}

using System.Diagnostics.Metrics;

/// <summary>Base class of all metrics instrument classes</summary>
public class Instrument {

  /// <summary>Gets the instrument description.</summary>
  public string Description { get; }

  /// <summary>Gets a value that indicates if there are any listeners for this instrument.</summary>
  public bool Enabled { get; }

  /// <summary>Gets a value that indicates whether the instrument is an observable instrument.</summary>
  public bool IsObservable { get; }

  /// <summary>Gets the Meter that created the instrument.</summary>
  public Meter Meter { get; }

  /// <summary>Gets the instrument name.</summary>
  public string Name { get; }

  /// <summary>Gets the instrument unit of measurements.</summary>
  public string Unit { get; }

  /// <summary>Returns the tags associated with the instrument.</summary>
  public IEnumerable<KeyValuePair<string,object>> Tags { get; }
}

using System.Net;

/// <summary>Use `TxtRecord` from `System.Net.TxtRecord`.</summary>
public struct TxtRecord {

  /// <summary>Access the `TimeSpan` property `TxtRecord.Ttl`.</summary>
  public TimeSpan Ttl { get; }

  /// <summary>Access the `IReadOnlyList&lt;string&gt;` property `TxtRecord.Values`.</summary>
  public IReadOnlyList<string> Values { get; }
}

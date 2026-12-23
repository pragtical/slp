using System.Net;

/// <summary>Use `MxRecord` from `System.Net.MxRecord`.</summary>
public struct MxRecord {

  /// <summary>Access the `string` property `MxRecord.Exchange`.</summary>
  public string Exchange { get; }

  /// <summary>Access the `ushort` property `MxRecord.Preference`.</summary>
  public ushort Preference { get; }

  /// <summary>Access the `TimeSpan` property `MxRecord.Ttl`.</summary>
  public TimeSpan Ttl { get; }
}

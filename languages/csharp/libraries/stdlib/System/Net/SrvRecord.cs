using System.Net;

/// <summary>Use `SrvRecord` from `System.Net.SrvRecord`.</summary>
public struct SrvRecord {

  /// <summary>Access the `IReadOnlyList&lt;AddressRecord&gt;` property `SrvRecord.Addresses`.</summary>
  public IReadOnlyList<AddressRecord> Addresses { get; }

  /// <summary>Access the `ushort` property `SrvRecord.Port`.</summary>
  public ushort Port { get; }

  /// <summary>Access the `ushort` property `SrvRecord.Priority`.</summary>
  public ushort Priority { get; }

  /// <summary>Access the `string` property `SrvRecord.Target`.</summary>
  public string Target { get; }

  /// <summary>Access the `TimeSpan` property `SrvRecord.Ttl`.</summary>
  public TimeSpan Ttl { get; }

  /// <summary>Access the `ushort` property `SrvRecord.Weight`.</summary>
  public ushort Weight { get; }
}

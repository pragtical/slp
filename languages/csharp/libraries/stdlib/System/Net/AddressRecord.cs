using System.Net;

/// <summary>Use `AddressRecord` from `System.Net.AddressRecord`.</summary>
public struct AddressRecord {

  /// <summary>Access the `IPAddress` property `AddressRecord.Address`.</summary>
  public IPAddress Address { get; }

  /// <summary>Access the `TimeSpan` property `AddressRecord.Ttl`.</summary>
  public TimeSpan Ttl { get; }
}

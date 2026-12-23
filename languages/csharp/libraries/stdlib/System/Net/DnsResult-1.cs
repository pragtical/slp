using System.Net;

/// <summary>Use `DnsResult` from `System.Net.DnsResult`1`.</summary>
public struct DnsResult<T> {

  /// <summary>Access the `TimeSpan` property `DnsResult.NegativeCacheTtl`.</summary>
  public TimeSpan NegativeCacheTtl { get; }

  /// <summary>Access the `IReadOnlyList&lt;T&gt;` property `DnsResult.Records`.</summary>
  public IReadOnlyList<T> Records { get; }

  /// <summary>Access the `DnsResponseCode` property `DnsResult.ResponseCode`.</summary>
  public DnsResponseCode ResponseCode { get; }
}

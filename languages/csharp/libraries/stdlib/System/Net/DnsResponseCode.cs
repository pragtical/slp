using System.Net;

/// <summary>Use `DnsResponseCode` from `System.Net.DnsResponseCode`.</summary>
public enum DnsResponseCode {

  /// <summary>Read `DnsResponseCode.NoError` as a `DnsResponseCode` value.</summary>
  NoError,

  /// <summary>Read `DnsResponseCode.FormatError` as a `DnsResponseCode` value.</summary>
  FormatError,

  /// <summary>Read `DnsResponseCode.ServerFailure` as a `DnsResponseCode` value.</summary>
  ServerFailure,

  /// <summary>Read `DnsResponseCode.NxDomain` as a `DnsResponseCode` value.</summary>
  NxDomain,

  /// <summary>Read `DnsResponseCode.NotImplemented` as a `DnsResponseCode` value.</summary>
  NotImplemented,

  /// <summary>Read `DnsResponseCode.Refused` as a `DnsResponseCode` value.</summary>
  Refused,
}

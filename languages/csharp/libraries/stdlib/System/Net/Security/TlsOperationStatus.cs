using System.Net.Security;

/// <summary>Use `TlsOperationStatus` from `System.Net.Security.TlsOperationStatus`.</summary>
public enum TlsOperationStatus {

  /// <summary>Read `TlsOperationStatus.Complete` as a `TlsOperationStatus` value.</summary>
  Complete,

  /// <summary>Read `TlsOperationStatus.DestinationTooSmall` as a `TlsOperationStatus` value.</summary>
  DestinationTooSmall,

  /// <summary>Read `TlsOperationStatus.NeedMoreData` as a `TlsOperationStatus` value.</summary>
  NeedMoreData,

  /// <summary>Read `TlsOperationStatus.Closed` as a `TlsOperationStatus` value.</summary>
  Closed,

  /// <summary>Read `TlsOperationStatus.CertificateRequested` as a `TlsOperationStatus` value.</summary>
  CertificateRequested,

  /// <summary>Read `TlsOperationStatus.NeedsCertificateValidation` as a `TlsOperationStatus` value.</summary>
  NeedsCertificateValidation,

  /// <summary>Read `TlsOperationStatus.NeedsTlsContext` as a `TlsOperationStatus` value.</summary>
  NeedsTlsContext,
}

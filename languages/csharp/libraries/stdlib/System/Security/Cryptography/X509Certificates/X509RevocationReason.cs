using System.Security.Cryptography.X509Certificates;

/// <summary>Specifies the reason a certificate was revoked.</summary>
public enum X509RevocationReason {

  /// <summary>Revocation occurred for a reason that has no more specific value.</summary>
  Unspecified,

  /// <summary>The private key, or another validated portion of an end-entity certificate, is suspected to have been compromised.</summary>
  KeyCompromise,

  /// <summary>The private key, or another validated portion of a Certificate Authority (CA) certificate, is suspected to have been compromised.</summary>
  CACompromise,

  /// <summary>The subject's name, or other validated information in the certificate, has changed without anything being compromised.</summary>
  AffiliationChanged,

  /// <summary>The certificate has been superseded, but without anything being compromised.</summary>
  Superseded,

  /// <summary>The certificate is no longer needed, but nothing is suspected to be compromised.</summary>
  CessationOfOperation,

  /// <summary>The certificate is temporarily suspended, and may either return to service or become permanently revoked in the future.</summary>
  CertificateHold,

  /// <summary>The certificate was revoked with `System.Security.Cryptography.X509Certificates.X509RevocationReason.CertificateHold` on a base Certificate Revocation List (CRL) and is being returned to service on a delta CRL.</summary>
  RemoveFromCrl,

  /// <summary>A privilege contained within the certificate has been withdrawn.</summary>
  PrivilegeWithdrawn,

  /// <summary>It is known, or suspected, that aspects of the Attribute Authority (AA) validated in the attribute certificate have been compromised.</summary>
  AACompromise,

  /// <summary>The certificate key uses a weak cryptographic algorithm, or the key is too short, or the key was generated in an unsafe manner.</summary>
  WeakAlgorithmOrKey,
}

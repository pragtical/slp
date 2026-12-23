using System.Security.Cryptography.X509Certificates;

/// <summary>Specifies conditions under which verification of certificates in the X509 chain should be conducted.</summary>
public enum X509VerificationFlags {

  /// <summary>No flags pertaining to verification are included.</summary>
  NoFlag,

  /// <summary>Ignore certificates in the chain that are not valid either because they have expired or they are not yet in effect when determining certificate validity.</summary>
  IgnoreNotTimeValid,

  /// <summary>Ignore that the certificate trust list (CTL) is not valid, for reasons such as the CTL has expired, when determining certificate verification.</summary>
  IgnoreCtlNotTimeValid,

  /// <summary>Ignore that the CA (certificate authority) certificate and the issued certificate have validity periods that are not nested when verifying the certificate. For example, the CA cert can be valid from January 1 to December 1 and the issued certificate from January 2 to December 2, which would mean the validity periods are not nested.</summary>
  IgnoreNotTimeNested,

  /// <summary>Ignore that the basic constraints are not valid when determining certificate verification.</summary>
  IgnoreInvalidBasicConstraints,

  /// <summary>Ignore that the chain cannot be verified due to an unknown certificate authority (CA) or partial chains.</summary>
  AllowUnknownCertificateAuthority,

  /// <summary>Ignore that the certificate was not issued for the current use when determining certificate verification.</summary>
  IgnoreWrongUsage,

  /// <summary>Ignore that the certificate has an invalid name when determining certificate verification.</summary>
  IgnoreInvalidName,

  /// <summary>Ignore that the certificate has invalid policy when determining certificate verification.</summary>
  IgnoreInvalidPolicy,

  /// <summary>Ignore that the end certificate (the user certificate) revocation is unknown when determining certificate verification.</summary>
  IgnoreEndRevocationUnknown,

  /// <summary>Ignore that the certificate trust list (CTL) signer revocation is unknown when determining certificate verification.</summary>
  IgnoreCtlSignerRevocationUnknown,

  /// <summary>Ignore that the certificate authority revocation is unknown when determining certificate verification.</summary>
  IgnoreCertificateAuthorityRevocationUnknown,

  /// <summary>Ignore that the root revocation is unknown when determining certificate verification.</summary>
  IgnoreRootRevocationUnknown,

  /// <summary>All flags pertaining to verification are included.</summary>
  AllFlags,
}

using System.Security.Cryptography.X509Certificates;

/// <summary>Defines the status of an X509 chain.</summary>
public enum X509ChainStatusFlags {

  /// <summary>Specifies that the X509 chain has no errors.</summary>
  NoError,

  /// <summary>Specifies that the X509 chain is not valid due to an invalid time value, such as a value that indicates an expired certificate.</summary>
  NotTimeValid,

  /// <summary>Deprecated. Specifies that the CA (certificate authority) certificate and the issued certificate have validity periods that are not nested. For example, the CA cert can be valid from January 1 to December 1 and the issued certificate from January 2 to December 2, which would mean the validity periods are not nested.</summary>
  NotTimeNested,

  /// <summary>Specifies that the X509 chain is invalid due to a revoked certificate.</summary>
  Revoked,

  /// <summary>Specifies that the X509 chain is invalid due to an invalid certificate signature.</summary>
  NotSignatureValid,

  /// <summary>Specifies that the key usage is not valid.</summary>
  NotValidForUsage,

  /// <summary>Specifies that the X509 chain is invalid due to an untrusted root certificate.</summary>
  UntrustedRoot,

  /// <summary>Specifies that it is not possible to determine whether the certificate has been revoked. This can be due to the certificate revocation list (CRL) being offline or unavailable.</summary>
  RevocationStatusUnknown,

  /// <summary>Specifies that the X509 chain could not be built.</summary>
  Cyclic,

  /// <summary>Specifies that the X509 chain is invalid due to an invalid extension.</summary>
  InvalidExtension,

  /// <summary>Specifies that the X509 chain is invalid due to invalid policy constraints.</summary>
  InvalidPolicyConstraints,

  /// <summary>Specifies that the X509 chain is invalid due to invalid basic constraints.</summary>
  InvalidBasicConstraints,

  /// <summary>Specifies that the X509 chain is invalid due to invalid name constraints.</summary>
  InvalidNameConstraints,

  /// <summary>Specifies that the certificate does not have a supported name constraint or has a name constraint that is unsupported.</summary>
  HasNotSupportedNameConstraint,

  /// <summary>Specifies that the certificate has an undefined name constraint.</summary>
  HasNotDefinedNameConstraint,

  /// <summary>Specifies that the certificate has an impermissible name constraint.</summary>
  HasNotPermittedNameConstraint,

  /// <summary>Specifies that the X509 chain is invalid because a certificate has excluded a name constraint.</summary>
  HasExcludedNameConstraint,

  /// <summary>Specifies that the X509 chain could not be built up to the root certificate.</summary>
  PartialChain,

  /// <summary>Specifies that the certificate trust list (CTL) is not valid because of an invalid time value, such as one that indicates that the CTL has expired.</summary>
  CtlNotTimeValid,

  /// <summary>Specifies that the certificate trust list (CTL) contains an invalid signature.</summary>
  CtlNotSignatureValid,

  /// <summary>Specifies that the certificate trust list (CTL) is not valid for this use.</summary>
  CtlNotValidForUsage,

  /// <summary>Specifies that the certificate has not been strong signed. Typically, this indicates that the MD2 or MD5 hashing algorithms were used to create a hash of the certificate.</summary>
  HasWeakSignature,

  /// <summary>Specifies that the online certificate revocation list (CRL) the X509 chain relies on is currently offline.</summary>
  OfflineRevocation,

  /// <summary>Specifies that there is no certificate policy extension in the certificate. This error would occur if a group policy has specified that all certificates must have a certificate policy.</summary>
  NoIssuanceChainPolicy,

  /// <summary>Specifies that the certificate is explicitly distrusted.</summary>
  ExplicitDistrust,

  /// <summary>Specifies that the certificate does not support a critical extension.</summary>
  HasNotSupportedCriticalExtension,
}

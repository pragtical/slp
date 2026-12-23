using System.Security.Cryptography.X509Certificates;

/// <summary>Specifies options when loading a `System.Security.Cryptography.X509Certificates.CertificateRequest`.</summary>
public enum CertificateRequestLoadOptions {

  /// <summary>Load the certificate request with default options.</summary>
  Default,

  /// <summary>When loading the request, do not check if the embedded public key validates the request signature.</summary>
  SkipSignatureValidation,

  /// <summary>When loading the request, populate the `System.Security.Cryptography.X509Certificates.CertificateRequest.CertificateExtensions` collection based on the PKCS#9 Extension Request attribute (1.2.840.113549.1.9.14).</summary>
  UnsafeLoadCertificateExtensions,
}

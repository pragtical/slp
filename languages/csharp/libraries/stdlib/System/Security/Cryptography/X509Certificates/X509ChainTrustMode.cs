using System.Security.Cryptography.X509Certificates;

/// <summary>The mode determining the root trust for building the certificate chain.</summary>
public enum X509ChainTrustMode {

  /// <summary>Use the default (system) root trust.</summary>
  System,

  /// <summary>When this value is used, the `System.Security.Cryptography.X509Certificates.X509ChainPolicy.CustomTrustStore` will be used instead of the default root trust.</summary>
  CustomRootTrust,
}

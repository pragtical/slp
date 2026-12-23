using System.Security.Cryptography.X509Certificates;

/// <summary>Specifies the mode used to check for X509 certificate revocation.</summary>
public enum X509RevocationMode {

  /// <summary>Revocation checks should not be performed.</summary>
  NoCheck,

  /// <summary>Revocation checks that are not possible with cached revocation data should attempt to make live requests to update the cache.</summary>
  Online,

  /// <summary>Revocation checks can only be performed with cached revocation data.</summary>
  Offline,
}

using System.Security.Cryptography.X509Certificates;

/// <summary>Defines where and how to import the private key of an X.509 certificate.</summary>
public enum X509KeyStorageFlags {

  /// <summary>The default key set is used. The user key set is usually the default.</summary>
  DefaultKeySet,

  /// <summary>Private keys are stored in the current user store rather than the local computer store. This occurs even if the certificate specifies that the keys should go in the local computer store.</summary>
  UserKeySet,

  /// <summary>Private keys are stored in the local computer store rather than the current user store.</summary>
  MachineKeySet,

  /// <summary>Imported keys are marked as exportable.</summary>
  Exportable,

  /// <summary>Notify the user through a dialog box or other method that the key is accessed. The Cryptographic Service Provider (CSP) in use defines the precise behavior.</summary>
  UserProtected,

  /// <summary>The key associated with a PFX file is persisted when importing a certificate.</summary>
  PersistKeySet,

  /// <summary>The key associated with a PFX file is created in memory and not persisted on disk when importing a certificate.</summary>
  EphemeralKeySet,
}

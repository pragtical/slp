using System.Security.Cryptography.X509Certificates;

/// <summary>Represents a set of constraints to apply when loading PKCS#12/PFX contents.</summary>
public class Pkcs12LoaderLimits {

  /// <summary>Gets or sets a value indicating whether duplicate attributes are permitted.</summary>
  /// <returns>`true` to permit duplicate attributes; `false` to fail loading when duplicate attributes are found. The default is `false`.</returns>
  public bool AllowDuplicateAttributes { get; set; }

  /// <summary>Gets a shared reference to loader limits that indicate no filtering or restrictions of the contents should be applied before sending them to the underlying system loader.</summary>
  /// <returns>A shared reference to loader limits that indicate no filtering or restrictions of the contents should be applied before sending them to the underlying system loader.</returns>
  public static Pkcs12LoaderLimits DangerousNoLimits { get; }

  /// <summary>Gets a shared reference to the default loader limits.</summary>
  /// <returns>A shared reference to the default loader limits.</returns>
  public static Pkcs12LoaderLimits Defaults { get; }

  /// <summary>Gets or sets a value indicating whether to ignore encrypted authentication safes.</summary>
  /// <returns>`true` to skip over encrypted PFX AuthSafe values; `false` to decrypt encrypted PFX AuthSafe values to process their contents. The default is `false`.</returns>
  public bool IgnoreEncryptedAuthSafes { get; set; }

  /// <summary>Gets or sets a value indicating whether to ignore private keys.</summary>
  /// <returns>`true` to skip loading private keys; `false` to load both certificates and private keys. The default is `false`.</returns>
  public bool IgnorePrivateKeys { get; set; }

  /// <summary>Gets or sets the iteration limit for the individual Key Derivation Function (KDF) calculations.</summary>
  /// <returns>The iteration limit for the individual Key Derivation Function (KDF) calculations, or `null` for no limit.</returns>
  public Nullable<int> IndividualKdfIterationLimit { get; set; }

  /// <summary>Gets a value indicating whether the instance is read-only.</summary>
  /// <returns>`true` if the instance is read-only; otherwise, `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets or sets the iteration limit for the MAC calculation.</summary>
  /// <returns>The iteration limit for the MAC calculation, or `null` for no limit.</returns>
  public Nullable<int> MacIterationLimit { get; set; }

  /// <summary>Gets or sets the maximum number of certificates permitted.</summary>
  /// <returns>The maximum number of certificates permitted, or `null` for no maximum.</returns>
  public Nullable<int> MaxCertificates { get; set; }

  /// <summary>Gets or sets the maximum number of keys permitted.</summary>
  /// <returns>The maximum number of keys permitted, or `null` for no maximum.</returns>
  public Nullable<int> MaxKeys { get; set; }

  /// <summary>Gets or sets a value indicating whether to preserve the certificate alias, also known as the friendly name.</summary>
  /// <returns>`true` to respect the alias for a certificate; `false` to ignore the alias information. The default is `false`.</returns>
  public bool PreserveCertificateAlias { get; set; }

  /// <summary>Gets or sets a value indicating whether to preserve the key name.</summary>
  /// <returns>`true` to respect the key name identifier for a private key; `false` to ignore the key name information and use a randomly generated identifier. The default is `false`.</returns>
  public bool PreserveKeyName { get; set; }

  /// <summary>Gets or sets a value indicating whether to preserve the storage provider.</summary>
  /// <returns>`true` to respect the storage provider identifier for a private key; `false` to ignore the storage provider information and use the system defaults. The default is `false`.</returns>
  public bool PreserveStorageProvider { get; set; }

  /// <summary>Gets or sets a value indicating whether to preserve unknown attributes.</summary>
  /// <returns>`true` to keep any attributes of a certificate or private key that are not described by another property on this type intact when invoking the system PKCS#12/PFX loader; `false` to remove the unknown attributes prior to invoking the system loader. The default is `false`.</returns>
  public bool PreserveUnknownAttributes { get; set; }

  /// <summary>Gets or sets the total iteration limit for the Key Derivation Function (KDF) calculations.</summary>
  /// <returns>The total iteration limit for the Key Derivation Function (KDF) calculations, or `null` for no limit.</returns>
  public Nullable<int> TotalKdfIterationLimit { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits` class with default values.</summary>
  public Pkcs12LoaderLimits();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits` class by copying the values from another instance.</summary>
  /// <param name="copyFrom">The instance to copy the values from.</param>
  /// <exception cref="T:System.ArgumentNullException">`copyFrom` is `null`.</exception>
  public Pkcs12LoaderLimits(Pkcs12LoaderLimits copyFrom);

  /// <summary>Makes the `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits` instance read-only.</summary>
  public void MakeReadOnly();
}

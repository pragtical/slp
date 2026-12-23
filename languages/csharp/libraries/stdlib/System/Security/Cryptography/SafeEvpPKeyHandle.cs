using System.Security.Cryptography;

/// <summary>Represents the `EVP_PKEY*` pointer type from OpenSSL.</summary>
public class SafeEvpPKeyHandle : SafeHandle {

  /// <summary>Gets a value indicating whether the handle value is invalid.</summary>
  /// <returns>`true` if the handle value is invalid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }

  /// <summary>Gets a value representing the version number as reported by the loaded version of OpenSSL.</summary>
  /// <returns>A value representing the version number as reported by the loaded version of OpenSSL.</returns>
  public static long OpenSslVersion { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SafeEvpPKeyHandle` class, representing an invalid handle.</summary>
  public SafeEvpPKeyHandle();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SafeEvpPKeyHandle` class with the specified handle value.</summary>
  /// <param name="handle">The handle value to represent.</param>
  /// <param name="ownsHandle">`true` to reliably let `System.Security.Cryptography.SafeEvpPKeyHandle` release the handle during the finalization phase; otherwise, `false` (not recommended).</param>
  public SafeEvpPKeyHandle(IntPtr handle, bool ownsHandle);

  /// <summary>Creates another instance of this type or increments the reference count of the handle.</summary>
  /// <exception cref="T:System.InvalidOperationException">This handle is invalid.</exception>
  /// <returns>Another instance of this type or the existing handle.</returns>
  public SafeEvpPKeyHandle DuplicateHandle();

  /// <summary>Opens a named key using a named `OSSL_PROVIDER`.</summary>
  /// <param name="providerName">The name of the `OSSL_PROVIDER` to process the key open request.</param>
  /// <param name="keyUri">The URI assigned by the `OSSL_PROVIDER` of the key to open.</param>
  /// <exception cref="T:System.ArgumentNullException">`providerName` or `keyUri` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`providerName` or `keyUri` is the empty string.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform does not support OpenSSL Providers.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key could not be opened via the specified named `OSSL_PROVIDER`.</exception>
  /// <returns>The opened key.</returns>
  public static SafeEvpPKeyHandle OpenKeyFromProvider(string providerName, string keyUri);

  /// <summary>Call `SafeEvpPKeyHandle.OpenKeyFromProvider(providerNames, keyUri, propertyQuery)` to obtain a `SafeEvpPKeyHandle` value.</summary>
  public static SafeEvpPKeyHandle OpenKeyFromProvider(IEnumerable<string> providerNames, string keyUri, string propertyQuery = default);

  /// <summary>Open a named private key using a named OpenSSL `ENGINE`.</summary>
  /// <param name="engineName">The name of the `ENGINE` to process the private key open request.</param>
  /// <param name="keyId">The name of the key to open.</param>
  /// <exception cref="T:System.ArgumentNullException">`engineName` or `keyId` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`engineName` or `keyId` is the empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">the key could not be opened via the specified ENGINE.</exception>
  /// <returns>The opened key.</returns>
  public static SafeEvpPKeyHandle OpenPrivateKeyFromEngine(string engineName, string keyId);

  /// <summary>Open a named public key using a named OpenSSL `ENGINE`.</summary>
  /// <param name="engineName">The name of the `ENGINE` to process the public key open request.</param>
  /// <param name="keyId">The name of the key to open.</param>
  /// <exception cref="T:System.ArgumentNullException">`engineName` or `keyId` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`engineName` or `keyId` is the empty string.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">the key could not be opened via the specified ENGINE.</exception>
  /// <returns>The opened key.</returns>
  public static SafeEvpPKeyHandle OpenPublicKeyFromEngine(string engineName, string keyId);
}

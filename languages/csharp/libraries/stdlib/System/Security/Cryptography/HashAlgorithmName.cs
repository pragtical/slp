using System.Security.Cryptography;

/// <summary>Specifies the name of a cryptographic hash algorithm.</summary>
public struct HashAlgorithmName {

  /// <summary>Gets a hash algorithm name that represents "MD5".</summary>
  /// <returns>A hash algorithm name that represents "MD5".</returns>
  public static HashAlgorithmName MD5 { get; }

  /// <summary>Gets the underlying string representation of the algorithm name.</summary>
  /// <returns>The string representation of the algorithm name, or `default` if no hash algorithm is available.</returns>
  public string Name { get; }

  /// <summary>Gets a hash algorithm name that represents "SHA1".</summary>
  /// <returns>A hash algorithm name that represents "SHA1".</returns>
  public static HashAlgorithmName SHA1 { get; }

  /// <summary>Gets a hash algorithm name that represents "SHA256".</summary>
  /// <returns>A hash algorithm name that represents "SHA256".</returns>
  public static HashAlgorithmName SHA256 { get; }

  /// <summary>Gets a hash algorithm name that represents "SHA384".</summary>
  /// <returns>A hash algorithm name that represents "SHA384".</returns>
  public static HashAlgorithmName SHA384 { get; }

  /// <summary>Gets a `System.Security.Cryptography.HashAlgorithmName` representing "SHA3-256"</summary>
  public static HashAlgorithmName SHA3_256 { get; }

  /// <summary>Gets a `System.Security.Cryptography.HashAlgorithmName` representing "SHA3-384"</summary>
  public static HashAlgorithmName SHA3_384 { get; }

  /// <summary>Gets a `System.Security.Cryptography.HashAlgorithmName` representing "SHA3-512"</summary>
  public static HashAlgorithmName SHA3_512 { get; }

  /// <summary>Gets a hash algorithm name that represents "SHA512".</summary>
  /// <returns>A hash algorithm name that represents "SHA512".</returns>
  public static HashAlgorithmName SHA512 { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.HashAlgorithmName` structure with a custom name.</summary>
  /// <param name="name">The custom hash algorithm name.</param>
  public HashAlgorithmName(string name);

  /// <summary>Returns a value that indicates whether the current instance and a specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if `obj` is a `System.Security.Cryptography.HashAlgorithmName` object and its `System.Security.Cryptography.HashAlgorithmName.Name` property is equal to that of the current instance. The comparison is ordinal and case-sensitive.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value that indicates whether two `System.Security.Cryptography.HashAlgorithmName` instances are equal.</summary>
  /// <param name="other">The object to compare with the current instance.</param>
  /// <returns>`true` if the `System.Security.Cryptography.HashAlgorithmName.Name` property of `other` is equal to that of the current instance. The comparison is ordinal and case-sensitive.</returns>
  public bool Equals(HashAlgorithmName other);

  /// <summary>Converts the specified OID to a hash algorithm name.</summary>
  /// <param name="oidValue">The OID of the hash algorithm.</param>
  /// <exception cref="T:System.ArgumentNullException">`oidValue` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">`oidValue` does not represent a known hash algorithm.</exception>
  /// <returns>The hash algorithm name identified by the OID.</returns>
  public static HashAlgorithmName FromOid(string oidValue);

  /// <summary>Returns the hash code for the current instance.</summary>
  /// <returns>The hash code for the current instance, or 0 if no `name` value was supplied to the `System.Security.Cryptography.HashAlgorithmName` constructor.</returns>
  public int GetHashCode();

  /// <summary>Returns the string representation of the current `System.Security.Cryptography.HashAlgorithmName` instance.</summary>
  /// <returns>The string representation of the current `System.Security.Cryptography.HashAlgorithmName` instance.</returns>
  public string ToString();

  /// <summary>Tries to convert the specified OID to a hash algorithm name.</summary>
  /// <param name="oidValue">The OID of the hash algorithm.</param>
  /// <param name="value">When this method returns `true`, the hash algorithm. When this method returns `false`, contains `default`.</param>
  /// <exception cref="T:System.ArgumentNullException">`oidValue` is `null`.</exception>
  /// <returns>`true` if the OID was successfully mapped to a hash algorithm; otherwise `false`.</returns>
  public static bool TryFromOid(string oidValue, out HashAlgorithmName value);
}

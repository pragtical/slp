using System.Security.Cryptography;

/// <summary>Represents the abstract class from which all implementations of keyed hash algorithms must derive.</summary>
public class KeyedHashAlgorithm : HashAlgorithm {

  /// <summary>Gets or sets the key to use in the hash algorithm.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An attempt was made to change the `System.Security.Cryptography.KeyedHashAlgorithm.Key` property after hashing has begun.</exception>
  /// <returns>The key to use in the hash algorithm.</returns>
  public byte[] Key { get; set; }

  /// <summary>Creates an instance of the default implementation of a keyed hash algorithm.</summary>
  /// <returns>A new `System.Security.Cryptography.HMACSHA1` instance, unless the default settings have been changed.</returns>
  public static KeyedHashAlgorithm Create();

  /// <summary>Creates an instance of the specified implementation of a keyed hash algorithm.</summary>
  /// <param name="algName">The keyed hash algorithm implementation to use. The following table shows the valid values for the `algName` parameter and the algorithms they map to. ``` Parameter value`` Implements```` System.Security.Cryptography.HMAC```System.Security.Cryptography.HMACSHA1````` System.Security.Cryptography.KeyedHashAlgorithm```System.Security.Cryptography.HMACSHA1````` HMACMD5```System.Security.Cryptography.HMACMD5````` System.Security.Cryptography.HMACMD5```System.Security.Cryptography.HMACMD5````` HMACRIPEMD160```System.Security.Cryptography.HMACRIPEMD160````` System.Security.Cryptography.HMACRIPEMD160```System.Security.Cryptography.HMACRIPEMD160````` HMACSHA1```System.Security.Cryptography.HMACSHA1````` System.Security.Cryptography.HMACSHA1```System.Security.Cryptography.HMACSHA1````` HMACSHA256```System.Security.Cryptography.HMACSHA256````` System.Security.Cryptography.HMACSHA256```System.Security.Cryptography.HMACSHA256````` HMACSHA384```System.Security.Cryptography.HMACSHA384````` System.Security.Cryptography.HMACSHA384```System.Security.Cryptography.HMACSHA384````` HMACSHA512```System.Security.Cryptography.HMACSHA512````` System.Security.Cryptography.HMACSHA512```System.Security.Cryptography.HMACSHA512````` MACTripleDES```System.Security.Cryptography.MACTripleDES````` System.Security.Cryptography.MACTripleDES```System.Security.Cryptography.MACTripleDES````</param>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core 2.0 - 3.1 and .NET 5 and later: In all cases.</exception>
  /// <returns>A new instance of the specified keyed hash algorithm.</returns>
  public static KeyedHashAlgorithm Create(string algName);
}

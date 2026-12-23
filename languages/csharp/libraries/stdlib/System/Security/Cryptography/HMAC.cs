using System.Security.Cryptography;

/// <summary>Represents the abstract class from which all implementations of Hash-based Message Authentication Code (HMAC) must derive.</summary>
public class HMAC : KeyedHashAlgorithm {

  /// <summary>Gets or sets the name of the hash algorithm to use for hashing.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The current hash algorithm cannot be changed.</exception>
  /// <returns>The name of the hash algorithm.</returns>
  public string HashName { get; set; }

  /// <summary>Gets or sets the key to use in the HMAC calculation.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An attempt is made to change the `System.Security.Cryptography.HMAC.Key` property after hashing has begun.</exception>
  /// <returns>The key to use in the HMAC calculation.</returns>
  public byte[] Key { get; set; }

  /// <summary>Creates an instance of the default implementation of a Hash-based Message Authentication Code (HMAC).</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core 2.0 - 3.1 and .NET 5 and later: In all cases.</exception>
  /// <returns>A new SHA-1 instance, unless the default settings have been changed by using the &lt;cryptoClass&gt; element.</returns>
  public static HMAC Create();

  /// <summary>Creates an instance of the specified implementation of a Hash-based Message Authentication Code (HMAC).</summary>
  /// <param name="algorithmName">The HMAC implementation to use. The following table shows the valid values for the `algorithmName` parameter and the algorithms they map to. ``` Parameter value`` Implements```` System.Security.Cryptography.HMAC```System.Security.Cryptography.HMACSHA1````` System.Security.Cryptography.KeyedHashAlgorithm```System.Security.Cryptography.HMACSHA1````` HMACMD5```System.Security.Cryptography.HMACMD5````` System.Security.Cryptography.HMACMD5```System.Security.Cryptography.HMACMD5````` HMACRIPEMD160```System.Security.Cryptography.HMACRIPEMD160````` System.Security.Cryptography.HMACRIPEMD160```System.Security.Cryptography.HMACRIPEMD160````` HMACSHA1```System.Security.Cryptography.HMACSHA1````` System.Security.Cryptography.HMACSHA1```System.Security.Cryptography.HMACSHA1````` HMACSHA256```System.Security.Cryptography.HMACSHA256````` System.Security.Cryptography.HMACSHA256```System.Security.Cryptography.HMACSHA256````` HMACSHA384```System.Security.Cryptography.HMACSHA384````` System.Security.Cryptography.HMACSHA384```System.Security.Cryptography.HMACSHA384````` HMACSHA512```System.Security.Cryptography.HMACSHA512````` System.Security.Cryptography.HMACSHA512```System.Security.Cryptography.HMACSHA512````` MACTripleDES```System.Security.Cryptography.MACTripleDES````` System.Security.Cryptography.MACTripleDES```System.Security.Cryptography.MACTripleDES````</param>
  /// <returns>A new instance of the specified HMAC implementation.</returns>
  public static HMAC Create(string algorithmName);

  /// <summary>Initializes an instance of the default implementation of `System.Security.Cryptography.HMAC`.</summary>
  public void Initialize();
}

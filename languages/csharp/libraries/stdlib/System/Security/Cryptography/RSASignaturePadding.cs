using System.Security.Cryptography;

/// <summary>Specifies the padding mode and parameters to use with RSA signature creation or verification operations.</summary>
public class RSASignaturePadding {

  /// <summary>Gets the padding mode of this `System.Security.Cryptography.RSASignaturePadding` instance.</summary>
  /// <returns>The padding mode (either `System.Security.Cryptography.RSASignaturePaddingMode.Pkcs1` or `System.Security.Cryptography.RSASignaturePaddingMode.Pss`) of this instance.</returns>
  public RSASignaturePaddingMode Mode { get; }

  /// <summary>Gets an object that uses the PKCS #1 v1.5 padding mode.</summary>
  /// <returns>An object that uses the `System.Security.Cryptography.RSASignaturePaddingMode.Pkcs1` padding mode.</returns>
  public static RSASignaturePadding Pkcs1 { get; }

  /// <summary>Gets an object that uses PSS padding mode.</summary>
  /// <returns>An object that uses the `System.Security.Cryptography.RSASignaturePaddingMode.Pss` padding mode with the number of salt bytes equal to the size of the hash.</returns>
  public static RSASignaturePadding Pss { get; }

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified `System.Security.Cryptography.RSASignaturePadding` object.</summary>
  /// <param name="other">The object to compare with the current instance.</param>
  /// <returns>`true` if the specified object is equal to the current object; otherwise, `false`.</returns>
  public bool Equals(RSASignaturePadding other);

  /// <summary>Returns the hash code for this `System.Security.Cryptography.RSASignaturePadding` instance.</summary>
  /// <returns>The hash code for this `System.Security.Cryptography.RSASignaturePadding` instance.</returns>
  public int GetHashCode();

  /// <summary>Returns the string representation of the current `System.Security.Cryptography.RSASignaturePadding` instance.</summary>
  /// <returns>The string representation of the current object.</returns>
  public string ToString();
}

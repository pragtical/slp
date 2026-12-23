using System.Security.Principal;

/// <summary>Represents an identity and is the base class for the `System.Security.Principal.NTAccount` and `System.Security.Principal.SecurityIdentifier` classes. This class does not provide a public constructor, and therefore cannot be inherited.</summary>
public class IdentityReference {

  /// <summary>Gets the string value of the identity represented by the `System.Security.Principal.IdentityReference` object.</summary>
  /// <returns>The string value of the identity represented by the `System.Security.Principal.IdentityReference` object.</returns>
  public string Value { get; }

  /// <summary>Returns a value that indicates whether the specified object equals this instance of the `System.Security.Principal.IdentityReference` class.</summary>
  /// <param name="o">An object to compare with this `System.Security.Principal.IdentityReference` instance, or a null reference.</param>
  /// <returns>`true` if `o` is an object with the same underlying type and value as this `System.Security.Principal.IdentityReference` instance; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Serves as a hash function for `System.Security.Principal.IdentityReference`. `System.Security.Principal.IdentityReference.GetHashCode` is suitable for use in hashing algorithms and data structures like a hash table.</summary>
  /// <returns>The hash code for this `System.Security.Principal.IdentityReference` object.</returns>
  public int GetHashCode();

  /// <summary>Returns a value that indicates whether the specified type is a valid translation type for the `System.Security.Principal.IdentityReference` class.</summary>
  /// <param name="targetType">The type being queried for validity to serve as a conversion from `System.Security.Principal.IdentityReference`. The following target types are valid: `System.Security.Principal.NTAccount``System.Security.Principal.SecurityIdentifier`.</param>
  /// <returns>`true` if `targetType` is a valid translation type for the `System.Security.Principal.IdentityReference` class; otherwise, `false`.</returns>
  public bool IsValidTargetType(Type targetType);

  /// <summary>Returns the string representation of the identity represented by the `System.Security.Principal.IdentityReference` object.</summary>
  /// <returns>The identity in string format.</returns>
  public string ToString();

  /// <summary>Translates the account name represented by the `System.Security.Principal.IdentityReference` object into another `System.Security.Principal.IdentityReference`-derived type.</summary>
  /// <param name="targetType">The target type for the conversion from `System.Security.Principal.IdentityReference`.</param>
  /// <returns>The converted identity.</returns>
  public IdentityReference Translate(Type targetType);
}

using System.Security.Principal;

/// <summary>Represents a user or group account.</summary>
public class NTAccount : IdentityReference {

  /// <summary>Returns a string representation of this `System.Security.Principal.NTAccount` object.</summary>
  /// <returns>The string representation of this `System.Security.Principal.NTAccount` object.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Security.Principal.NTAccount` class by using the specified name.</summary>
  /// <param name="name">The name used to create the `System.Security.Principal.NTAccount` object. This parameter cannot be `null` or an empty string.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string. -or- `name` is too long.</exception>
  public NTAccount(string name);

  /// <summary>Initializes a new instance of the `System.Security.Principal.NTAccount` class by using the specified domain name and account name.</summary>
  /// <param name="domainName">The name of the domain. This parameter can be `null` or an empty string. Domain names that are null values are treated like an empty string.</param>
  /// <param name="accountName">The name of the account. This parameter cannot be `null` or an empty string.</param>
  /// <exception cref="T:System.ArgumentNullException">`accountName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`accountName` is an empty string. -or- `accountName` is too long. -or- `domainName` is too long.</exception>
  public NTAccount(string domainName, string accountName);

  /// <summary>Returns a value that indicates whether this `System.Security.Principal.NTAccount` object is equal to a specified object.</summary>
  /// <param name="o">An object to compare with this `System.Security.Principal.NTAccount` object, or `null`.</param>
  /// <returns>`true` if `o` is an object with the same underlying type and value as this `System.Security.Principal.NTAccount` object; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Serves as a hash function for the current `System.Security.Principal.NTAccount` object. The `System.Security.Principal.NTAccount.GetHashCode` method is suitable for hashing algorithms and data structures like a hash table.</summary>
  /// <returns>A hash value for the current `System.Security.Principal.NTAccount` object.</returns>
  public int GetHashCode();

  /// <summary>Returns a value that indicates whether the specified type is a valid translation type for the `System.Security.Principal.NTAccount` class.</summary>
  /// <param name="targetType">The type being queried for validity to serve as a conversion from `System.Security.Principal.NTAccount`. The following target types are valid: - `System.Security.Principal.NTAccount` - `System.Security.Principal.SecurityIdentifier`.</param>
  /// <returns>`true` if `targetType` is a valid translation type for the `System.Security.Principal.NTAccount` class; otherwise `false`.</returns>
  public bool IsValidTargetType(Type targetType);

  /// <summary>Returns the account name, in Domain \ Account format, for the account represented by the `System.Security.Principal.NTAccount` object.</summary>
  /// <returns>The account name, in Domain \ Account format.</returns>
  public string ToString();

  /// <summary>Translates the account name represented by the `System.Security.Principal.NTAccount` object into another `System.Security.Principal.IdentityReference`-derived type.</summary>
  /// <param name="targetType">The target type for the conversion from `System.Security.Principal.NTAccount`. The target type must be a type that is considered valid by the `System.Security.Principal.NTAccount.IsValidTargetType(System.Type)` method.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`targetType` is not an `System.Security.Principal.IdentityReference` type.</exception>
  /// <exception cref="T:System.Security.Principal.IdentityNotMappedException">Some or all identity references could not be translated.</exception>
  /// <exception cref="T:System.SystemException">The source account name is too long. -or- A Win32 error code was returned.</exception>
  /// <returns>The converted identity.</returns>
  public IdentityReference Translate(Type targetType);
}

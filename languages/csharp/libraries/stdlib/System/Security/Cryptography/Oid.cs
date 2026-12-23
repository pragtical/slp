using System.Security.Cryptography;

/// <summary>Represents a cryptographic object identifier. This class cannot be inherited.</summary>
public class Oid {

  /// <summary>Gets or sets the friendly name of the identifier.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 5 and later: An attempt is made to set the value and the value has previously been set.</exception>
  /// <returns>The friendly name of the identifier.</returns>
  public string FriendlyName { get; set; }

  /// <summary>Gets or sets the dotted number of the identifier.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 5 and later: An attempt is made to set the value and the value has previously been set.</exception>
  /// <returns>The dotted number of the identifier.</returns>
  public string Value { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Oid` class.</summary>
  public Oid();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Oid` class using the specified `System.Security.Cryptography.Oid` object.</summary>
  /// <param name="oid">The object identifier information to use to create the new object identifier.</param>
  /// <exception cref="T:System.ArgumentNullException">`oid` is `null`.</exception>
  public Oid(Oid oid);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Oid` class using a string value of an `System.Security.Cryptography.Oid` object.</summary>
  /// <param name="oid">An object identifier.</param>
  public Oid(string oid);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.Oid` class using the specified value and friendly name.</summary>
  /// <param name="value">The dotted number of the identifier.</param>
  /// <param name="friendlyName">The friendly name of the identifier.</param>
  public Oid(string value, string friendlyName);

  /// <summary>Creates an `System.Security.Cryptography.Oid` object from an OID friendly name by searching the specified group.</summary>
  /// <param name="friendlyName">The friendly name of the identifier.</param>
  /// <param name="group">The group to search in.</param>
  /// <exception cref="T:System.ArgumentNullException">`friendlyName` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The OID was not found.</exception>
  /// <returns>An object that represents the specified OID.</returns>
  public static Oid FromFriendlyName(string friendlyName, OidGroup group);

  /// <summary>Creates an `System.Security.Cryptography.Oid` object by using the specified OID value and group.</summary>
  /// <param name="oidValue">The OID value.</param>
  /// <param name="group">The group to search in.</param>
  /// <exception cref="T:System.ArgumentNullException">`oidValue` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The friendly name for the OID value was not found.</exception>
  /// <returns>A new instance of an `System.Security.Cryptography.Oid` object.</returns>
  public static Oid FromOidValue(string oidValue, OidGroup group);
}

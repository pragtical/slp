using System.Security.Principal;

/// <summary>Represents a security identifier (SID) and provides marshaling and comparison operations for SIDs.</summary>
public class SecurityIdentifier : IdentityReference {

  /// <summary>Returns the maximum size, in bytes, of the binary representation of the security identifier.</summary>
  public static int MaxBinaryLength;

  /// <summary>Returns the minimum size, in bytes, of the binary representation of the security identifier.</summary>
  public static int MinBinaryLength;

  /// <summary>Returns the account domain security identifier (SID) portion from the SID represented by the `System.Security.Principal.SecurityIdentifier` object if the SID represents a Windows account SID. If the SID does not represent a Windows account SID, this property returns `null`.</summary>
  /// <returns>The account domain SID portion from the SID represented by the `System.Security.Principal.SecurityIdentifier` object if the SID represents a Windows account SID; otherwise, it returns `null`.</returns>
  public SecurityIdentifier AccountDomainSid { get; }

  /// <summary>Returns the length, in bytes, of the security identifier (SID) represented by the `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <returns>The length, in bytes, of the SID represented by the `System.Security.Principal.SecurityIdentifier` object.</returns>
  public int BinaryLength { get; }

  /// <summary>Returns an uppercase Security Descriptor Definition Language (SDDL) string for the security identifier (SID) represented by this `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <returns>An uppercase SDDL string for the SID represented by the `System.Security.Principal.SecurityIdentifier` object.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Security.Principal.SecurityIdentifier` class by using a specified binary representation of a security identifier (SID).</summary>
  /// <param name="binaryForm">The byte array that represents the SID.</param>
  /// <param name="offset">The byte offset to use as the starting index in `binaryForm`.</param>
  public SecurityIdentifier(byte[] binaryForm, int offset);

  /// <summary>Initializes a new instance of the `System.Security.Principal.SecurityIdentifier` class by using a pointer to the binary form of a security identifier (SID).</summary>
  /// <param name="binaryForm">A pointer to the binary form of a SID.</param>
  public SecurityIdentifier(IntPtr binaryForm);

  /// <summary>Initializes a new instance of the `System.Security.Principal.SecurityIdentifier` class by using the specified well known security identifier (SID) type and domain SID.</summary>
  /// <param name="sidType">One of the enumeration values. This value must not be `System.Security.Principal.WellKnownSidType.LogonIdsSid`.</param>
  /// <param name="domainSid">The domain SID. This value is required for the following `System.Security.Principal.WellKnownSidType` values. This parameter is ignored for any other `System.Security.Principal.WellKnownSidType` values. - `System.Security.Principal.WellKnownSidType.AccountAdministratorSid` - `System.Security.Principal.WellKnownSidType.AccountGuestSid` - `System.Security.Principal.WellKnownSidType.AccountKrbtgtSid` - `System.Security.Principal.WellKnownSidType.AccountDomainAdminsSid` - `System.Security.Principal.WellKnownSidType.AccountDomainUsersSid` - `System.Security.Principal.WellKnownSidType.AccountDomainGuestsSid` - `System.Security.Principal.WellKnownSidType.AccountComputersSid` - `System.Security.Principal.WellKnownSidType.AccountControllersSid` - `System.Security.Principal.WellKnownSidType.AccountCertAdminsSid` - `System.Security.Principal.WellKnownSidType.AccountSchemaAdminsSid` - `System.Security.Principal.WellKnownSidType.AccountEnterpriseAdminsSid` - `System.Security.Principal.WellKnownSidType.AccountPolicyAdminsSid` - `System.Security.Principal.WellKnownSidType.AccountRasAndIasServersSid`.</param>
  public SecurityIdentifier(WellKnownSidType sidType, SecurityIdentifier domainSid);

  /// <summary>Initializes a new instance of the `System.Security.Principal.SecurityIdentifier` class by using the specified security identifier (SID) in Security Descriptor Definition Language (SDDL) format.</summary>
  /// <param name="sddlForm">SDDL string for the SID used to create the `System.Security.Principal.SecurityIdentifier` object.</param>
  public SecurityIdentifier(string sddlForm);

  /// <summary>Compares the current `System.Security.Principal.SecurityIdentifier` object with the specified `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <param name="sid">The object to compare with the current object.</param>
  /// <returns>A signed number indicating the relative values of this instance and `sid`. ``` Return Value`` Description```` Less than zero`` This instance is less than `sid`.```` Zero`` This instance is equal to `sid`.```` Greater than zero`` This instance is greater than `sid`.```</returns>
  public int CompareTo(SecurityIdentifier sid);

  /// <summary>Returns a value that indicates whether this `System.Security.Principal.SecurityIdentifier` object is equal to a specified object.</summary>
  /// <param name="o">An object to compare with this `System.Security.Principal.SecurityIdentifier` object, or `null`.</param>
  /// <returns>`true` if `o` is an object with the same underlying type and value as this `System.Security.Principal.SecurityIdentifier` object; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Indicates whether the specified `System.Security.Principal.SecurityIdentifier` object is equal to the current `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <param name="sid">The object to compare with the current object.</param>
  /// <returns>`true` if the value of `sid` is equal to the value of the current `System.Security.Principal.SecurityIdentifier` object.</returns>
  public bool Equals(SecurityIdentifier sid);

  /// <summary>Copies the binary representation of the specified security identifier (SID) represented by the `System.Security.Principal.SecurityIdentifier` class to a byte array.</summary>
  /// <param name="binaryForm">The byte array to receive the copied SID.</param>
  /// <param name="offset">The byte offset to use as the starting index in `binaryForm`.</param>
  public void GetBinaryForm(byte[] binaryForm, int offset);

  /// <summary>Serves as a hash function for the current `System.Security.Principal.SecurityIdentifier` object. The `System.Security.Principal.SecurityIdentifier.GetHashCode` method is suitable for hashing algorithms and data structures like a hash table.</summary>
  /// <returns>A hash value for the current `System.Security.Principal.SecurityIdentifier` object.</returns>
  public int GetHashCode();

  /// <summary>Returns a value that indicates whether the security identifier (SID) represented by this `System.Security.Principal.SecurityIdentifier` object is a valid Windows account SID.</summary>
  /// <returns>`true` if the SID represented by this `System.Security.Principal.SecurityIdentifier` object is a valid Windows account SID; otherwise, `false`.</returns>
  public bool IsAccountSid();

  /// <summary>Returns a value that indicates whether the security identifier (SID) represented by this `System.Security.Principal.SecurityIdentifier` object is from the same domain as the specified SID.</summary>
  /// <param name="sid">The SID to compare with this `System.Security.Principal.SecurityIdentifier` object.</param>
  /// <returns>`true` if the SID represented by this `System.Security.Principal.SecurityIdentifier` object is in the same domain as the `sid` SID; otherwise, `false`.</returns>
  public bool IsEqualDomainSid(SecurityIdentifier sid);

  /// <summary>Returns a value that indicates whether the specified type is a valid translation type for the `System.Security.Principal.SecurityIdentifier` class.</summary>
  /// <param name="targetType">The type being queried for validity to serve as a conversion from `System.Security.Principal.SecurityIdentifier`. The following target types are valid: - `System.Security.Principal.NTAccount` - `System.Security.Principal.SecurityIdentifier`.</param>
  /// <returns>`true` if `targetType` is a valid translation type for the `System.Security.Principal.SecurityIdentifier` class; otherwise, `false`.</returns>
  public bool IsValidTargetType(Type targetType);

  /// <summary>Returns a value that indicates whether the `System.Security.Principal.SecurityIdentifier` object matches the specified well known security identifier (SID) type.</summary>
  /// <param name="type">A value to compare with the `System.Security.Principal.SecurityIdentifier` object.</param>
  /// <returns>`true` if `type` is the SID type for the `System.Security.Principal.SecurityIdentifier` object; otherwise, `false`.</returns>
  public bool IsWellKnown(WellKnownSidType type);

  /// <summary>Returns the security identifier (SID), in Security Descriptor Definition Language (SDDL) format, for the account represented by the `System.Security.Principal.SecurityIdentifier` object. An example of the SDDL format is S-1-5-9.</summary>
  /// <returns>The SID, in SDDL format, for the account represented by the `System.Security.Principal.SecurityIdentifier` object.</returns>
  public string ToString();

  /// <summary>Translates the account name represented by the `System.Security.Principal.SecurityIdentifier` object into another `System.Security.Principal.IdentityReference`-derived type.</summary>
  /// <param name="targetType">The target type for the conversion from `System.Security.Principal.SecurityIdentifier`. The target type must be a type that is considered valid by the `System.Security.Principal.SecurityIdentifier.IsValidTargetType(System.Type)` method.</param>
  /// <exception cref="T:System.ArgumentNullException">`targetType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`targetType` is not an `System.Security.Principal.IdentityReference` type.</exception>
  /// <exception cref="T:System.Security.Principal.IdentityNotMappedException">Some or all identity references could not be translated.</exception>
  /// <exception cref="T:System.SystemException">A Win32 error code was returned.</exception>
  /// <returns>The converted identity.</returns>
  public IdentityReference Translate(Type targetType);
}

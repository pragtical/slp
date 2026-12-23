using System.Security.AccessControl;

/// <summary>Represents a security descriptor. A security descriptor includes an owner, a primary group, a Discretionary Access Control List (DACL), and a System Access Control List (SACL).</summary>
public class GenericSecurityDescriptor {

  /// <summary>Gets the length, in bytes, of the binary representation of the current `System.Security.AccessControl.GenericSecurityDescriptor` object. This length should be used before marshaling the ACL into a binary array with the `System.Security.AccessControl.GenericSecurityDescriptor.GetBinaryForm(System.Byte[],System.Int32)` method.</summary>
  /// <returns>The length, in bytes, of the binary representation of the current `System.Security.AccessControl.GenericSecurityDescriptor` object.</returns>
  public int BinaryLength { get; }

  /// <summary>Gets values that specify behavior of the `System.Security.AccessControl.GenericSecurityDescriptor` object.</summary>
  /// <returns>One or more values of the `System.Security.AccessControl.ControlFlags` enumeration combined with a logical OR operation.</returns>
  public ControlFlags ControlFlags { get; }

  /// <summary>Gets or sets the primary group for this `System.Security.AccessControl.GenericSecurityDescriptor` object.</summary>
  /// <returns>The primary group for this `System.Security.AccessControl.GenericSecurityDescriptor` object.</returns>
  public SecurityIdentifier Group { get; set; }

  /// <summary>Gets or sets the owner of the object associated with this `System.Security.AccessControl.GenericSecurityDescriptor` object.</summary>
  /// <returns>The owner of the object associated with this `System.Security.AccessControl.GenericSecurityDescriptor` object.</returns>
  public SecurityIdentifier Owner { get; set; }

  /// <summary>Gets the revision level of the `System.Security.AccessControl.GenericSecurityDescriptor` object.</summary>
  /// <returns>A byte value that specifies the revision level of the `System.Security.AccessControl.GenericSecurityDescriptor`.</returns>
  public static byte Revision { get; }

  /// <summary>Returns an array of byte values that represents the information contained in this `System.Security.AccessControl.GenericSecurityDescriptor` object.</summary>
  /// <param name="binaryForm">The byte array into which the contents of the `System.Security.AccessControl.GenericSecurityDescriptor` is marshaled.</param>
  /// <param name="offset">The offset at which to start marshaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is negative or too high to allow the entire `System.Security.AccessControl.GenericSecurityDescriptor` to be copied into `binaryForm`.</exception>
  public void GetBinaryForm(byte[] binaryForm, int offset);

  /// <summary>Returns the Security Descriptor Definition Language (SDDL) representation of the specified sections of the security descriptor that this `System.Security.AccessControl.GenericSecurityDescriptor` object represents.</summary>
  /// <param name="includeSections">Specifies which sections (access rules, audit rules, primary group, owner) of the security descriptor to get.</param>
  /// <returns>The SDDL representation of the specified sections of the security descriptor associated with this `System.Security.AccessControl.GenericSecurityDescriptor` object.</returns>
  public string GetSddlForm(AccessControlSections includeSections);

  /// <summary>Returns a boolean value that specifies whether the security descriptor associated with this `System.Security.AccessControl.GenericSecurityDescriptor` object can be converted to the Security Descriptor Definition Language (SDDL) format.</summary>
  /// <returns>`true` if the security descriptor associated with this `System.Security.AccessControl.GenericSecurityDescriptor` object can be converted to the Security Descriptor Definition Language (SDDL) format; otherwise, `false`.</returns>
  public static bool IsSddlConversionSupported();
}

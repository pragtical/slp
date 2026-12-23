using System.Security.AccessControl;

/// <summary>Represents a security descriptor. A security descriptor includes an owner, a primary group, a Discretionary Access Control List (DACL), and a System Access Control List (SACL).</summary>
public class RawSecurityDescriptor : GenericSecurityDescriptor {

  /// <summary>Gets values that specify behavior of the `System.Security.AccessControl.RawSecurityDescriptor` object.</summary>
  /// <returns>One or more values of the `System.Security.AccessControl.ControlFlags` enumeration combined with a logical OR operation.</returns>
  public ControlFlags ControlFlags { get; }

  /// <summary>Gets or sets the Discretionary Access Control List (DACL) for this `System.Security.AccessControl.RawSecurityDescriptor` object. The DACL contains access rules.</summary>
  /// <returns>The DACL for this `System.Security.AccessControl.RawSecurityDescriptor` object.</returns>
  public RawAcl DiscretionaryAcl { get; set; }

  /// <summary>Gets or sets the primary group for this `System.Security.AccessControl.RawSecurityDescriptor` object.</summary>
  /// <returns>The primary group for this `System.Security.AccessControl.RawSecurityDescriptor` object.</returns>
  public SecurityIdentifier Group { get; set; }

  /// <summary>Gets or sets the owner of the object associated with this `System.Security.AccessControl.RawSecurityDescriptor` object.</summary>
  /// <returns>The owner of the object associated with this `System.Security.AccessControl.RawSecurityDescriptor` object.</returns>
  public SecurityIdentifier Owner { get; set; }

  /// <summary>Gets or sets a byte value that represents the resource manager control bits associated with this `System.Security.AccessControl.RawSecurityDescriptor` object.</summary>
  /// <returns>A byte value that represents the resource manager control bits associated with this `System.Security.AccessControl.RawSecurityDescriptor` object.</returns>
  public byte ResourceManagerControl { get; set; }

  /// <summary>Gets or sets the System Access Control List (SACL) for this `System.Security.AccessControl.RawSecurityDescriptor` object. The SACL contains audit rules.</summary>
  /// <returns>The SACL for this `System.Security.AccessControl.RawSecurityDescriptor` object.</returns>
  public RawAcl SystemAcl { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RawSecurityDescriptor` class from the specified array of byte values.</summary>
  /// <param name="binaryForm">The array of byte values from which to create the new `System.Security.AccessControl.RawSecurityDescriptor` object.</param>
  /// <param name="offset">The offset in the `binaryForm` array at which to begin copying.</param>
  public RawSecurityDescriptor(byte[] binaryForm, int offset);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RawSecurityDescriptor` class with the specified values.</summary>
  /// <param name="flags">Flags that specify behavior of the new `System.Security.AccessControl.RawSecurityDescriptor` object.</param>
  /// <param name="owner">The owner for the new `System.Security.AccessControl.RawSecurityDescriptor` object.</param>
  /// <param name="group">The primary group for the new `System.Security.AccessControl.RawSecurityDescriptor` object.</param>
  /// <param name="systemAcl">The System Access Control List (SACL) for the new `System.Security.AccessControl.RawSecurityDescriptor` object.</param>
  /// <param name="discretionaryAcl">The Discretionary Access Control List (DACL) for the new `System.Security.AccessControl.RawSecurityDescriptor` object.</param>
  public RawSecurityDescriptor(ControlFlags flags, SecurityIdentifier owner, SecurityIdentifier group, RawAcl systemAcl, RawAcl discretionaryAcl);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.RawSecurityDescriptor` class from the specified Security Descriptor Definition Language (SDDL) string.</summary>
  /// <param name="sddlForm">The SDDL string from which to create the new `System.Security.AccessControl.RawSecurityDescriptor` object.</param>
  /// <exception cref="T:System.ArgumentException">The SDDL form of a security descriptor object is invalid.</exception>
  public RawSecurityDescriptor(string sddlForm);

  /// <summary>Sets the `System.Security.AccessControl.RawSecurityDescriptor.ControlFlags` property of this `System.Security.AccessControl.RawSecurityDescriptor` object to the specified value.</summary>
  /// <param name="flags">One or more values of the `System.Security.AccessControl.ControlFlags` enumeration combined with a logical OR operation.</param>
  public void SetFlags(ControlFlags flags);
}

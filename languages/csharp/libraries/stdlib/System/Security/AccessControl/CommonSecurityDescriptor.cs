using System.Security.AccessControl;

/// <summary>Represents a security descriptor. A security descriptor includes an owner, a primary group, a Discretionary Access Control List (DACL), and a System Access Control List (SACL).</summary>
public class CommonSecurityDescriptor : GenericSecurityDescriptor {

  /// <summary>Gets values that specify behavior of the `System.Security.AccessControl.CommonSecurityDescriptor` object.</summary>
  /// <returns>One or more values of the `System.Security.AccessControl.ControlFlags` enumeration combined with a logical OR operation.</returns>
  public ControlFlags ControlFlags { get; }

  /// <summary>Gets or sets the discretionary access control list (DACL) for this `System.Security.AccessControl.CommonSecurityDescriptor` object. The DACL contains access rules.</summary>
  /// <returns>The DACL for this `System.Security.AccessControl.CommonSecurityDescriptor` object.</returns>
  public DiscretionaryAcl DiscretionaryAcl { get; set; }

  /// <summary>Gets or sets the primary group for this `System.Security.AccessControl.CommonSecurityDescriptor` object.</summary>
  /// <returns>The primary group for this `System.Security.AccessControl.CommonSecurityDescriptor` object.</returns>
  public SecurityIdentifier Group { get; set; }

  /// <summary>Gets a Boolean value that specifies whether the object associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object is a container object.</summary>
  /// <returns>`true` if the object associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object is a container object; otherwise, `false`.</returns>
  public bool IsContainer { get; }

  /// <summary>Gets a Boolean value that specifies whether the Discretionary Access Control List (DACL) associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object is in canonical order.</summary>
  /// <returns>`true` if the DACL associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object is in canonical order; otherwise, `false`.</returns>
  public bool IsDiscretionaryAclCanonical { get; }

  /// <summary>Gets a Boolean value that specifies whether the object associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object is a directory object.</summary>
  /// <returns>`true` if the object associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object is a directory object; otherwise, `false`.</returns>
  public bool IsDS { get; }

  /// <summary>Gets a Boolean value that specifies whether the System Access Control List (SACL) associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object is in canonical order.</summary>
  /// <returns>`true` if the SACL associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object is in canonical order; otherwise, `false`.</returns>
  public bool IsSystemAclCanonical { get; }

  /// <summary>Gets or sets the owner of the object associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object.</summary>
  /// <returns>The owner of the object associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object.</returns>
  public SecurityIdentifier Owner { get; set; }

  /// <summary>Gets or sets the System Access Control List (SACL) for this `System.Security.AccessControl.CommonSecurityDescriptor` object. The SACL contains audit rules.</summary>
  /// <returns>The SACL for this `System.Security.AccessControl.CommonSecurityDescriptor` object.</returns>
  public SystemAcl SystemAcl { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.CommonSecurityDescriptor` class from the specified array of byte values.</summary>
  /// <param name="isContainer">`true` if the new security descriptor is associated with a container object.</param>
  /// <param name="isDS">`true` if the new security descriptor is associated with a directory object.</param>
  /// <param name="binaryForm">The array of byte values from which to create the new `System.Security.AccessControl.CommonSecurityDescriptor` object.</param>
  /// <param name="offset">The offset in the `binaryForm` array at which to begin copying.</param>
  public CommonSecurityDescriptor(bool isContainer, bool isDS, byte[] binaryForm, int offset);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.CommonSecurityDescriptor` class from the specified information.</summary>
  /// <param name="isContainer">`true` if the new security descriptor is associated with a container object.</param>
  /// <param name="isDS">`true` if the new security descriptor is associated with a directory object.</param>
  /// <param name="flags">Flags that specify behavior of the new `System.Security.AccessControl.CommonSecurityDescriptor` object.</param>
  /// <param name="owner">The owner for the new `System.Security.AccessControl.CommonSecurityDescriptor` object.</param>
  /// <param name="group">The primary group for the new `System.Security.AccessControl.CommonSecurityDescriptor` object.</param>
  /// <param name="systemAcl">The System Access Control List (SACL) for the new `System.Security.AccessControl.CommonSecurityDescriptor` object.</param>
  /// <param name="discretionaryAcl">The Discretionary Access Control List (DACL) for the new `System.Security.AccessControl.CommonSecurityDescriptor` object.</param>
  public CommonSecurityDescriptor(bool isContainer, bool isDS, ControlFlags flags, SecurityIdentifier owner, SecurityIdentifier group, SystemAcl systemAcl, DiscretionaryAcl discretionaryAcl);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.CommonSecurityDescriptor` class from the specified `System.Security.AccessControl.RawSecurityDescriptor` object.</summary>
  /// <param name="isContainer">`true` if the new security descriptor is associated with a container object.</param>
  /// <param name="isDS">`true` if the new security descriptor is associated with a directory object.</param>
  /// <param name="rawSecurityDescriptor">The `System.Security.AccessControl.RawSecurityDescriptor` object from which to create the new `System.Security.AccessControl.CommonSecurityDescriptor` object.</param>
  public CommonSecurityDescriptor(bool isContainer, bool isDS, RawSecurityDescriptor rawSecurityDescriptor);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.CommonSecurityDescriptor` class from the specified Security Descriptor Definition Language (SDDL) string.</summary>
  /// <param name="isContainer">`true` if the new security descriptor is associated with a container object.</param>
  /// <param name="isDS">`true` if the new security descriptor is associated with a directory object.</param>
  /// <param name="sddlForm">The SDDL string from which to create the new `System.Security.AccessControl.CommonSecurityDescriptor` object.</param>
  public CommonSecurityDescriptor(bool isContainer, bool isDS, string sddlForm);

  /// <summary>Sets the `System.Security.AccessControl.CommonSecurityDescriptor.DiscretionaryAcl` property for this `System.Security.AccessControl.CommonSecurityDescriptor` instance and sets the `System.Security.AccessControl.ControlFlags.DiscretionaryAclPresent` flag.</summary>
  /// <param name="revision">The revision level of the new `System.Security.AccessControl.DiscretionaryAcl` object.</param>
  /// <param name="trusted">The number of Access Control Entries (ACEs) this `System.Security.AccessControl.DiscretionaryAcl` object can contain. This number is to be used only as a hint.</param>
  public void AddDiscretionaryAcl(byte revision, int trusted);

  /// <summary>Sets the `System.Security.AccessControl.CommonSecurityDescriptor.SystemAcl` property for this `System.Security.AccessControl.CommonSecurityDescriptor` instance and sets the `System.Security.AccessControl.ControlFlags.SystemAclPresent` flag.</summary>
  /// <param name="revision">The revision level of the new `System.Security.AccessControl.SystemAcl` object.</param>
  /// <param name="trusted">The number of Access Control Entries (ACEs) this `System.Security.AccessControl.SystemAcl` object can contain. This number should only be used as a hint.</param>
  public void AddSystemAcl(byte revision, int trusted);

  /// <summary>Removes all access rules for the specified security identifier from the Discretionary Access Control List (DACL) associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object.</summary>
  /// <param name="sid">The security identifier for which to remove access rules.</param>
  public void PurgeAccessControl(SecurityIdentifier sid);

  /// <summary>Removes all audit rules for the specified security identifier from the System Access Control List (SACL) associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object.</summary>
  /// <param name="sid">The security identifier for which to remove audit rules.</param>
  public void PurgeAudit(SecurityIdentifier sid);

  /// <summary>Sets the inheritance protection for the Discretionary Access Control List (DACL) associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object. DACLs that are protected do not inherit access rules from parent containers.</summary>
  /// <param name="isProtected">`true` to protect the DACL from inheritance.</param>
  /// <param name="preserveInheritance">`true` to keep inherited access rules in the DACL; `false` to remove inherited access rules from the DACL.</param>
  public void SetDiscretionaryAclProtection(bool isProtected, bool preserveInheritance);

  /// <summary>Sets the inheritance protection for the System Access Control List (SACL) associated with this `System.Security.AccessControl.CommonSecurityDescriptor` object. SACLs that are protected do not inherit audit rules from parent containers.</summary>
  /// <param name="isProtected">`true` to protect the SACL from inheritance.</param>
  /// <param name="preserveInheritance">`true` to keep inherited audit rules in the SACL; `false` to remove inherited audit rules from the SACL.</param>
  public void SetSystemAclProtection(bool isProtected, bool preserveInheritance);
}

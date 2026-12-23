using System.Security.AccessControl;

/// <summary>Represents a Discretionary Access Control List (DACL).</summary>
public class DiscretionaryAcl : CommonAcl {

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.DiscretionaryAcl` class with the specified values.</summary>
  /// <param name="isContainer">`true` if the new `System.Security.AccessControl.DiscretionaryAcl` object is a container.</param>
  /// <param name="isDS">`true` if the new `System.Security.AccessControl.DiscretionaryAcl` object is a directory object Access Control List (ACL).</param>
  /// <param name="revision">The revision level of the new `System.Security.AccessControl.DiscretionaryAcl` object.</param>
  /// <param name="capacity">The number of Access Control Entries (ACEs) this `System.Security.AccessControl.DiscretionaryAcl` object can contain. This number is to be used only as a hint.</param>
  public DiscretionaryAcl(bool isContainer, bool isDS, byte revision, int capacity);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.DiscretionaryAcl` class with the specified values.</summary>
  /// <param name="isContainer">`true` if the new `System.Security.AccessControl.DiscretionaryAcl` object is a container.</param>
  /// <param name="isDS">`true` if the new `System.Security.AccessControl.DiscretionaryAcl` object is a directory object Access Control List (ACL).</param>
  /// <param name="capacity">The number of Access Control Entries (ACEs) this `System.Security.AccessControl.DiscretionaryAcl` object can contain. This number is to be used only as a hint.</param>
  public DiscretionaryAcl(bool isContainer, bool isDS, int capacity);

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.DiscretionaryAcl` class with the specified values from the specified `System.Security.AccessControl.RawAcl` object.</summary>
  /// <param name="isContainer">`true` if the new `System.Security.AccessControl.DiscretionaryAcl` object is a container.</param>
  /// <param name="isDS">`true` if the new `System.Security.AccessControl.DiscretionaryAcl` object is a directory object Access Control List (ACL).</param>
  /// <param name="rawAcl">The underlying `System.Security.AccessControl.RawAcl` object for the new `System.Security.AccessControl.DiscretionaryAcl` object. Specify `null` to create an empty ACL.</param>
  public DiscretionaryAcl(bool isContainer, bool isDS, RawAcl rawAcl);

  /// <summary>Adds an Access Control Entry (ACE) with the specified settings to the current `System.Security.AccessControl.DiscretionaryAcl` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to add.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to add an ACE.</param>
  /// <param name="accessMask">The access rule for the new ACE.</param>
  /// <param name="inheritanceFlags">Flags that specify the inheritance properties of the new ACE.</param>
  /// <param name="propagationFlags">Flags that specify the inheritance propagation properties for the new ACE.</param>
  public void AddAccess(AccessControlType accessType, SecurityIdentifier sid, int accessMask, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags);

  /// <summary>Adds an Access Control Entry (ACE) with the specified settings to the current `System.Security.AccessControl.DiscretionaryAcl` object. Use this method for directory object Access Control Lists (ACLs) when specifying the object type or the inherited object type for the new ACE.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to add.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to add an ACE.</param>
  /// <param name="accessMask">The access rule for the new ACE.</param>
  /// <param name="inheritanceFlags">Flags that specify the inheritance properties of the new ACE.</param>
  /// <param name="propagationFlags">Flags that specify the inheritance propagation properties for the new ACE.</param>
  /// <param name="objectFlags">Flags that specify if the `objectType` and `inheritedObjectType` parameters contain non-`null` values.</param>
  /// <param name="objectType">The identity of the class of objects to which the new ACE applies.</param>
  /// <param name="inheritedObjectType">The identity of the class of child objects which can inherit the new ACE.</param>
  public void AddAccess(AccessControlType accessType, SecurityIdentifier sid, int accessMask, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, ObjectAceFlags objectFlags, Guid objectType, Guid inheritedObjectType);

  /// <summary>Adds an Access Control Entry (ACE) with the specified settings to the current `System.Security.AccessControl.DiscretionaryAcl` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to add.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to add an ACE.</param>
  /// <param name="rule">The `System.Security.AccessControl.ObjectAccessRule` for the new access.</param>
  public void AddAccess(AccessControlType accessType, SecurityIdentifier sid, ObjectAccessRule rule);

  /// <summary>Removes the specified access control rule from the current `System.Security.AccessControl.DiscretionaryAcl` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to remove.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to remove an access control rule.</param>
  /// <param name="accessMask">The access mask for the rule to be removed.</param>
  /// <param name="inheritanceFlags">Flags that specify the inheritance properties of the rule to be removed.</param>
  /// <param name="propagationFlags">Flags that specify the inheritance propagation properties for the rule to be removed.</param>
  /// <returns>`true` if this method successfully removes the specified access; otherwise, `false`.</returns>
  public bool RemoveAccess(AccessControlType accessType, SecurityIdentifier sid, int accessMask, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags);

  /// <summary>Removes the specified access control rule from the current `System.Security.AccessControl.DiscretionaryAcl` object. Use this method for directory object Access Control Lists (ACLs) when specifying the object type or the inherited object type.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to remove.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to remove an access control rule.</param>
  /// <param name="accessMask">The access mask for the access control rule to be removed.</param>
  /// <param name="inheritanceFlags">Flags that specify the inheritance properties of the access control rule to be removed.</param>
  /// <param name="propagationFlags">Flags that specify the inheritance propagation properties for the access control rule to be removed.</param>
  /// <param name="objectFlags">Flags that specify if the `objectType` and `inheritedObjectType` parameters contain non-`null` values.</param>
  /// <param name="objectType">The identity of the class of objects to which the removed access control rule applies.</param>
  /// <param name="inheritedObjectType">The identity of the class of child objects which can inherit the removed access control rule.</param>
  /// <returns>`true` if this method successfully removes the specified access; otherwise, `false`.</returns>
  public bool RemoveAccess(AccessControlType accessType, SecurityIdentifier sid, int accessMask, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, ObjectAceFlags objectFlags, Guid objectType, Guid inheritedObjectType);

  /// <summary>Removes the specified access control rule from the current `System.Security.AccessControl.DiscretionaryAcl` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to remove.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to remove an access control rule.</param>
  /// <param name="rule">The `System.Security.AccessControl.ObjectAccessRule` for which to remove access.</param>
  /// <returns>Returns `System.Boolean`.</returns>
  public bool RemoveAccess(AccessControlType accessType, SecurityIdentifier sid, ObjectAccessRule rule);

  /// <summary>Removes the specified Access Control Entry (ACE) from the current `System.Security.AccessControl.DiscretionaryAcl` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to remove.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to remove an ACE.</param>
  /// <param name="accessMask">The access mask for the ACE to be removed.</param>
  /// <param name="inheritanceFlags">Flags that specify the inheritance properties of the ACE to be removed.</param>
  /// <param name="propagationFlags">Flags that specify the inheritance propagation properties for the ACE to be removed.</param>
  public void RemoveAccessSpecific(AccessControlType accessType, SecurityIdentifier sid, int accessMask, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags);

  /// <summary>Removes the specified Access Control Entry (ACE) from the current `System.Security.AccessControl.DiscretionaryAcl` object. Use this method for directory object Access Control Lists (ACLs) when specifying the object type or the inherited object type for the ACE to be removed.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to remove.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to remove an ACE.</param>
  /// <param name="accessMask">The access mask for the ACE to be removed.</param>
  /// <param name="inheritanceFlags">Flags that specify the inheritance properties of the ACE to be removed.</param>
  /// <param name="propagationFlags">Flags that specify the inheritance propagation properties for the ACE to be removed.</param>
  /// <param name="objectFlags">Flags that specify if the `objectType` and `inheritedObjectType` parameters contain non-`null` values.</param>
  /// <param name="objectType">The identity of the class of objects to which the removed ACE applies.</param>
  /// <param name="inheritedObjectType">The identity of the class of child objects which can inherit the removed ACE.</param>
  public void RemoveAccessSpecific(AccessControlType accessType, SecurityIdentifier sid, int accessMask, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, ObjectAceFlags objectFlags, Guid objectType, Guid inheritedObjectType);

  /// <summary>Removes the specified Access Control Entry (ACE) from the current `System.Security.AccessControl.DiscretionaryAcl` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to remove.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to remove an ACE.</param>
  /// <param name="rule">The `System.Security.AccessControl.ObjectAccessRule` for which to remove access.</param>
  public void RemoveAccessSpecific(AccessControlType accessType, SecurityIdentifier sid, ObjectAccessRule rule);

  /// <summary>Sets the specified access control for the specified `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to set.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to set an ACE.</param>
  /// <param name="accessMask">The access rule for the new ACE.</param>
  /// <param name="inheritanceFlags">Flags that specify the inheritance properties of the new ACE.</param>
  /// <param name="propagationFlags">Flags that specify the inheritance propagation properties for the new ACE.</param>
  public void SetAccess(AccessControlType accessType, SecurityIdentifier sid, int accessMask, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags);

  /// <summary>Sets the specified access control for the specified `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to set.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to set an ACE.</param>
  /// <param name="accessMask">The access rule for the new ACE.</param>
  /// <param name="inheritanceFlags">Flags that specify the inheritance properties of the new ACE.</param>
  /// <param name="propagationFlags">Flags that specify the inheritance propagation properties for the new ACE.</param>
  /// <param name="objectFlags">Flags that specify if the `objectType` and `inheritedObjectType` parameters contain non-`null` values.</param>
  /// <param name="objectType">The identity of the class of objects to which the new ACE applies.</param>
  /// <param name="inheritedObjectType">The identity of the class of child objects which can inherit the new ACE.</param>
  public void SetAccess(AccessControlType accessType, SecurityIdentifier sid, int accessMask, InheritanceFlags inheritanceFlags, PropagationFlags propagationFlags, ObjectAceFlags objectFlags, Guid objectType, Guid inheritedObjectType);

  /// <summary>Sets the specified access control for the specified `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <param name="accessType">The type of access control (allow or deny) to set.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` for which to set an ACE.</param>
  /// <param name="rule">The `System.Security.AccessControl.ObjectAccessRule` for which to set access.</param>
  public void SetAccess(AccessControlType accessType, SecurityIdentifier sid, ObjectAccessRule rule);
}

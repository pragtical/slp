using System.Security.AccessControl;

/// <summary>Controls access to Directory Services objects. This class represents an Access Control Entry (ACE) associated with a directory object.</summary>
public class ObjectAce : QualifiedAce {

  /// <summary>Gets the length, in bytes, of the binary representation of the current `System.Security.AccessControl.ObjectAce` object. This length should be used before marshaling the ACL into a binary array with the `System.Security.AccessControl.ObjectAce.GetBinaryForm(System.Byte[],System.Int32)` method.</summary>
  /// <returns>The length, in bytes, of the binary representation of the current `System.Security.AccessControl.ObjectAce` object.</returns>
  public int BinaryLength { get; }

  /// <summary>Gets or sets the GUID of the object type that can inherit the Access Control Entry (ACE) that this `System.Security.AccessControl.ObjectAce` object represents.</summary>
  /// <returns>The GUID of the object type that can inherit the Access Control Entry (ACE) that this `System.Security.AccessControl.ObjectAce` object represents.</returns>
  public Guid InheritedObjectAceType { get; set; }

  /// <summary>Gets or sets flags that specify whether the `System.Security.AccessControl.ObjectAce.ObjectAceType` and `System.Security.AccessControl.ObjectAce.InheritedObjectAceType` properties contain values that identify valid object types.</summary>
  /// <returns>On or more members of the `System.Security.AccessControl.ObjectAceFlags` enumeration combined with a logical OR operation.</returns>
  public ObjectAceFlags ObjectAceFlags { get; set; }

  /// <summary>Gets or sets the GUID of the object type associated with this `System.Security.AccessControl.ObjectAce` object.</summary>
  /// <returns>The GUID of the object type associated with this `System.Security.AccessControl.ObjectAce` object.</returns>
  public Guid ObjectAceType { get; set; }

  /// <summary>Initiates a new instance of the `System.Security.AccessControl.ObjectAce` class.</summary>
  /// <param name="aceFlags">The inheritance, inheritance propagation, and auditing conditions for the new Access Control Entry (ACE).</param>
  /// <param name="qualifier">The use of the new ACE.</param>
  /// <param name="accessMask">The access mask for the ACE.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` associated with the new ACE.</param>
  /// <param name="flags">Whether the `type` and `inheritedType` parameters contain valid object GUIDs.</param>
  /// <param name="type">A GUID that identifies the object type to which the new ACE applies.</param>
  /// <param name="inheritedType">A GUID that identifies the object type that can inherit the new ACE.</param>
  /// <param name="isCallback">`true` if the new ACE is a callback type ACE.</param>
  /// <param name="opaque">Opaque data associated with the new ACE. This is allowed only for callback ACE types. The length of this array must not be greater than the return value of the `System.Security.AccessControl.ObjectAce.MaxOpaqueLength(System.Boolean)` method.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The qualifier parameter contains an invalid value or the length of the value of the opaque parameter is greater than the return value of the `System.Security.AccessControl.ObjectAce.MaxOpaqueLength(System.Boolean)` method.</exception>
  public ObjectAce(AceFlags aceFlags, AceQualifier qualifier, int accessMask, SecurityIdentifier sid, ObjectAceFlags flags, Guid type, Guid inheritedType, bool isCallback, byte[] opaque);

  /// <summary>Marshals the contents of the `System.Security.AccessControl.ObjectAce` object into the specified byte array beginning at the specified offset.</summary>
  /// <param name="binaryForm">The byte array into which the contents of the `System.Security.AccessControl.ObjectAce` is marshaled.</param>
  /// <param name="offset">The offset at which to start marshaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is negative or too high to allow the entire `System.Security.AccessControl.ObjectAce` to be copied into `binaryForm`.</exception>
  public void GetBinaryForm(byte[] binaryForm, int offset);

  /// <summary>Returns the maximum allowed length, in bytes, of an opaque data BLOB for callback Access Control Entries (ACEs).</summary>
  /// <param name="isCallback">True if the `System.Security.AccessControl.ObjectAce` is a callback ACE type.</param>
  /// <returns>The maximum allowed length, in bytes, of an opaque data BLOB for callback Access Control Entries (ACEs).</returns>
  public static int MaxOpaqueLength(bool isCallback);
}

using System.Security.AccessControl;

/// <summary>Represents an access control list (ACL) and is the base class for the `System.Security.AccessControl.DiscretionaryAcl` and `System.Security.AccessControl.SystemAcl` classes.</summary>
public class CommonAcl : GenericAcl {

  /// <summary>Gets the length, in bytes, of the binary representation of the current `System.Security.AccessControl.CommonAcl` object. This length should be used before marshaling the access control list (ACL) into a binary array by using the `System.Security.AccessControl.CommonAcl.GetBinaryForm(System.Byte[],System.Int32)` method.</summary>
  /// <returns>The length, in bytes, of the binary representation of the current `System.Security.AccessControl.CommonAcl` object.</returns>
  public int BinaryLength { get; }

  /// <summary>Gets the number of access control entries (ACEs) in the current `System.Security.AccessControl.CommonAcl` object.</summary>
  /// <returns>The number of ACEs in the current `System.Security.AccessControl.CommonAcl` object.</returns>
  public int Count { get; }

  /// <summary>Gets a Boolean value that specifies whether the access control entries (ACEs) in the current `System.Security.AccessControl.CommonAcl` object are in canonical order.</summary>
  /// <returns>`true` if the ACEs in the current `System.Security.AccessControl.CommonAcl` object are in canonical order; otherwise, `false`.</returns>
  public bool IsCanonical { get; }

  /// <summary>Sets whether the `System.Security.AccessControl.CommonAcl` object is a container.</summary>
  /// <returns>`true` if the current `System.Security.AccessControl.CommonAcl` object is a container.</returns>
  public bool IsContainer { get; }

  /// <summary>Sets whether the current `System.Security.AccessControl.CommonAcl` object is a directory object access control list (ACL).</summary>
  /// <returns>`true` if the current `System.Security.AccessControl.CommonAcl` object is a directory object ACL.</returns>
  public bool IsDS { get; }

  /// <summary>Gets or sets the `System.Security.AccessControl.CommonAce` at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Security.AccessControl.CommonAce` to get or set.</param>
  /// <returns>The `System.Security.AccessControl.CommonAce` at the specified index.</returns>
  public GenericAce Item { get; set; }

  /// <summary>Gets the revision level of the `System.Security.AccessControl.CommonAcl`.</summary>
  /// <returns>A byte value that specifies the revision level of the `System.Security.AccessControl.CommonAcl`.</returns>
  public byte Revision { get; }

  /// <summary>Marshals the contents of the `System.Security.AccessControl.CommonAcl` object into the specified byte array beginning at the specified offset.</summary>
  /// <param name="binaryForm">The byte array into which the contents of the `System.Security.AccessControl.CommonAcl` is marshaled.</param>
  /// <param name="offset">The offset at which to start marshaling.</param>
  public void GetBinaryForm(byte[] binaryForm, int offset);

  /// <summary>Removes all access control entries (ACEs) contained by this `System.Security.AccessControl.CommonAcl` object that are associated with the specified `System.Security.Principal.SecurityIdentifier` object.</summary>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` object to check for.</param>
  public void Purge(SecurityIdentifier sid);

  /// <summary>Removes all inherited access control entries (ACEs) from this `System.Security.AccessControl.CommonAcl` object.</summary>
  public void RemoveInheritedAces();
}

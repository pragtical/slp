using System.Security.AccessControl;

/// <summary>Represents an Access Control Entry (ACE), and is the base class for all other ACE classes.</summary>
public class GenericAce {

  /// <summary>Gets or sets the `System.Security.AccessControl.AceFlags` associated with this `System.Security.AccessControl.GenericAce` object.</summary>
  /// <returns>The `System.Security.AccessControl.AceFlags` associated with this `System.Security.AccessControl.GenericAce` object.</returns>
  public AceFlags AceFlags { get; set; }

  /// <summary>Gets the type of this Access Control Entry (ACE).</summary>
  /// <returns>The type of this ACE.</returns>
  public AceType AceType { get; }

  /// <summary>Gets the audit information associated with this Access Control Entry (ACE).</summary>
  /// <returns>The audit information associated with this Access Control Entry (ACE).</returns>
  public AuditFlags AuditFlags { get; }

  /// <summary>Gets the length, in bytes, of the binary representation of the current `System.Security.AccessControl.GenericAce` object. This length should be used before marshaling the ACL into a binary array with the `System.Security.AccessControl.GenericAce.GetBinaryForm(System.Byte[],System.Int32)` method.</summary>
  /// <returns>The length, in bytes, of the binary representation of the current `System.Security.AccessControl.GenericAce` object.</returns>
  public int BinaryLength { get; }

  /// <summary>Gets flags that specify the inheritance properties of this Access Control Entry (ACE).</summary>
  /// <returns>Flags that specify the inheritance properties of this ACE.</returns>
  public InheritanceFlags InheritanceFlags { get; }

  /// <summary>Gets a Boolean value that specifies whether this Access Control Entry (ACE) is inherited or is set explicitly.</summary>
  /// <returns>`true` if this ACE is inherited; otherwise, `false`.</returns>
  public bool IsInherited { get; }

  /// <summary>Gets flags that specify the inheritance propagation properties of this Access Control Entry (ACE).</summary>
  /// <returns>Flags that specify the inheritance propagation properties of this ACE.</returns>
  public PropagationFlags PropagationFlags { get; }

  /// <summary>Creates a deep copy of this Access Control Entry (ACE).</summary>
  /// <returns>The `System.Security.AccessControl.GenericAce` object that this method creates.</returns>
  public GenericAce Copy();

  /// <summary>Creates a `System.Security.AccessControl.GenericAce` object from the specified binary data.</summary>
  /// <param name="binaryForm">The binary data from which to create the new `System.Security.AccessControl.GenericAce` object.</param>
  /// <param name="offset">The offset at which to begin unmarshaling.</param>
  /// <returns>The `System.Security.AccessControl.GenericAce` object this method creates.</returns>
  public static GenericAce CreateFromBinaryForm(byte[] binaryForm, int offset);

  /// <summary>Determines whether the specified `System.Security.AccessControl.GenericAce` object is equal to the current `System.Security.AccessControl.GenericAce` object.</summary>
  /// <param name="o">The `System.Security.AccessControl.GenericAce` object to compare to the current `System.Security.AccessControl.GenericAce` object.</param>
  /// <returns>`true` if the specified `System.Security.AccessControl.GenericAce` object is equal to the current `System.Security.AccessControl.GenericAce` object; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Marshals the contents of the `System.Security.AccessControl.GenericAce` object into the specified byte array beginning at the specified offset.</summary>
  /// <param name="binaryForm">The byte array into which the contents of the `System.Security.AccessControl.GenericAce` is marshaled.</param>
  /// <param name="offset">The offset at which to start marshaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is negative or too high to allow the entire `System.Security.AccessControl.GenericAcl` to be copied into `binaryForm`.</exception>
  public void GetBinaryForm(byte[] binaryForm, int offset);

  /// <summary>Serves as a hash function for the `System.Security.AccessControl.GenericAce` class. The `System.Security.AccessControl.GenericAce.GetHashCode` method is suitable for use in hashing algorithms and data structures like a hash table.</summary>
  /// <returns>A hash code for the current `System.Security.AccessControl.GenericAce` object.</returns>
  public int GetHashCode();
}

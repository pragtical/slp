using System.Security.AccessControl;

/// <summary>Represents a compound Access Control Entry (ACE).</summary>
public class CompoundAce : KnownAce {

  /// <summary>Gets the length, in bytes, of the binary representation of the current `System.Security.AccessControl.CompoundAce` object. This length should be used before marshaling the ACL into a binary array with the `System.Security.AccessControl.CompoundAce.GetBinaryForm(System.Byte[],System.Int32)` method.</summary>
  /// <returns>The length, in bytes, of the binary representation of the current `System.Security.AccessControl.CompoundAce` object.</returns>
  public int BinaryLength { get; }

  /// <summary>Gets or sets the type of this `System.Security.AccessControl.CompoundAce` object.</summary>
  /// <returns>The type of this `System.Security.AccessControl.CompoundAce` object.</returns>
  public CompoundAceType CompoundAceType { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.CompoundAce` class.</summary>
  /// <param name="flags">Contains flags that specify information about the inheritance, inheritance propagation, and auditing conditions for the new Access Control Entry (ACE).</param>
  /// <param name="accessMask">The access mask for the ACE.</param>
  /// <param name="compoundAceType">A value from the `System.Security.AccessControl.CompoundAceType` enumeration.</param>
  /// <param name="sid">The `System.Security.Principal.SecurityIdentifier` associated with the new ACE.</param>
  public CompoundAce(AceFlags flags, int accessMask, CompoundAceType compoundAceType, SecurityIdentifier sid);

  /// <summary>Marshals the contents of the `System.Security.AccessControl.CompoundAce` object into the specified byte array beginning at the specified offset.</summary>
  /// <param name="binaryForm">The byte array into which the contents of the `System.Security.AccessControl.CompoundAce` is marshaled.</param>
  /// <param name="offset">The offset at which to start marshaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is negative or too high to allow the entire `System.Security.AccessControl.CompoundAce` to be copied into `binaryForm`.</exception>
  public void GetBinaryForm(byte[] binaryForm, int offset);
}

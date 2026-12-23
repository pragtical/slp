using System.Security.AccessControl;

/// <summary>Represents an Access Control Entry (ACE) that is not defined by one of the members of the `System.Security.AccessControl.AceType` enumeration.</summary>
public class CustomAce : GenericAce {

  /// <summary>Returns the maximum allowed length of an opaque data blob for this `System.Security.AccessControl.CustomAce` object.</summary>
  public static int MaxOpaqueLength;

  /// <summary>Gets the length, in bytes, of the binary representation of the current `System.Security.AccessControl.CustomAce` object. This length should be used before marshaling the ACL into a binary array with the `System.Security.AccessControl.CustomAce.GetBinaryForm(System.Byte[],System.Int32)` method.</summary>
  /// <returns>The length, in bytes, of the binary representation of the current `System.Security.AccessControl.CustomAce` object.</returns>
  public int BinaryLength { get; }

  /// <summary>Gets the length of the opaque data associated with this `System.Security.AccessControl.CustomAce` object.</summary>
  /// <returns>The length of the opaque callback data.</returns>
  public int OpaqueLength { get; }

  /// <summary>Initializes a new instance of the `System.Security.AccessControl.CustomAce` class.</summary>
  /// <param name="type">Type of the new Access Control Entry (ACE). This value must be greater than `System.Security.AccessControl.AceType.MaxDefinedAceType`.</param>
  /// <param name="flags">Flags that specify information about the inheritance, inheritance propagation, and auditing conditions for the new ACE.</param>
  /// <param name="opaque">An array of byte values that contains the data for the new ACE. This value can be `null`. The length of this array must not be greater than the value of the `System.Security.AccessControl.CustomAce.MaxOpaqueLength` field, and must be a multiple of four.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of the `type` parameter is not greater than `System.Security.AccessControl.AceType.MaxDefinedAceType` or the length of the `opaque` array is either greater than the value of the `System.Security.AccessControl.CustomAce.MaxOpaqueLength` field or not a multiple of four.</exception>
  public CustomAce(AceType type, AceFlags flags, byte[] opaque);

  /// <summary>Marshals the contents of the `System.Security.AccessControl.CustomAce` object into the specified byte array beginning at the specified offset.</summary>
  /// <param name="binaryForm">The byte array into which the contents of the `System.Security.AccessControl.CustomAce` is marshaled.</param>
  /// <param name="offset">The offset at which to start marshaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is negative or too high to allow the entire `System.Security.AccessControl.CustomAce` to be copied into `binaryForm`.</exception>
  public void GetBinaryForm(byte[] binaryForm, int offset);

  /// <summary>Returns the opaque data associated with this `System.Security.AccessControl.CustomAce` object.</summary>
  /// <returns>An array of byte values that represents the opaque data associated with this `System.Security.AccessControl.CustomAce` object.</returns>
  public byte[] GetOpaque();

  /// <summary>Sets the opaque callback data associated with this `System.Security.AccessControl.CustomAce` object.</summary>
  /// <param name="opaque">An array of byte values that represents the opaque callback data for this `System.Security.AccessControl.CustomAce` object.</param>
  public void SetOpaque(byte[] opaque);
}

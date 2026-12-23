using System.Security.AccessControl;

/// <summary>Represents an access control list (ACL) and is the base class for the `System.Security.AccessControl.CommonAcl`, `System.Security.AccessControl.DiscretionaryAcl`, `System.Security.AccessControl.RawAcl`, and `System.Security.AccessControl.SystemAcl` classes.</summary>
public class GenericAcl {

  /// <summary>The revision level of the current `System.Security.AccessControl.GenericAcl`. This value is returned by the `System.Security.AccessControl.GenericAcl.Revision` property for Access Control Lists (ACLs) that are not associated with Directory Services objects.</summary>
  public static byte AclRevision;

  /// <summary>The revision level of the current `System.Security.AccessControl.GenericAcl`. This value is returned by the `System.Security.AccessControl.GenericAcl.Revision` property for Access Control Lists (ACLs) that are associated with Directory Services objects.</summary>
  public static byte AclRevisionDS;

  /// <summary>The maximum allowed binary length of a `System.Security.AccessControl.GenericAcl` object.</summary>
  public static int MaxBinaryLength;

  /// <summary>Gets the length, in bytes, of the binary representation of the current `System.Security.AccessControl.GenericAcl` object. This length should be used before marshaling the ACL into a binary array with the `System.Security.AccessControl.GenericAcl.GetBinaryForm(System.Byte[],System.Int32)` method.</summary>
  /// <returns>The length, in bytes, of the binary representation of the current `System.Security.AccessControl.GenericAcl` object.</returns>
  public int BinaryLength { get; }

  /// <summary>Gets the number of access control entries (ACEs) in the current `System.Security.AccessControl.GenericAcl` object.</summary>
  /// <returns>The number of ACEs in the current `System.Security.AccessControl.GenericAcl` object.</returns>
  public int Count { get; }

  /// <summary>This property is always set to `false`. It is implemented only because it is required for the implementation of the `System.Collections.ICollection` interface.</summary>
  /// <returns>Always `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the `System.Security.AccessControl.GenericAce` at the specified index.</summary>
  /// <param name="index">The zero-based index of the `System.Security.AccessControl.GenericAce` to get or set.</param>
  /// <returns>The `System.Security.AccessControl.GenericAce` at the specified index.</returns>
  public GenericAce Item { get; set; }

  /// <summary>Gets the revision level of the `System.Security.AccessControl.GenericAcl`.</summary>
  /// <returns>A byte value that specifies the revision level of the `System.Security.AccessControl.GenericAcl`.</returns>
  public byte Revision { get; }

  /// <summary>This property always returns `null`. It is implemented only because it is required for the implementation of the `System.Collections.ICollection` interface.</summary>
  /// <returns>Always returns `null`.</returns>
  public object SyncRoot { get; }

  /// <summary>Copies each `System.Security.AccessControl.GenericAce` of the current `System.Security.AccessControl.GenericAcl` into the specified array.</summary>
  /// <param name="array">The array into which copies of the `System.Security.AccessControl.GenericAce` objects contained by the current `System.Security.AccessControl.GenericAcl` are placed.</param>
  /// <param name="index">The zero-based index of `array` where the copying begins.</param>
  public void CopyTo(GenericAce[] array, int index);

  /// <summary>Marshals the contents of the `System.Security.AccessControl.GenericAcl` object into the specified byte array beginning at the specified offset.</summary>
  /// <param name="binaryForm">The byte array into which the contents of the `System.Security.AccessControl.GenericAcl` is marshaled.</param>
  /// <param name="offset">The offset at which to start marshaling.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` is negative or too high to allow the entire `System.Security.AccessControl.GenericAcl` to be copied into `binaryForm`.</exception>
  public void GetBinaryForm(byte[] binaryForm, int offset);

  /// <summary>Retrieves an object that you can use to iterate through the access control entries (ACEs) in an access control list (ACL).</summary>
  /// <returns>An enumerator object.</returns>
  public AceEnumerator GetEnumerator();
}

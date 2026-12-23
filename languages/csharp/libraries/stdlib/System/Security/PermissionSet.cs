using System.Security;

/// <summary>Represents a collection that can contain many different types of permissions.</summary>
public class PermissionSet {

  /// <summary>Gets the number of permission objects contained in the permission set.</summary>
  /// <returns>The number of permission objects contained in the `System.Security.PermissionSet`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the collection is read-only.</summary>
  /// <returns>Always `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether the collection is guaranteed to be thread safe.</summary>
  /// <returns>Always `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets the root object of the current collection.</summary>
  /// <returns>The root object of the current collection.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Security.PermissionSet` class with the specified `System.Security.Permissions.PermissionState`.</summary>
  /// <param name="state">One of the enumeration values that specifies the permission set's access to resources.</param>
  /// <exception cref="T:System.ArgumentException">The `state` parameter is not a valid `System.Security.Permissions.PermissionState`.</exception>
  public PermissionSet(PermissionState state);

  /// <summary>Initializes a new instance of the `System.Security.PermissionSet` class with initial values taken from the `permSet` parameter.</summary>
  /// <param name="permSet">The set from which to take the value of the new `System.Security.PermissionSet`, or `null` to create an empty `System.Security.PermissionSet`.</param>
  public PermissionSet(PermissionSet permSet);

  /// <summary>Adds a specified permission to the `System.Security.PermissionSet`.</summary>
  /// <param name="perm">The permission to add.</param>
  /// <exception cref="T:System.InvalidOperationException">The method is called from a `System.Security.ReadOnlyPermissionSet`.</exception>
  /// <returns>The union of the permission added and any permission of the same type that already exists in the `System.Security.PermissionSet`.</returns>
  public IPermission AddPermission(IPermission perm);

  /// <summary>Declares that the calling code can access the resource protected by a permission demand through the code that calls this method, even if callers higher in the stack have not been granted permission to access the resource. Using `System.Security.PermissionSet.Assert` can create security vulnerabilities.</summary>
  /// <exception cref="T:System.Security.SecurityException">The `System.Security.PermissionSet` instance asserted has not been granted to the asserting code. -or- There is already an active `System.Security.PermissionSet.Assert` for the current frame.</exception>
  public void Assert();

  /// <summary>Gets a value indicating whether the `System.Security.PermissionSet` contains permissions that are not derived from `System.Security.CodeAccessPermission`.</summary>
  /// <returns>`true` if the `System.Security.PermissionSet` contains permissions that are not derived from `System.Security.CodeAccessPermission`; otherwise, `false`.</returns>
  public bool ContainsNonCodeAccessPermissions();

  /// <summary>Converts an encoded `System.Security.PermissionSet` from one XML encoding format to another XML encoding format.</summary>
  /// <param name="inFormat">A string representing one of the following encoding formats: ASCII, Unicode, or Binary. Possible values are "XMLASCII" or "XML", "XMLUNICODE", and "BINARY".</param>
  /// <param name="inData">An XML-encoded permission set.</param>
  /// <param name="outFormat">A string representing one of the following encoding formats: ASCII, Unicode, or Binary. Possible values are "XMLASCII" or "XML", "XMLUNICODE", and "BINARY".</param>
  /// <exception cref="T:System.NotImplementedException">In all cases.</exception>
  /// <returns>An encrypted permission set with the specified output format.</returns>
  public static byte[] ConvertPermissionSet(string inFormat, byte[] inData, string outFormat);

  /// <summary>Creates a copy of the `System.Security.PermissionSet`.</summary>
  /// <returns>A copy of the `System.Security.PermissionSet`.</returns>
  public PermissionSet Copy();

  /// <summary>Copies the permission objects of the set to the indicated location in an `System.Array`.</summary>
  /// <param name="array">The target array to which to copy.</param>
  /// <param name="index">The starting position in the array to begin copying (zero based).</param>
  /// <exception cref="T:System.ArgumentNullException">The `array` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `array` parameter has more than one dimension.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The `index` parameter is out of the range of the `array` parameter.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Forces a `System.Security.SecurityException` at run time if all callers higher in the call stack have not been granted the permissions specified by the current instance.</summary>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call chain does not have the permission demanded.</exception>
  public void Demand();

  /// <summary>Causes any `System.Security.PermissionSet.Demand` that passes through the calling code for a permission that has an intersection with a permission of a type contained in the current `System.Security.PermissionSet` to fail.</summary>
  /// <exception cref="T:System.Security.SecurityException">A previous call to `System.Security.PermissionSet.Deny` has already restricted the permissions for the current stack frame.</exception>
  public void Deny();

  /// <summary>Determines whether the specified `System.Security.PermissionSet` or `System.Security.NamedPermissionSet` object is equal to the current `System.Security.PermissionSet`.</summary>
  /// <param name="o">The object to compare with the current `System.Security.PermissionSet`.</param>
  /// <returns>`true` if the specified object is equal to the current `System.Security.PermissionSet` object; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Reconstructs a security object with a specified state from an XML encoding.</summary>
  /// <param name="et">The XML encoding to use to reconstruct the security object.</param>
  /// <exception cref="T:System.ArgumentNullException">The `et` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `et` parameter is not a valid permission element. -or- The `et` parameter's version number is not supported.</exception>
  public void FromXml(SecurityElement et);

  /// <summary>Returns an enumerator for the permissions of the set.</summary>
  /// <returns>An enumerator object for the permissions of the set.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets a hash code for the `System.Security.PermissionSet` object that is suitable for use in hashing algorithms and data structures such as a hash table.</summary>
  /// <returns>A hash code for the current `System.Security.PermissionSet` object.</returns>
  public int GetHashCode();

  /// <summary>Gets a permission object of the specified type, if it exists in the set.</summary>
  /// <param name="permClass">The type of the desired permission object.</param>
  /// <returns>A copy of the permission object of the type specified by the `permClass` parameter contained in the `System.Security.PermissionSet`, or `null` if none exists.</returns>
  public IPermission GetPermission(Type permClass);

  /// <summary>Creates and returns a permission set that is the intersection of the current `System.Security.PermissionSet` and the specified `System.Security.PermissionSet`.</summary>
  /// <param name="other">A permission set to intersect with the current `System.Security.PermissionSet`.</param>
  /// <returns>A new permission set that represents the intersection of the current `System.Security.PermissionSet` and the specified target. This object is `null` if the intersection is empty.</returns>
  public PermissionSet Intersect(PermissionSet other);

  /// <summary>Gets a value indicating whether the `System.Security.PermissionSet` is empty.</summary>
  /// <returns>`true` if the `System.Security.PermissionSet` is empty; otherwise, `false`.</returns>
  public bool IsEmpty();

  /// <summary>Determines whether the current `System.Security.PermissionSet` is a subset of the specified `System.Security.PermissionSet`.</summary>
  /// <param name="target">The permission set to test for the subset relationship. This must be either a `System.Security.PermissionSet` or a `System.Security.NamedPermissionSet`.</param>
  /// <returns>`true` if the current `System.Security.PermissionSet` is a subset of the `target` parameter; otherwise, `false`.</returns>
  public bool IsSubsetOf(PermissionSet target);

  /// <summary>Determines whether the `System.Security.PermissionSet` is `Unrestricted`.</summary>
  /// <returns>`true` if the `System.Security.PermissionSet` is `Unrestricted`; otherwise, `false`.</returns>
  public bool IsUnrestricted();

  /// <summary>Causes any `System.Security.PermissionSet.Demand` that passes through the calling code for any `System.Security.PermissionSet` that is not a subset of the current `System.Security.PermissionSet` to fail.</summary>
  public void PermitOnly();

  /// <summary>Removes a permission of a certain type from the set.</summary>
  /// <param name="permClass">The type of permission to delete.</param>
  /// <exception cref="T:System.InvalidOperationException">The method is called from a `System.Security.ReadOnlyPermissionSet`.</exception>
  /// <returns>The permission removed from the set.</returns>
  public IPermission RemovePermission(Type permClass);

  /// <summary>Causes any previous `System.Security.CodeAccessPermission.Assert` for the current frame to be removed and no longer be in effect.</summary>
  /// <exception cref="T:System.InvalidOperationException">There is no previous `System.Security.CodeAccessPermission.Assert` for the current frame.</exception>
  public static void RevertAssert();

  /// <summary>Sets a permission to the `System.Security.PermissionSet`, replacing any existing permission of the same type.</summary>
  /// <param name="perm">The permission to set.</param>
  /// <exception cref="T:System.InvalidOperationException">The method is called from a `System.Security.ReadOnlyPermissionSet`.</exception>
  /// <returns>The set permission.</returns>
  public IPermission SetPermission(IPermission perm);

  /// <summary>Returns a string representation of the `System.Security.PermissionSet`.</summary>
  /// <returns>A representation of the `System.Security.PermissionSet`.</returns>
  public string ToString();

  /// <summary>Creates an XML encoding of the security object and its current state.</summary>
  /// <returns>An XML encoding of the security object, including any state information.</returns>
  public SecurityElement ToXml();

  /// <summary>Creates a `System.Security.PermissionSet` that is the union of the current `System.Security.PermissionSet` and the specified `System.Security.PermissionSet`.</summary>
  /// <param name="other">The permission set to form the union with the current `System.Security.PermissionSet`.</param>
  /// <returns>A new permission set that represents the union of the current `System.Security.PermissionSet` and the specified `System.Security.PermissionSet`.</returns>
  public PermissionSet Union(PermissionSet other);
}

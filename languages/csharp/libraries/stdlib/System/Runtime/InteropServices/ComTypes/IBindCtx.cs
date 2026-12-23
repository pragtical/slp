using System.Runtime.InteropServices.ComTypes;

/// <summary>Provides the managed definition of the `IBindCtx` interface.</summary>
public interface IBindCtx {

  /// <summary>Enumerates the strings that are the keys of the internally maintained table of contextual object parameters.</summary>
  /// <param name="ppenum">When this method returns, contains a reference to the object parameter enumerator. This parameter is passed uninitialized.</param>
  public void EnumObjectParam(out IEnumString ppenum);

  /// <summary>Returns the current binding options stored in the current bind context.</summary>
  /// <param name="pbindopts">A pointer to the structure to receive the binding options.</param>
  public void GetBindOptions(ref BIND_OPTS pbindopts);

  /// <summary>Looks up the given key in the internally maintained table of contextual object parameters and returns the corresponding object, if one exists.</summary>
  /// <param name="pszKey">The name of the object to search for.</param>
  /// <param name="ppunk">When this method returns, contains the object interface pointer. This parameter is passed uninitialized.</param>
  public void GetObjectParam(string pszKey, out object ppunk);

  /// <summary>Returns access to the Running Object Table (ROT) relevant to this binding process.</summary>
  /// <param name="pprot">When this method returns, contains a reference to the Running Object Table (ROT). This parameter is passed uninitialized.</param>
  public void GetRunningObjectTable(out IRunningObjectTable pprot);

  /// <summary>Registers the passed object as one of the objects that has been bound during a moniker operation and that should be released when the operation is complete.</summary>
  /// <param name="punk">The object to register for release.</param>
  public void RegisterObjectBound(object punk);

  /// <summary>Registers the specified object pointer under the specified name in the internally maintained table of object pointers.</summary>
  /// <param name="pszKey">The name to register `punk` with.</param>
  /// <param name="punk">The object to register.</param>
  public void RegisterObjectParam(string pszKey, object punk);

  /// <summary>Releases all the objects currently registered with the bind context by using the `System.Runtime.InteropServices.ComTypes.IBindCtx.RegisterObjectBound(System.Object)` method.</summary>
  public void ReleaseBoundObjects();

  /// <summary>Removes the object from the set of registered objects that need to be released.</summary>
  /// <param name="punk">The object to unregister for release.</param>
  public void RevokeObjectBound(object punk);

  /// <summary>Revokes the registration of the object currently found under the specified key in the internally maintained table of contextual object parameters, if that key is currently registered.</summary>
  /// <param name="pszKey">The key to unregister.</param>
  /// <returns>An `S_OK``HRESULT` value if the specified key was successfully removed from the table; otherwise, an `S_FALSE``HRESULT` value.</returns>
  public int RevokeObjectParam(string pszKey);

  /// <summary>Stores a block of parameters in the bind context. These parameters will apply to later `UCOMIMoniker` operations that use this bind context.</summary>
  /// <param name="pbindopts">The structure containing the binding options to set.</param>
  public void SetBindOptions(ref BIND_OPTS pbindopts);
}

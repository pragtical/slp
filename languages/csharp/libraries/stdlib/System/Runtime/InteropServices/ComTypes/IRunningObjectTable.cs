using System.Runtime.InteropServices.ComTypes;

/// <summary>Provides the managed definition of the `IRunningObjectTable` interface.</summary>
public interface IRunningObjectTable {

  /// <summary>Enumerates the objects currently registered as running.</summary>
  /// <param name="ppenumMoniker">When this method returns, contains the new enumerator for the Running Object Table (ROT). This parameter is passed uninitialized.</param>
  public void EnumRunning(out IEnumMoniker ppenumMoniker);

  /// <summary>Returns the registered object if the supplied object name is registered as running.</summary>
  /// <param name="pmkObjectName">A reference to the moniker to search for in the Running Object Table (ROT).</param>
  /// <param name="ppunkObject">When this method returns, contains the requested running object. This parameter is passed uninitialized.</param>
  /// <returns>An `HRESULT` value that indicates the success or failure of the operation.</returns>
  public int GetObject(IMoniker pmkObjectName, out object ppunkObject);

  /// <summary>Searches for this moniker in the Running Object Table (ROT) and reports the recorded time of change, if present.</summary>
  /// <param name="pmkObjectName">A reference to the moniker to search for in the Running Object Table (ROT).</param>
  /// <param name="pfiletime">When this object returns, contains the objects last change time. This parameter is passed uninitialized.</param>
  /// <returns>An `HRESULT` value that indicates the success or failure of the operation.</returns>
  public int GetTimeOfLastChange(IMoniker pmkObjectName, out FILETIME pfiletime);

  /// <summary>Determines whether the specified moniker is currently registered in the Running Object Table (ROT).</summary>
  /// <param name="pmkObjectName">A reference to the moniker to search for in the Running Object Table (ROT).</param>
  /// <returns>An `HRESULT` value that indicates the success or failure of the operation.</returns>
  public int IsRunning(IMoniker pmkObjectName);

  /// <summary>Notes the time that a particular object changed so `IMoniker::GetTimeOfLastChange` can report an appropriate change time.</summary>
  /// <param name="dwRegister">The Running Object Table (ROT) entry of the changed object.</param>
  /// <param name="pfiletime">A reference to the object's last change time.</param>
  public void NoteChangeTime(int dwRegister, ref FILETIME pfiletime);

  /// <summary>Registers that the supplied object has entered the running state.</summary>
  /// <param name="grfFlags">Specifies whether the Running Object Table's (ROT) reference to `punkObject` is weak or strong, and controls access to the object through its entry in the ROT.</param>
  /// <param name="punkObject">A reference to the object being registered as running.</param>
  /// <param name="pmkObjectName">A reference to the moniker that identifies `punkObject`.</param>
  /// <returns>A value that can be used to identify this ROT entry in subsequent calls to `System.Runtime.InteropServices.ComTypes.IRunningObjectTable.Revoke(System.Int32)` or `System.Runtime.InteropServices.ComTypes.IRunningObjectTable.NoteChangeTime(System.Int32,System.Runtime.InteropServices.ComTypes.FILETIME@)`.</returns>
  public int Register(int grfFlags, object punkObject, IMoniker pmkObjectName);

  /// <summary>Unregisters the specified object from the Running Object Table (ROT).</summary>
  /// <param name="dwRegister">The Running Object Table (ROT) entry to revoke.</param>
  public void Revoke(int dwRegister);
}

using System.Runtime.InteropServices.ComTypes;

/// <summary>Provides the managed definition of the `IPersistFile` interface, with functionality from `IPersist`.</summary>
public interface IPersistFile {

  /// <summary>Retrieves the class identifier (CLSID) of an object.</summary>
  /// <param name="pClassID">When this method returns, contains a reference to the CLSID. This parameter is passed uninitialized.</param>
  public void GetClassID(out Guid pClassID);

  /// <summary>Retrieves either the absolute path to the current working file of the object or, if there is no current working file, the default file name prompt of the object.</summary>
  /// <param name="ppszFileName">When this method returns, contains the address of a pointer to a zero-terminated string containing the path for the current file, or the default file name prompt (such as *.txt). This parameter is passed uninitialized.</param>
  public void GetCurFile(out string ppszFileName);

  /// <summary>Checks an object for changes since it was last saved to its current file.</summary>
  /// <returns>`S_OK` if the file has changed since it was last saved; `S_FALSE` if the file has not changed since it was last saved.</returns>
  public int IsDirty();

  /// <summary>Opens the specified file and initializes an object from the file contents.</summary>
  /// <param name="pszFileName">A zero-terminated string containing the absolute path of the file to open.</param>
  /// <param name="dwMode">A combination of values from the `STGM` enumeration to indicate the access mode in which to open `pszFileName`.</param>
  public void Load(string pszFileName, int dwMode);

  /// <summary>Saves a copy of the object into the specified file.</summary>
  /// <param name="pszFileName">A zero-terminated string containing the absolute path of the file to which the object is saved.</param>
  /// <param name="fRemember">`true` to used the `pszFileName` parameter as the current working file; otherwise `false`.</param>
  public void Save(string pszFileName, bool fRemember);

  /// <summary>Notifies the object that it can write to its file.</summary>
  /// <param name="pszFileName">The absolute path of the file where the object was previously saved.</param>
  public void SaveCompleted(string pszFileName);
}

using System.Reflection;

/// <summary>Provides a remotable version of the `AssemblyName`.</summary>
public class AssemblyNameProxy : MarshalByRefObject {

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyNameProxy` class.</summary>
  public AssemblyNameProxy();

  /// <summary>Gets the `AssemblyName` for a given file.</summary>
  /// <param name="assemblyFile">The assembly file for which to get the `AssemblyName`.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assemblyFile` is empty.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly.</exception>
  /// <returns>An `AssemblyName` object representing the given file.</returns>
  public AssemblyName GetAssemblyName(string assemblyFile);
}

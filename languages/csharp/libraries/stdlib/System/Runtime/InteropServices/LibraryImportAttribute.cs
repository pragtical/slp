using System.Runtime.InteropServices;

/// <summary>Indicates that a source generator should create a function for marshalling arguments instead of relying on the runtime to generate an equivalent marshalling function at run time.</summary>
public class LibraryImportAttribute : Attribute {

  /// <summary>Gets the name of the library containing the import.</summary>
  public string LibraryName { get; }

  /// <summary>Gets or sets the name of the entry point to be called.</summary>
  public string EntryPoint { get; set; }

  /// <summary>Gets or sets a value that specifies whether the callee sets an error (`SetLastError` on Windows or `errno` on other platforms) before returning from the attributed method.</summary>
  public bool SetLastError { get; set; }

  /// <summary>Gets or sets an object that specifies how to marshal string arguments to the method.</summary>
  public StringMarshalling StringMarshalling { get; set; }

  /// <summary>Gets or sets the `System.Type` used to control how string arguments to the method are marshalled.</summary>
  public Type StringMarshallingCustomType { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.LibraryImportAttribute`.</summary>
  /// <param name="libraryName">Name of the library containing the import.</param>
  public LibraryImportAttribute(string libraryName);
}

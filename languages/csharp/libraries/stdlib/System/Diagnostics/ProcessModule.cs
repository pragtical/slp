using System.Diagnostics;

/// <summary>Represents a .dll or .exe file that is loaded into a particular process.</summary>
public class ProcessModule : Component {

  /// <summary>Gets the memory address where the module was loaded.</summary>
  /// <returns>The load address of the module.</returns>
  public IntPtr BaseAddress { get; }

  /// <summary>Gets the memory address for the function that runs when the system loads and runs the module.</summary>
  /// <returns>The entry point of the module.</returns>
  public IntPtr EntryPointAddress { get; }

  /// <summary>Gets the full path to the module.</summary>
  /// <returns>The fully qualified path that defines the location of the module.</returns>
  public string FileName { get; }

  /// <summary>Gets version information about the module.</summary>
  /// <returns>A `System.Diagnostics.FileVersionInfo` that contains the module's version information.</returns>
  public FileVersionInfo FileVersionInfo { get; }

  /// <summary>Gets the amount of memory that is required to load the module.</summary>
  /// <returns>The size, in bytes, of the memory that the module occupies.</returns>
  public int ModuleMemorySize { get; }

  /// <summary>Gets the name of the process module.</summary>
  /// <returns>The name of the module.</returns>
  public string ModuleName { get; }

  /// <summary>Converts the name of the module to a string.</summary>
  /// <returns>The value of the `System.Diagnostics.ProcessModule.ModuleName` property.</returns>
  public string ToString();
}

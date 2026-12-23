using System;

/// <summary>Provides data for the `System.AppDomain.AssemblyLoad` event.</summary>
public class AssemblyLoadEventArgs : EventArgs {

  /// <summary>Gets an `System.Reflection.Assembly` that represents the currently loaded assembly.</summary>
  /// <returns>An instance of `System.Reflection.Assembly` that represents the currently loaded assembly.</returns>
  public Assembly LoadedAssembly { get; }

  /// <summary>Initializes a new instance of the `System.AssemblyLoadEventArgs` class using the specified `System.Reflection.Assembly`.</summary>
  /// <param name="loadedAssembly">An instance that represents the currently loaded assembly.</param>
  public AssemblyLoadEventArgs(Assembly loadedAssembly);
}

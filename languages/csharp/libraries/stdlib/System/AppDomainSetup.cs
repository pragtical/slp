using System;

/// <summary>Represents assembly binding information that can be added to an instance of `System.AppDomain`.</summary>
public class AppDomainSetup {

  /// <summary>Gets the name of the directory containing the application.</summary>
  /// <returns>The name of the application base directory.</returns>
  public string ApplicationBase { get; }

  /// <summary>Gets (or, in .NET Framework, sets) a string that specifies the target framework in a format that can be parsed by the `System.Runtime.Versioning.FrameworkName.#ctor(System.String)` constructor.</summary>
  /// <returns>The target framework of the executable that started the process.</returns>
  public string TargetFrameworkName { get; }
}

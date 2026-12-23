using System.ComponentModel;

/// <summary>Specifies whether the Visual Studio Custom Action Installer or the Installutil.exe (Installer Tool) should be invoked when the assembly is installed.</summary>
public class RunInstallerAttribute : Attribute {

  /// <summary>Specifies the default visibility, which is `System.ComponentModel.RunInstallerAttribute.No`. This `static` field is read-only.</summary>
  public static RunInstallerAttribute Default;

  /// <summary>Specifies that the Visual Studio Custom Action Installer or the Installutil.exe (Installer Tool) should not be invoked when the assembly is installed. This `static` field is read-only.</summary>
  public static RunInstallerAttribute No;

  /// <summary>Specifies that the Visual Studio Custom Action Installer or the Installutil.exe (Installer Tool) should be invoked when the assembly is installed. This `static` field is read-only.</summary>
  public static RunInstallerAttribute Yes;

  /// <summary>Gets a value indicating whether an installer should be invoked during installation of an assembly.</summary>
  /// <returns>`true` if an installer should be invoked during installation of an assembly; otherwise, `false`.</returns>
  public bool RunInstaller { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.RunInstallerAttribute` class.</summary>
  /// <param name="runInstaller">`true` if an installer should be invoked during installation of an assembly; otherwise, `false`.</param>
  public RunInstallerAttribute(bool runInstaller);

  /// <summary>Determines whether the value of the specified `System.ComponentModel.RunInstallerAttribute` is equivalent to the current `System.ComponentModel.RunInstallerAttribute`.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the specified `System.ComponentModel.RunInstallerAttribute` is equal to the current `System.ComponentModel.RunInstallerAttribute`; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Generates a hash code for the current `System.ComponentModel.RunInstallerAttribute`.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.RunInstallerAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}

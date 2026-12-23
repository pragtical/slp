using System.ComponentModel;

/// <summary>Specifies the installer for a type that installs components.</summary>
public class InstallerTypeAttribute : Attribute {

  /// <summary>Gets the type of installer associated with this attribute.</summary>
  /// <returns>A `System.Type` that represents the type of installer associated with this attribute, or `null` if an installer does not exist.</returns>
  public Type InstallerType { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.InstallerTypeAttribute` class with the name of the component's installer type.</summary>
  /// <param name="typeName">The name of a `System.Type` that represents the installer for the component this attribute is bound to. This class must implement `System.ComponentModel.Design.IDesigner`.</param>
  public InstallerTypeAttribute(string typeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.InstallerTypeAttribute` class, when given a `System.Type` that represents the installer for a component.</summary>
  /// <param name="installerType">A `System.Type` that represents the installer for the component this attribute is bound to. This class must implement `System.ComponentModel.Design.IDesigner`.</param>
  public InstallerTypeAttribute(Type installerType);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.InstallerTypeAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hashcode for this object.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.InstallerTypeAttribute`.</returns>
  public int GetHashCode();
}

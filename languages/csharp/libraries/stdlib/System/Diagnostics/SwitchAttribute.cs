using System.Diagnostics;

/// <summary>Identifies a switch used in an assembly, class, or member.</summary>
public class SwitchAttribute : Attribute {

  /// <summary>Gets or sets the description of the switch.</summary>
  /// <returns>The description of the switch.</returns>
  public string SwitchDescription { get; set; }

  /// <summary>Gets or sets the display name of the switch.</summary>
  /// <exception cref="T:System.ArgumentNullException">`System.Diagnostics.SwitchAttribute.SwitchName` is set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`System.Diagnostics.SwitchAttribute.SwitchName` is set to an empty string.</exception>
  /// <returns>The display name of the switch.</returns>
  public string SwitchName { get; set; }

  /// <summary>Gets or sets the type of the switch.</summary>
  /// <exception cref="T:System.ArgumentNullException">`System.Diagnostics.SwitchAttribute.SwitchType` is set to `null`.</exception>
  /// <returns>The type of the switch.</returns>
  public Type SwitchType { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.SwitchAttribute` class, specifying the name and the type of the switch.</summary>
  /// <param name="switchName">The display name of the switch.</param>
  /// <param name="switchType">The type of the switch.</param>
  public SwitchAttribute(string switchName, Type switchType);

  /// <summary>Returns all switch attributes for the specified assembly.</summary>
  /// <param name="assembly">The assembly to check for switch attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`assembly` is `null`.</exception>
  /// <returns>An array that contains all the switch attributes for the assembly.</returns>
  public static SwitchAttribute[] GetAll(Assembly assembly);
}

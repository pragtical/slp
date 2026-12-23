using System.Reflection.Emit;

/// <summary>Creates or associates parameter information.</summary>
public class ParameterBuilder {

  /// <summary>Retrieves the attributes for this parameter.</summary>
  /// <returns>Read-only. Retrieves the attributes for this parameter.</returns>
  public int Attributes { get; }

  /// <summary>Retrieves whether this is an input parameter.</summary>
  /// <returns>Read-only. Retrieves whether this is an input parameter.</returns>
  public bool IsIn { get; }

  /// <summary>Retrieves whether this parameter is optional.</summary>
  /// <returns>Read-only. Specifies whether this parameter is optional.</returns>
  public bool IsOptional { get; }

  /// <summary>Retrieves whether this parameter is an output parameter.</summary>
  /// <returns>Read-only. Retrieves whether this parameter is an output parameter.</returns>
  public bool IsOut { get; }

  /// <summary>Retrieves the name of this parameter.</summary>
  /// <returns>Read-only. Retrieves the name of this parameter.</returns>
  public string Name { get; }

  /// <summary>Retrieves the signature position for this parameter.</summary>
  /// <returns>Read-only. Retrieves the signature position for this parameter.</returns>
  public int Position { get; }

  /// <summary>Sets the default value of the parameter.</summary>
  /// <param name="defaultValue">The default value of this parameter.</param>
  /// <exception cref="T:System.ArgumentException">The parameter is not one of the supported types. -or- The type of `defaultValue` does not match the type of the parameter. -or- The parameter is of type `System.Object` or other reference type, `defaultValue` is not `null`, and the value cannot be assigned to the reference type.</exception>
  public void SetConstant(object defaultValue);

  /// <summary>Set a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Set a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to define the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);
}

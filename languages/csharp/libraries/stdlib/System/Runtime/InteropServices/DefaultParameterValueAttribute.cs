using System.Runtime.InteropServices;

/// <summary>Sets the default value of a parameter when called from a language that supports default parameters. This class cannot be inherited.</summary>
public class DefaultParameterValueAttribute : Attribute {

  /// <summary>Gets the default value of a parameter.</summary>
  /// <returns>An object that represents the default value of a parameter.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.DefaultParameterValueAttribute` class with the default value of a parameter.</summary>
  /// <param name="value">An object that represents the default value of a parameter.</param>
  public DefaultParameterValueAttribute(object value);
}

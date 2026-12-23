using System.Runtime.Serialization;

/// <summary>Specifies that a field can be missing from a serialization stream so that the `System.Runtime.Serialization.Formatters.Binary.BinaryFormatter` and the `System.Runtime.Serialization.Formatters.Soap.SoapFormatter` does not throw an exception.</summary>
public class OptionalFieldAttribute : Attribute {

  /// <summary>Gets or sets a version number to indicate when the optional field was added.</summary>
  /// <returns>The version of the `System.Runtime.Serialization.OptionalFieldAttribute`.</returns>
  public int VersionAdded { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.OptionalFieldAttribute` class.</summary>
  public OptionalFieldAttribute();
}

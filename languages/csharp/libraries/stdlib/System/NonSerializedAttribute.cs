using System;

/// <summary>Indicates that a field of a serializable class should not be serialized. This class cannot be inherited.</summary>
public class NonSerializedAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.NonSerializedAttribute` class.</summary>
  public NonSerializedAttribute();
}

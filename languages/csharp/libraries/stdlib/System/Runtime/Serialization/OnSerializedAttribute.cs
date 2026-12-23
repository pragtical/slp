using System.Runtime.Serialization;

/// <summary>When applied to a method, specifies that the method is called after serialization of an object in an object graph. The order of serialization relative to other objects in the graph is non-deterministic.</summary>
public class OnSerializedAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.OnSerializedAttribute` class.</summary>
  public OnSerializedAttribute();
}

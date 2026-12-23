using System.Runtime.Serialization;

/// <summary>When applied to a method, specifies that the method is called during deserialization of an object in an object graph. The order of deserialization relative to other objects in the graph is non-deterministic.</summary>
public class OnDeserializingAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.OnDeserializingAttribute` class.</summary>
  public OnDeserializingAttribute();
}

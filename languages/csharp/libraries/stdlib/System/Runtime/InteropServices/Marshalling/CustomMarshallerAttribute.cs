using System.Runtime.InteropServices.Marshalling;

/// <summary>Indicates an entry point type for defining a marshaller.</summary>
public class CustomMarshallerAttribute : Attribute {

  /// <summary>Gets the managed type to marshal.</summary>
  public Type ManagedType { get; }

  /// <summary>Gets the type used for marshalling.</summary>
  public Type MarshallerType { get; }

  /// <summary>Gets the marshalling mode this attribute applies to.</summary>
  public MarshalMode MarshalMode { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.Marshalling.CustomMarshallerAttribute` class.</summary>
  /// <param name="managedType">The managed type to marshal.</param>
  /// <param name="marshalMode">The marshalling mode this attribute applies to.</param>
  /// <param name="marshallerType">The type used for marshalling.</param>
  public CustomMarshallerAttribute(Type managedType, MarshalMode marshalMode, Type marshallerType);

  /// <summary>Placeholder type for a generic parameter.</summary>
  public struct GenericPlaceholder {
  }
}

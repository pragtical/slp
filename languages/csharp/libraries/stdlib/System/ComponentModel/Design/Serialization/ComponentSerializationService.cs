using System.ComponentModel.Design.Serialization;

/// <summary>Provides the base class for serializing a set of components or serializable objects into a serialization store.</summary>
public class ComponentSerializationService {

  /// <summary>Creates a new `System.ComponentModel.Design.Serialization.SerializationStore`.</summary>
  /// <returns>A new created serialization store.</returns>
  public SerializationStore CreateStore();

  /// <summary>Deserializes the given store to produce a collection of objects.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to deserialize.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` does not contain data in a format the serialization container can process.</exception>
  /// <returns>A collection of objects created according to the stored state.</returns>
  public ICollection Deserialize(SerializationStore store);

  /// <summary>Deserializes the given store and populates the given `System.ComponentModel.IContainer` with deserialized `System.ComponentModel.IComponent` objects.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to deserialize.</param>
  /// <param name="container">The `System.ComponentModel.IContainer` to which `System.ComponentModel.IComponent` objects will be added.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` or `container` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` does not contain data in a format the serialization container can process.</exception>
  /// <returns>A collection of objects created according to the stored state.</returns>
  public ICollection Deserialize(SerializationStore store, IContainer container);

  /// <summary>Deserializes the given `System.ComponentModel.Design.Serialization.SerializationStore` to the given container.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to deserialize.</param>
  /// <param name="container">The container to which `System.ComponentModel.IComponent` objects will be added.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` or `container` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` does not contain data in a format the serialization container can process.</exception>
  public void DeserializeTo(SerializationStore store, IContainer container);

  /// <summary>Deserializes the given `System.ComponentModel.Design.Serialization.SerializationStore` to the given container, optionally validating recycled types.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to deserialize.</param>
  /// <param name="container">The container to which `System.ComponentModel.IComponent` objects will be added.</param>
  /// <param name="validateRecycledTypes">`true` to guarantee that the deserialization will only work if applied to an object of the same type.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` or `container` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` does not contain data in a format the serialization container can process.</exception>
  public void DeserializeTo(SerializationStore store, IContainer container, bool validateRecycledTypes);

  /// <summary>Deserializes the given `System.ComponentModel.Design.Serialization.SerializationStore` to the given container, optionally applying default property values.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to deserialize.</param>
  /// <param name="container">The container to which `System.ComponentModel.IComponent` objects will be added.</param>
  /// <param name="validateRecycledTypes">`true` to guarantee that the deserialization will only work if applied to an object of the same type.</param>
  /// <param name="applyDefaults">`true` to indicate that the default property values should be applied.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` or `container` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` does not contain data in a format the serialization container can process.</exception>
  public void DeserializeTo(SerializationStore store, IContainer container, bool validateRecycledTypes, bool applyDefaults);

  /// <summary>Loads a `System.ComponentModel.Design.Serialization.SerializationStore` from a stream.</summary>
  /// <param name="stream">The `System.IO.Stream` from which the store will be loaded.</param>
  /// <exception cref="T:System.ArgumentNullException">`stream` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`stream` does not contain data saved by a previous call to `System.ComponentModel.Design.Serialization.SerializationStore.Save(System.IO.Stream)`.</exception>
  /// <returns>A new `System.ComponentModel.Design.Serialization.SerializationStore` instance.</returns>
  public SerializationStore LoadStore(Stream stream);

  /// <summary>Serializes the given object to the given `System.ComponentModel.Design.Serialization.SerializationStore`.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to which the state of `value` will be written.</param>
  /// <param name="value">The object to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` or `value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` is closed, or `store` is not a supported type of serialization store. Use a store returned by `System.ComponentModel.Design.Serialization.CodeDomComponentSerializationService.CreateStore`.</exception>
  public void Serialize(SerializationStore store, object value);

  /// <summary>Serializes the given object, accounting for default property values.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to which the state of `value` will be serialized.</param>
  /// <param name="value">The object to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` or `value` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` is closed, or `store` is not a supported type of serialization store. Use a store returned by `System.ComponentModel.Design.Serialization.CodeDomComponentSerializationService.CreateStore`.</exception>
  public void SerializeAbsolute(SerializationStore store, object value);

  /// <summary>Serializes the given member on the given object.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to which the state of `member` will be serialized.</param>
  /// <param name="owningObject">The object to which `member` is attached.</param>
  /// <param name="member">A `System.ComponentModel.MemberDescriptor` specifying the member to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` or `member` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` is closed, or `store` is not a supported type of serialization store. Use a store returned by `System.ComponentModel.Design.Serialization.CodeDomComponentSerializationService.CreateStore`.</exception>
  public void SerializeMember(SerializationStore store, object owningObject, MemberDescriptor member);

  /// <summary>Serializes the given member on the given object, accounting for the default property value.</summary>
  /// <param name="store">The `System.ComponentModel.Design.Serialization.SerializationStore` to which the state of `member` will be serialized.</param>
  /// <param name="owningObject">The object to which `member` is attached.</param>
  /// <param name="member">The member to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">`store` or `member` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`store` is closed, or `store` is not a supported type of serialization store. Use a store returned by `System.ComponentModel.Design.Serialization.CodeDomComponentSerializationService.CreateStore`.</exception>
  public void SerializeMemberAbsolute(SerializationStore store, object owningObject, MemberDescriptor member);
}

using System.Runtime.Serialization;

/// <summary>Provides static methods to aid with the implementation of a `System.Runtime.Serialization.Formatter` for serialization. This class cannot be inherited.</summary>
public class FormatterServices {

  /// <summary>Determines whether the specified `System.Type` can be deserialized with the `System.Runtime.Serialization.Formatters.TypeFilterLevel` property set to `Low`.</summary>
  /// <param name="t">The `System.Type` to check for the ability to deserialize.</param>
  /// <param name="securityLevel">The `System.Runtime.Serialization.Formatters.TypeFilterLevel` property value.</param>
  /// <exception cref="T:System.Security.SecurityException">The `t` parameter is an advanced type and cannot be deserialized when the `System.Runtime.Serialization.Formatters.TypeFilterLevel` property is set to `Low`.</exception>
  public static void CheckTypeSecurity(Type t, TypeFilterLevel securityLevel);

  /// <summary>Extracts the data from the specified object and returns it as an array of objects.</summary>
  /// <param name="obj">The object to write to the formatter.</param>
  /// <param name="members">The members to extract from the object.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` or `members` parameter is `null`. An element of `members` is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element of `members` does not represent a field.</exception>
  /// <returns>An array of `System.Object` that contains data stored in `members` and associated with `obj`.</returns>
  public static object[] GetObjectData(object obj, MemberInfo[] members);

  /// <summary>Creates a new instance of the specified object type.</summary>
  /// <param name="type">The type of object to create.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `type` parameter is not a valid common language runtime type.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A zeroed object of the specified type.</returns>
  public static object GetSafeUninitializedObject(Type type);

  /// <summary>Gets all the serializable members for a class of the specified `System.Type`.</summary>
  /// <param name="type">The type being serialized.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `System.Reflection.MemberInfo` of the non-transient, non-static members.</returns>
  public static MemberInfo[] GetSerializableMembers(Type type);

  /// <summary>Gets all the serializable members for a class of the specified `System.Type` and in the provided `System.Runtime.Serialization.StreamingContext`.</summary>
  /// <param name="type">The type being serialized or cloned.</param>
  /// <param name="context">The context where the serialization occurs.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `System.Reflection.MemberInfo` of the non-transient, non-static members.</returns>
  public static MemberInfo[] GetSerializableMembers(Type type, StreamingContext context);

  /// <summary>Returns a serialization surrogate for the specified `System.Runtime.Serialization.ISerializationSurrogate`.</summary>
  /// <param name="innerSurrogate">The specified surrogate.</param>
  /// <returns>An `System.Runtime.Serialization.ISerializationSurrogate` for the specified `innerSurrogate`.</returns>
  public static ISerializationSurrogate GetSurrogateForCyclicalReference(ISerializationSurrogate innerSurrogate);

  /// <summary>Looks up the `System.Type` of the specified object in the provided `System.Reflection.Assembly`.</summary>
  /// <param name="assem">The assembly where you want to look up the object.</param>
  /// <param name="name">The name of the object.</param>
  /// <exception cref="T:System.ArgumentNullException">The `assem` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The `System.Type` of the named object.</returns>
  public static Type GetTypeFromAssembly(Assembly assem, string name);

  /// <summary>Creates a new instance of the specified object type.</summary>
  /// <param name="type">The type of object to create.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A zeroed object of the specified type.</returns>
  public static object GetUninitializedObject(Type type);

  /// <summary>Populates the specified object with values for each field drawn from the data array of objects.</summary>
  /// <param name="obj">The object to populate.</param>
  /// <param name="members">An array of `System.Reflection.MemberInfo` that describes which fields and properties to populate.</param>
  /// <param name="data">An array of `System.Object` that specifies the values for each field and property to populate.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj`, `members`, or `data` parameter is `null`. An element of `members` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `members` does not match the length of `data`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element of `members` is not an instance of `System.Reflection.FieldInfo`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The newly populated object.</returns>
  public static object PopulateObjectMembers(object obj, MemberInfo[] members, object[] data);
}

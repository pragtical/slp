using System.Runtime.Serialization;

/// <summary>Stores all the data needed to serialize or deserialize an object. This class cannot be inherited.</summary>
public class SerializationInfo {

  /// <summary>Gets or sets the assembly name of the type to serialize during serialization only.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value the property is set to is `null`.</exception>
  /// <returns>The full name of the assembly of the type to serialize.</returns>
  public string AssemblyName { get; set; }

  /// <summary>Gets or sets the full name of the `System.Type` to serialize.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value this property is set to is `null`.</exception>
  /// <returns>The full name of the type to serialize.</returns>
  public string FullTypeName { get; set; }

  /// <summary>Gets whether the assembly name has been explicitly set.</summary>
  /// <returns>`true` if the assembly name has been explicitly set; otherwise, `false`.</returns>
  public bool IsAssemblyNameSetExplicit { get; }

  /// <summary>Gets whether the full type name has been explicitly set.</summary>
  /// <returns>`true` if the full type name has been explicitly set; otherwise, `false`.</returns>
  public bool IsFullTypeNameSetExplicit { get; }

  /// <summary>Gets the number of members that have been added to the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <returns>The number of members that have been added to the current `System.Runtime.Serialization.SerializationInfo`.</returns>
  public int MemberCount { get; }

  /// <summary>Returns the type of the object to be serialized.</summary>
  /// <returns>The type of the object being serialized.</returns>
  public Type ObjectType { get; }

  /// <summary>Creates a new instance of the `System.Runtime.Serialization.SerializationInfo` class.</summary>
  /// <param name="type">The `System.Type` of the object to serialize.</param>
  /// <param name="converter">The `System.Runtime.Serialization.IFormatterConverter` used during deserialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `converter` is `null`.</exception>
  public SerializationInfo(Type type, IFormatterConverter converter);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.SerializationInfo` class.</summary>
  /// <param name="type">The `System.Type` of the object to serialize.</param>
  /// <param name="converter">The `System.Runtime.Serialization.IFormatterConverter` used during deserialization.</param>
  /// <param name="requireSameTokenInPartialTrust">Indicates whether the object requires same token in partial trust.</param>
  public SerializationInfo(Type type, IFormatterConverter converter, bool requireSameTokenInPartialTrust);

  /// <summary>Adds a Boolean value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The Boolean value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, bool value);

  /// <summary>Adds an 8-bit unsigned integer value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The byte value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, byte value);

  /// <summary>Adds a Unicode character value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The character value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, char value);

  /// <summary>Adds a `System.DateTime` value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The `System.DateTime` value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, DateTime value);

  /// <summary>Adds a decimal value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The decimal value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">If The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">If a value has already been associated with `name`.</exception>
  public void AddValue(string name, decimal value);

  /// <summary>Adds a double-precision floating-point value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The double value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, double value);

  /// <summary>Adds a 16-bit signed integer value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The `System.Int16` value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, short value);

  /// <summary>Adds a 32-bit signed integer value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The `System.Int32` value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, int value);

  /// <summary>Adds a 64-bit signed integer value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The Int64 value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, long value);

  /// <summary>Adds the specified object into the `System.Runtime.Serialization.SerializationInfo` store, where it is associated with a specified name.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The value to be serialized. Any children of this object will automatically be serialized.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, object value);

  /// <summary>Adds a value into the `System.Runtime.Serialization.SerializationInfo` store, where `value` is associated with `name` and is serialized as being of `System.Type``type`.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The value to be serialized. Any children of this object will automatically be serialized.</param>
  /// <param name="type">The `System.Type` to associate with the current object. This parameter must always be the type of the object itself or of one of its base classes.</param>
  /// <exception cref="T:System.ArgumentNullException">If `name` or `type` is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, object value, Type type);

  /// <summary>Adds an 8-bit signed integer value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The `Sbyte` value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, sbyte value);

  /// <summary>Adds a single-precision floating-point value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The single value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, float value);

  /// <summary>Adds a 16-bit unsigned integer value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The `System.UInt16` value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, ushort value);

  /// <summary>Adds a 32-bit unsigned integer value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The `System.UInt32` value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, uint value);

  /// <summary>Adds a 64-bit unsigned integer value into the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name to associate with the value, so it can be deserialized later.</param>
  /// <param name="value">The value to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A value has already been associated with `name`.</exception>
  public void AddValue(string name, ulong value);

  /// <summary>Retrieves a Boolean value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a Boolean value.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The Boolean value associated with `name`.</returns>
  public bool GetBoolean(string name);

  /// <summary>Retrieves an 8-bit unsigned integer value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to an 8-bit unsigned integer.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The 8-bit unsigned integer associated with `name`.</returns>
  public byte GetByte(string name);

  /// <summary>Retrieves a Unicode character value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a Unicode character.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The Unicode character associated with `name`.</returns>
  public char GetChar(string name);

  /// <summary>Retrieves a `System.DateTime` value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a `System.DateTime` value.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The `System.DateTime` value associated with `name`.</returns>
  public DateTime GetDateTime(string name);

  /// <summary>Retrieves a decimal value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a decimal.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>A decimal value from the `System.Runtime.Serialization.SerializationInfo`.</returns>
  public decimal GetDecimal(string name);

  /// <summary>Retrieves a double-precision floating-point value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a double-precision floating-point value.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The double-precision floating-point value associated with `name`.</returns>
  public double GetDouble(string name);

  /// <summary>Returns a `System.Runtime.Serialization.SerializationInfoEnumerator` used to iterate through the name-value pairs in the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <returns>A `System.Runtime.Serialization.SerializationInfoEnumerator` for parsing the name-value pairs contained in the `System.Runtime.Serialization.SerializationInfo` store.</returns>
  public SerializationInfoEnumerator GetEnumerator();

  /// <summary>Retrieves a 16-bit signed integer value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a 16-bit signed integer.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The 16-bit signed integer associated with `name`.</returns>
  public short GetInt16(string name);

  /// <summary>Retrieves a 32-bit signed integer value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name of the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a 32-bit signed integer.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The 32-bit signed integer associated with `name`.</returns>
  public int GetInt32(string name);

  /// <summary>Retrieves a 64-bit signed integer value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a 64-bit signed integer.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The 64-bit signed integer associated with `name`.</returns>
  public long GetInt64(string name);

  /// <summary>Retrieves an 8-bit signed integer value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to an 8-bit signed integer.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The 8-bit signed integer associated with `name`.</returns>
  public sbyte GetSByte(string name);

  /// <summary>Retrieves a single-precision floating-point value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name of the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a single-precision floating-point value.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The single-precision floating-point value associated with `name`.</returns>
  public float GetSingle(string name);

  /// <summary>Retrieves a `System.String` value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a `System.String`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The `System.String` associated with `name`.</returns>
  public string GetString(string name);

  /// <summary>Retrieves a 16-bit unsigned integer value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a 16-bit unsigned integer.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The 16-bit unsigned integer associated with `name`.</returns>
  public ushort GetUInt16(string name);

  /// <summary>Retrieves a 32-bit unsigned integer value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a 32-bit unsigned integer.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The 32-bit unsigned integer associated with `name`.</returns>
  public uint GetUInt32(string name);

  /// <summary>Retrieves a 64-bit unsigned integer value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to a 64-bit unsigned integer.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The 64-bit unsigned integer associated with `name`.</returns>
  public ulong GetUInt64(string name);

  /// <summary>Retrieves a value from the `System.Runtime.Serialization.SerializationInfo` store.</summary>
  /// <param name="name">The name associated with the value to retrieve.</param>
  /// <param name="type">The `System.Type` of the value to retrieve. If the stored value cannot be converted to this type, the system will throw a `System.InvalidCastException`.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` or `type` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">The value associated with `name` cannot be converted to `type`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">An element with the specified name is not found in the current instance.</exception>
  /// <returns>The object of the specified `System.Type` associated with `name`.</returns>
  public object GetValue(string name, Type type);

  /// <summary>Sets the `System.Type` of the object to serialize.</summary>
  /// <param name="type">The `System.Type` of the object to serialize.</param>
  /// <exception cref="T:System.ArgumentNullException">The `type` parameter is `null`.</exception>
  public void SetType(Type type);
}

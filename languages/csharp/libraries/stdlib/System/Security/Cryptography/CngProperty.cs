using System.Security.Cryptography;

/// <summary>Encapsulates a property of a Cryptography Next Generation (CNG) key or provider.</summary>
public struct CngProperty {

  /// <summary>Gets the property name that the current `System.Security.Cryptography.CngProperty` object specifies.</summary>
  /// <returns>The property name that is set in the current `System.Security.Cryptography.CngProperty` object.</returns>
  public string Name { get; }

  /// <summary>Gets the property options that the current `System.Security.Cryptography.CngProperty` object specifies.</summary>
  /// <returns>An object that specifies the options that are set in the current `System.Security.Cryptography.CngProperty` object.</returns>
  public CngPropertyOptions Options { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CngProperty` struct.</summary>
  /// <param name="name">The property name to initialize.</param>
  /// <param name="value">The property value to initialize.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify how the property is stored.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  public CngProperty(string name, byte[] value, CngPropertyOptions options);

  /// <summary>Call `new CngProperty(name, value, options)`.</summary>
  public CngProperty(string name, ReadOnlySpan<byte> value, CngPropertyOptions options);

  /// <summary>Compares the specified object to the current `System.Security.Cryptography.CngProperty` object.</summary>
  /// <param name="obj">An object to be compared to the current `System.Security.Cryptography.CngProperty` object.</param>
  /// <returns>`true` if the `obj` parameter is a `System.Security.Cryptography.CngProperty` object that specifies the same property as the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares the specified `System.Security.Cryptography.CngProperty` object to the current `System.Security.Cryptography.CngProperty` object.</summary>
  /// <param name="other">An object to be compared to the current `System.Security.Cryptography.CngProperty` object.</param>
  /// <returns>`true` if the `other` parameter represents the same property as the current object; otherwise, `false`.</returns>
  public bool Equals(CngProperty other);

  /// <summary>Generates a hash value for the current `System.Security.Cryptography.CngProperty` object.</summary>
  /// <returns>The hash value of the current `System.Security.Cryptography.CngProperty` object.</returns>
  public int GetHashCode();

  /// <summary>Gets the property value that the current `System.Security.Cryptography.CngProperty` object specifies.</summary>
  /// <returns>An array that represents the value stored in the property.</returns>
  public byte[] GetValue();
}

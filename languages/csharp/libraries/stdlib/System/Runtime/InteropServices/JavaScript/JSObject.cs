using System.Runtime.InteropServices.JavaScript;

/// <summary>Represents a reference to an object in the JavaScript host environment and enables interaction with it as a proxy.</summary>
public class JSObject {

  /// <summary>Gets a value that indicates whether the proxy was already disposed.</summary>
  /// <returns>`true` if the proxy was already disposed; otherwise, `false`.</returns>
  public bool IsDisposed { get; }

  /// <summary>Performs application-defined tasks associated with freeing, releasing, or resetting unmanaged resources.</summary>
  public void Dispose();

  /// <summary>Checks whether the target object or one of its prototypes has a property with the specified name.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <returns>`true` when the object has the property with the specified name.</returns>
  public bool HasProperty(string propertyName);

  /// <summary>Returns `typeof()` of the property.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <returns>One of "undefined", "object", "boolean", "number", "bigint", "string", "symbol" or "function".</returns>
  public string GetTypeOfProperty(string propertyName);

  /// <summary>Returns the value of the specified property as `System.Boolean` if the property exists, otherwise `false`.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <exception cref="T:System.Runtime.InteropServices.JavaScript.JSException">The property value is not a `System.Boolean`.</exception>
  /// <returns>The value of the property with the specified name.</returns>
  public bool GetPropertyAsBoolean(string propertyName);

  /// <summary>Returns the value of the property as `System.Int32` if the property exists, otherwise 0.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <exception cref="T:System.Runtime.InteropServices.JavaScript.JSException">The property value is not an integer.</exception>
  /// <returns>The value of the property with the specified name.</returns>
  public int GetPropertyAsInt32(string propertyName);

  /// <summary>Returns the value of the property as `System.Double` if the property exists, otherwise 0.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <exception cref="T:System.Runtime.InteropServices.JavaScript.JSException">The property value is not a number.</exception>
  /// <returns>The value of the property with the specified name.</returns>
  public double GetPropertyAsDouble(string propertyName);

  /// <summary>Returns the value of the property as `System.String` if the property exists, otherwise `null`.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <exception cref="T:System.Runtime.InteropServices.JavaScript.JSException">The property value is not a string.</exception>
  /// <returns>The value of the property with the specified name.</returns>
  public string GetPropertyAsString(string propertyName);

  /// <summary>Returns the value of the property as `System.Runtime.InteropServices.JavaScript.JSObject` proxy if the property exists, otherwise `null`.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <exception cref="T:System.Runtime.InteropServices.JavaScript.JSException">The property value is not a `System.Runtime.InteropServices.JavaScript.JSObject`.</exception>
  /// <returns>The value of the property with the specified name.</returns>
  public JSObject GetPropertyAsJSObject(string propertyName);

  /// <summary>Returns the value of the specified property as a `System.Byte` array if the property exists, otherwise `null`.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <exception cref="T:System.Runtime.InteropServices.JavaScript.JSException">The property value is not an array.</exception>
  /// <returns>The value of the property with the specified name.</returns>
  public byte[] GetPropertyAsByteArray(string propertyName);

  /// <summary>Defines a new property on the target object, or modifies an existing property to have the specified value.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <param name="value">The value of property to set.</param>
  public void SetProperty(string propertyName, bool value);

  /// <summary>Defines a new property on the target object, or modifies an existing property to have the specified value.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <param name="value">The value of property to set.</param>
  public void SetProperty(string propertyName, int value);

  /// <summary>Defines a new property on the target object, or modifies an existing property to have the specified value.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <param name="value">The value of property to set.</param>
  public void SetProperty(string propertyName, double value);

  /// <summary>Defines a new property on the target object, or modifies an existing property to have the specified value.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <param name="value">The value of property to set.</param>
  public void SetProperty(string propertyName, string value);

  /// <summary>Defines a new property on the target object, or modifies an existing property to have the specified value.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <param name="value">The value of property to set.</param>
  public void SetProperty(string propertyName, JSObject value);

  /// <summary>Defines a new property on the target object, or modifies an existing property to have the specified value.</summary>
  /// <param name="propertyName">The name of the property.</param>
  /// <param name="value">The value of property to set.</param>
  public void SetProperty(string propertyName, byte[] value);
}

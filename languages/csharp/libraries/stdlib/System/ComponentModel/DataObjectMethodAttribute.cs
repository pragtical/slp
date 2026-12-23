using System.ComponentModel;

/// <summary>Identifies a data operation method exposed by a type, what type of operation the method performs, and whether the method is the default data method. This class cannot be inherited.</summary>
public class DataObjectMethodAttribute : Attribute {

  /// <summary>Gets a value indicating whether the method that the `System.ComponentModel.DataObjectMethodAttribute` is applied to is the default data method exposed by the data object for a specific method type.</summary>
  /// <returns>`true` if the method is the default method exposed by the object for a method type; otherwise, `false`.</returns>
  public bool IsDefault { get; }

  /// <summary>Gets a `System.ComponentModel.DataObjectMethodType` value indicating the type of data operation the method performs.</summary>
  /// <returns>One of the `System.ComponentModel.DataObjectMethodType` values that identifies the type of data operation performed by the method to which the `System.ComponentModel.DataObjectMethodAttribute` is applied.</returns>
  public DataObjectMethodType MethodType { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataObjectMethodAttribute` class and identifies the type of data operation the method performs.</summary>
  /// <param name="methodType">One of the `System.ComponentModel.DataObjectMethodType` values that describes the data operation the method performs.</param>
  public DataObjectMethodAttribute(DataObjectMethodType methodType);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataObjectMethodAttribute` class, identifies the type of data operation the method performs, and identifies whether the method is the default data method that the data object exposes.</summary>
  /// <param name="methodType">One of the `System.ComponentModel.DataObjectMethodType` values that describes the data operation the method performs.</param>
  /// <param name="isDefault">`true` to indicate the method that the attribute is applied to is the default method of the data object for the specified `methodType`; otherwise, `false`.</param>
  public DataObjectMethodAttribute(DataObjectMethodType methodType, bool isDefault);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance of `System.ComponentModel.DataObjectMethodAttribute`.</param>
  /// <returns>`true` if this instance is the same as the instance specified by the `obj` parameter; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating whether this instance shares a common pattern with a specified attribute.</summary>
  /// <param name="obj">An object to compare with this instance of `System.ComponentModel.DataObjectMethodAttribute`.</param>
  /// <returns>`true` if this instance is the same as the instance specified by the `obj` parameter; otherwise, `false`.</returns>
  public bool Match(object obj);
}

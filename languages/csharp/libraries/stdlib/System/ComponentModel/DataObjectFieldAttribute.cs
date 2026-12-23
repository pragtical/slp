using System.ComponentModel;

/// <summary>Provides metadata for a property representing a data field. This class cannot be inherited.</summary>
public class DataObjectFieldAttribute : Attribute {

  /// <summary>Gets a value indicating whether a property represents an identity field in the underlying data.</summary>
  /// <returns>`true` if the property represents an identity field in the underlying data; otherwise, `false`. The default value is `false`.</returns>
  public bool IsIdentity { get; }

  /// <summary>Gets a value indicating whether a property represents a field that can be null in the underlying data store.</summary>
  /// <returns>`true` if the property represents a field that can be null in the underlying data store; otherwise, `false`.</returns>
  public bool IsNullable { get; }

  /// <summary>Gets the length of the property in bytes.</summary>
  /// <returns>The length of the property in bytes, or -1 if not set.</returns>
  public int Length { get; }

  /// <summary>Gets a value indicating whether a property is in the primary key in the underlying data.</summary>
  /// <returns>`true` if the property is in the primary key of the data store; otherwise, `false`.</returns>
  public bool PrimaryKey { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataObjectFieldAttribute` class and indicates whether the field is the primary key for the data row.</summary>
  /// <param name="primaryKey">`true` to indicate that the field is in the primary key of the data row; otherwise, `false`.</param>
  public DataObjectFieldAttribute(bool primaryKey);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataObjectFieldAttribute` class and indicates whether the field is the primary key for the data row, and whether the field is a database identity field.</summary>
  /// <param name="primaryKey">`true` to indicate that the field is in the primary key of the data row; otherwise, `false`.</param>
  /// <param name="isIdentity">`true` to indicate that the field is an identity field that uniquely identifies the data row; otherwise, `false`.</param>
  public DataObjectFieldAttribute(bool primaryKey, bool isIdentity);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataObjectFieldAttribute` class and indicates whether the field is the primary key for the data row, whether the field is a database identity field, and whether the field can be null.</summary>
  /// <param name="primaryKey">`true` to indicate that the field is in the primary key of the data row; otherwise, `false`.</param>
  /// <param name="isIdentity">`true` to indicate that the field is an identity field that uniquely identifies the data row; otherwise, `false`.</param>
  /// <param name="isNullable">`true` to indicate that the field can be null in the data store; otherwise, `false`.</param>
  public DataObjectFieldAttribute(bool primaryKey, bool isIdentity, bool isNullable);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataObjectFieldAttribute` class and indicates whether the field is the primary key for the data row, whether it is a database identity field, and whether it can be null and sets the length of the field.</summary>
  /// <param name="primaryKey">`true` to indicate that the field is in the primary key of the data row; otherwise, `false`.</param>
  /// <param name="isIdentity">`true` to indicate that the field is an identity field that uniquely identifies the data row; otherwise, `false`.</param>
  /// <param name="isNullable">`true` to indicate that the field can be null in the data store; otherwise, `false`.</param>
  /// <param name="length">The length of the field in bytes.</param>
  public DataObjectFieldAttribute(bool primaryKey, bool isIdentity, bool isNullable, int length);

  /// <summary>Returns a value indicating whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance of `System.ComponentModel.DataObjectFieldAttribute`.</param>
  /// <returns>`true` if this instance is the same as the instance specified by the `obj` parameter; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}

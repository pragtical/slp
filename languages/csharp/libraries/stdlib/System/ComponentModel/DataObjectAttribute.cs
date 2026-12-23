using System.ComponentModel;

/// <summary>Identifies a type as an object suitable for binding to an `System.Web.UI.WebControls.ObjectDataSource` object. This class cannot be inherited.</summary>
public class DataObjectAttribute : Attribute {

  /// <summary>Indicates that the class is suitable for binding to an `System.Web.UI.WebControls.ObjectDataSource` object at design time. This field is read-only.</summary>
  public static DataObjectAttribute DataObject;

  /// <summary>Represents the default value of the `System.ComponentModel.DataObjectAttribute` class, which indicates that the class is suitable for binding to an `System.Web.UI.WebControls.ObjectDataSource` object at design time. This field is read-only.</summary>
  public static DataObjectAttribute Default;

  /// <summary>Indicates that the class is not suitable for binding to an `System.Web.UI.WebControls.ObjectDataSource` object at design time. This field is read-only.</summary>
  public static DataObjectAttribute NonDataObject;

  /// <summary>Gets a value indicating whether an object should be considered suitable for binding to an `System.Web.UI.WebControls.ObjectDataSource` object at design time.</summary>
  /// <returns>`true` if the object should be considered suitable for binding to an `System.Web.UI.WebControls.ObjectDataSource` object; otherwise, `false`.</returns>
  public bool IsDataObject { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataObjectAttribute` class.</summary>
  public DataObjectAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataObjectAttribute` class and indicates whether an object is suitable for binding to an `System.Web.UI.WebControls.ObjectDataSource` object.</summary>
  /// <param name="isDataObject">`true` if the object is suitable for binding to an `System.Web.UI.WebControls.ObjectDataSource` object; otherwise, `false`.</param>
  public DataObjectAttribute(bool isDataObject);

  /// <summary>Determines whether this instance of `System.ComponentModel.DataObjectAttribute` fits the pattern of another object.</summary>
  /// <param name="obj">An object to compare with this instance of `System.ComponentModel.DataObjectAttribute`.</param>
  /// <returns>`true` if this instance is the same as the instance specified by the `obj` parameter; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating whether the current value of the attribute is the default value for the attribute.</summary>
  /// <returns>`true` if the current value of the attribute is the default; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}

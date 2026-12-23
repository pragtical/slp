using System.Data;

/// <summary>Represents a collection of properties that can be added to `System.Data.DataColumn`, `System.Data.DataSet`, or `System.Data.DataTable`.</summary>
public class PropertyCollection : Hashtable {

  /// <summary>Initializes a new instance of the `System.Data.PropertyCollection` class.</summary>
  public PropertyCollection();

  /// <summary>Creates a shallow copy of the `System.Data.PropertyCollection` object.</summary>
  /// <returns>Returns `System.Object`, a shallow copy of the `System.Data.PropertyCollection` object.</returns>
  public object Clone();
}

using System.Data;

/// <summary>Represents a constraint that can be enforced on one or more `System.Data.DataColumn` objects.</summary>
public class Constraint {

  /// <summary>The name of a constraint in the `System.Data.ConstraintCollection`.</summary>
  /// <exception cref="T:System.ArgumentException">The `System.Data.Constraint` name is a null value or empty string.</exception>
  /// <exception cref="T:System.Data.DuplicateNameException">The `System.Data.ConstraintCollection` already contains a `System.Data.Constraint` with the same name (The comparison is not case-sensitive.).</exception>
  /// <returns>The name of the `System.Data.Constraint`.</returns>
  public string ConstraintName { get; set; }

  /// <summary>Gets the collection of user-defined constraint properties.</summary>
  /// <returns>A `System.Data.PropertyCollection` of custom information.</returns>
  public PropertyCollection ExtendedProperties { get; }

  /// <summary>Gets the `System.Data.DataTable` to which the constraint applies.</summary>
  /// <returns>A `System.Data.DataTable` to which the constraint applies.</returns>
  public DataTable Table { get; }

  /// <summary>Gets the `System.Data.Constraint.ConstraintName`, if there is one, as a string.</summary>
  /// <returns>The string value of the `System.Data.Constraint.ConstraintName`.</returns>
  public string ToString();
}

using System.Data;

/// <summary>Defines the extension methods to the `System.Data.DataRow` class. This is a static class.</summary>
public class DataRowExtensions {

  /// <summary>Provides strongly-typed access to each of the column values in the specified row. The `System.Data.DataRowExtensions.Field(System.Data.DataRow,System.Data.DataColumn)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="column">The input `System.Data.DataColumn` object that specifies the column to return the value of.</param>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could not be cast to the type specified by the generic parameter, `T`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column specified by `column` does not occur in the `System.Data.DataTable` that the `System.Data.DataRow` is a part of.</exception>
  /// <exception cref="T:System.NullReferenceException">A null value was assigned to a non-nullable type.</exception>
  /// <returns>The value, of type `T`, of the `System.Data.DataColumn` specified by `column`.</returns>
  public static T Field<T>(DataRow row, DataColumn column);

  /// <summary>Provides strongly-typed access to each of the column values in the specified row. The `System.Data.DataRowExtensions.Field(System.Data.DataRow,System.Data.DataColumn,System.Data.DataRowVersion)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="column">The input `System.Data.DataColumn` object that specifies the column to return the value of.</param>
  /// <param name="version">A `System.Data.DataRowVersion` enumeration that specifies the version of the column value to return, such as `Current` or `Original` version.</param>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could not be cast to the type specified by the generic parameter, `T`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column specified by `column` does not exist in the `System.Data.DataTable` that the `System.Data.DataRow` is a part of.</exception>
  /// <exception cref="T:System.NullReferenceException">A null value was assigned to a non-nullable type.</exception>
  /// <returns>The value, of type `T`, of the `System.Data.DataColumn` specified by `column` and `version`.</returns>
  public static T Field<T>(DataRow row, DataColumn column, DataRowVersion version);

  /// <summary>Provides strongly typed access to each of the column values in the specified row. The `System.Data.DataRowExtensions.Field(System.Data.DataRow,System.Int32)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="columnIndex">The column index.</param>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could not be cast to the type specified by the generic parameter, `T`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column specified by `columnIndex` does not exist in the `System.Data.DataTable` that the `System.Data.DataRow` is a part of.</exception>
  /// <exception cref="T:System.NullReferenceException">A null value was assigned to a non-nullable type.</exception>
  /// <returns>The value, of type `T`, of the `System.Data.DataColumn` specified by `columnIndex`.</returns>
  public static T Field<T>(DataRow row, int columnIndex);

  /// <summary>Provides strongly-typed access to each of the column values in the specified row. The `System.Data.DataRowExtensions.Field(System.Data.DataRow,System.Int32,System.Data.DataRowVersion)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="columnIndex">The zero-based ordinal of the column to return the value of.</param>
  /// <param name="version">A `System.Data.DataRowVersion` enumeration that specifies the version of the column value to return, such as `Current` or `Original` version.</param>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could not be cast to the type specified by the generic parameter, `T`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column specified by `columnIndex` does not exist in the `System.Data.DataTable` that the `System.Data.DataRow` is a part of.</exception>
  /// <exception cref="T:System.NullReferenceException">A null value was assigned to a non-nullable type.</exception>
  /// <returns>The value, of type `T`, of the `System.Data.DataColumn` specified by `columnIndex` and `version`.</returns>
  public static T Field<T>(DataRow row, int columnIndex, DataRowVersion version);

  /// <summary>Provides strongly-typed access to each of the column values in the specified row. The `System.Data.DataRowExtensions.Field(System.Data.DataRow,System.String)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="columnName">The name of the column to return the value of.</param>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could not be cast to the type specified by the generic parameter, `T`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column specified by `columnName` does not occur in the `System.Data.DataTable` that the `System.Data.DataRow` is a part of.</exception>
  /// <exception cref="T:System.NullReferenceException">A `null` value was assigned to a non-nullable type.</exception>
  /// <returns>The value, of type `T`, of the `System.Data.DataColumn` specified by `columnName`.</returns>
  public static T Field<T>(DataRow row, string columnName);

  /// <summary>Provides strongly-typed access to each of the column values in the specified row. The `System.Data.DataRowExtensions.Field(System.Data.DataRow,System.String,System.Data.DataRowVersion)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="columnName">The name of the column to return the value of.</param>
  /// <param name="version">A `System.Data.DataRowVersion` enumeration that specifies the version of the column value to return, such as `Current` or `Original` version.</param>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could not be cast to the type specified by the generic parameter, `T`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The column specified by `columnName` does not exist in the `System.Data.DataTable` that the `System.Data.DataRow` is a part of.</exception>
  /// <exception cref="T:System.NullReferenceException">A null value was assigned to a non-nullable type.</exception>
  /// <returns>The value, of type `T`, of the `System.Data.DataColumn` specified by `columnName` and `version`.</returns>
  public static T Field<T>(DataRow row, string columnName, DataRowVersion version);

  /// <summary>Sets a new value for the specified column in the `System.Data.DataRow`. The `System.Data.DataRowExtensions.SetField(System.Data.DataRow,System.Data.DataColumn,)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="column">The input `System.Data.DataColumn` specifies which row value to retrieve.</param>
  /// <param name="value">The new row value for the specified column, of type `T`.</param>
  /// <exception cref="T:System.ArgumentException">The column specified by `column` cannot be found.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `column` is null.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">Occurs when attempting to set a value on a deleted row.</exception>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could not be cast to the type specified by the generic parameter, `T`.</exception>
  public static void SetField<T>(DataRow row, DataColumn column, T value);

  /// <summary>Sets a new value for the specified column in the `System.Data.DataRow` the method is called on. The `System.Data.DataRowExtensions.SetField(System.Data.DataRow,System.Int32,)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="columnIndex">The zero-based ordinal of the column to set the value of.</param>
  /// <param name="value">The new row value for the specified column, of type `T`.</param>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">Occurs when attempting to set a value on a deleted row.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The `columnIndex` argument is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could be not cast to the type specified by the generic parameter, `T`.</exception>
  public static void SetField<T>(DataRow row, int columnIndex, T value);

  /// <summary>Sets a new value for the specified column in the `System.Data.DataRow`. The `System.Data.DataRowExtensions.SetField(System.Data.DataRow,System.String,)` method also supports nullable types.</summary>
  /// <param name="row">The input `System.Data.DataRow`, which acts as the `this` instance for the extension method.</param>
  /// <param name="columnName">The name of the column to set the value of.</param>
  /// <param name="value">The new row value for the specified column, of type `T`.</param>
  /// <exception cref="T:System.ArgumentException">The column specified by `columnName` cannot be found.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">Occurs when attempting to set a value on a deleted row.</exception>
  /// <exception cref="T:System.InvalidCastException">The value type of the underlying column could not be cast to the type specified by the generic parameter, `T`.</exception>
  public static void SetField<T>(DataRow row, string columnName, T value);
}

using System.Data;

/// <summary>Contains a default `System.Data.DataViewSettingCollection` for each `System.Data.DataTable` in a `System.Data.DataSet`.</summary>
public class DataViewManager : MarshalByValueComponent {

  /// <summary>Gets or sets the `System.Data.DataSet` to use with the `System.Data.DataViewManager`.</summary>
  /// <returns>The `System.Data.DataSet` to use.</returns>
  public DataSet DataSet { get; set; }

  /// <summary>Gets or sets a value that is used for code persistence.</summary>
  /// <returns>A value that is used for code persistence.</returns>
  public string DataViewSettingCollectionString { get; set; }

  /// <summary>Gets the `System.Data.DataViewSettingCollection` for each `System.Data.DataTable` in the `System.Data.DataSet`.</summary>
  /// <returns>A `System.Data.DataViewSettingCollection` for each `DataTable`.</returns>
  public DataViewSettingCollection DataViewSettings { get; }

  /// <summary>Occurs after a row is added to or deleted from a `System.Data.DataView`.</summary>
  public event ListChangedEventHandler ListChanged;

  /// <summary>Initializes a new instance of the `System.Data.DataViewManager` class.</summary>
  public DataViewManager();

  /// <summary>Initializes a new instance of the `System.Data.DataViewManager` class for the specified `System.Data.DataSet`.</summary>
  /// <param name="dataSet">The name of the `System.Data.DataSet` to use.</param>
  public DataViewManager(DataSet dataSet);

  /// <summary>Creates a `System.Data.DataView` for the specified `System.Data.DataTable`.</summary>
  /// <param name="table">The name of the `System.Data.DataTable` to use in the `System.Data.DataView`.</param>
  /// <returns>A `System.Data.DataView` object.</returns>
  public DataView CreateDataView(DataTable table);
}

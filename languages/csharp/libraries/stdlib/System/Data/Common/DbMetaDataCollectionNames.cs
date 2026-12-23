using System.Data.Common;

/// <summary>Provides a list of constants for the well-known MetaDataCollections: DataSourceInformation, DataTypes, MetaDataCollections, ReservedWords, and Restrictions.</summary>
public class DbMetaDataCollectionNames {

  /// <summary>A constant for use with the `System.Data.Common.DbConnection.GetSchema` method that represents the DataSourceInformation collection.</summary>
  public static string DataSourceInformation;

  /// <summary>A constant for use with the `System.Data.Common.DbConnection.GetSchema` method that represents the DataTypes collection.</summary>
  public static string DataTypes;

  /// <summary>A constant for use with the `System.Data.Common.DbConnection.GetSchema` method that represents the MetaDataCollections collection.</summary>
  public static string MetaDataCollections;

  /// <summary>A constant for use with the `System.Data.Common.DbConnection.GetSchema` method that represents the ReservedWords collection.</summary>
  public static string ReservedWords;

  /// <summary>A constant for use with the `System.Data.Common.DbConnection.GetSchema` method that represents the Restrictions collection.</summary>
  public static string Restrictions;
}

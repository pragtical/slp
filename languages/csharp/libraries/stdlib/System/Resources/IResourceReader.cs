using System.Resources;

/// <summary>Provides the base functionality for reading data from resource files.</summary>
public interface IResourceReader {

  /// <summary>Closes the resource reader after releasing any resources associated with it.</summary>
  public void Close();

  /// <summary>Returns a dictionary enumerator of the resources for this reader.</summary>
  /// <returns>A dictionary enumerator for the resources for this reader.</returns>
  public IDictionaryEnumerator GetEnumerator();
}

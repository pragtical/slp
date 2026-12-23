using System.Data;

/// <summary>This type is used as a base class for typed-`System.Data.DataTable` object generation by Visual Studio and the XSD.exe .NET Framework tool, and is not intended to be used directly from your code.</summary>
public class TypedTableBase<T> : DataTable {

  /// <summary>Converts the elements of an `System.Data.TypedTableBase` to the specified type. This method supports typed `System.Data.DataTable` object generation by Visual Studio and the XSD.exe .NET Framework tool. This method is not intended to be used directly from your code.</summary>
  /// <returns>An `System.Data.EnumerableRowCollection` that contains each element of the source sequence converted to the specified type.</returns>
  public EnumerableRowCollection<TResult> Cast<TResult>();

  /// <summary>Returns an enumerator for the typed-`System.Data.DataRow`. This method supports typed-`System.Data.DataTable` object generation by Visual Studio and the XSD.exe .NET Framework tool. This method is not intended to be used directly from your code.</summary>
  /// <returns>An object that implements the `System.Collections.Generic.IEnumerator` interface.</returns>
  public IEnumerator<T> GetEnumerator();
}

using System.Runtime.InteropServices.ComTypes;

/// <summary>Provides the managed definition of the `IEnumFORMATETC` interface.</summary>
public interface IEnumFORMATETC {

  /// <summary>Creates a new enumerator that contains the same enumeration state as the current enumerator.</summary>
  /// <param name="newEnum">When this method returns, contains a reference to the newly created enumerator. This parameter is passed uninitialized.</param>
  public void Clone(out IEnumFORMATETC newEnum);

  /// <summary>Retrieves a specified number of items in the enumeration sequence.</summary>
  /// <param name="celt">The number of `System.Runtime.InteropServices.ComTypes.FORMATETC` references to return in `rgelt`.</param>
  /// <param name="rgelt">When this method returns, contains a reference to the enumerated `System.Runtime.InteropServices.ComTypes.FORMATETC` references. This parameter is passed uninitialized.</param>
  /// <param name="pceltFetched">When this method returns, contains a reference to the actual number of references enumerated in `rgelt`. This parameter is passed uninitialized.</param>
  /// <returns>`S_OK` if the `pceltFetched` parameter equals the `celt` parameter; otherwise, `S_FALSE`.</returns>
  public int Next(int celt, FORMATETC[] rgelt, int[] pceltFetched);

  /// <summary>Resets the enumeration sequence to the beginning.</summary>
  /// <returns>An HRESULT with the value `S_OK`.</returns>
  public int Reset();

  /// <summary>Skips a specified number of items in the enumeration sequence.</summary>
  /// <param name="celt">The number of elements to skip in the enumeration.</param>
  /// <returns>`S_OK` if the number of elements skipped equals the `celt` parameter; otherwise, `S_FALSE`.</returns>
  public int Skip(int celt);
}

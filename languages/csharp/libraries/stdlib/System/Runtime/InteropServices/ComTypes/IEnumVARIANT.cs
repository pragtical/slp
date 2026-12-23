using System.Runtime.InteropServices.ComTypes;

/// <summary>Manages the definition of the `IEnumVARIANT` interface.</summary>
public interface IEnumVARIANT {

  /// <summary>Creates a new enumerator that contains the same enumeration state as the current one.</summary>
  /// <returns>An `System.Runtime.InteropServices.ComTypes.IEnumVARIANT` reference to the newly created enumerator.</returns>
  public IEnumVARIANT Clone();

  /// <summary>Retrieves a specified number of items in the enumeration sequence.</summary>
  /// <param name="celt">The number of elements to return in `rgelt`.</param>
  /// <param name="rgVar">When this method returns, contains a reference to the enumerated elements. This parameter is passed uninitialized.</param>
  /// <param name="pceltFetched">When this method returns, contains a reference to the actual number of elements enumerated in `rgelt`.</param>
  /// <returns>`S_OK` if the `pceltFetched` parameter equals the `celt` parameter; otherwise, `S_FALSE`.</returns>
  public int Next(int celt, object[] rgVar, IntPtr pceltFetched);

  /// <summary>Resets the enumeration sequence to the beginning.</summary>
  /// <returns>An HRESULT with the value `S_OK`.</returns>
  public int Reset();

  /// <summary>Skips a specified number of items in the enumeration sequence.</summary>
  /// <param name="celt">The number of elements to skip in the enumeration.</param>
  /// <returns>`S_OK` if the number of elements skipped equals `celt` parameter; otherwise, `S_FALSE`.</returns>
  public int Skip(int celt);
}

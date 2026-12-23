using System.Runtime.InteropServices.ComTypes;

/// <summary>Manages the definition of the `IEnumConnectionPoints` interface.</summary>
public interface IEnumConnectionPoints {

  /// <summary>Creates a new enumerator that contains the same enumeration state as the current one.</summary>
  /// <param name="ppenum">When this method returns, contains a reference to the newly created enumerator. This parameter is passed uninitialized.</param>
  public void Clone(out IEnumConnectionPoints ppenum);

  /// <summary>Retrieves a specified number of items in the enumeration sequence.</summary>
  /// <param name="celt">The number of `IConnectionPoint` references to return in `rgelt`.</param>
  /// <param name="rgelt">When this method returns, contains a reference to the enumerated connections. This parameter is passed uninitialized.</param>
  /// <param name="pceltFetched">When this method returns, contains a reference to the actual number of connections enumerated in `rgelt`.</param>
  /// <returns>`S_OK` if the `pceltFetched` parameter equals the `celt` parameter; otherwise, `S_FALSE`.</returns>
  public int Next(int celt, IConnectionPoint[] rgelt, IntPtr pceltFetched);

  /// <summary>Resets the enumeration sequence to the beginning.</summary>
  public void Reset();

  /// <summary>Skips a specified number of items in the enumeration sequence.</summary>
  /// <param name="celt">The number of elements to skip in the enumeration.</param>
  /// <returns>`S_OK` if the number of elements skipped equals the `celt` parameter; otherwise, `S_FALSE`.</returns>
  public int Skip(int celt);
}

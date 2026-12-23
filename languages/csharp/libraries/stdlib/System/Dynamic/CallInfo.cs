using System.Dynamic;

/// <summary>Describes arguments in the dynamic binding process.</summary>
public class CallInfo {

  /// <summary>The number of arguments.</summary>
  /// <returns>The number of arguments.</returns>
  public int ArgumentCount { get; }

  /// <summary>The argument names.</summary>
  /// <returns>The read-only collection of argument names.</returns>
  public ReadOnlyCollection<string> ArgumentNames { get; }

  /// <summary>Creates a new CallInfo that represents arguments in the dynamic binding process.</summary>
  /// <param name="argCount">The number of arguments.</param>
  /// <param name="argNames">The argument names.</param>
  public CallInfo(int argCount, IEnumerable<string> argNames);

  /// <summary>Creates a new `PositionalArgumentInfo`.</summary>
  /// <param name="argCount">The number of arguments.</param>
  /// <param name="argNames">The argument names.</param>
  public CallInfo(int argCount, params string[] argNames);

  /// <summary>Determines whether the specified CallInfo instance is considered equal to the current.</summary>
  /// <param name="obj">The instance of `System.Dynamic.CallInfo` to compare with the current instance.</param>
  /// <returns>`true` if the specified instance is equal to the current one otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Serves as a hash function for the current `System.Dynamic.CallInfo`.</summary>
  /// <returns>A hash code for the current `System.Dynamic.CallInfo`.</returns>
  public int GetHashCode();
}

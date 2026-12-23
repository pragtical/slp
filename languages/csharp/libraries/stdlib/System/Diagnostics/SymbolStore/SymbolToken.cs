using System.Diagnostics.SymbolStore;

/// <summary>The `System.Diagnostics.SymbolStore.SymbolToken` structure is an object representation of a token that represents symbolic information.</summary>
public struct SymbolToken {

  /// <summary>Initializes a new instance of the `System.Diagnostics.SymbolStore.SymbolToken` structure when given a value.</summary>
  /// <param name="val">The value to be used for the token.</param>
  public SymbolToken(int val);

  /// <summary>Determines whether `obj` is equal to this instance.</summary>
  /// <param name="obj">The `System.Diagnostics.SymbolStore.SymbolToken` to check.</param>
  /// <returns>`true` if `obj` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(SymbolToken obj);

  /// <summary>Determines whether `obj` is an instance of `System.Diagnostics.SymbolStore.SymbolToken` and is equal to this instance.</summary>
  /// <param name="obj">The object to check.</param>
  /// <returns>`true` if `obj` is an instance of `System.Diagnostics.SymbolStore.SymbolToken` and is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Generates the hash code for the current token.</summary>
  /// <returns>The hash code for the current token.</returns>
  public int GetHashCode();

  /// <summary>Gets the value of the current token.</summary>
  /// <returns>The value of the current token.</returns>
  public int GetToken();
}

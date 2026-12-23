using System;

/// <summary>Represents a variable-length argument list; that is, the parameters of a function that takes a variable number of arguments.</summary>
public struct ArgIterator {

  /// <summary>Initializes a new instance of the `System.ArgIterator` structure using the specified argument list.</summary>
  /// <param name="arglist">An argument list consisting of mandatory and optional arguments.</param>
  public ArgIterator(RuntimeArgumentHandle arglist);

  /// <summary>Initializes a new instance of the `System.ArgIterator` structure using the specified argument list and a pointer to an item in the list.</summary>
  /// <param name="arglist">An argument list consisting of mandatory and optional arguments.</param>
  /// <param name="ptr">A pointer to the argument in `arglist` to access first, or the first mandatory argument in `arglist` if `ptr` is `null`.</param>
  public ArgIterator(RuntimeArgumentHandle arglist, void* ptr);

  /// <summary>Concludes processing of the variable-length argument list represented by this instance.</summary>
  public void End();

  /// <summary>This method is not supported, and always throws `System.NotSupportedException`.</summary>
  /// <param name="o">An object to be compared to this instance.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>This comparison is not supported. No value is returned.</returns>
  public bool Equals(object o);

  /// <summary>Returns the hash code of this object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns the next argument in a variable-length argument list.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read beyond the end of the list.</exception>
  /// <returns>The next argument as a `System.TypedReference` object.</returns>
  public TypedReference GetNextArg();

  /// <summary>Returns the next argument in a variable-length argument list that has a specified type.</summary>
  /// <param name="rth">A runtime type handle that identifies the type of the argument to retrieve.</param>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to read beyond the end of the list.</exception>
  /// <exception cref="T:System.ArgumentNullException">The pointer to the remaining arguments is zero.</exception>
  /// <returns>The next argument as a `System.TypedReference` object.</returns>
  public TypedReference GetNextArg(RuntimeTypeHandle rth);

  /// <summary>Returns the type of the next argument.</summary>
  /// <returns>The type of the next argument.</returns>
  public RuntimeTypeHandle GetNextArgType();

  /// <summary>Returns the number of arguments remaining in the argument list.</summary>
  /// <returns>The number of remaining arguments.</returns>
  public int GetRemainingCount();
}

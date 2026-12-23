using System.Runtime.CompilerServices;

/// <summary>Indicates that the use of a value tuple on a member is meant to be treated as a tuple with element names.</summary>
public class TupleElementNamesAttribute : Attribute {

  /// <summary>Specifies, in a pre-order depth-first traversal of a type's construction, which value tuple elements are meant to carry element names.</summary>
  /// <returns>An array that indicates which value tuple elements are meant to carry element names.</returns>
  public IList<string> TransformNames { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.TupleElementNamesAttribute` class.</summary>
  /// <param name="transformNames">A string array that specifies, in a pre-order depth-first traversal of a type's construction, which value tuple occurrences are meant to carry element names.</param>
  public TupleElementNamesAttribute(string[] transformNames);
}

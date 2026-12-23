using System.Runtime.CompilerServices;

/// <summary>Holds a reference to a value.</summary>
public class StrongBox<T> {

  /// <summary>Represents the value that the `System.Runtime.CompilerServices.StrongBox` references.</summary>
  public T Value;

  /// <summary>Initializes a new StrongBox that can receive a value when used in a reference call.</summary>
  public StrongBox();

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.StrongBox` class by using the supplied value.</summary>
  /// <param name="value">A value that the `System.Runtime.CompilerServices.StrongBox` will reference.</param>
  public StrongBox(T value);
}

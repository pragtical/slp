using System.Runtime.CompilerServices;

/// <summary>Indicates which arguments to a method involving an interpolated string handler should be passed to that handler.</summary>
public class InterpolatedStringHandlerArgumentAttribute : Attribute {

  /// <summary>Gets the names of the arguments that should be passed to the handler.</summary>
  public string[] Arguments { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.InterpolatedStringHandlerArgumentAttribute` class.</summary>
  /// <param name="argument">The name of the argument that should be passed to the handler.</param>
  public InterpolatedStringHandlerArgumentAttribute(string argument);

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.InterpolatedStringHandlerArgumentAttribute` class.</summary>
  /// <param name="arguments">The names of the arguments that should be passed to the handler.</param>
  public InterpolatedStringHandlerArgumentAttribute(params string[] arguments);
}

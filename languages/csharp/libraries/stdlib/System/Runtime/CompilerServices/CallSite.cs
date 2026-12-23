using System.Runtime.CompilerServices;

/// <summary>A dynamic call site base class. This type is used as a parameter type to the dynamic site targets.</summary>
public class CallSite {

  /// <summary>Class responsible for binding dynamic operations on the dynamic site.</summary>
  /// <returns>The `System.Runtime.CompilerServices.CallSiteBinder` object responsible for binding dynamic operations.</returns>
  public CallSiteBinder Binder { get; }

  /// <summary>Creates a call site with the given delegate type and binder.</summary>
  /// <param name="delegateType">The call site delegate type.</param>
  /// <param name="binder">The call site binder.</param>
  /// <returns>The new call site.</returns>
  public static CallSite Create(Type delegateType, CallSiteBinder binder);
}

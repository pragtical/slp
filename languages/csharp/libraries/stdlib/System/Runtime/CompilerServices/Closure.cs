using System.Runtime.CompilerServices;

/// <summary>Use `Closure` from `System.Runtime.CompilerServices.Closure`.</summary>
public class Closure {

  /// <summary>Read `Closure.Constants` as a `object[]` value.</summary>
  public object[] Constants;

  /// <summary>Read `Closure.Locals` as a `object[]` value.</summary>
  public object[] Locals;

  /// <summary>Call `new Closure(constants, locals)`.</summary>
  public Closure(object[] constants, object[] locals);
}

using System.Runtime.InteropServices.JavaScript;

/// <summary>Used as the generic argument for `System.Runtime.InteropServices.JavaScript.JSMarshalAsAttribute` to express the expected JavaScript type, which should be the source or result of argument marshalling.</summary>
public class JSType {

  /// <summary>Asserts that a JavaScript function should have no return value.</summary>
  public class Void : JSType {
  }

  /// <summary>Suppresses marshalling of the JavaScript function's return value and discards it.</summary>
  public class Discard : JSType {
  }

  /// <summary>Marshal as JavaScript Boolean type.</summary>
  public class Boolean : JSType {
  }

  /// <summary>Marshal as JavaScript Number type.</summary>
  public class Number : JSType {
  }

  /// <summary>Marshal as JavaScript BigInt type.</summary>
  public class BigInt : JSType {
  }

  /// <summary>Marshal as JavaScript Date type.</summary>
  public class Date : JSType {
  }

  /// <summary>Marshal as JavaScript String type.</summary>
  public class String : JSType {
  }

  /// <summary>Marshal as JavaScript Object type.</summary>
  public class Object : JSType {
  }

  /// <summary>Marshals as the JavaScript Error type.</summary>
  public class Error : JSType {
  }

  /// <summary>Marshals a managed Span or ArraySegment as a JavaScript wrapper object that provides access to the managed memory.</summary>
  public class MemoryView : JSType {
  }

  /// <summary>Marshals as a copy of the JavaScript Array or TypedArray type.</summary>
  public class Array<T> : JSType {
  }

  /// <summary>Marshal as JavaScript Promise type.</summary>
  public class Promise<T> : JSType {
  }

  /// <summary>Marshals as the JavaScript Function type.</summary>
  public class Function : JSType {
  }

  /// <summary>Marshals as the JavaScript Function type.</summary>
  public class Function<T> : JSType {
  }

  /// <summary>Marshals as the JavaScript Function type.</summary>
  public class Function<T1,T2> : JSType {
  }

  /// <summary>Marshals as the JavaScript Function type.</summary>
  public class Function<T1,T2,T3> : JSType {
  }

  /// <summary>Marshals as the JavaScript Function type.</summary>
  public class Function<T1,T2,T3,T4> : JSType {
  }

  /// <summary>Dynamically selects the most appropriate JavaScript or managed type for each argument value at run time.</summary>
  public class Any : JSType {
  }
}

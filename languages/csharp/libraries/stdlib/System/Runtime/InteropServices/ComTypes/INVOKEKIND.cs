using System.Runtime.InteropServices.ComTypes;

/// <summary>Specifies how to invoke a function by `IDispatch::Invoke`.</summary>
public enum INVOKEKIND {

  /// <summary>The member is called using a normal function invocation syntax.</summary>
  INVOKE_FUNC,

  /// <summary>The function is invoked using a normal property access syntax.</summary>
  INVOKE_PROPERTYGET,

  /// <summary>The function is invoked using a property value assignment syntax.</summary>
  INVOKE_PROPERTYPUT,

  /// <summary>The function is invoked using a property reference assignment syntax.</summary>
  INVOKE_PROPERTYPUTREF,
}

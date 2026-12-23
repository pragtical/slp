using System.Runtime.InteropServices;

/// <summary>Describes the original settings of the `System.Runtime.InteropServices.VARFLAGS` in the COM type library from which the variable was imported.</summary>
public enum TypeLibVarFlags {

  /// <summary>Assignment to the variable should not be allowed.</summary>
  FReadOnly,

  /// <summary>The variable returns an object that is a source of events.</summary>
  FSource,

  /// <summary>The variable supports data binding.</summary>
  FBindable,

  /// <summary>Indicates that the property supports the COM `OnRequestEdit` notification.</summary>
  FRequestEdit,

  /// <summary>The variable is displayed as bindable. `System.Runtime.InteropServices.TypeLibVarFlags.FBindable` must also be set.</summary>
  FDisplayBind,

  /// <summary>The variable is the single property that best represents the object. Only one variable in a type info can have this value.</summary>
  FDefaultBind,

  /// <summary>The variable should not be displayed in a browser, though it exists and is bindable.</summary>
  FHidden,

  /// <summary>This flag is intended for system-level functions or functions that type browsers should not display.</summary>
  FRestricted,

  /// <summary>Permits an optimization in which the compiler looks for a member named "xyz" on the type "abc". If such a member is found and is flagged as an accessor function for an element of the default collection, then a call is generated to that member function.</summary>
  FDefaultCollelem,

  /// <summary>The default display in the user interface.</summary>
  FUiDefault,

  /// <summary>The variable appears in an object browser, but not in a properties browser.</summary>
  FNonBrowsable,

  /// <summary>Tags the interface as having default behaviors.</summary>
  FReplaceable,

  /// <summary>The variable is mapped as individual bindable properties.</summary>
  FImmediateBind,
}

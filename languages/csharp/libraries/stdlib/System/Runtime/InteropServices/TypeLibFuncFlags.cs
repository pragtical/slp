using System.Runtime.InteropServices;

/// <summary>Describes the original settings of the `FUNCFLAGS` in the COM type library from where this method was imported.</summary>
public enum TypeLibFuncFlags {

  /// <summary>This flag is intended for system-level functions or functions that type browsers should not display.</summary>
  FRestricted,

  /// <summary>The function returns an object that is a source of events.</summary>
  FSource,

  /// <summary>The function that supports data binding.</summary>
  FBindable,

  /// <summary>When set, any call to a method that sets the property results first in a call to `IPropertyNotifySink::OnRequestEdit`.</summary>
  FRequestEdit,

  /// <summary>The function that is displayed to the user as bindable. `System.Runtime.InteropServices.TypeLibFuncFlags.FBindable` must also be set.</summary>
  FDisplayBind,

  /// <summary>The function that best represents the object. Only one function in a type information can have this attribute.</summary>
  FDefaultBind,

  /// <summary>The function should not be displayed to the user, although it exists and is bindable.</summary>
  FHidden,

  /// <summary>The function supports `GetLastError`.</summary>
  FUsesGetLastError,

  /// <summary>Permits an optimization in which the compiler looks for a member named "xyz" on the type "abc". If such a member is found and is flagged as an accessor function for an element of the default collection, then a call is generated to that member function.</summary>
  FDefaultCollelem,

  /// <summary>The type information member is the default member for display in the user interface.</summary>
  FUiDefault,

  /// <summary>The property appears in an object browser, but not in a properties browser.</summary>
  FNonBrowsable,

  /// <summary>Tags the interface as having default behaviors.</summary>
  FReplaceable,

  /// <summary>The function is mapped as individual bindable properties.</summary>
  FImmediateBind,
}

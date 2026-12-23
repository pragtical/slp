using System.Runtime.InteropServices.ComTypes;

/// <summary>Identifies the constants that define the properties of a function.</summary>
public enum FUNCFLAGS {

  /// <summary>The function should not be accessible from macro languages. This flag is intended for system-level functions or functions that type browsers should not display.</summary>
  FUNCFLAG_FRESTRICTED,

  /// <summary>The function returns an object that is a source of events.</summary>
  FUNCFLAG_FSOURCE,

  /// <summary>The function that supports data binding.</summary>
  FUNCFLAG_FBINDABLE,

  /// <summary>When set, any call to a method that sets the property results first in a call to `IPropertyNotifySink::OnRequestEdit`. The implementation of `OnRequestEdit` determines if the call is allowed to set the property.</summary>
  FUNCFLAG_FREQUESTEDIT,

  /// <summary>The function that is displayed to the user as bindable. `System.Runtime.InteropServices.FUNCFLAGS.FUNCFLAG_FBINDABLE` must also be set.</summary>
  FUNCFLAG_FDISPLAYBIND,

  /// <summary>The function that best represents the object. Only one function in a type can have this attribute.</summary>
  FUNCFLAG_FDEFAULTBIND,

  /// <summary>The function should not be displayed to the user, although it exists and is bindable.</summary>
  FUNCFLAG_FHIDDEN,

  /// <summary>The function supports `GetLastError`. If an error occurs during the function, the caller can call `GetLastError` to retrieve the error code.</summary>
  FUNCFLAG_FUSESGETLASTERROR,

  /// <summary>Permits an optimization in which the compiler looks for a member named "xyz" on the type of "abc". If such a member is found, and is flagged as an accessor function for an element of the default collection, a call is generated to that member function. Permitted on members in dispinterfaces and interfaces; not permitted on modules.</summary>
  FUNCFLAG_FDEFAULTCOLLELEM,

  /// <summary>The type information member is the default member for display in the user interface.</summary>
  FUNCFLAG_FUIDEFAULT,

  /// <summary>The property appears in an object browser, but not in a properties browser.</summary>
  FUNCFLAG_FNONBROWSABLE,

  /// <summary>Tags the interface as having default behaviors.</summary>
  FUNCFLAG_FREPLACEABLE,

  /// <summary>Mapped as individual bindable properties.</summary>
  FUNCFLAG_FIMMEDIATEBIND,
}

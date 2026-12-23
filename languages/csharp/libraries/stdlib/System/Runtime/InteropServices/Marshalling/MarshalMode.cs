using System.Runtime.InteropServices.Marshalling;

/// <summary>Represents the different marshalling modes.</summary>
public enum MarshalMode {

  /// <summary>All modes. A marshaller specified with this mode will be used if there's no specific marshaller for a given usage mode.</summary>
  Default,

  /// <summary>By-value and `in` parameters in managed-to-unmanaged scenarios, like P/Invoke.</summary>
  ManagedToUnmanagedIn,

  /// <summary>`ref` parameters in managed-to-unmanaged scenarios, like P/Invoke.</summary>
  ManagedToUnmanagedRef,

  /// <summary>`out` parameters in managed-to-unmanaged scenarios, like P/Invoke.</summary>
  ManagedToUnmanagedOut,

  /// <summary>By-value and `in` parameters in unmanaged-to-managed scenarios, like Reverse P/Invoke.</summary>
  UnmanagedToManagedIn,

  /// <summary>`ref` parameters in unmanaged-to-managed scenarios, like Reverse P/Invoke.</summary>
  UnmanagedToManagedRef,

  /// <summary>`out` parameters in unmanaged-to-managed scenarios, like Reverse P/Invoke.</summary>
  UnmanagedToManagedOut,

  /// <summary>Elements of arrays passed with `in` or by-value in interop scenarios.</summary>
  ElementIn,

  /// <summary>Elements of arrays passed with `ref` or passed by-value with both `System.Runtime.InteropServices.InAttribute` and `System.Runtime.InteropServices.OutAttribute` in interop scenarios.</summary>
  ElementRef,

  /// <summary>Elements of arrays passed with `out` or passed by-value with only `System.Runtime.InteropServices.OutAttribute` in interop scenarios.</summary>
  ElementOut,
}

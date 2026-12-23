using System.Runtime.InteropServices.Java;

/// <summary>Use `JavaMarshal` from `System.Runtime.InteropServices.Java.JavaMarshal`.</summary>
public class JavaMarshal {

  /// <summary>Call `JavaMarshal.Initialize(markCrossReferences)`.</summary>
  public static void Initialize(method markCrossReferences);

  /// <summary>Call `JavaMarshal.CreateReferenceTrackingHandle(obj, context)` to obtain a `GCHandle` value.</summary>
  public static GCHandle CreateReferenceTrackingHandle(object obj, void* context);

  /// <summary>Call `JavaMarshal.GetContext(obj)` to obtain a `void*` value.</summary>
  public static void* GetContext(GCHandle obj);

  /// <summary>Call `JavaMarshal.FinishCrossReferenceProcessing(crossReferences, unreachableObjectHandles)`.</summary>
  public static void FinishCrossReferenceProcessing(MarkCrossReferencesArgs* crossReferences, ReadOnlySpan<GCHandle> unreachableObjectHandles);
}

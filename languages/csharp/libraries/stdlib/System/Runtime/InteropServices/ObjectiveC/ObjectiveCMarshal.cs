using System.Runtime.InteropServices.ObjectiveC;

/// <summary>API to enable Objective-C marshalling.</summary>
public class ObjectiveCMarshal {

  /// <summary>Call `ObjectiveCMarshal.Initialize(beginEndCallback, isReferencedCallback, trackedObjectEnteredFinalization, unhandledExceptionPropagationHandler)`.</summary>
  public static void Initialize(method beginEndCallback, method isReferencedCallback, method trackedObjectEnteredFinalization, UnhandledExceptionPropagationHandler unhandledExceptionPropagationHandler);

  /// <summary>Request native reference tracking for the supplied object.</summary>
  /// <param name="obj">The object to track.</param>
  /// <param name="taggedMemory">A pointer to memory tagged to the object.</param>
  /// <exception cref="T:System.InvalidOperationException">The ObjectiveCMarshal API has not been initialized.</exception>
  /// <returns>Reference tracking GC handle.</returns>
  public static GCHandle CreateReferenceTrackingHandle(object obj, out Span<IntPtr> taggedMemory);

  /// <summary>Call `ObjectiveCMarshal.GetOrCreateReferenceTrackingMemory(obj)` to obtain a `Span&lt;IntPtr&gt;` value.</summary>
  public static Span<IntPtr> GetOrCreateReferenceTrackingMemory(object obj);

  /// <summary>Set a function pointer override for an Objective-C runtime message passing export.</summary>
  /// <param name="msgSendFunction">The export to override.</param>
  /// <param name="func">The function override.</param>
  /// <exception cref="T:System.InvalidOperationException">The msgSend function has already been overridden.</exception>
  public static void SetMessageSendCallback(MessageSendFunction msgSendFunction, IntPtr func);

  /// <summary>Sets a pending exception to be thrown the next time the runtime is entered from an Objective-C msgSend P/Invoke.</summary>
  /// <param name="exception">The exception.</param>
  public static void SetMessageSendPendingException(Exception exception);

  /// <summary>Handler for unhandled Exceptions crossing the managed -&gt; native boundary (that is, Reverse P/Invoke).</summary>
  /// <param name="exception">Unhandled exception.</param>
  /// <param name="lastMethod">Last managed method.</param>
  /// <param name="context">Context provided to the returned function pointer.</param>
  /// <returns>Exception propagation callback.</returns>
  public class UnhandledExceptionPropagationHandler : MulticastDelegate {

    /// <summary>Call `new UnhandledExceptionPropagationHandler(object, method)`.</summary>
    public UnhandledExceptionPropagationHandler(object object, IntPtr method);

    /// <summary>Call `Invoke(exception, lastMethod, context)` to obtain a `method` value.</summary>
    public method Invoke(Exception exception, RuntimeMethodHandle lastMethod, out IntPtr context);

    /// <summary>Call `BeginInvoke(exception, lastMethod, context, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(Exception exception, RuntimeMethodHandle lastMethod, out IntPtr context, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(context, result)` to obtain a `method` value.</summary>
    public method EndInvoke(out IntPtr context, IAsyncResult result);
  }

  /// <summary>Objective-C msgSend function override options.</summary>
  public enum MessageSendFunction {

    /// <summary>Overrides the Objective-C runtime's msgSend().</summary>
    MsgSend,

    /// <summary>Overrides the Objective-C runtime's objc_msgSend_fpret().</summary>
    MsgSendFpret,

    /// <summary>Overrides the Objective-C runtime's objc_msgSend_stret().</summary>
    MsgSendStret,

    /// <summary>Overrides the Objective-C runtime's objc_msgSendSuper().</summary>
    MsgSendSuper,

    /// <summary>Overrides the Objective-C runtime's objc_msgSendSuper_stret().</summary>
    MsgSendSuperStret,
  }
}

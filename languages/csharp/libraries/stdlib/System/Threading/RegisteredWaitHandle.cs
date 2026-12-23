using System.Threading;

/// <summary>Represents a handle that has been registered when calling `System.Threading.ThreadPool.RegisterWaitForSingleObject(System.Threading.WaitHandle,System.Threading.WaitOrTimerCallback,System.Object,System.UInt32,System.Boolean)`. This class cannot be inherited.</summary>
public class RegisteredWaitHandle : MarshalByRefObject {

  /// <summary>Cancels a registered wait operation issued by the `System.Threading.ThreadPool.RegisterWaitForSingleObject(System.Threading.WaitHandle,System.Threading.WaitOrTimerCallback,System.Object,System.UInt32,System.Boolean)` method.</summary>
  /// <param name="waitObject">The `System.Threading.WaitHandle` to be signaled.</param>
  /// <returns>`true` if the function succeeds; otherwise, `false`.</returns>
  public bool Unregister(WaitHandle waitObject);
}

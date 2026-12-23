using System;

/// <summary>Represents the method that handles the `System.AppDomain.AssemblyLoad` event of an `System.AppDomain`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="args">An `System.AssemblyLoadEventArgs` that contains the event data.</param>
public class AssemblyLoadEventHandler : MulticastDelegate {

  /// <summary>Call `new AssemblyLoadEventHandler(object, method)`.</summary>
  public AssemblyLoadEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, args)`.</summary>
  public void Invoke(object sender, AssemblyLoadEventArgs args);

  /// <summary>Call `BeginInvoke(sender, args, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, AssemblyLoadEventArgs args, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}

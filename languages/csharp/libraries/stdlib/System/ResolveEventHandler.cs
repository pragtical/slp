using System;

/// <summary>Represents a method that handles the `System.AppDomain.TypeResolve`, `System.AppDomain.ResourceResolve`, or `System.AppDomain.AssemblyResolve` event of an `System.AppDomain`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="args">The event data.</param>
/// <returns>The assembly that resolves the type, assembly, or resource; or `null` if the assembly cannot be resolved.</returns>
public class ResolveEventHandler : MulticastDelegate {

  /// <summary>Call `new ResolveEventHandler(object, method)`.</summary>
  public ResolveEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, args)` to obtain a `Assembly` value.</summary>
  public Assembly Invoke(object sender, ResolveEventArgs args);

  /// <summary>Call `BeginInvoke(sender, args, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ResolveEventArgs args, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `Assembly` value.</summary>
  public Assembly EndInvoke(IAsyncResult result);
}

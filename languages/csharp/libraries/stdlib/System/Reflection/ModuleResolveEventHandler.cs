using System.Reflection;

/// <summary>Represents the method that will handle the `System.Reflection.Assembly.ModuleResolve` event of an `System.Reflection.Assembly`.</summary>
/// <param name="sender">The assembly that was the source of the event.</param>
/// <param name="e">The arguments supplied by the object describing the event.</param>
/// <returns>The module that satisfies the request.</returns>
public class ModuleResolveEventHandler : MulticastDelegate {

  /// <summary>Call `new ModuleResolveEventHandler(object, method)`.</summary>
  public ModuleResolveEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)` to obtain a `Module` value.</summary>
  public Module Invoke(object sender, ResolveEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ResolveEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `Module` value.</summary>
  public Module EndInvoke(IAsyncResult result);
}

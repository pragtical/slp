using System.ComponentModel.Design.Serialization;

/// <summary>Represents the method that handles the `System.ComponentModel.Design.Serialization.IDesignerSerializationManager.ResolveName` event of a serialization manager.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ComponentModel.Design.Serialization.ResolveNameEventArgs` that contains the event data.</param>
public class ResolveNameEventHandler : MulticastDelegate {

  /// <summary>Call `new ResolveNameEventHandler(object, method)`.</summary>
  public ResolveNameEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ResolveNameEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ResolveNameEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}

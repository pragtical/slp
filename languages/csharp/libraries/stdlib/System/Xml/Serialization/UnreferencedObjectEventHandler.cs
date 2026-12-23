using System.Xml.Serialization;

/// <summary>Represents the method that handles the `System.Xml.Serialization.XmlSerializer.UnreferencedObject` event of an `System.Xml.Serialization.XmlSerializer`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.Xml.Serialization.UnreferencedObjectEventArgs` that contains the event data.</param>
public class UnreferencedObjectEventHandler : MulticastDelegate {

  /// <summary>Call `new UnreferencedObjectEventHandler(object, method)`.</summary>
  public UnreferencedObjectEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, UnreferencedObjectEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, UnreferencedObjectEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}

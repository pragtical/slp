using System.Xml.Schema;

/// <summary>Represents the callback method that will handle XML schema validation events and the `System.Xml.Schema.ValidationEventArgs`.</summary>
/// <param name="sender">The source of the event. Note Determine the type of a sender before using it in your code. You cannot assume that the sender is an instance of a particular type. The sender is also not guaranteed to not be null. Always surround your casts with failure handling logic.</param>
/// <param name="e">The event data.</param>
public class ValidationEventHandler : MulticastDelegate {

  /// <summary>Call `new ValidationEventHandler(object, method)`.</summary>
  public ValidationEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ValidationEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ValidationEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}

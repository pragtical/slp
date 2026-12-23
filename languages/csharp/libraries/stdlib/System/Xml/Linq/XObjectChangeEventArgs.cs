using System.Xml.Linq;

/// <summary>Provides data for the `System.Xml.Linq.XObject.Changing` and `System.Xml.Linq.XObject.Changed` events.</summary>
public class XObjectChangeEventArgs : EventArgs {

  /// <summary>Event argument for an `System.Xml.Linq.XObjectChange.Add` change event.</summary>
  public static XObjectChangeEventArgs Add;

  /// <summary>Event argument for a `System.Xml.Linq.XObjectChange.Name` change event.</summary>
  public static XObjectChangeEventArgs Name;

  /// <summary>Event argument for a `System.Xml.Linq.XObjectChange.Remove` change event.</summary>
  public static XObjectChangeEventArgs Remove;

  /// <summary>Event argument for a `System.Xml.Linq.XObjectChange.Value` change event.</summary>
  public static XObjectChangeEventArgs Value;

  /// <summary>Gets the type of change.</summary>
  /// <returns>An `System.Xml.Linq.XObjectChange` that contains the type of change.</returns>
  public XObjectChange ObjectChange { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Linq.XObjectChangeEventArgs` class.</summary>
  /// <param name="objectChange">An `System.Xml.Linq.XObjectChange` that contains the event arguments for LINQ to XML events.</param>
  public XObjectChangeEventArgs(XObjectChange objectChange);
}

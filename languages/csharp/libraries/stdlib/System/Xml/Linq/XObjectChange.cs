using System.Xml.Linq;

/// <summary>Specifies the event type when an event is raised for an `System.Xml.Linq.XObject`.</summary>
public enum XObjectChange {

  /// <summary>An `System.Xml.Linq.XObject` has been or will be added to an `System.Xml.Linq.XContainer`.</summary>
  Add,

  /// <summary>An `System.Xml.Linq.XObject` has been or will be removed from an `System.Xml.Linq.XContainer`.</summary>
  Remove,

  /// <summary>An `System.Xml.Linq.XObject` has been or will be renamed.</summary>
  Name,

  /// <summary>The value of an `System.Xml.Linq.XObject` has been or will be changed. In addition, a change in the serialization of an empty element (either from an empty tag to start/end tag pair or vice versa) raises this event.</summary>
  Value,
}

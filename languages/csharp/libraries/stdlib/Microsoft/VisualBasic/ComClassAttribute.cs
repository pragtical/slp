using Microsoft.VisualBasic;

/// <summary>The `ComClassAttribute` attribute instructs the compiler to add metadata that allows a class to be exposed as a COM object.</summary>
public class ComClassAttribute : Attribute {

  /// <summary>Gets a class ID used to uniquely identify a class.</summary>
  /// <returns>Read-only. A string that can be used by the compiler to uniquely identify the class when a COM object is created.</returns>
  public string ClassID { get; }

  /// <summary>Gets an event ID used to uniquely identify an event.</summary>
  /// <returns>Read only. A string that can be used by the compiler to uniquely identify an event for the class when a COM object is created.</returns>
  public string EventID { get; }

  /// <summary>Gets an interface ID used to uniquely identify an interface.</summary>
  /// <returns>Read-only. A string that can be used by the compiler to uniquely identify an interface for the class when a COM object is created.</returns>
  public string InterfaceID { get; }

  /// <summary>Indicates that the COM interface name shadows another member of the class or base class.</summary>
  /// <returns>A `Boolean` value that indicates that the COM interface name shadows another member of the class or base class.</returns>
  public bool InterfaceShadows { get; set; }

  /// <summary>Initializes a new instance of the `ComClassAttribute` class.</summary>
  public ComClassAttribute();

  /// <summary>Initializes a new instance of the `ComClassAttribute` class.</summary>
  /// <param name="_ClassID">Initializes the value of the `ClassID` property that is used to uniquely identify a class.</param>
  public ComClassAttribute(string _ClassID);

  /// <summary>Initializes a new instance of the `ComClassAttribute` class.</summary>
  /// <param name="_ClassID">Initializes the value of the `ClassID` property that is used to uniquely identify a class.</param>
  /// <param name="_InterfaceID">Initializes the value of the `InterfaceID` property that is used to uniquely identify an interface.</param>
  public ComClassAttribute(string _ClassID, string _InterfaceID);

  /// <summary>Initializes a new instance of the `ComClassAttribute` class.</summary>
  /// <param name="_ClassID">Initializes the value of the `ClassID` property that is used to uniquely identify a class.</param>
  /// <param name="_InterfaceID">Initializes the value of the `InterfaceID` property that is used to uniquely identify an interface.</param>
  /// <param name="_EventId">Initializes the value of the `EventID` property that is used to uniquely identify an event.</param>
  public ComClassAttribute(string _ClassID, string _InterfaceID, string _EventId);
}

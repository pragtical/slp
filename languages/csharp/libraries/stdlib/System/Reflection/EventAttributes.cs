using System.Reflection;

/// <summary>Specifies the attributes of an event.</summary>
public enum EventAttributes {

  /// <summary>Specifies that the event has no attributes.</summary>
  None,

  /// <summary>Specifies that the event is special in a way described by the name.</summary>
  SpecialName,

  /// <summary>Specifies a reserved flag for common language runtime use only.</summary>
  ReservedMask,

  /// <summary>Specifies that the common language runtime should check name encoding.</summary>
  RTSpecialName,
}

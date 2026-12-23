using System.Reflection;

/// <summary>Defines the attributes that can be associated with a parameter. These are defined in CorHdr.h.</summary>
public enum ParameterAttributes {

  /// <summary>Specifies that there is no parameter attribute.</summary>
  None,

  /// <summary>Specifies that the parameter is an input parameter.</summary>
  In,

  /// <summary>Specifies that the parameter is an output parameter.</summary>
  Out,

  /// <summary>Specifies that the parameter is a locale identifier (lcid).</summary>
  Lcid,

  /// <summary>Specifies that the parameter is a return value.</summary>
  Retval,

  /// <summary>Specifies that the parameter is optional.</summary>
  Optional,

  /// <summary>Specifies that the parameter has a default value.</summary>
  HasDefault,

  /// <summary>Specifies that the parameter has field marshaling information.</summary>
  HasFieldMarshal,

  /// <summary>Reserved.</summary>
  Reserved3,

  /// <summary>Reserved.</summary>
  Reserved4,

  /// <summary>Specifies that the parameter is reserved.</summary>
  ReservedMask,
}

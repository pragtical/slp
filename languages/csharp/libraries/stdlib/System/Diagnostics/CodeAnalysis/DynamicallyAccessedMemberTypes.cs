using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies the types of members that are dynamically accessed. This enumeration has a `System.FlagsAttribute` attribute that allows a bitwise combination of its member values.</summary>
public enum DynamicallyAccessedMemberTypes {

  /// <summary>Specifies all members.</summary>
  All,

  /// <summary>Specifies no members.</summary>
  None,

  /// <summary>Specifies the default, parameterless public constructor.</summary>
  PublicParameterlessConstructor,

  /// <summary>Specifies all public constructors.</summary>
  PublicConstructors,

  /// <summary>Specifies all non-public constructors.</summary>
  NonPublicConstructors,

  /// <summary>Specifies all public methods.</summary>
  PublicMethods,

  /// <summary>Specifies all non-public methods.</summary>
  NonPublicMethods,

  /// <summary>Specifies all public fields.</summary>
  PublicFields,

  /// <summary>Specifies all non-public fields.</summary>
  NonPublicFields,

  /// <summary>Specifies all public nested types.</summary>
  PublicNestedTypes,

  /// <summary>Specifies all non-public nested types.</summary>
  NonPublicNestedTypes,

  /// <summary>Specifies all public properties.</summary>
  PublicProperties,

  /// <summary>Specifies all non-public properties.</summary>
  NonPublicProperties,

  /// <summary>Specifies all public events.</summary>
  PublicEvents,

  /// <summary>Specifies all non-public events.</summary>
  NonPublicEvents,

  /// <summary>Specifies all interfaces implemented by the type.</summary>
  Interfaces,

  /// <summary>Specifies all non-public constructors, including those inherited from base classes.</summary>
  NonPublicConstructorsWithInherited,

  /// <summary>Specifies all non-public methods, including those inherited from base classes.</summary>
  NonPublicMethodsWithInherited,

  /// <summary>Specifies all methods, including those inherited from base classes.</summary>
  AllMethods,

  /// <summary>Specifies all non-public fields, including those inherited from base classes.</summary>
  NonPublicFieldsWithInherited,

  /// <summary>Specifies all fields, including those inherited from base classes.</summary>
  AllFields,

  /// <summary>Specifies all non-public nested types, including those inherited from base classes.</summary>
  NonPublicNestedTypesWithInherited,

  /// <summary>Specifies all non-public properties, including those inherited from base classes.</summary>
  NonPublicPropertiesWithInherited,

  /// <summary>Specifies all properties, including those inherited from base classes.</summary>
  AllProperties,

  /// <summary>Specifies all non-public events, including those inherited from base classes.</summary>
  NonPublicEventsWithInherited,

  /// <summary>Specifies all events, including those inherited from base classes.</summary>
  AllEvents,

  /// <summary>Specifies all public constructors, including those inherited from base classes.</summary>
  PublicConstructorsWithInherited,

  /// <summary>Specifies all constructors, including those inherited from base classes.</summary>
  AllConstructors,

  /// <summary>Specifies all public nested types, including those inherited from base classes.</summary>
  PublicNestedTypesWithInherited,

  /// <summary>Specifies all nested types, including those inherited from base classes.</summary>
  AllNestedTypes,
}

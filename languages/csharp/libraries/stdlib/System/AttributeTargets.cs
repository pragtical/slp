using System;

/// <summary>Specifies the application elements on which it is valid to apply an attribute.</summary>
public enum AttributeTargets {

  /// <summary>Attribute can be applied to an assembly.</summary>
  Assembly,

  /// <summary>Attribute can be applied to a module. `Module` refers to a portable executable file (.dll or.exe) and not a Visual Basic standard module.</summary>
  Module,

  /// <summary>Attribute can be applied to a class.</summary>
  Class,

  /// <summary>Attribute can be applied to a structure; that is, a value type.</summary>
  Struct,

  /// <summary>Attribute can be applied to an enumeration.</summary>
  Enum,

  /// <summary>Attribute can be applied to a constructor.</summary>
  Constructor,

  /// <summary>Attribute can be applied to a method.</summary>
  Method,

  /// <summary>Attribute can be applied to a property.</summary>
  Property,

  /// <summary>Attribute can be applied to a field.</summary>
  Field,

  /// <summary>Attribute can be applied to an event.</summary>
  Event,

  /// <summary>Attribute can be applied to an interface.</summary>
  Interface,

  /// <summary>Attribute can be applied to a parameter.</summary>
  Parameter,

  /// <summary>Attribute can be applied to a delegate.</summary>
  Delegate,

  /// <summary>Attribute can be applied to a return value.</summary>
  ReturnValue,

  /// <summary>Attribute can be applied to a generic parameter. Currently, this attribute can be applied only in C#, Microsoft intermediate language (MSIL), and emitted code.</summary>
  GenericParameter,

  /// <summary>Attribute can be applied to any application element.</summary>
  All,
}

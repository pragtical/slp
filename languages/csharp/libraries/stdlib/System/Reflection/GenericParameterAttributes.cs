using System.Reflection;

/// <summary>Describes the constraints on a generic type parameter of a generic type or method.</summary>
public enum GenericParameterAttributes {

  /// <summary>There are no special flags.</summary>
  None,

  /// <summary>The generic type parameter is covariant. A covariant type parameter can appear as the result type of a method, the type of a read-only field, a declared base type, or an implemented interface.</summary>
  Covariant,

  /// <summary>The generic type parameter is contravariant. A contravariant type parameter can appear as a parameter type in method signatures.</summary>
  Contravariant,

  /// <summary>Selects the combination of all variance flags. This value is the result of using logical OR to combine the following flags: `System.Reflection.GenericParameterAttributes.Contravariant` and `System.Reflection.GenericParameterAttributes.Covariant`.</summary>
  VarianceMask,

  /// <summary>A type can be substituted for the generic type parameter only if it is a reference type.</summary>
  ReferenceTypeConstraint,

  /// <summary>A type can be substituted for the generic type parameter only if it is a value type and is not nullable.</summary>
  NotNullableValueTypeConstraint,

  /// <summary>A type can be substituted for the generic type parameter only if it has a parameterless constructor.</summary>
  DefaultConstructorConstraint,

  /// <summary>Selects the combination of all special constraint flags. This value is the result of using logical OR to combine the following flags: `System.Reflection.GenericParameterAttributes.DefaultConstructorConstraint`, `System.Reflection.GenericParameterAttributes.ReferenceTypeConstraint`, and `System.Reflection.GenericParameterAttributes.NotNullableValueTypeConstraint`.</summary>
  SpecialConstraintMask,

  /// <summary>The generic type parameter can be `ByRefLike`.</summary>
  AllowByRefLike,
}

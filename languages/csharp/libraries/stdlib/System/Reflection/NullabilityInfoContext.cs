using System.Reflection;

/// <summary>Provides APIs for populating nullability information and context from reflection members: `System.Reflection.ParameterInfo`, `System.Reflection.FieldInfo`, `System.Reflection.PropertyInfo`, and `System.Reflection.EventInfo`.</summary>
public class NullabilityInfoContext {

  /// <summary>Initializes a new instance of the `System.Reflection.NullabilityInfoContext` class.</summary>
  public NullabilityInfoContext();

  /// <summary>Populates a `System.Reflection.NullabilityInfo` for the given `System.Reflection.EventInfo`. If the `nullablePublicOnly` feature is set for an assembly, like it does in the .NET SDK, the private and/or internal member's nullability attributes are omitted, and the API will return the `System.Reflection.NullabilityState.Unknown` state.</summary>
  /// <param name="eventInfo">The event for which to populate nullability information.</param>
  /// <exception cref="T:System.ArgumentNullException">`eventInfo` is `null`.</exception>
  /// <returns>A `System.Reflection.NullabilityInfo` instance.</returns>
  public NullabilityInfo Create(EventInfo eventInfo);

  /// <summary>Populates a `System.Reflection.NullabilityInfo` for the given `System.Reflection.FieldInfo`. If the `nullablePublicOnly` feature is set for an assembly, like it does in the .NET SDK, the private and/or internal member's nullability attributes are omitted, and the API will return the `System.Reflection.NullabilityState.Unknown` state.</summary>
  /// <param name="fieldInfo">The field for which to populate the nullability information.</param>
  /// <exception cref="T:System.ArgumentNullException">`fieldInfo` is `null`.</exception>
  /// <returns>A `System.Reflection.NullabilityInfo` instance.</returns>
  public NullabilityInfo Create(FieldInfo fieldInfo);

  /// <summary>Populates a `System.Reflection.NullabilityInfo` for the given `System.Reflection.ParameterInfo`. If the `nullablePublicOnly` feature is set for an assembly, like it does in the .NET SDK, the private and/or internal member's nullability attributes are omitted, and the API will return the `System.Reflection.NullabilityState.Unknown` state.</summary>
  /// <param name="parameterInfo">The parameter for which to populate the nullability information.</param>
  /// <exception cref="T:System.ArgumentNullException">`parameterInfo` is `null`.</exception>
  /// <returns>A `System.Reflection.NullabilityInfo` instance.</returns>
  public NullabilityInfo Create(ParameterInfo parameterInfo);

  /// <summary>Populates a `System.Reflection.NullabilityInfo` for the given `System.Reflection.PropertyInfo`. If the `nullablePublicOnly` feature is set for an assembly, like it does in the .NET SDK, the private and/or internal member's nullability attributes are omitted, and the API will return the `System.Reflection.NullabilityState.Unknown` state.</summary>
  /// <param name="propertyInfo">The property for which to populate the nullability information.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyInfo` is `null`.</exception>
  /// <returns>A `System.Reflection.NullabilityInfo` instance.</returns>
  public NullabilityInfo Create(PropertyInfo propertyInfo);
}

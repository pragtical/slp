using System;

/// <summary>Describes objects that contain both a managed pointer to a location and a runtime representation of the type that may be stored at that location.</summary>
public struct TypedReference {

  /// <summary>Checks if this object is equal to the specified object.</summary>
  /// <param name="o">The object with which to compare the current object.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented.</exception>
  /// <returns>`true` if this object is equal to the specified object; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Returns the hash code of this object.</summary>
  /// <returns>The hash code of this object.</returns>
  public int GetHashCode();

  /// <summary>Returns the type of the target of the specified `TypedReference`.</summary>
  /// <param name="value">The value whose target's type is to be returned.</param>
  /// <returns>The type of the target of the specified `TypedReference`.</returns>
  public static Type GetTargetType(TypedReference value);

  /// <summary>Makes a `TypedReference` for a field identified by a specified object and list of field descriptions.</summary>
  /// <param name="target">An object that contains the field described by the first element of `flds`.</param>
  /// <param name="flds">A list of field descriptions where each element describes a field that contains the field described by the succeeding element. Each described field must be a value type. The field descriptions must be `RuntimeFieldInfo` objects supplied by the type system.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` or `flds` is `null`. -or- An element of `flds` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `flds` array has no elements. -or- An element of `flds` is not a `RuntimeFieldInfo` object. -or- The `System.Reflection.FieldInfo.IsInitOnly` or `System.Reflection.FieldInfo.IsStatic` property of an element of `flds` is `true`.</exception>
  /// <exception cref="T:System.MissingMemberException">Parameter `target` does not contain the field described by the first element of `flds`, or an element of `flds` describes a field that is not contained in the field described by the succeeding element of `flds`. -or- The field described by an element of `flds` is not a value type.</exception>
  /// <returns>A `System.TypedReference` for the field described by the last element of `flds`.</returns>
  public static TypedReference MakeTypedReference(object target, FieldInfo[] flds);

  /// <summary>Converts the specified value to a `TypedReference`. This method is not supported.</summary>
  /// <param name="target">The target of the conversion.</param>
  /// <param name="value">The value to be converted.</param>
  /// <exception cref="T:System.NotSupportedException">In all cases.</exception>
  public static void SetTypedReference(TypedReference target, object value);

  /// <summary>Returns the internal metadata type handle for the specified `TypedReference`.</summary>
  /// <param name="value">The `TypedReference` for which the type handle is requested.</param>
  /// <returns>The internal metadata type handle for the specified `TypedReference`.</returns>
  public static RuntimeTypeHandle TargetTypeToken(TypedReference value);

  /// <summary>Converts the specified `TypedReference` to an `Object`.</summary>
  /// <param name="value">The `TypedReference` to be converted.</param>
  /// <returns>An `System.Object` converted from a `TypedReference`.</returns>
  public static object ToObject(TypedReference value);
}

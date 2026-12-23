using System;

/// <summary>Supports a value type that can be assigned `null`. This class cannot be inherited.</summary>
public class Nullable {

  /// <summary>Compares the relative values of two `System.Nullable` objects.</summary>
  /// <param name="n1">A `System.Nullable` object.</param>
  /// <param name="n2">A `System.Nullable` object.</param>
  /// <returns>An integer that indicates the relative values of the `n1` and `n2` parameters. ``` Return Value`` Description```` Less than zero`` The `System.Nullable.HasValue` property for `n1` is `false`, and the `System.Nullable.HasValue` property for `n2` is `true`, or the `System.Nullable.HasValue` properties for `n1` and `n2` are `true`, and the value of the `System.Nullable.Value` property for `n1` is less than the value of the `System.Nullable.Value` property for `n2`.```` Zero`` The `System.Nullable.HasValue` properties for `n1` and `n2` are `false`, or the `System.Nullable.HasValue` properties for `n1` and `n2` are `true`, and the value of the `System.Nullable.Value` property for `n1` is equal to the value of the `System.Nullable.Value` property for `n2`.```` Greater than zero`` The `System.Nullable.HasValue` property for `n1` is `true`, and the `System.Nullable.HasValue` property for `n2` is `false`, or the `System.Nullable.HasValue` properties for `n1` and `n2` are `true`, and the value of the `System.Nullable.Value` property for `n1` is greater than the value of the `System.Nullable.Value` property for `n2`.```</returns>
  public static int Compare<T>(Nullable<T> n1, Nullable<T> n2);

  /// <summary>Indicates whether two specified `System.Nullable` objects are equal.</summary>
  /// <param name="n1">A `System.Nullable` object.</param>
  /// <param name="n2">A `System.Nullable` object.</param>
  /// <returns>`true` if the `n1` parameter is equal to the `n2` parameter; otherwise, `false`. The return value depends on the `System.Nullable.HasValue` and `System.Nullable.Value` properties of the two parameters that are compared. ``` Return Value`` Description`````true``` The `System.Nullable.HasValue` properties for `n1` and `n2` are `false`, or the `System.Nullable.HasValue` properties for `n1` and `n2` are `true`, and the `System.Nullable.Value` properties of the parameters are equal.`````false``` The `System.Nullable.HasValue` property is `true` for one parameter and `false` for the other parameter, or the `System.Nullable.HasValue` properties for `n1` and `n2` are `true`, and the `System.Nullable.Value` properties of the parameters are unequal.```</returns>
  public static bool Equals<T>(Nullable<T> n1, Nullable<T> n2);

  /// <summary>Returns the underlying type argument of the specified nullable type.</summary>
  /// <param name="nullableType">A `System.Type` object that describes a closed generic nullable type.</param>
  /// <exception cref="T:System.ArgumentNullException">`nullableType` is `null`.</exception>
  /// <returns>The type argument of the `nullableType` parameter, if the `nullableType` parameter is a closed generic nullable type; otherwise, `null`.</returns>
  public static Type GetUnderlyingType(Type nullableType);

  /// <summary>Retrieves a readonly reference to the location in the `System.Nullable` instance where the value is stored.</summary>
  /// <param name="nullable">The readonly reference to the input `System.Nullable` value.</param>
  /// <returns>A readonly reference to the location where the instance's `T` value is stored. If the instance's `System.Nullable.HasValue` is `false`, the current value at that location may be the default value.</returns>
  public static T GetValueRefOrDefaultRef<T>(in Nullable<T> nullable);
}

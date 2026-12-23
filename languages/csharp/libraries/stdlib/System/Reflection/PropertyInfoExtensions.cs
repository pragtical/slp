using System.Reflection;

/// <summary>Use `PropertyInfoExtensions` from `System.Reflection.PropertyInfoExtensions`.</summary>
public class PropertyInfoExtensions {

  /// <summary>Call `PropertyInfoExtensions.GetAccessors(property)` to obtain a `MethodInfo[]` value.</summary>
  public static MethodInfo[] GetAccessors(PropertyInfo property);

  /// <summary>Call `PropertyInfoExtensions.GetAccessors(property, nonPublic)` to obtain a `MethodInfo[]` value.</summary>
  public static MethodInfo[] GetAccessors(PropertyInfo property, bool nonPublic);

  /// <summary>Call `PropertyInfoExtensions.GetGetMethod(property)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetGetMethod(PropertyInfo property);

  /// <summary>Call `PropertyInfoExtensions.GetGetMethod(property, nonPublic)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetGetMethod(PropertyInfo property, bool nonPublic);

  /// <summary>Call `PropertyInfoExtensions.GetSetMethod(property)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetSetMethod(PropertyInfo property);

  /// <summary>Call `PropertyInfoExtensions.GetSetMethod(property, nonPublic)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetSetMethod(PropertyInfo property, bool nonPublic);
}

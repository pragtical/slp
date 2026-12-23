using System.Reflection;

/// <summary>Contains static methods for retrieving custom attributes.</summary>
public class CustomAttributeExtensions {

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified assembly.</summary>
  /// <param name="element">The assembly to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <returns>A custom attribute that matches `attributeType`, or `null` if no such attribute is found.</returns>
  public static Attribute GetCustomAttribute(Assembly element, Type attributeType);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A custom attribute that matches `attributeType`, or `null` if no such attribute is found.</returns>
  public static Attribute GetCustomAttribute(MemberInfo element, Type attributeType);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified member, and optionally inspects the ancestors of that member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A custom attribute that matches `attributeType`, or `null` if no such attribute is found.</returns>
  public static Attribute GetCustomAttribute(MemberInfo element, Type attributeType, bool inherit);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified module.</summary>
  /// <param name="element">The module to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <returns>A custom attribute that matches `attributeType`, or `null` if no such attribute is found.</returns>
  public static Attribute GetCustomAttribute(Module element, Type attributeType);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A custom attribute that matches `attributeType`, or `null` if no such attribute is found.</returns>
  public static Attribute GetCustomAttribute(ParameterInfo element, Type attributeType);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified parameter, and optionally inspects the ancestors of that parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A custom attribute matching `attributeType`, or `null` if no such attribute is found.</returns>
  public static Attribute GetCustomAttribute(ParameterInfo element, Type attributeType, bool inherit);

  /// <summary>Retrieves a collection of custom attributes that are applied to a specified assembly.</summary>
  /// <param name="element">The assembly to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(Assembly element);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified assembly.</summary>
  /// <param name="element">The assembly to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `attributeType`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(Assembly element, Type attributeType);

  /// <summary>Retrieves a collection of custom attributes that are applied to a specified member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(MemberInfo element);

  /// <summary>Retrieves a collection of custom attributes that are applied to a specified member, and optionally inspects the ancestors of that member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` that match the specified criteria, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(MemberInfo element, bool inherit);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `attributeType`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(MemberInfo element, Type attributeType);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified member, and optionally inspects the ancestors of that member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `attributeType`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(MemberInfo element, Type attributeType, bool inherit);

  /// <summary>Retrieves a collection of custom attributes that are applied to a specified module.</summary>
  /// <param name="element">The module to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(Module element);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified module.</summary>
  /// <param name="element">The module to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `attributeType`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(Module element, Type attributeType);

  /// <summary>Retrieves a collection of custom attributes that are applied to a specified parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(ParameterInfo element);

  /// <summary>Retrieves a collection of custom attributes that are applied to a specified parameter, and optionally inspects the ancestors of that parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(ParameterInfo element, bool inherit);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `attributeType`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(ParameterInfo element, Type attributeType);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified parameter, and optionally inspects the ancestors of that parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `attributeType`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<Attribute> GetCustomAttributes(ParameterInfo element, Type attributeType, bool inherit);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified assembly.</summary>
  /// <param name="element">The assembly to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `T`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<T> GetCustomAttributes<T>(Assembly element);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `T`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<T> GetCustomAttributes<T>(MemberInfo element);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified member, and optionally inspects the ancestors of that member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `T`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<T> GetCustomAttributes<T>(MemberInfo element, bool inherit);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified module.</summary>
  /// <param name="element">The module to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `T`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<T> GetCustomAttributes<T>(Module element);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `T`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<T> GetCustomAttributes<T>(ParameterInfo element);

  /// <summary>Retrieves a collection of custom attributes of a specified type that are applied to a specified parameter, and optionally inspects the ancestors of that parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A collection of the custom attributes that are applied to `element` and that match `T`, or an empty collection if no such attributes exist.</returns>
  public static IEnumerable<T> GetCustomAttributes<T>(ParameterInfo element, bool inherit);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified assembly.</summary>
  /// <param name="element">The assembly to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <returns>A custom attribute that matches `T`, or `null` if no such attribute is found.</returns>
  public static T GetCustomAttribute<T>(Assembly element);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A custom attribute that matches `T`, or `null` if no such attribute is found.</returns>
  public static T GetCustomAttribute<T>(MemberInfo element);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified member, and optionally inspects the ancestors of that member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A custom attribute that matches `T`, or `null` if no such attribute is found.</returns>
  public static T GetCustomAttribute<T>(MemberInfo element, bool inherit);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified module.</summary>
  /// <param name="element">The module to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <returns>A custom attribute that matches `T`, or `null` if no such attribute is found.</returns>
  public static T GetCustomAttribute<T>(Module element);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A custom attribute that matches `T`, or `null` if no such attribute is found.</returns>
  public static T GetCustomAttribute<T>(ParameterInfo element);

  /// <summary>Retrieves a custom attribute of a specified type that is applied to a specified parameter, and optionally inspects the ancestors of that parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A custom attribute that matches `T`, or `null` if no such attribute is found.</returns>
  public static T GetCustomAttribute<T>(ParameterInfo element, bool inherit);

  /// <summary>Indicates whether custom attributes of a specified type are applied to a specified assembly.</summary>
  /// <param name="element">The assembly to inspect.</param>
  /// <param name="attributeType">The type of the attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if an attribute of the specified type is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(Assembly element, Type attributeType);

  /// <summary>Indicates whether custom attributes of a specified type are applied to a specified member.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <returns>`true` if an attribute of the specified type is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(MemberInfo element, Type attributeType);

  /// <summary>Indicates whether custom attributes of a specified type are applied to a specified member, and, optionally, applied to its ancestors.</summary>
  /// <param name="element">The member to inspect.</param>
  /// <param name="attributeType">The type of the attribute to search for.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <returns>`true` if an attribute of the specified type is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(MemberInfo element, Type attributeType, bool inherit);

  /// <summary>Indicates whether custom attributes of a specified type are applied to a specified module.</summary>
  /// <param name="element">The module to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if an attribute of the specified type is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(Module element, Type attributeType);

  /// <summary>Indicates whether custom attributes of a specified type are applied to a specified parameter.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if an attribute of the specified type is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(ParameterInfo element, Type attributeType);

  /// <summary>Indicates whether custom attributes of a specified type are applied to a specified parameter, and, optionally, applied to its ancestors.</summary>
  /// <param name="element">The parameter to inspect.</param>
  /// <param name="attributeType">The type of attribute to search for.</param>
  /// <param name="inherit">`true` to inspect the ancestors of `element`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if an attribute of the specified type is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(ParameterInfo element, Type attributeType, bool inherit);
}

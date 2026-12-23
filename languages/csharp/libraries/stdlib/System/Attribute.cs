using System;

/// <summary>Represents the base class for custom attributes.</summary>
public class Attribute {

  /// <summary>When implemented in a derived class, gets a unique identifier for this `System.Attribute`.</summary>
  /// <returns>An `System.Object` that is a unique identifier for the attribute.</returns>
  public object TypeId { get; }

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An `System.Object` to compare with this instance or `null`.</param>
  /// <returns>`true` if `obj` and this instance are of the same type and have identical field values; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Retrieves a custom attribute applied to a specified assembly. Parameters specify the assembly and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Assembly` class that describes a reusable collection of modules.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <returns>A reference to the single custom attribute of type `attributeType` that is applied to `element`, or `null` if there is no such attribute.</returns>
  public static Attribute GetCustomAttribute(Assembly element, Type attributeType);

  /// <summary>Retrieves a custom attribute applied to an assembly. Parameters specify the assembly, the type of the custom attribute to search for, and an ignored search option.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Assembly` class that describes a reusable collection of modules.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">This parameter is ignored, and does not affect the operation of this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <returns>A reference to the single custom attribute of type `attributeType` that is applied to `element`, or `null` if there is no such attribute.</returns>
  public static Attribute GetCustomAttribute(Assembly element, Type attributeType, bool inherit);

  /// <summary>Retrieves a custom attribute applied to a member of a type. Parameters specify the member, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.MemberInfo` class that describes a constructor, event, field, method, or property member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A reference to the single custom attribute of type `attributeType` that is applied to `element`, or `null` if there is no such attribute.</returns>
  public static Attribute GetCustomAttribute(MemberInfo element, Type attributeType);

  /// <summary>Retrieves a custom attribute applied to a member of a type. Parameters specify the member, the type of the custom attribute to search for, and whether to search ancestors of the member.</summary>
  /// <param name="element">An object derived from the `System.Reflection.MemberInfo` class that describes a constructor, event, field, method, or property member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">If `true`, specifies to also search the ancestors of `element` for custom attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A reference to the single custom attribute of type `attributeType` that is applied to `element`, or `null` if there is no such attribute.</returns>
  public static Attribute GetCustomAttribute(MemberInfo element, Type attributeType, bool inherit);

  /// <summary>Retrieves a custom attribute applied to a module. Parameters specify the module, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Module` class that describes a portable executable file.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <returns>A reference to the single custom attribute of type `attributeType` that is applied to `element`, or `null` if there is no such attribute.</returns>
  public static Attribute GetCustomAttribute(Module element, Type attributeType);

  /// <summary>Retrieves a custom attribute applied to a module. Parameters specify the module, the type of the custom attribute to search for, and an ignored search option.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Module` class that describes a portable executable file.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">This parameter is ignored, and does not affect the operation of this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <returns>A reference to the single custom attribute of type `attributeType` that is applied to `element`, or `null` if there is no such attribute.</returns>
  public static Attribute GetCustomAttribute(Module element, Type attributeType, bool inherit);

  /// <summary>Retrieves a custom attribute applied to a method parameter. Parameters specify the method parameter, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.ParameterInfo` class that describes a parameter of a member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A reference to the single custom attribute of type `attributeType` that is applied to `element`, or `null` if there is no such attribute.</returns>
  public static Attribute GetCustomAttribute(ParameterInfo element, Type attributeType);

  /// <summary>Retrieves a custom attribute applied to a method parameter. Parameters specify the method parameter, the type of the custom attribute to search for, and whether to search ancestors of the method parameter.</summary>
  /// <param name="element">An object derived from the `System.Reflection.ParameterInfo` class that describes a parameter of a member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">If `true`, specifies to also search the ancestors of `element` for custom attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">More than one of the requested attributes was found.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>A reference to the single custom attribute of type `attributeType` that is applied to `element`, or `null` if there is no such attribute.</returns>
  public static Attribute GetCustomAttribute(ParameterInfo element, Type attributeType, bool inherit);

  /// <summary>Retrieves an array of the custom attributes applied to an assembly. A parameter specifies the assembly.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Assembly` class that describes a reusable collection of modules.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(Assembly element);

  /// <summary>Retrieves an array of the custom attributes applied to an assembly. Parameters specify the assembly, and an ignored search option.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Assembly` class that describes a reusable collection of modules.</param>
  /// <param name="inherit">This parameter is ignored, and does not affect the operation of this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(Assembly element, bool inherit);

  /// <summary>Retrieves an array of the custom attributes applied to an assembly. Parameters specify the assembly, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Assembly` class that describes a reusable collection of modules.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes of type `attributeType` applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(Assembly element, Type attributeType);

  /// <summary>Retrieves an array of the custom attributes applied to an assembly. Parameters specify the assembly, the type of the custom attribute to search for, and an ignored search option.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Assembly` class that describes a reusable collection of modules.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">This parameter is ignored, and does not affect the operation of this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes of type `attributeType` applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(Assembly element, Type attributeType, bool inherit);

  /// <summary>Retrieves an array of the custom attributes applied to a member of a type. A parameter specifies the member.</summary>
  /// <param name="element">An object derived from the `System.Reflection.MemberInfo` class that describes a constructor, event, field, method, or property member of a class.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(MemberInfo element);

  /// <summary>Retrieves an array of the custom attributes applied to a member of a type. Parameters specify the member, the type of the custom attribute to search for, and whether to search ancestors of the member.</summary>
  /// <param name="element">An object derived from the `System.Reflection.MemberInfo` class that describes a constructor, event, field, method, or property member of a class.</param>
  /// <param name="inherit">If `true`, specifies to also search the ancestors of `element` for custom attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(MemberInfo element, bool inherit);

  /// <summary>Retrieves an array of the custom attributes applied to a member of a type. Parameters specify the member, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.MemberInfo` class that describes a constructor, event, field, method, or property member of a class.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes of type `type` applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(MemberInfo element, Type attributeType);

  /// <summary>Retrieves an array of the custom attributes applied to a member of a type. Parameters specify the member, the type of the custom attribute to search for, and whether to search ancestors of the member.</summary>
  /// <param name="element">An object derived from the `System.Reflection.MemberInfo` class that describes a constructor, event, field, method, or property member of a class.</param>
  /// <param name="inherit">If `true`, specifies to also search the ancestors of `element` for custom attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes of type `type` applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(MemberInfo element, Type attributeType, bool inherit);

  /// <summary>Retrieves an array of the custom attributes applied to a module. A parameter specifies the module.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Module` class that describes a portable executable file.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(Module element);

  /// <summary>Retrieves an array of the custom attributes applied to a module. Parameters specify the module, and an ignored search option.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Module` class that describes a portable executable file.</param>
  /// <param name="inherit">This parameter is ignored, and does not affect the operation of this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(Module element, bool inherit);

  /// <summary>Retrieves an array of the custom attributes applied to a module. Parameters specify the module, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Module` class that describes a portable executable file.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes of type `attributeType` applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(Module element, Type attributeType);

  /// <summary>Retrieves an array of the custom attributes applied to a module. Parameters specify the module, the type of the custom attribute to search for, and an ignored search option.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Module` class that describes a portable executable file.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">This parameter is ignored, and does not affect the operation of this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes of type `attributeType` applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(Module element, Type attributeType, bool inherit);

  /// <summary>Retrieves an array of the custom attributes applied to a method parameter. A parameter specifies the method parameter.</summary>
  /// <param name="element">An object derived from the `System.Reflection.ParameterInfo` class that describes a parameter of a member of a class.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(ParameterInfo element);

  /// <summary>Retrieves an array of the custom attributes applied to a method parameter. Parameters specify the method parameter, and whether to search ancestors of the method parameter.</summary>
  /// <param name="element">An object derived from the `System.Reflection.ParameterInfo` class that describes a parameter of a member of a class.</param>
  /// <param name="inherit">If `true`, specifies to also search the ancestors of `element` for custom attributes.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Reflection.ParameterInfo.Member` property of `element` is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`element` is `null`.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(ParameterInfo element, bool inherit);

  /// <summary>Retrieves an array of the custom attributes applied to a method parameter. Parameters specify the method parameter, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.ParameterInfo` class that describes a parameter of a member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes of type `attributeType` applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(ParameterInfo element, Type attributeType);

  /// <summary>Retrieves an array of the custom attributes applied to a method parameter. Parameters specify the method parameter, the type of the custom attribute to search for, and whether to search ancestors of the method parameter.</summary>
  /// <param name="element">An object derived from the `System.Reflection.ParameterInfo` class that describes a parameter of a member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">If `true`, specifies to also search the ancestors of `element` for custom attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.TypeLoadException">A custom attribute type cannot be loaded.</exception>
  /// <returns>An `System.Attribute` array that contains the custom attributes of type `attributeType` applied to `element`, or an empty array if no such custom attributes exist.</returns>
  public static Attribute[] GetCustomAttributes(ParameterInfo element, Type attributeType, bool inherit);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>When overridden in a derived class, indicates whether the value of this instance is the default value for the derived class.</summary>
  /// <returns>`true` if this instance is the default attribute for the class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();

  /// <summary>Determines whether any custom attributes are applied to an assembly. Parameters specify the assembly, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Assembly` class that describes a reusable collection of modules.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if a custom attribute of type `attributeType` is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(Assembly element, Type attributeType);

  /// <summary>Determines whether any custom attributes are applied to an assembly. Parameters specify the assembly, the type of the custom attribute to search for, and an ignored search option.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Assembly` class that describes a reusable collection of modules.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">This parameter is ignored, and does not affect the operation of this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if a custom attribute of type `attributeType` is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(Assembly element, Type attributeType, bool inherit);

  /// <summary>Determines whether any custom attributes are applied to a member of a type. Parameters specify the member, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.MemberInfo` class that describes a constructor, event, field, method, type, or property member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <returns>`true` if a custom attribute of type `attributeType` is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(MemberInfo element, Type attributeType);

  /// <summary>Determines whether any custom attributes are applied to a member of a type. Parameters specify the member, the type of the custom attribute to search for, and whether to search ancestors of the member.</summary>
  /// <param name="element">An object derived from the `System.Reflection.MemberInfo` class that describes a constructor, event, field, method, type, or property member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">If `true`, specifies to also search the ancestors of `element` for custom attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.NotSupportedException">`element` is not a constructor, method, property, event, type, or field.</exception>
  /// <returns>`true` if a custom attribute of type `attributeType` is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(MemberInfo element, Type attributeType, bool inherit);

  /// <summary>Determines whether any custom attributes of a specified type are applied to a module. Parameters specify the module, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Module` class that describes a portable executable file.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if a custom attribute of type `attributeType` is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(Module element, Type attributeType);

  /// <summary>Determines whether any custom attributes are applied to a module. Parameters specify the module, the type of the custom attribute to search for, and an ignored search option.</summary>
  /// <param name="element">An object derived from the `System.Reflection.Module` class that describes a portable executable file.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">This parameter is ignored, and does not affect the operation of this method.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if a custom attribute of type `attributeType` is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(Module element, Type attributeType, bool inherit);

  /// <summary>Determines whether any custom attributes are applied to a method parameter. Parameters specify the method parameter, and the type of the custom attribute to search for.</summary>
  /// <param name="element">An object derived from the `System.Reflection.ParameterInfo` class that describes a parameter of a member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <returns>`true` if a custom attribute of type `attributeType` is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(ParameterInfo element, Type attributeType);

  /// <summary>Determines whether any custom attributes are applied to a method parameter. Parameters specify the method parameter, the type of the custom attribute to search for, and whether to search ancestors of the method parameter.</summary>
  /// <param name="element">An object derived from the `System.Reflection.ParameterInfo` class that describes a parameter of a member of a class.</param>
  /// <param name="attributeType">The type, or a base type, of the custom attribute to search for.</param>
  /// <param name="inherit">If `true`, specifies to also search the ancestors of `element` for custom attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`element` or `attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not derived from `System.Attribute`.</exception>
  /// <exception cref="T:System.ExecutionEngineException">`element` is not a method, constructor, or type.</exception>
  /// <returns>`true` if a custom attribute of type `attributeType` is applied to `element`; otherwise, `false`.</returns>
  public static bool IsDefined(ParameterInfo element, Type attributeType, bool inherit);

  /// <summary>When overridden in a derived class, returns a value that indicates whether this instance equals a specified object.</summary>
  /// <param name="obj">An `System.Object` to compare with this instance of `System.Attribute`.</param>
  /// <returns>`true` if this instance equals `obj`; otherwise, `false`.</returns>
  public bool Match(object obj);
}

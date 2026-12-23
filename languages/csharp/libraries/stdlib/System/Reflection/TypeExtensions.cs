using System.Reflection;

/// <summary>Use `TypeExtensions` from `System.Reflection.TypeExtensions`.</summary>
public class TypeExtensions {

  /// <summary>Call `TypeExtensions.GetConstructor(type, types)` to obtain a `ConstructorInfo` value.</summary>
  public static ConstructorInfo GetConstructor(Type type, Type[] types);

  /// <summary>Call `TypeExtensions.GetConstructors(type)` to obtain a `ConstructorInfo[]` value.</summary>
  public static ConstructorInfo[] GetConstructors(Type type);

  /// <summary>Call `TypeExtensions.GetConstructors(type, bindingAttr)` to obtain a `ConstructorInfo[]` value.</summary>
  public static ConstructorInfo[] GetConstructors(Type type, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetDefaultMembers(type)` to obtain a `MemberInfo[]` value.</summary>
  public static MemberInfo[] GetDefaultMembers(Type type);

  /// <summary>Call `TypeExtensions.GetEvent(type, name)` to obtain a `EventInfo` value.</summary>
  public static EventInfo GetEvent(Type type, string name);

  /// <summary>Call `TypeExtensions.GetEvent(type, name, bindingAttr)` to obtain a `EventInfo` value.</summary>
  public static EventInfo GetEvent(Type type, string name, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetEvents(type)` to obtain a `EventInfo[]` value.</summary>
  public static EventInfo[] GetEvents(Type type);

  /// <summary>Call `TypeExtensions.GetEvents(type, bindingAttr)` to obtain a `EventInfo[]` value.</summary>
  public static EventInfo[] GetEvents(Type type, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetField(type, name)` to obtain a `FieldInfo` value.</summary>
  public static FieldInfo GetField(Type type, string name);

  /// <summary>Call `TypeExtensions.GetField(type, name, bindingAttr)` to obtain a `FieldInfo` value.</summary>
  public static FieldInfo GetField(Type type, string name, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetFields(type)` to obtain a `FieldInfo[]` value.</summary>
  public static FieldInfo[] GetFields(Type type);

  /// <summary>Call `TypeExtensions.GetFields(type, bindingAttr)` to obtain a `FieldInfo[]` value.</summary>
  public static FieldInfo[] GetFields(Type type, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetGenericArguments(type)` to obtain a `Type[]` value.</summary>
  public static Type[] GetGenericArguments(Type type);

  /// <summary>Call `TypeExtensions.GetInterfaces(type)` to obtain a `Type[]` value.</summary>
  public static Type[] GetInterfaces(Type type);

  /// <summary>Call `TypeExtensions.GetMember(type, name)` to obtain a `MemberInfo[]` value.</summary>
  public static MemberInfo[] GetMember(Type type, string name);

  /// <summary>Call `TypeExtensions.GetMember(type, name, bindingAttr)` to obtain a `MemberInfo[]` value.</summary>
  public static MemberInfo[] GetMember(Type type, string name, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetMembers(type)` to obtain a `MemberInfo[]` value.</summary>
  public static MemberInfo[] GetMembers(Type type);

  /// <summary>Call `TypeExtensions.GetMembers(type, bindingAttr)` to obtain a `MemberInfo[]` value.</summary>
  public static MemberInfo[] GetMembers(Type type, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetMethod(type, name)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetMethod(Type type, string name);

  /// <summary>Call `TypeExtensions.GetMethod(type, name, bindingAttr)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetMethod(Type type, string name, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetMethod(type, name, types)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetMethod(Type type, string name, Type[] types);

  /// <summary>Call `TypeExtensions.GetMethods(type)` to obtain a `MethodInfo[]` value.</summary>
  public static MethodInfo[] GetMethods(Type type);

  /// <summary>Call `TypeExtensions.GetMethods(type, bindingAttr)` to obtain a `MethodInfo[]` value.</summary>
  public static MethodInfo[] GetMethods(Type type, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetNestedType(type, name, bindingAttr)` to obtain a `Type` value.</summary>
  public static Type GetNestedType(Type type, string name, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetNestedTypes(type, bindingAttr)` to obtain a `Type[]` value.</summary>
  public static Type[] GetNestedTypes(Type type, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetProperties(type)` to obtain a `PropertyInfo[]` value.</summary>
  public static PropertyInfo[] GetProperties(Type type);

  /// <summary>Call `TypeExtensions.GetProperties(type, bindingAttr)` to obtain a `PropertyInfo[]` value.</summary>
  public static PropertyInfo[] GetProperties(Type type, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetProperty(type, name)` to obtain a `PropertyInfo` value.</summary>
  public static PropertyInfo GetProperty(Type type, string name);

  /// <summary>Call `TypeExtensions.GetProperty(type, name, bindingAttr)` to obtain a `PropertyInfo` value.</summary>
  public static PropertyInfo GetProperty(Type type, string name, BindingFlags bindingAttr);

  /// <summary>Call `TypeExtensions.GetProperty(type, name, returnType)` to obtain a `PropertyInfo` value.</summary>
  public static PropertyInfo GetProperty(Type type, string name, Type returnType);

  /// <summary>Call `TypeExtensions.GetProperty(type, name, returnType, types)` to obtain a `PropertyInfo` value.</summary>
  public static PropertyInfo GetProperty(Type type, string name, Type returnType, Type[] types);

  /// <summary>Call `TypeExtensions.IsAssignableFrom(type, c)` to obtain a `bool` value.</summary>
  public static bool IsAssignableFrom(Type type, Type c);

  /// <summary>Call `TypeExtensions.IsInstanceOfType(type, o)` to obtain a `bool` value.</summary>
  public static bool IsInstanceOfType(Type type, object o);
}

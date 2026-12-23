using System.Reflection;

/// <summary>Provides access to custom attribute data for assemblies, modules, types, members and parameters that are loaded into the reflection-only context.</summary>
public class CustomAttributeData {

  /// <summary>Gets the type of the attribute.</summary>
  /// <returns>The type of the attribute.</returns>
  public Type AttributeType { get; }

  /// <summary>Gets a `System.Reflection.ConstructorInfo` object that represents the constructor that would have initialized the custom attribute.</summary>
  /// <returns>An object that represents the constructor that would have initialized the custom attribute represented by the current instance of the `System.Reflection.CustomAttributeData` class.</returns>
  public ConstructorInfo Constructor { get; }

  /// <summary>Gets the list of positional arguments specified for the attribute instance represented by the `System.Reflection.CustomAttributeData` object.</summary>
  /// <returns>A collection of structures that represent the positional arguments specified for the custom attribute instance.</returns>
  public IList<CustomAttributeTypedArgument> ConstructorArguments { get; }

  /// <summary>Gets the list of named arguments specified for the attribute instance represented by the `System.Reflection.CustomAttributeData` object.</summary>
  /// <returns>A collection of structures that represent the named arguments specified for the custom attribute instance.</returns>
  public IList<CustomAttributeNamedArgument> NamedArguments { get; }

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the target assembly.</summary>
  /// <param name="target">The assembly whose custom attribute data is to be retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` is `null`.</exception>
  /// <returns>A list of objects that represent data about the attributes that have been applied to the target assembly.</returns>
  public static IList<CustomAttributeData> GetCustomAttributes(Assembly target);

  /// <summary>Returns a list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the target member.</summary>
  /// <param name="target">The member whose attribute data is to be retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` is `null`.</exception>
  /// <returns>A list of objects that represent data about the attributes that have been applied to the target member.</returns>
  public static IList<CustomAttributeData> GetCustomAttributes(MemberInfo target);

  /// <summary>Returns a list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the target module.</summary>
  /// <param name="target">The module whose custom attribute data is to be retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` is `null`.</exception>
  /// <returns>A list of objects that represent data about the attributes that have been applied to the target module.</returns>
  public static IList<CustomAttributeData> GetCustomAttributes(Module target);

  /// <summary>Returns a list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the target parameter.</summary>
  /// <param name="target">The parameter whose attribute data is to be retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`target` is `null`.</exception>
  /// <returns>A list of objects that represent data about the attributes that have been applied to the target parameter.</returns>
  public static IList<CustomAttributeData> GetCustomAttributes(ParameterInfo target);

  /// <summary>Serves as a hash function for a particular type.</summary>
  /// <returns>A hash code for the current `System.Object`.</returns>
  public int GetHashCode();

  /// <summary>Returns a string representation of the custom attribute.</summary>
  /// <returns>A string value that represents the custom attribute.</returns>
  public string ToString();
}

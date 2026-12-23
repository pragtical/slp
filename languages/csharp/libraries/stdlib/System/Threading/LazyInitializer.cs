using System.Threading;

/// <summary>Provides lazy initialization routines.</summary>
public class LazyInitializer {

  /// <summary>Initializes a target reference type with the type's parameterless constructor if it hasn't already been initialized.</summary>
  /// <param name="target">A reference to initialize if it has not already been initialized. If it is `null`, it is considered not initialized; otherwise, it's considered initialized.</param>
  /// <exception cref="T:System.MemberAccessException">Permissions to access the constructor of type `T` were missing.</exception>
  /// <exception cref="T:System.MissingMemberException">Type `T` does not have a parameterless constructor.</exception>
  /// <returns>The initialized object.</returns>
  public static T EnsureInitialized<T>(ref T target);

  /// <summary>Initializes a target reference or value type with its parameterless constructor if it hasn't already been initialized.</summary>
  /// <param name="target">A reference or value of type `T` to initialize if it hasn't already been initialized.</param>
  /// <param name="initialized">A reference to a Boolean value that determines whether the target has already been initialized.</param>
  /// <param name="syncLock">A reference to an object used as the mutually exclusive lock for initializing `target`. If `syncLock` is `null`, a new object will be instantiated.</param>
  /// <exception cref="T:System.MemberAccessException">Permissions to access the constructor of type `T` were missing.</exception>
  /// <exception cref="T:System.MissingMemberException">Type `T` does not have a parameterless constructor.</exception>
  /// <returns>The initialized object.</returns>
  public static T EnsureInitialized<T>(ref T target, ref bool initialized, ref object syncLock);

  /// <summary>Initializes a target reference or value type by using a specified function if it hasn't already been initialized.</summary>
  /// <param name="target">A reference or value of type `T` to initialize if it hasn't already been initialized.</param>
  /// <param name="initialized">A reference to a Boolean value that determines whether the target has already been initialized.</param>
  /// <param name="syncLock">A reference to an object used as the mutually exclusive lock for initializing `target`. If `syncLock` is `null`, a new object will be instantiated.</param>
  /// <param name="valueFactory">The function that is called to initialize the reference or value.</param>
  /// <exception cref="T:System.MemberAccessException">Permissions to access the constructor of type `T` were missing.</exception>
  /// <exception cref="T:System.MissingMemberException">Type `T` does not have a parameterless constructor.</exception>
  /// <returns>The initialized object.</returns>
  public static T EnsureInitialized<T>(ref T target, ref bool initialized, ref object syncLock, Func<T> valueFactory);

  /// <summary>Initializes a target reference type by using a specified function if it hasn't already been initialized.</summary>
  /// <param name="target">The reference to initialize if it hasn't already been initialized.</param>
  /// <param name="valueFactory">The function that is called to initialize the reference.</param>
  /// <exception cref="T:System.MissingMemberException">Type `T` does not have a parameterless constructor.</exception>
  /// <exception cref="T:System.InvalidOperationException">`valueFactory` returned null (Nothing in Visual Basic).</exception>
  /// <returns>The initialized object.</returns>
  public static T EnsureInitialized<T>(ref T target, Func<T> valueFactory);

  /// <summary>Initializes a target reference type with a specified function if it has not already been initialized.</summary>
  /// <param name="target">A reference to initialize if it has not already been initialized. If it is `null`, it is considered not initialized; otherwise, it's considered initialized.</param>
  /// <param name="syncLock">A reference to an object used as the mutually exclusive lock for initializing `target`. If `syncLock` is `null`, a new object will be instantiated.</param>
  /// <param name="valueFactory">The method to invoke to initialize `target`.</param>
  /// <returns>The initialized object.</returns>
  public static T EnsureInitialized<T>(ref T target, ref object syncLock, Func<T> valueFactory);
}

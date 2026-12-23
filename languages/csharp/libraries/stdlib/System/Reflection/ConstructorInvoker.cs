using System.Reflection;

/// <summary>Provides methods to invoke the method specified by the provided `System.Reflection.ConstructorInfo`.</summary>
public class ConstructorInvoker {

  /// <summary>Creates a new instance of `System.Reflection.ConstructorInvoker`.</summary>
  /// <param name="constructor">The constructor that will be invoked.</param>
  /// <exception cref="T:System.ArgumentException">The `constructor` is not a runtime-based method.</exception>
  /// <returns>The new instance.</returns>
  public static ConstructorInvoker Create(ConstructorInfo constructor);

  /// <summary>Invokes the constructor.</summary>
  /// <exception cref="T:System.InvalidOperationException">The type that declares the method is an open generic type.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">An incorrect number of arguments was provided.</exception>
  /// <exception cref="T:System.NotSupportedException">The calling convention or signature is not supported.</exception>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke();

  /// <summary>Invokes the constructor using the specified arguments.</summary>
  /// <param name="arg1">The first argument for the invoked method.</param>
  /// <exception cref="T:System.ArgumentException">The arguments do not match the signature of the invoked constructor.</exception>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke(object arg1);

  /// <summary>Invokes the constructor using the specified arguments.</summary>
  /// <param name="arg1">The first argument for the invoked method.</param>
  /// <param name="arg2">The second argument for the invoked method.</param>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke(object arg1, object arg2);

  /// <summary>Invokes the constructor using the specified arguments.</summary>
  /// <param name="arg1">The first argument for the invoked method.</param>
  /// <param name="arg2">The second argument for the invoked method.</param>
  /// <param name="arg3">The third argument for the invoked method.</param>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke(object arg1, object arg2, object arg3);

  /// <summary>Invokes the constructor using the specified arguments.</summary>
  /// <param name="arg1">The first argument for the invoked method.</param>
  /// <param name="arg2">The second argument for the invoked method.</param>
  /// <param name="arg3">The third argument for the invoked method.</param>
  /// <param name="arg4">The fourth argument for the invoked method.</param>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke(object arg1, object arg2, object arg3, object arg4);

  /// <summary>Invokes the constructor using the specified arguments.</summary>
  /// <param name="arguments">The arguments for the invoked constructor.</param>
  /// <exception cref="T:System.ArgumentException">The arguments do not match the signature of the invoked constructor.</exception>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke(Span<object> arguments);
}

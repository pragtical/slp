using System.Reflection;

/// <summary>Provides methods to invoke the method specified by the provided `System.Reflection.MethodBase`.</summary>
public class MethodInvoker {

  /// <summary>Creates a new instance of `System.Reflection.MethodInvoker`.</summary>
  /// <param name="method">The method that will be invoked.</param>
  /// <exception cref="T:System.ArgumentException">The `method` is not a runtime-based method.</exception>
  /// <returns>The new instance.</returns>
  public static MethodInvoker Create(MethodBase method);

  /// <summary>Invokes the method using the specified arguments.</summary>
  /// <param name="obj">The object on which to invoke the method. If the method is static, this argument is ignored.</param>
  /// <exception cref="T:System.Reflection.TargetException">The `obj` argument is `null` and the method is not static. -or- The method is not declared or inherited by the class of `obj`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type that declares the method is an open generic type.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">An incorrect number of arguments was provided.</exception>
  /// <exception cref="T:System.NotSupportedException">The calling convention or signature is not supported.</exception>
  /// <returns>An object containing the return value of the invoked method, or `null` if the invoked method does not have a return value.</returns>
  public object Invoke(object obj);

  /// <summary>Invokes the method using the specified arguments.</summary>
  /// <param name="obj">The object on which to invoke the method. If the method is static, this argument is ignored.</param>
  /// <param name="arg1">The first argument for the invoked method.</param>
  /// <exception cref="T:System.ArgumentException">The arguments do not match the signature of the invoked method.</exception>
  /// <returns>An object containing the return value of the invoked method, or `null` if the invoked method does not have a return value.</returns>
  public object Invoke(object obj, object arg1);

  /// <summary>Invokes the method using the specified arguments.</summary>
  /// <param name="obj">The object on which to invoke the method. If the method is static, this argument is ignored.</param>
  /// <param name="arg1">The first argument for the invoked method.</param>
  /// <param name="arg2">The second argument for the invoked method.</param>
  /// <returns>An object containing the return value of the invoked method, or `null` if the invoked method does not have a return value.</returns>
  public object Invoke(object obj, object arg1, object arg2);

  /// <summary>Invokes the method using the specified arguments.</summary>
  /// <param name="obj">The object on which to invoke the method. If the method is static, this argument is ignored.</param>
  /// <param name="arg1">The first argument for the invoked method.</param>
  /// <param name="arg2">The second argument for the invoked method.</param>
  /// <param name="arg3">The third argument for the invoked method.</param>
  /// <returns>An object containing the return value of the invoked method, or `null` if the invoked method does not have a return value.</returns>
  public object Invoke(object obj, object arg1, object arg2, object arg3);

  /// <summary>Invokes the method using the specified arguments.</summary>
  /// <param name="obj">The object on which to invoke the method. If the method is static, this argument is ignored.</param>
  /// <param name="arg1">The first argument for the invoked method.</param>
  /// <param name="arg2">The second argument for the invoked method.</param>
  /// <param name="arg3">The third argument for the invoked method.</param>
  /// <param name="arg4">The fourth argument for the invoked method.</param>
  /// <returns>An object containing the return value of the invoked method, or `null` if the invoked method does not have a return value.</returns>
  public object Invoke(object obj, object arg1, object arg2, object arg3, object arg4);

  /// <summary>Invokes the method using the specified arguments.</summary>
  /// <param name="obj">The object on which to invoke the method. If the method is static, this argument is ignored.</param>
  /// <param name="arguments">The arguments for the invoked method.</param>
  /// <exception cref="T:System.ArgumentException">The arguments do not match the signature of the invoked method.</exception>
  /// <returns>An object containing the return value of the invoked method, or `null` if the invoked method does not have a return value.</returns>
  public object Invoke(object obj, Span<object> arguments);
}

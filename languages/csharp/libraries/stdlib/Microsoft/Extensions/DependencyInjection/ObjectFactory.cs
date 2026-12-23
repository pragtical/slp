using Microsoft.Extensions.DependencyInjection;

/// <summary>The result of `Microsoft.Extensions.DependencyInjection.ActivatorUtilities.CreateFactory(System.Type,System.Type[])`.</summary>
/// <param name="serviceProvider">The `System.IServiceProvider` to get service arguments from.</param>
/// <param name="arguments">Additional constructor arguments.</param>
/// <returns>The instantiated type.</returns>
public class ObjectFactory : MulticastDelegate {

  /// <summary>Call `new ObjectFactory(object, method)`.</summary>
  public ObjectFactory(object object, IntPtr method);

  /// <summary>Call `Invoke(serviceProvider, arguments)` to obtain a `object` value.</summary>
  public object Invoke(IServiceProvider serviceProvider, object[] arguments);

  /// <summary>Call `BeginInvoke(serviceProvider, arguments, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(IServiceProvider serviceProvider, object[] arguments, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `object` value.</summary>
  public object EndInvoke(IAsyncResult result);
}

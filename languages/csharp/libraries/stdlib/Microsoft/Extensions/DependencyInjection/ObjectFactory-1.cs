using Microsoft.Extensions.DependencyInjection;

/// <summary>Returns the result of `Microsoft.Extensions.DependencyInjection.ActivatorUtilities.CreateFactory(System.Type[])`, which is a delegate that specifies a factory method to call to instantiate an instance of type `T`.</summary>
/// <param name="serviceProvider">The `System.IServiceProvider` to get service arguments from.</param>
/// <param name="arguments">Additional constructor arguments.</param>
/// <returns>An instance of type `T`.</returns>
public class ObjectFactory<T> : MulticastDelegate {

  /// <summary>Call `new ObjectFactory(object, method)`.</summary>
  public ObjectFactory(object object, IntPtr method);

  /// <summary>Call `Invoke(serviceProvider, arguments)` to obtain a `T` value.</summary>
  public T Invoke(IServiceProvider serviceProvider, object[] arguments);

  /// <summary>Call `BeginInvoke(serviceProvider, arguments, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(IServiceProvider serviceProvider, object[] arguments, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `T` value.</summary>
  public T EndInvoke(IAsyncResult result);
}

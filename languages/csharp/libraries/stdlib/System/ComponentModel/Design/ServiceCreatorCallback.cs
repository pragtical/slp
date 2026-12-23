using System.ComponentModel.Design;

/// <summary>Provides a callback mechanism that can create an instance of a service on demand.</summary>
/// <param name="container">The service container that requested the creation of the service.</param>
/// <param name="serviceType">The type of service to create.</param>
/// <returns>The service specified by `serviceType`, or `null` if the service could not be created.</returns>
public class ServiceCreatorCallback : MulticastDelegate {

  /// <summary>Call `new ServiceCreatorCallback(object, method)`.</summary>
  public ServiceCreatorCallback(object object, IntPtr method);

  /// <summary>Call `Invoke(container, serviceType)` to obtain a `object` value.</summary>
  public object Invoke(IServiceContainer container, Type serviceType);

  /// <summary>Call `BeginInvoke(container, serviceType, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(IServiceContainer container, Type serviceType, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `object` value.</summary>
  public object EndInvoke(IAsyncResult result);
}

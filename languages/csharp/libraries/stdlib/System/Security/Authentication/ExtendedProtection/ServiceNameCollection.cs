using System.Security.Authentication.ExtendedProtection;

/// <summary>The `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` class is a read-only collection of service principal names.</summary>
public class ServiceNameCollection : ReadOnlyCollectionBase {

  /// <summary>Initializes a new read-only instance of the `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` class based on an existing `System.Collections.ICollection`.</summary>
  /// <param name="items">An instance of the `System.Collections.ICollection` class that contains the specified values of service names to be used to initialize the class.</param>
  /// <exception cref="T:System.ArgumentNullException">`items` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`items` is empty.</exception>
  public ServiceNameCollection(ICollection items);

  /// <summary>Returns a value indicating whether the specified string occurs within this `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` instance.</summary>
  /// <param name="searchServiceName">The string to seek.</param>
  /// <returns>Returns `System.Boolean`. `true` if the `searchServiceName` parameter occurs within this `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` instance; otherwise, `false`.</returns>
  public bool Contains(string searchServiceName);

  /// <summary>Merges the current `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` with the specified values to create a new `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` containing the union.</summary>
  /// <param name="serviceNames">An instance of the `System.Collections.IEnumerable` class that contains the specified values of service names to be merged.</param>
  /// <exception cref="T:System.ArgumentNullException">`serviceNames` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`serviceNames` is empty.</exception>
  /// <returns>A new `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` instance that contains the union of the existing `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` instance merged with the specified values.</returns>
  public ServiceNameCollection Merge(IEnumerable serviceNames);

  /// <summary>Merges the current `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` with the specified values to create a new `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` containing the union.</summary>
  /// <param name="serviceName">A string that contains the specified values of service names to be used to initialize the class.</param>
  /// <exception cref="T:System.ArgumentNullException">`serviceName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`serviceName` is empty.</exception>
  /// <returns>A new `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` instance that contains the union of the existing `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` instance merged with the specified values.</returns>
  public ServiceNameCollection Merge(string serviceName);
}

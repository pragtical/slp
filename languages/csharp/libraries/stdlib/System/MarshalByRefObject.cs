using System;

/// <summary>Enables access to objects across application domain boundaries in applications that support remoting.</summary>
public class MarshalByRefObject {

  /// <summary>Retrieves the current lifetime service object that controls the lifetime policy for this instance.</summary>
  /// <exception cref="T:System.Security.SecurityException">The immediate caller does not have infrastructure permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>An object of type `System.Runtime.Remoting.Lifetime.ILease` used to control the lifetime policy for this instance.</returns>
  public object GetLifetimeService();

  /// <summary>Obtains a lifetime service object to control the lifetime policy for this instance.</summary>
  /// <exception cref="T:System.Security.SecurityException">The immediate caller does not have infrastructure permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>An object of type `System.Runtime.Remoting.Lifetime.ILease` used to control the lifetime policy for this instance. This is the current lifetime service object for this instance if one exists; otherwise, a new lifetime service object initialized to the value of the `System.Runtime.Remoting.Lifetime.LifetimeServices.LeaseManagerPollTime` property.</returns>
  public object InitializeLifetimeService();
}

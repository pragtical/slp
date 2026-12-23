using System.IO.IsolatedStorage;

/// <summary>Represents the abstract base class from which all isolated storage implementations must derive.</summary>
public class IsolatedStorage : MarshalByRefObject {

  /// <summary>Gets an application identity that scopes isolated storage.</summary>
  /// <exception cref="T:System.Security.SecurityException">The code lacks the required `System.Security.Permissions.SecurityPermission` to access this object. These permissions are granted by the runtime based on security policy.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.IO.IsolatedStorage.IsolatedStorage` object is not isolated by the application `System.IO.IsolatedStorage.IsolatedStorageScope`.</exception>
  /// <returns>An `System.Object` that represents the `System.IO.IsolatedStorage.IsolatedStorageScope.Application` identity.</returns>
  public object ApplicationIdentity { get; }

  /// <summary>Gets an assembly identity used to scope isolated storage.</summary>
  /// <exception cref="T:System.Security.SecurityException">The code lacks the required `System.Security.Permissions.SecurityPermission` to access this object.</exception>
  /// <exception cref="T:System.InvalidOperationException">The assembly is not defined.</exception>
  /// <returns>An `System.Object` that represents the `System.Reflection.Assembly` identity.</returns>
  public object AssemblyIdentity { get; }

  /// <summary>When overridden in a derived class, gets the available free space for isolated storage, in bytes.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation was performed that requires access to `System.IO.IsolatedStorage.IsolatedStorage.AvailableFreeSpace`, but that property is not defined for this store. Stores that are obtained by using enumerations do not have a well-defined `System.IO.IsolatedStorage.IsolatedStorage.AvailableFreeSpace` property, because partial evidence is used to open the store.</exception>
  /// <returns>The available free space for isolated storage, in bytes.</returns>
  public long AvailableFreeSpace { get; }

  /// <summary>Gets a value representing the current size of isolated storage.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current size of the isolated store is undefined.</exception>
  /// <returns>The number of storage units currently used within the isolated storage scope.</returns>
  public ulong CurrentSize { get; }

  /// <summary>Gets a domain identity that scopes isolated storage.</summary>
  /// <exception cref="T:System.Security.SecurityException">The code lacks the required `System.Security.Permissions.SecurityPermission` to access this object. These permissions are granted by the runtime based on security policy.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.IO.IsolatedStorage.IsolatedStorage` object is not isolated by the domain `System.IO.IsolatedStorage.IsolatedStorageScope`.</exception>
  /// <returns>An `System.Object` that represents the `System.IO.IsolatedStorage.IsolatedStorageScope.Domain` identity.</returns>
  public object DomainIdentity { get; }

  /// <summary>Gets a value representing the maximum amount of space available for isolated storage. When overridden in a derived class, this value can take different units of measure.</summary>
  /// <exception cref="T:System.InvalidOperationException">The quota has not been defined.</exception>
  /// <returns>The maximum amount of isolated storage space in bytes. Derived classes can return different units of value.</returns>
  public ulong MaximumSize { get; }

  /// <summary>When overridden in a derived class, gets a value that represents the maximum amount of space available for isolated storage.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation was performed that requires access to `System.IO.IsolatedStorage.IsolatedStorage.Quota`, but that property is not defined for this store. Stores that are obtained by using enumerations do not have a well-defined `System.IO.IsolatedStorage.IsolatedStorage.Quota` property, because partial evidence is used to open the store.</exception>
  /// <returns>The limit of isolated storage space, in bytes.</returns>
  public long Quota { get; }

  /// <summary>Gets an `System.IO.IsolatedStorage.IsolatedStorageScope` enumeration value specifying the scope used to isolate the store.</summary>
  /// <returns>A bitwise combination of `System.IO.IsolatedStorage.IsolatedStorageScope` values specifying the scope used to isolate the store.</returns>
  public IsolatedStorageScope Scope { get; }

  /// <summary>When overridden in a derived class, gets a value that represents the amount of the space used for isolated storage.</summary>
  /// <exception cref="T:System.InvalidOperationException">An operation was performed that requires access to `System.IO.IsolatedStorage.IsolatedStorage.UsedSize`, but that property is not defined for this store. Stores that are obtained by using enumerations do not have a well-defined `System.IO.IsolatedStorage.IsolatedStorage.UsedSize` property, because partial evidence is used to open the store.</exception>
  /// <returns>The used amount of isolated storage space, in bytes.</returns>
  public long UsedSize { get; }

  /// <summary>When overridden in a derived class, prompts a user to approve a larger quota size, in bytes, for isolated storage.</summary>
  /// <param name="newQuotaSize">The requested new quota size, in bytes, for the user to approve.</param>
  /// <returns>`false` in all cases.</returns>
  public bool IncreaseQuotaTo(long newQuotaSize);

  /// <summary>When overridden in a derived class, removes the individual isolated store and all contained data.</summary>
  public void Remove();
}

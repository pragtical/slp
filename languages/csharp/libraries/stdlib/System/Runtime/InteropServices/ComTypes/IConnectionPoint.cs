using System.Runtime.InteropServices.ComTypes;

/// <summary>Provides the managed definition of the `IConnectionPoint` interface.</summary>
public interface IConnectionPoint {

  /// <summary>Establishes an advisory connection between the connection point and the caller's sink object.</summary>
  /// <param name="pUnkSink">A reference to the sink to receive calls for the outgoing interface managed by this connection point.</param>
  /// <param name="pdwCookie">When this method returns, contains the connection cookie. This parameter is passed uninitialized.</param>
  public void Advise(object pUnkSink, out int pdwCookie);

  /// <summary>Creates an enumerator object for iteration through the connections that exist to this connection point.</summary>
  /// <param name="ppEnum">When this method returns, contains the newly created enumerator. This parameter is passed uninitialized.</param>
  public void EnumConnections(out IEnumConnections ppEnum);

  /// <summary>Returns the IID of the outgoing interface managed by this connection point.</summary>
  /// <param name="pIID">When this parameter returns, contains the IID of the outgoing interface managed by this connection point. This parameter is passed uninitialized.</param>
  public void GetConnectionInterface(out Guid pIID);

  /// <summary>Retrieves the `IConnectionPointContainer` interface pointer to the connectable object that conceptually owns this connection point.</summary>
  /// <param name="ppCPC">When this parameter returns, contains the connectable object's `IConnectionPointContainer` interface. This parameter is passed uninitialized.</param>
  public void GetConnectionPointContainer(out IConnectionPointContainer ppCPC);

  /// <summary>Terminates an advisory connection previously established through the `System.Runtime.InteropServices.ComTypes.IConnectionPoint.Advise(System.Object,System.Int32@)` method.</summary>
  /// <param name="dwCookie">The connection cookie previously returned from the `System.Runtime.InteropServices.ComTypes.IConnectionPoint.Advise(System.Object,System.Int32@)` method.</param>
  public void Unadvise(int dwCookie);
}

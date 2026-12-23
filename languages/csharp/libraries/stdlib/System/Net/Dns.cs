using System.Net;

/// <summary>Provides simple domain name resolution functionality.</summary>
public class Dns {

  /// <summary>Asynchronously returns the Internet Protocol (IP) addresses for the specified host.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="state">A user-defined object that contains information about the operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `hostNameOrAddress` is greater than 255 characters.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `hostNameOrAddress`.</exception>
  /// <exception cref="T:System.ArgumentException">`hostNameOrAddress` is an invalid IP address.</exception>
  /// <returns>An `System.IAsyncResult` instance that references the asynchronous request.</returns>
  public static IAsyncResult BeginGetHostAddresses(string hostNameOrAddress, AsyncCallback requestCallback, object state);

  /// <summary>Begins an asynchronous request for `System.Net.IPHostEntry` information about the specified DNS host name.</summary>
  /// <param name="hostName">The DNS name of the host.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="stateObject">A user-defined object that contains information about the operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostName` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error was encountered executing the DNS query.</exception>
  /// <returns>An `System.IAsyncResult` instance that references the asynchronous request.</returns>
  public static IAsyncResult BeginGetHostByName(string hostName, AsyncCallback requestCallback, object stateObject);

  /// <summary>Asynchronously resolves an IP address to an `System.Net.IPHostEntry` instance.</summary>
  /// <param name="address">The IP address to resolve.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="stateObject">A user-defined object that contains information about the operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `address`.</exception>
  /// <exception cref="T:System.ArgumentException">`address` is an invalid IP address.</exception>
  /// <returns>An `System.IAsyncResult` instance that references the asynchronous request.</returns>
  public static IAsyncResult BeginGetHostEntry(IPAddress address, AsyncCallback requestCallback, object stateObject);

  /// <summary>Asynchronously resolves a host name or IP address to an `System.Net.IPHostEntry` instance.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="stateObject">A user-defined object that contains information about the operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `hostNameOrAddress` is greater than 255 characters.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `hostNameOrAddress`.</exception>
  /// <exception cref="T:System.ArgumentException">`hostNameOrAddress` is an invalid IP address.</exception>
  /// <returns>An `System.IAsyncResult` instance that references the asynchronous request.</returns>
  public static IAsyncResult BeginGetHostEntry(string hostNameOrAddress, AsyncCallback requestCallback, object stateObject);

  /// <summary>Begins an asynchronous request to resolve a DNS host name or IP address to an `System.Net.IPAddress` instance.</summary>
  /// <param name="hostName">The DNS name of the host.</param>
  /// <param name="requestCallback">An `System.AsyncCallback` delegate that references the method to invoke when the operation is complete.</param>
  /// <param name="stateObject">A user-defined object that contains information about the operation. This object is passed to the `requestCallback` delegate when the operation is complete.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostName` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">The caller does not have permission to access DNS information.</exception>
  /// <returns>An `System.IAsyncResult` instance that references the asynchronous request.</returns>
  public static IAsyncResult BeginResolve(string hostName, AsyncCallback requestCallback, object stateObject);

  /// <summary>Ends an asynchronous request for DNS information.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to the `System.Net.Dns.BeginGetHostAddresses(System.String,System.AsyncCallback,System.Object)` method.</param>
  /// <returns>An array of type `System.Net.IPAddress` that holds the IP addresses for the host specified by the `hostNameOrAddress` parameter of `System.Net.Dns.BeginGetHostAddresses(System.String,System.AsyncCallback,System.Object)`.</returns>
  public static IPAddress[] EndGetHostAddresses(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous request for DNS information.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance that is returned by a call to the `System.Net.Dns.BeginGetHostByName(System.String,System.AsyncCallback,System.Object)` method.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <returns>An `System.Net.IPHostEntry` object that contains DNS information about a host.</returns>
  public static IPHostEntry EndGetHostByName(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous request for DNS information.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance returned by a call to an `erload:System.Net.Dns.BeginGetHostEntry` method.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <returns>An `System.Net.IPHostEntry` instance that contains address information about the host.</returns>
  public static IPHostEntry EndGetHostEntry(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous request for DNS information.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` instance that is returned by a call to the `System.Net.Dns.BeginResolve(System.String,System.AsyncCallback,System.Object)` method.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <returns>An `System.Net.IPHostEntry` object that contains DNS information about a host.</returns>
  public static IPHostEntry EndResolve(IAsyncResult asyncResult);

  /// <summary>Returns the Internet Protocol (IP) addresses for the specified host.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `hostNameOrAddress` is greater than 255 characters.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `hostNameOrAddress`.</exception>
  /// <exception cref="T:System.ArgumentException">`hostNameOrAddress` is an invalid IP address.</exception>
  /// <returns>An array of type `System.Net.IPAddress` that holds the IP addresses for the host that is specified by the `hostNameOrAddress` parameter.</returns>
  public static IPAddress[] GetHostAddresses(string hostNameOrAddress);

  /// <summary>Returns the Internet Protocol (IP) addresses for the specified host.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <param name="family">The address family for which IPs should be retrieved. If `System.Net.Sockets.AddressFamily.Unspecified`, retrieve all IPs regardless of address family.</param>
  /// <returns>An array of type `System.Net.IPAddress` that holds the IP addresses for the host that is specified by the `hostNameOrAddress` parameter.</returns>
  public static IPAddress[] GetHostAddresses(string hostNameOrAddress, AddressFamily family);

  /// <summary>Returns the Internet Protocol (IP) addresses for the specified host as an asynchronous operation.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostNameOrAddress` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `hostNameOrAddress` is greater than 255 characters.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `hostNameOrAddress`.</exception>
  /// <exception cref="T:System.ArgumentException">`hostNameOrAddress` is an invalid IP address.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an array of type `System.Net.IPAddress` that holds the IP addresses for the host that is specified by the `hostNameOrAddress` parameter.</returns>
  public static Task<IPAddress[]> GetHostAddressesAsync(string hostNameOrAddress);

  /// <summary>Returns the Internet Protocol (IP) addresses for the specified host as an asynchronous operation.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <param name="family">The address family for which IPs should be retrieved. If `System.Net.Sockets.AddressFamily.Unspecified`, retrieve all IPs regardless of address family.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an array of type `System.Net.IPAddress` that holds the IP addresses for the host that is specified by the `hostNameOrAddress` parameter.</returns>
  public static Task<IPAddress[]> GetHostAddressesAsync(string hostNameOrAddress, AddressFamily family, CancellationToken cancellationToken = default);

  /// <summary>Returns the Internet Protocol (IP) addresses for the specified host as an asynchronous operation.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an array of type `System.Net.IPAddress` that holds the IP addresses for the host that is specified by the `hostNameOrAddress` parameter.</returns>
  public static Task<IPAddress[]> GetHostAddressesAsync(string hostNameOrAddress, CancellationToken cancellationToken);

  /// <summary>Creates an `System.Net.IPHostEntry` instance from the specified `System.Net.IPAddress`.</summary>
  /// <param name="address">An `System.Net.IPAddress`.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `address`.</exception>
  /// <returns>An `System.Net.IPHostEntry` instance.</returns>
  public static IPHostEntry GetHostByAddress(IPAddress address);

  /// <summary>Creates an `System.Net.IPHostEntry` instance from an IP address.</summary>
  /// <param name="address">An IP address.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `address`.</exception>
  /// <exception cref="T:System.FormatException">`address` is not a valid IP address.</exception>
  /// <returns>An `System.Net.IPHostEntry` instance.</returns>
  public static IPHostEntry GetHostByAddress(string address);

  /// <summary>Gets the DNS information for the specified DNS host name.</summary>
  /// <param name="hostName">The DNS name of the host.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `hostName` is greater than 255 characters.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `hostName`.</exception>
  /// <returns>An `System.Net.IPHostEntry` object that contains host information for the address specified in `hostName`.</returns>
  public static IPHostEntry GetHostByName(string hostName);

  /// <summary>Resolves an IP address to an `System.Net.IPHostEntry` instance.</summary>
  /// <param name="address">An IP address.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `address`.</exception>
  /// <exception cref="T:System.ArgumentException">`address` is an invalid IP address.</exception>
  /// <returns>An `System.Net.IPHostEntry` instance that contains address information about the host specified in `address`.</returns>
  public static IPHostEntry GetHostEntry(IPAddress address);

  /// <summary>Resolves a host name or IP address to an `System.Net.IPHostEntry` instance.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <exception cref="T:System.ArgumentNullException">The `hostNameOrAddress` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `hostNameOrAddress` parameter is greater than 255 characters.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error was encountered when resolving the `hostNameOrAddress` parameter.</exception>
  /// <exception cref="T:System.ArgumentException">The `hostNameOrAddress` parameter is an invalid IP address.</exception>
  /// <returns>An `System.Net.IPHostEntry` instance that contains address information about the host specified in `hostNameOrAddress`.</returns>
  public static IPHostEntry GetHostEntry(string hostNameOrAddress);

  /// <summary>Resolves a host name or IP address to an `System.Net.IPHostEntry` instance.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <param name="family">The address family for which IPs should be retrieved. If `System.Net.Sockets.AddressFamily.Unspecified`, retrieve all IPs regardless of address family.</param>
  /// <returns>An `System.Net.IPHostEntry` instance that contains the address information about the host specified in `hostNameOrAddress`.</returns>
  public static IPHostEntry GetHostEntry(string hostNameOrAddress, AddressFamily family);

  /// <summary>Resolves an IP address to an `System.Net.IPHostEntry` instance as an asynchronous operation.</summary>
  /// <param name="address">An IP address.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `address`.</exception>
  /// <exception cref="T:System.ArgumentException">`address` is an invalid IP address.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.IPHostEntry` instance that contains address information about the host specified in `address`.</returns>
  public static Task<IPHostEntry> GetHostEntryAsync(IPAddress address);

  /// <summary>Resolves a host name or IP address to an `System.Net.IPHostEntry` instance as an asynchronous operation.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <exception cref="T:System.ArgumentNullException">The `hostNameOrAddress` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `hostNameOrAddress` parameter is greater than 255 characters.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error was encountered when resolving the `hostNameOrAddress` parameter.</exception>
  /// <exception cref="T:System.ArgumentException">The `hostNameOrAddress` parameter is an invalid IP address.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.IPHostEntry` instance that contains address information about the host specified in `hostNameOrAddress`.</returns>
  public static Task<IPHostEntry> GetHostEntryAsync(string hostNameOrAddress);

  /// <summary>Resolves a host name or IP address to an `System.Net.IPHostEntry` instance as an asynchronous operation.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <param name="family">The address family for which IPs should be retrieved. If `System.Net.Sockets.AddressFamily.Unspecified`, retrieve all IPs regardless of address family.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.IPHostEntry` instance that contains the address information about the host specified in `hostNameOrAddress`.</returns>
  public static Task<IPHostEntry> GetHostEntryAsync(string hostNameOrAddress, AddressFamily family, CancellationToken cancellationToken = default);

  /// <summary>Resolves a host name or IP address to an `System.Net.IPHostEntry` instance as an asynchronous operation.</summary>
  /// <param name="hostNameOrAddress">The host name or IP address to resolve.</param>
  /// <param name="cancellationToken">A cancellation token that can be used to signal the asynchronous operation should be canceled.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.IPHostEntry` instance that contains the address information about the host specified in `hostNameOrAddress`.</returns>
  public static Task<IPHostEntry> GetHostEntryAsync(string hostNameOrAddress, CancellationToken cancellationToken);

  /// <summary>Gets the host name of the local computer.</summary>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving the local host name.</exception>
  /// <returns>A string that contains the DNS host name of the local computer.</returns>
  public static string GetHostName();

  /// <summary>Resolves a DNS host name or IP address to an `System.Net.IPHostEntry` instance.</summary>
  /// <param name="hostName">A DNS-style host name or IP address.</param>
  /// <exception cref="T:System.ArgumentNullException">`hostName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The length of `hostName` is greater than 255 characters.</exception>
  /// <exception cref="T:System.Net.Sockets.SocketException">An error is encountered when resolving `hostName`.</exception>
  /// <returns>An `System.Net.IPHostEntry` instance that contains address information about the host specified in `hostName`.</returns>
  public static IPHostEntry Resolve(string hostName);

  /// <summary>Call `Dns.ResolveAddresses(name)` to obtain a `DnsResult&lt;AddressRecord&gt;` value.</summary>
  public static DnsResult<AddressRecord> ResolveAddresses(string name);

  /// <summary>Call `Dns.ResolveAddresses(name, addressFamily)` to obtain a `DnsResult&lt;AddressRecord&gt;` value.</summary>
  public static DnsResult<AddressRecord> ResolveAddresses(string name, AddressFamily addressFamily);

  /// <summary>Call `Dns.ResolveAddressesAsync(name, addressFamily, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;AddressRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<AddressRecord>> ResolveAddressesAsync(string name, AddressFamily addressFamily, CancellationToken cancellationToken = default);

  /// <summary>Call `Dns.ResolveAddressesAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;AddressRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<AddressRecord>> ResolveAddressesAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `Dns.ResolveCName(name)` to obtain a `DnsResult&lt;CNameRecord&gt;` value.</summary>
  public static DnsResult<CNameRecord> ResolveCName(string name);

  /// <summary>Call `Dns.ResolveCNameAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;CNameRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<CNameRecord>> ResolveCNameAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `Dns.ResolveMx(name)` to obtain a `DnsResult&lt;MxRecord&gt;` value.</summary>
  public static DnsResult<MxRecord> ResolveMx(string name);

  /// <summary>Call `Dns.ResolveMxAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;MxRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<MxRecord>> ResolveMxAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `Dns.ResolveNs(name)` to obtain a `DnsResult&lt;NsRecord&gt;` value.</summary>
  public static DnsResult<NsRecord> ResolveNs(string name);

  /// <summary>Call `Dns.ResolveNsAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;NsRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<NsRecord>> ResolveNsAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `Dns.ResolvePtr(address)` to obtain a `DnsResult&lt;PtrRecord&gt;` value.</summary>
  public static DnsResult<PtrRecord> ResolvePtr(IPAddress address);

  /// <summary>Call `Dns.ResolvePtr(name)` to obtain a `DnsResult&lt;PtrRecord&gt;` value.</summary>
  public static DnsResult<PtrRecord> ResolvePtr(string name);

  /// <summary>Call `Dns.ResolvePtrAsync(address, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;PtrRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<PtrRecord>> ResolvePtrAsync(IPAddress address, CancellationToken cancellationToken = default);

  /// <summary>Call `Dns.ResolvePtrAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;PtrRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<PtrRecord>> ResolvePtrAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `Dns.ResolveSrv(name)` to obtain a `DnsResult&lt;SrvRecord&gt;` value.</summary>
  public static DnsResult<SrvRecord> ResolveSrv(string name);

  /// <summary>Call `Dns.ResolveSrvAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;SrvRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<SrvRecord>> ResolveSrvAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `Dns.ResolveTxt(name)` to obtain a `DnsResult&lt;TxtRecord&gt;` value.</summary>
  public static DnsResult<TxtRecord> ResolveTxt(string name);

  /// <summary>Call `Dns.ResolveTxtAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;TxtRecord&gt;&gt;` value.</summary>
  public static Task<DnsResult<TxtRecord>> ResolveTxtAsync(string name, CancellationToken cancellationToken = default);
}

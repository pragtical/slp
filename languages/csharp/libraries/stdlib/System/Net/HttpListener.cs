using System.Net;

/// <summary>Provides a simple, programmatically controlled HTTP protocol listener. This class cannot be inherited.</summary>
public class HttpListener {

  /// <summary>Gets or sets the scheme used to authenticate clients.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>A bitwise combination of `System.Net.AuthenticationSchemes` enumeration values that indicates how clients are to be authenticated. The default value is `System.Net.AuthenticationSchemes.Anonymous`.</returns>
  public AuthenticationSchemes AuthenticationSchemes { get; set; }

  /// <summary>Gets or sets the delegate called to determine the protocol used to authenticate clients.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>An `System.Net.AuthenticationSchemeSelector` delegate that invokes the method used to select an authentication protocol. The default value is `null`.</returns>
  public AuthenticationSchemeSelector AuthenticationSchemeSelectorDelegate { get; set; }

  /// <summary>Gets a default list of Service Provider Names (SPNs) as determined by registered prefixes.</summary>
  /// <returns>A `System.Security.Authentication.ExtendedProtection.ServiceNameCollection` that contains a list of SPNs.</returns>
  public ServiceNameCollection DefaultServiceNames { get; }

  /// <summary>Gets or sets the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` to use for extended protection for a session.</summary>
  /// <exception cref="T:System.ArgumentException">An attempt was made to set the `System.Net.HttpListener.ExtendedProtectionPolicy` property, but the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomChannelBinding` property was not `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">An attempt was made to set the `System.Net.HttpListener.ExtendedProtectionPolicy` property to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to set the `System.Net.HttpListener.ExtendedProtectionPolicy` property after the `System.Net.HttpListener.Start` method was already called.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.PolicyEnforcement` property was set to `System.Security.Authentication.ExtendedProtection.PolicyEnforcement.Always` on a platform that does not support extended protection.</exception>
  /// <returns>A `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` that specifies the policy to use for extended protection.</returns>
  public ExtendedProtectionPolicy ExtendedProtectionPolicy { get; set; }

  /// <summary>Gets or sets the delegate called to determine the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` to use for each request.</summary>
  /// <exception cref="T:System.ArgumentException">An attempt was made to set the `System.Net.HttpListener.ExtendedProtectionSelectorDelegate` property, but the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy.CustomChannelBinding` property must be `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">An attempt was made to set the `System.Net.HttpListener.ExtendedProtectionSelectorDelegate` property to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to set the `System.Net.HttpListener.ExtendedProtectionSelectorDelegate` property after the `System.Net.HttpListener.Start` method was already called.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">An attempt was made to set the `System.Net.HttpListener.ExtendedProtectionSelectorDelegate` property on a platform that does not support extended protection.</exception>
  /// <returns>A `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` that specifies the policy to use for extended protection.</returns>
  public ExtendedProtectionSelector ExtendedProtectionSelectorDelegate { get; set; }

  /// <summary>Gets or sets a `System.Boolean` value that specifies whether your application receives exceptions that occur when an `System.Net.HttpListener` sends the response to the client.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>`true` if this `System.Net.HttpListener` should not return exceptions that occur when sending the response to the client; otherwise, `false`. The default value is `false`.</returns>
  public bool IgnoreWriteExceptions { get; set; }

  /// <summary>Gets a value that indicates whether `System.Net.HttpListener` has been started.</summary>
  /// <returns>`true` if the `System.Net.HttpListener` was started; otherwise, `false`.</returns>
  public bool IsListening { get; }

  /// <summary>Gets a value that indicates whether `System.Net.HttpListener` can be used with the current operating system.</summary>
  /// <returns>`true` on all platforms.</returns>
  public static bool IsSupported { get; }

  /// <summary>Gets the Uniform Resource Identifier (URI) prefixes handled by this `System.Net.HttpListener` object.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>An `System.Net.HttpListenerPrefixCollection` that contains the URI prefixes that this `System.Net.HttpListener` object is configured to handle.</returns>
  public HttpListenerPrefixCollection Prefixes { get; }

  /// <summary>Gets or sets the realm, or resource partition, associated with this `System.Net.HttpListener` object.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>A `System.String` value that contains the name of the realm associated with the `System.Net.HttpListener` object.</returns>
  public string Realm { get; set; }

  /// <summary>The timeout manager for this `System.Net.HttpListener` instance.</summary>
  /// <returns>The timeout manager for this `System.Net.HttpListener` instance.</returns>
  public HttpListenerTimeoutManager TimeoutManager { get; }

  /// <summary>Gets or sets a `System.Boolean` value that controls whether, when NTLM is used, additional requests using the same Transmission Control Protocol (TCP) connection are required to authenticate.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  /// <returns>`true` if the `System.Security.Principal.IIdentity` of the first request will be used for subsequent requests on the same connection; otherwise, `false`. The default value is `false`.</returns>
  public bool UnsafeConnectionNtlmAuthentication { get; set; }

  /// <summary>Initializes a new instance of the `System.Net.HttpListener` class.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">This class cannot be used on the current operating system. Windows Server 2003 or Windows XP SP2 is required to use instances of this class.</exception>
  public HttpListener();

  /// <summary>Shuts down the `System.Net.HttpListener` object immediately, discarding all currently queued requests.</summary>
  public void Abort();

  /// <summary>Begins asynchronously retrieving an incoming request.</summary>
  /// <param name="callback">An `System.AsyncCallback` delegate that references the method to invoke when a client request is available.</param>
  /// <param name="state">A user-defined object that contains information about the operation. This object is passed to the `callback` delegate when the operation completes.</param>
  /// <exception cref="T:System.Net.HttpListenerException">A Win32 function call failed. Check the exception's `System.Net.HttpListenerException.ErrorCode` property to determine the cause of the exception.</exception>
  /// <exception cref="T:System.InvalidOperationException">This object has not been started or is currently stopped.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>An `System.IAsyncResult` object that indicates the status of the asynchronous operation.</returns>
  public IAsyncResult BeginGetContext(AsyncCallback callback, object state);

  /// <summary>Shuts down the `System.Net.HttpListener`.</summary>
  public void Close();

  /// <summary>Completes an asynchronous operation to retrieve an incoming client request.</summary>
  /// <param name="asyncResult">An `System.IAsyncResult` object that was obtained when the asynchronous operation was started.</param>
  /// <exception cref="T:System.ArgumentException">`asyncResult` was not obtained by calling the `System.Net.HttpListener.BeginGetContext(System.AsyncCallback,System.Object)` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.Net.HttpListenerException">A Win32 function call failed. Check the exception's `System.Net.HttpListenerException.ErrorCode` property to determine the cause of the exception.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Net.HttpListener.EndGetContext(System.IAsyncResult)` method was already called for the specified `asyncResult` object.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>An `System.Net.HttpListenerContext` object that represents the client request.</returns>
  public HttpListenerContext EndGetContext(IAsyncResult asyncResult);

  /// <summary>Waits for an incoming request and returns when one is received.</summary>
  /// <exception cref="T:System.Net.HttpListenerException">A Win32 function call failed. Check the exception's `System.Net.HttpListenerException.ErrorCode` property to determine the cause of the exception.</exception>
  /// <exception cref="T:System.InvalidOperationException">This object has not been started or is currently stopped. -or- The `System.Net.HttpListener` does not have any Uniform Resource Identifier (URI) prefixes to respond to.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  /// <returns>An `System.Net.HttpListenerContext` object that represents a client request.</returns>
  public HttpListenerContext GetContext();

  /// <summary>Waits for an incoming request as an asynchronous operation.</summary>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns an `System.Net.HttpListenerContext` object that represents a client request.</returns>
  public Task<HttpListenerContext> GetContextAsync();

  /// <summary>Allows this instance to receive incoming requests.</summary>
  /// <exception cref="T:System.Net.HttpListenerException">A Win32 function call failed. Check the exception's `System.Net.HttpListenerException.ErrorCode` property to determine the cause of the exception.</exception>
  /// <exception cref="T:System.ObjectDisposedException">This object is closed.</exception>
  public void Start();

  /// <summary>Causes this instance to stop receiving new incoming requests and terminates processing of all ongoing requests.</summary>
  /// <exception cref="T:System.ObjectDisposedException">This object has been closed.</exception>
  public void Stop();

  /// <summary>A delegate called to determine the `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` to use for each `System.Net.HttpListener` request.</summary>
  /// <param name="request">The `System.Net.HttpListenerRequest` to determine the extended protection policy that the `System.Net.HttpListener` instance will use to provide extended protection.</param>
  /// <returns>An `System.Security.Authentication.ExtendedProtection.ExtendedProtectionPolicy` object that specifies the extended protection policy to use for this request.</returns>
  public class ExtendedProtectionSelector : MulticastDelegate {

    /// <summary>Call `new ExtendedProtectionSelector(object, method)`.</summary>
    public ExtendedProtectionSelector(object object, IntPtr method);

    /// <summary>Call `Invoke(request)` to obtain a `ExtendedProtectionPolicy` value.</summary>
    public ExtendedProtectionPolicy Invoke(HttpListenerRequest request);

    /// <summary>Call `BeginInvoke(request, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(HttpListenerRequest request, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(result)` to obtain a `ExtendedProtectionPolicy` value.</summary>
    public ExtendedProtectionPolicy EndInvoke(IAsyncResult result);
  }
}

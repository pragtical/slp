using System.Net;

/// <summary>Provides common methods for sending data to and receiving data from a resource identified by a URI.</summary>
public class WebClient : Component {

  /// <summary>Gets or sets a value that indicates whether to buffer the data read from the Internet resource for a `System.Net.WebClient` instance.</summary>
  /// <returns>`true` to enable buffering of the data received from the Internet resource; `false` to disable buffering. The default is `true`.</returns>
  public bool AllowReadStreamBuffering { get; set; }

  /// <summary>Gets or sets a value that indicates whether to buffer the data written to the Internet resource for a `System.Net.WebClient` instance.</summary>
  /// <returns>`true` to enable buffering of the data written to the Internet resource; `false` to disable buffering. The default is `true`.</returns>
  public bool AllowWriteStreamBuffering { get; set; }

  /// <summary>Gets or sets the base URI for requests made by a `System.Net.WebClient`.</summary>
  /// <exception cref="T:System.ArgumentException">`System.Net.WebClient.BaseAddress` is set to an invalid URI. The inner exception may contain information that will help you locate the error.</exception>
  /// <returns>A `System.String` containing the base URI for requests made by a `System.Net.WebClient` or `System.String.Empty` if no base address has been specified.</returns>
  public string BaseAddress { get; set; }

  /// <summary>Gets or sets the application's cache policy for any resources obtained by this WebClient instance using `System.Net.WebRequest` objects.</summary>
  /// <returns>A `System.Net.Cache.RequestCachePolicy` object that represents the application's caching requirements.</returns>
  public RequestCachePolicy CachePolicy { get; set; }

  /// <summary>Gets or sets the network credentials that are sent to the host and used to authenticate the request.</summary>
  /// <returns>An `System.Net.ICredentials` containing the authentication credentials for the request. The default is `null`.</returns>
  public ICredentials Credentials { get; set; }

  /// <summary>Gets or sets the `System.Text.Encoding` used to upload and download strings.</summary>
  /// <returns>A `System.Text.Encoding` that is used to encode strings. The default value of this property is the encoding returned by `System.Text.Encoding.Default`.</returns>
  public Encoding Encoding { get; set; }

  /// <summary>Gets or sets a collection of header name/value pairs associated with the request.</summary>
  /// <returns>A `System.Net.WebHeaderCollection` containing header name/value pairs associated with this request.</returns>
  public WebHeaderCollection Headers { get; set; }

  /// <summary>Gets whether a Web request is in progress.</summary>
  /// <returns>`true` if the Web request is still in progress; otherwise `false`.</returns>
  public bool IsBusy { get; }

  /// <summary>Gets or sets the proxy used by this `System.Net.WebClient` object.</summary>
  /// <returns>An `System.Net.IWebProxy` instance used to send requests.</returns>
  public IWebProxy Proxy { get; set; }

  /// <summary>Gets or sets a collection of query name/value pairs associated with the request.</summary>
  /// <returns>A `System.Collections.Specialized.NameValueCollection` that contains query name/value pairs associated with the request. If no pairs are associated with the request, the value is an empty `System.Collections.Specialized.NameValueCollection`.</returns>
  public NameValueCollection QueryString { get; set; }

  /// <summary>Gets a collection of header name/value pairs associated with the response.</summary>
  /// <returns>A `System.Net.WebHeaderCollection` containing header name/value pairs associated with the response, or `null` if no response has been received.</returns>
  public WebHeaderCollection ResponseHeaders { get; }

  /// <summary>Gets or sets a `System.Boolean` value that controls whether the `System.Net.CredentialCache.DefaultCredentials` are sent with requests.</summary>
  /// <returns>`true` if the default credentials are used; otherwise `false`. The default value is `false`.</returns>
  public bool UseDefaultCredentials { get; set; }

  /// <summary>Occurs when an asynchronous data download operation completes.</summary>
  public event DownloadDataCompletedEventHandler DownloadDataCompleted;

  /// <summary>Occurs when an asynchronous file download operation completes.</summary>
  public event AsyncCompletedEventHandler DownloadFileCompleted;

  /// <summary>Occurs when an asynchronous download operation successfully transfers some or all of the data.</summary>
  public event DownloadProgressChangedEventHandler DownloadProgressChanged;

  /// <summary>Occurs when an asynchronous resource-download operation completes.</summary>
  public event DownloadStringCompletedEventHandler DownloadStringCompleted;

  /// <summary>Occurs when an asynchronous operation to open a stream containing a resource completes.</summary>
  public event OpenReadCompletedEventHandler OpenReadCompleted;

  /// <summary>Occurs when an asynchronous operation to open a stream to write data to a resource completes.</summary>
  public event OpenWriteCompletedEventHandler OpenWriteCompleted;

  /// <summary>Occurs when an asynchronous data-upload operation completes.</summary>
  public event UploadDataCompletedEventHandler UploadDataCompleted;

  /// <summary>Occurs when an asynchronous file-upload operation completes.</summary>
  public event UploadFileCompletedEventHandler UploadFileCompleted;

  /// <summary>Occurs when an asynchronous upload operation successfully transfers some or all of the data.</summary>
  public event UploadProgressChangedEventHandler UploadProgressChanged;

  /// <summary>Occurs when an asynchronous string-upload operation completes.</summary>
  public event UploadStringCompletedEventHandler UploadStringCompleted;

  /// <summary>Occurs when an asynchronous upload of a name/value collection completes.</summary>
  public event UploadValuesCompletedEventHandler UploadValuesCompleted;

  /// <summary>Occurs when an asynchronous operation to write data to a resource using a write stream is closed.</summary>
  public event WriteStreamClosedEventHandler WriteStreamClosed;

  /// <summary>Initializes a new instance of the `System.Net.WebClient` class.</summary>
  public WebClient();

  /// <summary>Cancels a pending asynchronous operation.</summary>
  public void CancelAsync();

  /// <summary>Downloads the resource as a `System.Byte` array from the URI specified.</summary>
  /// <param name="address">The URI from which to download data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading data.</exception>
  /// <exception cref="T:System.NotSupportedException">The method has been called simultaneously on multiple threads.</exception>
  /// <returns>A `System.Byte` array containing the downloaded resource.</returns>
  public byte[] DownloadData(string address);

  /// <summary>Downloads the resource as a `System.Byte` array from the URI specified.</summary>
  /// <param name="address">The URI represented by the `System.Uri` object, from which to download data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <returns>A `System.Byte` array containing the downloaded resource.</returns>
  public byte[] DownloadData(Uri address);

  /// <summary>Downloads the resource as a `System.Byte` array from the URI specified as an asynchronous operation.</summary>
  /// <param name="address">A `System.Uri` containing the URI to download.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  public void DownloadDataAsync(Uri address);

  /// <summary>Downloads the resource as a `System.Byte` array from the URI specified as an asynchronous operation.</summary>
  /// <param name="address">A `System.Uri` containing the URI to download.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  public void DownloadDataAsync(Uri address, object userToken);

  /// <summary>Downloads the resource as a `System.Byte` array from the URI specified as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to download.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the downloaded resource.</returns>
  public Task<byte[]> DownloadDataTaskAsync(string address);

  /// <summary>Downloads the resource as a `System.Byte` array from the URI specified as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to download.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the downloaded resource.</returns>
  public Task<byte[]> DownloadDataTaskAsync(Uri address);

  /// <summary>Downloads the resource with the specified URI to a local file.</summary>
  /// <param name="address">The URI from which to download data.</param>
  /// <param name="fileName">The name of the local file that is to receive the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null` or `System.String.Empty`. -or- The file does not exist. -or- An error occurred while downloading data.</exception>
  /// <exception cref="T:System.NotSupportedException">The method has been called simultaneously on multiple threads.</exception>
  public void DownloadFile(string address, string fileName);

  /// <summary>Downloads the resource with the specified URI to a local file.</summary>
  /// <param name="address">The URI specified as a `System.String`, from which to download data.</param>
  /// <param name="fileName">The name of the local file that is to receive the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null` or `System.String.Empty`. -or- The file does not exist. -or- An error occurred while downloading data.</exception>
  /// <exception cref="T:System.NotSupportedException">The method has been called simultaneously on multiple threads.</exception>
  public void DownloadFile(Uri address, string fileName);

  /// <summary>Downloads, to a local file, the resource with the specified URI. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to download.</param>
  /// <param name="fileName">The name of the file to be placed on the local computer.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <exception cref="T:System.InvalidOperationException">The local file specified by `fileName` is in use by another thread.</exception>
  public void DownloadFileAsync(Uri address, string fileName);

  /// <summary>Downloads, to a local file, the resource with the specified URI. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to download.</param>
  /// <param name="fileName">The name of the file to be placed on the local computer.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <exception cref="T:System.InvalidOperationException">The local file specified by `fileName` is in use by another thread.</exception>
  public void DownloadFileAsync(Uri address, string fileName, object userToken);

  /// <summary>Downloads the specified resource to a local file as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to download.</param>
  /// <param name="fileName">The name of the file to be placed on the local computer.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <exception cref="T:System.InvalidOperationException">The local file specified by `fileName` is in use by another thread.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task DownloadFileTaskAsync(string address, string fileName);

  /// <summary>Downloads the specified resource to a local file as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to download.</param>
  /// <param name="fileName">The name of the file to be placed on the local computer.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <exception cref="T:System.InvalidOperationException">The local file specified by `fileName` is in use by another thread.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public Task DownloadFileTaskAsync(Uri address, string fileName);

  /// <summary>Downloads the requested resource as a `System.String`. The resource to download is specified as a `System.String` containing the URI.</summary>
  /// <param name="address">A `System.String` containing the URI to download.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <exception cref="T:System.NotSupportedException">The method has been called simultaneously on multiple threads.</exception>
  /// <returns>A `System.String` containing the requested resource.</returns>
  public string DownloadString(string address);

  /// <summary>Downloads the requested resource as a `System.String`. The resource to download is specified as a `System.Uri`.</summary>
  /// <param name="address">A `System.Uri` object containing the URI to download.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <exception cref="T:System.NotSupportedException">The method has been called simultaneously on multiple threads.</exception>
  /// <returns>A `System.String` containing the requested resource.</returns>
  public string DownloadString(Uri address);

  /// <summary>Downloads the resource specified as a `System.Uri`. This method does not block the calling thread.</summary>
  /// <param name="address">A `System.Uri` containing the URI to download.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  public void DownloadStringAsync(Uri address);

  /// <summary>Downloads the specified string to the specified resource. This method does not block the calling thread.</summary>
  /// <param name="address">A `System.Uri` containing the URI to download.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  public void DownloadStringAsync(Uri address, object userToken);

  /// <summary>Downloads the resource as a `System.String` from the URI specified as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to download.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the downloaded resource.</returns>
  public Task<string> DownloadStringTaskAsync(string address);

  /// <summary>Downloads the resource as a `System.String` from the URI specified as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to download.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while downloading the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the downloaded resource.</returns>
  public Task<string> DownloadStringTaskAsync(Uri address);

  /// <summary>Opens a readable stream for the data downloaded from a resource with the URI specified as a `System.String`.</summary>
  /// <param name="address">The URI specified as a `System.String` from which to download data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, `address` is invalid. -or- An error occurred while downloading data.</exception>
  /// <returns>A `System.IO.Stream` used to read data from a resource.</returns>
  public Stream OpenRead(string address);

  /// <summary>Opens a readable stream for the data downloaded from a resource with the URI specified as a `System.Uri`.</summary>
  /// <param name="address">The URI specified as a `System.Uri` from which to download data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, `address` is invalid. -or- An error occurred while downloading data.</exception>
  /// <returns>A `System.IO.Stream` used to read data from a resource.</returns>
  public Stream OpenRead(Uri address);

  /// <summary>Opens a readable stream containing the specified resource. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and address is invalid. -or- An error occurred while downloading the resource. -or- An error occurred while opening the stream.</exception>
  public void OpenReadAsync(Uri address);

  /// <summary>Opens a readable stream containing the specified resource. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to retrieve.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and address is invalid. -or- An error occurred while downloading the resource. -or- An error occurred while opening the stream.</exception>
  public void OpenReadAsync(Uri address, object userToken);

  /// <summary>Opens a readable stream containing the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and address is invalid. -or- An error occurred while downloading the resource. -or- An error occurred while opening the stream.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.IO.Stream` used to read data from a resource.</returns>
  public Task<Stream> OpenReadTaskAsync(string address);

  /// <summary>Opens a readable stream containing the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and address is invalid. -or- An error occurred while downloading the resource. -or- An error occurred while opening the stream.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.IO.Stream` used to read data from a resource.</returns>
  public Task<Stream> OpenReadTaskAsync(Uri address);

  /// <summary>Opens a stream for writing data to the specified resource.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  /// <returns>A `System.IO.Stream` used to write data to the resource.</returns>
  public Stream OpenWrite(string address);

  /// <summary>Opens a stream for writing data to the specified resource, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  /// <returns>A `System.IO.Stream` used to write data to the resource.</returns>
  public Stream OpenWrite(string address, string method);

  /// <summary>Opens a stream for writing data to the specified resource.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  /// <returns>A `System.IO.Stream` used to write data to the resource.</returns>
  public Stream OpenWrite(Uri address);

  /// <summary>Opens a stream for writing data to the specified resource, by using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  /// <returns>A `System.IO.Stream` used to write data to the resource.</returns>
  public Stream OpenWrite(Uri address, string method);

  /// <summary>Opens a stream for writing data to the specified resource. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  public void OpenWriteAsync(Uri address);

  /// <summary>Opens a stream for writing data to the specified resource. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  public void OpenWriteAsync(Uri address, string method);

  /// <summary>Opens a stream for writing data to the specified resource, using the specified method. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  public void OpenWriteAsync(Uri address, string method, object userToken);

  /// <summary>Opens a stream for writing data to the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.IO.Stream` used to write data to the resource.</returns>
  public Task<Stream> OpenWriteTaskAsync(string address);

  /// <summary>Opens a stream for writing data to the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.IO.Stream` used to write data to the resource.</returns>
  public Task<Stream> OpenWriteTaskAsync(string address, string method);

  /// <summary>Opens a stream for writing data to the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.IO.Stream` used to write data to the resource.</returns>
  public Task<Stream> OpenWriteTaskAsync(Uri address);

  /// <summary>Opens a stream for writing data to the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.IO.Stream` used to write data to the resource.</returns>
  public Task<Stream> OpenWriteTaskAsync(Uri address, string method);

  /// <summary>Uploads a data buffer to a resource identified by a URI.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `data` is `null`. -or- An error occurred while sending the data. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadData(string address, byte[] data);

  /// <summary>Uploads a data buffer to the specified resource, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The HTTP method used to send the data to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `data` is `null`. -or- An error occurred while uploading the data. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadData(string address, string method, byte[] data);

  /// <summary>Uploads a data buffer to a resource identified by a URI.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `data` is `null`. -or- An error occurred while sending the data. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadData(Uri address, byte[] data);

  /// <summary>Uploads a data buffer to the specified resource, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The HTTP method used to send the data to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `data` is `null`. -or- An error occurred while uploading the data. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadData(Uri address, string method, byte[] data);

  /// <summary>Uploads a data buffer to a resource identified by a URI, using the POST method. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource.</exception>
  public void UploadDataAsync(Uri address, byte[] data);

  /// <summary>Uploads a data buffer to a resource identified by a URI, using the specified method. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource.</exception>
  public void UploadDataAsync(Uri address, string method, byte[] data);

  /// <summary>Uploads a data buffer to a resource identified by a URI, using the specified method and identifying token.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource.</exception>
  public void UploadDataAsync(Uri address, string method, byte[] data, object userToken);

  /// <summary>Uploads a data buffer that contains a `System.Byte` array to the URI specified as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the body of the response received from the resource when the data buffer was uploaded.</returns>
  public Task<byte[]> UploadDataTaskAsync(string address, byte[] data);

  /// <summary>Uploads a data buffer that contains a `System.Byte` array to the URI specified as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the body of the response received from the resource when the data buffer was uploaded.</returns>
  public Task<byte[]> UploadDataTaskAsync(string address, string method, byte[] data);

  /// <summary>Uploads a data buffer that contains a `System.Byte` array to the URI specified as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the body of the response received from the resource when the data buffer was uploaded.</returns>
  public Task<byte[]> UploadDataTaskAsync(Uri address, byte[] data);

  /// <summary>Uploads a data buffer that contains a `System.Byte` array to the URI specified as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the data.</param>
  /// <param name="method">The method used to send the data to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The data buffer to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the body of the response received from the resource when the data buffer was uploaded.</returns>
  public Task<byte[]> UploadDataTaskAsync(Uri address, string method, byte[] data);

  /// <summary>Uploads the specified local file to a resource with the specified URI.</summary>
  /// <param name="address">The URI of the resource to receive the file. For example, ftp://localhost/samplefile.txt.</param>
  /// <param name="fileName">The file to send to the resource. For example, "samplefile.txt".</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid characters, or does not exist. -or- An error occurred while uploading the file. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadFile(string address, string fileName);

  /// <summary>Uploads the specified local file to the specified resource, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the file.</param>
  /// <param name="method">The method used to send the file to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="fileName">The file to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid characters, or does not exist. -or- An error occurred while uploading the file. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadFile(string address, string method, string fileName);

  /// <summary>Uploads the specified local file to a resource with the specified URI.</summary>
  /// <param name="address">The URI of the resource to receive the file. For example, ftp://localhost/samplefile.txt.</param>
  /// <param name="fileName">The file to send to the resource. For example, "samplefile.txt".</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid characters, or does not exist. -or- An error occurred while uploading the file. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadFile(Uri address, string fileName);

  /// <summary>Uploads the specified local file to the specified resource, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the file.</param>
  /// <param name="method">The method used to send the file to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="fileName">The file to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid characters, or does not exist. -or- An error occurred while uploading the file. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadFile(Uri address, string method, string fileName);

  /// <summary>Uploads the specified local file to the specified resource, using the POST method. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the file. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="fileName">The file to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid character, or the specified path to the file does not exist. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  public void UploadFileAsync(Uri address, string fileName);

  /// <summary>Uploads the specified local file to the specified resource, using the POST method. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the file. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="method">The method used to send the data to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="fileName">The file to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid character, or the specified path to the file does not exist. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  public void UploadFileAsync(Uri address, string method, string fileName);

  /// <summary>Uploads the specified local file to the specified resource, using the POST method. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the file. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="method">The method used to send the data to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="fileName">The file to send to the resource.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid character, or the specified path to the file does not exist. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  public void UploadFileAsync(Uri address, string method, string fileName, object userToken);

  /// <summary>Uploads the specified local file to a resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the file. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="fileName">The local file to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid character, or the specified path to the file does not exist. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the body of the response received from the resource when the file was uploaded.</returns>
  public Task<byte[]> UploadFileTaskAsync(string address, string fileName);

  /// <summary>Uploads the specified local file to a resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the file. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="method">The method used to send the data to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="fileName">The local file to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid character, or the specified path to the file does not exist. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the body of the response received from the resource when the file was uploaded.</returns>
  public Task<byte[]> UploadFileTaskAsync(string address, string method, string fileName);

  /// <summary>Uploads the specified local file to a resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the file. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="fileName">The local file to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid character, or the specified path to the file does not exist. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the body of the response received from the resource when the file was uploaded.</returns>
  public Task<byte[]> UploadFileTaskAsync(Uri address, string fileName);

  /// <summary>Uploads the specified local file to a resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the file. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="method">The method used to send the data to the resource. If `null`, the default is POST for http and STOR for ftp.</param>
  /// <param name="fileName">The local file to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `fileName` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `fileName` is `null`, is `System.String.Empty`, contains invalid character, or the specified path to the file does not exist. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header begins with `multipart`.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the body of the response received from the resource when the file was uploaded.</returns>
  public Task<byte[]> UploadFileTaskAsync(Uri address, string method, string fileName);

  /// <summary>Uploads the specified string to the specified resource, using the POST method.</summary>
  /// <param name="address">The URI of the resource to receive the string. For Http resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>A `System.String` containing the response sent by the server.</returns>
  public string UploadString(string address, string data);

  /// <summary>Uploads the specified string to the specified resource, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the string. This URI must identify a resource that can accept a request sent with the `method` method.</param>
  /// <param name="method">The HTTP method used to send the string to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource. -or- `method` cannot be used to send content.</exception>
  /// <returns>A `System.String` containing the response sent by the server.</returns>
  public string UploadString(string address, string method, string data);

  /// <summary>Uploads the specified string to the specified resource, using the POST method.</summary>
  /// <param name="address">The URI of the resource to receive the string. For Http resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>A `System.String` containing the response sent by the server.</returns>
  public string UploadString(Uri address, string data);

  /// <summary>Uploads the specified string to the specified resource, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the string. This URI must identify a resource that can accept a request sent with the `method` method.</param>
  /// <param name="method">The HTTP method used to send the string to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource. -or- `method` cannot be used to send content.</exception>
  /// <returns>A `System.String` containing the response sent by the server.</returns>
  public string UploadString(Uri address, string method, string data);

  /// <summary>Uploads the specified string to the specified resource. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the string. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource.</exception>
  public void UploadStringAsync(Uri address, string data);

  /// <summary>Uploads the specified string to the specified resource. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the string. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="method">The HTTP method used to send the file to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `method` cannot be used to send content. -or- There was no response from the server hosting the resource.</exception>
  public void UploadStringAsync(Uri address, string method, string data);

  /// <summary>Uploads the specified string to the specified resource. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the string. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="method">The HTTP method used to send the file to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `method` cannot be used to send content. -or- There was no response from the server hosting the resource.</exception>
  public void UploadStringAsync(Uri address, string method, string data, object userToken);

  /// <summary>Uploads the specified string to the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the string. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.String` containing the response sent by the server.</returns>
  public Task<string> UploadStringTaskAsync(string address, string data);

  /// <summary>Uploads the specified string to the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the string. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="method">The HTTP method used to send the file to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `method` cannot be used to send content. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.String` containing the response sent by the server.</returns>
  public Task<string> UploadStringTaskAsync(string address, string method, string data);

  /// <summary>Uploads the specified string to the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the string. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.String` containing the response sent by the server.</returns>
  public Task<string> UploadStringTaskAsync(Uri address, string data);

  /// <summary>Uploads the specified string to the specified resource as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the string. For HTTP resources, this URI must identify a resource that can accept a request sent with the POST method, such as a script or ASP page.</param>
  /// <param name="method">The HTTP method used to send the file to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The string to be uploaded.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- `method` cannot be used to send content. -or- There was no response from the server hosting the resource.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.String` containing the response sent by the server.</returns>
  public Task<string> UploadStringTaskAsync(Uri address, string method, string data);

  /// <summary>Uploads the specified name/value collection to the resource identified by the specified URI.</summary>
  /// <param name="address">The URI of the resource to receive the collection.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `data` is `null`. -or- There was no response from the server hosting the resource. -or- An error occurred while opening the stream. -or- The `Content-type` header is not `null` or "application/x-www-form-urlencoded".</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadValues(string address, NameValueCollection data);

  /// <summary>Uploads the specified name/value collection to the resource identified by the specified URI, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the collection.</param>
  /// <param name="method">The HTTP method used to send the file to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `data` is `null`. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header value is not `null` and is not `application/x-www-form-urlencoded`.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadValues(string address, string method, NameValueCollection data);

  /// <summary>Uploads the specified name/value collection to the resource identified by the specified URI.</summary>
  /// <param name="address">The URI of the resource to receive the collection.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `data` is `null`. -or- There was no response from the server hosting the resource. -or- An error occurred while opening the stream. -or- The `Content-type` header is not `null` or "application/x-www-form-urlencoded".</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadValues(Uri address, NameValueCollection data);

  /// <summary>Uploads the specified name/value collection to the resource identified by the specified URI, using the specified method.</summary>
  /// <param name="address">The URI of the resource to receive the collection.</param>
  /// <param name="method">The HTTP method used to send the file to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `data` is `null`. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header value is not `null` and is not `application/x-www-form-urlencoded`.</exception>
  /// <returns>A `System.Byte` array containing the body of the response from the resource.</returns>
  public byte[] UploadValues(Uri address, string method, NameValueCollection data);

  /// <summary>Uploads the data in the specified name/value collection to the resource identified by the specified URI. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the collection. This URI must identify a resource that can accept a request sent with the default method.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource.</exception>
  public void UploadValuesAsync(Uri address, NameValueCollection data);

  /// <summary>Uploads the data in the specified name/value collection to the resource identified by the specified URI, using the specified method. This method does not block the calling thread.</summary>
  /// <param name="address">The URI of the resource to receive the collection. This URI must identify a resource that can accept a request sent with the `method` method.</param>
  /// <param name="method">The method used to send the string to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource. -or- `method` cannot be used to send content.</exception>
  public void UploadValuesAsync(Uri address, string method, NameValueCollection data);

  /// <summary>Uploads the data in the specified name/value collection to the resource identified by the specified URI, using the specified method. This method does not block the calling thread, and allows the caller to pass an object to the method that is invoked when the operation completes.</summary>
  /// <param name="address">The URI of the resource to receive the collection. This URI must identify a resource that can accept a request sent with the `method` method.</param>
  /// <param name="method">The HTTP method used to send the string to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <param name="userToken">A user-defined object that is passed to the method invoked when the asynchronous operation completes.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress` and `address` is invalid. -or- There was no response from the server hosting the resource. -or- `method` cannot be used to send content.</exception>
  public void UploadValuesAsync(Uri address, string method, NameValueCollection data, object userToken);

  /// <summary>Uploads the specified name/value collection to the resource identified by the specified URI as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the collection.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- There was no response from the server hosting the resource. -or- An error occurred while opening the stream. -or- The `Content-type` header is not `null` or "application/x-www-form-urlencoded".</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the response sent by the server.</returns>
  public Task<byte[]> UploadValuesTaskAsync(string address, NameValueCollection data);

  /// <summary>Uploads the specified name/value collection to the resource identified by the specified URI as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the collection.</param>
  /// <param name="method">The HTTP method used to send the collection to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `method` cannot be used to send content. -or- There was no response from the server hosting the resource. -or- An error occurred while opening the stream. -or- The `Content-type` header is not `null` or "application/x-www-form-urlencoded".</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the response sent by the server.</returns>
  public Task<byte[]> UploadValuesTaskAsync(string address, string method, NameValueCollection data);

  /// <summary>Uploads the specified name/value collection to the resource identified by the specified URI as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the collection.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- An error occurred while opening the stream. -or- There was no response from the server hosting the resource. -or- The `Content-type` header value is not `null` and is not `application/x-www-form-urlencoded`.</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the response sent by the server.</returns>
  public Task<byte[]> UploadValuesTaskAsync(Uri address, NameValueCollection data);

  /// <summary>Uploads the specified name/value collection to the resource identified by the specified URI as an asynchronous operation using a task object.</summary>
  /// <param name="address">The URI of the resource to receive the collection.</param>
  /// <param name="method">The HTTP method used to send the collection to the resource. If null, the default is POST for http and STOR for ftp.</param>
  /// <param name="data">The `System.Collections.Specialized.NameValueCollection` to send to the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">The `address` parameter is `null`. -or- The `data` parameter is `null`.</exception>
  /// <exception cref="T:System.Net.WebException">The URI formed by combining `System.Net.WebClient.BaseAddress`, and `address` is invalid. -or- `method` cannot be used to send content. -or- There was no response from the server hosting the resource. -or- An error occurred while opening the stream. -or- The `Content-type` header is not `null` or "application/x-www-form-urlencoded".</exception>
  /// <returns>The task object representing the asynchronous operation. The `System.Threading.Tasks.Task.Result` property on the task object returns a `System.Byte` array containing the response sent by the server.</returns>
  public Task<byte[]> UploadValuesTaskAsync(Uri address, string method, NameValueCollection data);
}

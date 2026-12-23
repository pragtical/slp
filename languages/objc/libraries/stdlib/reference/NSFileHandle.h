#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSFileHandle`. Include `<Foundation/Foundation.h>`.
@interface NSFileHandle : NSObject

  /// Opens an outgoing network connection by initiating an asynchronous connection (see [+fileHandleAsClientInBackgroundAtAddress:service:protocol:forModes:]) and waiting for it to succeed, fail, or time out.
  + (id)fileHandleAsClientAtAddress: (NSString*)address service: (NSString*)service protocol: (NSString*)protocol;

  /// Opens an outgoing network connection asynchronously using [+fileHandleAsClientInBackgroundAtAddress:service:protocol:forModes:]
  + (id)fileHandleAsClientInBackgroundAtAddress: (NSString*)address service: (NSString*)service protocol: (NSString*)protocol;

  /// Opens an outgoing network connection asynchronously. The address is the name (or IP dotted quad) of the machine to which the connection should be made. The service is the name (or number) of the port to which the connection should be made. The protocol is provided so support different network protocols, but at present only 'tcp' is supported. However, a protocol specification of the form 'socks-...' can be used to control socks5 support. If '...' is empty (ie the string is just 'socks-' then the connection is not made via a socks server. Otherwise, the text '...' must be the name of the host on which the socks5 server is running, with an optional port number separated from the host name by a colon. Alternatively a prefix of the form 'bind-' followed by an IP address may be used (for non-socks connections) to ensure that the connection is made from the specified address. If modes is nil or empty, uses NSDefaultRunLoopMode. This method supports connection through a firewall via socks5. The socks5 connection may be controlled via the protocol argument, but if no socks information is supplied here, the GSSOCKS user default will be used, and failing that, the SOCKS5_SERVER or SOCKS_SERVER environment variables will be used to set the socks server. If none of these mechanisms specify a socks server, the connection will be made directly rather than through socks.
  + (id)fileHandleAsClientInBackgroundAtAddress: (NSString*)address service: (NSString*)service protocol: (NSString*)protocol forModes: (NSArray*)modes;

  /// Opens a network server socket and listens for incoming connections using the specified service and protocol. The service is the name (or number) of the port to which the connection should be made. The protocol may at present only be 'tcp'
  + (id)fileHandleAsServerAtAddress: (NSString*)address service: (NSString*)service protocol: (NSString*)protocol;

  /// Returns an NSFileHandle object set up for reading from the file listed at path. If the file does not exist or cannot be opened for some other reason, nil is returned.
  + (instancetype)fileHandleForReadingAtPath: (NSString*)path;

  /// Returns an NSFileHandle object setup for updating (reading and writing) from the file listed at path. If the file does not exist or cannot be opened for some other reason, nil is returned.
  + (instancetype)fileHandleForUpdatingAtPath: (NSString*)path;

  /// Returns an NSFileHandle object set up for writing to the file listed at path. If the file does not exist or cannot be opened for some other reason, nil is returned.
  + (instancetype)fileHandleForWritingAtPath: (NSString*)path;

  /// Returns a file handle object that is connected to the null device (i.e. a device that does nothing.) It is typically used in arrays and other collections of file handle objects as a place holder (null) object, so that all objects can respond to the same messages.
  + (instancetype)fileHandleWithNullDevice;

  /// Returns an NSFileHandle object for the standard error descriptor. The returned object is a shared instance as there can only be one standard error per process.
  + (instancetype)fileHandleWithStandardError;

  /// Returns an NSFileHandle object for the standard input descriptor. The returned object is a shared instance as there can only be one standard input per process.
  + (instancetype)fileHandleWithStandardInput;

  /// Returns an NSFileHandle object for the standard output descriptor. The returned object is a shared instance as there can only be one standard output per process.
  + (instancetype)fileHandleWithStandardOutput;

  /// Sets the known (cached) data content for the specified file name. Calling this with a nil data object will remove any existing value from the cache. You may use this method to control what data is used for specified file names when those file names are used as a result of SSL/TLS options being set for a file handle or stream.
  + (void)setData: (NSData*)data forTLSFile: (NSString*)fileName;

  /// Returns the class to handle ssl enabled connections.
  + (Class)sslClass;

  /// Asynchronously accept a stream-type socket connection and act as the (server) end of the communications channel. This instance should have been created by -initWithFileDescriptor: with a stream-type socket created by the appropriate system routine. Posts a NSFileHandleConnectionAcceptedNotification when connection initiated, returning an NSFileHandle for the client side with that notification.
  - (void)acceptConnectionInBackgroundAndNotify;

  /// Asynchronously accept a stream-type socket connection and act as the (server) end of the communications channel. This instance should have been created by -initWithFileDescriptor: with a stream-type socket created by the appropriate system routine. Posts a NSFileHandleConnectionAcceptedNotification when connection initiated, returning an NSFileHandle for the client side with that notification. The modes array specifies [NSRunLoop] modes that the notification can be posted in.
  - (void)acceptConnectionInBackgroundAndNotifyForModes: (NSArray*)modes;

  /// Synchronously returns data available through this file or connection. If the handle represents a file, the entire contents from current file pointer to end are returned. If this is a network connection, reads what is available, blocking if nothing is available. Raises NSFileHandleOperationException if problem encountered.
  - (NSData*)availableData;

  /// Disallows further reading from read-access files or connections, and sends EOF on write-access files or connections. Descriptor is only deleted when this instance is deallocated.
  - (void)closeFile;

  /// Return the underlying file descriptor for this instance.
  - (int)fileDescriptor;

  /// Get the current position of the file pointer within the file.
  - (BOOL)getOffset: (unsigned long long *)offsetInFile error: (NSError **)error;

  /// Initialize with desc, which can point to either a regular file or socket connection.
  - (id)initWithFileDescriptor: (int)desc;

  /// Initialize with desc, which can point to either a regular file or socket connection. Close desc when this instance is deallocated if flag is YES.
  - (id)initWithFileDescriptor: (int)desc closeOnDealloc: (BOOL)flag;

  /// Windows-Unix compatibility support.
  - (id)initWithNativeHandle: (void*)hdl;

  /// Windows-Unix compatibility support.
  - (id)initWithNativeHandle: (void*)hdl closeOnDealloc: (BOOL)flag;

  /// Windows-Unix compatibility support.
  - (void*)nativeHandle;

  /// Return current position in file, or raises exception if instance does not represent a regular file.
  - (unsigned long long)offsetInFile;

  /// Call -readDataInBackgroundAndNotifyLength:forModes: with nil modes.
  - (void)readDataInBackgroundAndNotifyLength: (unsigned)len;

  /// Set up an asynchronous read operation which will cause a notification to be sent when the specified amount of data (or end of file) is read.
  - (void)readDataInBackgroundAndNotifyLength: (unsigned)len forModes: (NSArray*)modes;

  /// Reads up to len bytes from file or communications channel into return data.
  - (NSData*)readDataOfLength: (NSUInteger)len;

  /// Reads up to maximum unsigned int bytes from file or communications channel into return data. If the file is empty, returns an empty data item.
  - (NSData*)readDataToEndOfFile;

  /// Reads the data synchronously up to the end of file or maximum number of bytes.
  - (NSData *)readDataToEndOfFileAndReturnError: (NSError **)error;

  /// Reads the data synchronously up to the specified number of bytes.
  - (NSData *)readDataUpToLength: (NSUInteger)length error: (NSError **)error;

  /// Call -readInBackgroundAndNotifyForModes: with nil modes.
  - (void)readInBackgroundAndNotify;

  /// Set up an asynchronous read operation which will cause a notification to be sent when any amount of data (or end of file) is read. Note that the file handle will not continuously send notifications when data is available. If you want to continue to receive notifications, you need to send this message again after receiving a notification.
  - (void)readInBackgroundAndNotifyForModes: (NSArray*)modes;

  /// Returns a boolean to indicate whether a read operation of any kind is in progress on the handle.
  - (BOOL)readInProgress;

  /// Call -readToEndOfFileInBackgroundAndNotifyForModes: with nil modes.
  - (void)readToEndOfFileInBackgroundAndNotify;

  /// Set up an asynchronous read operation which will cause a notification to be sent when end of file is read.
  - (void)readToEndOfFileInBackgroundAndNotifyForModes: (NSArray*)modes;

  /// Position file pointer at end of file, raising exception if instance does not represent a regular file.
  - (unsigned long long)seekToEndOfFile;

  /// Sets the file pointer at the end of the file and returns the new file offset.
  - (BOOL)seekToEndReturningOffset: (unsigned long long *)offsetInFile error: (NSError **)error;

  /// Position file pointer at pos, raising exception if instance does not represent a regular file.
  - (void)seekToFileOffset: (unsigned long long)pos;

  /// Sets the file pointer to the specified offset within the file.
  - (BOOL)seekToOffset: (unsigned long long)offset error: (NSError **)error;

  /// Returns the host address of the network connection represented by the file handle. If this handle is an incoming connection which was received by a local server handle, this is the name or address of the client machine.
  - (NSString*)socketAddress;

  /// Returns the local address of the network connection or nil.
  - (NSString*)socketLocalAddress;

  /// Returns the local service/port of the network connection or nil.
  - (NSString*)socketLocalService;

  /// Returns the name of the protocol in use for the network connection represented by the file handle.
  - (NSString*)socketProtocol;

  /// Returns the name (or number) of the service (network port) in use for the network connection represented by the file handle.
  - (NSString*)socketService;

  /// Repeatedly attempt an incoming handshake for up to 30 seconds or until the handshake completes.
  - (BOOL)sslAccept;

  /// Repeatedly attempt an outgoing handshake for up to 30 seconds or until the handshake completes.
  - (BOOL)sslConnect;

  /// Shuts down the SSL connection to the system that the handle is talking to.
  - (void)sslDisconnect;

  /// Make a non-blocking handshake attempt. Calls to this method should be repeated until the method returns YES indicating that the handshake completed. If the method returns YES indicating completion of the handshake, the result indicates whether the handshake succeeded in establishing a connection or not. The default implementation simply returns YES and sets result to NO. This is implemented by an SSL handling subclass to perform real work.
  - (BOOL)sslHandshakeEstablished: (BOOL*)result outgoing: (BOOL)isOutgoing;

  /// If the session verified a certificate from the remote end, returns the name of the certificate issuer in the form "C=xxxx,O=yyyy,CN=zzzz" as described in RFC2253. Otherwise returns nil.
  - (NSString*)sslIssuer;

  /// If the session verified a certificate from the remote end, returns the name of the certificate owner in the form "C=xxxx,O=yyyy,CN=zzzz" as described in RFC2253. Otherwise returns nil.
  - (NSString*)sslOwner;

  /// Deprecated ... use -sslSetOptions: instead
  - (void)sslSetCertificate: (NSString*)certFile privateKey: (NSString*)privateKey PEMpasswd: (NSString*)PEMpasswd;

  /// Sets options to be used to configure this channel before the handshake. Returns nil on success, or an error message if some options could not be set. You may use the same options as property settings with the GNUstep implementation of NSStream. Expects key value pairs with the following names/meanings: GSTLSCAFile A string identifying the full path to the file containing any trusted certificate authorities to be used when verifying a certificate presented by the remote end of a connection. GSTLSCertificateFile The path to a PEM encoded certificate used to identify this end of the connection. This option must be set for handing an incoming connection, but is optional for outgoing connections. This must be used in conjunction with GSTLSCertificateKeyFile. GSTLSCertificateKeyFile The path to a PEM encoded key used to unlock the certificate file for the connection. The key in the file may or may not be encrypted, but if it is encrypted you must specify GSTLSCertificateKeyPassword. GSTLSCertificateKeyPassword A string to be used as the password to decrypt a key which was specified using GSTLSKeyPassword. GSTLSDebug A boolean specifying whether diagnostic debug is to be enabled to log information about a connection where the handshake fails. GSTLSIssuers An array of distinguished names (in RFC4514 format) listing the permitted issuers of the remote certificate. If this is present and the issuer of the remote certificate is not in the array, the connection handshake is failed. GSTLSOwners An array of distinguished names (in RFC4514 format) listing the permitted owners/subjects of the remote certificate. If this is present and the owner/subject of the remote certificate is not in the array, the connection handshake is failed. GSTLSPriority A GNUTLS priority string describing the ciphers etc which may be used for the connection. In addition the string may be one of SSLv3, or TLSv1 to use the appropriate general settings for negotiating a connection of the specified type. GSTLSRemoteHosts A comma delimited list of host names to be allowed when verifying the certificate of the host we are connecting to. If this is not specified, all the names provided by NSHost are used. GSTLSRevokeFile The full path of a file containing certificate revocation information for certificates issued by our trusted authorites but no longer valid. GSTLSServerName By default the TLS layer when making an HTTPS request sets the 'Server Name Indication' (SNI) to be the name of the host in the URL that is being fetched. This option allows the SNI to be set for other connections and permits overriding of the default behavior for HTTPS requests. Setting the value of GSTLSServerName to an empty string will prevent the SNI from being sent in the TLS handshake (this is sometimes desirable to prevent information leakage; the SNI information is sent unencrypted). Some web servers require SNI in order to tell what hostname an HTTPS request is for and decide which certificate to present to the client. GSTLSVerify A boolean specifying whether we should require the remote end to supply a valid certificate in order to establish an encrypted connection.
  - (NSString*)sslSetOptions: (NSDictionary*)options;

  /// Flush in-memory buffer to file or connection, then return.
  - (void)synchronizeFile;

  /// Chops file beyond pos then sets file pointer to that point.
  - (void)truncateFileAtOffset: (unsigned long long)pos;

  /// Return a flag to indicate whether compression has been turned on for the file handle ... this is only available on systems where GNUstep was built with 'zlib' support for compressing/decompressing data. On systems which support it, this method may be called after a file handle has been initialised to turn on compression or decompression of the data being written/read. Returns YES on success, NO on failure. Reasons for failure are - Not supported/built in to GNUstep File handle has been closed File handle is open for both read and write Failure in compression/decompression library
  - (BOOL)useCompression;

  /// Call -waitForDataInBackgroundAndNotifyForModes: with nil modes.
  - (void)waitForDataInBackgroundAndNotify;

  /// Set up to provide a notification when data can be read from the handle.
  - (void)waitForDataInBackgroundAndNotifyForModes: (NSArray*)modes;

  /// Synchronously writes given data item to file or connection.
  - (void)writeData: (NSData*)item;

  /// Writes the specified data synchronously to the file handle.
  - (BOOL)writeData: (NSData *)data error: (NSError **)error;

  /// Call -writeInBackgroundAndNotify:forModes: with nil modes.
  - (void)writeInBackgroundAndNotify: (NSData*)item;

  /// Write the specified data asynchronously, and notify on completion.
  - (void)writeInBackgroundAndNotify: (NSData*)item forModes: (NSArray*)modes;

  /// Returns a boolean to indicate whether a write operation of any kind is in progress on the handle. An outgoing network connection attempt (as a client) is considered to be a write operation.
  - (BOOL)writeInProgress;

@end

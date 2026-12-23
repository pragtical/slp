<#
.SYNOPSIS
Connects to the WinRM service on a remote computer.

`Connect-WSMan [-ApplicationName <String>] [[-ComputerName] <String>] [-OptionSet <Hashtable>] [-Port <Int32>] [-SessionOption <SessionOption>] [-UseSSL] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ApplicationName
Specifies the application name in the connection. The default value of the ApplicationName parameter is WSMAN. The complete identifier for the remote endpoint is in the following format:
.PARAMETER ComputerName
Specifies the computer against which to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, use localhost, or use a dot (.) to specify the local computer. The local computer is the default. When the remote computer is in a different domain from the user, you must use a fully qualified domain name must be used. You can pipe a value for this parameter to the cmdlet.
.PARAMETER OptionSet
Specifies a set of switches to a service to modify or refine the nature of the request. These resemble switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. When the transport is HTTP, the default port is 80. When the transport is HTTPS, the default port is 443.
.PARAMETER SessionOption
Specifies extended options for the WS-Management session. Enter a SessionOption object that you create by using the New-WSManSessionOption cmdlet. For more information about the options that are available, type Get-Help New-WSManSessionOption.
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol is used to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, this cmdlet prompts you for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Connect-WSMan { param([String]$ApplicationName, [String]$ComputerName, [Hashtable]$OptionSet, [Int32]$Port, [SessionOption]$SessionOption, [switch]$UseSSL, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Connects to the WinRM service on a remote computer.

`Connect-WSMan [-ConnectionURI <Uri>] [-OptionSet <Hashtable>] [-Port <Int32>] [-SessionOption <SessionOption>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ConnectionURI
Specifies the connection endpoint. The format of this string is as follows:
.PARAMETER OptionSet
Specifies a set of switches to a service to modify or refine the nature of the request. These resemble switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. When the transport is HTTP, the default port is 80. When the transport is HTTPS, the default port is 443.
.PARAMETER SessionOption
Specifies extended options for the WS-Management session. Enter a SessionOption object that you create by using the New-WSManSessionOption cmdlet. For more information about the options that are available, type Get-Help New-WSManSessionOption.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, this cmdlet prompts you for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Connect-WSMan { param([Uri]$ConnectionURI, [Hashtable]$OptionSet, [Int32]$Port, [SessionOption]$SessionOption, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Disables CredSSP authentication on a computer.

`Disable-WSManCredSSP [-Role] <String> [<CommonParameters>]`
.PARAMETER Role
Specifies whether to disable CredSSP as a client or as a server. The acceptable values for this parameter are: Client and Server.
#>
function Disable-WSManCredSSP { param([String]$Role) }

<#
.SYNOPSIS
Disconnects the client from the WinRM service on a remote computer.

`Disconnect-WSMan [[-ComputerName] <String>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the computer against which to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, use localhost, or use a dot (.) to specify the local computer. The local computer is the default. When the remote computer is in a different domain from the user, you must use a fully qualified domain name must be used. You can pipe a value for this parameter to the cmdlet.
#>
function Disconnect-WSMan { param([String]$ComputerName) }

<#
.SYNOPSIS
Enables Credential Security Support Provider (CredSSP) authentication on a computer.

`Enable-WSManCredSSP [[-DelegateComputer] <String[]>] [-Force] [-Role] <String> [<CommonParameters>]`
.PARAMETER DelegateComputer
Specifies servers to which client credentials are delegated. The best practice is to use fully qualified domain names.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER Role
Specifies whether to enable CredSSP as a client or as a server. The acceptable values for this parameter are: Client and Server.
#>
function Enable-WSManCredSSP { param([String[]]$DelegateComputer, [switch]$Force, [String]$Role) }

<#
.SYNOPSIS
Gets the Credential Security Support Provider-related configuration for the client.

`Get-WSManCredSSP [<CommonParameters>]`
#>
function Get-WSManCredSSP { param() }

<#
.SYNOPSIS
Displays management information for a resource instance specified by a Resource URI.

`Get-WSManInstance [-ApplicationName <String>] [-ComputerName <String>] [-ConnectionURI <Uri>] [-Dialect <Uri>] [-Fragment <String>] [-OptionSet <Hashtable>] [-Port <Int32>] [-ResourceURI] <Uri> [-SelectorSet <Hashtable>] [-SessionOption <SessionOption>] [-UseSSL] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ApplicationName
Specifies the application name in the connection. The default value of the ApplicationName parameter is WSMAN. The complete identifier for the remote endpoint is in the following format:
.PARAMETER ComputerName
Specifies the computer against which to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, use localhost, or use a dot (.) to specify the local computer. The local computer is the default. When the remote computer is in a different domain from the user, you must use a fully qualified domain name must be used. You can pipe a value for this parameter to the cmdlet.
.PARAMETER ConnectionURI
Specifies the connection endpoint. The format of this string is as follows:
.PARAMETER Dialect
Specifies the dialect to use in the filter predicate. This can be any dialect that is supported by the remote service. The following aliases can be used for the dialect URI:
.PARAMETER Fragment
Specifies a section inside the instance that is to be updated or retrieved for the specified operation. For example, to get the status of a spooler service, specify the following:
.PARAMETER OptionSet
Specifies a set of switches to a service to modify or refine the nature of the request. These resemble switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. When the transport is HTTP, the default port is 80. When the transport is HTTPS, the default port is 443.
.PARAMETER ResourceURI
Specifies the URI of the resource class or instance. The URI identifies a specific type of resource, such as disks or processes, on a computer.
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. The SelectorSet parameter is used when more than one instance of the resource exists. The value of the SelectorSet parameter must be a hash table.
.PARAMETER SessionOption
Specifies extended options for the WS-Management session. Enter a SessionOption object that you create by using the New-WSManSessionOption cmdlet. For more information about the options that are available, type Get-Help New-WSManSessionOption.
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol is used to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, this cmdlet prompts you for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Get-WSManInstance { param([String]$ApplicationName, [String]$ComputerName, [Uri]$ConnectionURI, [Uri]$Dialect, [String]$Fragment, [Hashtable]$OptionSet, [Int32]$Port, [Uri]$ResourceURI, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [switch]$UseSSL, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Displays management information for a resource instance specified by a Resource URI.

`Get-WSManInstance [-ApplicationName <String>] [-BasePropertiesOnly] [-ComputerName <String>] [-ConnectionURI <Uri>] [-Dialect <Uri>] [-Enumerate] [-Filter <String>] [-OptionSet <Hashtable>] [-Port <Int32>] [-Associations] [-ResourceURI] <Uri> [-ReturnType <String>] [-SessionOption <SessionOption>] [-Shallow] [-UseSSL] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ApplicationName
Specifies the application name in the connection. The default value of the ApplicationName parameter is WSMAN. The complete identifier for the remote endpoint is in the following format:
.PARAMETER BasePropertiesOnly
Indicates that this cmdlet enumerates only the properties that are part of the base class that is specified by the ResourceURI parameter. This parameter has no effect if the Shallow parameter is specified.
.PARAMETER ComputerName
Specifies the computer against which to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, use localhost, or use a dot (.) to specify the local computer. The local computer is the default. When the remote computer is in a different domain from the user, you must use a fully qualified domain name must be used. You can pipe a value for this parameter to the cmdlet.
.PARAMETER ConnectionURI
Specifies the connection endpoint. The format of this string is as follows:
.PARAMETER Dialect
Specifies the dialect to use in the filter predicate. This can be any dialect that is supported by the remote service. The following aliases can be used for the dialect URI:
.PARAMETER Enumerate
Indicates that this cmdlet returns all of the instances of a management resource.
.PARAMETER Filter
Specifies the filter expression for the enumeration. If you specify this parameter, you must also specify Dialect.
.PARAMETER OptionSet
Specifies a set of switches to a service to modify or refine the nature of the request. These resemble switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. When the transport is HTTP, the default port is 80. When the transport is HTTPS, the default port is 443.
.PARAMETER Associations
Indicates that this cmdlet gets association instances, not associated instances. You can use this parameter only when the Dialect parameter has a value of Association.
.PARAMETER ResourceURI
Specifies the URI of the resource class or instance. The URI identifies a specific type of resource, such as disks or processes, on a computer.
.PARAMETER ReturnType
Specifies the type of data to be returned. The acceptable values for this parameter are:
.PARAMETER SessionOption
Specifies extended options for the WS-Management session. Enter a SessionOption object that you create by using the New-WSManSessionOption cmdlet. For more information about the options that are available, type Get-Help New-WSManSessionOption.
.PARAMETER Shallow
Indicates that this cmdlet returns only instances of the base class that is specified in the resource URI. If you do not specify this parameter, this cmdlet returns instances of the base class that is specified in the URI and in all its derived classes.
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol is used to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, this cmdlet prompts you for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Get-WSManInstance { param([String]$ApplicationName, [switch]$BasePropertiesOnly, [String]$ComputerName, [Uri]$ConnectionURI, [Uri]$Dialect, [switch]$Enumerate, [String]$Filter, [Hashtable]$OptionSet, [Int32]$Port, [switch]$Associations, [Uri]$ResourceURI, [String]$ReturnType, [SessionOption]$SessionOption, [switch]$Shallow, [switch]$UseSSL, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Invokes an action on the object that is specified by the Resource URI and by the selectors.

`Invoke-WSManAction [-Action] <String> [-ConnectionURI <Uri>] [-FilePath <String>] [-OptionSet <Hashtable>] [[-SelectorSet] <Hashtable>] [-SessionOption <SessionOption>] [-ValueSet <Hashtable>] [-ResourceURI] <Uri> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER Action
Specifies the method to run on the management object specified by the ResourceURI and selectors.
.PARAMETER ConnectionURI
Specifies the connection endpoint. The format of this string is:
.PARAMETER FilePath
Specifies the path of a file that is used to update a management resource. You specify the management resource by using the ResourceURI parameter and the SelectorSet parameter. For example, the following command uses the FilePath parameter:
.PARAMETER OptionSet
Passes a set of switches to a service to modify or refine the nature of the request. These are similar to switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. SelectorSet is used when more than one instance of the resource exists. The value of SelectorSet must be a hash table.
.PARAMETER SessionOption
Defines a set of extended options for the WS-Management session. Enter a SessionOption object that you create by using the New-WSManSessionOption cmdlet. For more information about the options that are available, see New-WSManSessionOption.
.PARAMETER ValueSet
Specifies a hash table that helps modify a management resource. You specify the management resource using the ResourceURI and SelectorSet parameters. The value of the ValueSet parameter must be a hash table.
.PARAMETER ResourceURI
Contains the Uniform Resource Identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as "User01", "Domain01\User01", or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, you will be prompted for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. Possible values are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Invoke-WSManAction { param([String]$Action, [Uri]$ConnectionURI, [String]$FilePath, [Hashtable]$OptionSet, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [Hashtable]$ValueSet, [Uri]$ResourceURI, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Invokes an action on the object that is specified by the Resource URI and by the selectors.

`Invoke-WSManAction [-Action] <String> [-ApplicationName <String>] [-ComputerName <String>] [-FilePath <String>] [-OptionSet <Hashtable>] [-Port <Int32>] [[-SelectorSet] <Hashtable>] [-SessionOption <SessionOption>] [-UseSSL] [-ValueSet <Hashtable>] [-ResourceURI] <Uri> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER Action
Specifies the method to run on the management object specified by the ResourceURI and selectors.
.PARAMETER ApplicationName
Specifies the application name in the connection. The default value of the ApplicationName parameter is WSMAN. The complete identifier for the remote endpoint is in the following format:
.PARAMETER ComputerName
Specifies the computer against which you want to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, use localhost, or use a dot (.) to specify the local computer. The local computer is the default. When the remote computer is in a different domain from the user, you must use a fully qualified domain name must be used. You can pipe a value for this parameter to the cmdlet.
.PARAMETER FilePath
Specifies the path of a file that is used to update a management resource. You specify the management resource by using the ResourceURI parameter and the SelectorSet parameter. For example, the following command uses the FilePath parameter:
.PARAMETER OptionSet
Passes a set of switches to a service to modify or refine the nature of the request. These are similar to switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. 
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. SelectorSet is used when more than one instance of the resource exists. The value of SelectorSet must be a hash table.
.PARAMETER SessionOption
Defines a set of extended options for the WS-Management session. Enter a SessionOption object that you create by using the New-WSManSessionOption cmdlet. For more information about the options that are available, see New-WSManSessionOption.
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol is used to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER ValueSet
Specifies a hash table that helps modify a management resource. You specify the management resource using the ResourceURI and SelectorSet parameters. The value of the ValueSet parameter must be a hash table.
.PARAMETER ResourceURI
Contains the Uniform Resource Identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as "User01", "Domain01\User01", or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, you will be prompted for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. Possible values are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Invoke-WSManAction { param([String]$Action, [String]$ApplicationName, [String]$ComputerName, [String]$FilePath, [Hashtable]$OptionSet, [Int32]$Port, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [switch]$UseSSL, [Hashtable]$ValueSet, [Uri]$ResourceURI, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Creates a new instance of a management resource.

`New-WSManInstance [-ApplicationName <String>] [-ComputerName <String>] [-FilePath <String>] [-OptionSet <Hashtable>] [-Port <Int32>] [-ResourceURI] <Uri> [-SelectorSet] <Hashtable> [-SessionOption <SessionOption>] [-UseSSL] [-ValueSet <Hashtable>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ApplicationName
Specifies the application name in the connection. The default value of the ApplicationName parameter is WSMAN. The complete identifier for the remote endpoint is in the following format:
.PARAMETER ComputerName
Specifies the computer against which you want to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, use localhost, or use a dot (.) to specify the local computer. The local computer is the default. When the remote computer is in a different domain from the user, you must use a fully qualified domain name must be used. You can pipe a value for this parameter to the cmdlet.
.PARAMETER FilePath
Specifies the path of a file that is used to create a management resource. You specify the management resource using the ResourceURI parameter and the SelectorSet parameter . For example, the following command uses the File parameter:
.PARAMETER OptionSet
Passes a set of switches to a service to modify or refine the nature of the request. These are similar to switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. When the transport is HTTP, the default port is 80. When the transport is HTTPS, the default port is 443.
.PARAMETER ResourceURI
Contains the Uniform Resource Identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. The SelectorSet parameter is used when more than one instance of the resource exists. The value of the SelectorSet parameter must be a hash table.
.PARAMETER SessionOption
Defines a set of extended options for the WS-Management session. Enter a SessionOption object that you create using the New-WSManSessionOption cmdlet. For more information about the options that are available, see New-WSManSessionOption.
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol should be used to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER ValueSet
Specifies a hash table that helps modify a management resource. You specify the management resource using the ResourceURI parameter and the SelectorSet parameter. The value of the ValueSet parameter must be a hash table.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as "User01", "Domain01\User01", or "User@Domain.com". Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, you will be prompted for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. Possible values are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function New-WSManInstance { param([String]$ApplicationName, [String]$ComputerName, [String]$FilePath, [Hashtable]$OptionSet, [Int32]$Port, [Uri]$ResourceURI, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [switch]$UseSSL, [Hashtable]$ValueSet, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Creates a new instance of a management resource.

`New-WSManInstance [-ConnectionURI <Uri>] [-FilePath <String>] [-OptionSet <Hashtable>] [-ResourceURI] <Uri> [-SelectorSet] <Hashtable> [-SessionOption <SessionOption>] [-ValueSet <Hashtable>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ConnectionURI
Specifies the connection endpoint. The format of this string is:
.PARAMETER FilePath
Specifies the path of a file that is used to create a management resource. You specify the management resource using the ResourceURI parameter and the SelectorSet parameter . For example, the following command uses the File parameter:
.PARAMETER OptionSet
Passes a set of switches to a service to modify or refine the nature of the request. These are similar to switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER ResourceURI
Contains the Uniform Resource Identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. The SelectorSet parameter is used when more than one instance of the resource exists. The value of the SelectorSet parameter must be a hash table.
.PARAMETER SessionOption
Defines a set of extended options for the WS-Management session. Enter a SessionOption object that you create using the New-WSManSessionOption cmdlet. For more information about the options that are available, see New-WSManSessionOption.
.PARAMETER ValueSet
Specifies a hash table that helps modify a management resource. You specify the management resource using the ResourceURI parameter and the SelectorSet parameter. The value of the ValueSet parameter must be a hash table.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as "User01", "Domain01\User01", or "User@Domain.com". Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, you will be prompted for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. Possible values are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function New-WSManInstance { param([Uri]$ConnectionURI, [String]$FilePath, [Hashtable]$OptionSet, [Uri]$ResourceURI, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [Hashtable]$ValueSet, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Creates session option hash table to use as input parameters for WS-Management cmdlets.

`New-WSManSessionOption [-ProxyAccessType <ProxyAccessType>] [-ProxyAuthentication <ProxyAuthentication>] [-ProxyCredential <PSCredential>] [-SkipCACheck] [-SkipCNCheck] [-SkipRevocationCheck] [-SPNPort <Int32>] [-OperationTimeout <Int32>] [-NoEncryption] [-UseUTF16] [<CommonParameters>]`
.PARAMETER ProxyAccessType
Specifies the mechanism by which the proxy server is located. The acceptable values for this parameter are:
.PARAMETER ProxyAuthentication
Specifies the authentication method to use at the proxy. The acceptable values for this parameter are:
.PARAMETER ProxyCredential
Specifies a user account that has permission to gain access through an intermediate Web proxy.
.PARAMETER SkipCACheck
Specifies that, when it connects over HTTPS, the client does not validate that the server certificate is signed by a trusted certification authority (CA). Use this option only when the remote computer is trusted by another method, for example, if the remote computer is part of a network that is physically secure and isolated or the remote computer is listed as a trusted host in the WS-Management configuration.
.PARAMETER SkipCNCheck
Specifies that the certificate common name (CN) of the server does not have to match the host name of the server. This is used only in remote operations using HTTPS. This option should only be used for trusted computers.
.PARAMETER SkipRevocationCheck
Indicates that the connection does not validate the revocation status on the server certificate.
.PARAMETER SPNPort
Specifies a port number to append to the connection Service Principal Name (SPN) of the remote server. An SPN is used when the authentication mechanism is Kerberos or Negotiate.
.PARAMETER OperationTimeout
Specifies the time-out, in milliseconds, for the WS-Management operation.
.PARAMETER NoEncryption
Indicates that the connection does not use encryption for remote operations over HTTP.
.PARAMETER UseUTF16
Indicates that the connection encodes the request in UTF16 format instead of UTF8 format. The default is UTF8 encoding.
#>
function New-WSManSessionOption { param([ProxyAccessType]$ProxyAccessType, [ProxyAuthentication]$ProxyAuthentication, [PSCredential]$ProxyCredential, [switch]$SkipCACheck, [switch]$SkipCNCheck, [switch]$SkipRevocationCheck, [Int32]$SPNPort, [Int32]$OperationTimeout, [switch]$NoEncryption, [switch]$UseUTF16) }

<#
.SYNOPSIS
Deletes a management resource instance.

`Remove-WSManInstance [-ApplicationName <String>] [-ComputerName <String>] [-OptionSet <Hashtable>] [-Port <Int32>] [-ResourceURI] <Uri> [-SelectorSet] <Hashtable> [-SessionOption <SessionOption>] [-UseSSL] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ApplicationName
Specifies the application name in the connection. The default value of the ApplicationName parameter is WSMAN. The complete identifier for the remote endpoint is in the following format:
.PARAMETER ComputerName
Specifies the computer against which to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, use localhost, or use a dot (.) to specify the local computer. The local computer is the default. When the remote computer is in a different domain from the user, you must use a fully qualified domain name must be used. You can pipe a value for this parameter to the cmdlet.
.PARAMETER OptionSet
Specifies a set of switches to a service to modify or refine the nature of the request. These resemble switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. When the transport is HTTP, the default port is 80. When the transport is HTTPS, the default port is 443.
.PARAMETER ResourceURI
Specifies the URI of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. The SelectorSet parameter is used when more than one instance of the resource exists. The value of SelectorSet must be a hash table.
.PARAMETER SessionOption
Specifies extended options for the WS-Management session. Enter a SessionOption object that you create by using the New-WSManSessionOption cmdlet. For more information about the options that are available, type Get-Help New-WSManSessionOption.
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol is used to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, this cmdlet prompts you for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Remove-WSManInstance { param([String]$ApplicationName, [String]$ComputerName, [Hashtable]$OptionSet, [Int32]$Port, [Uri]$ResourceURI, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [switch]$UseSSL, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Deletes a management resource instance.

`Remove-WSManInstance [-ConnectionURI <Uri>] [-OptionSet <Hashtable>] [-ResourceURI] <Uri> [-SelectorSet] <Hashtable> [-SessionOption <SessionOption>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ConnectionURI
Specifies the connection endpoint. The format of this string is as follows:
.PARAMETER OptionSet
Specifies a set of switches to a service to modify or refine the nature of the request. These resemble switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER ResourceURI
Specifies the URI of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. The SelectorSet parameter is used when more than one instance of the resource exists. The value of SelectorSet must be a hash table.
.PARAMETER SessionOption
Specifies extended options for the WS-Management session. Enter a SessionOption object that you create by using the New-WSManSessionOption cmdlet. For more information about the options that are available, type Get-Help New-WSManSessionOption.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, this cmdlet prompts you for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Remove-WSManInstance { param([Uri]$ConnectionURI, [Hashtable]$OptionSet, [Uri]$ResourceURI, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Modifies the management information that is related to a resource.

`Set-WSManInstance [-ApplicationName <String>] [-ComputerName <String>] [-Dialect <Uri>] [-FilePath <String>] [-Fragment <String>] [-OptionSet <Hashtable>] [-Port <Int32>] [-ResourceURI] <Uri> [[-SelectorSet] <Hashtable>] [-SessionOption <SessionOption>] [-UseSSL] [-ValueSet <Hashtable>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ApplicationName
Specifies the application name in the connection. The default value of the ApplicationName parameter is "WSMAN". The complete identifier for the remote endpoint is in the following format:
.PARAMETER ComputerName
Specifies the computer against which you want to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, localhost, or a dot (.) to specify the local computer. The local computer is the default.
.PARAMETER Dialect
Specifies the dialect to use in the filter predicate. This can be any dialect that is supported by the remote service. The following aliases can be used for the dialect URI:
.PARAMETER FilePath
Specifies the path of a file that is used to update a management resource. You specify the management resource by using the ResourceURI parameter and the SelectorSet parameter. For example, the following command uses the FilePath parameter:
.PARAMETER Fragment
Specifies a section inside the instance that is to be updated or retrieved for the specified operation. For example, to get the status of a spooler service, specify -Fragment Status.
.PARAMETER OptionSet
Passes a set of switches to a service to modify or refine the nature of the request. These are similar to switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. When the transport is HTTP, the default port is 80. When the transport is HTTPS, the default port is 443.
.PARAMETER ResourceURI
Contains the Uniform Resource Identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. The SelectorSet parameter is used when more than one instance of the resource exists. The value of the SelectorSet parameter must be a hash table. The following example shows how to enter a value for this parameter:
.PARAMETER SessionOption
Defines a set of extended options for the WS-Management session. Enter a SessionOption object that you create with the New-WSManSessionOption cmdlet. For more information about the options that are available, see New-WSManSessionOption.
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol should be used to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER ValueSet
Specifies a hash table that helps modify a management resource. You specify the management resource by using the ResourceURI parameter and the SelectorSet parameter. The value of the ValueSet parameter must be a hash table.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Alternatively, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, you will be prompted for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. Possible values are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Set-WSManInstance { param([String]$ApplicationName, [String]$ComputerName, [Uri]$Dialect, [String]$FilePath, [String]$Fragment, [Hashtable]$OptionSet, [Int32]$Port, [Uri]$ResourceURI, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [switch]$UseSSL, [Hashtable]$ValueSet, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Modifies the management information that is related to a resource.

`Set-WSManInstance [-ConnectionURI <Uri>] [-Dialect <Uri>] [-FilePath <String>] [-Fragment <String>] [-OptionSet <Hashtable>] [-ResourceURI] <Uri> [[-SelectorSet] <Hashtable>] [-SessionOption <SessionOption>] [-ValueSet <Hashtable>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ConnectionURI
Specifies the connection endpoint. The format of this string is:
.PARAMETER Dialect
Specifies the dialect to use in the filter predicate. This can be any dialect that is supported by the remote service. The following aliases can be used for the dialect URI:
.PARAMETER FilePath
Specifies the path of a file that is used to update a management resource. You specify the management resource by using the ResourceURI parameter and the SelectorSet parameter. For example, the following command uses the FilePath parameter:
.PARAMETER Fragment
Specifies a section inside the instance that is to be updated or retrieved for the specified operation. For example, to get the status of a spooler service, specify -Fragment Status.
.PARAMETER OptionSet
Passes a set of switches to a service to modify or refine the nature of the request. These are similar to switches used in command-line shells because they are service specific. Any number of options can be specified.
.PARAMETER ResourceURI
Contains the Uniform Resource Identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER SelectorSet
Specifies a set of value pairs that are used to select particular management resource instances. The SelectorSet parameter is used when more than one instance of the resource exists. The value of the SelectorSet parameter must be a hash table. The following example shows how to enter a value for this parameter:
.PARAMETER SessionOption
Defines a set of extended options for the WS-Management session. Enter a SessionOption object that you create with the New-WSManSessionOption cmdlet. For more information about the options that are available, see New-WSManSessionOption.
.PARAMETER ValueSet
Specifies a hash table that helps modify a management resource. You specify the management resource by using the ResourceURI parameter and the SelectorSet parameter. The value of the ValueSet parameter must be a hash table.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Alternatively, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, you will be prompted for a password.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. Possible values are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Set-WSManInstance { param([Uri]$ConnectionURI, [Uri]$Dialect, [String]$FilePath, [String]$Fragment, [Hashtable]$OptionSet, [Uri]$ResourceURI, [Hashtable]$SelectorSet, [SessionOption]$SessionOption, [Hashtable]$ValueSet, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Configures the local computer for remote management.

`Set-WSManQuickConfig [-UseSSL] [-Force] [-SkipNetworkProfileCheck] [<CommonParameters>]`
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol is used to establish a connection to the remote computer. By default, SSL isn't used.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER SkipNetworkProfileCheck
Configures Windows client versions for remoting when the computer is on a public network. This parameter enables a firewall rule for public networks that allows remote access only from computers in the same local subnet.
#>
function Set-WSManQuickConfig { param([switch]$UseSSL, [switch]$Force, [switch]$SkipNetworkProfileCheck) }

<#
.SYNOPSIS
Tests whether the WinRM service is running on a local or remote computer.

`Test-WSMan [[-ComputerName] <String>] [-Authentication <AuthenticationMechanism>] [-Port <Int32>] [-UseSSL] [-ApplicationName <String>] [-Credential <PSCredential>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the computer against which to run the management operation. The value can be a fully qualified domain name, a NetBIOS name, or an IP address. Use the local computer name, use localhost, or use a dot (.) to specify the local computer. The local computer is the default. When the remote computer is in a different domain from the user, you must use a fully qualified domain name must be used. You can pipe a value for this parameter to the cmdlet.
.PARAMETER Authentication
Specifies the authentication mechanism to be used at the server. The acceptable values for this parameter are:
.PARAMETER Port
Specifies the port to use when the client connects to the WinRM service. When the transport is HTTP, the default port is 80. When the transport is HTTPS, the default port is 443.
.PARAMETER UseSSL
Specifies that the Secure Sockets Layer (SSL) protocol is used to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER ApplicationName
Specifies the application name in the connection. The default value of the ApplicationName parameter is WSMAN. The complete identifier for the remote endpoint is in the following format:
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user. Type a user name, such as User01, Domain01\User01, or User@Domain.com. Or, enter a PSCredential object, such as one returned by the Get-Credential cmdlet. When you type a user name, this cmdlet prompts you for a password.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Test-WSMan { param([String]$ComputerName, [AuthenticationMechanism]$Authentication, [Int32]$Port, [switch]$UseSSL, [String]$ApplicationName, [PSCredential]$Credential, [String]$CertificateThumbprint) }

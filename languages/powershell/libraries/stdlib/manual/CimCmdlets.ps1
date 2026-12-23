<#
.SYNOPSIS
Retrieves the CIM instances that are connected to a specific CIM instance by an association.

`Get-CimAssociatedInstance [[-Association] <String>] [-ResultClassName <String>] [-InputObject] <CimInstance> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-ResourceUri <Uri>] [-ComputerName <String[]>] [-KeyOnly] [<CommonParameters>]`
.PARAMETER Association
Specifies the name of the association class. If you don't specify this parameter, the cmdlet returns all existing association objects of any type.
.PARAMETER ResultClassName
Specifies the class name of the associated instances. A CIM instance can be associated with one or more CIM instances. All associated CIM instances are returned if you don't specify the result class name.
.PARAMETER InputObject
Specifies the input to this cmdlet. You can use this parameter, or you can pipe the input to this cmdlet.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN) or a NetBIOS name.
.PARAMETER KeyOnly
Returns objects with only key properties populated. This reduces the amount of data that's transferred over the network.
#>
function Get-CimAssociatedInstance { param([String]$Association, [String]$ResultClassName, [CimInstance]$InputObject, [String]$Namespace, [UInt32]$OperationTimeoutSec, [Uri]$ResourceUri, [String[]]$ComputerName, [switch]$KeyOnly) }

<#
.SYNOPSIS
Retrieves the CIM instances that are connected to a specific CIM instance by an association.

`Get-CimAssociatedInstance [[-Association] <String>] [-ResultClassName <String>] [-InputObject] <CimInstance> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-ResourceUri <Uri>] -CimSession <CimSession[]> [-KeyOnly] [<CommonParameters>]`
.PARAMETER Association
Specifies the name of the association class. If you don't specify this parameter, the cmdlet returns all existing association objects of any type.
.PARAMETER ResultClassName
Specifies the class name of the associated instances. A CIM instance can be associated with one or more CIM instances. All associated CIM instances are returned if you don't specify the result class name.
.PARAMETER InputObject
Specifies the input to this cmdlet. You can use this parameter, or you can pipe the input to this cmdlet.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as New-CimSession or Get-CimSession. For more information, see about_CimSession.
.PARAMETER KeyOnly
Returns objects with only key properties populated. This reduces the amount of data that's transferred over the network.
#>
function Get-CimAssociatedInstance { param([String]$Association, [String]$ResultClassName, [CimInstance]$InputObject, [String]$Namespace, [UInt32]$OperationTimeoutSec, [Uri]$ResourceUri, [CimSession[]]$CimSession, [switch]$KeyOnly) }

<#
.SYNOPSIS
Gets a list of CIM classes in a specific namespace.

`Get-CimClass [[-ClassName] <string>] [[-Namespace] <string>] [-Amended] [-OperationTimeoutSec <uint>] [-ComputerName <string[]>] [-MethodName <string>] [-PropertyName <string>] [-QualifierName <string>] [<CommonParameters>]`
.PARAMETER ClassName
Specifies the name of the CIM class for which to perform the operation. You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER Namespace
Specifies the namespace for CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER Amended
Indicates that objects returned from the CIM query should contain amended information. Typically, amended information is localizable information, such as object and property descriptions that are attached to the CIM object. This is useful for translating numeric values to human-readable values.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER ComputerName
Specifies the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN) a NetBIOS name, or an IP address.
.PARAMETER MethodName
Finds the classes that have a method matching this name. You can use wildcard characters with this parameter.
.PARAMETER PropertyName
Finds the classes which have a property matching this name. You can use wildcard characters with this parameter.
.PARAMETER QualifierName
Filters the classes by class level qualifier name. You can use wildcard characters with this parameter.
#>
function Get-CimClass { param([string]$ClassName, [string]$Namespace, [switch]$Amended, [uint]$OperationTimeoutSec, [string[]]$ComputerName, [string]$MethodName, [string]$PropertyName, [string]$QualifierName) }

<#
.SYNOPSIS
Gets a list of CIM classes in a specific namespace.

`Get-CimClass [[-ClassName] <string>] [[-Namespace] <string>] -CimSession <CimSession[]> [-Amended] [-OperationTimeoutSec <uint>] [-MethodName <string>] [-PropertyName <string>] [-QualifierName <string>] [<CommonParameters>]`
.PARAMETER ClassName
Specifies the name of the CIM class for which to perform the operation. You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER Namespace
Specifies the namespace for CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER CimSession
Runs the cmdlet in a remote session or on a remote computer. Enter a computer name or a session object, such as the output of a New-CimSession or Get-CimSession cmdlet. The default is the current session on the local computer.
.PARAMETER Amended
Indicates that objects returned from the CIM query should contain amended information. Typically, amended information is localizable information, such as object and property descriptions that are attached to the CIM object. This is useful for translating numeric values to human-readable values.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER MethodName
Finds the classes that have a method matching this name. You can use wildcard characters with this parameter.
.PARAMETER PropertyName
Finds the classes which have a property matching this name. You can use wildcard characters with this parameter.
.PARAMETER QualifierName
Filters the classes by class level qualifier name. You can use wildcard characters with this parameter.
#>
function Get-CimClass { param([string]$ClassName, [string]$Namespace, [CimSession[]]$CimSession, [switch]$Amended, [uint]$OperationTimeoutSec, [string]$MethodName, [string]$PropertyName, [string]$QualifierName) }

<#
.SYNOPSIS
Gets the CIM instances of a class from a CIM server.

`Get-CimInstance [-ClassName] <String> [-ComputerName <String[]>] [-KeyOnly] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-QueryDialect <String>] [-Shallow] [-Filter <String>] [-Property <String[]>] [<CommonParameters>]`
.PARAMETER ClassName
Specifies the name of the CIM class for which to retrieve the CIM instances. You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER ComputerName
Specifies computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address. If you do not specify this parameter, the cmdlet performs the operation on the local computer using Component Object Model (COM).
.PARAMETER KeyOnly
Indicates that only objects with key properties populated are returned. Specifying the KeyOnly parameter reduces the amount of data transferred over the network.
.PARAMETER Namespace
Specifies the namespace of CIM class.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER Shallow
Indicates that the instances of a class are returned without including the instances of any child classes. By default, the cmdlet returns the instances of a class and its child classes.
.PARAMETER Filter
Specifies a where clause to use as a filter. Specify the clause in either the WQL or the CQL query language. Do not include the WHERE keyword in the value of the parameter.
.PARAMETER Property
Specifies a set of instance properties to retrieve. Use this parameter when you need to reduce the size of the object returned, either in memory or over the network. The object returned also contains the key properties even if you have not listed them using the Property parameter. Other properties of the class are present but they are not populated.
#>
function Get-CimInstance { param([String]$ClassName, [String[]]$ComputerName, [switch]$KeyOnly, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String]$QueryDialect, [switch]$Shallow, [String]$Filter, [String[]]$Property) }

<#
.SYNOPSIS
Gets the CIM instances of a class from a CIM server.

`Get-CimInstance -CimSession <CimSession[]> -ResourceUri <Uri> [-KeyOnly] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-Shallow] [-Filter <String>] [-Property <String[]>] [<CommonParameters>]`
.PARAMETER CimSession
Specifies the CIM session to use for this cmdlet. Enter a variable that contains the CIM session or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER KeyOnly
Indicates that only objects with key properties populated are returned. Specifying the KeyOnly parameter reduces the amount of data transferred over the network.
.PARAMETER Namespace
Specifies the namespace of CIM class.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER Shallow
Indicates that the instances of a class are returned without including the instances of any child classes. By default, the cmdlet returns the instances of a class and its child classes.
.PARAMETER Filter
Specifies a where clause to use as a filter. Specify the clause in either the WQL or the CQL query language. Do not include the WHERE keyword in the value of the parameter.
.PARAMETER Property
Specifies a set of instance properties to retrieve. Use this parameter when you need to reduce the size of the object returned, either in memory or over the network. The object returned also contains the key properties even if you have not listed them using the Property parameter. Other properties of the class are present but they are not populated.
#>
function Get-CimInstance { param([CimSession[]]$CimSession, [Uri]$ResourceUri, [switch]$KeyOnly, [String]$Namespace, [UInt32]$OperationTimeoutSec, [switch]$Shallow, [String]$Filter, [String[]]$Property) }

<#
.SYNOPSIS
Gets the CIM instances of a class from a CIM server.

`Get-CimInstance -CimSession <CimSession[]> [-ResourceUri <Uri>] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] -Query <String> [-QueryDialect <String>] [-Shallow] [<CommonParameters>]`
.PARAMETER CimSession
Specifies the CIM session to use for this cmdlet. Enter a variable that contains the CIM session or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER Namespace
Specifies the namespace of CIM class.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER Query
Specifies a query to run on the CIM server. If the value specified contains double quotes ", single quotes ', or a backslash \, you must escape those characters by prefixing them with the backslash character. If the value specified uses the WQL LIKE operator, then you must escape the following characters by enclosing them in square brackets []: percent %, underscore _, or opening square bracket [.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER Shallow
Indicates that the instances of a class are returned without including the instances of any child classes. By default, the cmdlet returns the instances of a class and its child classes.
#>
function Get-CimInstance { param([CimSession[]]$CimSession, [Uri]$ResourceUri, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String]$Query, [String]$QueryDialect, [switch]$Shallow) }

<#
.SYNOPSIS
Gets the CIM instances of a class from a CIM server.

`Get-CimInstance -CimSession <CimSession[]> [-ClassName] <String> [-KeyOnly] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-QueryDialect <String>] [-Shallow] [-Filter <String>] [-Property <String[]>] [<CommonParameters>]`
.PARAMETER CimSession
Specifies the CIM session to use for this cmdlet. Enter a variable that contains the CIM session or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER ClassName
Specifies the name of the CIM class for which to retrieve the CIM instances. You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER KeyOnly
Indicates that only objects with key properties populated are returned. Specifying the KeyOnly parameter reduces the amount of data transferred over the network.
.PARAMETER Namespace
Specifies the namespace of CIM class.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER Shallow
Indicates that the instances of a class are returned without including the instances of any child classes. By default, the cmdlet returns the instances of a class and its child classes.
.PARAMETER Filter
Specifies a where clause to use as a filter. Specify the clause in either the WQL or the CQL query language. Do not include the WHERE keyword in the value of the parameter.
.PARAMETER Property
Specifies a set of instance properties to retrieve. Use this parameter when you need to reduce the size of the object returned, either in memory or over the network. The object returned also contains the key properties even if you have not listed them using the Property parameter. Other properties of the class are present but they are not populated.
#>
function Get-CimInstance { param([CimSession[]]$CimSession, [String]$ClassName, [switch]$KeyOnly, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String]$QueryDialect, [switch]$Shallow, [String]$Filter, [String[]]$Property) }

<#
.SYNOPSIS
Gets the CIM instances of a class from a CIM server.

`Get-CimInstance -CimSession <CimSession[]> [-ResourceUri <Uri>] [-OperationTimeoutSec <UInt32>] [-InputObject] <CimInstance> [<CommonParameters>]`
.PARAMETER CimSession
Specifies the CIM session to use for this cmdlet. Enter a variable that contains the CIM session or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER InputObject
Specifies a CIM instance object to use as input.
#>
function Get-CimInstance { param([CimSession[]]$CimSession, [Uri]$ResourceUri, [UInt32]$OperationTimeoutSec, [CimInstance]$InputObject) }

<#
.SYNOPSIS
Gets the CIM instances of a class from a CIM server.

`Get-CimInstance [-ResourceUri <Uri>] [-ComputerName <String[]>] [-OperationTimeoutSec <UInt32>] [-InputObject] <CimInstance> [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER ComputerName
Specifies computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address. If you do not specify this parameter, the cmdlet performs the operation on the local computer using Component Object Model (COM).
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER InputObject
Specifies a CIM instance object to use as input.
#>
function Get-CimInstance { param([Uri]$ResourceUri, [String[]]$ComputerName, [UInt32]$OperationTimeoutSec, [CimInstance]$InputObject) }

<#
.SYNOPSIS
Gets the CIM instances of a class from a CIM server.

`Get-CimInstance -ResourceUri <Uri> [-ComputerName <String[]>] [-KeyOnly] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-Shallow] [-Filter <String>] [-Property <String[]>] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER ComputerName
Specifies computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address. If you do not specify this parameter, the cmdlet performs the operation on the local computer using Component Object Model (COM).
.PARAMETER KeyOnly
Indicates that only objects with key properties populated are returned. Specifying the KeyOnly parameter reduces the amount of data transferred over the network.
.PARAMETER Namespace
Specifies the namespace of CIM class.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER Shallow
Indicates that the instances of a class are returned without including the instances of any child classes. By default, the cmdlet returns the instances of a class and its child classes.
.PARAMETER Filter
Specifies a where clause to use as a filter. Specify the clause in either the WQL or the CQL query language. Do not include the WHERE keyword in the value of the parameter.
.PARAMETER Property
Specifies a set of instance properties to retrieve. Use this parameter when you need to reduce the size of the object returned, either in memory or over the network. The object returned also contains the key properties even if you have not listed them using the Property parameter. Other properties of the class are present but they are not populated.
#>
function Get-CimInstance { param([Uri]$ResourceUri, [String[]]$ComputerName, [switch]$KeyOnly, [String]$Namespace, [UInt32]$OperationTimeoutSec, [switch]$Shallow, [String]$Filter, [String[]]$Property) }

<#
.SYNOPSIS
Gets the CIM instances of a class from a CIM server.

`Get-CimInstance [-ResourceUri <Uri>] [-ComputerName <String[]>] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] -Query <String> [-QueryDialect <String>] [-Shallow] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER ComputerName
Specifies computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address. If you do not specify this parameter, the cmdlet performs the operation on the local computer using Component Object Model (COM).
.PARAMETER Namespace
Specifies the namespace of CIM class.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER Query
Specifies a query to run on the CIM server. If the value specified contains double quotes ", single quotes ', or a backslash \, you must escape those characters by prefixing them with the backslash character. If the value specified uses the WQL LIKE operator, then you must escape the following characters by enclosing them in square brackets []: percent %, underscore _, or opening square bracket [.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER Shallow
Indicates that the instances of a class are returned without including the instances of any child classes. By default, the cmdlet returns the instances of a class and its child classes.
#>
function Get-CimInstance { param([Uri]$ResourceUri, [String[]]$ComputerName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String]$Query, [String]$QueryDialect, [switch]$Shallow) }

<#
.SYNOPSIS
Gets the CIM session objects from the current session.

`Get-CimSession [[-ComputerName] <String[]>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the name of the computer to get CIM sessions connected to. Wildcard characters are permitted.
#>
function Get-CimSession { param([String[]]$ComputerName) }

<#
.SYNOPSIS
Gets the CIM session objects from the current session.

`Get-CimSession [-Id] <UInt32[]> [<CommonParameters>]`
.PARAMETER Id
Specifies the identifier of the CIM session to get. For multiple IDs, use commas to separate the IDs or use the range operator (..) to specify a range of IDs. An Id is an integer that uniquely identifies the CIM session within the current PowerShell session.
#>
function Get-CimSession { param([UInt32[]]$Id) }

<#
.SYNOPSIS
Gets the CIM session objects from the current session.

`Get-CimSession -InstanceId <Guid[]> [<CommonParameters>]`
.PARAMETER InstanceId
Specifies the instance IDs of the CIM session to get.
#>
function Get-CimSession { param([Guid[]]$InstanceId) }

<#
.SYNOPSIS
Gets the CIM session objects from the current session.

`Get-CimSession -Name <String[]> [<CommonParameters>]`
.PARAMETER Name
Gets one or more CIM sessions which contain the specified friendly names. Wildcard characters are permitted.
#>
function Get-CimSession { param([String[]]$Name) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod [-ClassName] <String> [-ComputerName <String[]>] [[-Arguments] <IDictionary>] [-MethodName] <String> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ClassName
Specifies the name of the CIM class for which to perform the operation. This parameter is only used for static methods. You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([String]$ClassName, [String[]]$ComputerName, [IDictionary]$Arguments, [String]$MethodName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod [-ClassName] <String> -CimSession <CimSession[]> [[-Arguments] <IDictionary>] [-MethodName] <String> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ClassName
Specifies the name of the CIM class for which to perform the operation. This parameter is only used for static methods. You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([String]$ClassName, [CimSession[]]$CimSession, [IDictionary]$Arguments, [String]$MethodName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod -ResourceUri <Uri> [-ComputerName <String[]>] [[-Arguments] <IDictionary>] [-MethodName] <String> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([Uri]$ResourceUri, [String[]]$ComputerName, [IDictionary]$Arguments, [String]$MethodName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod [-ResourceUri <Uri>] [-InputObject] <CimInstance> -CimSession <CimSession[]> [[-Arguments] <IDictionary>] [-MethodName] <String> [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER InputObject
Specifies a CIM instance object to use as input to invoke a method. This parameter can only be used to invoke instance methods. To invoke class static methods, use the Class parameter or the CimClass parameter.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([Uri]$ResourceUri, [CimInstance]$InputObject, [CimSession[]]$CimSession, [IDictionary]$Arguments, [String]$MethodName, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod [-ResourceUri <Uri>] [-InputObject] <CimInstance> [-ComputerName <String[]>] [[-Arguments] <IDictionary>] [-MethodName] <String> [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER InputObject
Specifies a CIM instance object to use as input to invoke a method. This parameter can only be used to invoke instance methods. To invoke class static methods, use the Class parameter or the CimClass parameter.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([Uri]$ResourceUri, [CimInstance]$InputObject, [String[]]$ComputerName, [IDictionary]$Arguments, [String]$MethodName, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod -ResourceUri <Uri> -CimSession <CimSession[]> [[-Arguments] <IDictionary>] [-MethodName] <String> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([Uri]$ResourceUri, [CimSession[]]$CimSession, [IDictionary]$Arguments, [String]$MethodName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod [-CimClass] <CimClass> [-ComputerName <String[]>] [[-Arguments] <IDictionary>] [-MethodName] <String> [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimClass
Specifies a CIM class object that represents a CIM class definition on the server. Use this parameter when invoking a static method of a class.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([CimClass]$CimClass, [String[]]$ComputerName, [IDictionary]$Arguments, [String]$MethodName, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod [-CimClass] <CimClass> -CimSession <CimSession[]> [[-Arguments] <IDictionary>] [-MethodName] <String> [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimClass
Specifies a CIM class object that represents a CIM class definition on the server. Use this parameter when invoking a static method of a class.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([CimClass]$CimClass, [CimSession[]]$CimSession, [IDictionary]$Arguments, [String]$MethodName, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod -Query <String> [-QueryDialect <String>] [-ComputerName <String[]>] [[-Arguments] <IDictionary>] [-MethodName] <String> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Query
Specifies a query to run on the CIM server. A method is invoked on the instances received as a result of the query. You can specify the query dialect using the QueryDialect parameter.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([String]$Query, [String]$QueryDialect, [String[]]$ComputerName, [IDictionary]$Arguments, [String]$MethodName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Invokes a method of a CIM class.

`Invoke-CimMethod -Query <String> [-QueryDialect <String>] -CimSession <CimSession[]> [[-Arguments] <IDictionary>] [-MethodName] <String> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Query
Specifies a query to run on the CIM server. A method is invoked on the instances received as a result of the query. You can specify the query dialect using the QueryDialect parameter.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER Arguments
Specifies the parameters to pass to the called method. Specify the values for this parameter as name-value pairs, stored in a hash table. The order of the values entered isn't important.
.PARAMETER MethodName
Specifies the name of the CIM method to invoke. This parameter is mandatory and cannot be null or empty. To invoke static method of a CIM class use the ClassName or the CimClass parameter.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-CimMethod { param([String]$Query, [String]$QueryDialect, [CimSession[]]$CimSession, [IDictionary]$Arguments, [String]$MethodName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a CIM instance.

`New-CimInstance [-ClassName] <String> [-Key <String[]>] [[-Property] <IDictionary>] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-ComputerName <String[]>] [-ClientOnly] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ClassName
Specifies the name of the CIM class of which the operation creates an instance. NOTE: You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER Key
Specifies the properties that are used as keys. CimSession and ComputerName cannot be used when Key is specified.
.PARAMETER Property
Specifies the properties of the CIM instance using a hash table (name-value pairs).
.PARAMETER Namespace
Specifies the namespace of the class for the new instance. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the CIM server. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server. If the OperationTimeoutSec parameter is set to a value less than the robust connection retry timeout of 3 minutes, network failures that last more than the value of the OperationTimeoutSec parameter are not recoverable, because the operation on the server times out before the client can reconnect.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER ClientOnly
Indicates that the instance is only created in PowerShell without going to the CIM server. You can use this parameter to create an in-memory CIM instance for use in subsequent PowerShell operations.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-CimInstance { param([String]$ClassName, [String[]]$Key, [IDictionary]$Property, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String[]]$ComputerName, [switch]$ClientOnly, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a CIM instance.

`New-CimInstance [-ClassName] <String> [-Key <String[]>] [[-Property] <IDictionary>] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] -CimSession <CimSession[]> [-ClientOnly] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ClassName
Specifies the name of the CIM class of which the operation creates an instance. NOTE: You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER Key
Specifies the properties that are used as keys. CimSession and ComputerName cannot be used when Key is specified.
.PARAMETER Property
Specifies the properties of the CIM instance using a hash table (name-value pairs).
.PARAMETER Namespace
Specifies the namespace of the class for the new instance. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the CIM server. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server. If the OperationTimeoutSec parameter is set to a value less than the robust connection retry timeout of 3 minutes, network failures that last more than the value of the OperationTimeoutSec parameter are not recoverable, because the operation on the server times out before the client can reconnect.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER ClientOnly
Indicates that the instance is only created in PowerShell without going to the CIM server. You can use this parameter to create an in-memory CIM instance for use in subsequent PowerShell operations.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-CimInstance { param([String]$ClassName, [String[]]$Key, [IDictionary]$Property, [String]$Namespace, [UInt32]$OperationTimeoutSec, [CimSession[]]$CimSession, [switch]$ClientOnly, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a CIM instance.

`New-CimInstance -ResourceUri <Uri> [-Key <String[]>] [[-Property] <IDictionary>] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] -CimSession <CimSession[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER Key
Specifies the properties that are used as keys. CimSession and ComputerName cannot be used when Key is specified.
.PARAMETER Property
Specifies the properties of the CIM instance using a hash table (name-value pairs).
.PARAMETER Namespace
Specifies the namespace of the class for the new instance. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the CIM server. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server. If the OperationTimeoutSec parameter is set to a value less than the robust connection retry timeout of 3 minutes, network failures that last more than the value of the OperationTimeoutSec parameter are not recoverable, because the operation on the server times out before the client can reconnect.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-CimInstance { param([Uri]$ResourceUri, [String[]]$Key, [IDictionary]$Property, [String]$Namespace, [UInt32]$OperationTimeoutSec, [CimSession[]]$CimSession, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a CIM instance.

`New-CimInstance -ResourceUri <Uri> [-Key <String[]>] [[-Property] <IDictionary>] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-ComputerName <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER Key
Specifies the properties that are used as keys. CimSession and ComputerName cannot be used when Key is specified.
.PARAMETER Property
Specifies the properties of the CIM instance using a hash table (name-value pairs).
.PARAMETER Namespace
Specifies the namespace of the class for the new instance. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the CIM server. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server. If the OperationTimeoutSec parameter is set to a value less than the robust connection retry timeout of 3 minutes, network failures that last more than the value of the OperationTimeoutSec parameter are not recoverable, because the operation on the server times out before the client can reconnect.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-CimInstance { param([Uri]$ResourceUri, [String[]]$Key, [IDictionary]$Property, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String[]]$ComputerName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a CIM instance.

`New-CimInstance [-CimClass] <CimClass> [[-Property] <IDictionary>] [-OperationTimeoutSec <UInt32>] -CimSession <CimSession[]> [-ClientOnly] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimClass
Specifies a CIM class object that represents the type of the instance. Use the Get-CimClass cmdlet to retrieve the class declaration from a computer. Using this parameter results in better client side schema validations.
.PARAMETER Property
Specifies the properties of the CIM instance using a hash table (name-value pairs).
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the CIM server. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server. If the OperationTimeoutSec parameter is set to a value less than the robust connection retry timeout of 3 minutes, network failures that last more than the value of the OperationTimeoutSec parameter are not recoverable, because the operation on the server times out before the client can reconnect.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER ClientOnly
Indicates that the instance is only created in PowerShell without going to the CIM server. You can use this parameter to create an in-memory CIM instance for use in subsequent PowerShell operations.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-CimInstance { param([CimClass]$CimClass, [IDictionary]$Property, [UInt32]$OperationTimeoutSec, [CimSession[]]$CimSession, [switch]$ClientOnly, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a CIM instance.

`New-CimInstance [-CimClass] <CimClass> [[-Property] <IDictionary>] [-OperationTimeoutSec <UInt32>] [-ComputerName <String[]>] [-ClientOnly] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimClass
Specifies a CIM class object that represents the type of the instance. Use the Get-CimClass cmdlet to retrieve the class declaration from a computer. Using this parameter results in better client side schema validations.
.PARAMETER Property
Specifies the properties of the CIM instance using a hash table (name-value pairs).
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the CIM server. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server. If the OperationTimeoutSec parameter is set to a value less than the robust connection retry timeout of 3 minutes, network failures that last more than the value of the OperationTimeoutSec parameter are not recoverable, because the operation on the server times out before the client can reconnect.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER ClientOnly
Indicates that the instance is only created in PowerShell without going to the CIM server. You can use this parameter to create an in-memory CIM instance for use in subsequent PowerShell operations.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-CimInstance { param([CimClass]$CimClass, [IDictionary]$Property, [UInt32]$OperationTimeoutSec, [String[]]$ComputerName, [switch]$ClientOnly, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a CIM session.

`New-CimSession [-Authentication <PasswordAuthenticationMechanism>] [[-Credential] <PSCredential>] [[-ComputerName] <String[]>] [-Name <String>] [-OperationTimeoutSec <UInt32>] [-SkipTestConnection] [-Port <UInt32>] [-SessionOption <CimSessionOptions>] [<CommonParameters>]`
.PARAMETER Authentication
Specifies the authentication type used for the user's credentials. The acceptable values for this parameter are:
.PARAMETER Credential
Specifies a user account that has permission to perform this action. If Credential is not specified, the current user account is used.
.PARAMETER ComputerName
Specifies the name of the computer to which to create the CIM session. Specify either a single computer name, or multiple computer names separated by a comma.
.PARAMETER Name
Specifies a friendly name for the CIM session.
.PARAMETER OperationTimeoutSec
Duration for which the cmdlet waits for a response from the server.
.PARAMETER SkipTestConnection
By default, the New-CimSession cmdlet establishes a connection with a remote WS-Management endpoint for two reasons: to verify that the remote server is listening on the port number that is specified using the Port parameter, and to verify the specified account credentials. The verification is accomplished using a standard WS-Identity operation. You can add the SkipTestConnection switch parameter if the remote WS-Management endpoint cannot use WS-Identify, or to reduce some data transmission time.
.PARAMETER Port
Specifies the network port on the remote computer that is used for this connection. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985 (the WinRM port for HTTP) and 5986 (the WinRM port for HTTPS).
.PARAMETER SessionOption
Sets advanced options for the new CIM session. Enter the name of a CimSessionOption object created using the New-CimSessionOption cmdlet.
#>
function New-CimSession { param([PasswordAuthenticationMechanism]$Authentication, [PSCredential]$Credential, [String[]]$ComputerName, [String]$Name, [UInt32]$OperationTimeoutSec, [switch]$SkipTestConnection, [UInt32]$Port, [CimSessionOptions]$SessionOption) }

<#
.SYNOPSIS
Creates a CIM session.

`New-CimSession [-CertificateThumbprint <String>] [[-ComputerName] <String[]>] [-Name <String>] [-OperationTimeoutSec <UInt32>] [-SkipTestConnection] [-Port <UInt32>] [-SessionOption <CimSessionOptions>] [<CommonParameters>]`
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X.509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
.PARAMETER ComputerName
Specifies the name of the computer to which to create the CIM session. Specify either a single computer name, or multiple computer names separated by a comma.
.PARAMETER Name
Specifies a friendly name for the CIM session.
.PARAMETER OperationTimeoutSec
Duration for which the cmdlet waits for a response from the server.
.PARAMETER SkipTestConnection
By default, the New-CimSession cmdlet establishes a connection with a remote WS-Management endpoint for two reasons: to verify that the remote server is listening on the port number that is specified using the Port parameter, and to verify the specified account credentials. The verification is accomplished using a standard WS-Identity operation. You can add the SkipTestConnection switch parameter if the remote WS-Management endpoint cannot use WS-Identify, or to reduce some data transmission time.
.PARAMETER Port
Specifies the network port on the remote computer that is used for this connection. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985 (the WinRM port for HTTP) and 5986 (the WinRM port for HTTPS).
.PARAMETER SessionOption
Sets advanced options for the new CIM session. Enter the name of a CimSessionOption object created using the New-CimSessionOption cmdlet.
#>
function New-CimSession { param([String]$CertificateThumbprint, [String[]]$ComputerName, [String]$Name, [UInt32]$OperationTimeoutSec, [switch]$SkipTestConnection, [UInt32]$Port, [CimSessionOptions]$SessionOption) }

<#
.SYNOPSIS
Specifies advanced options for the New-CimSession cmdlet.

`New-CimSessionOption [-Protocol] <ProtocolType> [-UICulture <CultureInfo>] [-Culture <CultureInfo>] [<CommonParameters>]`
.PARAMETER Protocol
Specifies the protocol to use. The acceptable values for this parameter are: Dcom, Default, or Wsman.
.PARAMETER UICulture
Specifies the user interface culture to use for the CIM session. Specify the value for this parameter using one of the following formats:
.PARAMETER Culture
Specifies the user interface culture to use for the CIM session. Specify the value for this parameter using one of the following formats:
#>
function New-CimSessionOption { param([ProtocolType]$Protocol, [CultureInfo]$UICulture, [CultureInfo]$Culture) }

<#
.SYNOPSIS
Specifies advanced options for the New-CimSession cmdlet.

`New-CimSessionOption [-NoEncryption] [-SkipCACheck] [-SkipCNCheck] [-SkipRevocationCheck] [-EncodePortInServicePrincipalName] [-Encoding <PacketEncoding>] [-HttpPrefix <Uri>] [-MaxEnvelopeSizeKB <UInt32>] [-ProxyAuthentication <PasswordAuthenticationMechanism>] [-ProxyCertificateThumbprint <String>] [-ProxyCredential <PSCredential>] [-ProxyType <ProxyType>] [-UseSsl] [-UICulture <CultureInfo>] [-Culture <CultureInfo>] [<CommonParameters>]`
.PARAMETER NoEncryption
Specifies that data encryption is turned off.
.PARAMETER SkipCACheck
Indicates that when connecting over HTTPS, the client does not validate that the server certificate is signed by a trusted certification authority (CA).
.PARAMETER SkipCNCheck
Indicates that the certificate common name (CN) of the server does not need to match the hostname of the server. Use this parameter for remote operations only with trusted computers that use the HTTPS protocol.
.PARAMETER SkipRevocationCheck
Indicates that the revocation check for server certificates is skipped. Use this parameter only for trusted computers.
.PARAMETER EncodePortInServicePrincipalName
Indicates that the Kerberos connection is connecting to a service whose service principal name (SPN) includes the service port number. This type of connection is not common.
.PARAMETER Encoding
Specifies the encoding used for the WsMan protocol. The acceptable values for this parameter are: Default, Utf8, or Utf16.
.PARAMETER HttpPrefix
Specifies the part of the HTTP URL after the computer name and port number. Changing this is not common. By default, the value of this parameter is /wsman.
.PARAMETER MaxEnvelopeSizeKB
Specifies the size limit of WsMan XML messages for either direction.
.PARAMETER ProxyAuthentication
Specifies the authentication method to use for proxy resolution. The acceptable values for this parameter are: Default, Digest, Negotiate, Basic, Kerberos, NtlmDomain, or CredSsp.
.PARAMETER ProxyCertificateThumbprint
Specifies the (x.509) digital public key certificate of a user account for proxy authentication. Enter the certificate thumbprint of the certificate. Certificates are used in client certificate-based authentication. They can only be mapped to local user accounts and they do not work with domain accounts.
.PARAMETER ProxyCredential
Specifies the credentials to use for proxy authentication. Enter one of the following:
.PARAMETER ProxyType
Specifies the host name resolution mechanism to use. The acceptable values for this parameter are: None, WinHttp, Auto, or InternetExplorer.
.PARAMETER UseSsl
Indicates that SSL should be used to establish a connection to the remote computer. By default, SSL is not used. WsMan encrypts all content that is transmitted over the network, even when using HTTP.
.PARAMETER UICulture
Specifies the user interface culture to use for the CIM session. Specify the value for this parameter using one of the following formats:
.PARAMETER Culture
Specifies the user interface culture to use for the CIM session. Specify the value for this parameter using one of the following formats:
#>
function New-CimSessionOption { param([switch]$NoEncryption, [switch]$SkipCACheck, [switch]$SkipCNCheck, [switch]$SkipRevocationCheck, [switch]$EncodePortInServicePrincipalName, [PacketEncoding]$Encoding, [Uri]$HttpPrefix, [UInt32]$MaxEnvelopeSizeKB, [PasswordAuthenticationMechanism]$ProxyAuthentication, [String]$ProxyCertificateThumbprint, [PSCredential]$ProxyCredential, [ProxyType]$ProxyType, [switch]$UseSsl, [CultureInfo]$UICulture, [CultureInfo]$Culture) }

<#
.SYNOPSIS
Specifies advanced options for the New-CimSession cmdlet.

`New-CimSessionOption [-Impersonation <ImpersonationType>] [-PacketIntegrity] [-PacketPrivacy] [-UICulture <CultureInfo>] [-Culture <CultureInfo>] [<CommonParameters>]`
.PARAMETER Impersonation
Creates a DCOM session to Windows Management Instrumentation (WMI) using impersonation.
.PARAMETER PacketIntegrity
Specifies that the DCOM session created to WMI uses the Component Object Model (COM) PacketIntegrity functionality. By default, all CIM sessions created using DCOM have the PacketIntegrity parameter set to True.
.PARAMETER PacketPrivacy
Creates a DCOM session to WMI using the COM PacketPrivacy. By default, all CIM sessions created using DCOM have the PacketPrivacy parameter set to true.
.PARAMETER UICulture
Specifies the user interface culture to use for the CIM session. Specify the value for this parameter using one of the following formats:
.PARAMETER Culture
Specifies the user interface culture to use for the CIM session. Specify the value for this parameter using one of the following formats:
#>
function New-CimSessionOption { param([ImpersonationType]$Impersonation, [switch]$PacketIntegrity, [switch]$PacketPrivacy, [CultureInfo]$UICulture, [CultureInfo]$Culture) }

<#
.SYNOPSIS
Subscribes to indications using a filter expression or a query expression.

`Register-CimIndicationEvent [-Namespace <String>] [-ClassName] <String> [-OperationTimeoutSec <UInt32>] [-ComputerName <String>] [[-SourceIdentifier] <String>] [[-Action] <ScriptBlock>] [-MessageData <PSObject>] [-SupportEvent] [-Forward] [-MaxTriggerCount <Int32>] [<CommonParameters>]`
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER ClassName
Specifies the indication class to which you are subscribing. You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER SourceIdentifier
Specifies a name for the subscription. The name that you specify must be unique in the current session. The default value is a GUID that PowerShell assigns. This value appears in the value of the SourceIdentifier property of the subscriber object and of all event objects associated with this subscription.
.PARAMETER Action
Specifies the commands that handle the events. The commands specified by this parameter run when an event is raised, instead of sending the event to the event queue. Enclose the commands in braces ({}) to create a scriptblock.
.PARAMETER MessageData
Specifies any additional data to associate with this event subscription. The value of this parameter appears in the MessageData property of all the events associated with this subscription.
.PARAMETER SupportEvent
Indicates that the event subscription is hidden. Use this parameter when the current subscription is part of a more complex event registration mechanism and it should not be discovered independently.
.PARAMETER Forward
Indicates that events for the subscription are forwarded to the session on the local computer. Use this parameter when you are registering for events on a remote computer or in a remote session.
.PARAMETER MaxTriggerCount
Parameter to indicate that the subscriber should be auto-unregistered after being triggered for specified times. If the value is equal or less than zero, there is no limit on the number of times the event can be triggered without being unregistered.
#>
function Register-CimIndicationEvent { param([String]$Namespace, [String]$ClassName, [UInt32]$OperationTimeoutSec, [String]$ComputerName, [String]$SourceIdentifier, [ScriptBlock]$Action, [PSObject]$MessageData, [switch]$SupportEvent, [switch]$Forward, [Int32]$MaxTriggerCount) }

<#
.SYNOPSIS
Subscribes to indications using a filter expression or a query expression.

`Register-CimIndicationEvent [-Namespace <String>] [-ClassName] <String> [-OperationTimeoutSec <UInt32>] -CimSession <CimSession> [[-SourceIdentifier] <String>] [[-Action] <ScriptBlock>] [-MessageData <PSObject>] [-SupportEvent] [-Forward] [-MaxTriggerCount <Int32>] [<CommonParameters>]`
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER ClassName
Specifies the indication class to which you are subscribing. You can use tab completion to browse the list of classes, because PowerShell gets a list of classes from the local WMI server to provide a list of class names.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER SourceIdentifier
Specifies a name for the subscription. The name that you specify must be unique in the current session. The default value is a GUID that PowerShell assigns. This value appears in the value of the SourceIdentifier property of the subscriber object and of all event objects associated with this subscription.
.PARAMETER Action
Specifies the commands that handle the events. The commands specified by this parameter run when an event is raised, instead of sending the event to the event queue. Enclose the commands in braces ({}) to create a scriptblock.
.PARAMETER MessageData
Specifies any additional data to associate with this event subscription. The value of this parameter appears in the MessageData property of all the events associated with this subscription.
.PARAMETER SupportEvent
Indicates that the event subscription is hidden. Use this parameter when the current subscription is part of a more complex event registration mechanism and it should not be discovered independently.
.PARAMETER Forward
Indicates that events for the subscription are forwarded to the session on the local computer. Use this parameter when you are registering for events on a remote computer or in a remote session.
.PARAMETER MaxTriggerCount
Parameter to indicate that the subscriber should be auto-unregistered after being triggered for specified times. If the value is equal or less than zero, there is no limit on the number of times the event can be triggered without being unregistered.
#>
function Register-CimIndicationEvent { param([String]$Namespace, [String]$ClassName, [UInt32]$OperationTimeoutSec, [CimSession]$CimSession, [String]$SourceIdentifier, [ScriptBlock]$Action, [PSObject]$MessageData, [switch]$SupportEvent, [switch]$Forward, [Int32]$MaxTriggerCount) }

<#
.SYNOPSIS
Subscribes to indications using a filter expression or a query expression.

`Register-CimIndicationEvent [-Namespace <String>] [-Query] <String> [-QueryDialect <String>] [-OperationTimeoutSec <UInt32>] -CimSession <CimSession> [[-SourceIdentifier] <String>] [[-Action] <ScriptBlock>] [-MessageData <PSObject>] [-SupportEvent] [-Forward] [-MaxTriggerCount <Int32>] [<CommonParameters>]`
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER Query
Specifies a query to run on the CIM server. If the value specified contains double quotes ", single quotes ', or a backslash \, you must escape those characters by prefixing them with the backslash character. If the value specified uses the WQL LIKE operator, then you must escape the following characters by enclosing them in square brackets []: percent %, underscore _, or opening square bracket [.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER SourceIdentifier
Specifies a name for the subscription. The name that you specify must be unique in the current session. The default value is a GUID that PowerShell assigns. This value appears in the value of the SourceIdentifier property of the subscriber object and of all event objects associated with this subscription.
.PARAMETER Action
Specifies the commands that handle the events. The commands specified by this parameter run when an event is raised, instead of sending the event to the event queue. Enclose the commands in braces ({}) to create a scriptblock.
.PARAMETER MessageData
Specifies any additional data to associate with this event subscription. The value of this parameter appears in the MessageData property of all the events associated with this subscription.
.PARAMETER SupportEvent
Indicates that the event subscription is hidden. Use this parameter when the current subscription is part of a more complex event registration mechanism and it should not be discovered independently.
.PARAMETER Forward
Indicates that events for the subscription are forwarded to the session on the local computer. Use this parameter when you are registering for events on a remote computer or in a remote session.
.PARAMETER MaxTriggerCount
Parameter to indicate that the subscriber should be auto-unregistered after being triggered for specified times. If the value is equal or less than zero, there is no limit on the number of times the event can be triggered without being unregistered.
#>
function Register-CimIndicationEvent { param([String]$Namespace, [String]$Query, [String]$QueryDialect, [UInt32]$OperationTimeoutSec, [CimSession]$CimSession, [String]$SourceIdentifier, [ScriptBlock]$Action, [PSObject]$MessageData, [switch]$SupportEvent, [switch]$Forward, [Int32]$MaxTriggerCount) }

<#
.SYNOPSIS
Subscribes to indications using a filter expression or a query expression.

`Register-CimIndicationEvent [-Namespace <String>] [-Query] <String> [-QueryDialect <String>] [-OperationTimeoutSec <UInt32>] [-ComputerName <String>] [[-SourceIdentifier] <String>] [[-Action] <ScriptBlock>] [-MessageData <PSObject>] [-SupportEvent] [-Forward] [-MaxTriggerCount <Int32>] [<CommonParameters>]`
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER Query
Specifies a query to run on the CIM server. If the value specified contains double quotes ", single quotes ', or a backslash \, you must escape those characters by prefixing them with the backslash character. If the value specified uses the WQL LIKE operator, then you must escape the following characters by enclosing them in square brackets []: percent %, underscore _, or opening square bracket [.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN), a NetBIOS name, or an IP address.
.PARAMETER SourceIdentifier
Specifies a name for the subscription. The name that you specify must be unique in the current session. The default value is a GUID that PowerShell assigns. This value appears in the value of the SourceIdentifier property of the subscriber object and of all event objects associated with this subscription.
.PARAMETER Action
Specifies the commands that handle the events. The commands specified by this parameter run when an event is raised, instead of sending the event to the event queue. Enclose the commands in braces ({}) to create a scriptblock.
.PARAMETER MessageData
Specifies any additional data to associate with this event subscription. The value of this parameter appears in the MessageData property of all the events associated with this subscription.
.PARAMETER SupportEvent
Indicates that the event subscription is hidden. Use this parameter when the current subscription is part of a more complex event registration mechanism and it should not be discovered independently.
.PARAMETER Forward
Indicates that events for the subscription are forwarded to the session on the local computer. Use this parameter when you are registering for events on a remote computer or in a remote session.
.PARAMETER MaxTriggerCount
Parameter to indicate that the subscriber should be auto-unregistered after being triggered for specified times. If the value is equal or less than zero, there is no limit on the number of times the event can be triggered without being unregistered.
#>
function Register-CimIndicationEvent { param([String]$Namespace, [String]$Query, [String]$QueryDialect, [UInt32]$OperationTimeoutSec, [String]$ComputerName, [String]$SourceIdentifier, [ScriptBlock]$Action, [PSObject]$MessageData, [switch]$SupportEvent, [switch]$Forward, [Int32]$MaxTriggerCount) }

<#
.SYNOPSIS
Removes a CIM instance from a computer.

`Remove-CimInstance [-ResourceUri <Uri>] [-ComputerName <String[]>] [-OperationTimeoutSec <UInt32>] [-InputObject] <CimInstance> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN) or a NetBIOS name.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER InputObject
Specifies a CIM instance object to be removed from the CIM server. The object passed to the cmdlet is not changed, only the instance in the CIM server is removed.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimInstance { param([Uri]$ResourceUri, [String[]]$ComputerName, [UInt32]$OperationTimeoutSec, [CimInstance]$InputObject, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes a CIM instance from a computer.

`Remove-CimInstance -CimSession <CimSession[]> [-ResourceUri <Uri>] [-OperationTimeoutSec <UInt32>] [-InputObject] <CimInstance> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER InputObject
Specifies a CIM instance object to be removed from the CIM server. The object passed to the cmdlet is not changed, only the instance in the CIM server is removed.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimInstance { param([CimSession[]]$CimSession, [Uri]$ResourceUri, [UInt32]$OperationTimeoutSec, [CimInstance]$InputObject, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes a CIM instance from a computer.

`Remove-CimInstance -CimSession <CimSession[]> [[-Namespace] <String>] [-OperationTimeoutSec <UInt32>] [-Query] <String> [-QueryDialect <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimSession
Runs the command using the specified CIM session. Enter a variable that contains the CIM session, or a command that creates or gets the CIM session, such as the New-CimSession or Get-CimSession cmdlets. For more information, see about_CimSession.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER Query
Specifies a query to run on the CIM server. You can specify the query dialect using the QueryDialect parameter.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimInstance { param([CimSession[]]$CimSession, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String]$Query, [String]$QueryDialect, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes a CIM instance from a computer.

`Remove-CimInstance [-ComputerName <String[]>] [[-Namespace] <String>] [-OperationTimeoutSec <UInt32>] [-Query] <String> [-QueryDialect <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN) or a NetBIOS name.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER Query
Specifies a query to run on the CIM server. You can specify the query dialect using the QueryDialect parameter.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimInstance { param([String[]]$ComputerName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String]$Query, [String]$QueryDialect, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes one or more CIM sessions.

`Remove-CimSession [-CimSession] <CimSession[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimSession
Specifies the session objects of the CIM sessions to close.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimSession { param([CimSession[]]$CimSession, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes one or more CIM sessions.

`Remove-CimSession [-ComputerName] <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies an array of names of computers. Removes the sessions that connect to the specified computers. You can specify a fully qualified domain name (FQDN) or a NetBIOS name.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimSession { param([String[]]$ComputerName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes one or more CIM sessions.

`Remove-CimSession [-Id] <UInt32[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the ID of the CIM session to remove. Specify one or more IDs separated by commas, or use the range operator (..) to specify a range of IDs. An Id is an integer that uniquely identifies the CIM session in the current PowerShell session.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimSession { param([UInt32[]]$Id, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes one or more CIM sessions.

`Remove-CimSession -InstanceId <Guid[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies the instance ID of the CIM session to remove. InstanceId is a Globally Unique Identifier (GUID) that uniquely identifies a CIM session. The InstanceId is unique, even when you have multiple sessions running in PowerShell.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimSession { param([Guid[]]$InstanceId, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes one or more CIM sessions.

`Remove-CimSession -Name <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the friendly name of the CIM session to remove. You can use wildcard characters with this parameter.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-CimSession { param([String[]]$Name, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Modifies a CIM instance on a CIM server by calling the ModifyInstance method of the CIM class.

`Set-CimInstance [-ComputerName <String[]>] [-ResourceUri <Uri>] [-OperationTimeoutSec <UInt32>] [-InputObject] <CimInstance> [-Property <IDictionary>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN) or a NetBIOS name.
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER InputObject
Specifies a CIM instance object to use as input.
.PARAMETER Property
Specifies the properties of the CIM instance as a hash table (using name-value pairs). Only the properties specified using this parameter are changed. Other properties of the CIM instance are not changed.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-CimInstance { param([String[]]$ComputerName, [Uri]$ResourceUri, [UInt32]$OperationTimeoutSec, [CimInstance]$InputObject, [IDictionary]$Property, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Modifies a CIM instance on a CIM server by calling the ModifyInstance method of the CIM class.

`Set-CimInstance -CimSession <CimSession[]> [-ResourceUri <Uri>] [-OperationTimeoutSec <UInt32>] [-InputObject] <CimInstance> [-Property <IDictionary>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimSession
Runs the cmdlets on a remote computer. Enter a computer name or a session object, such as the output of a New-CimSession or Get-CimSession cmdlet.
.PARAMETER ResourceUri
Specifies the resource uniform resource identifier (URI) of the resource class or instance. The URI is used to identify a specific type of resource, such as disks or processes, on a computer.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER InputObject
Specifies a CIM instance object to use as input.
.PARAMETER Property
Specifies the properties of the CIM instance as a hash table (using name-value pairs). Only the properties specified using this parameter are changed. Other properties of the CIM instance are not changed.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-CimInstance { param([CimSession[]]$CimSession, [Uri]$ResourceUri, [UInt32]$OperationTimeoutSec, [CimInstance]$InputObject, [IDictionary]$Property, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Modifies a CIM instance on a CIM server by calling the ModifyInstance method of the CIM class.

`Set-CimInstance -CimSession <CimSession[]> [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-Query] <String> [-QueryDialect <String>] -Property <IDictionary> [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CimSession
Runs the cmdlets on a remote computer. Enter a computer name or a session object, such as the output of a New-CimSession or Get-CimSession cmdlet.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER Query
Specifies a query to run on the CIM server to retrieve CIM instances on which to run the cmdlet. You can specify the query dialect using the QueryDialect parameter.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER Property
Specifies the properties of the CIM instance as a hash table (using name-value pairs). Only the properties specified using this parameter are changed. Other properties of the CIM instance are not changed.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-CimInstance { param([CimSession[]]$CimSession, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String]$Query, [String]$QueryDialect, [IDictionary]$Property, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Modifies a CIM instance on a CIM server by calling the ModifyInstance method of the CIM class.

`Set-CimInstance [-ComputerName <String[]>] [-Namespace <String>] [-OperationTimeoutSec <UInt32>] [-Query] <String> [-QueryDialect <String>] -Property <IDictionary> [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the name of the computer on which you want to run the CIM operation. You can specify a fully qualified domain name (FQDN) or a NetBIOS name.
.PARAMETER Namespace
Specifies the namespace for the CIM operation. The default namespace is root/CIMV2. You can use tab completion to browse the list of namespaces, because PowerShell gets a list of namespaces from the local WMI server to provide the list of namespaces.
.PARAMETER OperationTimeoutSec
Specifies the amount of time that the cmdlet waits for a response from the computer. By default, the value of this parameter is 0, which means that the cmdlet uses the default timeout value for the server.
.PARAMETER Query
Specifies a query to run on the CIM server to retrieve CIM instances on which to run the cmdlet. You can specify the query dialect using the QueryDialect parameter.
.PARAMETER QueryDialect
Specifies the query language used for the Query parameter. The acceptable values for this parameter are: WQL or CQL. The default value is WQL.
.PARAMETER Property
Specifies the properties of the CIM instance as a hash table (using name-value pairs). Only the properties specified using this parameter are changed. Other properties of the CIM instance are not changed.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-CimInstance { param([String[]]$ComputerName, [String]$Namespace, [UInt32]$OperationTimeoutSec, [String]$Query, [String]$QueryDialect, [IDictionary]$Property, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

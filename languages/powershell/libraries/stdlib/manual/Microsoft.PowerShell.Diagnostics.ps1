<#
.SYNOPSIS
Gets performance counter data from local and remote computers.

`Get-Counter [[-Counter] <String[]>] [-SampleInterval <Int32>] [-MaxSamples <Int64>] [-Continuous] [-ComputerName <String[]>] [<CommonParameters>]`
.PARAMETER Counter
Specifies the path to one or more counter paths. Paths are input as a comma-separated array, a variable, or values from a text file. You can send counter path strings down the pipeline to Get-Counter.
.PARAMETER SampleInterval
Specifies the number of seconds between samples for each specified performance counter. If the SampleInterval parameter isn't specified, Get-Counter uses a one-second interval.
.PARAMETER MaxSamples
Specifies the number of samples to get from each specified performance counter. To get a constant stream of samples, use the Continuous parameter.
.PARAMETER Continuous
When Continuous is specified, Get-Counter gets samples until you press CTRL+C. Samples are obtained every second for each specified performance counter. Use the SampleInterval parameter to increase the interval between continuous samples.
.PARAMETER ComputerName
Specifies one computer name or a comma-separated array of remote computer names. Use the NetBIOS name, an IP address, or the computer's fully qualified domain name.
#>
function Get-Counter { param([String[]]$Counter, [Int32]$SampleInterval, [Int64]$MaxSamples, [switch]$Continuous, [String[]]$ComputerName) }

<#
.SYNOPSIS
Gets performance counter data from local and remote computers.

`Get-Counter [-ListSet] <String[]> [-ComputerName <String[]>] [<CommonParameters>]`
.PARAMETER ListSet
Lists the performance counter sets on the computers. Use an asterisk (*) to specify all counter sets. Enter one name or a comma-separated string of counter set names. You can send counter set names down the pipeline.
.PARAMETER ComputerName
Specifies one computer name or a comma-separated array of remote computer names. Use the NetBIOS name, an IP address, or the computer's fully qualified domain name.
#>
function Get-Counter { param([String[]]$ListSet, [String[]]$ComputerName) }

<#
.SYNOPSIS
Gets events from event logs and event tracing log files on local and remote computers.

`Get-WinEvent [[-LogName] <String[]>] [-MaxEvents <Int64>] [-ComputerName <String>] [-Credential <PSCredential>] [-FilterXPath <String>] [-Force] [-Oldest] [<CommonParameters>]`
.PARAMETER LogName
Specifies the event logs that this cmdlet get events from. Enter the event log names in a comma-separated list. Wildcards are permitted. You can also pipe log names to the Get-WinEvent cmdlet.
.PARAMETER MaxEvents
Specifies the maximum number of events that are returned. Enter an integer such as 100. The default is to return all the events in the logs or files.
.PARAMETER ComputerName
Specifies the name of the computer that this cmdlet gets events from the event logs. Type the NetBIOS name, an IP address, or the fully qualified domain name (FQDN) of the computer. The default value is the local computer, localhost. This parameter accepts only one computer name at a time.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default value is the current user.
.PARAMETER FilterXPath
Specifies an XPath query that this cmdlet select events from one or more logs.
.PARAMETER Force
Gets debug and analytic logs, in addition to other event logs. The Force parameter is required to get a debug or analytic log when the value of the Name parameter includes wildcard characters.
.PARAMETER Oldest
Indicate that this cmdlet gets the events in oldest-first order. By default, events are returned in newest-first order.
#>
function Get-WinEvent { param([String[]]$LogName, [Int64]$MaxEvents, [String]$ComputerName, [PSCredential]$Credential, [String]$FilterXPath, [switch]$Force, [switch]$Oldest) }

<#
.SYNOPSIS
Gets events from event logs and event tracing log files on local and remote computers.

`Get-WinEvent [-ListLog] <String[]> [-ComputerName <String>] [-Credential <PSCredential>] [-Force] [<CommonParameters>]`
.PARAMETER ListLog
Specifies the event logs. Enter the event log names in a comma-separated list. Wildcards are permitted. To get all the logs, use the asterisk (*) wildcard.
.PARAMETER ComputerName
Specifies the name of the computer that this cmdlet gets events from the event logs. Type the NetBIOS name, an IP address, or the fully qualified domain name (FQDN) of the computer. The default value is the local computer, localhost. This parameter accepts only one computer name at a time.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default value is the current user.
.PARAMETER Force
Gets debug and analytic logs, in addition to other event logs. The Force parameter is required to get a debug or analytic log when the value of the Name parameter includes wildcard characters.
#>
function Get-WinEvent { param([String[]]$ListLog, [String]$ComputerName, [PSCredential]$Credential, [switch]$Force) }

<#
.SYNOPSIS
Gets events from event logs and event tracing log files on local and remote computers.

`Get-WinEvent [-ListProvider] <String[]> [-ComputerName <String>] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER ListProvider
Specifies the event log providers that this cmdlet gets. An event log provider is a program or service that writes events to the event log.
.PARAMETER ComputerName
Specifies the name of the computer that this cmdlet gets events from the event logs. Type the NetBIOS name, an IP address, or the fully qualified domain name (FQDN) of the computer. The default value is the local computer, localhost. This parameter accepts only one computer name at a time.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default value is the current user.
#>
function Get-WinEvent { param([String[]]$ListProvider, [String]$ComputerName, [PSCredential]$Credential) }

<#
.SYNOPSIS
Gets events from event logs and event tracing log files on local and remote computers.

`Get-WinEvent [-ProviderName] <String[]> [-MaxEvents <Int64>] [-ComputerName <String>] [-Credential <PSCredential>] [-FilterXPath <String>] [-Force] [-Oldest] [<CommonParameters>]`
.PARAMETER ProviderName
Specifies, as a string array, the event log providers from which this cmdlet gets events. Enter the provider names in a comma-separated list, or use wildcard characters to create provider name patterns.
.PARAMETER MaxEvents
Specifies the maximum number of events that are returned. Enter an integer such as 100. The default is to return all the events in the logs or files.
.PARAMETER ComputerName
Specifies the name of the computer that this cmdlet gets events from the event logs. Type the NetBIOS name, an IP address, or the fully qualified domain name (FQDN) of the computer. The default value is the local computer, localhost. This parameter accepts only one computer name at a time.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default value is the current user.
.PARAMETER FilterXPath
Specifies an XPath query that this cmdlet select events from one or more logs.
.PARAMETER Force
Gets debug and analytic logs, in addition to other event logs. The Force parameter is required to get a debug or analytic log when the value of the Name parameter includes wildcard characters.
.PARAMETER Oldest
Indicate that this cmdlet gets the events in oldest-first order. By default, events are returned in newest-first order.
#>
function Get-WinEvent { param([String[]]$ProviderName, [Int64]$MaxEvents, [String]$ComputerName, [PSCredential]$Credential, [String]$FilterXPath, [switch]$Force, [switch]$Oldest) }

<#
.SYNOPSIS
Gets events from event logs and event tracing log files on local and remote computers.

`Get-WinEvent [-Path] <String[]> [-MaxEvents <Int64>] [-Credential <PSCredential>] [-FilterXPath <String>] [-Oldest] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the event log files that this cmdlet get events from. Enter the paths to the log files in a comma-separated list, or use wildcard characters to create file path patterns.
.PARAMETER MaxEvents
Specifies the maximum number of events that are returned. Enter an integer such as 100. The default is to return all the events in the logs or files.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default value is the current user.
.PARAMETER FilterXPath
Specifies an XPath query that this cmdlet select events from one or more logs.
.PARAMETER Oldest
Indicate that this cmdlet gets the events in oldest-first order. By default, events are returned in newest-first order.
#>
function Get-WinEvent { param([String[]]$Path, [Int64]$MaxEvents, [PSCredential]$Credential, [String]$FilterXPath, [switch]$Oldest) }

<#
.SYNOPSIS
Gets events from event logs and event tracing log files on local and remote computers.

`Get-WinEvent [-MaxEvents <Int64>] [-ComputerName <String>] [-Credential <PSCredential>] [-FilterHashtable] <Hashtable[]> [-Force] [-Oldest] [<CommonParameters>]`
.PARAMETER MaxEvents
Specifies the maximum number of events that are returned. Enter an integer such as 100. The default is to return all the events in the logs or files.
.PARAMETER ComputerName
Specifies the name of the computer that this cmdlet gets events from the event logs. Type the NetBIOS name, an IP address, or the fully qualified domain name (FQDN) of the computer. The default value is the local computer, localhost. This parameter accepts only one computer name at a time.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default value is the current user.
.PARAMETER FilterHashtable
Specifies a query in hash table format to select events from one or more event logs. The query contains a hash table with one or more key/value pairs.
.PARAMETER Force
Gets debug and analytic logs, in addition to other event logs. The Force parameter is required to get a debug or analytic log when the value of the Name parameter includes wildcard characters.
.PARAMETER Oldest
Indicate that this cmdlet gets the events in oldest-first order. By default, events are returned in newest-first order.
#>
function Get-WinEvent { param([Int64]$MaxEvents, [String]$ComputerName, [PSCredential]$Credential, [Hashtable[]]$FilterHashtable, [switch]$Force, [switch]$Oldest) }

<#
.SYNOPSIS
Gets events from event logs and event tracing log files on local and remote computers.

`Get-WinEvent [-MaxEvents <Int64>] [-ComputerName <String>] [-Credential <PSCredential>] [-FilterXml] <XmlDocument> [-Oldest] [<CommonParameters>]`
.PARAMETER MaxEvents
Specifies the maximum number of events that are returned. Enter an integer such as 100. The default is to return all the events in the logs or files.
.PARAMETER ComputerName
Specifies the name of the computer that this cmdlet gets events from the event logs. Type the NetBIOS name, an IP address, or the fully qualified domain name (FQDN) of the computer. The default value is the local computer, localhost. This parameter accepts only one computer name at a time.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default value is the current user.
.PARAMETER FilterXml
Specifies a structured XML query that this cmdlet selects events from one or more event logs.
.PARAMETER Oldest
Indicate that this cmdlet gets the events in oldest-first order. By default, events are returned in newest-first order.
#>
function Get-WinEvent { param([Int64]$MaxEvents, [String]$ComputerName, [PSCredential]$Credential, [XmlDocument]$FilterXml, [switch]$Oldest) }

<#
.SYNOPSIS
Creates a new Windows event for the specified event provider.

`New-WinEvent [-ProviderName] <String> [-Id] <Int32> [-Version <Byte>] [[-Payload] <Object[]>] [<CommonParameters>]`
.PARAMETER ProviderName
Specifies the event provider that writes the event to an event log, such as "Microsoft-Windows-PowerShell". An ETW event provider is a logical entity that writes events to ETW sessions.
.PARAMETER Id
Specifies an event Id that is registered in the event provider.
.PARAMETER Version
Specifies the version number of the event. PowerShell converts the number to the required Byte type. The value specifies the version of the event when different versions of the same event are defined.
.PARAMETER Payload
The payload is an array of values passed as positional arguments to the event template. The values are inserted into the template to construct the message for the event. Events can have multiple template versions that use different formats.
#>
function New-WinEvent { param([String]$ProviderName, [Int32]$Id, [Byte]$Version, [Object[]]$Payload) }

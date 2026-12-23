<#
.SYNOPSIS
Adds custom properties and methods to an instance of a PowerShell object.

`Add-Member -InputObject <PSObject> -TypeName <String> [-PassThru] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to which the new member is added. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER TypeName
Specifies a name for the type.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet doesn't generate any output.
#>
function Add-Member { param([PSObject]$InputObject, [String]$TypeName, [switch]$PassThru) }

<#
.SYNOPSIS
Adds custom properties and methods to an instance of a PowerShell object.

`Add-Member -InputObject <PSObject> [-TypeName <String>] [-Force] [-PassThru] [-NotePropertyMembers] <IDictionary> [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to which the new member is added. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER TypeName
Specifies a name for the type.
.PARAMETER Force
By default, Add-Member can't add a new member if the object already has a member with the same. When you use the Force parameter, Add-Member replaces the existing member with the new member. You can't use the Force parameter to replace a standard member of a type.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet doesn't generate any output.
.PARAMETER NotePropertyMembers
Specifies a hashtable or ordered dictionary that contains key-value pair representing NoteProperty names and their values. For more information about hash tables and ordered dictionaries in PowerShell, see about_Hash_Tables.
#>
function Add-Member { param([PSObject]$InputObject, [String]$TypeName, [switch]$Force, [switch]$PassThru, [IDictionary]$NotePropertyMembers) }

<#
.SYNOPSIS
Adds custom properties and methods to an instance of a PowerShell object.

`Add-Member -InputObject <PSObject> [-TypeName <String>] [-Force] [-PassThru] [-NotePropertyName] <String> [-NotePropertyValue] <Object> [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to which the new member is added. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER TypeName
Specifies a name for the type.
.PARAMETER Force
By default, Add-Member can't add a new member if the object already has a member with the same. When you use the Force parameter, Add-Member replaces the existing member with the new member. You can't use the Force parameter to replace a standard member of a type.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet doesn't generate any output.
.PARAMETER NotePropertyName
Specifies the note property name.
.PARAMETER NotePropertyValue
Specifies the note property value.
#>
function Add-Member { param([PSObject]$InputObject, [String]$TypeName, [switch]$Force, [switch]$PassThru, [String]$NotePropertyName, [Object]$NotePropertyValue) }

<#
.SYNOPSIS
Adds custom properties and methods to an instance of a PowerShell object.

`Add-Member -InputObject <PSObject> [-MemberType] <PSMemberTypes> [-Name] <String> [[-Value] <Object>] [[-SecondValue] <Object>] [-TypeName <String>] [-Force] [-PassThru] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to which the new member is added. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER MemberType
Specifies the type of the member to add. This parameter is required. The acceptable values for this parameter are:
.PARAMETER Name
Specifies the name of the member that this cmdlet adds.
.PARAMETER Value
Specifies the initial value of the added member. If you add an AliasProperty, CodeProperty, or ScriptProperty member, you can supply additional information using the SecondValue parameter.
.PARAMETER SecondValue
Specifies optional additional information about AliasProperty, ScriptProperty, or CodeProperty members.
.PARAMETER TypeName
Specifies a name for the type.
.PARAMETER Force
By default, Add-Member can't add a new member if the object already has a member with the same. When you use the Force parameter, Add-Member replaces the existing member with the new member. You can't use the Force parameter to replace a standard member of a type.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet doesn't generate any output.
#>
function Add-Member { param([PSObject]$InputObject, [PSMemberTypes]$MemberType, [String]$Name, [Object]$Value, [Object]$SecondValue, [String]$TypeName, [switch]$Force, [switch]$PassThru) }

<#
.SYNOPSIS
Adds a Microsoft .NET class to a PowerShell session.

`Add-Type [-TypeDefinition] <String> [-Language <Language>] [-ReferencedAssemblies <String[]>] [-OutputAssembly <String>] [-OutputType <OutputAssemblyType>] [-PassThru] [-IgnoreWarnings] [-CompilerOptions <String[]>] [<CommonParameters>]`
.PARAMETER TypeDefinition
Specifies the source code that contains the type definitions. Enter the source code in a string or here-string, or enter a variable that contains the source code. For more information about here-strings, see about_Quoting_Rules.
.PARAMETER Language
Specifies the language that's used in the source code. The acceptable value for this parameter is CSharp.
.PARAMETER ReferencedAssemblies
Specifies the assemblies upon which the type depends. By default, Add-Type references System.dll and System.Management.Automation.dll. Beginning in PowerShell 6, ReferencedAssemblies doesn't include the default .NET assemblies. You must include a specific reference to them in the value passed to this parameter.
.PARAMETER OutputAssembly
Generates a DLL file for the assembly with the specified name in the location. Enter an optional path and filename. Wildcard characters are permitted. By default, Add-Type generates the assembly only in memory. If you output the assembly to a file you should include the PassThru parameter to return the type from the newly created assembly.
.PARAMETER OutputType
Specifies the output type of the output assembly. By default, no output type is specified. This parameter is valid only when an output assembly is specified in the command. For more information about the values, see OutputAssemblyType Enumeration.
.PARAMETER PassThru
Returns a System.Runtime object that represents the types that were added. By default, this cmdlet doesn't generate any output. Use this parameter if you used OutputAssembly to create a DLL file and you want to return the type from the newly created assembly.
.PARAMETER IgnoreWarnings
Ignores compiler warnings. Use this parameter to prevent Add-Type from handling compiler warnings as errors.
.PARAMETER CompilerOptions
Specifies the options for the source code compiler. These options are sent to the compiler without revision.
#>
function Add-Type { param([String]$TypeDefinition, [Language]$Language, [String[]]$ReferencedAssemblies, [String]$OutputAssembly, [OutputAssemblyType]$OutputType, [switch]$PassThru, [switch]$IgnoreWarnings, [String[]]$CompilerOptions) }

<#
.SYNOPSIS
Adds a Microsoft .NET class to a PowerShell session.

`Add-Type [-Name] <String> [-MemberDefinition] <String[]> [-Namespace <String>] [-UsingNamespace <String[]>] [-Language <Language>] [-ReferencedAssemblies <String[]>] [-OutputAssembly <String>] [-OutputType <OutputAssemblyType>] [-PassThru] [-IgnoreWarnings] [-CompilerOptions <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the class to create. This parameter is required when generating a type from a member definition.
.PARAMETER MemberDefinition
Specifies new properties or methods for the class. Add-Type generates the template code that's required to support the properties or methods.
.PARAMETER Namespace
By default, this command creates the type in the Microsoft.PowerShell.Commands.AddType.AutoGeneratedTypes namespace. When you use this parameter, the type is created in the specified namespace. If the value an empty string, the type is created in the global namespace.
.PARAMETER UsingNamespace
Specifies other namespaces that are required for the class. This is much like the C# keyword, Using.
.PARAMETER Language
Specifies the language that's used in the source code. The acceptable value for this parameter is CSharp.
.PARAMETER ReferencedAssemblies
Specifies the assemblies upon which the type depends. By default, Add-Type references System.dll and System.Management.Automation.dll. Beginning in PowerShell 6, ReferencedAssemblies doesn't include the default .NET assemblies. You must include a specific reference to them in the value passed to this parameter.
.PARAMETER OutputAssembly
Generates a DLL file for the assembly with the specified name in the location. Enter an optional path and filename. Wildcard characters are permitted. By default, Add-Type generates the assembly only in memory. If you output the assembly to a file you should include the PassThru parameter to return the type from the newly created assembly.
.PARAMETER OutputType
Specifies the output type of the output assembly. By default, no output type is specified. This parameter is valid only when an output assembly is specified in the command. For more information about the values, see OutputAssemblyType Enumeration.
.PARAMETER PassThru
Returns a System.Runtime object that represents the types that were added. By default, this cmdlet doesn't generate any output. Use this parameter if you used OutputAssembly to create a DLL file and you want to return the type from the newly created assembly.
.PARAMETER IgnoreWarnings
Ignores compiler warnings. Use this parameter to prevent Add-Type from handling compiler warnings as errors.
.PARAMETER CompilerOptions
Specifies the options for the source code compiler. These options are sent to the compiler without revision.
#>
function Add-Type { param([String]$Name, [String[]]$MemberDefinition, [String]$Namespace, [String[]]$UsingNamespace, [Language]$Language, [String[]]$ReferencedAssemblies, [String]$OutputAssembly, [OutputAssemblyType]$OutputType, [switch]$PassThru, [switch]$IgnoreWarnings, [String[]]$CompilerOptions) }

<#
.SYNOPSIS
Adds a Microsoft .NET class to a PowerShell session.

`Add-Type [-Path] <String[]> [-ReferencedAssemblies <String[]>] [-OutputAssembly <String>] [-OutputType <OutputAssemblyType>] [-PassThru] [-IgnoreWarnings] [-CompilerOptions <String[]>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to source code files or assembly DLL files that contain the types.
.PARAMETER ReferencedAssemblies
Specifies the assemblies upon which the type depends. By default, Add-Type references System.dll and System.Management.Automation.dll. Beginning in PowerShell 6, ReferencedAssemblies doesn't include the default .NET assemblies. You must include a specific reference to them in the value passed to this parameter.
.PARAMETER OutputAssembly
Generates a DLL file for the assembly with the specified name in the location. Enter an optional path and filename. Wildcard characters are permitted. By default, Add-Type generates the assembly only in memory. If you output the assembly to a file you should include the PassThru parameter to return the type from the newly created assembly.
.PARAMETER OutputType
Specifies the output type of the output assembly. By default, no output type is specified. This parameter is valid only when an output assembly is specified in the command. For more information about the values, see OutputAssemblyType Enumeration.
.PARAMETER PassThru
Returns a System.Runtime object that represents the types that were added. By default, this cmdlet doesn't generate any output. Use this parameter if you used OutputAssembly to create a DLL file and you want to return the type from the newly created assembly.
.PARAMETER IgnoreWarnings
Ignores compiler warnings. Use this parameter to prevent Add-Type from handling compiler warnings as errors.
.PARAMETER CompilerOptions
Specifies the options for the source code compiler. These options are sent to the compiler without revision.
#>
function Add-Type { param([String[]]$Path, [String[]]$ReferencedAssemblies, [String]$OutputAssembly, [OutputAssemblyType]$OutputType, [switch]$PassThru, [switch]$IgnoreWarnings, [String[]]$CompilerOptions) }

<#
.SYNOPSIS
Adds a Microsoft .NET class to a PowerShell session.

`Add-Type -LiteralPath <String[]> [-ReferencedAssemblies <String[]>] [-OutputAssembly <String>] [-OutputType <OutputAssemblyType>] [-PassThru] [-IgnoreWarnings] [-CompilerOptions <String[]>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to source code files or assembly DLL files that contain the types. Unlike Path, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER ReferencedAssemblies
Specifies the assemblies upon which the type depends. By default, Add-Type references System.dll and System.Management.Automation.dll. Beginning in PowerShell 6, ReferencedAssemblies doesn't include the default .NET assemblies. You must include a specific reference to them in the value passed to this parameter.
.PARAMETER OutputAssembly
Generates a DLL file for the assembly with the specified name in the location. Enter an optional path and filename. Wildcard characters are permitted. By default, Add-Type generates the assembly only in memory. If you output the assembly to a file you should include the PassThru parameter to return the type from the newly created assembly.
.PARAMETER OutputType
Specifies the output type of the output assembly. By default, no output type is specified. This parameter is valid only when an output assembly is specified in the command. For more information about the values, see OutputAssemblyType Enumeration.
.PARAMETER PassThru
Returns a System.Runtime object that represents the types that were added. By default, this cmdlet doesn't generate any output. Use this parameter if you used OutputAssembly to create a DLL file and you want to return the type from the newly created assembly.
.PARAMETER IgnoreWarnings
Ignores compiler warnings. Use this parameter to prevent Add-Type from handling compiler warnings as errors.
.PARAMETER CompilerOptions
Specifies the options for the source code compiler. These options are sent to the compiler without revision.
#>
function Add-Type { param([String[]]$LiteralPath, [String[]]$ReferencedAssemblies, [String]$OutputAssembly, [OutputAssemblyType]$OutputType, [switch]$PassThru, [switch]$IgnoreWarnings, [String[]]$CompilerOptions) }

<#
.SYNOPSIS
Adds a Microsoft .NET class to a PowerShell session.

`Add-Type -AssemblyName <String[]> [-PassThru] [<CommonParameters>]`
.PARAMETER AssemblyName
Specifies the name of an assembly that includes the types. Add-Type takes the types from the specified assembly. This parameter is required when you're creating types based on an assembly name.
.PARAMETER PassThru
Returns a System.Runtime object that represents the types that were added. By default, this cmdlet doesn't generate any output. Use this parameter if you used OutputAssembly to create a DLL file and you want to return the type from the newly created assembly.
#>
function Add-Type { param([String[]]$AssemblyName, [switch]$PassThru) }

<#
.SYNOPSIS
Deletes the value of a variable.

`Clear-Variable [-Name] <String[]> [-Include <String[]>] [-Exclude <String[]>] [-Force] [-PassThru] [-Scope <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the variable to be cleared. Wildcards are permitted. This parameter is required, but the parameter name Name is optional.
.PARAMETER Include
Specifies an array of items that this cmdlet includes in the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcards are permitted.
.PARAMETER Exclude
Specifies an array of items that this cmdlet omits in the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcards are permitted.
.PARAMETER Force
Allows the cmdlet to clear a variable even if it is read-only. Even using the Force parameter, the cmdlet cannot clear constants.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Scope
Specifies the scope in which this alias is valid.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Clear-Variable { param([String[]]$Name, [String[]]$Include, [String[]]$Exclude, [switch]$Force, [switch]$PassThru, [String]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Compares two sets of objects.

`Compare-Object [-ReferenceObject] <PSObject[]> [-DifferenceObject] <PSObject[]> [-SyncWindow <Int32>] [-Property <Object[]>] [-ExcludeDifferent] [-IncludeEqual] [-PassThru] [-Culture <String>] [-CaseSensitive] [<CommonParameters>]`
.PARAMETER ReferenceObject
Specifies an array of objects used as a reference for comparison.
.PARAMETER DifferenceObject
Specifies the objects that are compared to the reference objects.
.PARAMETER SyncWindow
Specifies the number of adjacent objects that Compare-Object inspects while looking for a match in a collection of objects. Compare-Object examines adjacent objects when it doesn't find the object in the same position in a collection. The default value is [int32]::MaxValue, which means that Compare-Object examines the entire object collection.
.PARAMETER Property
Specifies an array of properties of the reference and difference objects to compare.
.PARAMETER ExcludeDifferent
Indicates that this cmdlet displays only the characteristics of compared objects that are equal. The differences between the objects are discarded.
.PARAMETER IncludeEqual
IncludeEqual displays the matches between the reference and difference objects.
.PARAMETER PassThru
When you use the PassThru parameter, Compare-Object omits the PSCustomObject wrapper around the compared objects and returns the differing objects, unchanged.
.PARAMETER Culture
Specifies the culture to use for comparisons.
.PARAMETER CaseSensitive
Indicates that comparisons should be case-sensitive.
#>
function Compare-Object { param([PSObject[]]$ReferenceObject, [PSObject[]]$DifferenceObject, [Int32]$SyncWindow, [Object[]]$Property, [switch]$ExcludeDifferent, [switch]$IncludeEqual, [switch]$PassThru, [String]$Culture, [switch]$CaseSensitive) }

<#
.SYNOPSIS
Converts a CliXml-formatted string to a custom PSObject.

`ConvertFrom-CliXml [-InputObject] <String> [<CommonParameters>]`
.PARAMETER InputObject
The object containing a CliXml-formatted string to be converted.
#>
function ConvertFrom-CliXml { param([String]$InputObject) }

<#
.SYNOPSIS
Converts object properties in character-separated value (CSV) format into CSV versions of the original objects.

`ConvertFrom-Csv [[-Delimiter] <Char>] [-InputObject] <PSObject[]> [-Header <String[]>] [<CommonParameters>]`
.PARAMETER Delimiter
Specifies the delimiter that separates the property values in the CSV data. The default is a comma (,).
.PARAMETER InputObject
Specifies the CSV strings to be converted to objects. Enter a variable that contains the CSV strings or type a command or expression that gets the CSV strings. You can also pipe the CSV strings to ConvertFrom-Csv.
.PARAMETER Header
Specifies an alternate column header row for the imported string. The column header determines the property names of the objects created by ConvertFrom-Csv.
#>
function ConvertFrom-Csv { param([Char]$Delimiter, [PSObject[]]$InputObject, [String[]]$Header) }

<#
.SYNOPSIS
Converts object properties in character-separated value (CSV) format into CSV versions of the original objects.

`ConvertFrom-Csv -UseCulture [-InputObject] <PSObject[]> [-Header <String[]>] [<CommonParameters>]`
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER InputObject
Specifies the CSV strings to be converted to objects. Enter a variable that contains the CSV strings or type a command or expression that gets the CSV strings. You can also pipe the CSV strings to ConvertFrom-Csv.
.PARAMETER Header
Specifies an alternate column header row for the imported string. The column header determines the property names of the objects created by ConvertFrom-Csv.
#>
function ConvertFrom-Csv { param([switch]$UseCulture, [PSObject[]]$InputObject, [String[]]$Header) }

<#
.SYNOPSIS
Converts a JSON-formatted string to a custom object or a hash table.

`ConvertFrom-Json [-InputObject] <String> [-AsHashtable] [-DateKind <JsonDateKind>] [-Depth <Int32>] [-NoEnumerate] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the JSON strings to convert to JSON objects. Enter a variable that contains the string, or type a command or expression that gets the string. You can also pipe a string to ConvertFrom-Json.
.PARAMETER AsHashtable
Converts the JSON to a hash table object. This switch was introduced in PowerShell 6.0. Starting with PowerShell 7.3, the object is an OrderedHashtable and preserves the ordering of the keys from the JSON. In prior versions, the object is a Hashtable.
.PARAMETER DateKind
Specifies the method used when parsing date time values in the JSON string. The acceptable values for this parameter are:
.PARAMETER Depth
Gets or sets the maximum depth the JSON input is allowed to have. The default is 1024.
.PARAMETER NoEnumerate
Specifies that output isn't enumerated.
#>
function ConvertFrom-Json { param([String]$InputObject, [switch]$AsHashtable, [JsonDateKind]$DateKind, [Int32]$Depth, [switch]$NoEnumerate) }

<#
.SYNOPSIS
Convert the contents of a string or a file to a MarkdownInfo object.

`ConvertFrom-Markdown [-Path] <String[]> [-AsVT100EncodedString] [<CommonParameters>]`
.PARAMETER Path
Specifies a path to the file to be converted.
.PARAMETER AsVT100EncodedString
Specifies if the output should be encoded as a string with VT100 escape codes.
#>
function ConvertFrom-Markdown { param([String[]]$Path, [switch]$AsVT100EncodedString) }

<#
.SYNOPSIS
Convert the contents of a string or a file to a MarkdownInfo object.

`ConvertFrom-Markdown -LiteralPath <String[]> [-AsVT100EncodedString] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to the file to be converted.
.PARAMETER AsVT100EncodedString
Specifies if the output should be encoded as a string with VT100 escape codes.
#>
function ConvertFrom-Markdown { param([String[]]$LiteralPath, [switch]$AsVT100EncodedString) }

<#
.SYNOPSIS
Convert the contents of a string or a file to a MarkdownInfo object.

`ConvertFrom-Markdown -InputObject <PSObject> [-AsVT100EncodedString] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to be converted. When an object of type System.String is specified, the string is converted. When an object of type System.IO.FileInfo is specified, the contents of the file specified by the object are converted. Objects of any other type result in an error.
.PARAMETER AsVT100EncodedString
Specifies if the output should be encoded as a string with VT100 escape codes.
#>
function ConvertFrom-Markdown { param([PSObject]$InputObject, [switch]$AsVT100EncodedString) }

<#
.SYNOPSIS
Converts a SDDL string to a custom object.

`ConvertFrom-SddlString [-Sddl] <String> [-Type <AccessRightTypeNames>] [<CommonParameters>]`
.PARAMETER Sddl
Specifies the string representing the security descriptor in SDDL syntax.
.PARAMETER Type
Specifies the type of rights that SDDL string represents.
#>
function ConvertFrom-SddlString { param([String]$Sddl, [AccessRightTypeNames]$Type) }

<#
.SYNOPSIS
Converts a string containing one or more key and value pairs to a hash table.

`ConvertFrom-StringData [-StringData] <String> [[-Delimiter] <Char>] [<CommonParameters>]`
.PARAMETER StringData
Specifies the string to be converted. You can use this parameter or pipe a string to ConvertFrom-StringData. The parameter name is optional.
.PARAMETER Delimiter
The character used to separate the key from the value data in the string being converted. The default delimiter is the equals sign (=) character. This parameter was added in PowerShell 7.
#>
function ConvertFrom-StringData { param([String]$StringData, [Char]$Delimiter) }

<#
.SYNOPSIS
Converts an object to a CliXml-formatted string.

`ConvertTo-CliXml [-InputObject] <PSObject> [-Depth <Int32>] [<CommonParameters>]`
.PARAMETER InputObject
The object to be converted to a CliXml-formatted string.
.PARAMETER Depth
Specifies how many levels of contained objects are included in the XML representation. The default values is 2.
#>
function ConvertTo-CliXml { param([PSObject]$InputObject, [Int32]$Depth) }

<#
.SYNOPSIS
Converts .NET objects into a series of character-separated value (CSV) strings.

`ConvertTo-Csv [-InputObject] <PSObject> [[-Delimiter] <Char>] [-IncludeTypeInformation] [-NoTypeInformation] [-QuoteFields <String[]>] [-UseQuotes <QuoteKind>] [-NoHeader] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects that are converted to CSV strings. Enter a variable that contains the objects or type a command or expression that gets the objects. You can also pipe objects to ConvertTo-Csv.
.PARAMETER Delimiter
Specifies the delimiter to separate the property values in CSV strings. The default is a comma (,).
.PARAMETER IncludeTypeInformation
When this parameter is used the first line of the output contains #TYPE followed by the fully qualified name of the object type. For example, #TYPE System.Diagnostics.Process.
.PARAMETER NoTypeInformation
Removes the #TYPE information header from the output. This parameter became the default in PowerShell 6.0 and is included for backwards compatibility.
.PARAMETER QuoteFields
Specifies the names of the columns that should be quoted. When this parameter is used only the specified columns are quoted. This parameter was added in PowerShell 7.0.
.PARAMETER UseQuotes
Specifies when quotes are used in the CSV files. Possible values are:
.PARAMETER NoHeader
When this parameter is used, the cmdlet doesn't write a header row containing the column names to the output.
#>
function ConvertTo-Csv { param([PSObject]$InputObject, [Char]$Delimiter, [switch]$IncludeTypeInformation, [switch]$NoTypeInformation, [String[]]$QuoteFields, [QuoteKind]$UseQuotes, [switch]$NoHeader) }

<#
.SYNOPSIS
Converts .NET objects into a series of character-separated value (CSV) strings.

`ConvertTo-Csv [-InputObject] <PSObject> [-UseCulture] [-IncludeTypeInformation] [-NoTypeInformation] [-QuoteFields <String[]>] [-UseQuotes <QuoteKind>] [-NoHeader] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects that are converted to CSV strings. Enter a variable that contains the objects or type a command or expression that gets the objects. You can also pipe objects to ConvertTo-Csv.
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER IncludeTypeInformation
When this parameter is used the first line of the output contains #TYPE followed by the fully qualified name of the object type. For example, #TYPE System.Diagnostics.Process.
.PARAMETER NoTypeInformation
Removes the #TYPE information header from the output. This parameter became the default in PowerShell 6.0 and is included for backwards compatibility.
.PARAMETER QuoteFields
Specifies the names of the columns that should be quoted. When this parameter is used only the specified columns are quoted. This parameter was added in PowerShell 7.0.
.PARAMETER UseQuotes
Specifies when quotes are used in the CSV files. Possible values are:
.PARAMETER NoHeader
When this parameter is used, the cmdlet doesn't write a header row containing the column names to the output.
#>
function ConvertTo-Csv { param([PSObject]$InputObject, [switch]$UseCulture, [switch]$IncludeTypeInformation, [switch]$NoTypeInformation, [String[]]$QuoteFields, [QuoteKind]$UseQuotes, [switch]$NoHeader) }

<#
.SYNOPSIS
Converts .NET objects into HTML that can be displayed in a Web browser.

`ConvertTo-Html [-InputObject <PSObject>] [[-Property] <Object[]>] [[-Body] <String[]>] [[-Head] <String[]>] [[-Title] <String>] [-As <String>] [-CssUri <Uri>] [-PostContent <String[]>] [-PreContent <String[]>] [-Meta <Hashtable>] [-Charset <String>] [-Transitional] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to be represented in HTML. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER Property
Includes the specified properties of the objects in the HTML. The value of the Property parameter can be a new calculated property. The calculated property can be a scriptblock or a hash table. Valid key-value pairs are:
.PARAMETER Body
Specifies the text to add after the opening <BODY> tag. By default, there is no text in that position.
.PARAMETER Head
Specifies the content of the <HEAD> tag. The default is <title\>HTML TABLE</title>. If you use the Head parameter, the Title parameter is ignored.
.PARAMETER Title
Specifies a title for the HTML file, that is, the text that appears between the <TITLE> tags.
.PARAMETER As
Determines whether the object is formatted as a table or a list. Valid values are Table and List. The default value is Table.
.PARAMETER CssUri
Specifies the Uniform Resource Identifier (URI) of the cascading style sheet (CSS) that is applied to the HTML file. The URI is included in a style sheet link in the output.
.PARAMETER PostContent
Specifies text to add after the closing </TABLE> tag. By default, there is no text in that position.
.PARAMETER PreContent
Specifies text to add before the opening <TABLE> tag. By default, there is no text in that position.
.PARAMETER Meta
Specifies text to add to the opening <meta> tag. By default, there is no text in that position.
.PARAMETER Charset
Specifies text to add to the opening <charset> tag. By default, there is no text in that position.
.PARAMETER Transitional
Changes the DOCTYPE to XHTML Transitional DTD, Default DOCTYPE is XHTML Strict DTD.
#>
function ConvertTo-Html { param([PSObject]$InputObject, [Object[]]$Property, [String[]]$Body, [String[]]$Head, [String]$Title, [String]$As, [Uri]$CssUri, [String[]]$PostContent, [String[]]$PreContent, [Hashtable]$Meta, [String]$Charset, [switch]$Transitional) }

<#
.SYNOPSIS
Converts .NET objects into HTML that can be displayed in a Web browser.

`ConvertTo-Html [-InputObject <PSObject>] [[-Property] <Object[]>] [-As <String>] [-Fragment] [-PostContent <String[]>] [-PreContent <String[]>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to be represented in HTML. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER Property
Includes the specified properties of the objects in the HTML. The value of the Property parameter can be a new calculated property. The calculated property can be a scriptblock or a hash table. Valid key-value pairs are:
.PARAMETER As
Determines whether the object is formatted as a table or a list. Valid values are Table and List. The default value is Table.
.PARAMETER Fragment
Generates only an HTML table. The <HTML>, <HEAD>, <TITLE>, and <BODY> tags are omitted.
.PARAMETER PostContent
Specifies text to add after the closing </TABLE> tag. By default, there is no text in that position.
.PARAMETER PreContent
Specifies text to add before the opening <TABLE> tag. By default, there is no text in that position.
#>
function ConvertTo-Html { param([PSObject]$InputObject, [Object[]]$Property, [String]$As, [switch]$Fragment, [String[]]$PostContent, [String[]]$PreContent) }

<#
.SYNOPSIS
Converts an object to a JSON-formatted string.

`ConvertTo-Json [-InputObject] <Object> [-Depth <Int32>] [-Compress] [-EnumsAsStrings] [-AsArray] [-EscapeHandling <StringEscapeHandling>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to convert to JSON format. Enter a variable that contains the objects, or type a command or expression that gets the objects. You can also pipe an object to ConvertTo-Json.
.PARAMETER Depth
Specifies how many levels of contained objects are included in the JSON representation. The value can be any number from 0 to 100. The default value is 2. ConvertTo-Json emits a warning if the number of levels in an input object exceeds this number.
.PARAMETER Compress
Omits white space and indented formatting in the output string.
.PARAMETER EnumsAsStrings
Provides an alternative serialization option that converts all enumerations to their string representation.
.PARAMETER AsArray
Outputs the object in array brackets, even if the input is a single object.
.PARAMETER EscapeHandling
Controls how certain characters are escaped in the resulting JSON output. By default, only control characters (like newline) are escaped.
#>
function ConvertTo-Json { param([Object]$InputObject, [Int32]$Depth, [switch]$Compress, [switch]$EnumsAsStrings, [switch]$AsArray, [StringEscapeHandling]$EscapeHandling) }

<#
.SYNOPSIS
Creates an XML-based representation of an object.

`ConvertTo-Xml [-Depth <Int32>] [-InputObject] <PSObject> [-NoTypeInformation] [-As <String>] [<CommonParameters>]`
.PARAMETER Depth
Specifies how many levels of contained objects are included in the XML representation. The default value is 1.
.PARAMETER InputObject
Specifies the object to be converted. Enter a variable that contains the objects, or type a command or expression that gets the objects. You can also pipe objects to ConvertTo-Xml.
.PARAMETER NoTypeInformation
Omits the Type attribute from the object nodes.
.PARAMETER As
Determines the output format. The acceptable values for this parameter are:
#>
function ConvertTo-Xml { param([Int32]$Depth, [PSObject]$InputObject, [switch]$NoTypeInformation, [String]$As) }

<#
.SYNOPSIS
Starts an interactive debugging session with a runspace.

`Debug-Runspace [-Runspace] <Runspace> [-BreakAll] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Runspace
Specifies a runspace object. The simplest way to provide a value for this parameter is to specify a variable that contains the results of a filtered Get-Runspace command.
.PARAMETER BreakAll
Allows you to break immediately in the current location when the debugger attaches.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Runspace { param([Runspace]$Runspace, [switch]$BreakAll, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Starts an interactive debugging session with a runspace.

`Debug-Runspace [-Name] <String> [-BreakAll] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies a runspace by its name. You can run Get-Runspace to show the names of runspaces.
.PARAMETER BreakAll
Allows you to break immediately in the current location when the debugger attaches.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Runspace { param([String]$Name, [switch]$BreakAll, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Starts an interactive debugging session with a runspace.

`Debug-Runspace [-Id] <Int32> [-BreakAll] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the ID number of a runspace. You can run Get-Runspace to show runspace IDs.
.PARAMETER BreakAll
Allows you to break immediately in the current location when the debugger attaches.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Runspace { param([Int32]$Id, [switch]$BreakAll, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Starts an interactive debugging session with a runspace.

`Debug-Runspace [-InstanceId] <Guid> [-BreakAll] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies a runspace by its instance ID, a GUID that you can show by running Get-Runspace.
.PARAMETER BreakAll
Allows you to break immediately in the current location when the debugger attaches.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Runspace { param([Guid]$InstanceId, [switch]$BreakAll, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disables the breakpoints in the current console.

`Disable-PSBreakpoint [-PassThru] [-Breakpoint] <Breakpoint[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the enabled breakpoints. By default, this cmdlet does not generate any output.
.PARAMETER Breakpoint
Specifies the breakpoints to disable. Enter a variable that contains breakpoint objects or a command that gets breakpoint objects, such as a Get-PSBreakpoint command. You can also pipe breakpoint objects to the Disable-PSBreakpoint cmdlet.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disable-PSBreakpoint { param([switch]$PassThru, [Breakpoint[]]$Breakpoint, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disables the breakpoints in the current console.

`Disable-PSBreakpoint [-PassThru] [-Id] <Int32[]> [-Runspace <Runspace>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the enabled breakpoints. By default, this cmdlet does not generate any output.
.PARAMETER Id
Disables the breakpoints with the specified breakpoint IDs. Enter the IDs or a variable that contains the IDs. You cannot pipe IDs to Disable-PSBreakpoint.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disable-PSBreakpoint { param([switch]$PassThru, [Int32[]]$Id, [Runspace]$Runspace, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disables debugging on one or more runspaces, and releases any pending debugger stop.

`Disable-RunspaceDebug [[-RunspaceName] <String[]>] [<CommonParameters>]`
.PARAMETER RunspaceName
One or more Runspace names to be disabled.
#>
function Disable-RunspaceDebug { param([String[]]$RunspaceName) }

<#
.SYNOPSIS
Disables debugging on one or more runspaces, and releases any pending debugger stop.

`Disable-RunspaceDebug [-Runspace] <Runspace[]> [<CommonParameters>]`
.PARAMETER Runspace
One or more Runspace objects to be disabled.
#>
function Disable-RunspaceDebug { param([Runspace[]]$Runspace) }

<#
.SYNOPSIS
Disables debugging on one or more runspaces, and releases any pending debugger stop.

`Disable-RunspaceDebug [-RunspaceId] <Int32[]> [<CommonParameters>]`
.PARAMETER RunspaceId
One or more Runspace Id numbers to be disabled.
#>
function Disable-RunspaceDebug { param([Int32[]]$RunspaceId) }

<#
.SYNOPSIS
Disables debugging on one or more runspaces, and releases any pending debugger stop.

`Disable-RunspaceDebug [-RunspaceInstanceId] <Guid[]> [<CommonParameters>]`
.PARAMETER RunspaceInstanceId
One or more Runspace GUIDs to be disabled.
#>
function Disable-RunspaceDebug { param([Guid[]]$RunspaceInstanceId) }

<#
.SYNOPSIS
Disables debugging on one or more runspaces, and releases any pending debugger stop.

`Disable-RunspaceDebug [[-ProcessName] <String>] [[-AppDomainName] <String[]>] [<CommonParameters>]`
.PARAMETER ProcessName
The name of the process that hosts the PowerShell runspace.
.PARAMETER AppDomainName
The name of the application domain that hosts the PowerShell runspace.
#>
function Disable-RunspaceDebug { param([String]$ProcessName, [String[]]$AppDomainName) }

<#
.SYNOPSIS
Enables the breakpoints in the current console.

`Enable-PSBreakpoint [-PassThru] [-Breakpoint] <Breakpoint[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the breakpoint being enabled. By default, this cmdlet doesn't generate any output.
.PARAMETER Breakpoint
Specifies the breakpoints to enable. Provide a variable containing breakpoints or a command that gets breakpoint objects, such as Get-PSBreakpoint. You can also pipe breakpoint objects to Enable-PSBreakpoint.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Enable-PSBreakpoint { param([switch]$PassThru, [Breakpoint[]]$Breakpoint, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Enables the breakpoints in the current console.

`Enable-PSBreakpoint [-PassThru] [-Id] <Int32[]> [-Runspace <Runspace>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the breakpoint being enabled. By default, this cmdlet doesn't generate any output.
.PARAMETER Id
Specifies the Id numbers of the breakpoints to enable. The default value is all breakpoints. Provide the Id by number or in a variable. You can't pipe Id numbers to Enable-PSBreakpoint. To find the Id of a breakpoint, use the Get-PSBreakpoint cmdlet.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Enable-PSBreakpoint { param([switch]$PassThru, [Int32[]]$Id, [Runspace]$Runspace, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Enables debugging on runspaces where any breakpoint is preserved until a debugger is attached.

`Enable-RunspaceDebug [-BreakAll] [[-RunspaceName] <String[]>] [<CommonParameters>]`
.PARAMETER BreakAll
Causes any running command or script in the Runspace to stop in step mode, regardless of whether a debugger is currently attached. The script or command will remain stopped until a debugger is attached to debug the current stop point.
.PARAMETER RunspaceName
One or more Runspace names to be disabled.
#>
function Enable-RunspaceDebug { param([switch]$BreakAll, [String[]]$RunspaceName) }

<#
.SYNOPSIS
Enables debugging on runspaces where any breakpoint is preserved until a debugger is attached.

`Enable-RunspaceDebug [-BreakAll] [-Runspace] <Runspace[]> [<CommonParameters>]`
.PARAMETER BreakAll
Causes any running command or script in the Runspace to stop in step mode, regardless of whether a debugger is currently attached. The script or command will remain stopped until a debugger is attached to debug the current stop point.
.PARAMETER Runspace
One or more Runspace objects to be disabled.
#>
function Enable-RunspaceDebug { param([switch]$BreakAll, [Runspace[]]$Runspace) }

<#
.SYNOPSIS
Enables debugging on runspaces where any breakpoint is preserved until a debugger is attached.

`Enable-RunspaceDebug [-BreakAll] [-RunspaceId] <Int32[]> [<CommonParameters>]`
.PARAMETER BreakAll
Causes any running command or script in the Runspace to stop in step mode, regardless of whether a debugger is currently attached. The script or command will remain stopped until a debugger is attached to debug the current stop point.
.PARAMETER RunspaceId
One or more Runspace Id numbers to be disabled.
#>
function Enable-RunspaceDebug { param([switch]$BreakAll, [Int32[]]$RunspaceId) }

<#
.SYNOPSIS
Enables debugging on runspaces where any breakpoint is preserved until a debugger is attached.

`Enable-RunspaceDebug [-RunspaceInstanceId] <Guid[]> [<CommonParameters>]`
.PARAMETER RunspaceInstanceId
One or more Runspace GUIDs to be disabled.
#>
function Enable-RunspaceDebug { param([Guid[]]$RunspaceInstanceId) }

<#
.SYNOPSIS
Enables debugging on runspaces where any breakpoint is preserved until a debugger is attached.

`Enable-RunspaceDebug [[-ProcessName] <String>] [[-AppDomainName] <String[]>] [<CommonParameters>]`
.PARAMETER ProcessName
The name of the process that hosts the PowerShell runspace.
.PARAMETER AppDomainName
The name of the application domain that hosts the PowerShell runspace.
#>
function Enable-RunspaceDebug { param([String]$ProcessName, [String[]]$AppDomainName) }

<#
.SYNOPSIS
Exports information about currently defined aliases to a file.

`Export-Alias [-Path] <String> [[-Name] <String[]>] [-PassThru] [-As <ExportAliasFormat>] [-Append] [-Force] [-NoClobber] [-Description <String>] [-Scope <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the output file. Wildcards are permitted, but the resulting path value must resolve to a single file name.
.PARAMETER Name
Specifies the names as an array of the aliases to export. Wildcards are permitted.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER As
Specifies the output format. CSV is the default. The acceptable values for this parameter are:
.PARAMETER Append
Indicates that this cmdlet appends the output to the specified file, rather than overwriting the existing contents of that file.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER NoClobber
Indicates that this cmdlet prevents Export-Alias from overwriting any files, even if the Force parameter is used in the command.
.PARAMETER Description
Specifies the description of the exported file. The description appears as a comment at the top of the file, following the header information.
.PARAMETER Scope
Specifies the scope from which the aliases should be exported. The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Export-Alias { param([String]$Path, [String[]]$Name, [switch]$PassThru, [ExportAliasFormat]$As, [switch]$Append, [switch]$Force, [switch]$NoClobber, [String]$Description, [String]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Exports information about currently defined aliases to a file.

`Export-Alias -LiteralPath <String> [[-Name] <String[]>] [-PassThru] [-As <ExportAliasFormat>] [-Append] [-Force] [-NoClobber] [-Description <String>] [-Scope <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to the output file. Unlike Path, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies the names as an array of the aliases to export. Wildcards are permitted.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER As
Specifies the output format. CSV is the default. The acceptable values for this parameter are:
.PARAMETER Append
Indicates that this cmdlet appends the output to the specified file, rather than overwriting the existing contents of that file.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER NoClobber
Indicates that this cmdlet prevents Export-Alias from overwriting any files, even if the Force parameter is used in the command.
.PARAMETER Description
Specifies the description of the exported file. The description appears as a comment at the top of the file, following the header information.
.PARAMETER Scope
Specifies the scope from which the aliases should be exported. The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Export-Alias { param([String]$LiteralPath, [String[]]$Name, [switch]$PassThru, [ExportAliasFormat]$As, [switch]$Append, [switch]$Force, [switch]$NoClobber, [String]$Description, [String]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates an XML-based representation of an object or objects and stores it in a file.

`Export-Clixml [-Depth <Int32>] [-Path] <String> -InputObject <PSObject> [-Force] [-NoClobber] [-Encoding <Encoding>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Depth
Specifies how many levels of contained objects are included in the XML representation. The default value is 2.
.PARAMETER Path
Specifies the path to the file where the XML representation of the object will be stored.
.PARAMETER InputObject
Specifies the object to be converted. Enter a variable that contains the objects, or type a command or expression that gets the objects. You can also pipe objects to Export-Clixml.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER NoClobber
Indicates that the cmdlet doesn't overwrite the contents of an existing file. By default, if a file exists in the specified path, Export-Clixml overwrites the file without warning.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Export-Clixml { param([Int32]$Depth, [String]$Path, [PSObject]$InputObject, [switch]$Force, [switch]$NoClobber, [Encoding]$Encoding, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates an XML-based representation of an object or objects and stores it in a file.

`Export-Clixml [-Depth <Int32>] -LiteralPath <String> -InputObject <PSObject> [-Force] [-NoClobber] [-Encoding <Encoding>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Depth
Specifies how many levels of contained objects are included in the XML representation. The default value is 2.
.PARAMETER LiteralPath
Specifies the path to the file where the XML representation of the object will be stored. Unlike Path, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER InputObject
Specifies the object to be converted. Enter a variable that contains the objects, or type a command or expression that gets the objects. You can also pipe objects to Export-Clixml.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER NoClobber
Indicates that the cmdlet doesn't overwrite the contents of an existing file. By default, if a file exists in the specified path, Export-Clixml overwrites the file without warning.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Export-Clixml { param([Int32]$Depth, [String]$LiteralPath, [PSObject]$InputObject, [switch]$Force, [switch]$NoClobber, [Encoding]$Encoding, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Converts objects into a series of character-separated value (CSV) strings and saves the strings to a file.

`Export-Csv -InputObject <PSObject> [[-Path] <String>] [-LiteralPath <String>] [-Force] [-NoClobber] [-Encoding <Encoding>] [-Append] [[-Delimiter] <Char>] [-IncludeTypeInformation] [-NoTypeInformation] [-QuoteFields <String[]>] [-UseQuotes <QuoteKind>] [-NoHeader] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to export as CSV strings. Enter a variable that contains the objects or type a command or expression that gets the objects. You can also pipe objects to Export-Csv.
.PARAMETER Path
A required parameter that specifies the location to save the CSV output file.
.PARAMETER LiteralPath
Specifies the path to the CSV output file. Unlike Path, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, use single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Force
This parameter allows Export-Csv to overwrite files with the Read Only attribute.
.PARAMETER NoClobber
Use this parameter so that Export-Csv does not overwrite an existing file. By default, if the file exists in the specified path, Export-Csv overwrites the file without warning.
.PARAMETER Encoding
Specifies the encoding for the exported CSV file. The default value is utf8NoBOM.
.PARAMETER Append
Use this parameter so that Export-Csv adds CSV output to the end of the specified file. Without this parameter, Export-Csv replaces the file contents without warning.
.PARAMETER Delimiter
Specifies a delimiter to separate the property values. The default is a comma (,).
.PARAMETER IncludeTypeInformation
When this parameter is used the first line of the CSV output contains #TYPE followed by the fully qualified name of the object type. For example, #TYPE System.Diagnostics.Process.
.PARAMETER NoTypeInformation
Removes the #TYPE information header from the output. This parameter became the default in PowerShell 6.0 and is included for backwards compatibility.
.PARAMETER QuoteFields
Specifies the names of the columns that should be quoted. When this parameter is used, only the specified columns are quoted. This parameter was added in PowerShell 7.0.
.PARAMETER UseQuotes
Specifies when quotes are used in the CSV files. Possible values are:
.PARAMETER NoHeader
When this parameter is used, the cmdlet doesn't write a header row containing the column names to the output.
.PARAMETER WhatIf
Prevents the cmdlet from being processed or making changes. The output shows what would happen if the cmdlet were run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Export-Csv { param([PSObject]$InputObject, [String]$Path, [String]$LiteralPath, [switch]$Force, [switch]$NoClobber, [Encoding]$Encoding, [switch]$Append, [Char]$Delimiter, [switch]$IncludeTypeInformation, [switch]$NoTypeInformation, [String[]]$QuoteFields, [QuoteKind]$UseQuotes, [switch]$NoHeader, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Converts objects into a series of character-separated value (CSV) strings and saves the strings to a file.

`Export-Csv -InputObject <PSObject> [[-Path] <String>] [-LiteralPath <String>] [-Force] [-NoClobber] [-Encoding <Encoding>] [-Append] [-UseCulture] [-IncludeTypeInformation] [-NoTypeInformation] [-QuoteFields <String[]>] [-UseQuotes <QuoteKind>] [-NoHeader] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to export as CSV strings. Enter a variable that contains the objects or type a command or expression that gets the objects. You can also pipe objects to Export-Csv.
.PARAMETER Path
A required parameter that specifies the location to save the CSV output file.
.PARAMETER LiteralPath
Specifies the path to the CSV output file. Unlike Path, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, use single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Force
This parameter allows Export-Csv to overwrite files with the Read Only attribute.
.PARAMETER NoClobber
Use this parameter so that Export-Csv does not overwrite an existing file. By default, if the file exists in the specified path, Export-Csv overwrites the file without warning.
.PARAMETER Encoding
Specifies the encoding for the exported CSV file. The default value is utf8NoBOM.
.PARAMETER Append
Use this parameter so that Export-Csv adds CSV output to the end of the specified file. Without this parameter, Export-Csv replaces the file contents without warning.
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER IncludeTypeInformation
When this parameter is used the first line of the CSV output contains #TYPE followed by the fully qualified name of the object type. For example, #TYPE System.Diagnostics.Process.
.PARAMETER NoTypeInformation
Removes the #TYPE information header from the output. This parameter became the default in PowerShell 6.0 and is included for backwards compatibility.
.PARAMETER QuoteFields
Specifies the names of the columns that should be quoted. When this parameter is used, only the specified columns are quoted. This parameter was added in PowerShell 7.0.
.PARAMETER UseQuotes
Specifies when quotes are used in the CSV files. Possible values are:
.PARAMETER NoHeader
When this parameter is used, the cmdlet doesn't write a header row containing the column names to the output.
.PARAMETER WhatIf
Prevents the cmdlet from being processed or making changes. The output shows what would happen if the cmdlet were run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Export-Csv { param([PSObject]$InputObject, [String]$Path, [String]$LiteralPath, [switch]$Force, [switch]$NoClobber, [Encoding]$Encoding, [switch]$Append, [switch]$UseCulture, [switch]$IncludeTypeInformation, [switch]$NoTypeInformation, [String[]]$QuoteFields, [QuoteKind]$UseQuotes, [switch]$NoHeader, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Saves formatting data from the current session in a formatting file.

`Export-FormatData -InputObject <ExtendedTypeDefinition[]> -Path <String> [-Force] [-NoClobber] [-IncludeScriptBlock] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the format data objects to be exported. Enter a variable that contains the objects or a command that gets the objects, such as a Get-FormatData command. You can also pipe the objects from Get-FormatData to Export-FormatData.
.PARAMETER Path
Specifies a location for the output file. Enter a path (optional) and file name with a format.ps1xml file name extension. If you omit the path, Export-FormatData creates the file in the current directory.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER NoClobber
Indicates that the cmdlet does not overwrite existing files. By default, Export-FormatData overwrites files without warning unless the file has the read-only attribute.
.PARAMETER IncludeScriptBlock
Indicates whether scriptblocks in the format data are exported.
#>
function Export-FormatData { param([ExtendedTypeDefinition[]]$InputObject, [String]$Path, [switch]$Force, [switch]$NoClobber, [switch]$IncludeScriptBlock) }

<#
.SYNOPSIS
Saves formatting data from the current session in a formatting file.

`Export-FormatData -InputObject <ExtendedTypeDefinition[]> -LiteralPath <String> [-Force] [-NoClobber] [-IncludeScriptBlock] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the format data objects to be exported. Enter a variable that contains the objects or a command that gets the objects, such as a Get-FormatData command. You can also pipe the objects from Get-FormatData to Export-FormatData.
.PARAMETER LiteralPath
Specifies a location for the output file. Unlike the Path parameter, the value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER NoClobber
Indicates that the cmdlet does not overwrite existing files. By default, Export-FormatData overwrites files without warning unless the file has the read-only attribute.
.PARAMETER IncludeScriptBlock
Indicates whether scriptblocks in the format data are exported.
#>
function Export-FormatData { param([ExtendedTypeDefinition[]]$InputObject, [String]$LiteralPath, [switch]$Force, [switch]$NoClobber, [switch]$IncludeScriptBlock) }

<#
.SYNOPSIS
Exports commands from another session and saves them in a PowerShell module.

`Export-PSSession [-OutputModule] <String> [-Force] [-Encoding <Encoding>] [[-CommandName] <String[]>] [-AllowClobber] [-ArgumentList <Object[]>] [-CommandType <CommandTypes>] [-Module <String[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [[-FormatTypeName] <String[]>] [-Certificate <X509Certificate2>] [-Session] <PSSession> [<CommonParameters>]`
.PARAMETER OutputModule
Specifies an optional path and name for the module created by Export-PSSession. The default path is $HOME\Documents\WindowsPowerShell\Modules. This parameter is required.
.PARAMETER Force
Overwrites one or more existing output files, even if the file has the read-only attribute.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER CommandName
Exports only the commands with the specified names or name patterns. Wildcards are permitted. Use CommandName or its alias, Name.
.PARAMETER AllowClobber
Exports the specified commands, even if they have the same names as commands in the current session.
.PARAMETER ArgumentList
Exports the variant of the command that results from using the specified arguments (parameter values).
.PARAMETER CommandType
Exports only the specified types of command objects. Use CommandType or its alias, Type.
.PARAMETER Module
Exports only the commands in the specified PowerShell snap-ins and modules. Enter the snap-in and module names. Wildcards are not permitted.
.PARAMETER FullyQualifiedModule
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER FormatTypeName
Exports formatting instructions only for the specified Microsoft .NET Framework types. Enter the type names. By default, Export-PSSession exports formatting instructions for all .NET Framework types that are not in the System.Management.Automation namespace.
.PARAMETER Certificate
Specifies the client certificate that is used to sign the format files (*.Format.ps1xml) or script module files (.psm1) in the module that Export-PSSession creates. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER Session
Specifies the PSSession from which the commands are exported. Enter a variable that contains a session object or a command that gets a session object, such as a Get-PSSession command. This parameter is required.
#>
function Export-PSSession { param([String]$OutputModule, [switch]$Force, [Encoding]$Encoding, [String[]]$CommandName, [switch]$AllowClobber, [Object[]]$ArgumentList, [CommandTypes]$CommandType, [String[]]$Module, [ModuleSpecification[]]$FullyQualifiedModule, [String[]]$FormatTypeName, [X509Certificate2]$Certificate, [PSSession]$Session) }

<#
.SYNOPSIS
Uses a customized view to format the output.

`Format-Custom [[-Property] <Object[]>] [-ExcludeProperty <string[]>] [-Depth <Int32>] [-GroupBy <Object>] [-View <String>] [-ShowError] [-DisplayError] [-Force] [-Expand <String>] [-InputObject <PSObject>] [<CommonParameters>]`
.PARAMETER Property
Specifies the object properties that appear in the display and the order in which they appear. Wildcards are permitted.
.PARAMETER ExcludeProperty
Specifies the properties that you don't want to display in the table. Type one or more property names, separated by commas. Wildcards are permitted. You can combine the ExcludeProperty parameter with the Property parameter to limit the properties that are displayed.
.PARAMETER Depth
Specifies the number of columns in the display.
.PARAMETER GroupBy
Formats the output in groups based on a shared property or value. Enter an expression or a property of the output. The GroupBy parameter expects that the objects are sorted. Use the Sort-Object cmdlet before using Format-Custom to group the objects.
.PARAMETER View
Specifies the name of an alternate format or view. If you omit this parameter, Format-Custom uses a default custom view. You cannot use the Property and View parameters in the same command.
.PARAMETER ShowError
Sends errors through the pipeline. This parameter is rarely used, but can be used as a debugging aid when you are formatting expressions in a Format-Custom command, and the expressions do not appear to be working.
.PARAMETER DisplayError
Displays errors at the command line. This parameter is rarely used, but can be used as a debugging aid when you are formatting expressions in a Format-Custom command, and the expressions do not appear to be working.
.PARAMETER Force
Directs the cmdlet to display all of the error information. Use with the DisplayError or ShowError parameters. By default, when an error object is written to the error or display streams, only some of the error information is displayed.
.PARAMETER Expand
Formats the collection object, as well as the objects in the collection. This parameter is designed to format objects that support the System.Collections.ICollection interface. The default value is EnumOnly.
.PARAMETER InputObject
Specifies the objects to be formatted. Enter a variable that contains the objects or type a command or expression that gets the objects.
#>
function Format-Custom { param([Object[]]$Property, [string[]]$ExcludeProperty, [Int32]$Depth, [Object]$GroupBy, [String]$View, [switch]$ShowError, [switch]$DisplayError, [switch]$Force, [String]$Expand, [PSObject]$InputObject) }

<#
.SYNOPSIS
Displays a file or other input as hexadecimal.

`Format-Hex [-Path] <String[]> [-Count <Int64>] [-Offset <Int64>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to files. Use a dot (.) to specify the current location. The wildcard character (*) is accepted and can be used to specify all the items in a location. If the Path parameter includes escape characters, enclose the path in single quotation marks. To specify multiple paths to files, separate the paths with a comma.
.PARAMETER Count
This represents the number of bytes to include in the hex output.
.PARAMETER Offset
This represents the number of bytes to skip from being part of the hex output.
#>
function Format-Hex { param([String[]]$Path, [Int64]$Count, [Int64]$Offset) }

<#
.SYNOPSIS
Displays a file or other input as hexadecimal.

`Format-Hex -LiteralPath <String[]> [-Count <Int64>] [-Offset <Int64>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the complete path to a file. The value of LiteralPath is used exactly as it is typed. This parameter does not accept wildcard characters. To specify multiple paths to files, separate the paths with a comma. If the LiteralPath parameter includes escape characters, enclose the path in single quotation marks. PowerShell does not interpret any characters in a single quoted string as escape sequences. For more information, see about_Quoting_Rules.
.PARAMETER Count
This represents the number of bytes to include in the hex output.
.PARAMETER Offset
This represents the number of bytes to skip from being part of the hex output.
#>
function Format-Hex { param([String[]]$LiteralPath, [Int64]$Count, [Int64]$Offset) }

<#
.SYNOPSIS
Displays a file or other input as hexadecimal.

`Format-Hex -InputObject <PSObject> [-Encoding <Encoding>] [-Count <Int64>] [-Offset <Int64>] [-Raw] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to be formatted. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER Encoding
Specifies the encoding of the input strings. This only applies to [string] input. The parameter has no effect on numeric types. The output value is always utf8NoBOM.
.PARAMETER Count
This represents the number of bytes to include in the hex output.
.PARAMETER Offset
This represents the number of bytes to skip from being part of the hex output.
.PARAMETER Raw
This parameter no longer does anything. It is retained for script compatibility.
#>
function Format-Hex { param([PSObject]$InputObject, [Encoding]$Encoding, [Int64]$Count, [Int64]$Offset, [switch]$Raw) }

<#
.SYNOPSIS
Formats the output as a list of properties in which each property appears on a new line.

`Format-List [[-Property] <Object[]>] [-ExcludeProperty <string[]>] [-GroupBy <Object>] [-View <string>] [-ShowError] [-DisplayError] [-Force] [-Expand <string>] [-InputObject <psobject>] [<CommonParameters>]`
.PARAMETER Property
Specifies the object properties that appear in the display and the order in which they appear. Wildcards are permitted.
.PARAMETER ExcludeProperty
Specifies the properties that you don't want to display in the table. Type one or more property names, separated by commas. Wildcards are permitted. You can combine the ExcludeProperty parameter with the Property parameter to limit the properties that are displayed.
.PARAMETER GroupBy
Specifies the output in groups based on a shared property or value. Enter an expression or a property of the output. The GroupBy parameter expects that the objects are sorted. Use the Sort-Object cmdlet before using Format-List to group the objects.
.PARAMETER View
Specifies the name of an alternate list format or view. You cannot use the Property and View parameters in the same command.
.PARAMETER ShowError
Indicates that the cmdlet sends errors through the pipeline. This parameter is rarely used, but can be used as a debugging aid when you are formatting expressions in a Format-List command, and the expressions do not appear to be working.
.PARAMETER DisplayError
Indicates that this cmdlet displays errors at the command line. This parameter is rarely used, but can be used as a debugging aid when you are formatting expressions in a Format-List command, and the expressions do not appear to be working.
.PARAMETER Force
Indicates that this cmdlet displays all the error information. Use with the DisplayError or ShowError parameter. By default, when an error object is written to the error or display streams, only some error information is displayed.
.PARAMETER Expand
Specifies the formatted collection object, as well as the objects in the collection. This parameter is designed to format objects that support the System.Collections.ICollection interface. The default value is EnumOnly. The acceptable values for this parameter are:
.PARAMETER InputObject
Specifies the objects to be formatted. Enter a variable that contains the objects or type a command or expression that gets the objects.
#>
function Format-List { param([Object[]]$Property, [string[]]$ExcludeProperty, [Object]$GroupBy, [string]$View, [switch]$ShowError, [switch]$DisplayError, [switch]$Force, [string]$Expand, [psobject]$InputObject) }

<#
.SYNOPSIS
Formats the output as a table.

`Format-Table [[-Property] <Object[]>] [-AutoSize] [-RepeatHeader] [-HideTableHeaders] [-Wrap] [-ExcludeProperty <string[]>] [-GroupBy <Object>] [-View <string>] [-ShowError] [-DisplayError] [-Force] [-Expand <string>] [-InputObject <psobject>] [<CommonParameters>]`
.PARAMETER Property
Specifies the object properties that appear in the display and the order in which they appear. Type one or more property names, separated by commas, or use a hash table to display a calculated property. Wildcards are permitted.
.PARAMETER AutoSize
Indicates that the cmdlet adjusts the column size and number of columns based on the width of the data. By default, the column size and number are determined by the view.
.PARAMETER RepeatHeader
Repeats displaying the header of a table after every screen full. The repeated header is useful when the output is piped to a pager such as less or more or paging with a screen reader.
.PARAMETER HideTableHeaders
Omits the column headings from the table.
.PARAMETER Wrap
Displays text that exceeds the column width on the next line. By default, text that exceeds the column width is truncated.
.PARAMETER ExcludeProperty
Specifies the properties that you don't want to display in the table. Type one or more property names, separated by commas. Wildcards are permitted. You can combine the ExcludeProperty parameter with the Property parameter to limit the properties that are displayed.
.PARAMETER GroupBy
Specifies sorted output in separate tables based on a property value. For example, you can use GroupBy to list services in separate tables based on their status.
.PARAMETER View
Beginning in PowerShell 6, the default views are defined in PowerShell C# source code. The *.format.ps1xml files from PowerShell 5.1 and earlier versions don't exist in PowerShell 6 and later versions.
.PARAMETER ShowError
This parameter sends errors through the pipeline. This parameter can be used as a debugging aid when you're formatting expressions in a Format-Table command and need to troubleshoot the expressions.
.PARAMETER DisplayError
Indicates that the cmdlet displays errors on the command line. This parameter can be used as a debugging aid when you're formatting expressions in a Format-Table command and need to troubleshoot the expressions.
.PARAMETER Force
Indicates that the cmdlet directs the cmdlet to display all the error information. Use with the DisplayError or ShowError parameter. By default, when an error object is written to the error or display streams, only some error information is displayed.
.PARAMETER Expand
Specifies the format of the collection object and the objects in the collection. This parameter is designed to format objects that support the ICollection(System.Collections) interface. The default value is EnumOnly. The acceptable values for this parameter are as follows:
.PARAMETER InputObject
Specifies the objects to format. Enter a variable that contains the objects, or type a command or expression that gets the objects.
#>
function Format-Table { param([Object[]]$Property, [switch]$AutoSize, [switch]$RepeatHeader, [switch]$HideTableHeaders, [switch]$Wrap, [string[]]$ExcludeProperty, [Object]$GroupBy, [string]$View, [switch]$ShowError, [switch]$DisplayError, [switch]$Force, [string]$Expand, [psobject]$InputObject) }

<#
.SYNOPSIS
Formats objects as a wide table that displays only one property of each object.

`Format-Wide [[-Property] <Object[]>] [-AutoSize] [-RepeatHeader] [-HideTableHeaders] [-Wrap] [-ExcludeProperty <string[]>] [-GroupBy <Object>] [-View <string>] [-ShowError] [-DisplayError] [-Force] [-Expand <string>] [-InputObject <psobject>] [<CommonParameters>]`
.PARAMETER Property
Specifies the object property that appears in the display. Wildcards are permitted.
.PARAMETER AutoSize
Adjusts the column size and number of columns based on the width of the data. By default, the column size and number are determined by the view. You cannot use the AutoSize and Column parameters in the same command.
.PARAMETER ExcludeProperty
Specifies the properties that you don't want to display in the table. Type one or more property names, separated by commas. Wildcards are permitted. You can combine the ExcludeProperty parameter with the Property parameter to limit the properties that are displayed.
.PARAMETER GroupBy
Formats the output in groups based on a shared property or value. Enter an expression or a property of the output. The GroupBy parameter expects that the objects are sorted. Use the Sort-Object cmdlet before using Format-Wide to group the objects.
.PARAMETER View
Specifies the name of an alternate table format or view. You cannot use the Property and View parameters in the same command.
.PARAMETER ShowError
Sends errors through the pipeline. This parameter is rarely used, but can be used as a debugging aid when you are formatting expressions in a Format-Wide command, and the expressions do not appear to be working.
.PARAMETER DisplayError
Displays errors at the command line. This parameter is rarely used, but can be used as a debugging aid when you are formatting expressions in a Format-Wide command, and the expressions do not appear to be working.
.PARAMETER Force
Indicates that this cmdlet overrides restrictions that prevent the command from succeeding, just so the changes do not compromise security. For example, Force will override the read-only attribute or create directories to complete a file path, but it will not attempt to change file permissions.
.PARAMETER Expand
Formats the collection object, as well as the objects in the collection. This parameter is designed to format objects that support the System.Collections.ICollection interface. The default value is EnumOnly.
.PARAMETER InputObject
Specifies the objects to format. Enter a variable that contains the objects, or type a command or expression that gets the objects.
#>
function Format-Wide { param([Object[]]$Property, [switch]$AutoSize, [switch]$RepeatHeader, [switch]$HideTableHeaders, [switch]$Wrap, [string[]]$ExcludeProperty, [Object]$GroupBy, [string]$View, [switch]$ShowError, [switch]$DisplayError, [switch]$Force, [string]$Expand, [psobject]$InputObject) }

<#
.SYNOPSIS
Gets the aliases for the current session.

`Get-Alias [[-Name] <String[]>] [-Exclude <String[]>] [-Scope <String>] [<CommonParameters>]`
.PARAMETER Name
Specifies the aliases that this cmdlet gets. Wildcards are permitted. By default, Get-Alias retrieves all aliases defined for the current session. The parameter name Name is optional. You can also pipe alias names to Get-Alias.
.PARAMETER Exclude
Omits the specified items. The value of this parameter qualifies the Name and Definition parameters. Enter a name, a definition, or a pattern, such as "s*". Wildcards are permitted.
.PARAMETER Scope
Specifies the scope for which this cmdlet gets aliases. The acceptable values for this parameter are:
#>
function Get-Alias { param([String[]]$Name, [String[]]$Exclude, [String]$Scope) }

<#
.SYNOPSIS
Gets the aliases for the current session.

`Get-Alias [-Exclude <String[]>] [-Scope <String>] [-Definition <String[]>] [<CommonParameters>]`
.PARAMETER Exclude
Omits the specified items. The value of this parameter qualifies the Name and Definition parameters. Enter a name, a definition, or a pattern, such as "s*". Wildcards are permitted.
.PARAMETER Scope
Specifies the scope for which this cmdlet gets aliases. The acceptable values for this parameter are:
.PARAMETER Definition
Gets the aliases for the specified item. Enter the name of a cmdlet, function, script, file, or executable file.
#>
function Get-Alias { param([String[]]$Exclude, [String]$Scope, [String[]]$Definition) }

<#
.SYNOPSIS
Gets the current culture set in the operating system.

`Get-Culture [-NoUserOverrides] [<CommonParameters>]`
.PARAMETER NoUserOverrides
Ignore user changes for current culture.
#>
function Get-Culture { param([switch]$NoUserOverrides) }

<#
.SYNOPSIS
Gets the current culture set in the operating system.

`Get-Culture [-Name <String[]>] [-NoUserOverrides] [<CommonParameters>]`
.PARAMETER Name
Retrieve a specific culture based on the name.
.PARAMETER NoUserOverrides
Ignore user changes for current culture.
#>
function Get-Culture { param([String[]]$Name, [switch]$NoUserOverrides) }

<#
.SYNOPSIS
Gets the current culture set in the operating system.

`Get-Culture [-ListAvailable] [<CommonParameters>]`
.PARAMETER ListAvailable
Retrieves all cultures supported by the current operating system.
#>
function Get-Culture { param([switch]$ListAvailable) }

<#
.SYNOPSIS
Gets the current date and time.

`Get-Date [[-Date] <DateTime>] [-Year <Int32>] [-Month <Int32>] [-Day <Int32>] [-Hour <Int32>] [-Minute <Int32>] [-Second <Int32>] [-Millisecond <Int32>] [-DisplayHint <DisplayHintType>] [-Format <String>] [-AsUTC] [<CommonParameters>]`
.PARAMETER Date
Specifies a date and time. Time is optional and if not specified, returns 00:00:00. Enter the date and time in a format that is standard for the currently selected locale. You can change the current locale using the Set-Culture cmdlet.
.PARAMETER Year
Specifies the year that is displayed. Enter a value from 1 to 9999.
.PARAMETER Month
Specifies the month that is displayed. Enter a value from 1 to 12.
.PARAMETER Day
Specifies the day of the month that is displayed. Enter a value from 1 to 31.
.PARAMETER Hour
Specifies the hour that is displayed. Enter a value from 0 to 23.
.PARAMETER Minute
Specifies the minute that is displayed. Enter a value from 0 to 59.
.PARAMETER Second
Specifies the second that is displayed. Enter a value from 0 to 59.
.PARAMETER Millisecond
Specifies the milliseconds in the date. Enter a value from 0 to 999.
.PARAMETER DisplayHint
Determines which elements of the date and time are displayed.
.PARAMETER Format
Displays the date and time in the Microsoft .NET Framework format indicated by the format specifier. The Format parameter outputs a String object.
.PARAMETER AsUTC
Converts the date value to the equivalent time in UTC.
#>
function Get-Date { param([DateTime]$Date, [Int32]$Year, [Int32]$Month, [Int32]$Day, [Int32]$Hour, [Int32]$Minute, [Int32]$Second, [Int32]$Millisecond, [DisplayHintType]$DisplayHint, [String]$Format, [switch]$AsUTC) }

<#
.SYNOPSIS
Gets the current date and time.

`Get-Date [[-Date] <DateTime>] [-Year <Int32>] [-Month <Int32>] [-Day <Int32>] [-Hour <Int32>] [-Minute <Int32>] [-Second <Int32>] [-Millisecond <Int32>] [-DisplayHint <DisplayHintType>] -UFormat <String> [<CommonParameters>]`
.PARAMETER Date
Specifies a date and time. Time is optional and if not specified, returns 00:00:00. Enter the date and time in a format that is standard for the currently selected locale. You can change the current locale using the Set-Culture cmdlet.
.PARAMETER Year
Specifies the year that is displayed. Enter a value from 1 to 9999.
.PARAMETER Month
Specifies the month that is displayed. Enter a value from 1 to 12.
.PARAMETER Day
Specifies the day of the month that is displayed. Enter a value from 1 to 31.
.PARAMETER Hour
Specifies the hour that is displayed. Enter a value from 0 to 23.
.PARAMETER Minute
Specifies the minute that is displayed. Enter a value from 0 to 59.
.PARAMETER Second
Specifies the second that is displayed. Enter a value from 0 to 59.
.PARAMETER Millisecond
Specifies the milliseconds in the date. Enter a value from 0 to 999.
.PARAMETER DisplayHint
Determines which elements of the date and time are displayed.
.PARAMETER UFormat
Displays the date and time in Unix format. The UFormat parameter outputs a string object.
#>
function Get-Date { param([DateTime]$Date, [Int32]$Year, [Int32]$Month, [Int32]$Day, [Int32]$Hour, [Int32]$Minute, [Int32]$Second, [Int32]$Millisecond, [DisplayHintType]$DisplayHint, [String]$UFormat) }

<#
.SYNOPSIS
Gets the current date and time.

`Get-Date -UnixTimeSeconds <Int64> [-Year <Int32>] [-Month <Int32>] [-Day <Int32>] [-Hour <Int32>] [-Minute <Int32>] [-Second <Int32>] [-Millisecond <Int32>] [-DisplayHint <DisplayHintType>] [-Format <String>] [-AsUTC] [<CommonParameters>]`
.PARAMETER UnixTimeSeconds
Date and time represented in seconds since January 1, 1970, 0:00:00.
.PARAMETER Year
Specifies the year that is displayed. Enter a value from 1 to 9999.
.PARAMETER Month
Specifies the month that is displayed. Enter a value from 1 to 12.
.PARAMETER Day
Specifies the day of the month that is displayed. Enter a value from 1 to 31.
.PARAMETER Hour
Specifies the hour that is displayed. Enter a value from 0 to 23.
.PARAMETER Minute
Specifies the minute that is displayed. Enter a value from 0 to 59.
.PARAMETER Second
Specifies the second that is displayed. Enter a value from 0 to 59.
.PARAMETER Millisecond
Specifies the milliseconds in the date. Enter a value from 0 to 999.
.PARAMETER DisplayHint
Determines which elements of the date and time are displayed.
.PARAMETER Format
Displays the date and time in the Microsoft .NET Framework format indicated by the format specifier. The Format parameter outputs a String object.
.PARAMETER AsUTC
Converts the date value to the equivalent time in UTC.
#>
function Get-Date { param([Int64]$UnixTimeSeconds, [Int32]$Year, [Int32]$Month, [Int32]$Day, [Int32]$Hour, [Int32]$Minute, [Int32]$Second, [Int32]$Millisecond, [DisplayHintType]$DisplayHint, [String]$Format, [switch]$AsUTC) }

<#
.SYNOPSIS
Gets the current date and time.

`Get-Date -UnixTimeSeconds <Int64> [-Year <Int32>] [-Month <Int32>] [-Day <Int32>] [-Hour <Int32>] [-Minute <Int32>] [-Second <Int32>] [-Millisecond <Int32>] [-DisplayHint <DisplayHintType>] -UFormat <String> [<CommonParameters>]`
.PARAMETER UnixTimeSeconds
Date and time represented in seconds since January 1, 1970, 0:00:00.
.PARAMETER Year
Specifies the year that is displayed. Enter a value from 1 to 9999.
.PARAMETER Month
Specifies the month that is displayed. Enter a value from 1 to 12.
.PARAMETER Day
Specifies the day of the month that is displayed. Enter a value from 1 to 31.
.PARAMETER Hour
Specifies the hour that is displayed. Enter a value from 0 to 23.
.PARAMETER Minute
Specifies the minute that is displayed. Enter a value from 0 to 59.
.PARAMETER Second
Specifies the second that is displayed. Enter a value from 0 to 59.
.PARAMETER Millisecond
Specifies the milliseconds in the date. Enter a value from 0 to 999.
.PARAMETER DisplayHint
Determines which elements of the date and time are displayed.
.PARAMETER UFormat
Displays the date and time in Unix format. The UFormat parameter outputs a string object.
#>
function Get-Date { param([Int64]$UnixTimeSeconds, [Int32]$Year, [Int32]$Month, [Int32]$Day, [Int32]$Hour, [Int32]$Minute, [Int32]$Second, [Int32]$Millisecond, [DisplayHintType]$DisplayHint, [String]$UFormat) }

<#
.SYNOPSIS
Gets and displays the most recent error messages from the current session.

`Get-Error [[-Newest] <Int32>] [<CommonParameters>]`
.PARAMETER Newest
Specifies the number of errors to display that have occurred in the current session.
#>
function Get-Error { param([Int32]$Newest) }

<#
.SYNOPSIS
Gets and displays the most recent error messages from the current session.

`Get-Error [-InputObject <PSObject>] [<CommonParameters>]`
.PARAMETER InputObject
This parameter is used for pipeline input.
#>
function Get-Error { param([PSObject]$InputObject) }

<#
.SYNOPSIS
Gets the events in the event queue.

`Get-Event [[-SourceIdentifier] <String>] [<CommonParameters>]`
.PARAMETER SourceIdentifier
Specifies source identifiers for which this cmdlet gets events. The default is all events in the event queue. Wildcards are not permitted.
#>
function Get-Event { param([String]$SourceIdentifier) }

<#
.SYNOPSIS
Gets the events in the event queue.

`Get-Event [-EventIdentifier] <Int32> [<CommonParameters>]`
.PARAMETER EventIdentifier
Specifies the event identifiers for which this cmdlet gets events.
#>
function Get-Event { param([Int32]$EventIdentifier) }

<#
.SYNOPSIS
Gets the event subscribers in the current session.

`Get-EventSubscriber [[-SourceIdentifier] <String>] [-Force] [<CommonParameters>]`
.PARAMETER SourceIdentifier
Specifies the SourceIdentifier property value that gets only the event subscribers. By default, Get-EventSubscriber gets all event subscribers in the session. Wildcards are not permitted. This parameter is case-sensitive.
.PARAMETER Force
Indicates that this cmdlet gets all event subscribers, including subscribers for events that are hidden by using the SupportEvent parameter of Register-ObjectEvent, Register-WmiEvent, and Register-EngineEvent.
#>
function Get-EventSubscriber { param([String]$SourceIdentifier, [switch]$Force) }

<#
.SYNOPSIS
Gets the event subscribers in the current session.

`Get-EventSubscriber [-SubscriptionId] <Int32> [-Force] [<CommonParameters>]`
.PARAMETER SubscriptionId
Specifies the subscription identifier that this cmdlet gets. By default, Get-EventSubscriber gets all event subscribers in the session.
.PARAMETER Force
Indicates that this cmdlet gets all event subscribers, including subscribers for events that are hidden by using the SupportEvent parameter of Register-ObjectEvent, Register-WmiEvent, and Register-EngineEvent.
#>
function Get-EventSubscriber { param([Int32]$SubscriptionId, [switch]$Force) }

<#
.SYNOPSIS
Computes the hash value for a file by using a specified hash algorithm.

`Get-FileHash [-Path] <String[]> [[-Algorithm] <String>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to one or more files as an array. Wildcard characters are permitted.
.PARAMETER Algorithm
Specifies the cryptographic hash function to use for computing the hash value of the contents of the specified file or stream. A cryptographic hash function has the property that it is infeasible to find two different files with the same hash value. Hash functions are commonly used with digital signatures and for data integrity. The acceptable values for this parameter are:
#>
function Get-FileHash { param([String[]]$Path, [String]$Algorithm) }

<#
.SYNOPSIS
Computes the hash value for a file by using a specified hash algorithm.

`Get-FileHash [-LiteralPath] <String[]> [[-Algorithm] <String>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to a file. Unlike the Path parameter, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcard characters. If the path includes escape characters, enclose the path in single quotation marks. Single quotation marks instruct PowerShell not to interpret characters as escape sequences.
.PARAMETER Algorithm
Specifies the cryptographic hash function to use for computing the hash value of the contents of the specified file or stream. A cryptographic hash function has the property that it is infeasible to find two different files with the same hash value. Hash functions are commonly used with digital signatures and for data integrity. The acceptable values for this parameter are:
#>
function Get-FileHash { param([String[]]$LiteralPath, [String]$Algorithm) }

<#
.SYNOPSIS
Computes the hash value for a file by using a specified hash algorithm.

`Get-FileHash [-InputStream] <Stream> [[-Algorithm] <String>] [<CommonParameters>]`
.PARAMETER InputStream
Specifies the input stream.
.PARAMETER Algorithm
Specifies the cryptographic hash function to use for computing the hash value of the contents of the specified file or stream. A cryptographic hash function has the property that it is infeasible to find two different files with the same hash value. Hash functions are commonly used with digital signatures and for data integrity. The acceptable values for this parameter are:
#>
function Get-FileHash { param([Stream]$InputStream, [String]$Algorithm) }

<#
.SYNOPSIS
Gets the formatting data in the current session.

`Get-FormatData [[-TypeName] <String[]>] [-PowerShellVersion <Version>] [<CommonParameters>]`
.PARAMETER TypeName
Specifies the type names that this cmdlet gets for the formatting data. Enter the type names. Wildcards are permitted.
.PARAMETER PowerShellVersion
Specify the version of PowerShell this cmdlet gets for the formatting data. Enter a two digit number separated by a period.
#>
function Get-FormatData { param([String[]]$TypeName, [Version]$PowerShellVersion) }

<#
.SYNOPSIS
Gets an object that represents the current host program.

`Get-Host [<CommonParameters>]`
#>
function Get-Host { param() }

<#
.SYNOPSIS
Returns the current colors and styles used for rendering Markdown content in the console.

`Get-MarkdownOption [<CommonParameters>]`
#>
function Get-MarkdownOption { param() }

<#
.SYNOPSIS
Gets the properties and methods of objects.

`Get-Member [-InputObject <PSObject>] [[-Name] <String[]>] [-MemberType <PSMemberTypes>] [-View <PSMemberViewTypes>] [-Static] [-Force] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object whose members are retrieved.
.PARAMETER Name
Specifies the names of one or more properties or methods of the object. Get-Member gets only the specified properties and methods.
.PARAMETER MemberType
Specifies the member type that this cmdlet gets. The default is All.
.PARAMETER View
Specifies that this cmdlet gets only particular types properties and methods. Specify one or more of the values. The default is Adapted, Extended.
.PARAMETER Static
Indicates that this cmdlet gets only the static properties and methods of the object. Static properties and methods are defined on the class of objects, not on any particular instance of the class.
.PARAMETER Force
Adds the intrinsic members and the compiler-generated get_ and set_ methods to the display. The following list describes the properties that are added when you use the Force parameter:
#>
function Get-Member { param([PSObject]$InputObject, [String[]]$Name, [PSMemberTypes]$MemberType, [PSMemberViewTypes]$View, [switch]$Static, [switch]$Force) }

<#
.SYNOPSIS
Gets the breakpoints that are set in the current session.

`Get-PSBreakpoint [[-Script] <String[]>] [-Runspace <Runspace>] [<CommonParameters>]`
.PARAMETER Script
Specifies an array of scripts that contain the breakpoints. Enter the path (optional) and names of one or more script files. If you omit the path, the default location is the current directory.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
#>
function Get-PSBreakpoint { param([String[]]$Script, [Runspace]$Runspace) }

<#
.SYNOPSIS
Gets the breakpoints that are set in the current session.

`Get-PSBreakpoint [[-Script] <String[]>] -Command <String[]> [-Runspace <Runspace>] [<CommonParameters>]`
.PARAMETER Script
Specifies an array of scripts that contain the breakpoints. Enter the path (optional) and names of one or more script files. If you omit the path, the default location is the current directory.
.PARAMETER Command
Specifies an array of command breakpoints that are set on the specified command names. Enter the command names, such as the name of a cmdlet or function.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
#>
function Get-PSBreakpoint { param([String[]]$Script, [String[]]$Command, [Runspace]$Runspace) }

<#
.SYNOPSIS
Gets the breakpoints that are set in the current session.

`Get-PSBreakpoint [[-Script] <String[]>] -Variable <String[]> [-Runspace <Runspace>] [<CommonParameters>]`
.PARAMETER Script
Specifies an array of scripts that contain the breakpoints. Enter the path (optional) and names of one or more script files. If you omit the path, the default location is the current directory.
.PARAMETER Variable
Specifies an array of variable breakpoints that are set on the specified variable names. Enter the variable names without dollar signs.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
#>
function Get-PSBreakpoint { param([String[]]$Script, [String[]]$Variable, [Runspace]$Runspace) }

<#
.SYNOPSIS
Gets the breakpoints that are set in the current session.

`Get-PSBreakpoint [[-Script] <String[]>] [-Type] <BreakpointType[]> [-Runspace <Runspace>] [<CommonParameters>]`
.PARAMETER Script
Specifies an array of scripts that contain the breakpoints. Enter the path (optional) and names of one or more script files. If you omit the path, the default location is the current directory.
.PARAMETER Type
Specifies an array of breakpoint types that this cmdlet gets. Enter one or more types. The acceptable values for this parameter are:
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
#>
function Get-PSBreakpoint { param([String[]]$Script, [BreakpointType[]]$Type, [Runspace]$Runspace) }

<#
.SYNOPSIS
Gets the breakpoints that are set in the current session.

`Get-PSBreakpoint [-Id] <Int32[]> [-Runspace <Runspace>] [<CommonParameters>]`
.PARAMETER Id
Specifies the breakpoint IDs that this cmdlet gets. Enter the IDs in a comma-separated list. You can also pipe breakpoint IDs to Get-PSBreakpoint.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
#>
function Get-PSBreakpoint { param([Int32[]]$Id, [Runspace]$Runspace) }

<#
.SYNOPSIS
Displays the current call stack.

`Get-PSCallStack [<CommonParameters>]`
#>
function Get-PSCallStack { param() }

<#
.SYNOPSIS
Gets a random number, or selects objects randomly from a collection.

`Get-Random [-SetSeed <Int32>] [[-Maximum] <Object>] [-Minimum <Object>] [-Count <Int32>] [<CommonParameters>]`
.PARAMETER SetSeed
Specifies a seed value for the random number generator. When you use SetSeed, the cmdlet generates pseudorandom numbers, which isn't cryptographically secure.
.PARAMETER Maximum
Specifies a maximum value for the random number. Get-Random returns a value that's less than the maximum (not equal). Enter an integer, a double-precision floating-point number, or an object that can be converted to an integer or double, such as a numeric string ("100").
.PARAMETER Minimum
Specifies a minimum value for the random number. Enter an integer, a double-precision floating-point number, or an object that can be converted to an integer or double, such as a numeric string ("100"). The default value is 0 (zero).
.PARAMETER Count
Specifies the number of random objects to return. The default is 1.
#>
function Get-Random { param([Int32]$SetSeed, [Object]$Maximum, [Object]$Minimum, [Int32]$Count) }

<#
.SYNOPSIS
Gets a random number, or selects objects randomly from a collection.

`Get-Random [-SetSeed <Int32>] [-InputObject] <Object[]> [-Count <Int32>] [<CommonParameters>]`
.PARAMETER SetSeed
Specifies a seed value for the random number generator. When you use SetSeed, the cmdlet generates pseudorandom numbers, which isn't cryptographically secure.
.PARAMETER InputObject
Specifies a collection of objects. Get-Random gets randomly selected objects in random order from the collection up to the number specified by Count. Enter the objects, a variable that contains the objects, or a command or expression that gets the objects. You can also pipe a collection of objects to Get-Random.
.PARAMETER Count
Specifies the number of random objects to return. The default is 1.
#>
function Get-Random { param([Int32]$SetSeed, [Object[]]$InputObject, [Int32]$Count) }

<#
.SYNOPSIS
Gets a random number, or selects objects randomly from a collection.

`Get-Random [-SetSeed <Int32>] [-InputObject] <Object[]> [-Shuffle] [<CommonParameters>]`
.PARAMETER SetSeed
Specifies a seed value for the random number generator. When you use SetSeed, the cmdlet generates pseudorandom numbers, which isn't cryptographically secure.
.PARAMETER InputObject
Specifies a collection of objects. Get-Random gets randomly selected objects in random order from the collection up to the number specified by Count. Enter the objects, a variable that contains the objects, or a command or expression that gets the objects. You can also pipe a collection of objects to Get-Random.
.PARAMETER Shuffle
Returns the entire collection in a randomized order.
#>
function Get-Random { param([Int32]$SetSeed, [Object[]]$InputObject, [switch]$Shuffle) }

<#
.SYNOPSIS
Gets active runspaces within a PowerShell host process.

`Get-Runspace [[-Name] <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies the Name of a runspace
#>
function Get-Runspace { param([String[]]$Name) }

<#
.SYNOPSIS
Gets active runspaces within a PowerShell host process.

`Get-Runspace [-Id] <Int32[]> [<CommonParameters>]`
.PARAMETER Id
Specifies the Id of a runspace
#>
function Get-Runspace { param([Int32[]]$Id) }

<#
.SYNOPSIS
Gets active runspaces within a PowerShell host process.

`Get-Runspace [-InstanceId] <Guid[]> [<CommonParameters>]`
.PARAMETER InstanceId
Specifies the instance ID GUID of a running job.
#>
function Get-Runspace { param([Guid[]]$InstanceId) }

<#
.SYNOPSIS
Shows runspace debugging options.

`Get-RunspaceDebug [[-RunspaceName] <String[]>] [<CommonParameters>]`
.PARAMETER RunspaceName
One or more Runspace names to be disabled.
#>
function Get-RunspaceDebug { param([String[]]$RunspaceName) }

<#
.SYNOPSIS
Shows runspace debugging options.

`Get-RunspaceDebug [-Runspace] <Runspace[]> [<CommonParameters>]`
.PARAMETER Runspace
One or more Runspace objects to be disabled.
#>
function Get-RunspaceDebug { param([Runspace[]]$Runspace) }

<#
.SYNOPSIS
Shows runspace debugging options.

`Get-RunspaceDebug [-RunspaceId] <Int32[]> [<CommonParameters>]`
.PARAMETER RunspaceId
One or more Runspace Id numbers to be disabled.
#>
function Get-RunspaceDebug { param([Int32[]]$RunspaceId) }

<#
.SYNOPSIS
Shows runspace debugging options.

`Get-RunspaceDebug [-RunspaceInstanceId] <Guid[]> [<CommonParameters>]`
.PARAMETER RunspaceInstanceId
One or more Runspace GUIDs to be disabled.
#>
function Get-RunspaceDebug { param([Guid[]]$RunspaceInstanceId) }

<#
.SYNOPSIS
Shows runspace debugging options.

`Get-RunspaceDebug [[-ProcessName] <String>] [[-AppDomainName] <String[]>] [<CommonParameters>]`
.PARAMETER ProcessName
The name of the process that hosts the PowerShell runspace.
.PARAMETER AppDomainName
The name of the application domain that hosts the PowerShell runspace.
#>
function Get-RunspaceDebug { param([String]$ProcessName, [String[]]$AppDomainName) }

<#
.SYNOPSIS
Gets a random number, or selects objects randomly from a collection.

`Get-SecureRandom [[-Maximum] <Object>] [-Minimum <Object>] [-Count <Int32>] [<CommonParameters>]`
.PARAMETER Maximum
Specifies a maximum value for the random number. Get-SecureRandom returns a value that's less than the maximum (not equal). Enter an integer, a double-precision floating-point number, or an object that can be converted to an integer or double, such as a numeric string ("100").
.PARAMETER Minimum
Specifies a minimum value for the random number. Enter an integer, a double-precision floating-point number, or an object that can be converted to an integer or double, such as a numeric string ("100"). The default value is 0 (zero).
.PARAMETER Count
Specifies the number of random objects to return. The default is 1.
#>
function Get-SecureRandom { param([Object]$Maximum, [Object]$Minimum, [Int32]$Count) }

<#
.SYNOPSIS
Gets a random number, or selects objects randomly from a collection.

`Get-SecureRandom [-InputObject] <Object[]> [-Count <Int32>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies a collection of objects. Get-SecureRandom gets randomly selected objects in random order from the collection up to the number specified by Count. Enter the objects, a variable that contains the objects, or a command or expression that gets the objects. You can also pipe a collection of objects to Get-SecureRandom.
.PARAMETER Count
Specifies the number of random objects to return. The default is 1.
#>
function Get-SecureRandom { param([Object[]]$InputObject, [Int32]$Count) }

<#
.SYNOPSIS
Gets a random number, or selects objects randomly from a collection.

`Get-SecureRandom [-InputObject] <Object[]> [-Shuffle] [<CommonParameters>]`
.PARAMETER InputObject
Specifies a collection of objects. Get-SecureRandom gets randomly selected objects in random order from the collection up to the number specified by Count. Enter the objects, a variable that contains the objects, or a command or expression that gets the objects. You can also pipe a collection of objects to Get-SecureRandom.
.PARAMETER Shuffle
Returns the entire collection in a randomized order.
#>
function Get-SecureRandom { param([Object[]]$InputObject, [switch]$Shuffle) }

<#
.SYNOPSIS
Gets PowerShell components that are instrumented for tracing.

`Get-TraceSource [[-Name] <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies the trace sources to get. Wildcards are permitted. The parameter name Name is optional.
#>
function Get-TraceSource { param([String[]]$Name) }

<#
.SYNOPSIS
Gets the extended type data in the current session.

`Get-TypeData [[-TypeName] <String[]>] [<CommonParameters>]`
.PARAMETER TypeName
Specifies type data as an array only for the types with the specified names. By default, Get-TypeData gets all types in the session.
#>
function Get-TypeData { param([String[]]$TypeName) }

<#
.SYNOPSIS
Gets the current UI culture settings in the operating system.

`Get-UICulture [<CommonParameters>]`
#>
function Get-UICulture { param() }

<#
.SYNOPSIS
Returns unique items from a sorted list.

`Get-Unique [-InputObject <PSObject>] [-AsString] [-CaseInsensitive] [<CommonParameters>]`
.PARAMETER InputObject
Specifies input for Get-Unique. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER AsString
Indicates that this cmdlet uses the data as a string. Without this parameter, data is treated as an object, so when you submit a collection of objects of the same type to Get-Unique, such as a collection of files, it returns just one (the first). You can use this parameter to find the unique values of object properties, such as the file names.
.PARAMETER CaseInsensitive
By default, Get-Unique is case-sensitive. When you use this parameter, the cmdlet uses case-insensitive comparisons.
#>
function Get-Unique { param([PSObject]$InputObject, [switch]$AsString, [switch]$CaseInsensitive) }

<#
.SYNOPSIS
Returns unique items from a sorted list.

`Get-Unique [-InputObject <PSObject>] [-OnType] [-CaseInsensitive] [<CommonParameters>]`
.PARAMETER InputObject
Specifies input for Get-Unique. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER OnType
Indicates that this cmdlet returns only one object of each type.
.PARAMETER CaseInsensitive
By default, Get-Unique is case-sensitive. When you use this parameter, the cmdlet uses case-insensitive comparisons.
#>
function Get-Unique { param([PSObject]$InputObject, [switch]$OnType, [switch]$CaseInsensitive) }

<#
.SYNOPSIS
Get the TimeSpan since last boot.

`Get-Uptime [<CommonParameters>]`
#>
function Get-Uptime { param() }

<#
.SYNOPSIS
Get the TimeSpan since last boot.

`Get-Uptime [-Since] [<CommonParameters>]`
.PARAMETER Since
Cause the cmdlet to return a DateTime object representing the last time that the operating system was booted.
#>
function Get-Uptime { param([switch]$Since) }

<#
.SYNOPSIS
Gets the variables in the current console.

`Get-Variable [[-Name] <String[]>] [-ValueOnly] [-Include <String[]>] [-Exclude <String[]>] [-Scope <String>] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the variable. Wildcards are permitted. You can also pipe a variable name to Get-Variable.
.PARAMETER ValueOnly
Indicates that this cmdlet gets only the value of the variable.
.PARAMETER Include
Specifies an array of items upon which the cmdlet will act, excluding all others. Wildcards are permitted.
.PARAMETER Exclude
Specifies an array of items that this cmdlet excludes from the operation. Wildcards are permitted.
.PARAMETER Scope
Specifies the variables in the scope.The acceptable values for this parameter are:
#>
function Get-Variable { param([String[]]$Name, [switch]$ValueOnly, [String[]]$Include, [String[]]$Exclude, [String]$Scope) }

<#
.SYNOPSIS
Gets approved PowerShell verbs.

`Get-Verb [[-Verb] <String[]>] [[-Group] <String[]>] [<CommonParameters>]`
.PARAMETER Verb
Gets only the specified verbs. Enter the name of a verb or a name pattern. Wildcards are allowed.
.PARAMETER Group
Gets only the specified groups. Enter the name of a group. Wildcards aren't allowed.
#>
function Get-Verb { param([String[]]$Verb, [String[]]$Group) }

<#
.SYNOPSIS
Groups objects that contain the same value for specified properties.

`Group-Object [-NoElement] [-AsHashTable] [-AsString] [-InputObject <PSObject>] [[-Property] <Object[]>] [-Culture <String>] [-CaseSensitive] [<CommonParameters>]`
.PARAMETER NoElement
Indicates that this cmdlet omits the members of a group from the results.
.PARAMETER AsHashTable
Indicates that this cmdlet returns the group as a hash table. The keys of the hash table are the property values by which the objects are grouped. The values of the hash table are the objects that have that property value.
.PARAMETER AsString
Indicates that this cmdlet converts the hash table keys to strings. By default, the hash table keys are instances of the grouped object. This parameter is valid only when used with the AsHashTable parameter.
.PARAMETER InputObject
Specifies the objects to group. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER Property
Specifies the properties for grouping. The objects are arranged into named groups based on the value of the specified properties. When no property is specified, objects are grouped by their value or the ToString() representation of their value. The output is sorted in ascending order by the group names.
.PARAMETER Culture
Specifies the culture to use when comparing strings.
.PARAMETER CaseSensitive
Indicates that this cmdlet makes the grouping case-sensitive. Without this parameter, the property values of objects in a group might have different cases.
#>
function Group-Object { param([switch]$NoElement, [switch]$AsHashTable, [switch]$AsString, [PSObject]$InputObject, [Object[]]$Property, [String]$Culture, [switch]$CaseSensitive) }

<#
.SYNOPSIS
Imports an alias list from a file.

`Import-Alias [-Path] <String> [-Scope <String>] [-PassThru] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to a file that includes exported alias information. Wildcards are allowed but they must resolve to a single name.
.PARAMETER Scope
Specifies the scope into which the aliases are imported. The acceptable values for this parameter are:
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Force
Allows the cmdlet to import an alias that is already defined or is read only. You can use the following command to display information about the currently-defined aliases:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Import-Alias { param([String]$Path, [String]$Scope, [switch]$PassThru, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Imports an alias list from a file.

`Import-Alias -LiteralPath <String> [-Scope <String>] [-PassThru] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to a file that includes exported alias information. Unlike the Path parameter, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Scope
Specifies the scope into which the aliases are imported. The acceptable values for this parameter are:
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Force
Allows the cmdlet to import an alias that is already defined or is read only. You can use the following command to display information about the currently-defined aliases:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Import-Alias { param([String]$LiteralPath, [String]$Scope, [switch]$PassThru, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Imports a CLIXML file and creates corresponding objects in PowerShell.

`Import-Clixml [-Path] <String[]> [-IncludeTotalCount] [-Skip <UInt64>] [-First <UInt64>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the XML files.
.PARAMETER IncludeTotalCount
Reports the total number of objects in the data set followed by the selected objects. If the cmdlet can't determine the total count, it displays Unknown total count. The integer has an Accuracy property that indicates the reliability of the total count value. The value of Accuracy ranges from 0.0 to 1.0 where 0.0 means that the cmdlet couldn't count the objects, 1.0 means that the count is exact, and a value between 0.0 and 1.0 indicates an increasingly reliable estimate.
.PARAMETER Skip
Ignores the specified number of objects and then gets the remaining objects. Enter the number of objects to skip.
.PARAMETER First
Gets only the specified number of objects. Enter the number of objects to get.
#>
function Import-Clixml { param([String[]]$Path, [switch]$IncludeTotalCount, [UInt64]$Skip, [UInt64]$First) }

<#
.SYNOPSIS
Imports a CLIXML file and creates corresponding objects in PowerShell.

`Import-Clixml -LiteralPath <String[]> [-IncludeTotalCount] [-Skip <UInt64>] [-First <UInt64>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to the XML files. Unlike Path, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER IncludeTotalCount
Reports the total number of objects in the data set followed by the selected objects. If the cmdlet can't determine the total count, it displays Unknown total count. The integer has an Accuracy property that indicates the reliability of the total count value. The value of Accuracy ranges from 0.0 to 1.0 where 0.0 means that the cmdlet couldn't count the objects, 1.0 means that the count is exact, and a value between 0.0 and 1.0 indicates an increasingly reliable estimate.
.PARAMETER Skip
Ignores the specified number of objects and then gets the remaining objects. Enter the number of objects to skip.
.PARAMETER First
Gets only the specified number of objects. Enter the number of objects to get.
#>
function Import-Clixml { param([String[]]$LiteralPath, [switch]$IncludeTotalCount, [UInt64]$Skip, [UInt64]$First) }

<#
.SYNOPSIS
Creates table-like custom objects from the items in a character-separated value (CSV) file.

`Import-Csv [[-Delimiter] <Char>] [-Path] <String[]> [-Header <String[]>] [-Encoding <Encoding>] [<CommonParameters>]`
.PARAMETER Delimiter
Specifies the delimiter that separates the property values in the CSV file. The default is a comma (,).
.PARAMETER Path
Specifies the path to the CSV file to import. You can also pipe a path to Import-Csv.
.PARAMETER Header
Specifies an alternate column header row for the imported file. The column header determines the property names of the objects created by Import-Csv.
.PARAMETER Encoding
Specifies the encoding for the imported CSV file. The default value is utf8NoBOM.
#>
function Import-Csv { param([Char]$Delimiter, [String[]]$Path, [String[]]$Header, [Encoding]$Encoding) }

<#
.SYNOPSIS
Creates table-like custom objects from the items in a character-separated value (CSV) file.

`Import-Csv [[-Delimiter] <Char>] -LiteralPath <String[]> [-Header <String[]>] [-Encoding <Encoding>] [<CommonParameters>]`
.PARAMETER Delimiter
Specifies the delimiter that separates the property values in the CSV file. The default is a comma (,).
.PARAMETER LiteralPath
Specifies the path to the CSV file to import. Unlike Path, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Header
Specifies an alternate column header row for the imported file. The column header determines the property names of the objects created by Import-Csv.
.PARAMETER Encoding
Specifies the encoding for the imported CSV file. The default value is utf8NoBOM.
#>
function Import-Csv { param([Char]$Delimiter, [String[]]$LiteralPath, [String[]]$Header, [Encoding]$Encoding) }

<#
.SYNOPSIS
Creates table-like custom objects from the items in a character-separated value (CSV) file.

`Import-Csv [-Path] <String[]> -UseCulture [-Header <String[]>] [-Encoding <Encoding>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the CSV file to import. You can also pipe a path to Import-Csv.
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER Header
Specifies an alternate column header row for the imported file. The column header determines the property names of the objects created by Import-Csv.
.PARAMETER Encoding
Specifies the encoding for the imported CSV file. The default value is utf8NoBOM.
#>
function Import-Csv { param([String[]]$Path, [switch]$UseCulture, [String[]]$Header, [Encoding]$Encoding) }

<#
.SYNOPSIS
Creates table-like custom objects from the items in a character-separated value (CSV) file.

`Import-Csv -LiteralPath <String[]> -UseCulture [-Header <String[]>] [-Encoding <Encoding>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to the CSV file to import. Unlike Path, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER Header
Specifies an alternate column header row for the imported file. The column header determines the property names of the objects created by Import-Csv.
.PARAMETER Encoding
Specifies the encoding for the imported CSV file. The default value is utf8NoBOM.
#>
function Import-Csv { param([String[]]$LiteralPath, [switch]$UseCulture, [String[]]$Header, [Encoding]$Encoding) }

<#
.SYNOPSIS
Imports language-specific data into scripts and functions based on the UI culture that's selected for the operating system.

`Import-LocalizedData [[-BindingVariable] <String>] [[-UICulture] <String>] [-BaseDirectory <String>] [-FileName <String>] [-SupportedCommand <String[]>] [<CommonParameters>]`
.PARAMETER BindingVariable
Specifies the variable into which the text strings are imported. Enter a variable name without a dollar sign ($).
.PARAMETER UICulture
Specifies an alternate UI culture. The default is the value of the $PSUICulture automatic variable. Enter a UI culture in <language>-<region> format, such as en-US, de-DE, or ar-SA.
.PARAMETER BaseDirectory
Specifies the base directory where the .psd1 files are located. The default is the directory where the script is located. Import-LocalizedData searches for the .psd1 file for the script in a language-specific subdirectory of the base directory.
.PARAMETER FileName
Specifies the name of the data file (.psd1) to be imported. Enter a filename. You can specify a filename that doesn't include its .psd1 filename extension, or you can specify the filename including the .psd1 filename extension. Data files should be saved as Unicode or UTF-8.
.PARAMETER SupportedCommand
Specifies cmdlets and functions that generate only data.
#>
function Import-LocalizedData { param([String]$BindingVariable, [String]$UICulture, [String]$BaseDirectory, [String]$FileName, [String[]]$SupportedCommand) }

<#
.SYNOPSIS
Imports values from a .psd1 file without invoking its contents.

`Import-PowerShellDataFile [-Path] <String[]> [-SkipLimitCheck] [<CommonParameters>]`
.PARAMETER Path
The path to the file being imported. Wildcards are allowed but only the first matching file is imported.
.PARAMETER SkipLimitCheck
By default Import-PowerShellDataFile is limited to 500 keys containing a maximum of 5000 AST nodes when importing from a .psd1 file. Use SkipLimitCheck to bypass these limits.
#>
function Import-PowerShellDataFile { param([String[]]$Path, [switch]$SkipLimitCheck) }

<#
.SYNOPSIS
Imports values from a .psd1 file without invoking its contents.

`Import-PowerShellDataFile [-LiteralPath] <String[]> [-SkipLimitCheck] [<CommonParameters>]`
.PARAMETER LiteralPath
The path to the file being imported. All characters in the path are treated as literal values. Wildcard characters aren't processed.
.PARAMETER SkipLimitCheck
By default Import-PowerShellDataFile is limited to 500 keys containing a maximum of 5000 AST nodes when importing from a .psd1 file. Use SkipLimitCheck to bypass these limits.
#>
function Import-PowerShellDataFile { param([String[]]$LiteralPath, [switch]$SkipLimitCheck) }

<#
.SYNOPSIS
Imports commands from another session into the current session.

`Import-PSSession [-Prefix <String>] [-DisableNameChecking] [[-CommandName] <String[]>] [-AllowClobber] [-ArgumentList <Object[]>] [-CommandType <CommandTypes>] [-Module <String[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [[-FormatTypeName] <String[]>] [-Certificate <X509Certificate2>] [-Session] <PSSession> [<CommonParameters>]`
.PARAMETER Prefix
Specifies a prefix to the nouns in the names of imported commands.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER CommandName
Specifies commands with the specified names or name patterns. Wildcards are permitted. Use CommandName or its alias, Name.
.PARAMETER AllowClobber
Indicates that this cmdlet imports the specified commands, even if they have the same names as commands in the current session.
.PARAMETER ArgumentList
Specifies an array of commands that results from using the specified arguments (parameter values).
.PARAMETER CommandType
Specifies the type of command objects. The default value is Cmdlet. Use CommandType or its alias, Type. The acceptable values for this parameter are:
.PARAMETER Module
Specifies and array of commands in the Windows PowerShell snap-ins and modules. Enter the snap-in and module names. Wildcards are not permitted.
.PARAMETER FullyQualifiedModule
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER FormatTypeName
Specifies formatting instructions for the specified Microsoft .NET Framework types. Enter the type names. Wildcards are permitted.
.PARAMETER Certificate
Specifies the client certificate that is used to sign the format files (*.Format.ps1xml) or script module files (.psm1) in the temporary module that Import-PSSession creates.
.PARAMETER Session
Specifies the PSSession from which the cmdlets are imported. Enter a variable that contains a session object or a command that gets a session object, such as a New-PSSession or Get-PSSession command. You can specify only one session. This parameter is required.
#>
function Import-PSSession { param([String]$Prefix, [switch]$DisableNameChecking, [String[]]$CommandName, [switch]$AllowClobber, [Object[]]$ArgumentList, [CommandTypes]$CommandType, [String[]]$Module, [ModuleSpecification[]]$FullyQualifiedModule, [String[]]$FormatTypeName, [X509Certificate2]$Certificate, [PSSession]$Session) }

<#
.SYNOPSIS
Runs commands or expressions on the local computer.

`Invoke-Expression [-Command] <String> [<CommonParameters>]`
.PARAMETER Command
Specifies the command or expression to run. Type the command or expression or enter a variable that contains the command or expression. The Command parameter is required.
#>
function Invoke-Expression { param([String]$Command) }

<#
.SYNOPSIS
Sends an HTTP or HTTPS request to a RESTful web service.

`Invoke-RestMethod [-FollowRelLink] [-MaximumFollowRelLink <Int32>] [-ResponseHeadersVariable <String>] [-StatusCodeVariable <String>] [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>] [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>] [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>] [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>] [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect] [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect] [-RetryIntervalSec <Int32>] [-Method <WebRequestMethod>] [-PreserveHttpMethodOnRedirect] [-UnixSocket <UnixDomainSocketEndPoint>] [-Proxy <Uri>] [-ProxyCredential <PSCredential>] [-ProxyUseDefaultCredentials] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume] [-SkipHttpErrorCheck] [<CommonParameters>]`
.PARAMETER FollowRelLink
Indicates the cmdlet should follow relation links.
.PARAMETER MaximumFollowRelLink
Specifies how many times to follow relation links if FollowRelLink is used. A smaller value may be needed if the REST api throttles due to too many requests. The default value is [int32]::MaxValue. A value of 0 (zero) prevents following relation links.
.PARAMETER ResponseHeadersVariable
Creates a variable containing a Response Headers Dictionary. Enter a variable name without the dollar sign ($) symbol. The keys of the dictionary contain the field names and values of the Response Header returned by the web server.
.PARAMETER StatusCodeVariable
Creates a variable containing a HTTP status code result of the request. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER UseBasicParsing
This parameter has been deprecated. Beginning with PowerShell 6.0.0, all Web requests use basic parsing only. This parameter is included for backwards compatibility only. When used, it has no effect on the operation of the cmdlet.
.PARAMETER Uri
Specifies the Uniform Resource Identifier (URI) of the internet resource to which the web request is sent. This parameter supports HTTP, HTTPS, FTP, and FILE values.
.PARAMETER HttpVersion
Specifies the HTTP version used for the request. The default is 1.1.
.PARAMETER WebSession
Specifies a web request session. Enter the variable name, including the dollar sign ($).
.PARAMETER SessionVariable
Creates a variable containing the web request session. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER AllowUnencryptedAuthentication
Allows sending of credentials and secrets over unencrypted connections. By default, supplying Credential or any Authentication option with a Uri that doesn't begin with https:// results in an error and the request aborts to prevent unintentionally communicating secrets in plain text over unencrypted connections. To override this behavior at your own risk, supply the AllowUnencryptedAuthentication parameter.
.PARAMETER Authentication
Specifies the explicit authentication type to use for the request. The default is None. The Authentication parameter can't be used with the UseDefaultCredentials parameter.
.PARAMETER Credential
Specifies a user account that has permission to send the request. The default is the current user.
.PARAMETER UseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to send the web request. This can't be used with Authentication or Credential and may not be supported on all platforms.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to send the request. Enter the certificate thumbprint of the certificate.
.PARAMETER Certificate
Specifies the client certificate that's used for a secure web request. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER SkipCertificateCheck
Skips certificate validation checks that include all validations such as expiration, revocation, trusted root authority, etc.
.PARAMETER SslProtocol
Sets the SSL/TLS protocols that are permissible for the web request. By default all, SSL/TLS protocols supported by the system are allowed. SslProtocol allows for limiting to specific protocols for compliance purposes.
.PARAMETER Token
The OAuth or Bearer token to include in the request. Token is required by certain Authentication options. It can't be used independently.
.PARAMETER UserAgent
Specifies a user agent string for the web request.
.PARAMETER DisableKeepAlive
Sets the KeepAlive value in the HTTP header to False. By default, KeepAlive is True. KeepAlive establishes a persistent connection to the server to facilitate subsequent requests.
.PARAMETER ConnectionTimeoutSeconds
Specifies how long the request can be pending before it times out. Enter a value in seconds. The default value, 0, specifies an indefinite time-out.
.PARAMETER OperationTimeoutSeconds
This timeout applies to data reads within a stream, not to the stream time as a whole. The default value, 0, specifies an indefinite timeout.
.PARAMETER Headers
Specifies the headers of the web request. Enter a hash table or dictionary.
.PARAMETER SkipHeaderValidation
Indicates the cmdlet should add headers to the request without validation.
.PARAMETER AllowInsecureRedirect
Allows redirecting from HTTPS to HTTP. By default, any request that's redirected from HTTPS to HTTP results in an error and the request is aborted to prevent unintentionally communicating in plain text over unencrypted connections. To override this behavior at your own risk, use the AllowInsecureRedirect parameter.
.PARAMETER MaximumRedirection
Specifies how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER MaximumRetryCount
Specifies how many times PowerShell retries a connection when a failure code between 400 and 599, inclusive or 304 is received. Also see RetryIntervalSec parameter for specifying the interval between retries.
.PARAMETER PreserveAuthorizationOnRedirect
Indicates the cmdlet should preserve the Authorization header, when present, across redirections.
.PARAMETER RetryIntervalSec
Specifies the interval between retries for the connection when a failure code between 400 and 599, inclusive or 304 is received. The value must be between 1 and [int]::MaxValue. When the failure code is 429 and the response includes the Retry-After property in its headers, the cmdlet uses that value for the retry interval, even if this parameter is specified.
.PARAMETER Method
Specifies the method used for the web request. The acceptable values for this parameter are:
.PARAMETER PreserveHttpMethodOnRedirect
Indicates the cmdlet should preserve the method of the request across redirections.
.PARAMETER UnixSocket
Specifies the name of the Unix socket to connect to. This parameter is supported on Unix-based systems and Windows version 1803 and later. For more information about Windows support of Unix sockets, see the Windows/WSL Interop with AF_UNIX blog post.
.PARAMETER Proxy
Uses a proxy server for the request, rather than connecting directly to the internet resource. Enter the Uniform Resource Identifier (URI) of a network proxy server.
.PARAMETER ProxyCredential
Specifies a user account that has permission to use the proxy server that's specified by the Proxy parameter. The default is the current user.
.PARAMETER ProxyUseDefaultCredentials
Uses the credentials of the current user to access the proxy server that is specified by the Proxy parameter.
.PARAMETER Body
Specifies the body of the request. The body is the content of the request that follows the headers. You can also pipe a body value to Invoke-RestMethod.
.PARAMETER Form
Converts a dictionary to a multipart/form-data submission. Form may not be used with Body. The ContentType is ignored.
.PARAMETER ContentType
Specifies the content type of the web request.
.PARAMETER TransferEncoding
Specifies a value for the transfer-encoding HTTP response header. The acceptable values for this parameter are:
.PARAMETER InFile
Gets the content of the web request body from a file. Enter a path and filename. If you omit the path, the default is the current location.
.PARAMETER OutFile
By default, Invoke-RestMethod returns the results to the pipeline. When you use the OutFile parameter, the results are saved to the specified file and not returned to the pipeline. Enter a path and filename. To send the results to a file and to the pipeline, add the PassThru parameter.
.PARAMETER PassThru
This parameter is valid only when the OutFile parameter is also used in the command. The intent is to have the results written to the file and to the pipeline.
.PARAMETER Resume
Performs a best effort attempt to resume downloading a partial file. The Resume parameter requires the OutFile parameter.
.PARAMETER SkipHttpErrorCheck
This parameter causes the cmdlet to ignore HTTP error statuses and continue to process responses. The error responses are written to the pipeline just as if they were successful.
#>
function Invoke-RestMethod { param([switch]$FollowRelLink, [Int32]$MaximumFollowRelLink, [String]$ResponseHeadersVariable, [String]$StatusCodeVariable, [switch]$UseBasicParsing, [Uri]$Uri, [Version]$HttpVersion, [WebRequestSession]$WebSession, [String]$SessionVariable, [switch]$AllowUnencryptedAuthentication, [WebAuthenticationType]$Authentication, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [String]$CertificateThumbprint, [X509Certificate]$Certificate, [switch]$SkipCertificateCheck, [WebSslProtocol]$SslProtocol, [SecureString]$Token, [String]$UserAgent, [switch]$DisableKeepAlive, [Int32]$ConnectionTimeoutSeconds, [Int32]$OperationTimeoutSeconds, [IDictionary]$Headers, [switch]$SkipHeaderValidation, [switch]$AllowInsecureRedirect, [Int32]$MaximumRedirection, [Int32]$MaximumRetryCount, [switch]$PreserveAuthorizationOnRedirect, [Int32]$RetryIntervalSec, [WebRequestMethod]$Method, [switch]$PreserveHttpMethodOnRedirect, [UnixDomainSocketEndPoint]$UnixSocket, [Uri]$Proxy, [PSCredential]$ProxyCredential, [switch]$ProxyUseDefaultCredentials, [Object]$Body, [IDictionary]$Form, [String]$ContentType, [String]$TransferEncoding, [String]$InFile, [String]$OutFile, [switch]$PassThru, [switch]$Resume, [switch]$SkipHttpErrorCheck) }

<#
.SYNOPSIS
Sends an HTTP or HTTPS request to a RESTful web service.

`Invoke-RestMethod [-FollowRelLink] [-MaximumFollowRelLink <Int32>] [-ResponseHeadersVariable <String>] [-StatusCodeVariable <String>] [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>] [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>] [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>] [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>] [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect] [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect] [-RetryIntervalSec <Int32>] [-Method <WebRequestMethod>] [-PreserveHttpMethodOnRedirect] [-UnixSocket <UnixDomainSocketEndPoint>] [-NoProxy] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume] [-SkipHttpErrorCheck] [<CommonParameters>]`
.PARAMETER FollowRelLink
Indicates the cmdlet should follow relation links.
.PARAMETER MaximumFollowRelLink
Specifies how many times to follow relation links if FollowRelLink is used. A smaller value may be needed if the REST api throttles due to too many requests. The default value is [int32]::MaxValue. A value of 0 (zero) prevents following relation links.
.PARAMETER ResponseHeadersVariable
Creates a variable containing a Response Headers Dictionary. Enter a variable name without the dollar sign ($) symbol. The keys of the dictionary contain the field names and values of the Response Header returned by the web server.
.PARAMETER StatusCodeVariable
Creates a variable containing a HTTP status code result of the request. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER UseBasicParsing
This parameter has been deprecated. Beginning with PowerShell 6.0.0, all Web requests use basic parsing only. This parameter is included for backwards compatibility only. When used, it has no effect on the operation of the cmdlet.
.PARAMETER Uri
Specifies the Uniform Resource Identifier (URI) of the internet resource to which the web request is sent. This parameter supports HTTP, HTTPS, FTP, and FILE values.
.PARAMETER HttpVersion
Specifies the HTTP version used for the request. The default is 1.1.
.PARAMETER WebSession
Specifies a web request session. Enter the variable name, including the dollar sign ($).
.PARAMETER SessionVariable
Creates a variable containing the web request session. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER AllowUnencryptedAuthentication
Allows sending of credentials and secrets over unencrypted connections. By default, supplying Credential or any Authentication option with a Uri that doesn't begin with https:// results in an error and the request aborts to prevent unintentionally communicating secrets in plain text over unencrypted connections. To override this behavior at your own risk, supply the AllowUnencryptedAuthentication parameter.
.PARAMETER Authentication
Specifies the explicit authentication type to use for the request. The default is None. The Authentication parameter can't be used with the UseDefaultCredentials parameter.
.PARAMETER Credential
Specifies a user account that has permission to send the request. The default is the current user.
.PARAMETER UseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to send the web request. This can't be used with Authentication or Credential and may not be supported on all platforms.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to send the request. Enter the certificate thumbprint of the certificate.
.PARAMETER Certificate
Specifies the client certificate that's used for a secure web request. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER SkipCertificateCheck
Skips certificate validation checks that include all validations such as expiration, revocation, trusted root authority, etc.
.PARAMETER SslProtocol
Sets the SSL/TLS protocols that are permissible for the web request. By default all, SSL/TLS protocols supported by the system are allowed. SslProtocol allows for limiting to specific protocols for compliance purposes.
.PARAMETER Token
The OAuth or Bearer token to include in the request. Token is required by certain Authentication options. It can't be used independently.
.PARAMETER UserAgent
Specifies a user agent string for the web request.
.PARAMETER DisableKeepAlive
Sets the KeepAlive value in the HTTP header to False. By default, KeepAlive is True. KeepAlive establishes a persistent connection to the server to facilitate subsequent requests.
.PARAMETER ConnectionTimeoutSeconds
Specifies how long the request can be pending before it times out. Enter a value in seconds. The default value, 0, specifies an indefinite time-out.
.PARAMETER OperationTimeoutSeconds
This timeout applies to data reads within a stream, not to the stream time as a whole. The default value, 0, specifies an indefinite timeout.
.PARAMETER Headers
Specifies the headers of the web request. Enter a hash table or dictionary.
.PARAMETER SkipHeaderValidation
Indicates the cmdlet should add headers to the request without validation.
.PARAMETER AllowInsecureRedirect
Allows redirecting from HTTPS to HTTP. By default, any request that's redirected from HTTPS to HTTP results in an error and the request is aborted to prevent unintentionally communicating in plain text over unencrypted connections. To override this behavior at your own risk, use the AllowInsecureRedirect parameter.
.PARAMETER MaximumRedirection
Specifies how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER MaximumRetryCount
Specifies how many times PowerShell retries a connection when a failure code between 400 and 599, inclusive or 304 is received. Also see RetryIntervalSec parameter for specifying the interval between retries.
.PARAMETER PreserveAuthorizationOnRedirect
Indicates the cmdlet should preserve the Authorization header, when present, across redirections.
.PARAMETER RetryIntervalSec
Specifies the interval between retries for the connection when a failure code between 400 and 599, inclusive or 304 is received. The value must be between 1 and [int]::MaxValue. When the failure code is 429 and the response includes the Retry-After property in its headers, the cmdlet uses that value for the retry interval, even if this parameter is specified.
.PARAMETER Method
Specifies the method used for the web request. The acceptable values for this parameter are:
.PARAMETER PreserveHttpMethodOnRedirect
Indicates the cmdlet should preserve the method of the request across redirections.
.PARAMETER UnixSocket
Specifies the name of the Unix socket to connect to. This parameter is supported on Unix-based systems and Windows version 1803 and later. For more information about Windows support of Unix sockets, see the Windows/WSL Interop with AF_UNIX blog post.
.PARAMETER NoProxy
Indicates that the cmdlet won't use a proxy to reach the destination. Use this to bypass the proxy configured in your internet settings or specified in the environment.
.PARAMETER Body
Specifies the body of the request. The body is the content of the request that follows the headers. You can also pipe a body value to Invoke-RestMethod.
.PARAMETER Form
Converts a dictionary to a multipart/form-data submission. Form may not be used with Body. The ContentType is ignored.
.PARAMETER ContentType
Specifies the content type of the web request.
.PARAMETER TransferEncoding
Specifies a value for the transfer-encoding HTTP response header. The acceptable values for this parameter are:
.PARAMETER InFile
Gets the content of the web request body from a file. Enter a path and filename. If you omit the path, the default is the current location.
.PARAMETER OutFile
By default, Invoke-RestMethod returns the results to the pipeline. When you use the OutFile parameter, the results are saved to the specified file and not returned to the pipeline. Enter a path and filename. To send the results to a file and to the pipeline, add the PassThru parameter.
.PARAMETER PassThru
This parameter is valid only when the OutFile parameter is also used in the command. The intent is to have the results written to the file and to the pipeline.
.PARAMETER Resume
Performs a best effort attempt to resume downloading a partial file. The Resume parameter requires the OutFile parameter.
.PARAMETER SkipHttpErrorCheck
This parameter causes the cmdlet to ignore HTTP error statuses and continue to process responses. The error responses are written to the pipeline just as if they were successful.
#>
function Invoke-RestMethod { param([switch]$FollowRelLink, [Int32]$MaximumFollowRelLink, [String]$ResponseHeadersVariable, [String]$StatusCodeVariable, [switch]$UseBasicParsing, [Uri]$Uri, [Version]$HttpVersion, [WebRequestSession]$WebSession, [String]$SessionVariable, [switch]$AllowUnencryptedAuthentication, [WebAuthenticationType]$Authentication, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [String]$CertificateThumbprint, [X509Certificate]$Certificate, [switch]$SkipCertificateCheck, [WebSslProtocol]$SslProtocol, [SecureString]$Token, [String]$UserAgent, [switch]$DisableKeepAlive, [Int32]$ConnectionTimeoutSeconds, [Int32]$OperationTimeoutSeconds, [IDictionary]$Headers, [switch]$SkipHeaderValidation, [switch]$AllowInsecureRedirect, [Int32]$MaximumRedirection, [Int32]$MaximumRetryCount, [switch]$PreserveAuthorizationOnRedirect, [Int32]$RetryIntervalSec, [WebRequestMethod]$Method, [switch]$PreserveHttpMethodOnRedirect, [UnixDomainSocketEndPoint]$UnixSocket, [switch]$NoProxy, [Object]$Body, [IDictionary]$Form, [String]$ContentType, [String]$TransferEncoding, [String]$InFile, [String]$OutFile, [switch]$PassThru, [switch]$Resume, [switch]$SkipHttpErrorCheck) }

<#
.SYNOPSIS
Sends an HTTP or HTTPS request to a RESTful web service.

`Invoke-RestMethod [-FollowRelLink] [-MaximumFollowRelLink <Int32>] [-ResponseHeadersVariable <String>] [-StatusCodeVariable <String>] [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>] [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>] [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>] [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>] [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect] [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect] [-RetryIntervalSec <Int32>] -CustomMethod <String> [-PreserveHttpMethodOnRedirect] [-UnixSocket <UnixDomainSocketEndPoint>] [-Proxy <Uri>] [-ProxyCredential <PSCredential>] [-ProxyUseDefaultCredentials] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume] [-SkipHttpErrorCheck] [<CommonParameters>]`
.PARAMETER FollowRelLink
Indicates the cmdlet should follow relation links.
.PARAMETER MaximumFollowRelLink
Specifies how many times to follow relation links if FollowRelLink is used. A smaller value may be needed if the REST api throttles due to too many requests. The default value is [int32]::MaxValue. A value of 0 (zero) prevents following relation links.
.PARAMETER ResponseHeadersVariable
Creates a variable containing a Response Headers Dictionary. Enter a variable name without the dollar sign ($) symbol. The keys of the dictionary contain the field names and values of the Response Header returned by the web server.
.PARAMETER StatusCodeVariable
Creates a variable containing a HTTP status code result of the request. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER UseBasicParsing
This parameter has been deprecated. Beginning with PowerShell 6.0.0, all Web requests use basic parsing only. This parameter is included for backwards compatibility only. When used, it has no effect on the operation of the cmdlet.
.PARAMETER Uri
Specifies the Uniform Resource Identifier (URI) of the internet resource to which the web request is sent. This parameter supports HTTP, HTTPS, FTP, and FILE values.
.PARAMETER HttpVersion
Specifies the HTTP version used for the request. The default is 1.1.
.PARAMETER WebSession
Specifies a web request session. Enter the variable name, including the dollar sign ($).
.PARAMETER SessionVariable
Creates a variable containing the web request session. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER AllowUnencryptedAuthentication
Allows sending of credentials and secrets over unencrypted connections. By default, supplying Credential or any Authentication option with a Uri that doesn't begin with https:// results in an error and the request aborts to prevent unintentionally communicating secrets in plain text over unencrypted connections. To override this behavior at your own risk, supply the AllowUnencryptedAuthentication parameter.
.PARAMETER Authentication
Specifies the explicit authentication type to use for the request. The default is None. The Authentication parameter can't be used with the UseDefaultCredentials parameter.
.PARAMETER Credential
Specifies a user account that has permission to send the request. The default is the current user.
.PARAMETER UseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to send the web request. This can't be used with Authentication or Credential and may not be supported on all platforms.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to send the request. Enter the certificate thumbprint of the certificate.
.PARAMETER Certificate
Specifies the client certificate that's used for a secure web request. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER SkipCertificateCheck
Skips certificate validation checks that include all validations such as expiration, revocation, trusted root authority, etc.
.PARAMETER SslProtocol
Sets the SSL/TLS protocols that are permissible for the web request. By default all, SSL/TLS protocols supported by the system are allowed. SslProtocol allows for limiting to specific protocols for compliance purposes.
.PARAMETER Token
The OAuth or Bearer token to include in the request. Token is required by certain Authentication options. It can't be used independently.
.PARAMETER UserAgent
Specifies a user agent string for the web request.
.PARAMETER DisableKeepAlive
Sets the KeepAlive value in the HTTP header to False. By default, KeepAlive is True. KeepAlive establishes a persistent connection to the server to facilitate subsequent requests.
.PARAMETER ConnectionTimeoutSeconds
Specifies how long the request can be pending before it times out. Enter a value in seconds. The default value, 0, specifies an indefinite time-out.
.PARAMETER OperationTimeoutSeconds
This timeout applies to data reads within a stream, not to the stream time as a whole. The default value, 0, specifies an indefinite timeout.
.PARAMETER Headers
Specifies the headers of the web request. Enter a hash table or dictionary.
.PARAMETER SkipHeaderValidation
Indicates the cmdlet should add headers to the request without validation.
.PARAMETER AllowInsecureRedirect
Allows redirecting from HTTPS to HTTP. By default, any request that's redirected from HTTPS to HTTP results in an error and the request is aborted to prevent unintentionally communicating in plain text over unencrypted connections. To override this behavior at your own risk, use the AllowInsecureRedirect parameter.
.PARAMETER MaximumRedirection
Specifies how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER MaximumRetryCount
Specifies how many times PowerShell retries a connection when a failure code between 400 and 599, inclusive or 304 is received. Also see RetryIntervalSec parameter for specifying the interval between retries.
.PARAMETER PreserveAuthorizationOnRedirect
Indicates the cmdlet should preserve the Authorization header, when present, across redirections.
.PARAMETER RetryIntervalSec
Specifies the interval between retries for the connection when a failure code between 400 and 599, inclusive or 304 is received. The value must be between 1 and [int]::MaxValue. When the failure code is 429 and the response includes the Retry-After property in its headers, the cmdlet uses that value for the retry interval, even if this parameter is specified.
.PARAMETER CustomMethod
Specifies custom method used for the web request. This can be used with the Request Method required by the endpoint isn't an available option on the Method. Method and CustomMethod can't be used together.
.PARAMETER PreserveHttpMethodOnRedirect
Indicates the cmdlet should preserve the method of the request across redirections.
.PARAMETER UnixSocket
Specifies the name of the Unix socket to connect to. This parameter is supported on Unix-based systems and Windows version 1803 and later. For more information about Windows support of Unix sockets, see the Windows/WSL Interop with AF_UNIX blog post.
.PARAMETER Proxy
Uses a proxy server for the request, rather than connecting directly to the internet resource. Enter the Uniform Resource Identifier (URI) of a network proxy server.
.PARAMETER ProxyCredential
Specifies a user account that has permission to use the proxy server that's specified by the Proxy parameter. The default is the current user.
.PARAMETER ProxyUseDefaultCredentials
Uses the credentials of the current user to access the proxy server that is specified by the Proxy parameter.
.PARAMETER Body
Specifies the body of the request. The body is the content of the request that follows the headers. You can also pipe a body value to Invoke-RestMethod.
.PARAMETER Form
Converts a dictionary to a multipart/form-data submission. Form may not be used with Body. The ContentType is ignored.
.PARAMETER ContentType
Specifies the content type of the web request.
.PARAMETER TransferEncoding
Specifies a value for the transfer-encoding HTTP response header. The acceptable values for this parameter are:
.PARAMETER InFile
Gets the content of the web request body from a file. Enter a path and filename. If you omit the path, the default is the current location.
.PARAMETER OutFile
By default, Invoke-RestMethod returns the results to the pipeline. When you use the OutFile parameter, the results are saved to the specified file and not returned to the pipeline. Enter a path and filename. To send the results to a file and to the pipeline, add the PassThru parameter.
.PARAMETER PassThru
This parameter is valid only when the OutFile parameter is also used in the command. The intent is to have the results written to the file and to the pipeline.
.PARAMETER Resume
Performs a best effort attempt to resume downloading a partial file. The Resume parameter requires the OutFile parameter.
.PARAMETER SkipHttpErrorCheck
This parameter causes the cmdlet to ignore HTTP error statuses and continue to process responses. The error responses are written to the pipeline just as if they were successful.
#>
function Invoke-RestMethod { param([switch]$FollowRelLink, [Int32]$MaximumFollowRelLink, [String]$ResponseHeadersVariable, [String]$StatusCodeVariable, [switch]$UseBasicParsing, [Uri]$Uri, [Version]$HttpVersion, [WebRequestSession]$WebSession, [String]$SessionVariable, [switch]$AllowUnencryptedAuthentication, [WebAuthenticationType]$Authentication, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [String]$CertificateThumbprint, [X509Certificate]$Certificate, [switch]$SkipCertificateCheck, [WebSslProtocol]$SslProtocol, [SecureString]$Token, [String]$UserAgent, [switch]$DisableKeepAlive, [Int32]$ConnectionTimeoutSeconds, [Int32]$OperationTimeoutSeconds, [IDictionary]$Headers, [switch]$SkipHeaderValidation, [switch]$AllowInsecureRedirect, [Int32]$MaximumRedirection, [Int32]$MaximumRetryCount, [switch]$PreserveAuthorizationOnRedirect, [Int32]$RetryIntervalSec, [String]$CustomMethod, [switch]$PreserveHttpMethodOnRedirect, [UnixDomainSocketEndPoint]$UnixSocket, [Uri]$Proxy, [PSCredential]$ProxyCredential, [switch]$ProxyUseDefaultCredentials, [Object]$Body, [IDictionary]$Form, [String]$ContentType, [String]$TransferEncoding, [String]$InFile, [String]$OutFile, [switch]$PassThru, [switch]$Resume, [switch]$SkipHttpErrorCheck) }

<#
.SYNOPSIS
Sends an HTTP or HTTPS request to a RESTful web service.

`Invoke-RestMethod [-FollowRelLink] [-MaximumFollowRelLink <Int32>] [-ResponseHeadersVariable <String>] [-StatusCodeVariable <String>] [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>] [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>] [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>] [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>] [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect] [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect] [-RetryIntervalSec <Int32>] -CustomMethod <String> [-PreserveHttpMethodOnRedirect] [-UnixSocket <UnixDomainSocketEndPoint>] [-NoProxy] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume] [-SkipHttpErrorCheck] [<CommonParameters>]`
.PARAMETER FollowRelLink
Indicates the cmdlet should follow relation links.
.PARAMETER MaximumFollowRelLink
Specifies how many times to follow relation links if FollowRelLink is used. A smaller value may be needed if the REST api throttles due to too many requests. The default value is [int32]::MaxValue. A value of 0 (zero) prevents following relation links.
.PARAMETER ResponseHeadersVariable
Creates a variable containing a Response Headers Dictionary. Enter a variable name without the dollar sign ($) symbol. The keys of the dictionary contain the field names and values of the Response Header returned by the web server.
.PARAMETER StatusCodeVariable
Creates a variable containing a HTTP status code result of the request. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER UseBasicParsing
This parameter has been deprecated. Beginning with PowerShell 6.0.0, all Web requests use basic parsing only. This parameter is included for backwards compatibility only. When used, it has no effect on the operation of the cmdlet.
.PARAMETER Uri
Specifies the Uniform Resource Identifier (URI) of the internet resource to which the web request is sent. This parameter supports HTTP, HTTPS, FTP, and FILE values.
.PARAMETER HttpVersion
Specifies the HTTP version used for the request. The default is 1.1.
.PARAMETER WebSession
Specifies a web request session. Enter the variable name, including the dollar sign ($).
.PARAMETER SessionVariable
Creates a variable containing the web request session. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER AllowUnencryptedAuthentication
Allows sending of credentials and secrets over unencrypted connections. By default, supplying Credential or any Authentication option with a Uri that doesn't begin with https:// results in an error and the request aborts to prevent unintentionally communicating secrets in plain text over unencrypted connections. To override this behavior at your own risk, supply the AllowUnencryptedAuthentication parameter.
.PARAMETER Authentication
Specifies the explicit authentication type to use for the request. The default is None. The Authentication parameter can't be used with the UseDefaultCredentials parameter.
.PARAMETER Credential
Specifies a user account that has permission to send the request. The default is the current user.
.PARAMETER UseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to send the web request. This can't be used with Authentication or Credential and may not be supported on all platforms.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to send the request. Enter the certificate thumbprint of the certificate.
.PARAMETER Certificate
Specifies the client certificate that's used for a secure web request. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER SkipCertificateCheck
Skips certificate validation checks that include all validations such as expiration, revocation, trusted root authority, etc.
.PARAMETER SslProtocol
Sets the SSL/TLS protocols that are permissible for the web request. By default all, SSL/TLS protocols supported by the system are allowed. SslProtocol allows for limiting to specific protocols for compliance purposes.
.PARAMETER Token
The OAuth or Bearer token to include in the request. Token is required by certain Authentication options. It can't be used independently.
.PARAMETER UserAgent
Specifies a user agent string for the web request.
.PARAMETER DisableKeepAlive
Sets the KeepAlive value in the HTTP header to False. By default, KeepAlive is True. KeepAlive establishes a persistent connection to the server to facilitate subsequent requests.
.PARAMETER ConnectionTimeoutSeconds
Specifies how long the request can be pending before it times out. Enter a value in seconds. The default value, 0, specifies an indefinite time-out.
.PARAMETER OperationTimeoutSeconds
This timeout applies to data reads within a stream, not to the stream time as a whole. The default value, 0, specifies an indefinite timeout.
.PARAMETER Headers
Specifies the headers of the web request. Enter a hash table or dictionary.
.PARAMETER SkipHeaderValidation
Indicates the cmdlet should add headers to the request without validation.
.PARAMETER AllowInsecureRedirect
Allows redirecting from HTTPS to HTTP. By default, any request that's redirected from HTTPS to HTTP results in an error and the request is aborted to prevent unintentionally communicating in plain text over unencrypted connections. To override this behavior at your own risk, use the AllowInsecureRedirect parameter.
.PARAMETER MaximumRedirection
Specifies how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER MaximumRetryCount
Specifies how many times PowerShell retries a connection when a failure code between 400 and 599, inclusive or 304 is received. Also see RetryIntervalSec parameter for specifying the interval between retries.
.PARAMETER PreserveAuthorizationOnRedirect
Indicates the cmdlet should preserve the Authorization header, when present, across redirections.
.PARAMETER RetryIntervalSec
Specifies the interval between retries for the connection when a failure code between 400 and 599, inclusive or 304 is received. The value must be between 1 and [int]::MaxValue. When the failure code is 429 and the response includes the Retry-After property in its headers, the cmdlet uses that value for the retry interval, even if this parameter is specified.
.PARAMETER CustomMethod
Specifies custom method used for the web request. This can be used with the Request Method required by the endpoint isn't an available option on the Method. Method and CustomMethod can't be used together.
.PARAMETER PreserveHttpMethodOnRedirect
Indicates the cmdlet should preserve the method of the request across redirections.
.PARAMETER UnixSocket
Specifies the name of the Unix socket to connect to. This parameter is supported on Unix-based systems and Windows version 1803 and later. For more information about Windows support of Unix sockets, see the Windows/WSL Interop with AF_UNIX blog post.
.PARAMETER NoProxy
Indicates that the cmdlet won't use a proxy to reach the destination. Use this to bypass the proxy configured in your internet settings or specified in the environment.
.PARAMETER Body
Specifies the body of the request. The body is the content of the request that follows the headers. You can also pipe a body value to Invoke-RestMethod.
.PARAMETER Form
Converts a dictionary to a multipart/form-data submission. Form may not be used with Body. The ContentType is ignored.
.PARAMETER ContentType
Specifies the content type of the web request.
.PARAMETER TransferEncoding
Specifies a value for the transfer-encoding HTTP response header. The acceptable values for this parameter are:
.PARAMETER InFile
Gets the content of the web request body from a file. Enter a path and filename. If you omit the path, the default is the current location.
.PARAMETER OutFile
By default, Invoke-RestMethod returns the results to the pipeline. When you use the OutFile parameter, the results are saved to the specified file and not returned to the pipeline. Enter a path and filename. To send the results to a file and to the pipeline, add the PassThru parameter.
.PARAMETER PassThru
This parameter is valid only when the OutFile parameter is also used in the command. The intent is to have the results written to the file and to the pipeline.
.PARAMETER Resume
Performs a best effort attempt to resume downloading a partial file. The Resume parameter requires the OutFile parameter.
.PARAMETER SkipHttpErrorCheck
This parameter causes the cmdlet to ignore HTTP error statuses and continue to process responses. The error responses are written to the pipeline just as if they were successful.
#>
function Invoke-RestMethod { param([switch]$FollowRelLink, [Int32]$MaximumFollowRelLink, [String]$ResponseHeadersVariable, [String]$StatusCodeVariable, [switch]$UseBasicParsing, [Uri]$Uri, [Version]$HttpVersion, [WebRequestSession]$WebSession, [String]$SessionVariable, [switch]$AllowUnencryptedAuthentication, [WebAuthenticationType]$Authentication, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [String]$CertificateThumbprint, [X509Certificate]$Certificate, [switch]$SkipCertificateCheck, [WebSslProtocol]$SslProtocol, [SecureString]$Token, [String]$UserAgent, [switch]$DisableKeepAlive, [Int32]$ConnectionTimeoutSeconds, [Int32]$OperationTimeoutSeconds, [IDictionary]$Headers, [switch]$SkipHeaderValidation, [switch]$AllowInsecureRedirect, [Int32]$MaximumRedirection, [Int32]$MaximumRetryCount, [switch]$PreserveAuthorizationOnRedirect, [Int32]$RetryIntervalSec, [String]$CustomMethod, [switch]$PreserveHttpMethodOnRedirect, [UnixDomainSocketEndPoint]$UnixSocket, [switch]$NoProxy, [Object]$Body, [IDictionary]$Form, [String]$ContentType, [String]$TransferEncoding, [String]$InFile, [String]$OutFile, [switch]$PassThru, [switch]$Resume, [switch]$SkipHttpErrorCheck) }

<#
.SYNOPSIS
Gets content from a web page on the internet.

`Invoke-WebRequest [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>] [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>] [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>] [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>] [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect] [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect] [-RetryIntervalSec <Int32>] [-Method <WebRequestMethod>] [-PreserveHttpMethodOnRedirect] [-UnixSocket <UnixDomainSocketEndPoint>] [-Proxy <Uri>] [-ProxyCredential <PSCredential>] [-ProxyUseDefaultCredentials] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume] [-SkipHttpErrorCheck] [<CommonParameters>]`
.PARAMETER UseBasicParsing
This parameter has been deprecated. Beginning with PowerShell 6.0.0, all Web requests use basic parsing only. This parameter is included for backwards compatibility only and any use of it has no effect on the operation of the cmdlet.
.PARAMETER Uri
Specifies the Uniform Resource Identifier (URI) of the internet resource to which the web request is sent. Enter a URI. This parameter supports HTTP or HTTPS only.
.PARAMETER HttpVersion
Specifies the HTTP version used for the request. The default is 1.1.
.PARAMETER WebSession
Specifies a web request session. Enter the variable name, including the dollar sign ($).
.PARAMETER SessionVariable
Specifies a variable for which this cmdlet creates a web request session and saves it in the value. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER AllowUnencryptedAuthentication
Allows sending of credentials and secrets over unencrypted connections. By default, supplying Credential or any Authentication option with a Uri that doesn't begin with https:// results in an error and the request is aborted to prevent unintentionally communicating secrets in plain text over unencrypted connections. To override this behavior at your own risk, supply the AllowUnencryptedAuthentication parameter.
.PARAMETER Authentication
Specifies the explicit authentication type to use for the request. The default is None. The Authentication parameter can't be used with the UseDefaultCredentials parameter.
.PARAMETER Credential
Specifies a user account that has permission to send the request. The default is the current user.
.PARAMETER UseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to send the web request. This can't be used with Authentication or Credential and may not be supported on all platforms.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to send the request. Enter the certificate thumbprint of the certificate.
.PARAMETER Certificate
Specifies the client certificate that's used for a secure web request. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER SkipCertificateCheck
Skips certificate validation checks. This includes all validations such as expiration, revocation, trusted root authority, etc.
.PARAMETER SslProtocol
Sets the SSL/TLS protocols that are permissible for the web request. By default all, SSL/TLS protocols supported by the system are allowed. SslProtocol allows for limiting to specific protocols for compliance purposes.
.PARAMETER Token
The OAuth or Bearer token to include in the request. Token is required by certain Authentication options. It can't be used independently.
.PARAMETER UserAgent
Specifies a user agent string for the web request.
.PARAMETER DisableKeepAlive
Indicates that the cmdlet sets the KeepAlive value in the HTTP header to False. By default, KeepAlive is True. KeepAlive establishes a persistent connection to the server to facilitate subsequent requests.
.PARAMETER ConnectionTimeoutSeconds
Specifies how long the request can be pending before it times out. Enter a value in seconds. The default value, 0, specifies an indefinite time-out.
.PARAMETER OperationTimeoutSeconds
This timeout applies to data reads within a stream, not to the stream time as a whole. The default value, 0, specifies an indefinite timeout.
.PARAMETER Headers
Specifies the headers of the web request. Enter a hash table or dictionary.
.PARAMETER SkipHeaderValidation
Indicates the cmdlet should add headers to the request without validation.
.PARAMETER AllowInsecureRedirect
Allows redirecting from HTTPS to HTTP. By default, any request that's redirected from HTTPS to HTTP results in an error and the request is aborted to prevent unintentionally communicating in plain text over unencrypted connections. To override this behavior at your own risk, use the AllowInsecureRedirect parameter.
.PARAMETER MaximumRedirection
Specifies how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER MaximumRetryCount
Specifies how many times PowerShell retries a connection when a failure code between 400 and 599, inclusive or 304 is received. Also see RetryIntervalSec parameter for specifying the interval between retries.
.PARAMETER PreserveAuthorizationOnRedirect
Indicates the cmdlet should preserve the Authorization header, when present, across redirections.
.PARAMETER RetryIntervalSec
Specifies the interval between retries for the connection when a failure code between 400 and 599, inclusive or 304 is received. Also see MaximumRetryCount parameter for specifying number of retries. The value must be between 1 and [int]::MaxValue.
.PARAMETER Method
Specifies the method used for the web request. The acceptable values for this parameter are:
.PARAMETER PreserveHttpMethodOnRedirect
Indicates the cmdlet should preserve the method of the request across redirections.
.PARAMETER UnixSocket
Specifies the name of the Unix socket to connect to. This parameter is supported on Unix-based systems and Windows version 1803 and later. For more information about Windows support of Unix sockets, see the Windows/WSL Interop with AF_UNIX blog post.
.PARAMETER Proxy
Specifies a proxy server for the request, rather than connecting directly to the internet resource. Enter the URI of a network proxy server.
.PARAMETER ProxyCredential
Specifies a user account that has permission to use the proxy server specified by the Proxy parameter. The default is the current user.
.PARAMETER ProxyUseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to access the proxy server that is specified by the Proxy parameter.
.PARAMETER Body
Specifies the body of the request. The body is the content of the request that follows the headers. You can also pipe a body value to Invoke-WebRequest.
.PARAMETER Form
Converts a dictionary to a multipart/form-data submission. Form may not be used with Body. If ContentType is used, it's ignored.
.PARAMETER ContentType
Specifies the content type of the web request.
.PARAMETER TransferEncoding
Specifies a value for the transfer-encoding HTTP response header. The acceptable values for this parameter are:
.PARAMETER InFile
Gets the content of the web request body from a file. Enter a path and filename. If you omit the path, the default is the current location.
.PARAMETER OutFile
By default, Invoke-WebRequest returns the results to the pipeline. When you use the OutFile parameter, the results are saved to the specified file and not returned to the pipeline. Enter a path and filename. To send the results to a file and to the pipeline, add the PassThru parameter.
.PARAMETER PassThru
Indicates that the cmdlet returns the results, in addition to writing them to a file. This parameter is valid only when the OutFile parameter is also used in the command.
.PARAMETER Resume
Performs a best effort attempt to resume downloading a partial file. Resume requires OutFile.
.PARAMETER SkipHttpErrorCheck
This parameter causes the cmdlet to ignore HTTP error statuses and continue to process responses. The error responses are written to the pipeline just as if they were successful.
#>
function Invoke-WebRequest { param([switch]$UseBasicParsing, [Uri]$Uri, [Version]$HttpVersion, [WebRequestSession]$WebSession, [String]$SessionVariable, [switch]$AllowUnencryptedAuthentication, [WebAuthenticationType]$Authentication, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [String]$CertificateThumbprint, [X509Certificate]$Certificate, [switch]$SkipCertificateCheck, [WebSslProtocol]$SslProtocol, [SecureString]$Token, [String]$UserAgent, [switch]$DisableKeepAlive, [Int32]$ConnectionTimeoutSeconds, [Int32]$OperationTimeoutSeconds, [IDictionary]$Headers, [switch]$SkipHeaderValidation, [switch]$AllowInsecureRedirect, [Int32]$MaximumRedirection, [Int32]$MaximumRetryCount, [switch]$PreserveAuthorizationOnRedirect, [Int32]$RetryIntervalSec, [WebRequestMethod]$Method, [switch]$PreserveHttpMethodOnRedirect, [UnixDomainSocketEndPoint]$UnixSocket, [Uri]$Proxy, [PSCredential]$ProxyCredential, [switch]$ProxyUseDefaultCredentials, [Object]$Body, [IDictionary]$Form, [String]$ContentType, [String]$TransferEncoding, [String]$InFile, [String]$OutFile, [switch]$PassThru, [switch]$Resume, [switch]$SkipHttpErrorCheck) }

<#
.SYNOPSIS
Gets content from a web page on the internet.

`Invoke-WebRequest [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>] [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>] [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>] [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>] [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect] [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect] [-RetryIntervalSec <Int32>] [-Method <WebRequestMethod>] [-PreserveHttpMethodOnRedirect] [-UnixSocket <UnixDomainSocketEndPoint>] [-NoProxy] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume] [-SkipHttpErrorCheck] [<CommonParameters>]`
.PARAMETER UseBasicParsing
This parameter has been deprecated. Beginning with PowerShell 6.0.0, all Web requests use basic parsing only. This parameter is included for backwards compatibility only and any use of it has no effect on the operation of the cmdlet.
.PARAMETER Uri
Specifies the Uniform Resource Identifier (URI) of the internet resource to which the web request is sent. Enter a URI. This parameter supports HTTP or HTTPS only.
.PARAMETER HttpVersion
Specifies the HTTP version used for the request. The default is 1.1.
.PARAMETER WebSession
Specifies a web request session. Enter the variable name, including the dollar sign ($).
.PARAMETER SessionVariable
Specifies a variable for which this cmdlet creates a web request session and saves it in the value. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER AllowUnencryptedAuthentication
Allows sending of credentials and secrets over unencrypted connections. By default, supplying Credential or any Authentication option with a Uri that doesn't begin with https:// results in an error and the request is aborted to prevent unintentionally communicating secrets in plain text over unencrypted connections. To override this behavior at your own risk, supply the AllowUnencryptedAuthentication parameter.
.PARAMETER Authentication
Specifies the explicit authentication type to use for the request. The default is None. The Authentication parameter can't be used with the UseDefaultCredentials parameter.
.PARAMETER Credential
Specifies a user account that has permission to send the request. The default is the current user.
.PARAMETER UseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to send the web request. This can't be used with Authentication or Credential and may not be supported on all platforms.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to send the request. Enter the certificate thumbprint of the certificate.
.PARAMETER Certificate
Specifies the client certificate that's used for a secure web request. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER SkipCertificateCheck
Skips certificate validation checks. This includes all validations such as expiration, revocation, trusted root authority, etc.
.PARAMETER SslProtocol
Sets the SSL/TLS protocols that are permissible for the web request. By default all, SSL/TLS protocols supported by the system are allowed. SslProtocol allows for limiting to specific protocols for compliance purposes.
.PARAMETER Token
The OAuth or Bearer token to include in the request. Token is required by certain Authentication options. It can't be used independently.
.PARAMETER UserAgent
Specifies a user agent string for the web request.
.PARAMETER DisableKeepAlive
Indicates that the cmdlet sets the KeepAlive value in the HTTP header to False. By default, KeepAlive is True. KeepAlive establishes a persistent connection to the server to facilitate subsequent requests.
.PARAMETER ConnectionTimeoutSeconds
Specifies how long the request can be pending before it times out. Enter a value in seconds. The default value, 0, specifies an indefinite time-out.
.PARAMETER OperationTimeoutSeconds
This timeout applies to data reads within a stream, not to the stream time as a whole. The default value, 0, specifies an indefinite timeout.
.PARAMETER Headers
Specifies the headers of the web request. Enter a hash table or dictionary.
.PARAMETER SkipHeaderValidation
Indicates the cmdlet should add headers to the request without validation.
.PARAMETER AllowInsecureRedirect
Allows redirecting from HTTPS to HTTP. By default, any request that's redirected from HTTPS to HTTP results in an error and the request is aborted to prevent unintentionally communicating in plain text over unencrypted connections. To override this behavior at your own risk, use the AllowInsecureRedirect parameter.
.PARAMETER MaximumRedirection
Specifies how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER MaximumRetryCount
Specifies how many times PowerShell retries a connection when a failure code between 400 and 599, inclusive or 304 is received. Also see RetryIntervalSec parameter for specifying the interval between retries.
.PARAMETER PreserveAuthorizationOnRedirect
Indicates the cmdlet should preserve the Authorization header, when present, across redirections.
.PARAMETER RetryIntervalSec
Specifies the interval between retries for the connection when a failure code between 400 and 599, inclusive or 304 is received. Also see MaximumRetryCount parameter for specifying number of retries. The value must be between 1 and [int]::MaxValue.
.PARAMETER Method
Specifies the method used for the web request. The acceptable values for this parameter are:
.PARAMETER PreserveHttpMethodOnRedirect
Indicates the cmdlet should preserve the method of the request across redirections.
.PARAMETER UnixSocket
Specifies the name of the Unix socket to connect to. This parameter is supported on Unix-based systems and Windows version 1803 and later. For more information about Windows support of Unix sockets, see the Windows/WSL Interop with AF_UNIX blog post.
.PARAMETER NoProxy
Indicates that the cmdlet shouldn't use a proxy to reach the destination. When you need to bypass the proxy configured in the environment, use this switch. This feature was added in PowerShell 6.0.0.
.PARAMETER Body
Specifies the body of the request. The body is the content of the request that follows the headers. You can also pipe a body value to Invoke-WebRequest.
.PARAMETER Form
Converts a dictionary to a multipart/form-data submission. Form may not be used with Body. If ContentType is used, it's ignored.
.PARAMETER ContentType
Specifies the content type of the web request.
.PARAMETER TransferEncoding
Specifies a value for the transfer-encoding HTTP response header. The acceptable values for this parameter are:
.PARAMETER InFile
Gets the content of the web request body from a file. Enter a path and filename. If you omit the path, the default is the current location.
.PARAMETER OutFile
By default, Invoke-WebRequest returns the results to the pipeline. When you use the OutFile parameter, the results are saved to the specified file and not returned to the pipeline. Enter a path and filename. To send the results to a file and to the pipeline, add the PassThru parameter.
.PARAMETER PassThru
Indicates that the cmdlet returns the results, in addition to writing them to a file. This parameter is valid only when the OutFile parameter is also used in the command.
.PARAMETER Resume
Performs a best effort attempt to resume downloading a partial file. Resume requires OutFile.
.PARAMETER SkipHttpErrorCheck
This parameter causes the cmdlet to ignore HTTP error statuses and continue to process responses. The error responses are written to the pipeline just as if they were successful.
#>
function Invoke-WebRequest { param([switch]$UseBasicParsing, [Uri]$Uri, [Version]$HttpVersion, [WebRequestSession]$WebSession, [String]$SessionVariable, [switch]$AllowUnencryptedAuthentication, [WebAuthenticationType]$Authentication, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [String]$CertificateThumbprint, [X509Certificate]$Certificate, [switch]$SkipCertificateCheck, [WebSslProtocol]$SslProtocol, [SecureString]$Token, [String]$UserAgent, [switch]$DisableKeepAlive, [Int32]$ConnectionTimeoutSeconds, [Int32]$OperationTimeoutSeconds, [IDictionary]$Headers, [switch]$SkipHeaderValidation, [switch]$AllowInsecureRedirect, [Int32]$MaximumRedirection, [Int32]$MaximumRetryCount, [switch]$PreserveAuthorizationOnRedirect, [Int32]$RetryIntervalSec, [WebRequestMethod]$Method, [switch]$PreserveHttpMethodOnRedirect, [UnixDomainSocketEndPoint]$UnixSocket, [switch]$NoProxy, [Object]$Body, [IDictionary]$Form, [String]$ContentType, [String]$TransferEncoding, [String]$InFile, [String]$OutFile, [switch]$PassThru, [switch]$Resume, [switch]$SkipHttpErrorCheck) }

<#
.SYNOPSIS
Gets content from a web page on the internet.

`Invoke-WebRequest [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>] [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>] [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>] [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>] [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect] [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect] [-RetryIntervalSec <Int32>] -CustomMethod <String> [-PreserveHttpMethodOnRedirect] [-UnixSocket <UnixDomainSocketEndPoint>] [-Proxy <Uri>] [-ProxyCredential <PSCredential>] [-ProxyUseDefaultCredentials] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume] [-SkipHttpErrorCheck] [<CommonParameters>]`
.PARAMETER UseBasicParsing
This parameter has been deprecated. Beginning with PowerShell 6.0.0, all Web requests use basic parsing only. This parameter is included for backwards compatibility only and any use of it has no effect on the operation of the cmdlet.
.PARAMETER Uri
Specifies the Uniform Resource Identifier (URI) of the internet resource to which the web request is sent. Enter a URI. This parameter supports HTTP or HTTPS only.
.PARAMETER HttpVersion
Specifies the HTTP version used for the request. The default is 1.1.
.PARAMETER WebSession
Specifies a web request session. Enter the variable name, including the dollar sign ($).
.PARAMETER SessionVariable
Specifies a variable for which this cmdlet creates a web request session and saves it in the value. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER AllowUnencryptedAuthentication
Allows sending of credentials and secrets over unencrypted connections. By default, supplying Credential or any Authentication option with a Uri that doesn't begin with https:// results in an error and the request is aborted to prevent unintentionally communicating secrets in plain text over unencrypted connections. To override this behavior at your own risk, supply the AllowUnencryptedAuthentication parameter.
.PARAMETER Authentication
Specifies the explicit authentication type to use for the request. The default is None. The Authentication parameter can't be used with the UseDefaultCredentials parameter.
.PARAMETER Credential
Specifies a user account that has permission to send the request. The default is the current user.
.PARAMETER UseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to send the web request. This can't be used with Authentication or Credential and may not be supported on all platforms.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to send the request. Enter the certificate thumbprint of the certificate.
.PARAMETER Certificate
Specifies the client certificate that's used for a secure web request. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER SkipCertificateCheck
Skips certificate validation checks. This includes all validations such as expiration, revocation, trusted root authority, etc.
.PARAMETER SslProtocol
Sets the SSL/TLS protocols that are permissible for the web request. By default all, SSL/TLS protocols supported by the system are allowed. SslProtocol allows for limiting to specific protocols for compliance purposes.
.PARAMETER Token
The OAuth or Bearer token to include in the request. Token is required by certain Authentication options. It can't be used independently.
.PARAMETER UserAgent
Specifies a user agent string for the web request.
.PARAMETER DisableKeepAlive
Indicates that the cmdlet sets the KeepAlive value in the HTTP header to False. By default, KeepAlive is True. KeepAlive establishes a persistent connection to the server to facilitate subsequent requests.
.PARAMETER ConnectionTimeoutSeconds
Specifies how long the request can be pending before it times out. Enter a value in seconds. The default value, 0, specifies an indefinite time-out.
.PARAMETER OperationTimeoutSeconds
This timeout applies to data reads within a stream, not to the stream time as a whole. The default value, 0, specifies an indefinite timeout.
.PARAMETER Headers
Specifies the headers of the web request. Enter a hash table or dictionary.
.PARAMETER SkipHeaderValidation
Indicates the cmdlet should add headers to the request without validation.
.PARAMETER AllowInsecureRedirect
Allows redirecting from HTTPS to HTTP. By default, any request that's redirected from HTTPS to HTTP results in an error and the request is aborted to prevent unintentionally communicating in plain text over unencrypted connections. To override this behavior at your own risk, use the AllowInsecureRedirect parameter.
.PARAMETER MaximumRedirection
Specifies how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER MaximumRetryCount
Specifies how many times PowerShell retries a connection when a failure code between 400 and 599, inclusive or 304 is received. Also see RetryIntervalSec parameter for specifying the interval between retries.
.PARAMETER PreserveAuthorizationOnRedirect
Indicates the cmdlet should preserve the Authorization header, when present, across redirections.
.PARAMETER RetryIntervalSec
Specifies the interval between retries for the connection when a failure code between 400 and 599, inclusive or 304 is received. Also see MaximumRetryCount parameter for specifying number of retries. The value must be between 1 and [int]::MaxValue.
.PARAMETER CustomMethod
Specifies a custom method used for the web request. This can be used if the Request Method required by the endpoint isn't an available option on the Method. Method and CustomMethod can't be used together.
.PARAMETER PreserveHttpMethodOnRedirect
Indicates the cmdlet should preserve the method of the request across redirections.
.PARAMETER UnixSocket
Specifies the name of the Unix socket to connect to. This parameter is supported on Unix-based systems and Windows version 1803 and later. For more information about Windows support of Unix sockets, see the Windows/WSL Interop with AF_UNIX blog post.
.PARAMETER Proxy
Specifies a proxy server for the request, rather than connecting directly to the internet resource. Enter the URI of a network proxy server.
.PARAMETER ProxyCredential
Specifies a user account that has permission to use the proxy server specified by the Proxy parameter. The default is the current user.
.PARAMETER ProxyUseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to access the proxy server that is specified by the Proxy parameter.
.PARAMETER Body
Specifies the body of the request. The body is the content of the request that follows the headers. You can also pipe a body value to Invoke-WebRequest.
.PARAMETER Form
Converts a dictionary to a multipart/form-data submission. Form may not be used with Body. If ContentType is used, it's ignored.
.PARAMETER ContentType
Specifies the content type of the web request.
.PARAMETER TransferEncoding
Specifies a value for the transfer-encoding HTTP response header. The acceptable values for this parameter are:
.PARAMETER InFile
Gets the content of the web request body from a file. Enter a path and filename. If you omit the path, the default is the current location.
.PARAMETER OutFile
By default, Invoke-WebRequest returns the results to the pipeline. When you use the OutFile parameter, the results are saved to the specified file and not returned to the pipeline. Enter a path and filename. To send the results to a file and to the pipeline, add the PassThru parameter.
.PARAMETER PassThru
Indicates that the cmdlet returns the results, in addition to writing them to a file. This parameter is valid only when the OutFile parameter is also used in the command.
.PARAMETER Resume
Performs a best effort attempt to resume downloading a partial file. Resume requires OutFile.
.PARAMETER SkipHttpErrorCheck
This parameter causes the cmdlet to ignore HTTP error statuses and continue to process responses. The error responses are written to the pipeline just as if they were successful.
#>
function Invoke-WebRequest { param([switch]$UseBasicParsing, [Uri]$Uri, [Version]$HttpVersion, [WebRequestSession]$WebSession, [String]$SessionVariable, [switch]$AllowUnencryptedAuthentication, [WebAuthenticationType]$Authentication, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [String]$CertificateThumbprint, [X509Certificate]$Certificate, [switch]$SkipCertificateCheck, [WebSslProtocol]$SslProtocol, [SecureString]$Token, [String]$UserAgent, [switch]$DisableKeepAlive, [Int32]$ConnectionTimeoutSeconds, [Int32]$OperationTimeoutSeconds, [IDictionary]$Headers, [switch]$SkipHeaderValidation, [switch]$AllowInsecureRedirect, [Int32]$MaximumRedirection, [Int32]$MaximumRetryCount, [switch]$PreserveAuthorizationOnRedirect, [Int32]$RetryIntervalSec, [String]$CustomMethod, [switch]$PreserveHttpMethodOnRedirect, [UnixDomainSocketEndPoint]$UnixSocket, [Uri]$Proxy, [PSCredential]$ProxyCredential, [switch]$ProxyUseDefaultCredentials, [Object]$Body, [IDictionary]$Form, [String]$ContentType, [String]$TransferEncoding, [String]$InFile, [String]$OutFile, [switch]$PassThru, [switch]$Resume, [switch]$SkipHttpErrorCheck) }

<#
.SYNOPSIS
Gets content from a web page on the internet.

`Invoke-WebRequest [-UseBasicParsing] [-Uri] <Uri> [-HttpVersion <Version>] [-WebSession <WebRequestSession>] [-SessionVariable <String>] [-AllowUnencryptedAuthentication] [-Authentication <WebAuthenticationType>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-CertificateThumbprint <String>] [-Certificate <X509Certificate>] [-SkipCertificateCheck] [-SslProtocol <WebSslProtocol>] [-Token <SecureString>] [-UserAgent <String>] [-DisableKeepAlive] [-ConnectionTimeoutSeconds <Int32>] [-OperationTimeoutSeconds <Int32>] [-Headers <IDictionary>] [-SkipHeaderValidation] [-AllowInsecureRedirect] [-MaximumRedirection <Int32>] [-MaximumRetryCount <Int32>] [-PreserveAuthorizationOnRedirect] [-RetryIntervalSec <Int32>] -CustomMethod <String> [-PreserveHttpMethodOnRedirect] [-UnixSocket <UnixDomainSocketEndPoint>] [-NoProxy] [-Body <Object>] [-Form <IDictionary>] [-ContentType <String>] [-TransferEncoding <String>] [-InFile <String>] [-OutFile <String>] [-PassThru] [-Resume] [-SkipHttpErrorCheck] [<CommonParameters>]`
.PARAMETER UseBasicParsing
This parameter has been deprecated. Beginning with PowerShell 6.0.0, all Web requests use basic parsing only. This parameter is included for backwards compatibility only and any use of it has no effect on the operation of the cmdlet.
.PARAMETER Uri
Specifies the Uniform Resource Identifier (URI) of the internet resource to which the web request is sent. Enter a URI. This parameter supports HTTP or HTTPS only.
.PARAMETER HttpVersion
Specifies the HTTP version used for the request. The default is 1.1.
.PARAMETER WebSession
Specifies a web request session. Enter the variable name, including the dollar sign ($).
.PARAMETER SessionVariable
Specifies a variable for which this cmdlet creates a web request session and saves it in the value. Enter a variable name without the dollar sign ($) symbol.
.PARAMETER AllowUnencryptedAuthentication
Allows sending of credentials and secrets over unencrypted connections. By default, supplying Credential or any Authentication option with a Uri that doesn't begin with https:// results in an error and the request is aborted to prevent unintentionally communicating secrets in plain text over unencrypted connections. To override this behavior at your own risk, supply the AllowUnencryptedAuthentication parameter.
.PARAMETER Authentication
Specifies the explicit authentication type to use for the request. The default is None. The Authentication parameter can't be used with the UseDefaultCredentials parameter.
.PARAMETER Credential
Specifies a user account that has permission to send the request. The default is the current user.
.PARAMETER UseDefaultCredentials
Indicates that the cmdlet uses the credentials of the current user to send the web request. This can't be used with Authentication or Credential and may not be supported on all platforms.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to send the request. Enter the certificate thumbprint of the certificate.
.PARAMETER Certificate
Specifies the client certificate that's used for a secure web request. Enter a variable that contains a certificate or a command or expression that gets the certificate.
.PARAMETER SkipCertificateCheck
Skips certificate validation checks. This includes all validations such as expiration, revocation, trusted root authority, etc.
.PARAMETER SslProtocol
Sets the SSL/TLS protocols that are permissible for the web request. By default all, SSL/TLS protocols supported by the system are allowed. SslProtocol allows for limiting to specific protocols for compliance purposes.
.PARAMETER Token
The OAuth or Bearer token to include in the request. Token is required by certain Authentication options. It can't be used independently.
.PARAMETER UserAgent
Specifies a user agent string for the web request.
.PARAMETER DisableKeepAlive
Indicates that the cmdlet sets the KeepAlive value in the HTTP header to False. By default, KeepAlive is True. KeepAlive establishes a persistent connection to the server to facilitate subsequent requests.
.PARAMETER ConnectionTimeoutSeconds
Specifies how long the request can be pending before it times out. Enter a value in seconds. The default value, 0, specifies an indefinite time-out.
.PARAMETER OperationTimeoutSeconds
This timeout applies to data reads within a stream, not to the stream time as a whole. The default value, 0, specifies an indefinite timeout.
.PARAMETER Headers
Specifies the headers of the web request. Enter a hash table or dictionary.
.PARAMETER SkipHeaderValidation
Indicates the cmdlet should add headers to the request without validation.
.PARAMETER AllowInsecureRedirect
Allows redirecting from HTTPS to HTTP. By default, any request that's redirected from HTTPS to HTTP results in an error and the request is aborted to prevent unintentionally communicating in plain text over unencrypted connections. To override this behavior at your own risk, use the AllowInsecureRedirect parameter.
.PARAMETER MaximumRedirection
Specifies how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER MaximumRetryCount
Specifies how many times PowerShell retries a connection when a failure code between 400 and 599, inclusive or 304 is received. Also see RetryIntervalSec parameter for specifying the interval between retries.
.PARAMETER PreserveAuthorizationOnRedirect
Indicates the cmdlet should preserve the Authorization header, when present, across redirections.
.PARAMETER RetryIntervalSec
Specifies the interval between retries for the connection when a failure code between 400 and 599, inclusive or 304 is received. Also see MaximumRetryCount parameter for specifying number of retries. The value must be between 1 and [int]::MaxValue.
.PARAMETER CustomMethod
Specifies a custom method used for the web request. This can be used if the Request Method required by the endpoint isn't an available option on the Method. Method and CustomMethod can't be used together.
.PARAMETER PreserveHttpMethodOnRedirect
Indicates the cmdlet should preserve the method of the request across redirections.
.PARAMETER UnixSocket
Specifies the name of the Unix socket to connect to. This parameter is supported on Unix-based systems and Windows version 1803 and later. For more information about Windows support of Unix sockets, see the Windows/WSL Interop with AF_UNIX blog post.
.PARAMETER NoProxy
Indicates that the cmdlet shouldn't use a proxy to reach the destination. When you need to bypass the proxy configured in the environment, use this switch. This feature was added in PowerShell 6.0.0.
.PARAMETER Body
Specifies the body of the request. The body is the content of the request that follows the headers. You can also pipe a body value to Invoke-WebRequest.
.PARAMETER Form
Converts a dictionary to a multipart/form-data submission. Form may not be used with Body. If ContentType is used, it's ignored.
.PARAMETER ContentType
Specifies the content type of the web request.
.PARAMETER TransferEncoding
Specifies a value for the transfer-encoding HTTP response header. The acceptable values for this parameter are:
.PARAMETER InFile
Gets the content of the web request body from a file. Enter a path and filename. If you omit the path, the default is the current location.
.PARAMETER OutFile
By default, Invoke-WebRequest returns the results to the pipeline. When you use the OutFile parameter, the results are saved to the specified file and not returned to the pipeline. Enter a path and filename. To send the results to a file and to the pipeline, add the PassThru parameter.
.PARAMETER PassThru
Indicates that the cmdlet returns the results, in addition to writing them to a file. This parameter is valid only when the OutFile parameter is also used in the command.
.PARAMETER Resume
Performs a best effort attempt to resume downloading a partial file. Resume requires OutFile.
.PARAMETER SkipHttpErrorCheck
This parameter causes the cmdlet to ignore HTTP error statuses and continue to process responses. The error responses are written to the pipeline just as if they were successful.
#>
function Invoke-WebRequest { param([switch]$UseBasicParsing, [Uri]$Uri, [Version]$HttpVersion, [WebRequestSession]$WebSession, [String]$SessionVariable, [switch]$AllowUnencryptedAuthentication, [WebAuthenticationType]$Authentication, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [String]$CertificateThumbprint, [X509Certificate]$Certificate, [switch]$SkipCertificateCheck, [WebSslProtocol]$SslProtocol, [SecureString]$Token, [String]$UserAgent, [switch]$DisableKeepAlive, [Int32]$ConnectionTimeoutSeconds, [Int32]$OperationTimeoutSeconds, [IDictionary]$Headers, [switch]$SkipHeaderValidation, [switch]$AllowInsecureRedirect, [Int32]$MaximumRedirection, [Int32]$MaximumRetryCount, [switch]$PreserveAuthorizationOnRedirect, [Int32]$RetryIntervalSec, [String]$CustomMethod, [switch]$PreserveHttpMethodOnRedirect, [UnixDomainSocketEndPoint]$UnixSocket, [switch]$NoProxy, [Object]$Body, [IDictionary]$Form, [String]$ContentType, [String]$TransferEncoding, [String]$InFile, [String]$OutFile, [switch]$PassThru, [switch]$Resume, [switch]$SkipHttpErrorCheck) }

<#
.SYNOPSIS
Combines objects from the pipeline into a single string.

`Join-String [[-Property] <PSPropertyExpression>] [[-Separator] <String>] [-OutputPrefix <String>] [-OutputSuffix <String>] [-UseCulture] [-InputObject <PSObject[]>] [<CommonParameters>]`
.PARAMETER Property
The name of a property, or a property expression, to be converted to text.
.PARAMETER Separator
Text or characters such as a comma or semicolon that's inserted between the text for each pipeline object.
.PARAMETER OutputPrefix
Text that's inserted before the output string. The string can contain special characters such as carriage return (`r), newline (`n), and tab (`t).
.PARAMETER OutputSuffix
Text that's appended to the output string. The string can contain special characters such as carriage return (`r), newline (`n), and tab (`t).
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER InputObject
Specifies the text to be joined. Enter a variable that contains the text, or type a command or expression that gets the objects to join into strings.
#>
function Join-String { param([PSPropertyExpression]$Property, [String]$Separator, [String]$OutputPrefix, [String]$OutputSuffix, [switch]$UseCulture, [PSObject[]]$InputObject) }

<#
.SYNOPSIS
Combines objects from the pipeline into a single string.

`Join-String [[-Property] <PSPropertyExpression>] [[-Separator] <String>] [-OutputPrefix <String>] [-OutputSuffix <String>] [-SingleQuote] [-UseCulture] [-InputObject <PSObject[]>] [<CommonParameters>]`
.PARAMETER Property
The name of a property, or a property expression, to be converted to text.
.PARAMETER Separator
Text or characters such as a comma or semicolon that's inserted between the text for each pipeline object.
.PARAMETER OutputPrefix
Text that's inserted before the output string. The string can contain special characters such as carriage return (`r), newline (`n), and tab (`t).
.PARAMETER OutputSuffix
Text that's appended to the output string. The string can contain special characters such as carriage return (`r), newline (`n), and tab (`t).
.PARAMETER SingleQuote
Wraps the string value of each pipeline object in single quotes.
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER InputObject
Specifies the text to be joined. Enter a variable that contains the text, or type a command or expression that gets the objects to join into strings.
#>
function Join-String { param([PSPropertyExpression]$Property, [String]$Separator, [String]$OutputPrefix, [String]$OutputSuffix, [switch]$SingleQuote, [switch]$UseCulture, [PSObject[]]$InputObject) }

<#
.SYNOPSIS
Combines objects from the pipeline into a single string.

`Join-String [[-Property] <PSPropertyExpression>] [[-Separator] <String>] [-OutputPrefix <String>] [-OutputSuffix <String>] [-DoubleQuote] [-UseCulture] [-InputObject <PSObject[]>] [<CommonParameters>]`
.PARAMETER Property
The name of a property, or a property expression, to be converted to text.
.PARAMETER Separator
Text or characters such as a comma or semicolon that's inserted between the text for each pipeline object.
.PARAMETER OutputPrefix
Text that's inserted before the output string. The string can contain special characters such as carriage return (`r), newline (`n), and tab (`t).
.PARAMETER OutputSuffix
Text that's appended to the output string. The string can contain special characters such as carriage return (`r), newline (`n), and tab (`t).
.PARAMETER DoubleQuote
Wraps the string value of each pipeline object in double-quotes.
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER InputObject
Specifies the text to be joined. Enter a variable that contains the text, or type a command or expression that gets the objects to join into strings.
#>
function Join-String { param([PSPropertyExpression]$Property, [String]$Separator, [String]$OutputPrefix, [String]$OutputSuffix, [switch]$DoubleQuote, [switch]$UseCulture, [PSObject[]]$InputObject) }

<#
.SYNOPSIS
Combines objects from the pipeline into a single string.

`Join-String [[-Property] <PSPropertyExpression>] [[-Separator] <String>] [-OutputPrefix <String>] [-OutputSuffix <String>] [-FormatString <String>] [-UseCulture] [-InputObject <PSObject[]>] [<CommonParameters>]`
.PARAMETER Property
The name of a property, or a property expression, to be converted to text.
.PARAMETER Separator
Text or characters such as a comma or semicolon that's inserted between the text for each pipeline object.
.PARAMETER OutputPrefix
Text that's inserted before the output string. The string can contain special characters such as carriage return (`r), newline (`n), and tab (`t).
.PARAMETER OutputSuffix
Text that's appended to the output string. The string can contain special characters such as carriage return (`r), newline (`n), and tab (`t).
.PARAMETER FormatString
Specifies a format string that specifies how each pipeline object should be formatted before joining them. Use the {0} placeholder to represent the current object. If you need to keep the curly braces ({}) in the formatted string, you can escape them by doubling the curly braces ({{ and }}).
.PARAMETER UseCulture
Uses the list separator for the current culture as the item delimiter. To find the list separator for a culture, use the following command: (Get-Culture).TextInfo.ListSeparator.
.PARAMETER InputObject
Specifies the text to be joined. Enter a variable that contains the text, or type a command or expression that gets the objects to join into strings.
#>
function Join-String { param([PSPropertyExpression]$Property, [String]$Separator, [String]$OutputPrefix, [String]$OutputSuffix, [String]$FormatString, [switch]$UseCulture, [PSObject[]]$InputObject) }

<#
.SYNOPSIS
Measures the time it takes to run scriptblocks and cmdlets.

`Measure-Command [-InputObject <PSObject>] [-Expression] <ScriptBlock> [<CommonParameters>]`
.PARAMETER InputObject
Objects bound to the InputObject parameter are optional input for the scriptblock passed to the Expression parameter. Inside the scriptblock, $_ can be used to reference the current object in the pipeline.
.PARAMETER Expression
Specifies the expression that is being timed. Enclose the expression in braces ({}).
#>
function Measure-Command { param([PSObject]$InputObject, [ScriptBlock]$Expression) }

<#
.SYNOPSIS
Calculates the numeric properties of objects, and the characters, words, and lines in string objects, such as files of text.

`Measure-Object [[-Property] <PSPropertyExpression[]>] [-InputObject <PSObject>] [-StandardDeviation] [-Sum] [-AllStats] [-Average] [-Maximum] [-Minimum] [<CommonParameters>]`
.PARAMETER Property
Specifies one or more properties to measure. If you do not specify any other measures, Measure-Object counts the objects that have the properties you specify.
.PARAMETER InputObject
Specifies the objects to be measured. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER StandardDeviation
Indicates that the cmdlet displays the standard deviation of the values of the specified properties.
.PARAMETER Sum
Indicates that the cmdlet displays the sum of the values of the specified properties.
.PARAMETER AllStats
Indicates that the cmdlet displays all the statistics of the specified properties.
.PARAMETER Average
Indicates that the cmdlet displays the average value of the specified properties.
.PARAMETER Maximum
Indicates that the cmdlet displays the maximum value of the specified properties.
.PARAMETER Minimum
Indicates that the cmdlet displays the minimum value of the specified properties.
#>
function Measure-Object { param([PSPropertyExpression[]]$Property, [PSObject]$InputObject, [switch]$StandardDeviation, [switch]$Sum, [switch]$AllStats, [switch]$Average, [switch]$Maximum, [switch]$Minimum) }

<#
.SYNOPSIS
Calculates the numeric properties of objects, and the characters, words, and lines in string objects, such as files of text.

`Measure-Object [[-Property] <PSPropertyExpression[]>] [-InputObject <PSObject>] [-Line] [-Word] [-Character] [-IgnoreWhiteSpace] [<CommonParameters>]`
.PARAMETER Property
Specifies one or more properties to measure. If you do not specify any other measures, Measure-Object counts the objects that have the properties you specify.
.PARAMETER InputObject
Specifies the objects to be measured. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER Line
Indicates that the cmdlet counts the number of lines in the input objects.
.PARAMETER Word
Indicates that the cmdlet counts the number of words in the input objects.
.PARAMETER Character
Indicates that the cmdlet counts the number of characters in the input objects.
.PARAMETER IgnoreWhiteSpace
Indicates that the cmdlet ignores white space in character counts. By default, white space is not ignored.
#>
function Measure-Object { param([PSPropertyExpression[]]$Property, [PSObject]$InputObject, [switch]$Line, [switch]$Word, [switch]$Character, [switch]$IgnoreWhiteSpace) }

<#
.SYNOPSIS
Creates a new alias.

`New-Alias [-Name] <String> [-Value] <String> [-Description <String>] [-Option <ScopedItemOptions>] [-PassThru] [-Scope <String>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the new alias. You can use any alphanumeric characters in an alias, but the first character cannot be a number.
.PARAMETER Value
Specifies the name of the cmdlet or command element that is being aliased.
.PARAMETER Description
Specifies a description of the alias. You can type any string. If the description includes spaces, enclose it in quotation marks.
.PARAMETER Option
Specifies the value of the Options property of the alias. Valid values are:
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Scope
Specifies the scope of the new alias. The acceptable values for this parameter are:
.PARAMETER Force
Indicates that the cmdlet acts like Set-Alias if the alias named already exists.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-Alias { param([String]$Name, [String]$Value, [String]$Description, [ScopedItemOptions]$Option, [switch]$PassThru, [String]$Scope, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a new event.

`New-Event [-SourceIdentifier] <String> [[-Sender] <PSObject>] [[-EventArguments] <PSObject[]>] [[-MessageData] <PSObject>] [<CommonParameters>]`
.PARAMETER SourceIdentifier
Specifies a name for the new event. This parameter is required, and it must be unique in the session.
.PARAMETER Sender
Specifies the object that raises the event. The default is the PowerShell engine.
.PARAMETER EventArguments
Specifies an object that contains options for the event.
.PARAMETER MessageData
Specifies additional data associated with the event. The value of this parameter appears in the MessageData property of the event object.
#>
function New-Event { param([String]$SourceIdentifier, [PSObject]$Sender, [PSObject[]]$EventArguments, [PSObject]$MessageData) }

<#
.SYNOPSIS
Creates a GUID.

`New-Guid [<CommonParameters>]`
#>
function New-Guid { param() }

<#
.SYNOPSIS
Creates a GUID.

`New-Guid [-Empty] [<CommonParameters>]`
.PARAMETER Empty
Indicates that this cmdlet creates an empty GUID. An empty GUID has all zeros in its string.
#>
function New-Guid { param([switch]$Empty) }

<#
.SYNOPSIS
Creates a GUID.

`New-Guid [-InputObject <String>] [<CommonParameters>]`
.PARAMETER InputObject
This parameter accepts a string representing a GUID and converts it to a GUID object.
#>
function New-Guid { param([String]$InputObject) }

<#
.SYNOPSIS
Creates an instance of a Microsoft .NET Framework or COM object.

`New-Object [-TypeName] <String> [[-ArgumentList] <Object[]>] [-Property <IDictionary>] [<CommonParameters>]`
.PARAMETER TypeName
Specifies the fully qualified name of the .NET Framework class. You cannot specify both the TypeName parameter and the ComObject parameter.
.PARAMETER ArgumentList
Specifies an array of arguments to pass to the constructor of the .NET Framework class. If the constructor takes a single parameter that is an array, you must wrap that parameter inside another array. For example:
.PARAMETER Property
Sets property values and invokes methods of the new object.
#>
function New-Object { param([String]$TypeName, [Object[]]$ArgumentList, [IDictionary]$Property) }

<#
.SYNOPSIS
Creates an instance of a Microsoft .NET Framework or COM object.

`New-Object [-ComObject] <String> [-Strict] [-Property <IDictionary>] [<CommonParameters>]`
.PARAMETER ComObject
Specifies the programmatic identifier (ProgID) of the COM object.
.PARAMETER Strict
Indicates that the cmdlet generates a non-terminating error when a COM object that you attempt to create uses an interop assembly. This feature distinguishes actual COM objects from .NET Framework objects with COM-callable wrappers.
.PARAMETER Property
Sets property values and invokes methods of the new object.
#>
function New-Object { param([String]$ComObject, [switch]$Strict, [IDictionary]$Property) }

<#
.SYNOPSIS
Creates a temporary file.

`New-TemporaryFile [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-TemporaryFile { param([switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a TimeSpan object.

`New-TimeSpan [[-Start] <DateTime>] [[-End] <DateTime>] [<CommonParameters>]`
.PARAMETER Start
Specifies the start of a time span. Enter a string that represents the date and time, such as "3/15/09" or a DateTime object, such as one from a Get-Date command. The default value is the current date and time.
.PARAMETER End
Specifies the end of a time span. The default value is the current date and time.
#>
function New-TimeSpan { param([DateTime]$Start, [DateTime]$End) }

<#
.SYNOPSIS
Creates a TimeSpan object.

`New-TimeSpan [-Days <Int32>] [-Hours <Int32>] [-Minutes <Int32>] [-Seconds <Int32>] [-Milliseconds <Int32>] [<CommonParameters>]`
.PARAMETER Days
Specifies the days in the time span. The default value is 0.
.PARAMETER Hours
Specifies the hours in the time span. The default value is 0.
.PARAMETER Minutes
Specifies the minutes in the time span. The default value is 0.
.PARAMETER Seconds
Specifies the length of the time span in seconds. The default value is 0.
.PARAMETER Milliseconds
Specifies the length of the time span in milliseconds. The default value is 0.
#>
function New-TimeSpan { param([Int32]$Days, [Int32]$Hours, [Int32]$Minutes, [Int32]$Seconds, [Int32]$Milliseconds) }

<#
.SYNOPSIS
Creates a new variable.

`New-Variable [-Name] <String> [[-Value] <Object>] [-Description <String>] [-Option <ScopedItemOptions>] [-Visibility <SessionStateEntryVisibility>] [-Force] [-PassThru] [-Scope <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies a name for the new variable.
.PARAMETER Value
Specifies the initial value of the variable.
.PARAMETER Description
Specifies a description of the variable.
.PARAMETER Option
Specifies the value of the Options property of the variable. The acceptable values for this parameter are:
.PARAMETER Visibility
Determines whether the variable is visible outside of the session in which it was created. This parameter is designed for use in scripts and commands that will be delivered to other users. The acceptable values for this parameter are:
.PARAMETER Force
Indicates that the cmdlet creates a variable with the same name as an existing read-only variable.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Scope
Specifies the scope of the new variable. The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-Variable { param([String]$Name, [Object]$Value, [String]$Description, [ScopedItemOptions]$Option, [SessionStateEntryVisibility]$Visibility, [switch]$Force, [switch]$PassThru, [String]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sends output to a file.

`Out-File [-FilePath] <string> [[-Encoding] <Encoding>] [-Append] [-Force] [-NoClobber] [-Width <int>] [-NoNewline] [-InputObject <psobject>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER FilePath
Specifies the path to the output file.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER Append
Adds the output to the end of an existing file.
.PARAMETER Force
Overrides the read-only attribute and overwrites an existing read-only file. The Force parameter doesn't override security restrictions.
.PARAMETER NoClobber
NoClobber prevents an existing file from being overwritten and displays a message that the file already exists. By default, if a file exists in the specified path, Out-File overwrites the file without warning.
.PARAMETER Width
Specifies the maximum number of characters in each line of output. Any additional characters are truncated, not wrapped. If this parameter isn't used, the width is determined by the characteristics of the host. The default for the PowerShell console is 80 characters. If you want to control the width for all invocations of Out-File as well as the redirection operators (> and >>), set $PSDefaultParameterValues['Out-File:Width'] = 2000 before using Out-File.
.PARAMETER NoNewline
Specifies that the content written to the file doesn't end with a newline character. The string representations of the input objects are concatenated to form the output. No spaces or newlines are inserted between the output strings. No newline is added after the last output string.
.PARAMETER InputObject
Specifies the objects to be written to the file. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Out-File { param([string]$FilePath, [Encoding]$Encoding, [switch]$Append, [switch]$Force, [switch]$NoClobber, [int]$Width, [switch]$NoNewline, [psobject]$InputObject, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sends output to a file.

`Out-File [[-Encoding] <Encoding>] -LiteralPath <string> [-Append] [-Force] [-NoClobber] [-Width <int>] [-NoNewline] [-InputObject <psobject>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER LiteralPath
Specifies the path to the output file. The LiteralPath parameter is used exactly as it's typed. Wildcard characters aren't accepted. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences. For more information, see about_Quoting_Rules.
.PARAMETER Append
Adds the output to the end of an existing file.
.PARAMETER Force
Overrides the read-only attribute and overwrites an existing read-only file. The Force parameter doesn't override security restrictions.
.PARAMETER NoClobber
NoClobber prevents an existing file from being overwritten and displays a message that the file already exists. By default, if a file exists in the specified path, Out-File overwrites the file without warning.
.PARAMETER Width
Specifies the maximum number of characters in each line of output. Any additional characters are truncated, not wrapped. If this parameter isn't used, the width is determined by the characteristics of the host. The default for the PowerShell console is 80 characters. If you want to control the width for all invocations of Out-File as well as the redirection operators (> and >>), set $PSDefaultParameterValues['Out-File:Width'] = 2000 before using Out-File.
.PARAMETER NoNewline
Specifies that the content written to the file doesn't end with a newline character. The string representations of the input objects are concatenated to form the output. No spaces or newlines are inserted between the output strings. No newline is added after the last output string.
.PARAMETER InputObject
Specifies the objects to be written to the file. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Out-File { param([Encoding]$Encoding, [string]$LiteralPath, [switch]$Append, [switch]$Force, [switch]$NoClobber, [int]$Width, [switch]$NoNewline, [psobject]$InputObject, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sends output to an interactive table in a separate window.

`Out-GridView [-InputObject <PSObject>] [-Title <String>] [-PassThru] [<CommonParameters>]`
.PARAMETER InputObject
Specifies object that the cmdlet accepts as input for Out-GridView.
.PARAMETER Title
Specifies the text that appears in the title bar of the Out-GridView window. By default, the title bar displays the command that invokes Out-GridView.
.PARAMETER PassThru
Indicates that the cmdlet sends items from the interactive window down the pipeline as input to other commands. By default, this cmdlet does not generate any output. This parameter is equivalent to using the Multiple value of the OutputMode parameter.
#>
function Out-GridView { param([PSObject]$InputObject, [String]$Title, [switch]$PassThru) }

<#
.SYNOPSIS
Sends output to an interactive table in a separate window.

`Out-GridView [-InputObject <PSObject>] [-Title <String>] [-Wait] [<CommonParameters>]`
.PARAMETER InputObject
Specifies object that the cmdlet accepts as input for Out-GridView.
.PARAMETER Title
Specifies the text that appears in the title bar of the Out-GridView window. By default, the title bar displays the command that invokes Out-GridView.
.PARAMETER Wait
Indicates that the cmdlet suppresses the command prompt and prevents Windows PowerShell from closing until the Out-GridView window is closed. By default, the command prompt returns when the Out-GridView window opens.
#>
function Out-GridView { param([PSObject]$InputObject, [String]$Title, [switch]$Wait) }

<#
.SYNOPSIS
Sends output to an interactive table in a separate window.

`Out-GridView [-InputObject <PSObject>] [-Title <String>] [-OutputMode <OutputModeOption>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies object that the cmdlet accepts as input for Out-GridView.
.PARAMETER Title
Specifies the text that appears in the title bar of the Out-GridView window. By default, the title bar displays the command that invokes Out-GridView.
.PARAMETER OutputMode
Specifies the items that the interactive window sends down the pipeline as input to other commands. By default, this cmdlet does not generate any output. To send items from the interactive window down the pipeline, click to select the items and then click OK.
#>
function Out-GridView { param([PSObject]$InputObject, [String]$Title, [OutputModeOption]$OutputMode) }

<#
.SYNOPSIS
Sends output to a printer.

`Out-Printer [[-Name] <String>] [-InputObject <PSObject>] [<CommonParameters>]`
.PARAMETER Name
Sends the output to the specified printer. The parameter name Name is optional.
.PARAMETER InputObject
Specifies the objects to be sent to the printer. Enter a variable that contains the objects, or type a command or expression that gets the objects.
#>
function Out-Printer { param([String]$Name, [PSObject]$InputObject) }

<#
.SYNOPSIS
Outputs input objects as a string.

`Out-String [-Width <Int32>] [-NoNewline] [-InputObject <PSObject>] [<CommonParameters>]`
.PARAMETER Width
Specifies the number of characters in each line of output. Any additional characters are wrapped to the next line or truncated depending on the formatter cmdlet used. The Width parameter applies only to objects that are being formatted. If you omit this parameter, the width is determined by the characteristics of the host program. In terminal (console) windows, the current window width is used as the default value. PowerShell console windows default to a width of 80 characters on installation.
.PARAMETER NoNewline
Removes all newlines from output generated by the PowerShell formatter. Newlines that are part of the string objects are preserved.
.PARAMETER InputObject
Specifies the objects to be written to a string. Enter a variable that contains the objects, or type a command or expression that gets the objects.
#>
function Out-String { param([Int32]$Width, [switch]$NoNewline, [PSObject]$InputObject) }

<#
.SYNOPSIS
Outputs input objects as a string.

`Out-String [-Stream] [-Width <Int32>] [-InputObject <PSObject>] [<CommonParameters>]`
.PARAMETER Stream
By default, Out-String outputs a single string formatted as you would see it in the console including any blank headers or trailing newlines. The Stream parameter enables Out-String to output each line one by one. The only exception to this are multiline strings. In that case, Out-String will still output the string as a single, multiline string.
.PARAMETER Width
Specifies the number of characters in each line of output. Any additional characters are wrapped to the next line or truncated depending on the formatter cmdlet used. The Width parameter applies only to objects that are being formatted. If you omit this parameter, the width is determined by the characteristics of the host program. In terminal (console) windows, the current window width is used as the default value. PowerShell console windows default to a width of 80 characters on installation.
.PARAMETER InputObject
Specifies the objects to be written to a string. Enter a variable that contains the objects, or type a command or expression that gets the objects.
#>
function Out-String { param([switch]$Stream, [Int32]$Width, [PSObject]$InputObject) }

<#
.SYNOPSIS
Reads a line of input from the console.

`Read-Host [[-Prompt] <Object>] [-MaskInput] [<CommonParameters>]`
.PARAMETER Prompt
Specifies the text of the prompt. Type a string. If the string includes spaces, enclose it in quotation marks. PowerShell appends a colon (:) to the text that you enter.
.PARAMETER MaskInput
Indicates that the cmdlet displays asterisks (*) in place of the characters that the user types as input. When you use this parameter, the output of the Read-Host cmdlet is a String object. This allows you to safely prompt for a password that is returned as plaintext instead of SecureString.
#>
function Read-Host { param([Object]$Prompt, [switch]$MaskInput) }

<#
.SYNOPSIS
Reads a line of input from the console.

`Read-Host [[-Prompt] <Object>] [-AsSecureString] [<CommonParameters>]`
.PARAMETER Prompt
Specifies the text of the prompt. Type a string. If the string includes spaces, enclose it in quotation marks. PowerShell appends a colon (:) to the text that you enter.
.PARAMETER AsSecureString
Indicates that the cmdlet displays asterisks (*) in place of the characters that the user types as input. When you use this parameter, the output of the Read-Host cmdlet is a SecureString object (System.Security.SecureString).
#>
function Read-Host { param([Object]$Prompt, [switch]$AsSecureString) }

<#
.SYNOPSIS
Subscribes to events that are generated by the PowerShell engine and by the New-Event cmdlet.

`Register-EngineEvent [-SourceIdentifier] <String> [[-Action] <ScriptBlock>] [-MessageData <PSObject>] [-SupportEvent] [-Forward] [-MaxTriggerCount <Int32>] [<CommonParameters>]`
.PARAMETER SourceIdentifier
Specifies the source identifier of the event to which you are subscribing. The source identifier must be unique in the current session. This parameter is required.
.PARAMETER Action
Specifies commands to handle the events. The commands in the Action run when an event is raised, instead of sending the event to the event queue. Enclose the commands in braces ({}) to create a scriptblock.
.PARAMETER MessageData
This parameter is part of the base class for all Event cmdlets. The Register-EngineEvent doesn't use this parameter. Any data passed to this parameter is ignored.
.PARAMETER SupportEvent
Indicates that the cmdlet hides the event subscription. Add this parameter when the current subscription is part of a more complex event registration mechanism and it should not be discovered independently.
.PARAMETER Forward
Indicates that the cmdlet sends events for this subscription to the session on the local computer. Use this parameter when you are registering for events on a remote computer or in a remote session.
.PARAMETER MaxTriggerCount
Specifies the maximum number of times that the action is executed for the event subscription.
#>
function Register-EngineEvent { param([String]$SourceIdentifier, [ScriptBlock]$Action, [PSObject]$MessageData, [switch]$SupportEvent, [switch]$Forward, [Int32]$MaxTriggerCount) }

<#
.SYNOPSIS
Subscribes to the events that are generated by a Microsoft .NET Framework object.

`Register-ObjectEvent [-InputObject] <PSObject> [-EventName] <String> [[-SourceIdentifier] <String>] [[-Action] <ScriptBlock>] [-MessageData <PSObject>] [-SupportEvent] [-Forward] [-MaxTriggerCount <Int32>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the .NET object that generates the events. Enter a variable that contains the object, or type a command or expression that gets the object.
.PARAMETER EventName
Specifies the event to which you are subscribing.
.PARAMETER SourceIdentifier
Specifies a name that you select for the subscription. The name that you select must be unique in the current session. The default value is the GUID that PowerShell assigns.
.PARAMETER Action
Specifies the commands to handle the event. The commands in the Action run when an event is raised, instead of sending the event to the event queue. Enclose the commands in braces ({}) to create a scriptblock.
.PARAMETER MessageData
Specifies any additional data to be associated with this event subscription. The value of this parameter appears in the MessageData property of all events associated with this subscription.
.PARAMETER SupportEvent
Indicates that the cmdlet hides the event subscription. Use this parameter when the current subscription is part of a more complex event registration mechanism and should not be discovered independently.
.PARAMETER Forward
Indicates that the cmdlet sends events for this subscription to a remote session. Use this parameter when you are registering for events on a remote computer or in a remote session.
.PARAMETER MaxTriggerCount
Specifies the maximum number of times an event can be triggered.
#>
function Register-ObjectEvent { param([PSObject]$InputObject, [String]$EventName, [String]$SourceIdentifier, [ScriptBlock]$Action, [PSObject]$MessageData, [switch]$SupportEvent, [switch]$Forward, [Int32]$MaxTriggerCount) }

<#
.SYNOPSIS
Remove an alias from the current session.

`Remove-Alias [-Name] <String[]> [-Scope <String>] [-Force] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the alias to remove.
.PARAMETER Scope
Affects only the aliases in the specified scope. The default scope is Local. For more information, see about_Scopes.
.PARAMETER Force
Indicates that the cmdlet removes an alias, including aliases with the Option property set to ReadOnly. The Force parameter can't remove an alias with an Option property set to Constant.
#>
function Remove-Alias { param([String[]]$Name, [String]$Scope, [switch]$Force) }

<#
.SYNOPSIS
Deletes events from the event queue.

`Remove-Event [-SourceIdentifier] <String> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER SourceIdentifier
Specifies the source identifier for which this cmdlet deletes events from. Wildcards are not permitted. An EventIdentifier or SourceIdentifier parameter is required in every command.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-Event { param([String]$SourceIdentifier, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes events from the event queue.

`Remove-Event [-EventIdentifier] <Int32> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER EventIdentifier
Specifies the event identifier for which the cmdlet deletes. An EventIdentifier or SourceIdentifier parameter is required in every command.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-Event { param([Int32]$EventIdentifier, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes breakpoints from the current console.

`Remove-PSBreakpoint [-Breakpoint] <Breakpoint[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Breakpoint
Specifies the breakpoints to delete. Enter a variable that contains breakpoint objects or a command that gets breakpoint objects, such as a Get-PSBreakpoint command. You can also pipe breakpoint objects to Remove-PSBreakpoint.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSBreakpoint { param([Breakpoint[]]$Breakpoint, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes breakpoints from the current console.

`Remove-PSBreakpoint [-Id] <Int32[]> [-Runspace <Runspace>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies breakpoint IDs for which this cmdlet deletes breakpoints.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSBreakpoint { param([Int32[]]$Id, [Runspace]$Runspace, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes extended types from the current session.

`Remove-TypeData -TypeData <TypeData> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER TypeData
Specifies the type data that this cmdlet deletes from the session. This parameter is required. Enter a variable that contains TypeData objects (System.Management.Automation.Runspaces.TypeData) or a command that gets TypeData objects, such as a Get-TypeData command. You can also pipe TypeData objects to Remove-TypeData.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-TypeData { param([TypeData]$TypeData, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes extended types from the current session.

`Remove-TypeData [-TypeName] <String> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER TypeName
Specifies the types that this cmdlet deletes all extended type data for. For types in the System namespace, enter the short name. Otherwise, the full type name is required. Wildcards are not supported.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-TypeData { param([String]$TypeName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes extended types from the current session.

`Remove-TypeData -Path <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies an array of files that this cmdlet deletes from the session extended type data. This parameter is required.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-TypeData { param([String[]]$Path, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes a variable and its value.

`Remove-Variable [-Name] <String[]> [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Scope <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the variable to be removed. The parameter name (Name) is optional. Wildcards are permitted
.PARAMETER Include
Specifies an array of items that this cmdlet deletes in the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcards are permitted.
.PARAMETER Exclude
Specifies an array of items that this cmdlet omits from the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcards are permitted.
.PARAMETER Force
Indicates that the cmdlet removes a variable even if it is read-only. Even using the Force parameter, the cmdlet cannot remove a constant.
.PARAMETER Scope
Gets only the variables in the specified scope. The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-Variable { param([String[]]$Name, [String[]]$Include, [String[]]$Exclude, [switch]$Force, [String]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Selects objects or object properties.

`Select-Object [-InputObject <PSObject>] [[-Property] <Object[]>] [-ExcludeProperty <String[]>] [-ExpandProperty <String>] [-Unique] [-CaseInsensitive] [-Last <Int32>] [-First <Int32>] [-Skip <Int32>] [-Wait] [<CommonParameters>]`
.PARAMETER InputObject
Specifies objects to send to the cmdlet through the pipeline. This parameter enables you to pipe objects to Select-Object.
.PARAMETER Property
Specifies the properties to select. These properties are added as NoteProperty members to the output objects. Wildcards are permitted. If the input object doesn't have the property named, the value of the new NoteProperty is set to $null.
.PARAMETER ExcludeProperty
Specifies the properties that this cmdlet excludes from the operation. Wildcards are permitted.
.PARAMETER ExpandProperty
Specifies a property to select, and indicates that an attempt should be made to expand that property. If the input object pipeline doesn't have the property named, Select-Object returns an error. This parameter supports wildcards. However, the wildcard character must resolve to a single property name. If the wildcard character resolves to more than one property name, Select-Object returns an error.
.PARAMETER Unique
Specifies that if a subset of the input objects has identical properties and values, only a single member of the subset should be selected.
.PARAMETER CaseInsensitive
By default, when you use the Unique parameter the cmdlet uses case-sensitive comparisons. When you use this parameter, the cmdlet uses case-insensitive comparisons.
.PARAMETER Last
Specifies the number of objects to select from the end of a collection of input objects. If the command uses the Skip parameter it skips items from the end of the collection, then returns the last number of objects specified by the Last parameter after skipping.
.PARAMETER First
Specifies the number of objects to select from the beginning of a collection of input objects. When you use this parameter with the Skip parameter, Select-Object selects the first number of objects after skipping the number of objects specified by Skip.
.PARAMETER Skip
Skips (doesn't select) the specified number of items. By default, the Skip parameter counts from the beginning of the collection of objects. Unlike the Index parameter, which starts counting at 0, the Skip parameter begins at 1.
.PARAMETER Wait
Indicates that the cmdlet turns off optimization. PowerShell runs commands in the order that they appear in the command pipeline and lets them generate all objects. By default, if you include a Select-Object command with the First or Index parameters in a command pipeline, PowerShell stops the command that generates the objects as soon as the selected number of objects is generated.
#>
function Select-Object { param([PSObject]$InputObject, [Object[]]$Property, [String[]]$ExcludeProperty, [String]$ExpandProperty, [switch]$Unique, [switch]$CaseInsensitive, [Int32]$Last, [Int32]$First, [Int32]$Skip, [switch]$Wait) }

<#
.SYNOPSIS
Selects objects or object properties.

`Select-Object [-InputObject <PSObject>] [[-Property] <Object[]>] [-ExcludeProperty <String[]>] [-ExpandProperty <String>] [-Unique] [-CaseInsensitive] [-Skip <Int32>] [-SkipLast <Int32>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies objects to send to the cmdlet through the pipeline. This parameter enables you to pipe objects to Select-Object.
.PARAMETER Property
Specifies the properties to select. These properties are added as NoteProperty members to the output objects. Wildcards are permitted. If the input object doesn't have the property named, the value of the new NoteProperty is set to $null.
.PARAMETER ExcludeProperty
Specifies the properties that this cmdlet excludes from the operation. Wildcards are permitted.
.PARAMETER ExpandProperty
Specifies a property to select, and indicates that an attempt should be made to expand that property. If the input object pipeline doesn't have the property named, Select-Object returns an error. This parameter supports wildcards. However, the wildcard character must resolve to a single property name. If the wildcard character resolves to more than one property name, Select-Object returns an error.
.PARAMETER Unique
Specifies that if a subset of the input objects has identical properties and values, only a single member of the subset should be selected.
.PARAMETER CaseInsensitive
By default, when you use the Unique parameter the cmdlet uses case-sensitive comparisons. When you use this parameter, the cmdlet uses case-insensitive comparisons.
.PARAMETER Skip
Skips (doesn't select) the specified number of items. By default, the Skip parameter counts from the beginning of the collection of objects. Unlike the Index parameter, which starts counting at 0, the Skip parameter begins at 1.
.PARAMETER SkipLast
Skips (doesn't select) the specified number of items from the end of the list or array. Works in the same way as using Skip together with Last parameter.
#>
function Select-Object { param([PSObject]$InputObject, [Object[]]$Property, [String[]]$ExcludeProperty, [String]$ExpandProperty, [switch]$Unique, [switch]$CaseInsensitive, [Int32]$Skip, [Int32]$SkipLast) }

<#
.SYNOPSIS
Selects objects or object properties.

`Select-Object [-InputObject <PSObject>] [-Unique] [-CaseInsensitive] [-Wait] [-Index <Int32[]>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies objects to send to the cmdlet through the pipeline. This parameter enables you to pipe objects to Select-Object.
.PARAMETER Unique
Specifies that if a subset of the input objects has identical properties and values, only a single member of the subset should be selected.
.PARAMETER CaseInsensitive
By default, when you use the Unique parameter the cmdlet uses case-sensitive comparisons. When you use this parameter, the cmdlet uses case-insensitive comparisons.
.PARAMETER Wait
Indicates that the cmdlet turns off optimization. PowerShell runs commands in the order that they appear in the command pipeline and lets them generate all objects. By default, if you include a Select-Object command with the First or Index parameters in a command pipeline, PowerShell stops the command that generates the objects as soon as the selected number of objects is generated.
.PARAMETER Index
Selects objects from an array based on their index values. Enter the indexes in a comma-separated list. Indexes in an array begin with 0, where 0 represents the first value and (n-1) represents the last value.
#>
function Select-Object { param([PSObject]$InputObject, [switch]$Unique, [switch]$CaseInsensitive, [switch]$Wait, [Int32[]]$Index) }

<#
.SYNOPSIS
Selects objects or object properties.

`Select-Object [-InputObject <PSObject>] [-Unique] [-CaseInsensitive] [-SkipIndex <Int32[]>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies objects to send to the cmdlet through the pipeline. This parameter enables you to pipe objects to Select-Object.
.PARAMETER Unique
Specifies that if a subset of the input objects has identical properties and values, only a single member of the subset should be selected.
.PARAMETER CaseInsensitive
By default, when you use the Unique parameter the cmdlet uses case-sensitive comparisons. When you use this parameter, the cmdlet uses case-insensitive comparisons.
.PARAMETER SkipIndex
Skips (doesn't select) the objects from an array based on their index values. Enter the indexes in a comma-separated list. Indexes in an array begin with 0, where 0 represents the first value and (n-1) represents the last value.
#>
function Select-Object { param([PSObject]$InputObject, [switch]$Unique, [switch]$CaseInsensitive, [Int32[]]$SkipIndex) }

<#
.SYNOPSIS
Finds text in strings and files.

`Select-String [-Culture <String>] [-Pattern] <String[]> [-Path] <String[]> [-SimpleMatch] [-CaseSensitive] [-Quiet] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches] [-Encoding <Encoding>] [-Context <Int32[]>] [<CommonParameters>]`
.PARAMETER Culture
Specifies a culture name to match the specified pattern. The Culture parameter must be used with the SimpleMatch parameter. The default behavior uses the culture of the current PowerShell runspace (session).
.PARAMETER Pattern
Specifies the text to find on each line. The pattern value is treated as a regular expression. The parameter accepts multiple patterns in an array. If you specify more than one pattern, Select-String returns matches for each pattern.
.PARAMETER Path
Specifies the path to the files to search. Wildcards are permitted. The default location is the local directory. Specify files in the directory, such as log1.txt, *.doc, or *.*. If you specify only a directory, the command fails. Paths containing spaces must be enclosed in quotes. For more information, see about_Quoting_Rules.
.PARAMETER SimpleMatch
Indicates that the cmdlet uses a simple match rather than a regular expression match. In a simple match, Select-String searches the input for the text in the Pattern parameter. It doesn't interpret the value of the Pattern parameter as a regular expression statement.
.PARAMETER CaseSensitive
Indicates that the cmdlet matches are case-sensitive. By default, matches aren't case-sensitive.
.PARAMETER Quiet
Indicates that the cmdlet returns a simple response instead of a MatchInfo object. The returned value is $true if the pattern is found or $null if the pattern is not found.
.PARAMETER List
Only the first instance of matching text is returned from each input file. This is the most efficient way to retrieve a list of files that have contents matching the regular expression.
.PARAMETER NoEmphasis
By default, Select-String highlights the string that matches the pattern you searched for with the Pattern parameter. The NoEmphasis parameter disables the highlighting.
.PARAMETER Include
Includes the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Exclude the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER NotMatch
The NotMatch parameter finds text that doesn't match the specified pattern.
.PARAMETER AllMatches
Indicates that the cmdlet searches for more than one match in each line of text. Without this parameter, Select-String finds only the first match in each line of text.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER Context
Captures the specified number of lines before and after the line that matches the pattern.
#>
function Select-String { param([String]$Culture, [String[]]$Pattern, [String[]]$Path, [switch]$SimpleMatch, [switch]$CaseSensitive, [switch]$Quiet, [switch]$List, [switch]$NoEmphasis, [String[]]$Include, [String[]]$Exclude, [switch]$NotMatch, [switch]$AllMatches, [Encoding]$Encoding, [Int32[]]$Context) }

<#
.SYNOPSIS
Finds text in strings and files.

`Select-String [-Culture <String>] -InputObject <PSObject> [-Pattern] <String[]> -Raw [-SimpleMatch] [-CaseSensitive] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches] [-Encoding <Encoding>] [-Context <Int32[]>] [<CommonParameters>]`
.PARAMETER Culture
Specifies a culture name to match the specified pattern. The Culture parameter must be used with the SimpleMatch parameter. The default behavior uses the culture of the current PowerShell runspace (session).
.PARAMETER InputObject
Specifies the text to be searched. Enter a variable that contains the text, or type a command or expression that gets the text.
.PARAMETER Pattern
Specifies the text to find on each line. The pattern value is treated as a regular expression. The parameter accepts multiple patterns in an array. If you specify more than one pattern, Select-String returns matches for each pattern.
.PARAMETER Raw
Causes the cmdlet to output only the matching strings, rather than MatchInfo objects. This behavior is most similar to the Unix grep or Windows findstr.exe commands.
.PARAMETER SimpleMatch
Indicates that the cmdlet uses a simple match rather than a regular expression match. In a simple match, Select-String searches the input for the text in the Pattern parameter. It doesn't interpret the value of the Pattern parameter as a regular expression statement.
.PARAMETER CaseSensitive
Indicates that the cmdlet matches are case-sensitive. By default, matches aren't case-sensitive.
.PARAMETER List
Only the first instance of matching text is returned from each input file. This is the most efficient way to retrieve a list of files that have contents matching the regular expression.
.PARAMETER NoEmphasis
By default, Select-String highlights the string that matches the pattern you searched for with the Pattern parameter. The NoEmphasis parameter disables the highlighting.
.PARAMETER Include
Includes the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Exclude the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER NotMatch
The NotMatch parameter finds text that doesn't match the specified pattern.
.PARAMETER AllMatches
Indicates that the cmdlet searches for more than one match in each line of text. Without this parameter, Select-String finds only the first match in each line of text.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER Context
Captures the specified number of lines before and after the line that matches the pattern.
#>
function Select-String { param([String]$Culture, [PSObject]$InputObject, [String[]]$Pattern, [switch]$Raw, [switch]$SimpleMatch, [switch]$CaseSensitive, [switch]$List, [switch]$NoEmphasis, [String[]]$Include, [String[]]$Exclude, [switch]$NotMatch, [switch]$AllMatches, [Encoding]$Encoding, [Int32[]]$Context) }

<#
.SYNOPSIS
Finds text in strings and files.

`Select-String [-Culture <String>] -InputObject <PSObject> [-Pattern] <String[]> [-SimpleMatch] [-CaseSensitive] [-Quiet] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches] [-Encoding <Encoding>] [-Context <Int32[]>] [<CommonParameters>]`
.PARAMETER Culture
Specifies a culture name to match the specified pattern. The Culture parameter must be used with the SimpleMatch parameter. The default behavior uses the culture of the current PowerShell runspace (session).
.PARAMETER InputObject
Specifies the text to be searched. Enter a variable that contains the text, or type a command or expression that gets the text.
.PARAMETER Pattern
Specifies the text to find on each line. The pattern value is treated as a regular expression. The parameter accepts multiple patterns in an array. If you specify more than one pattern, Select-String returns matches for each pattern.
.PARAMETER SimpleMatch
Indicates that the cmdlet uses a simple match rather than a regular expression match. In a simple match, Select-String searches the input for the text in the Pattern parameter. It doesn't interpret the value of the Pattern parameter as a regular expression statement.
.PARAMETER CaseSensitive
Indicates that the cmdlet matches are case-sensitive. By default, matches aren't case-sensitive.
.PARAMETER Quiet
Indicates that the cmdlet returns a simple response instead of a MatchInfo object. The returned value is $true if the pattern is found or $null if the pattern is not found.
.PARAMETER List
Only the first instance of matching text is returned from each input file. This is the most efficient way to retrieve a list of files that have contents matching the regular expression.
.PARAMETER NoEmphasis
By default, Select-String highlights the string that matches the pattern you searched for with the Pattern parameter. The NoEmphasis parameter disables the highlighting.
.PARAMETER Include
Includes the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Exclude the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER NotMatch
The NotMatch parameter finds text that doesn't match the specified pattern.
.PARAMETER AllMatches
Indicates that the cmdlet searches for more than one match in each line of text. Without this parameter, Select-String finds only the first match in each line of text.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER Context
Captures the specified number of lines before and after the line that matches the pattern.
#>
function Select-String { param([String]$Culture, [PSObject]$InputObject, [String[]]$Pattern, [switch]$SimpleMatch, [switch]$CaseSensitive, [switch]$Quiet, [switch]$List, [switch]$NoEmphasis, [String[]]$Include, [String[]]$Exclude, [switch]$NotMatch, [switch]$AllMatches, [Encoding]$Encoding, [Int32[]]$Context) }

<#
.SYNOPSIS
Finds text in strings and files.

`Select-String [-Culture <String>] [-Pattern] <String[]> [-Path] <String[]> -Raw [-SimpleMatch] [-CaseSensitive] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches] [-Encoding <Encoding>] [-Context <Int32[]>] [<CommonParameters>]`
.PARAMETER Culture
Specifies a culture name to match the specified pattern. The Culture parameter must be used with the SimpleMatch parameter. The default behavior uses the culture of the current PowerShell runspace (session).
.PARAMETER Pattern
Specifies the text to find on each line. The pattern value is treated as a regular expression. The parameter accepts multiple patterns in an array. If you specify more than one pattern, Select-String returns matches for each pattern.
.PARAMETER Path
Specifies the path to the files to search. Wildcards are permitted. The default location is the local directory. Specify files in the directory, such as log1.txt, *.doc, or *.*. If you specify only a directory, the command fails. Paths containing spaces must be enclosed in quotes. For more information, see about_Quoting_Rules.
.PARAMETER Raw
Causes the cmdlet to output only the matching strings, rather than MatchInfo objects. This behavior is most similar to the Unix grep or Windows findstr.exe commands.
.PARAMETER SimpleMatch
Indicates that the cmdlet uses a simple match rather than a regular expression match. In a simple match, Select-String searches the input for the text in the Pattern parameter. It doesn't interpret the value of the Pattern parameter as a regular expression statement.
.PARAMETER CaseSensitive
Indicates that the cmdlet matches are case-sensitive. By default, matches aren't case-sensitive.
.PARAMETER List
Only the first instance of matching text is returned from each input file. This is the most efficient way to retrieve a list of files that have contents matching the regular expression.
.PARAMETER NoEmphasis
By default, Select-String highlights the string that matches the pattern you searched for with the Pattern parameter. The NoEmphasis parameter disables the highlighting.
.PARAMETER Include
Includes the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Exclude the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER NotMatch
The NotMatch parameter finds text that doesn't match the specified pattern.
.PARAMETER AllMatches
Indicates that the cmdlet searches for more than one match in each line of text. Without this parameter, Select-String finds only the first match in each line of text.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER Context
Captures the specified number of lines before and after the line that matches the pattern.
#>
function Select-String { param([String]$Culture, [String[]]$Pattern, [String[]]$Path, [switch]$Raw, [switch]$SimpleMatch, [switch]$CaseSensitive, [switch]$List, [switch]$NoEmphasis, [String[]]$Include, [String[]]$Exclude, [switch]$NotMatch, [switch]$AllMatches, [Encoding]$Encoding, [Int32[]]$Context) }

<#
.SYNOPSIS
Finds text in strings and files.

`Select-String [-Culture <String>] [-Pattern] <String[]> -LiteralPath <String[]> -Raw [-SimpleMatch] [-CaseSensitive] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches] [-Encoding <Encoding>] [-Context <Int32[]>] [<CommonParameters>]`
.PARAMETER Culture
Specifies a culture name to match the specified pattern. The Culture parameter must be used with the SimpleMatch parameter. The default behavior uses the culture of the current PowerShell runspace (session).
.PARAMETER Pattern
Specifies the text to find on each line. The pattern value is treated as a regular expression. The parameter accepts multiple patterns in an array. If you specify more than one pattern, Select-String returns matches for each pattern.
.PARAMETER LiteralPath
Specifies the path to the files to be searched. The value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences. Paths containing spaces must be enclosed in quotes. For more information, see about_Quoting_Rules.
.PARAMETER Raw
Causes the cmdlet to output only the matching strings, rather than MatchInfo objects. This behavior is most similar to the Unix grep or Windows findstr.exe commands.
.PARAMETER SimpleMatch
Indicates that the cmdlet uses a simple match rather than a regular expression match. In a simple match, Select-String searches the input for the text in the Pattern parameter. It doesn't interpret the value of the Pattern parameter as a regular expression statement.
.PARAMETER CaseSensitive
Indicates that the cmdlet matches are case-sensitive. By default, matches aren't case-sensitive.
.PARAMETER List
Only the first instance of matching text is returned from each input file. This is the most efficient way to retrieve a list of files that have contents matching the regular expression.
.PARAMETER NoEmphasis
By default, Select-String highlights the string that matches the pattern you searched for with the Pattern parameter. The NoEmphasis parameter disables the highlighting.
.PARAMETER Include
Includes the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Exclude the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER NotMatch
The NotMatch parameter finds text that doesn't match the specified pattern.
.PARAMETER AllMatches
Indicates that the cmdlet searches for more than one match in each line of text. Without this parameter, Select-String finds only the first match in each line of text.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER Context
Captures the specified number of lines before and after the line that matches the pattern.
#>
function Select-String { param([String]$Culture, [String[]]$Pattern, [String[]]$LiteralPath, [switch]$Raw, [switch]$SimpleMatch, [switch]$CaseSensitive, [switch]$List, [switch]$NoEmphasis, [String[]]$Include, [String[]]$Exclude, [switch]$NotMatch, [switch]$AllMatches, [Encoding]$Encoding, [Int32[]]$Context) }

<#
.SYNOPSIS
Finds text in strings and files.

`Select-String [-Culture <String>] [-Pattern] <String[]> -LiteralPath <String[]> [-SimpleMatch] [-CaseSensitive] [-Quiet] [-List] [-NoEmphasis] [-Include <String[]>] [-Exclude <String[]>] [-NotMatch] [-AllMatches] [-Encoding <Encoding>] [-Context <Int32[]>] [<CommonParameters>]`
.PARAMETER Culture
Specifies a culture name to match the specified pattern. The Culture parameter must be used with the SimpleMatch parameter. The default behavior uses the culture of the current PowerShell runspace (session).
.PARAMETER Pattern
Specifies the text to find on each line. The pattern value is treated as a regular expression. The parameter accepts multiple patterns in an array. If you specify more than one pattern, Select-String returns matches for each pattern.
.PARAMETER LiteralPath
Specifies the path to the files to be searched. The value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences. Paths containing spaces must be enclosed in quotes. For more information, see about_Quoting_Rules.
.PARAMETER SimpleMatch
Indicates that the cmdlet uses a simple match rather than a regular expression match. In a simple match, Select-String searches the input for the text in the Pattern parameter. It doesn't interpret the value of the Pattern parameter as a regular expression statement.
.PARAMETER CaseSensitive
Indicates that the cmdlet matches are case-sensitive. By default, matches aren't case-sensitive.
.PARAMETER Quiet
Indicates that the cmdlet returns a simple response instead of a MatchInfo object. The returned value is $true if the pattern is found or $null if the pattern is not found.
.PARAMETER List
Only the first instance of matching text is returned from each input file. This is the most efficient way to retrieve a list of files that have contents matching the regular expression.
.PARAMETER NoEmphasis
By default, Select-String highlights the string that matches the pattern you searched for with the Pattern parameter. The NoEmphasis parameter disables the highlighting.
.PARAMETER Include
Includes the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Exclude the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER NotMatch
The NotMatch parameter finds text that doesn't match the specified pattern.
.PARAMETER AllMatches
Indicates that the cmdlet searches for more than one match in each line of text. Without this parameter, Select-String finds only the first match in each line of text.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER Context
Captures the specified number of lines before and after the line that matches the pattern.
#>
function Select-String { param([String]$Culture, [String[]]$Pattern, [String[]]$LiteralPath, [switch]$SimpleMatch, [switch]$CaseSensitive, [switch]$Quiet, [switch]$List, [switch]$NoEmphasis, [String[]]$Include, [String[]]$Exclude, [switch]$NotMatch, [switch]$AllMatches, [Encoding]$Encoding, [Int32[]]$Context) }

<#
.SYNOPSIS
Finds text in an XML string or document.

`Select-Xml [-XPath] <string> [-Xml] <XmlNode[]> [-Namespace <hashtable>] [<CommonParameters>]`
.PARAMETER XPath
Specifies an XPath search query. The query language is case-sensitive. This parameter is required.
.PARAMETER Xml
Specifies one or more XML nodes.
.PARAMETER Namespace
Specifies a hash table of the namespaces used in the XML. Use the format@{<namespaceName> = <namespaceValue>}.
#>
function Select-Xml { param([string]$XPath, [XmlNode[]]$Xml, [hashtable]$Namespace) }

<#
.SYNOPSIS
Finds text in an XML string or document.

`Select-Xml [-XPath] <string> [-Path] <string[]> [-Namespace <hashtable>] [<CommonParameters>]`
.PARAMETER XPath
Specifies an XPath search query. The query language is case-sensitive. This parameter is required.
.PARAMETER Path
Specifies the path and file names of the XML files to search. Wildcard characters are permitted.
.PARAMETER Namespace
Specifies a hash table of the namespaces used in the XML. Use the format@{<namespaceName> = <namespaceValue>}.
#>
function Select-Xml { param([string]$XPath, [string[]]$Path, [hashtable]$Namespace) }

<#
.SYNOPSIS
Finds text in an XML string or document.

`Select-Xml [-XPath] <string> -LiteralPath <string[]> [-Namespace <hashtable>] [<CommonParameters>]`
.PARAMETER XPath
Specifies an XPath search query. The query language is case-sensitive. This parameter is required.
.PARAMETER LiteralPath
Specifies the paths and file names of the XML files to search. Unlike Path, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Namespace
Specifies a hash table of the namespaces used in the XML. Use the format@{<namespaceName> = <namespaceValue>}.
#>
function Select-Xml { param([string]$XPath, [string[]]$LiteralPath, [hashtable]$Namespace) }

<#
.SYNOPSIS
Finds text in an XML string or document.

`Select-Xml [-XPath] <string> -Content <string[]> [-Namespace <hashtable>] [<CommonParameters>]`
.PARAMETER XPath
Specifies an XPath search query. The query language is case-sensitive. This parameter is required.
.PARAMETER Content
Specifies a string that contains the XML to search. You can also pipe strings to Select-Xml.
.PARAMETER Namespace
Specifies a hash table of the namespaces used in the XML. Use the format@{<namespaceName> = <namespaceValue>}.
#>
function Select-Xml { param([string]$XPath, [string[]]$Content, [hashtable]$Namespace) }

<#
.SYNOPSIS
Sends an email message.

`Send-MailMessage [-Attachments <String[]>] [-Bcc <String[]>] [[-Body] <String>] [-BodyAsHtml] [-Encoding <Encoding>] [-Cc <String[]>] [-DeliveryNotificationOption <DeliveryNotificationOptions>] -From <String> [[-SmtpServer] <String>] [-Priority <MailPriority>] [-ReplyTo <String[]>] [[-Subject] <String>] [-To] <String[]> [-Credential <PSCredential>] [-UseSsl] [-Port <Int32>] [<CommonParameters>]`
.PARAMETER Attachments
Specifies the path and file names of files to be attached to the email message. You can use this parameter or pipe the paths and file names to Send-MailMessage.
.PARAMETER Bcc
Specifies the email addresses that receive a copy of the mail but aren't listed as recipients of the message. Enter names (optional) and the email address, such as Name <someone@fabrikam.com>.
.PARAMETER Body
Specifies the content of the email message.
.PARAMETER BodyAsHtml
Specifies that the value of the Body parameter contains HTML.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER Cc
Specifies the email addresses to which a carbon copy (CC) of the email message is sent. Enter names (optional) and the email address, such as Name <someone@fabrikam.com>.
.PARAMETER DeliveryNotificationOption
Specifies the delivery notification options for the email message. You can specify multiple values. None is the default value. The alias for this parameter is DNO.
.PARAMETER From
The From parameter is required. This parameter specifies the sender's email address. Enter a name (optional) and email address, such as Name <someone@fabrikam.com>.
.PARAMETER SmtpServer
Specifies the name of the SMTP server that sends the email message.
.PARAMETER Priority
Specifies the priority of the email message. Normal is the default. The acceptable values for this parameter are Normal, High, and Low.
.PARAMETER ReplyTo
Specifies additional email addresses (other than the From address) to use to reply to this message. Enter names (optional) and the email address, such as Name <someone@fabrikam.com>.
.PARAMETER Subject
The Subject parameter isn't required. This parameter specifies the subject of the email message.
.PARAMETER To
The To parameter is required. This parameter specifies the recipient's email address. Enter names (optional) and the email address, such as Name <someone@fabrikam.com>.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER UseSsl
The Secure Sockets Layer (SSL) protocol is used to establish a secure connection to the remote computer to send mail. By default, SSL isn't used.
.PARAMETER Port
Specifies an alternate port on the SMTP server. The default value is 25, which is the default SMTP port.
#>
function Send-MailMessage { param([String[]]$Attachments, [String[]]$Bcc, [String]$Body, [switch]$BodyAsHtml, [Encoding]$Encoding, [String[]]$Cc, [DeliveryNotificationOptions]$DeliveryNotificationOption, [String]$From, [String]$SmtpServer, [MailPriority]$Priority, [String[]]$ReplyTo, [String]$Subject, [String[]]$To, [PSCredential]$Credential, [switch]$UseSsl, [Int32]$Port) }

<#
.SYNOPSIS
Creates or changes an alias for a cmdlet or other command in the current PowerShell session.

`Set-Alias [-Name] <string> [-Value] <string> [-Description <string>] [-Option <ScopedItemOptions>] [-PassThru] [-Scope <string>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of a new alias. An alias name can contain alphanumeric characters and hyphens. Alias names can't be numeric, such as 123.
.PARAMETER Value
Specifies the name of the cmdlet or command that the alias runs. The Value parameter is the alias's Definition property.
.PARAMETER Description
Specifies a description of the alias. You can type any string. If the description includes spaces, enclose it in single quotation marks.
.PARAMETER Option
Sets the Option property value of the alias. Values such as ReadOnly and Constant protect an alias from unintended changes. To see the Option property of all aliases in the session, type Get-Alias | Format-Table -Property Name, Options -AutoSize.
.PARAMETER PassThru
Returns an object that represents the alias. Use a format cmdlet such as Format-List to display the object. By default, Set-Alias doesn't generate any output.
.PARAMETER Scope
Specifies the scope this alias is valid in. The default value is Local. For more information, see about_Scopes.
.PARAMETER Force
Use the Force parameter to change or delete an alias that has the Option parameter set to ReadOnly.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Alias { param([string]$Name, [string]$Value, [string]$Description, [ScopedItemOptions]$Option, [switch]$PassThru, [string]$Scope, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the system time on the computer to a time that you specify.

`Set-Date [-Date] <DateTime> [-DisplayHint <DisplayHintType>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Date
Changes the date and time to the specified values. You can type a new date in the short date format and a time in the standard time format for your locale. Or, you can pass a DateTime object from Get-Date.
.PARAMETER DisplayHint
Specifies which elements of the date and time are displayed. The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Date { param([DateTime]$Date, [DisplayHintType]$DisplayHint, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the system time on the computer to a time that you specify.

`Set-Date [-Adjust] <TimeSpan> [-DisplayHint <DisplayHintType>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Adjust
Specifies the value for which this cmdlet adds or subtracts from the current date and time. You can type an adjustment in standard date and time format for your locale or use the Adjust parameter to pass a TimeSpan object from New-TimeSpan to Set-Date.
.PARAMETER DisplayHint
Specifies which elements of the date and time are displayed. The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Date { param([TimeSpan]$Adjust, [DisplayHintType]$DisplayHint, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sets the colors and styles used for rendering Markdown content in the console.

`Set-MarkdownOption [-Header1Color <String>] [-Header2Color <String>] [-Header3Color <String>] [-Header4Color <String>] [-Header5Color <String>] [-Header6Color <String>] [-Code <String>] [-ImageAltTextForegroundColor <String>] [-LinkForegroundColor <String>] [-ItalicsForegroundColor <String>] [-BoldForegroundColor <String>] [-PassThru] [<CommonParameters>]`
.PARAMETER Header1Color
Sets the color for rendering Header1 blocks in Markdown text.
.PARAMETER Header2Color
Sets the color for rendering Header2 blocks in Markdown text.
.PARAMETER Header3Color
Sets the color for rendering Header3 blocks in Markdown text.
.PARAMETER Header4Color
Sets the color for rendering Header4 blocks in Markdown text.
.PARAMETER Header5Color
Sets the color for rendering Header5 blocks in Markdown text.
.PARAMETER Header6Color
Sets the color for rendering Header6 blocks in Markdown text.
.PARAMETER Code
Sets the color for rendering code blocks and spans in Markdown text.
.PARAMETER ImageAltTextForegroundColor
Sets the foreground color for rendering the alternate text of an image element in Markdown text.
.PARAMETER LinkForegroundColor
Sets the foreground color for rendering hyperlinks in Markdown text.
.PARAMETER ItalicsForegroundColor
Sets the foreground color for rendering the italics in Markdown text.
.PARAMETER BoldForegroundColor
Sets the foreground color for rendering bold Markdown text.
.PARAMETER PassThru
Causes the cmdlet to output a PSMarkdownOptionInfo object containing the new configuration.
#>
function Set-MarkdownOption { param([String]$Header1Color, [String]$Header2Color, [String]$Header3Color, [String]$Header4Color, [String]$Header5Color, [String]$Header6Color, [String]$Code, [String]$ImageAltTextForegroundColor, [String]$LinkForegroundColor, [String]$ItalicsForegroundColor, [String]$BoldForegroundColor, [switch]$PassThru) }

<#
.SYNOPSIS
Sets the colors and styles used for rendering Markdown content in the console.

`Set-MarkdownOption [-PassThru] -Theme <String> [<CommonParameters>]`
.PARAMETER PassThru
Causes the cmdlet to output a PSMarkdownOptionInfo object containing the new configuration.
.PARAMETER Theme
Selects a theme containing predefined color settings. The possible values are Dark and Light.
#>
function Set-MarkdownOption { param([switch]$PassThru, [String]$Theme) }

<#
.SYNOPSIS
Sets the colors and styles used for rendering Markdown content in the console.

`Set-MarkdownOption [-PassThru] [-InputObject] <PSObject> [<CommonParameters>]`
.PARAMETER PassThru
Causes the cmdlet to output a PSMarkdownOptionInfo object containing the new configuration.
.PARAMETER InputObject
A PSMarkdownOptionInfo object containing the configuration to be set.
#>
function Set-MarkdownOption { param([switch]$PassThru, [PSObject]$InputObject) }

<#
.SYNOPSIS
Sets a breakpoint on a line, command, or variable.

`Set-PSBreakpoint [-Action <ScriptBlock>] [[-Column] <Int32>] [-Line] <Int32[]> [-Script] <String[]> [-Runspace <Runspace>] [<CommonParameters>]`
.PARAMETER Action
Specifies commands that run at each breakpoint instead of breaking. Enter a scriptblock that contains the commands. You can use this parameter to set conditional breakpoints or to perform other tasks, such as testing or logging.
.PARAMETER Column
Specifies the column number of the column in the script file on which execution stops. Enter only one column number. The default is column 1.
.PARAMETER Line
Sets a line breakpoint in a script. Enter one or more line numbers, separated by commas. PowerShell stops immediately before executing the statement that begins on each of the specified lines.
.PARAMETER Script
Specifies an array of script files that this cmdlet sets a breakpoint in. Enter the paths and file names of one or more script files. If the files are in the current directory, you can omit the path. Wildcards are permitted.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
#>
function Set-PSBreakpoint { param([ScriptBlock]$Action, [Int32]$Column, [Int32[]]$Line, [String[]]$Script, [Runspace]$Runspace) }

<#
.SYNOPSIS
Sets a breakpoint on a line, command, or variable.

`Set-PSBreakpoint [-Action <ScriptBlock>] -Command <String[]> [[-Script] <String[]>] [-Runspace <Runspace>] [<CommonParameters>]`
.PARAMETER Action
Specifies commands that run at each breakpoint instead of breaking. Enter a scriptblock that contains the commands. You can use this parameter to set conditional breakpoints or to perform other tasks, such as testing or logging.
.PARAMETER Command
Sets a command breakpoint. Enter cmdlet names, such as Get-Process, or function names. Wildcards are permitted.
.PARAMETER Script
Specifies an array of script files that this cmdlet sets a breakpoint in. Enter the paths and file names of one or more script files. If the files are in the current directory, you can omit the path. Wildcards are permitted.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
#>
function Set-PSBreakpoint { param([ScriptBlock]$Action, [String[]]$Command, [String[]]$Script, [Runspace]$Runspace) }

<#
.SYNOPSIS
Sets a breakpoint on a line, command, or variable.

`Set-PSBreakpoint [-Action <ScriptBlock>] [[-Script] <String[]>] -Variable <String[]> [-Mode <VariableAccessMode>] [-Runspace <Runspace>] [<CommonParameters>]`
.PARAMETER Action
Specifies commands that run at each breakpoint instead of breaking. Enter a scriptblock that contains the commands. You can use this parameter to set conditional breakpoints or to perform other tasks, such as testing or logging.
.PARAMETER Script
Specifies an array of script files that this cmdlet sets a breakpoint in. Enter the paths and file names of one or more script files. If the files are in the current directory, you can omit the path. Wildcards are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet sets breakpoints on. Enter a comma-separated list of variables without dollar signs ($).
.PARAMETER Mode
Specifies the mode of access that triggers variable breakpoints. The default is Write.
.PARAMETER Runspace
Specifies the Id of a Runspace object so you can interact with breakpoints in the specified runspace.
#>
function Set-PSBreakpoint { param([ScriptBlock]$Action, [String[]]$Script, [String[]]$Variable, [VariableAccessMode]$Mode, [Runspace]$Runspace) }

<#
.SYNOPSIS
Configures, starts, and stops a trace of PowerShell components.

`Set-TraceSource [-Name] <String[]> [[-Option] <PSTraceSourceOptions>] [-ListenerOption <TraceOptions>] [-FilePath <String>] [-Force] [-Debugger] [-PSHost] [-PassThru] [<CommonParameters>]`
.PARAMETER Name
Specifies which components are traced. Enter the name of the trace source of each component. Wildcards are permitted.
.PARAMETER Option
Specifies the type of events that are traced. The acceptable values for this parameter are:
.PARAMETER ListenerOption
Specifies optional data to the prefix of each trace message in the output. The acceptable values for this parameter are:
.PARAMETER FilePath
Specifies a file that this cmdlet sends the trace output to. This parameter also selects the file trace listener. If you use this parameter to start the trace, use the RemoveFileListener parameter to stop the trace.
.PARAMETER Force
Indicates that the cmdlet overwrites a read-only file. Use with the FilePath parameter.
.PARAMETER Debugger
Indicates that the cmdlet sends the trace output to the debugger. You can view the output in any user-mode or kernel mode debugger or in Microsoft Visual Studio. This parameter also selects the default trace listener.
.PARAMETER PSHost
Indicates that this cmdlet sends the trace output to the PowerShell host. This parameter also selects the PSHost trace listener.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
#>
function Set-TraceSource { param([String[]]$Name, [PSTraceSourceOptions]$Option, [TraceOptions]$ListenerOption, [String]$FilePath, [switch]$Force, [switch]$Debugger, [switch]$PSHost, [switch]$PassThru) }

<#
.SYNOPSIS
Configures, starts, and stops a trace of PowerShell components.

`Set-TraceSource [-Name] <String[]> [-RemoveListener <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies which components are traced. Enter the name of the trace source of each component. Wildcards are permitted.
.PARAMETER RemoveListener
Stops the trace by removing the trace listener.
#>
function Set-TraceSource { param([String[]]$Name, [String[]]$RemoveListener) }

<#
.SYNOPSIS
Configures, starts, and stops a trace of PowerShell components.

`Set-TraceSource [-Name] <String[]> [-RemoveFileListener <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies which components are traced. Enter the name of the trace source of each component. Wildcards are permitted.
.PARAMETER RemoveFileListener
Stops the trace by removing the file trace listener associated with the specified file. Enter the path and file name of the trace output file.
#>
function Set-TraceSource { param([String[]]$Name, [String[]]$RemoveFileListener) }

<#
.SYNOPSIS
Sets the value of a variable. Creates the variable if one with the requested name does not exist.

`Set-Variable [-Name] <String[]> [[-Value] <Object>] [-Include <String[]>] [-Exclude <String[]>] [-Description <String>] [-Option <ScopedItemOptions>] [-Force] [-Visibility <SessionStateEntryVisibility>] [-PassThru] [-Scope <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the variable name.
.PARAMETER Value
Specifies the value of the variable.
.PARAMETER Include
Specifies an array of items that this cmdlet includes in the operation. The value of this parameter qualifies the Name parameter. Enter a name or name pattern, such as c*. Wildcards are permitted.
.PARAMETER Exclude
Specifies an array of items that this cmdlet excludes from the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Description
Specifies the description of the variable.
.PARAMETER Option
Specifies the value of the Options property of the variable.
.PARAMETER Force
Allows you to create a variable with the same name as an existing read-only variable, or to change the value of a read-only variable.
.PARAMETER Visibility
Determines whether the variable is visible outside of the session in which it was created. This parameter is designed for use in scripts and commands that will be delivered to other users.
.PARAMETER PassThru
Returns an object representing the new variable. By default, this cmdlet does not generate any output.
.PARAMETER Scope
Specifies the scope of the variable.The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Variable { param([String[]]$Name, [Object]$Value, [String[]]$Include, [String[]]$Exclude, [String]$Description, [ScopedItemOptions]$Option, [switch]$Force, [SessionStateEntryVisibility]$Visibility, [switch]$PassThru, [String]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Displays PowerShell command information in a graphical window.

`Show-Command [[-Name] <String>] [-Height <Double>] [-Width <Double>] [-NoCommonParameter] [-ErrorPopup] [-PassThru] [<CommonParameters>]`
.PARAMETER Name
Displays a command window for the specified command. Enter the name of one command, such as the name of a cmdlet, function, or CIM command. If you omit this parameter, Show-Command displays a command window that lists all of the PowerShell commands in all modules installed on the computer.
.PARAMETER Height
Specifies the height of the Show-Command window in pixels. Enter a value between 300 and the number of pixels in the screen resolution. If the value is too large to display the command window on the screen, Show-Command generates an error. The default height is 600 pixels. For a Show-Command command that includes the Name parameter, the default height is 300 pixels.
.PARAMETER Width
Specifies the width of the Show-Command window in pixels. Enter a value between 300 and the number of pixels in the screen resolution. If the value is too large to display the command window on the screen, Show-Command generates an error. The default width is 300 pixels.
.PARAMETER NoCommonParameter
Indicates that this cmdlet omits the Common Parameters section of the command display. By default, the Common Parameters appear in an expandable section at the bottom of the command window.
.PARAMETER ErrorPopup
Indicates that the cmdlet displays errors in a pop-up window, in addition to displaying them at the command line. By default, when a command that is run in a Show-Command window generates an error, the error is displayed only at the command line.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output. To run the command string, copy and paste it at the command prompt or save it in a variable and use the Invoke-Expression cmdlet to run the string in the variable.
#>
function Show-Command { param([String]$Name, [Double]$Height, [Double]$Width, [switch]$NoCommonParameter, [switch]$ErrorPopup, [switch]$PassThru) }

<#
.SYNOPSIS
Shows a Markdown file or string in the console in a friendly way using VT100 escape sequences or in a browser using HTML.

`Show-Markdown [-Path] <String[]> [-UseBrowser] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to a Markdown file to be rendered.
.PARAMETER UseBrowser
Compiles the Markdown input as HTML and opens it in your default browser.
#>
function Show-Markdown { param([String[]]$Path, [switch]$UseBrowser) }

<#
.SYNOPSIS
Shows a Markdown file or string in the console in a friendly way using VT100 escape sequences or in a browser using HTML.

`Show-Markdown -InputObject <PSObject> [-UseBrowser] [<CommonParameters>]`
.PARAMETER InputObject
A Markdown string that will be shown in the terminal. If you do not pass in a supported format, Show-Markdown will emit an error.
.PARAMETER UseBrowser
Compiles the Markdown input as HTML and opens it in your default browser.
#>
function Show-Markdown { param([PSObject]$InputObject, [switch]$UseBrowser) }

<#
.SYNOPSIS
Shows a Markdown file or string in the console in a friendly way using VT100 escape sequences or in a browser using HTML.

`Show-Markdown -LiteralPath <String[]> [-UseBrowser] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to a Markdown file. Unlike the Path parameter, the value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER UseBrowser
Compiles the Markdown input as HTML and opens it in your default browser.
#>
function Show-Markdown { param([String[]]$LiteralPath, [switch]$UseBrowser) }

<#
.SYNOPSIS
Sorts objects by property values.

`Sort-Object [-Stable] [-Descending] [-Unique] [-InputObject <PSObject>] [[-Property] <Object[]>] [-Culture <String>] [-CaseSensitive] [<CommonParameters>]`
.PARAMETER Stable
The sorted objects are delivered in the order they were received when the sort criteria are equal.
.PARAMETER Descending
Indicates that Sort-Object sorts the objects in descending order. The default is ascending order.
.PARAMETER Unique
Indicates that Sort-Object eliminates duplicates and returns only the unique members of the collection. The first instance of a unique value is included in the sorted output.
.PARAMETER InputObject
To sort objects, send them down the pipeline to Sort-Object. If you use the InputObject parameter to submit a collection of items, Sort-Object receives one object that represents the collection. Because one object can't be sorted, Sort-Object returns the entire collection unchanged.
.PARAMETER Property
Specifies the property names that Sort-Object uses to sort the objects. Wildcards are permitted. Objects are sorted based on the property values. If you don't specify a property, Sort-Object sorts based on default properties for the object type or the objects themselves.
.PARAMETER Culture
Specifies the cultural configuration to use for sorts. Use Get-Culture to display the system's culture configuration.
.PARAMETER CaseSensitive
Indicates that the sort is case-sensitive. By default, sorts aren't case-sensitive.
#>
function Sort-Object { param([switch]$Stable, [switch]$Descending, [switch]$Unique, [PSObject]$InputObject, [Object[]]$Property, [String]$Culture, [switch]$CaseSensitive) }

<#
.SYNOPSIS
Sorts objects by property values.

`Sort-Object [-Descending] [-Unique] -Top <Int32> [-InputObject <PSObject>] [[-Property] <Object[]>] [-Culture <String>] [-CaseSensitive] [<CommonParameters>]`
.PARAMETER Descending
Indicates that Sort-Object sorts the objects in descending order. The default is ascending order.
.PARAMETER Unique
Indicates that Sort-Object eliminates duplicates and returns only the unique members of the collection. The first instance of a unique value is included in the sorted output.
.PARAMETER Top
Specifies the number of objects to get from the start of a sorted object array. This results in a stable sort.
.PARAMETER InputObject
To sort objects, send them down the pipeline to Sort-Object. If you use the InputObject parameter to submit a collection of items, Sort-Object receives one object that represents the collection. Because one object can't be sorted, Sort-Object returns the entire collection unchanged.
.PARAMETER Property
Specifies the property names that Sort-Object uses to sort the objects. Wildcards are permitted. Objects are sorted based on the property values. If you don't specify a property, Sort-Object sorts based on default properties for the object type or the objects themselves.
.PARAMETER Culture
Specifies the cultural configuration to use for sorts. Use Get-Culture to display the system's culture configuration.
.PARAMETER CaseSensitive
Indicates that the sort is case-sensitive. By default, sorts aren't case-sensitive.
#>
function Sort-Object { param([switch]$Descending, [switch]$Unique, [Int32]$Top, [PSObject]$InputObject, [Object[]]$Property, [String]$Culture, [switch]$CaseSensitive) }

<#
.SYNOPSIS
Sorts objects by property values.

`Sort-Object [-Descending] [-Unique] -Bottom <Int32> [-InputObject <PSObject>] [[-Property] <Object[]>] [-Culture <String>] [-CaseSensitive] [<CommonParameters>]`
.PARAMETER Descending
Indicates that Sort-Object sorts the objects in descending order. The default is ascending order.
.PARAMETER Unique
Indicates that Sort-Object eliminates duplicates and returns only the unique members of the collection. The first instance of a unique value is included in the sorted output.
.PARAMETER Bottom
Specifies the number of objects to get from the end of a sorted object array. This results in a stable sort.
.PARAMETER InputObject
To sort objects, send them down the pipeline to Sort-Object. If you use the InputObject parameter to submit a collection of items, Sort-Object receives one object that represents the collection. Because one object can't be sorted, Sort-Object returns the entire collection unchanged.
.PARAMETER Property
Specifies the property names that Sort-Object uses to sort the objects. Wildcards are permitted. Objects are sorted based on the property values. If you don't specify a property, Sort-Object sorts based on default properties for the object type or the objects themselves.
.PARAMETER Culture
Specifies the cultural configuration to use for sorts. Use Get-Culture to display the system's culture configuration.
.PARAMETER CaseSensitive
Indicates that the sort is case-sensitive. By default, sorts aren't case-sensitive.
#>
function Sort-Object { param([switch]$Descending, [switch]$Unique, [Int32]$Bottom, [PSObject]$InputObject, [Object[]]$Property, [String]$Culture, [switch]$CaseSensitive) }

<#
.SYNOPSIS
Suspends the activity in a script or session for the specified period of time.

`Start-Sleep [-Seconds] <Double> [<CommonParameters>]`
.PARAMETER Seconds
Specifies how long the resource sleeps in seconds. You can omit the parameter name or you can abbreviate it as s. Beginning in PowerShell 6.2.0, this parameter now accepts fractional values.
#>
function Start-Sleep { param([Double]$Seconds) }

<#
.SYNOPSIS
Suspends the activity in a script or session for the specified period of time.

`Start-Sleep -Milliseconds <Int32> [<CommonParameters>]`
.PARAMETER Milliseconds
Specifies how long the resource sleeps in milliseconds. The parameter can be abbreviated as m.
#>
function Start-Sleep { param([Int32]$Milliseconds) }

<#
.SYNOPSIS
Suspends the activity in a script or session for the specified period of time.

`Start-Sleep -Duration <TimeSpan> [<CommonParameters>]`
.PARAMETER Duration
Uses a TimeSpan object to specify how long the resource sleeps in milliseconds. The value must not be a negative TimeSpan and must not exceed [int]::MaxValue milliseconds.
#>
function Start-Sleep { param([TimeSpan]$Duration) }

<#
.SYNOPSIS
Saves command output in a file or variable and also sends it down the pipeline.

`Tee-Object [-InputObject <PSObject>] [-FilePath] <String> [-Append] [[-Encoding] <Encoding>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to be saved and displayed. Enter a variable that contains the objects or type a command or expression that gets the objects. You can also pipe an object to Tee-Object.
.PARAMETER FilePath
Specifies a file that this cmdlet saves the object to Wildcard characters are permitted, but must resolve to a single file.
.PARAMETER Append
Indicates that the cmdlet appends the output to the specified file. Without this parameter, the new content replaces any existing content in the file without warning.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
#>
function Tee-Object { param([PSObject]$InputObject, [String]$FilePath, [switch]$Append, [Encoding]$Encoding) }

<#
.SYNOPSIS
Saves command output in a file or variable and also sends it down the pipeline.

`Tee-Object [-InputObject <PSObject>] -LiteralPath <String> [[-Encoding] <Encoding>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to be saved and displayed. Enter a variable that contains the objects or type a command or expression that gets the objects. You can also pipe an object to Tee-Object.
.PARAMETER LiteralPath
Specifies a file that this cmdlet saves the object to. Unlike FilePath, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
#>
function Tee-Object { param([PSObject]$InputObject, [String]$LiteralPath, [Encoding]$Encoding) }

<#
.SYNOPSIS
Saves command output in a file or variable and also sends it down the pipeline.

`Tee-Object [-InputObject <PSObject>] -Variable <String> [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to be saved and displayed. Enter a variable that contains the objects or type a command or expression that gets the objects. You can also pipe an object to Tee-Object.
.PARAMETER Variable
Specifies a variable that the cmdlet saves the object to. Enter a variable name without the preceding dollar sign ($).
#>
function Tee-Object { param([PSObject]$InputObject, [String]$Variable) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json [-Json] <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER Json
Specifies the JSON string to test for validity. Enter a variable that contains the string, or type a command or expression that gets the string. You can also pipe a string to Test-Json.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$Json, [String[]]$Options) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json [-Json] <String> [-Schema] <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER Json
Specifies the JSON string to test for validity. Enter a variable that contains the string, or type a command or expression that gets the string. You can also pipe a string to Test-Json.
.PARAMETER Schema
Specifies a schema to validate the JSON input against. If passed, Test-Json validates that the JSON input conforms to the spec specified by the Schema parameter and return $true only if the input conforms to the provided schema.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$Json, [String]$Schema, [String[]]$Options) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json [-Json] <String> -SchemaFile <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER Json
Specifies the JSON string to test for validity. Enter a variable that contains the string, or type a command or expression that gets the string. You can also pipe a string to Test-Json.
.PARAMETER SchemaFile
Specifies a schema file used to validate the JSON input. When used, the Test-Json returns $true only if the JSON input conforms to the schema defined in the file specified by the SchemaFile parameter.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$Json, [String]$SchemaFile, [String[]]$Options) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json -Path <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to a JSON file. This cmdlet gets the item at the specified location. Wildcard characters are permitted but the pattern must resolve to a single file.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$Path, [String[]]$Options) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json -Path <String> [-Schema] <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to a JSON file. This cmdlet gets the item at the specified location. Wildcard characters are permitted but the pattern must resolve to a single file.
.PARAMETER Schema
Specifies a schema to validate the JSON input against. If passed, Test-Json validates that the JSON input conforms to the spec specified by the Schema parameter and return $true only if the input conforms to the provided schema.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$Path, [String]$Schema, [String[]]$Options) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json -Path <String> -SchemaFile <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to a JSON file. This cmdlet gets the item at the specified location. Wildcard characters are permitted but the pattern must resolve to a single file.
.PARAMETER SchemaFile
Specifies a schema file used to validate the JSON input. When used, the Test-Json returns $true only if the JSON input conforms to the schema defined in the file specified by the SchemaFile parameter.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$Path, [String]$SchemaFile, [String[]]$Options) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json -LiteralPath <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to a JSON file. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$LiteralPath, [String[]]$Options) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json -LiteralPath <String> [-Schema] <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to a JSON file. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Schema
Specifies a schema to validate the JSON input against. If passed, Test-Json validates that the JSON input conforms to the spec specified by the Schema parameter and return $true only if the input conforms to the provided schema.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$LiteralPath, [String]$Schema, [String[]]$Options) }

<#
.SYNOPSIS
Tests whether a string is a valid JSON document

`Test-Json -LiteralPath <String> -SchemaFile <String> [-Options <String[]>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to a JSON file. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER SchemaFile
Specifies a schema file used to validate the JSON input. When used, the Test-Json returns $true only if the JSON input conforms to the schema defined in the file specified by the SchemaFile parameter.
.PARAMETER Options
By default, Test-Json doesn't support JSON containing comments or trailing commas. This parameter allows you to specify options to change the default behavior. The following options are available:
#>
function Test-Json { param([String]$LiteralPath, [String]$SchemaFile, [String[]]$Options) }

<#
.SYNOPSIS
Configures and starts a trace of the specified expression or command.

`Trace-Command [-InputObject <PSObject>] [-Name] <String[]> [[-Option] <PSTraceSourceOptions>] [-Expression] <ScriptBlock> [-ListenerOption <TraceOptions>] [-FilePath <String>] [-Force] [-Debugger] [-PSHost] [<CommonParameters>]`
.PARAMETER InputObject
Specifies input to the expression that's being processed during the trace. You can enter a variable that represents the input that the expression accepts, or pass an object through the pipeline.
.PARAMETER Name
Specifies an array of PowerShell components that are traced. Enter the name of the trace source of each component. Wildcards are permitted. To find the trace sources on your computer, type Get-TraceSource.
.PARAMETER Option
Determines the type of events that are traced. The acceptable values for this parameter are:
.PARAMETER Expression
Specifies the expression that's being processed during the trace. Enclose the expression in braces ({}).
.PARAMETER ListenerOption
Specifies optional data to the prefix of each trace message in the output. The acceptable values for this parameter are:
.PARAMETER FilePath
Specifies a file that the cmdlet sends the trace output to. This parameter also selects the file trace listener.
.PARAMETER Force
Forces the command to run without asking for user confirmation. Used with the FilePath parameter. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER Debugger
Indicates that the cmdlet sends the trace output to the debugger. You can view the output in any user-mode or kernel mode debugger or in Visual Studio. This parameter also selects the default trace listener.
.PARAMETER PSHost
Indicates that the cmdlet sends the trace output to the PowerShell host. This parameter also selects the PSHost trace listener.
#>
function Trace-Command { param([PSObject]$InputObject, [String[]]$Name, [PSTraceSourceOptions]$Option, [ScriptBlock]$Expression, [TraceOptions]$ListenerOption, [String]$FilePath, [switch]$Force, [switch]$Debugger, [switch]$PSHost) }

<#
.SYNOPSIS
Configures and starts a trace of the specified expression or command.

`Trace-Command [-InputObject <PSObject>] [-Name] <String[]> [[-Option] <PSTraceSourceOptions>] [-Command] <String> [-ArgumentList <Object[]>] [-ListenerOption <TraceOptions>] [-FilePath <String>] [-Force] [-Debugger] [-PSHost] [<CommonParameters>]`
.PARAMETER InputObject
Specifies input to the expression that's being processed during the trace. You can enter a variable that represents the input that the expression accepts, or pass an object through the pipeline.
.PARAMETER Name
Specifies an array of PowerShell components that are traced. Enter the name of the trace source of each component. Wildcards are permitted. To find the trace sources on your computer, type Get-TraceSource.
.PARAMETER Option
Determines the type of events that are traced. The acceptable values for this parameter are:
.PARAMETER Command
Specifies a command that's being processed during the trace.
.PARAMETER ArgumentList
Specifies the parameters and parameter values for the command being traced. The alias for ArgumentList is Args. This feature is useful for debugging dynamic parameters.
.PARAMETER ListenerOption
Specifies optional data to the prefix of each trace message in the output. The acceptable values for this parameter are:
.PARAMETER FilePath
Specifies a file that the cmdlet sends the trace output to. This parameter also selects the file trace listener.
.PARAMETER Force
Forces the command to run without asking for user confirmation. Used with the FilePath parameter. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER Debugger
Indicates that the cmdlet sends the trace output to the debugger. You can view the output in any user-mode or kernel mode debugger or in Visual Studio. This parameter also selects the default trace listener.
.PARAMETER PSHost
Indicates that the cmdlet sends the trace output to the PowerShell host. This parameter also selects the PSHost trace listener.
#>
function Trace-Command { param([PSObject]$InputObject, [String[]]$Name, [PSTraceSourceOptions]$Option, [String]$Command, [Object[]]$ArgumentList, [TraceOptions]$ListenerOption, [String]$FilePath, [switch]$Force, [switch]$Debugger, [switch]$PSHost) }

<#
.SYNOPSIS
Unblocks files that were downloaded from the internet.

`Unblock-File [-Path] <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the files to unblock. Wildcard characters are supported.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Unblock-File { param([String[]]$Path, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Unblocks files that were downloaded from the internet.

`Unblock-File -LiteralPath <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the files to unblock. Unlike Path, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks ('). Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Unblock-File { param([String[]]$LiteralPath, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Cancels an event subscription.

`Unregister-Event [-SourceIdentifier] <String> [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER SourceIdentifier
Specifies a source identifier that this cmdlet cancels event subscriptions.
.PARAMETER Force
Cancels all event subscriptions, including subscriptions that were hidden by using the SupportEvent parameter of Register-ObjectEvent, Register-WmiEvent, and Register-EngineEvent.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Unregister-Event { param([String]$SourceIdentifier, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Cancels an event subscription.

`Unregister-Event [-SubscriptionId] <Int32> [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER SubscriptionId
Specifies a source identifier ID that this cmdlet cancels event subscriptions.
.PARAMETER Force
Cancels all event subscriptions, including subscriptions that were hidden by using the SupportEvent parameter of Register-ObjectEvent, Register-WmiEvent, and Register-EngineEvent.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Unregister-Event { param([Int32]$SubscriptionId, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Updates the formatting data in the current session.

`Update-FormatData [[-AppendPath] <String[]>] [-PrependPath <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER AppendPath
Specifies formatting files that this cmdlet adds to the session. The files are loaded after PowerShell loads the built-in formatting files.
.PARAMETER PrependPath
Specifies formatting files that this cmdlet adds to the session. The files are loaded before PowerShell loads the built-in formatting files.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Update-FormatData { param([String[]]$AppendPath, [String[]]$PrependPath, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Adds items to and removes items from a property value that contains a collection of objects.

`Update-List [-Add <Object[]>] [-Remove <Object[]>] [-InputObject <PSObject>] [[-Property] <String>] [<CommonParameters>]`
.PARAMETER Add
Specifies the property values to be added to the collection. Enter the values in the order that they should appear in the collection.
.PARAMETER Remove
Specifies the property values to be removed from the collection.
.PARAMETER InputObject
Specifies the objects to be updated. You can also pipe the object to be updated to Update-List.
.PARAMETER Property
Specifies the property that contains the collection that's being updated. If you omit this parameter, Update-List returns an object that represents the change instead of changing the object.
#>
function Update-List { param([Object[]]$Add, [Object[]]$Remove, [PSObject]$InputObject, [String]$Property) }

<#
.SYNOPSIS
Adds items to and removes items from a property value that contains a collection of objects.

`Update-List -Replace <Object[]> [-InputObject <PSObject>] [[-Property] <String>] [<CommonParameters>]`
.PARAMETER Replace
Specifies a new collection. This parameter replaces all items in the original collection with the items specified by this parameter.
.PARAMETER InputObject
Specifies the objects to be updated. You can also pipe the object to be updated to Update-List.
.PARAMETER Property
Specifies the property that contains the collection that's being updated. If you omit this parameter, Update-List returns an object that represents the change instead of changing the object.
#>
function Update-List { param([Object[]]$Replace, [PSObject]$InputObject, [String]$Property) }

<#
.SYNOPSIS
Updates the extended type data in the session.

`Update-TypeData [[-AppendPath] <String[]>] [-PrependPath <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER AppendPath
Specifies the path to optional .ps1xml files. The specified files are loaded in the order that they are listed after the built-in files are loaded. You can also pipe an AppendPath value to Update-TypeData.
.PARAMETER PrependPath
Specifies the path to the optional .ps1xml files. The specified files are loaded in the order that they are listed before the built-in files are loaded.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Update-TypeData { param([String[]]$AppendPath, [String[]]$PrependPath, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Updates the extended type data in the session.

`Update-TypeData [-MemberType <PSMemberTypes>] [-MemberName <String>] [-Value <Object>] [-SecondValue <Object>] [-TypeConverter <Type>] [-TypeAdapter <Type>] [-SerializationMethod <String>] [-TargetTypeForDeserialization <Type>] [-SerializationDepth <Int32>] [-DefaultDisplayProperty <String>] [-InheritPropertySerializationSet <Nullable`1>] [-StringSerializationSource <String>] [-DefaultDisplayPropertySet <String[]>] [-DefaultKeyPropertySet <String[]>] [-PropertySerializationSet <String[]>] -TypeName <String> [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER MemberType
Specifies the type of the member to add or change.
.PARAMETER MemberName
Specifies the name of a property or method.
.PARAMETER Value
Specifies the value of the property or method.
.PARAMETER SecondValue
Specifies additional values for AliasProperty, ScriptProperty, CodeProperty, or CodeMethod members.
.PARAMETER TypeConverter
Specifies a type converter to convert values between different types. If a type converter is defined for a type, an instance of the type converter is used for the conversion.
.PARAMETER TypeAdapter
Specifies the type of a type adapter, such as Microsoft.PowerShell.Cim.CimInstanceAdapter. A type adapter enables PowerShell to get the members of a type.
.PARAMETER SerializationMethod
Specifies a serialization method for the type. A serialization method determines which properties of the type are serialized and the technique that is used to serialize them. The acceptable values for this parameter are:
.PARAMETER TargetTypeForDeserialization
Specifies the type to which object of this type are converted when they are deserialized.
.PARAMETER SerializationDepth
Specifies how many levels of type objects are serialized as strings. The default value 1 serializes the object and its properties. A value of 0 serializes the object, but not its properties. A value of 2 serializes the object, its properties, and any objects in property values.
.PARAMETER DefaultDisplayProperty
Specifies the property of the type that is displayed by the Format-Wide cmdlet when no other properties are specified.
.PARAMETER InheritPropertySerializationSet
Indicates whether the set of properties that are serialized is inherited. The default value is $null. The acceptable values for this parameter are:
.PARAMETER StringSerializationSource
Specifies the name of a property of the type. The value of specified property is used as the serialization result. This parameter is valid only when the value of the SerializationMethod parameter is String.
.PARAMETER DefaultDisplayPropertySet
Specifies one or more properties of the type. These properties are displayed by the Format-List, Format-Table, and Format-Custom cmdlets when no other properties are specified.
.PARAMETER DefaultKeyPropertySet
Specifies one or more properties of the type. These properties are used by the Group-Object and Sort-Object cmdlets when no other properties are specified.
.PARAMETER PropertySerializationSet
Specifies the names of properties that are serialized. Use this parameter when the value of the SerializationMethod parameter is SpecificProperties.
.PARAMETER TypeName
Specifies the name of the type to extend.
.PARAMETER Force
Indicates that the cmdlet uses the specified type data, even if type data has already been specified for that type.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Update-TypeData { param([PSMemberTypes]$MemberType, [String]$MemberName, [Object]$Value, [Object]$SecondValue, [Type]$TypeConverter, [Type]$TypeAdapter, [String]$SerializationMethod, [Type]$TargetTypeForDeserialization, [Int32]$SerializationDepth, [String]$DefaultDisplayProperty, [switch]$InheritPropertySerializationSet, [String]$StringSerializationSource, [String[]]$DefaultDisplayPropertySet, [String[]]$DefaultKeyPropertySet, [String[]]$PropertySerializationSet, [String]$TypeName, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Updates the extended type data in the session.

`Update-TypeData [-Force] [-TypeData] <TypeData[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Indicates that the cmdlet uses the specified type data, even if type data has already been specified for that type.
.PARAMETER TypeData
Specifies an array of type data that this cmdlet adds to the session. Enter a variable that contains a TypeData object or a command that gets a TypeData object, such as a Get-TypeData command. You can also pipe a TypeData object to Update-TypeData.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Update-TypeData { param([switch]$Force, [TypeData[]]$TypeData, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops a script in the debugger before running the next statement in the script.

`Wait-Debugger [<CommonParameters>]`
#>
function Wait-Debugger { param() }

<#
.SYNOPSIS
Waits until a particular event is raised before continuing to run.

`Wait-Event [[-SourceIdentifier] <String>] [-Timeout <Int32>] [<CommonParameters>]`
.PARAMETER SourceIdentifier
Specifies the source identifier that this cmdlet waits for events. By default, Wait-Event waits for any event.
.PARAMETER Timeout
Specifies the maximum time, in seconds, that Wait-Event waits for the event to occur. The default, -1, waits indefinitely. The timing starts when you submit the Wait-Event command.
#>
function Wait-Event { param([String]$SourceIdentifier, [Int32]$Timeout) }

<#
.SYNOPSIS
Writes a debug message to the console.

`Write-Debug [-Message] <String> [<CommonParameters>]`
.PARAMETER Message
Specifies the debug message to send to the console.
#>
function Write-Debug { param([String]$Message) }

<#
.SYNOPSIS
Writes an object to the error stream.

`Write-Error [-Message] <string> [-Category <ErrorCategory>] [-ErrorId <string>] [-TargetObject <Object>] [-RecommendedAction <string>] [-CategoryActivity <string>] [-CategoryReason <string>] [-CategoryTargetName <string>] [-CategoryTargetType <string>] [<CommonParameters>]`
.PARAMETER Message
Specifies the message text of the error. If the text includes spaces or special characters, enclose it in quotation marks. You can also pipe a message string to Write-Error.
.PARAMETER Category
Specifies the category of the error. The default value is NotSpecified. The acceptable values for this parameter are:
.PARAMETER ErrorId
Specifies an ID string to identify the error. The string should be unique to the error.
.PARAMETER TargetObject
Specifies the object that was being processed when the error occurred. Enter the object, a variable that contains the object, or a command that gets the object.
.PARAMETER RecommendedAction
Specifies the action that the user should take to resolve or prevent the error.
.PARAMETER CategoryActivity
Specifies the action that caused the error.
.PARAMETER CategoryReason
Specifies how or why the activity caused the error.
.PARAMETER CategoryTargetName
Specifies the name of the object that was being processed when the error occurred.
.PARAMETER CategoryTargetType
Specifies the type of the object that was being processed when the error occurred.
#>
function Write-Error { param([string]$Message, [ErrorCategory]$Category, [string]$ErrorId, [Object]$TargetObject, [string]$RecommendedAction, [string]$CategoryActivity, [string]$CategoryReason, [string]$CategoryTargetName, [string]$CategoryTargetType) }

<#
.SYNOPSIS
Writes an object to the error stream.

`Write-Error [-Exception] <Exception> [-Message <string>] [-Category <ErrorCategory>] [-ErrorId <string>] [-TargetObject <Object>] [-RecommendedAction <string>] [-CategoryActivity <string>] [-CategoryReason <string>] [-CategoryTargetName <string>] [-CategoryTargetType <string>] [<CommonParameters>]`
.PARAMETER Exception
Specifies an exception object that represents the error. Use the properties of the object to describe the error.
.PARAMETER Message
Specifies the message text of the error. If the text includes spaces or special characters, enclose it in quotation marks. You can also pipe a message string to Write-Error.
.PARAMETER Category
Specifies the category of the error. The default value is NotSpecified. The acceptable values for this parameter are:
.PARAMETER ErrorId
Specifies an ID string to identify the error. The string should be unique to the error.
.PARAMETER TargetObject
Specifies the object that was being processed when the error occurred. Enter the object, a variable that contains the object, or a command that gets the object.
.PARAMETER RecommendedAction
Specifies the action that the user should take to resolve or prevent the error.
.PARAMETER CategoryActivity
Specifies the action that caused the error.
.PARAMETER CategoryReason
Specifies how or why the activity caused the error.
.PARAMETER CategoryTargetName
Specifies the name of the object that was being processed when the error occurred.
.PARAMETER CategoryTargetType
Specifies the type of the object that was being processed when the error occurred.
#>
function Write-Error { param([Exception]$Exception, [string]$Message, [ErrorCategory]$Category, [string]$ErrorId, [Object]$TargetObject, [string]$RecommendedAction, [string]$CategoryActivity, [string]$CategoryReason, [string]$CategoryTargetName, [string]$CategoryTargetType) }

<#
.SYNOPSIS
Writes an object to the error stream.

`Write-Error [-ErrorRecord] <ErrorRecord> [-RecommendedAction <string>] [-CategoryActivity <string>] [-CategoryReason <string>] [-CategoryTargetName <string>] [-CategoryTargetType <string>] [<CommonParameters>]`
.PARAMETER ErrorRecord
Specifies an error record object that represents the error. Use the properties of the object to describe the error.
.PARAMETER RecommendedAction
Specifies the action that the user should take to resolve or prevent the error.
.PARAMETER CategoryActivity
Specifies the action that caused the error.
.PARAMETER CategoryReason
Specifies how or why the activity caused the error.
.PARAMETER CategoryTargetName
Specifies the name of the object that was being processed when the error occurred.
.PARAMETER CategoryTargetType
Specifies the type of the object that was being processed when the error occurred.
#>
function Write-Error { param([ErrorRecord]$ErrorRecord, [string]$RecommendedAction, [string]$CategoryActivity, [string]$CategoryReason, [string]$CategoryTargetName, [string]$CategoryTargetType) }

<#
.SYNOPSIS
Writes customized output to a host.

`Write-Host [[-Object] <Object>] [-NoNewline] [-Separator <Object>] [-ForegroundColor <ConsoleColor>] [-BackgroundColor <ConsoleColor>] [<CommonParameters>]`
.PARAMETER Object
Objects to display in the host.
.PARAMETER NoNewline
The string representations of the input objects are concatenated to form the output. No spaces or newlines are inserted between the output strings. No newline is added after the last output string.
.PARAMETER Separator
Specifies a separator string to insert between objects displayed by the host.
.PARAMETER ForegroundColor
Specifies the text color. There is no default. The acceptable values for this parameter are:
.PARAMETER BackgroundColor
Specifies the background color. There is no default. The acceptable values for this parameter are:
#>
function Write-Host { param([Object]$Object, [switch]$NoNewline, [Object]$Separator, [ConsoleColor]$ForegroundColor, [ConsoleColor]$BackgroundColor) }

<#
.SYNOPSIS
Specifies how PowerShell handles information stream data for a command.

`Write-Information [-MessageData] <Object> [[-Tags] <String[]>] [<CommonParameters>]`
.PARAMETER MessageData
Specifies an informational message that you want to display to users as they run a script or command. For best results, enclose the informational message in quotation marks.
.PARAMETER Tags
One or more strings that you can use to sort and filter messages that you have added to the information stream with Write-Information. This parameter works similarly to the Tags parameter in New-ModuleManifest.
#>
function Write-Information { param([Object]$MessageData, [String[]]$Tags) }

<#
.SYNOPSIS
Writes the specified objects to the pipeline.

`Write-Output [-InputObject] <PSObject[]> [-NoEnumerate] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to send down the pipeline. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER NoEnumerate
By default, the Write-Output cmdlet always enumerates its output. The NoEnumerate parameter suppresses the default behavior, and prevents Write-Output from enumerating output. The NoEnumerate parameter has no effect if the command is wrapped in parentheses, because the parentheses force enumeration. For example, (Write-Output 1,2,3 -NoEnumerate) still enumerates the array.
#>
function Write-Output { param([PSObject[]]$InputObject, [switch]$NoEnumerate) }

<#
.SYNOPSIS
Displays a progress bar within a PowerShell command window.

`Write-Progress [[-Activity] <String>] [[-Status] <String>] [[-Id] <Int32>] [-PercentComplete <Int32>] [-SecondsRemaining <Int32>] [-CurrentOperation <String>] [-ParentId <Int32>] [-Completed] [-SourceId <Int32>] [<CommonParameters>]`
.PARAMETER Activity
Specifies the first line of text in the heading above the status bar. This text describes the activity whose progress is being reported.
.PARAMETER Status
Specifies the second line of text in the heading above the status bar. This text describes current state of the activity.
.PARAMETER Id
Specifies an ID that distinguishes each progress bar from the others. Use this parameter when you are creating more than one progress bar in a single command. If the progress bars don't have different IDs, they're superimposed instead of being displayed in a series. Negative values aren't allowed.
.PARAMETER PercentComplete
Specifies the percentage of the activity that's completed. Use the value -1 if the percentage complete is unknown or not applicable.
.PARAMETER SecondsRemaining
Specifies the projected number of seconds remaining until the activity is completed. Use the value -1 if the number of seconds remaining is unknown or not applicable.
.PARAMETER CurrentOperation
Specifies the line of text below the progress bar in the Classic progress view. This text describes the operation that's currently taking place. This parameter has no effect when the progress view is set to Minimal.
.PARAMETER ParentId
Specifies the parent activity of the current activity. Use the value -1 if the current activity has no parent activity.
.PARAMETER Completed
Indicates whether the progress bar is visible. If this parameter is omitted, Write-Progress displays progress information.
.PARAMETER SourceId
Specifies the source of the record. You can use this in place of Id but can't be used with other parameters like ParentId.
#>
function Write-Progress { param([String]$Activity, [String]$Status, [Int32]$Id, [Int32]$PercentComplete, [Int32]$SecondsRemaining, [String]$CurrentOperation, [Int32]$ParentId, [switch]$Completed, [Int32]$SourceId) }

<#
.SYNOPSIS
Writes text to the verbose message stream.

`Write-Verbose [-Message] <String> [<CommonParameters>]`
.PARAMETER Message
Specifies the message to display. This parameter is required. You can also pipe a message string to Write-Verbose.
#>
function Write-Verbose { param([String]$Message) }

<#
.SYNOPSIS
Writes a warning message.

`Write-Warning [-Message] <String> [<CommonParameters>]`
.PARAMETER Message
Specifies the warning message.
#>
function Write-Warning { param([String]$Message) }

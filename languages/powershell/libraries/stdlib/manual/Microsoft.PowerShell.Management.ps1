<#
.SYNOPSIS
Adds content to the specified items, such as adding words to a file.

`Add-Content [-Path] <string[]> [-Value] <Object[]> [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-NoNewline] [-Encoding <Encoding>] [-AsByteStream] [-Stream <string>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the items that receive the additional content. Wildcard characters are permitted. The paths must be paths to items, not to containers. For example, you must specify a path to one or more files, not a path to a directory. If you specify multiple paths, use commas to separate the paths.
.PARAMETER Value
Specifies the content to be added. Type a quoted string, such as This data is for internal use only, or specify an object that contains content, such as the DateTime object that Get-Date generates.
.PARAMETER PassThru
Returns an object representing the added content. By default, this cmdlet doesn't generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Overrides the read-only attribute, allowing you to add content to a read-only file. For example, Force overrides the read-only attribute but it doesn't change file permissions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER NoNewline
Indicates that this cmdlet doesn't add a new line or carriage return to the content.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER AsByteStream
Specifies that the content should be read as a stream of bytes. This parameter was introduced in PowerShell 6.0.
.PARAMETER Stream
Specifies an alternative data stream for content. If the stream doesn't exist, this cmdlet creates it. Wildcard characters aren't supported.
#>
function Add-Content { param([string[]]$Path, [Object[]]$Value, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [switch]$NoNewline, [Encoding]$Encoding, [switch]$AsByteStream, [string]$Stream) }

<#
.SYNOPSIS
Adds content to the specified items, such as adding words to a file.

`Add-Content [-Value] <Object[]> -LiteralPath <string[]> [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-NoNewline] [-Encoding <Encoding>] [-AsByteStream] [-Stream <string>] [<CommonParameters>]`
.PARAMETER Value
Specifies the content to be added. Type a quoted string, such as This data is for internal use only, or specify an object that contains content, such as the DateTime object that Get-Date generates.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER PassThru
Returns an object representing the added content. By default, this cmdlet doesn't generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Overrides the read-only attribute, allowing you to add content to a read-only file. For example, Force overrides the read-only attribute but it doesn't change file permissions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER NoNewline
Indicates that this cmdlet doesn't add a new line or carriage return to the content.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER AsByteStream
Specifies that the content should be read as a stream of bytes. This parameter was introduced in PowerShell 6.0.
.PARAMETER Stream
Specifies an alternative data stream for content. If the stream doesn't exist, this cmdlet creates it. Wildcard characters aren't supported.
#>
function Add-Content { param([Object[]]$Value, [string[]]$LiteralPath, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [switch]$NoNewline, [Encoding]$Encoding, [switch]$AsByteStream, [string]$Stream) }

<#
.SYNOPSIS
Deletes the contents of an item, but does not delete the item.

`Clear-Content [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [-Stream <String>] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to the items from which content is deleted. Wildcards are permitted. The paths must be paths to items, not to containers. For example, you must specify a path to one or more files, not a path to a directory. Wildcards are permitted. This parameter is required, but the parameter name (Path) is optional.
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when retrieving the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, content that this cmdlet clears. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Specifies, as a string array, strings that this cmdlet omits from the path to the content. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Stream
This is a dynamic parameter made available by the FileSystem provider. This parameter is only available on Windows.
#>
function Clear-Content { param([String[]]$Path, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [String]$Stream) }

<#
.SYNOPSIS
Deletes the contents of an item, but does not delete the item.

`Clear-Content -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [-Stream <String>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the paths to the items from which content is deleted. Unlike the Path parameter, the value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks ('). Single quotation marks tell having PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when retrieving the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, content that this cmdlet clears. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Specifies, as a string array, strings that this cmdlet omits from the path to the content. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Stream
This is a dynamic parameter made available by the FileSystem provider. This parameter is only available on Windows.
#>
function Clear-Content { param([String[]]$LiteralPath, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [String]$Stream) }

<#
.SYNOPSIS
Deletes the contents of an item, but does not delete the item.

`Clear-Content [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to the items from which content is deleted. Wildcards are permitted. The paths must be paths to items, not to containers. For example, you must specify a path to one or more files, not a path to a directory. Wildcards are permitted. This parameter is required, but the parameter name (Path) is optional.
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when retrieving the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, content that this cmdlet clears. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Specifies, as a string array, strings that this cmdlet omits from the path to the content. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Clear-Content { param([String[]]$Path, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes the contents of an item, but does not delete the item.

`Clear-Content -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the paths to the items from which content is deleted. Unlike the Path parameter, the value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks ('). Single quotation marks tell having PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when retrieving the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, content that this cmdlet clears. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Specifies, as a string array, strings that this cmdlet omits from the path to the content. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Clear-Content { param([String[]]$LiteralPath, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Clears the contents of an item, but does not delete the item.

`Clear-Item [-Path] <String[]> [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the items being cleared. Wildcard characters are permitted. This parameter is required, but the parameter name Path is optional.
.PARAMETER Force
Indicates that the cmdlet clears items that cannot otherwise be changed, such as read- only aliases. The cmdlet cannot clear constants. Implementation varies from provider to provider. For more information, see about_Providers. The cmdlet cannot override security restrictions, even when the Force parameter is used.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Clear-Item { param([String[]]$Path, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Clears the contents of an item, but does not delete the item.

`Clear-Item -LiteralPath <String[]> [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Force
Indicates that the cmdlet clears items that cannot otherwise be changed, such as read- only aliases. The cmdlet cannot clear constants. Implementation varies from provider to provider. For more information, see about_Providers. The cmdlet cannot override security restrictions, even when the Force parameter is used.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Clear-Item { param([String[]]$LiteralPath, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Clears the value of a property but does not delete the property.

`Clear-ItemProperty [-Path] <String[]> [-Name] <String> [-PassThru] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the property being cleared. Wildcard characters are permitted.
.PARAMETER Name
Specifies the name of the property to be cleared, such as the name of a registry value. Wildcard characters are permitted.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Force
Indicates that this cmdlet deletes properties from items that cannot otherwise be accessed by the user. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Clear-ItemProperty { param([String[]]$Path, [String]$Name, [switch]$PassThru, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Clears the value of a property but does not delete the property.

`Clear-ItemProperty -LiteralPath <String[]> [-Name] <String> [-PassThru] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies the name of the property to be cleared, such as the name of a registry value. Wildcard characters are permitted.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Force
Indicates that this cmdlet deletes properties from items that cannot otherwise be accessed by the user. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Clear-ItemProperty { param([String[]]$LiteralPath, [String]$Name, [switch]$PassThru, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Clears the contents of the current user's recycle bin.

`Clear-RecycleBin [[-DriveLetter] <String[]>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER DriveLetter
Specifies the recycle bin to clear for a single drive letter or an array of drive letters.
.PARAMETER Force
Specifies that the user isn't prompted for confirmation to clear a recycle bin. The Force parameter also overrides the WhatIf and Confirm parameters.
.PARAMETER WhatIf
Shows what would happen if Clear-RecycleBin runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts for user confirmation before running the cmdlet. The user is prompted for confirmation even if the Confirm parameter isn't specified.
#>
function Clear-RecycleBin { param([String[]]$DriveLetter, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Converts a path from a PowerShell path to a PowerShell provider path.

`Convert-Path [-Path] <String[]> [<CommonParameters>]`
.PARAMETER Path
Specifies the PowerShell path to be converted.
#>
function Convert-Path { param([String[]]$Path) }

<#
.SYNOPSIS
Converts a path from a PowerShell path to a PowerShell provider path.

`Convert-Path -LiteralPath <String[]> [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies, as a string array, the path to be converted. The value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
#>
function Convert-Path { param([String[]]$LiteralPath) }

<#
.SYNOPSIS
Copies an item from one location to another.

`Copy-Item [-Path] <String[]> [[-Destination] <String>] [-Container] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse] [-PassThru] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [-FromSession <PSSession>] [-ToSession <PSSession>] [<CommonParameters>]`
.PARAMETER Path
Specifies, as a string array, the path to the items to copy. Wildcard characters are permitted.
.PARAMETER Destination
Specifies the path to the new location. The default is the current directory.
.PARAMETER Container
Indicates that this cmdlet preserves container objects during the copy operation. By default, the Container parameter is set to True.
.PARAMETER Force
Indicates that this cmdlet copies items that can't otherwise be changed, such as copying over a read-only file or alias.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies one or more path elements or patterns, such as "*.txt", to limit this cmdlet's operation. The value of this parameter filters against the wildcard-matching result of the Path parameter, not the final results. This parameter is only effective when the Path is specified with one or more wildcards. Since this parameter only filters on the paths resolved for the Path parameter, it doesn't filter any items discovered when recursing through child folders with the Recurse parameter.
.PARAMETER Exclude
Specifies one or more path elements or patterns, such as "*.txt", to limit this cmdlet's operation. The value of this parameter filters against the wildcard-matching result of the Path parameter, not the final results. This parameter is only effective when the Path is specified with one or more wildcards. Since this parameter only filters on the paths resolved for the Path parameter, it doesn't filter any items discovered when recursing through child folders with the Recurse parameter.
.PARAMETER Recurse
Indicates that this cmdlet does a recursive copy.
.PARAMETER PassThru
Returns an object that represents the item with which you're working. By default, this cmdlet doesn't generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER FromSession
This is a dynamic parameter made available by the FileSystem provider.
.PARAMETER ToSession
This is a dynamic parameter made available by the FileSystem provider.
#>
function Copy-Item { param([String[]]$Path, [String]$Destination, [switch]$Container, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Recurse, [switch]$PassThru, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [PSSession]$FromSession, [PSSession]$ToSession) }

<#
.SYNOPSIS
Copies an item from one location to another.

`Copy-Item -LiteralPath <String[]> [[-Destination] <String>] [-Container] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse] [-PassThru] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [-FromSession <PSSession>] [-ToSession <PSSession>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Destination
Specifies the path to the new location. The default is the current directory.
.PARAMETER Container
Indicates that this cmdlet preserves container objects during the copy operation. By default, the Container parameter is set to True.
.PARAMETER Force
Indicates that this cmdlet copies items that can't otherwise be changed, such as copying over a read-only file or alias.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies one or more path elements or patterns, such as "*.txt", to limit this cmdlet's operation. The value of this parameter filters against the wildcard-matching result of the Path parameter, not the final results. This parameter is only effective when the Path is specified with one or more wildcards. Since this parameter only filters on the paths resolved for the Path parameter, it doesn't filter any items discovered when recursing through child folders with the Recurse parameter.
.PARAMETER Exclude
Specifies one or more path elements or patterns, such as "*.txt", to limit this cmdlet's operation. The value of this parameter filters against the wildcard-matching result of the Path parameter, not the final results. This parameter is only effective when the Path is specified with one or more wildcards. Since this parameter only filters on the paths resolved for the Path parameter, it doesn't filter any items discovered when recursing through child folders with the Recurse parameter.
.PARAMETER Recurse
Indicates that this cmdlet does a recursive copy.
.PARAMETER PassThru
Returns an object that represents the item with which you're working. By default, this cmdlet doesn't generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER FromSession
This is a dynamic parameter made available by the FileSystem provider.
.PARAMETER ToSession
This is a dynamic parameter made available by the FileSystem provider.
#>
function Copy-Item { param([String[]]$LiteralPath, [String]$Destination, [switch]$Container, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Recurse, [switch]$PassThru, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [PSSession]$FromSession, [PSSession]$ToSession) }

<#
.SYNOPSIS
Copies an item from one location to another.

`Copy-Item [-Path] <string[]> [[-Destination] <string>] [-Container] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Recurse] [-PassThru] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies, as a string array, the path to the items to copy. Wildcard characters are permitted.
.PARAMETER Destination
Specifies the path to the new location. The default is the current directory.
.PARAMETER Container
Indicates that this cmdlet preserves container objects during the copy operation. By default, the Container parameter is set to True.
.PARAMETER Force
Indicates that this cmdlet copies items that can't otherwise be changed, such as copying over a read-only file or alias.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies one or more path elements or patterns, such as "*.txt", to limit this cmdlet's operation. The value of this parameter filters against the wildcard-matching result of the Path parameter, not the final results. This parameter is only effective when the Path is specified with one or more wildcards. Since this parameter only filters on the paths resolved for the Path parameter, it doesn't filter any items discovered when recursing through child folders with the Recurse parameter.
.PARAMETER Exclude
Specifies one or more path elements or patterns, such as "*.txt", to limit this cmdlet's operation. The value of this parameter filters against the wildcard-matching result of the Path parameter, not the final results. This parameter is only effective when the Path is specified with one or more wildcards. Since this parameter only filters on the paths resolved for the Path parameter, it doesn't filter any items discovered when recursing through child folders with the Recurse parameter.
.PARAMETER Recurse
Indicates that this cmdlet does a recursive copy.
.PARAMETER PassThru
Returns an object that represents the item with which you're working. By default, this cmdlet doesn't generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Copy-Item { param([string[]]$Path, [string]$Destination, [switch]$Container, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Recurse, [switch]$PassThru, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Copies an item from one location to another.

`Copy-Item [[-Destination] <string>] -LiteralPath <string[]> [-Container] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Recurse] [-PassThru] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Destination
Specifies the path to the new location. The default is the current directory.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Container
Indicates that this cmdlet preserves container objects during the copy operation. By default, the Container parameter is set to True.
.PARAMETER Force
Indicates that this cmdlet copies items that can't otherwise be changed, such as copying over a read-only file or alias.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies one or more path elements or patterns, such as "*.txt", to limit this cmdlet's operation. The value of this parameter filters against the wildcard-matching result of the Path parameter, not the final results. This parameter is only effective when the Path is specified with one or more wildcards. Since this parameter only filters on the paths resolved for the Path parameter, it doesn't filter any items discovered when recursing through child folders with the Recurse parameter.
.PARAMETER Exclude
Specifies one or more path elements or patterns, such as "*.txt", to limit this cmdlet's operation. The value of this parameter filters against the wildcard-matching result of the Path parameter, not the final results. This parameter is only effective when the Path is specified with one or more wildcards. Since this parameter only filters on the paths resolved for the Path parameter, it doesn't filter any items discovered when recursing through child folders with the Recurse parameter.
.PARAMETER Recurse
Indicates that this cmdlet does a recursive copy.
.PARAMETER PassThru
Returns an object that represents the item with which you're working. By default, this cmdlet doesn't generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Copy-Item { param([string]$Destination, [string[]]$LiteralPath, [switch]$Container, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Recurse, [switch]$PassThru, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Copies a property and value from a specified location to another location.

`Copy-ItemProperty [-Path] <String[]> [-Name] <String> [-Destination] <String> [-PassThru] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies, as a string array, the path to the property to be copied. Wildcard characters are permitted.
.PARAMETER Name
Specifies the name of the property to be copied.
.PARAMETER Destination
Specifies the path to the destination location.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the command to run without asking for user confirmation. Implementation varies from provider to provider.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Copy-ItemProperty { param([String[]]$Path, [String]$Name, [String]$Destination, [switch]$PassThru, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Copies a property and value from a specified location to another location.

`Copy-ItemProperty -LiteralPath <String[]> [-Name] <String> [-Destination] <String> [-PassThru] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies the name of the property to be copied.
.PARAMETER Destination
Specifies the path to the destination location.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the command to run without asking for user confirmation. Implementation varies from provider to provider.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Copy-ItemProperty { param([String[]]$LiteralPath, [String]$Name, [String]$Destination, [switch]$PassThru, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Debugs one or more processes running on the local computer.

`Debug-Process [-Name] <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the names of the processes to be debugged. If there is more than one process with the same name, this cmdlet attaches a debugger to all processes with that name. The Name parameter is optional.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Process { param([String[]]$Name, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Debugs one or more processes running on the local computer.

`Debug-Process [-Id] <Int32[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the process IDs of the processes to be debugged. The Id parameter name is optional.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Process { param([Int32[]]$Id, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Debugs one or more processes running on the local computer.

`Debug-Process -InputObject <Process[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the process objects that represent processes to be debugged. Enter a variable that contains the process objects or a command that gets the process objects, such as the Get-Process cmdlet. You can also pipe process objects to this cmdlet.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Process { param([Process[]]$InputObject, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets the items and child items in one or more specified locations.

`Get-ChildItem [[-Path] <string[]>] [[-Filter] <string>] [-Include <string[]>] [-Exclude <string[]>] [-Recurse] [-Depth <uint>] [-Force] [-Name] [<CommonParameters>]`
.PARAMETER Path
Specifies a path to one or more locations. If not specified, the default location is the current directory (.). Wildcards are accepted. Use care when using the Path parameter with the Recurse parameter. For more information, see the NOTES section of this article.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports filters. Filters are more efficient than other parameters. The provider applies filter when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved. The filter string is passed to the .NET API to enumerate files. The API only supports * and ? wildcards.
.PARAMETER Include
Specifies an array of one or more string patterns to be matched as the cmdlet gets child items. Any matching item is included in the output. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies an array of one or more string patterns to be matched as the cmdlet gets child items. Any matching item is excluded from the output. Enter a path element or pattern, such as *.txt or A*. Wildcard characters are accepted.
.PARAMETER Recurse
Gets the items in the specified locations and in all child items of the locations.
.PARAMETER Depth
This parameter was added in PowerShell 5.0 and enables you to control the depth of recursion. By default, Get-ChildItem displays the contents of the parent directory. The Depth parameter determines the number of subdirectory levels that are included in the recursion and displays the contents.
.PARAMETER Force
Allows the cmdlet to get items that otherwise can't be accessed by the user, such as hidden or system files. The Force parameter doesn't override security restrictions. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Name
Gets only the names of the items in the location. The output is a string object that can be sent down the pipeline to other commands. The names returned are relative to the value of the Path parameter.
#>
function Get-ChildItem { param([string[]]$Path, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Recurse, [uint]$Depth, [switch]$Force, [switch]$Name) }

<#
.SYNOPSIS
Gets the items and child items in one or more specified locations.

`Get-ChildItem [[-Filter] <string>] -LiteralPath <string[]> [-Include <string[]>] [-Exclude <string[]>] [-Recurse] [-Depth <uint>] [-Force] [-Name] [<CommonParameters>]`
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports filters. Filters are more efficient than other parameters. The provider applies filter when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved. The filter string is passed to the .NET API to enumerate files. The API only supports * and ? wildcards.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell to not interpret any characters as escape sequences.
.PARAMETER Include
Specifies an array of one or more string patterns to be matched as the cmdlet gets child items. Any matching item is included in the output. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies an array of one or more string patterns to be matched as the cmdlet gets child items. Any matching item is excluded from the output. Enter a path element or pattern, such as *.txt or A*. Wildcard characters are accepted.
.PARAMETER Recurse
Gets the items in the specified locations and in all child items of the locations.
.PARAMETER Depth
This parameter was added in PowerShell 5.0 and enables you to control the depth of recursion. By default, Get-ChildItem displays the contents of the parent directory. The Depth parameter determines the number of subdirectory levels that are included in the recursion and displays the contents.
.PARAMETER Force
Allows the cmdlet to get items that otherwise can't be accessed by the user, such as hidden or system files. The Force parameter doesn't override security restrictions. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Name
Gets only the names of the items in the location. The output is a string object that can be sent down the pipeline to other commands. The names returned are relative to the value of the Path parameter.
#>
function Get-ChildItem { param([string]$Filter, [string[]]$LiteralPath, [string[]]$Include, [string[]]$Exclude, [switch]$Recurse, [uint]$Depth, [switch]$Force, [switch]$Name) }

<#
.SYNOPSIS
Gets the contents of the clipboard.

`Get-Clipboard [-Raw] [-Delimiter <String[]>] [<CommonParameters>]`
.PARAMETER Raw
Gets the entire contents of the clipboard. Multiline text is returned as a single multiline string rather than an array of strings.
.PARAMETER Delimiter
Specifies one or more delimiters to use when the clipboard content is returned as an array of strings. The command splits the contents of the clipboard at each occurrence of any of the specified delimiters. If not specified, the default delimiter is [Environment.NewLine].
#>
function Get-Clipboard { param([switch]$Raw, [String[]]$Delimiter) }

<#
.SYNOPSIS
Gets a consolidated object of system and operating system properties.

`Get-ComputerInfo [[-Property] <String[]>] [<CommonParameters>]`
.PARAMETER Property
Specifies, as a string array, the computer properties in which this cmdlet displays.
#>
function Get-ComputerInfo { param([String[]]$Property) }

<#
.SYNOPSIS
Gets the content of the item at the specified location.

`Get-Content [-ReadCount <Int64>] [-TotalCount <Int64>] [-Tail <Int32>] [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-Delimiter <String>] [-Wait] [-Raw] [-Encoding <Encoding>] [-AsByteStream] [-Stream <String>] [<CommonParameters>]`
.PARAMETER ReadCount
Specifies how many lines of content are sent through the pipeline at a time. The default value is 1. A value of 0 (zero) or negative numbers sends all the content at one time.
.PARAMETER TotalCount
Specifies the number of lines from the beginning of a file or other item. A value of 0 returns no lines. Negative values cause an error.
.PARAMETER Tail
Specifies the number of lines from the end of a file or other item. You can use the Tail parameter name or its alias, Last. A value of 0 returns no lines. Negative values cause an error.
.PARAMETER Path
Specifies the path to an item where Get-Content gets the content. Wildcard characters are permitted. The paths must be paths to items, not to containers. For example, you must specify a path to one or more files, not a path to a directory.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter.
.PARAMETER Force
Force can override a read-only attribute or create directories to complete a file path. The Force parameter doesn't attempt to change file permissions or override security restrictions.
.PARAMETER Delimiter
Specifies the delimiter that Get-Content uses to divide the file into objects while it reads. The default is \n, the end-of-line character. When reading a text file, Get-Content returns a collection of string objects, each ending with an end-of-line character. When you enter a delimiter that doesn't exist in the file, Get-Content returns the entire file as a single, undelimited object.
.PARAMETER Wait
Causes the cmdlet to wait indefinitely, keeping the file open, until interrupted. 
.PARAMETER Raw
Ignores newline characters and returns the entire contents of a file in one string with the newlines preserved. By default, newline characters in a file are used as delimiters to separate the input into an array of strings. This parameter was introduced in PowerShell 3.0.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER AsByteStream
Specifies that the content should be read as a stream of bytes. The AsByteStream parameter was introduced in Windows PowerShell 6.0.
.PARAMETER Stream
Gets the contents of the specified alternate NTFS file stream from the file. Enter the stream name. Wildcards aren't supported.
#>
function Get-Content { param([Int64]$ReadCount, [Int64]$TotalCount, [Int32]$Tail, [String[]]$Path, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Force, [PSCredential]$Credential, [String]$Delimiter, [switch]$Wait, [switch]$Raw, [Encoding]$Encoding, [switch]$AsByteStream, [String]$Stream) }

<#
.SYNOPSIS
Gets the content of the item at the specified location.

`Get-Content [-ReadCount <Int64>] [-TotalCount <Int64>] [-Tail <Int32>] -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Force] [-Credential <PSCredential>] [-Delimiter <String>] [-Wait] [-Raw] [-Encoding <Encoding>] [-AsByteStream] [-Stream <String>] [<CommonParameters>]`
.PARAMETER ReadCount
Specifies how many lines of content are sent through the pipeline at a time. The default value is 1. A value of 0 (zero) or negative numbers sends all the content at one time.
.PARAMETER TotalCount
Specifies the number of lines from the beginning of a file or other item. A value of 0 returns no lines. Negative values cause an error.
.PARAMETER Tail
Specifies the number of lines from the end of a file or other item. You can use the Tail parameter name or its alias, Last. A value of 0 returns no lines. Negative values cause an error.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter.
.PARAMETER Force
Force can override a read-only attribute or create directories to complete a file path. The Force parameter doesn't attempt to change file permissions or override security restrictions.
.PARAMETER Delimiter
Specifies the delimiter that Get-Content uses to divide the file into objects while it reads. The default is \n, the end-of-line character. When reading a text file, Get-Content returns a collection of string objects, each ending with an end-of-line character. When you enter a delimiter that doesn't exist in the file, Get-Content returns the entire file as a single, undelimited object.
.PARAMETER Wait
Causes the cmdlet to wait indefinitely, keeping the file open, until interrupted. 
.PARAMETER Raw
Ignores newline characters and returns the entire contents of a file in one string with the newlines preserved. By default, newline characters in a file are used as delimiters to separate the input into an array of strings. This parameter was introduced in PowerShell 3.0.
.PARAMETER Encoding
Specifies the type of encoding for the target file. The default value is utf8NoBOM.
.PARAMETER AsByteStream
Specifies that the content should be read as a stream of bytes. The AsByteStream parameter was introduced in Windows PowerShell 6.0.
.PARAMETER Stream
Gets the contents of the specified alternate NTFS file stream from the file. Enter the stream name. Wildcards aren't supported.
#>
function Get-Content { param([Int64]$ReadCount, [Int64]$TotalCount, [Int32]$Tail, [String[]]$LiteralPath, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Force, [PSCredential]$Credential, [String]$Delimiter, [switch]$Wait, [switch]$Raw, [Encoding]$Encoding, [switch]$AsByteStream, [String]$Stream) }

<#
.SYNOPSIS
Gets the hotfixes that are installed on local or remote computers.

`Get-HotFix [[-Id] <String[]>] [-ComputerName <String[]>] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Id
Filters the Get-HotFix results for specific hotfix Ids. Wildcards aren't accepted.
.PARAMETER ComputerName
Specifies a remote computer. Type the NetBIOS name, an Internet Protocol (IP) address, or a fully qualified domain name (FQDN) of a remote computer.
.PARAMETER Credential
Specifies a user account that has permission to access the computer and run commands. The default is the current user
#>
function Get-HotFix { param([String[]]$Id, [String[]]$ComputerName, [PSCredential]$Credential) }

<#
.SYNOPSIS
Gets the hotfixes that are installed on local or remote computers.

`Get-HotFix [-Description <String[]>] [-ComputerName <String[]>] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Description
Get-HotFix uses the Description parameter to specify hotfix types. Wildcards are permitted.
.PARAMETER ComputerName
Specifies a remote computer. Type the NetBIOS name, an Internet Protocol (IP) address, or a fully qualified domain name (FQDN) of a remote computer.
.PARAMETER Credential
Specifies a user account that has permission to access the computer and run commands. The default is the current user
#>
function Get-HotFix { param([String[]]$Description, [String[]]$ComputerName, [PSCredential]$Credential) }

<#
.SYNOPSIS
Gets the item at the specified location.

`Get-Item [-Path] <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-Stream <string[]>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to an item. This cmdlet gets the item at the specified location. Wildcard characters are permitted. This parameter is required, but the parameter name Path is optional.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports filters. Filters are more efficient than other parameters. The provider applies filter when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved. The filter string is passed to the .NET API to enumerate files. The API only supports * and ? wildcards.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Indicates that this cmdlet gets items that can't otherwise be accessed, such as hidden items. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER Stream
This is a dynamic parameter made available by the FileSystem provider. This parameter is only available on Windows.
#>
function Get-Item { param([string[]]$Path, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [string[]]$Stream) }

<#
.SYNOPSIS
Gets the item at the specified location.

`Get-Item -LiteralPath <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-Stream <string[]>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports filters. Filters are more efficient than other parameters. The provider applies filter when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved. The filter string is passed to the .NET API to enumerate files. The API only supports * and ? wildcards.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Indicates that this cmdlet gets items that can't otherwise be accessed, such as hidden items. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER Stream
This is a dynamic parameter made available by the FileSystem provider. This parameter is only available on Windows.
#>
function Get-Item { param([string[]]$LiteralPath, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [string[]]$Stream) }

<#
.SYNOPSIS
Gets the item at the specified location.

`Get-Item [-Path] <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-CodeSigningCert] [-DocumentEncryptionCert] [-SSLServerAuthentication] [-DnsName <string>] [-Eku <string[]>] [-ExpiringInDays <int>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to an item. This cmdlet gets the item at the specified location. Wildcard characters are permitted. This parameter is required, but the parameter name Path is optional.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports filters. Filters are more efficient than other parameters. The provider applies filter when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved. The filter string is passed to the .NET API to enumerate files. The API only supports * and ? wildcards.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Indicates that this cmdlet gets items that can't otherwise be accessed, such as hidden items. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER CodeSigningCert
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER DocumentEncryptionCert
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER SSLServerAuthentication
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER DnsName
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER Eku
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER ExpiringInDays
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
#>
function Get-Item { param([string[]]$Path, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [switch]$CodeSigningCert, [switch]$DocumentEncryptionCert, [switch]$SSLServerAuthentication, [string]$DnsName, [string[]]$Eku, [int]$ExpiringInDays) }

<#
.SYNOPSIS
Gets the item at the specified location.

`Get-Item -LiteralPath <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-CodeSigningCert] [-DocumentEncryptionCert] [-SSLServerAuthentication] [-DnsName <string>] [-Eku <string[]>] [-ExpiringInDays <int>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports filters. Filters are more efficient than other parameters. The provider applies filter when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved. The filter string is passed to the .NET API to enumerate files. The API only supports * and ? wildcards.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Indicates that this cmdlet gets items that can't otherwise be accessed, such as hidden items. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER CodeSigningCert
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER DocumentEncryptionCert
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER SSLServerAuthentication
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER DnsName
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER Eku
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
.PARAMETER ExpiringInDays
This is a dynamic parameter made available by the Certificate provider. This parameter and the Certificate provider are only available on Windows.
#>
function Get-Item { param([string[]]$LiteralPath, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [switch]$CodeSigningCert, [switch]$DocumentEncryptionCert, [switch]$SSLServerAuthentication, [string]$DnsName, [string[]]$Eku, [int]$ExpiringInDays) }

<#
.SYNOPSIS
Gets the item at the specified location.

`Get-Item [-Path] <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to an item. This cmdlet gets the item at the specified location. Wildcard characters are permitted. This parameter is required, but the parameter name Path is optional.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports filters. Filters are more efficient than other parameters. The provider applies filter when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved. The filter string is passed to the .NET API to enumerate files. The API only supports * and ? wildcards.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Indicates that this cmdlet gets items that can't otherwise be accessed, such as hidden items. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
#>
function Get-Item { param([string[]]$Path, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential) }

<#
.SYNOPSIS
Gets the item at the specified location.

`Get-Item -LiteralPath <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports filters. Filters are more efficient than other parameters. The provider applies filter when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved. The filter string is passed to the .NET API to enumerate files. The API only supports * and ? wildcards.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Indicates that this cmdlet gets items that can't otherwise be accessed, such as hidden items. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
#>
function Get-Item { param([string[]]$LiteralPath, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential) }

<#
.SYNOPSIS
Gets the properties of a specified item.

`Get-ItemProperty [-Path] <String[]> [[-Name] <String[]>] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the item or items. Wildcard characters are permitted.
.PARAMETER Name
Specifies the name of the property or properties to retrieve. Wildcard characters are permitted.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
#>
function Get-ItemProperty { param([String[]]$Path, [String[]]$Name, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential) }

<#
.SYNOPSIS
Gets the properties of a specified item.

`Get-ItemProperty -LiteralPath <String[]> [[-Name] <String[]>] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies the name of the property or properties to retrieve. Wildcard characters are permitted.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
#>
function Get-ItemProperty { param([String[]]$LiteralPath, [String[]]$Name, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential) }

<#
.SYNOPSIS
Gets the value for one or more properties of a specified item.

`Get-ItemPropertyValue [[-Path] <String[]>] [-Name] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the item or items. Wildcard characters are permitted.
.PARAMETER Name
Specifies the name of the property or properties to retrieve.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
#>
function Get-ItemPropertyValue { param([String[]]$Path, [String[]]$Name, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential) }

<#
.SYNOPSIS
Gets the value for one or more properties of a specified item.

`Get-ItemPropertyValue -LiteralPath <String[]> [-Name] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies the name of the property or properties to retrieve.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
#>
function Get-ItemPropertyValue { param([String[]]$LiteralPath, [String[]]$Name, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential) }

<#
.SYNOPSIS
Gets information about the current working location or a location stack.

`Get-Location [-PSProvider <String[]>] [-PSDrive <String[]>] [<CommonParameters>]`
.PARAMETER PSProvider
Gets the current location in the drive supported by the specified PowerShell provider. If the specified provider supports more than one drive, this cmdlet returns the location on the most recently accessed drive.
.PARAMETER PSDrive
Gets the current location in the specified PowerShell drive.
#>
function Get-Location { param([String[]]$PSProvider, [String[]]$PSDrive) }

<#
.SYNOPSIS
Gets information about the current working location or a location stack.

`Get-Location [-Stack] [-StackName <String[]>] [<CommonParameters>]`
.PARAMETER Stack
Indicates that this cmdlet displays the locations added to the current location stack. You can add locations to stacks by using the Push-Location cmdlet.
.PARAMETER StackName
Specifies, as a string array, the named location stacks. Enter one or more location stack names.
#>
function Get-Location { param([switch]$Stack, [String[]]$StackName) }

<#
.SYNOPSIS
Gets the processes that are running on the local computer.

`Get-Process [[-Name] <String[]>] [-Module] [-FileVersionInfo] [<CommonParameters>]`
.PARAMETER Name
Specifies one or more processes by process name. You can specify multiple process names separated by commas and use wildcard characters. Using the -Name parameter is optional.
.PARAMETER Module
Indicates that this cmdlet gets the modules that the process has loaded.
.PARAMETER FileVersionInfo
Indicates that this cmdlet gets the file version information for the program that runs in the process.
#>
function Get-Process { param([String[]]$Name, [switch]$Module, [switch]$FileVersionInfo) }

<#
.SYNOPSIS
Gets the processes that are running on the local computer.

`Get-Process [[-Name] <String[]>] -IncludeUserName [<CommonParameters>]`
.PARAMETER Name
Specifies one or more processes by process name. You can specify multiple process names separated by commas and use wildcard characters. Using the -Name parameter is optional.
.PARAMETER IncludeUserName
Indicates that this command adds a UserName property to each returned Process object.
#>
function Get-Process { param([String[]]$Name, [switch]$IncludeUserName) }

<#
.SYNOPSIS
Gets the processes that are running on the local computer.

`Get-Process -Id <Int32[]> [-Module] [-FileVersionInfo] [<CommonParameters>]`
.PARAMETER Id
Specifies one or more processes by process ID (PID). You can specify multiple IDs separated by commas. To get the PID of a process, use Get-Process. To get the PID of the current PowerShell session, use $PID.
.PARAMETER Module
Indicates that this cmdlet gets the modules that the process has loaded.
.PARAMETER FileVersionInfo
Indicates that this cmdlet gets the file version information for the program that runs in the process.
#>
function Get-Process { param([Int32[]]$Id, [switch]$Module, [switch]$FileVersionInfo) }

<#
.SYNOPSIS
Gets the processes that are running on the local computer.

`Get-Process -Id <Int32[]> -IncludeUserName [<CommonParameters>]`
.PARAMETER Id
Specifies one or more processes by process ID (PID). You can specify multiple IDs separated by commas. To get the PID of a process, use Get-Process. To get the PID of the current PowerShell session, use $PID.
.PARAMETER IncludeUserName
Indicates that this command adds a UserName property to each returned Process object.
#>
function Get-Process { param([Int32[]]$Id, [switch]$IncludeUserName) }

<#
.SYNOPSIS
Gets the processes that are running on the local computer.

`Get-Process -InputObject <Process[]> [-Module] [-FileVersionInfo] [<CommonParameters>]`
.PARAMETER InputObject
Specifies one or more Process objects. Use a variable that contains the objects, or a command or expression that gets the objects.
.PARAMETER Module
Indicates that this cmdlet gets the modules that the process has loaded.
.PARAMETER FileVersionInfo
Indicates that this cmdlet gets the file version information for the program that runs in the process.
#>
function Get-Process { param([Process[]]$InputObject, [switch]$Module, [switch]$FileVersionInfo) }

<#
.SYNOPSIS
Gets the processes that are running on the local computer.

`Get-Process -InputObject <Process[]> -IncludeUserName [<CommonParameters>]`
.PARAMETER InputObject
Specifies one or more Process objects. Use a variable that contains the objects, or a command or expression that gets the objects.
.PARAMETER IncludeUserName
Indicates that this command adds a UserName property to each returned Process object.
#>
function Get-Process { param([Process[]]$InputObject, [switch]$IncludeUserName) }

<#
.SYNOPSIS
Gets drives in the current session.

`Get-PSDrive [[-Name] <String[]>] [-Scope <String>] [-PSProvider <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies, as a string array, the name or name of drives that this cmdlet gets in the operation. Type the drive name or letter without a colon (:).
.PARAMETER Scope
Specifies the scope in which this cmdlet gets the drives.
.PARAMETER PSProvider
Specifies, as a string array, the Windows PowerShell provider. This cmdlet gets only the drives supported by this provider. Type the name of a provider, such as FileSystem, Registry, or Certificate.
#>
function Get-PSDrive { param([String[]]$Name, [String]$Scope, [String[]]$PSProvider) }

<#
.SYNOPSIS
Gets drives in the current session.

`Get-PSDrive [-LiteralName] <String[]> [-Scope <String>] [-PSProvider <String[]>] [<CommonParameters>]`
.PARAMETER LiteralName
Specifies the name of the drive.
.PARAMETER Scope
Specifies the scope in which this cmdlet gets the drives.
.PARAMETER PSProvider
Specifies, as a string array, the Windows PowerShell provider. This cmdlet gets only the drives supported by this provider. Type the name of a provider, such as FileSystem, Registry, or Certificate.
#>
function Get-PSDrive { param([String[]]$LiteralName, [String]$Scope, [String[]]$PSProvider) }

<#
.SYNOPSIS
Gets information about the specified PowerShell provider.

`Get-PSProvider [[-PSProvider] <String[]>] [<CommonParameters>]`
.PARAMETER PSProvider
Specifies the name or names of the PowerShell providers about which this cmdlet gets information.
#>
function Get-PSProvider { param([String[]]$PSProvider) }

<#
.SYNOPSIS
Gets the services on the computer.

`Get-Service [[-Name] <String[]>] [-DependentServices] [-RequiredServices] [-Include <String[]>] [-Exclude <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies the service names of services to be retrieved. Wildcards are permitted.
.PARAMETER DependentServices
Indicates that this cmdlet gets only the services that depend upon the specified service.
.PARAMETER RequiredServices
Indicates that this cmdlet gets only the services that this service requires. This parameter gets the value of the ServicesDependedOn property of the service.
.PARAMETER Include
Specifies, as a string array, a service or services that this cmdlet includes in the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcards are permitted.
.PARAMETER Exclude
Specifies, as a string array, a service or services that this cmdlet excludes from the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcards are permitted.
#>
function Get-Service { param([String[]]$Name, [switch]$DependentServices, [switch]$RequiredServices, [String[]]$Include, [String[]]$Exclude) }

<#
.SYNOPSIS
Gets the services on the computer.

`Get-Service [-DependentServices] [-RequiredServices] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>] [<CommonParameters>]`
.PARAMETER DependentServices
Indicates that this cmdlet gets only the services that depend upon the specified service.
.PARAMETER RequiredServices
Indicates that this cmdlet gets only the services that this service requires. This parameter gets the value of the ServicesDependedOn property of the service.
.PARAMETER DisplayName
Specifies, as a string array, the display names of services to be retrieved. Wildcards are permitted.
.PARAMETER Include
Specifies, as a string array, a service or services that this cmdlet includes in the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcards are permitted.
.PARAMETER Exclude
Specifies, as a string array, a service or services that this cmdlet excludes from the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcards are permitted.
#>
function Get-Service { param([switch]$DependentServices, [switch]$RequiredServices, [String[]]$DisplayName, [String[]]$Include, [String[]]$Exclude) }

<#
.SYNOPSIS
Gets the services on the computer.

`Get-Service [-DependentServices] [-RequiredServices] [-Include <String[]>] [-Exclude <String[]>] [-InputObject <ServiceController[]>] [<CommonParameters>]`
.PARAMETER DependentServices
Indicates that this cmdlet gets only the services that depend upon the specified service.
.PARAMETER RequiredServices
Indicates that this cmdlet gets only the services that this service requires. This parameter gets the value of the ServicesDependedOn property of the service.
.PARAMETER Include
Specifies, as a string array, a service or services that this cmdlet includes in the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcards are permitted.
.PARAMETER Exclude
Specifies, as a string array, a service or services that this cmdlet excludes from the operation. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcards are permitted.
.PARAMETER InputObject
Specifies ServiceController objects representing the services to be retrieved. Enter a variable that contains the objects, or type a command or expression that gets the objects. You can pipe a service object to this cmdlet.
#>
function Get-Service { param([switch]$DependentServices, [switch]$RequiredServices, [String[]]$Include, [String[]]$Exclude, [ServiceController[]]$InputObject) }

<#
.SYNOPSIS
Gets the current time zone or a list of available time zones.

`Get-TimeZone [[-Name] <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies, as a string array, the name or names of the time zones that this cmdlet gets.
#>
function Get-TimeZone { param([String[]]$Name) }

<#
.SYNOPSIS
Gets the current time zone or a list of available time zones.

`Get-TimeZone -Id <String[]> [<CommonParameters>]`
.PARAMETER Id
Specifies, as a string array, the ID or IDs of the time zones that this cmdlet gets.
#>
function Get-TimeZone { param([String[]]$Id) }

<#
.SYNOPSIS
Gets the current time zone or a list of available time zones.

`Get-TimeZone [-ListAvailable] [<CommonParameters>]`
.PARAMETER ListAvailable
Indicates that this cmdlet gets all available time zones.
#>
function Get-TimeZone { param([switch]$ListAvailable) }

<#
.SYNOPSIS
Performs the default action on the specified item.

`Invoke-Item [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the selected item. Wildcard characters are permitted.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-Item { param([String[]]$Path, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Performs the default action on the specified item.

`Invoke-Item -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-Item { param([String[]]$LiteralPath, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Combines a path and a child path into a single path.

`Join-Path [-Path] <String[]> [-ChildPath] <String> [[-AdditionalChildPath] <String[]>] [-Resolve] [-Credential <PSCredential>] [-Extension <String>] [<CommonParameters>]`
.PARAMETER Path
Specifies the main path (or paths) to which the child-path is appended. The value of Path determines which provider joins the paths and adds the path delimiters. Wildcards are permitted.
.PARAMETER ChildPath
Specifies the elements to append to the value of the Path parameter. Wildcards are permitted.
.PARAMETER AdditionalChildPath
Specifies additional elements to append to the value of the Path parameter. The ChildPath parameter is still mandatory and must be specified as well. This parameter is specified with the ValueFromRemainingArguments property, which enables joining an indefinite number of paths.
.PARAMETER Resolve
Indicates that this cmdlet should attempt to resolve the joined path from the current provider.
.PARAMETER Extension
Specifies the extension to use for the resulting path. If not specified, the original extension is preserved. The leading dot in the extension is optional. If omitted, the command adds it automatically.
#>
function Join-Path { param([String[]]$Path, [String]$ChildPath, [String[]]$AdditionalChildPath, [switch]$Resolve, [PSCredential]$Credential, [String]$Extension) }

<#
.SYNOPSIS
Moves an item from one location to another.

`Move-Item [-Path] <String[]> [[-Destination] <String>] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-PassThru] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the current location of the items. The default is the current directory. Wildcard characters are permitted.
.PARAMETER Destination
Specifies the path to the location where the items are being moved. The default is the current directory. Wildcards aren't permitted.
.PARAMETER Force
Forces the command to run without asking for user confirmation. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER PassThru
Returns an object representing the moved item. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Move-Item { param([String[]]$Path, [String]$Destination, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$PassThru, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Moves an item from one location to another.

`Move-Item -LiteralPath <String[]> [[-Destination] <String>] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-PassThru] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks ('). Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Destination
Specifies the path to the location where the items are being moved. The default is the current directory. Wildcards aren't permitted.
.PARAMETER Force
Forces the command to run without asking for user confirmation. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER PassThru
Returns an object representing the moved item. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Move-Item { param([String[]]$LiteralPath, [String]$Destination, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$PassThru, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Moves a property from one location to another.

`Move-ItemProperty [-Path] <String[]> [-Name] <String[]> [-Destination] <String> [-PassThru] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the current location of the property. Wildcard characters are permitted.
.PARAMETER Name
Specifies the name of the property to be moved.
.PARAMETER Destination
Specifies the path to the destination location.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the command to run without asking for user confirmation. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Move-ItemProperty { param([String[]]$Path, [String[]]$Name, [String]$Destination, [switch]$PassThru, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Moves a property from one location to another.

`Move-ItemProperty -LiteralPath <String[]> [-Name] <String[]> [-Destination] <String> [-PassThru] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies the name of the property to be moved.
.PARAMETER Destination
Specifies the path to the destination location.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the command to run without asking for user confirmation. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Move-ItemProperty { param([String[]]$LiteralPath, [String[]]$Name, [String]$Destination, [switch]$PassThru, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a new item.

`New-Item [-Path] <String[]> [-ItemType <String>] [-Value <Object>] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the location of the new item. The default is the current location when Path is omitted. You can specify the name of the new item in Name, or include it in Path. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER ItemType
Specifies the provider-specified type of the new item. The available values of this parameter depend on the current provider you are using.
.PARAMETER Value
Specifies the value of the new item. You can also pipe a value to New-Item.
.PARAMETER Force
Forces this cmdlet to create an item that writes over an existing read-only item. Implementation varies from provider to provider. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-Item { param([String[]]$Path, [String]$ItemType, [Object]$Value, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a new item.

`New-Item [[-Path] <String[]>] -Name <String> [-ItemType <String>] [-Value <Object>] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the location of the new item. The default is the current location when Path is omitted. You can specify the name of the new item in Name, or include it in Path. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER Name
Specifies the name of the new item. You can specify the name of the new item in the Name or Path parameter value, and you can specify the path of the new item in Name or Path value. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER ItemType
Specifies the provider-specified type of the new item. The available values of this parameter depend on the current provider you are using.
.PARAMETER Value
Specifies the value of the new item. You can also pipe a value to New-Item.
.PARAMETER Force
Forces this cmdlet to create an item that writes over an existing read-only item. Implementation varies from provider to provider. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-Item { param([String[]]$Path, [String]$Name, [String]$ItemType, [Object]$Value, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a new item.

`New-Item [-Path] <string[]> -ConnectionURI <uri> [-ItemType <string>] [-Value <Object>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-OptionSet <hashtable>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <string>] [-SessionOption <SessionOption>] [-Port <int>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the location of the new item. The default is the current location when Path is omitted. You can specify the name of the new item in Name, or include it in Path. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER ConnectionURI
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER ItemType
Specifies the provider-specified type of the new item. The available values of this parameter depend on the current provider you are using.
.PARAMETER Value
Specifies the value of the new item. You can also pipe a value to New-Item.
.PARAMETER Force
Forces this cmdlet to create an item that writes over an existing read-only item. Implementation varies from provider to provider. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER OptionSet
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER Authentication
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER CertificateThumbprint
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER SessionOption
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER Port
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
#>
function New-Item { param([string[]]$Path, [uri]$ConnectionURI, [string]$ItemType, [Object]$Value, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [hashtable]$OptionSet, [AuthenticationMechanism]$Authentication, [string]$CertificateThumbprint, [SessionOption]$SessionOption, [int]$Port) }

<#
.SYNOPSIS
Creates a new item.

`New-Item [[-Path] <string[]>] -Name <string> [-ItemType <string>] [-Value <Object>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-OptionSet <hashtable>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <string>] [-SessionOption <SessionOption>] [-ApplicationName <string>] [-Port <int>] [-UseSSL] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the location of the new item. The default is the current location when Path is omitted. You can specify the name of the new item in Name, or include it in Path. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER Name
Specifies the name of the new item. You can specify the name of the new item in the Name or Path parameter value, and you can specify the path of the new item in Name or Path value. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER ItemType
Specifies the provider-specified type of the new item. The available values of this parameter depend on the current provider you are using.
.PARAMETER Value
Specifies the value of the new item. You can also pipe a value to New-Item.
.PARAMETER Force
Forces this cmdlet to create an item that writes over an existing read-only item. Implementation varies from provider to provider. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER OptionSet
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER Authentication
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER CertificateThumbprint
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER SessionOption
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER ApplicationName
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER Port
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
.PARAMETER UseSSL
This is a dynamic parameter made available by the WSMan provider. The WSMan provider and this parameter are only available on Windows.
#>
function New-Item { param([string[]]$Path, [string]$Name, [string]$ItemType, [Object]$Value, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [hashtable]$OptionSet, [AuthenticationMechanism]$Authentication, [string]$CertificateThumbprint, [SessionOption]$SessionOption, [string]$ApplicationName, [int]$Port, [switch]$UseSSL) }

<#
.SYNOPSIS
Creates a new item.

`New-Item [-Path] <string[]> [-ItemType <string>] [-Value <Object>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Options <ScopedItemOptions>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the location of the new item. The default is the current location when Path is omitted. You can specify the name of the new item in Name, or include it in Path. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER ItemType
Specifies the provider-specified type of the new item. The available values of this parameter depend on the current provider you are using.
.PARAMETER Value
Specifies the value of the new item. You can also pipe a value to New-Item.
.PARAMETER Force
Forces this cmdlet to create an item that writes over an existing read-only item. Implementation varies from provider to provider. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Options
This is a dynamic parameter made available by the Alias provider. For more information, see New-Alias.
#>
function New-Item { param([string[]]$Path, [string]$ItemType, [Object]$Value, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [ScopedItemOptions]$Options) }

<#
.SYNOPSIS
Creates a new item.

`New-Item [[-Path] <string[]>] -Name <string> [-ItemType <string>] [-Value <Object>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Options <ScopedItemOptions>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the location of the new item. The default is the current location when Path is omitted. You can specify the name of the new item in Name, or include it in Path. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER Name
Specifies the name of the new item. You can specify the name of the new item in the Name or Path parameter value, and you can specify the path of the new item in Name or Path value. Items names passed using the Name parameter are created relative to the value of the Path parameter.
.PARAMETER ItemType
Specifies the provider-specified type of the new item. The available values of this parameter depend on the current provider you are using.
.PARAMETER Value
Specifies the value of the new item. You can also pipe a value to New-Item.
.PARAMETER Force
Forces this cmdlet to create an item that writes over an existing read-only item. Implementation varies from provider to provider. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Options
This is a dynamic parameter made available by the Alias provider. For more information, see New-Alias.
#>
function New-Item { param([string[]]$Path, [string]$Name, [string]$ItemType, [Object]$Value, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [ScopedItemOptions]$Options) }

<#
.SYNOPSIS
Creates a new property for an item and sets its value.

`New-ItemProperty [-Path] <String[]> [-Name] <String> [-PropertyType <String>] [-Value <Object>] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the item. Wildcard characters are permitted. This parameter identifies the item to which this cmdlet adds the new property.
.PARAMETER Name
Specifies a name for the new property. If the property is a registry entry, this parameter specifies the name of the entry.
.PARAMETER PropertyType
Specifies the type of property that this cmdlet adds. The acceptable values for this parameter are:
.PARAMETER Value
Specifies the property value. If the property is a registry entry, this parameter specifies the value of the entry.
.PARAMETER Force
Forces the cmdlet to create a property on an object that cannot otherwise be accessed by the user. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-ItemProperty { param([String[]]$Path, [String]$Name, [String]$PropertyType, [Object]$Value, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a new property for an item and sets its value.

`New-ItemProperty -LiteralPath <String[]> [-Name] <String> [-PropertyType <String>] [-Value <Object>] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks ('). Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies a name for the new property. If the property is a registry entry, this parameter specifies the name of the entry.
.PARAMETER PropertyType
Specifies the type of property that this cmdlet adds. The acceptable values for this parameter are:
.PARAMETER Value
Specifies the property value. If the property is a registry entry, this parameter specifies the value of the entry.
.PARAMETER Force
Forces the cmdlet to create a property on an object that cannot otherwise be accessed by the user. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-ItemProperty { param([String[]]$LiteralPath, [String]$Name, [String]$PropertyType, [Object]$Value, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates temporary and persistent drives that are associated with a location in an item data store.

`New-PSDrive [-Name] <String> [-PSProvider] <String> [-Root] <String> [-Description <String>] [-Scope <String>] [-Persist] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies a name for the new drive. For persistent mapped network drives, use a drive letter. For temporary PowerShell drives, you aren't limited to drive letters, use any valid string.
.PARAMETER PSProvider
Specifies the PowerShell provider that supports drives of this kind.
.PARAMETER Root
Specifies the data store location to which a PowerShell drive is mapped.
.PARAMETER Description
Specifies a brief text description of the drive. Type any string.
.PARAMETER Scope
Specifies a scope for the drive. The acceptable values for this parameter are: Global, Local, and Script, or a number relative to the current scope. Scopes number 0 through the number of scopes. The current scope number is 0 and its parent is 1. For more information, see about_Scopes.
.PARAMETER Persist
Indicates that this cmdlet creates a Windows mapped network drive. The Persist parameter is only available on Windows.
.PARAMETER Credential
Specifies a user account that has permission to do this action. The default is the current user.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-PSDrive { param([String]$Name, [String]$PSProvider, [String]$Root, [String]$Description, [String]$Scope, [switch]$Persist, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a new Windows service.

`New-Service [-Name] <String> [-BinaryPathName] <String> [-DisplayName <String>] [-Description <String>] [-SecurityDescriptorSddl <String>] [-StartupType <ServiceStartupType>] [-Credential <PSCredential>] [-DependsOn <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the service. This parameter is required.
.PARAMETER BinaryPathName
Specifies the path of the executable file for the service. This parameter is required.
.PARAMETER DisplayName
Specifies a display name for the service.
.PARAMETER Description
Specifies a description of the service.
.PARAMETER SecurityDescriptorSddl
Specifies the SecurityDescriptor for the service in Sddl format.
.PARAMETER StartupType
Sets the startup type of the service. The acceptable values for this parameter are:
.PARAMETER Credential
Specifies the account used by the service as the Service Logon Account.
.PARAMETER DependsOn
Specifies the names of other services upon which the new service depends. To enter multiple service names, use a comma to separate the names.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-Service { param([String]$Name, [String]$BinaryPathName, [String]$DisplayName, [String]$Description, [String]$SecurityDescriptorSddl, [ServiceStartupType]$StartupType, [PSCredential]$Credential, [String[]]$DependsOn, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the current location to the location most recently pushed onto the stack.

`Pop-Location [-PassThru] [-StackName <String>] [<CommonParameters>]`
.PARAMETER PassThru
Passes an object that represents the location to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER StackName
Specifies the location stack from which the location is popped. Enter a location stack name.
#>
function Pop-Location { param([switch]$PassThru, [String]$StackName) }

<#
.SYNOPSIS
Adds the current location to the top of a location stack.

`Push-Location [[-Path] <String>] [-PassThru] [-StackName <String>] [<CommonParameters>]`
.PARAMETER Path
Changes your location to the location specified by this path after it adds (pushes) the current location onto the top of the stack. Enter a path to any location whose provider supports this cmdlet. Wildcards are permitted. The parameter name is optional.
.PARAMETER PassThru
Passes an object representing the location to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER StackName
Specifies the location stack to which the current location is added. Enter a location stack name. If the stack does not exist, Push-Location creates it.
#>
function Push-Location { param([String]$Path, [switch]$PassThru, [String]$StackName) }

<#
.SYNOPSIS
Adds the current location to the top of a location stack.

`Push-Location [-LiteralPath <String>] [-PassThru] [-StackName <String>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to the new location. Unlike the Path parameter, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER PassThru
Passes an object representing the location to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER StackName
Specifies the location stack to which the current location is added. Enter a location stack name. If the stack does not exist, Push-Location creates it.
#>
function Push-Location { param([String]$LiteralPath, [switch]$PassThru, [String]$StackName) }

<#
.SYNOPSIS
Deletes the specified items.

`Remove-Item [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [-Stream <String[]>] [<CommonParameters>]`
.PARAMETER Path
Specifies a path of the items being removed. Wildcard characters are permitted.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Recurse
Indicates that this cmdlet deletes the items in the specified locations and in all child items of the locations.
.PARAMETER Force
Forces the cmdlet to remove items that can't otherwise be changed, such as hidden or read-only files or read-only aliases or variables. The cmdlet can't remove constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet. For more information, see the following articles:
.PARAMETER Stream
This is a dynamic parameter made available by the FileSystem provider. This parameter is only available on Windows. This parameter can't be used in combination with the Recurse parameter.
#>
function Remove-Item { param([String[]]$Path, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Recurse, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [String[]]$Stream) }

<#
.SYNOPSIS
Deletes the specified items.

`Remove-Item -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [-Stream <String[]>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Recurse
Indicates that this cmdlet deletes the items in the specified locations and in all child items of the locations.
.PARAMETER Force
Forces the cmdlet to remove items that can't otherwise be changed, such as hidden or read-only files or read-only aliases or variables. The cmdlet can't remove constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet. For more information, see the following articles:
.PARAMETER Stream
This is a dynamic parameter made available by the FileSystem provider. This parameter is only available on Windows. This parameter can't be used in combination with the Recurse parameter.
#>
function Remove-Item { param([String[]]$LiteralPath, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Recurse, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [String[]]$Stream) }

<#
.SYNOPSIS
Deletes the specified items.

`Remove-Item [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [-DeleteKey] [<CommonParameters>]`
.PARAMETER Path
Specifies a path of the items being removed. Wildcard characters are permitted.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Recurse
Indicates that this cmdlet deletes the items in the specified locations and in all child items of the locations.
.PARAMETER Force
Forces the cmdlet to remove items that can't otherwise be changed, such as hidden or read-only files or read-only aliases or variables. The cmdlet can't remove constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet. For more information, see the following articles:
.PARAMETER DeleteKey
This is a dynamic parameter made available by the Certificate provider. The Certificate provider and this parameter are only available on Windows platforms.
#>
function Remove-Item { param([String[]]$Path, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Recurse, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [switch]$DeleteKey) }

<#
.SYNOPSIS
Deletes the specified items.

`Remove-Item -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Recurse] [-Force] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [-DeleteKey] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Recurse
Indicates that this cmdlet deletes the items in the specified locations and in all child items of the locations.
.PARAMETER Force
Forces the cmdlet to remove items that can't otherwise be changed, such as hidden or read-only files or read-only aliases or variables. The cmdlet can't remove constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet. For more information, see the following articles:
.PARAMETER DeleteKey
This is a dynamic parameter made available by the Certificate provider. The Certificate provider and this parameter are only available on Windows platforms.
#>
function Remove-Item { param([String[]]$LiteralPath, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$Recurse, [switch]$Force, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [switch]$DeleteKey) }

<#
.SYNOPSIS
Deletes the specified items.

`Remove-Item [-Path] <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Recurse] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies a path of the items being removed. Wildcard characters are permitted.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Recurse
Indicates that this cmdlet deletes the items in the specified locations and in all child items of the locations.
.PARAMETER Force
Forces the cmdlet to remove items that can't otherwise be changed, such as hidden or read-only files or read-only aliases or variables. The cmdlet can't remove constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet. For more information, see the following articles:
#>
function Remove-Item { param([string[]]$Path, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Recurse, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes the specified items.

`Remove-Item -LiteralPath <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Recurse] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Recurse
Indicates that this cmdlet deletes the items in the specified locations and in all child items of the locations.
.PARAMETER Force
Forces the cmdlet to remove items that can't otherwise be changed, such as hidden or read-only files or read-only aliases or variables. The cmdlet can't remove constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet. For more information, see the following articles:
#>
function Remove-Item { param([string[]]$LiteralPath, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Recurse, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes the property and its value from an item.

`Remove-ItemProperty [-Path] <String[]> [-Name] <String[]> [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-InformationAction <ActionPreference>] [-InformationVariable <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the item whose properties are being removed. Wildcard characters are permitted.
.PARAMETER Name
Specifies the names of the properties to remove. Wildcard characters are permitted.
.PARAMETER Force
Forces the cmdlet to remove a property of an object that cannot otherwise be accessed by the user. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-ItemProperty { param([String[]]$Path, [String[]]$Name, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [ActionPreference]$InformationAction, [String]$InformationVariable, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes the property and its value from an item.

`Remove-ItemProperty -LiteralPath <String[]> [-Name] <String[]> [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies the names of the properties to remove. Wildcard characters are permitted.
.PARAMETER Force
Forces the cmdlet to remove a property of an object that cannot otherwise be accessed by the user. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-ItemProperty { param([String[]]$LiteralPath, [String[]]$Name, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes temporary PowerShell drives and disconnects mapped network drives.

`Remove-PSDrive [-Name] <String[]> [-PSProvider <String[]>] [-Scope <String>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the names of the drives to remove. Do not type a colon (:) after the drive name.
.PARAMETER PSProvider
Specifies an array of PSProvider objects. This cmdlet removes and disconnects all of the drives associated with the specified PowerShell provider.
.PARAMETER Scope
Specifies a scope for the drive. The acceptable values for this parameter are: Global, Local, and Script, or a number relative to the current scope. Scopes number 0 through the number of scopes. The current scope number is 0 and its parent is 1. For more information, see about_Scopes.
.PARAMETER Force
Removes the current PowerShell drive.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSDrive { param([String[]]$Name, [String[]]$PSProvider, [String]$Scope, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes temporary PowerShell drives and disconnects mapped network drives.

`Remove-PSDrive [-LiteralName] <String[]> [-PSProvider <String[]>] [-Scope <String>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralName
Specifies the name of the drive.
.PARAMETER PSProvider
Specifies an array of PSProvider objects. This cmdlet removes and disconnects all of the drives associated with the specified PowerShell provider.
.PARAMETER Scope
Specifies a scope for the drive. The acceptable values for this parameter are: Global, Local, and Script, or a number relative to the current scope. Scopes number 0 through the number of scopes. The current scope number is 0 and its parent is 1. For more information, see about_Scopes.
.PARAMETER Force
Removes the current PowerShell drive.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSDrive { param([String[]]$LiteralName, [String[]]$PSProvider, [String]$Scope, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes a Windows service.

`Remove-Service [-Name] <String> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the service names of the services to remove. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-Service { param([String]$Name, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes a Windows service.

`Remove-Service [-InputObject <ServiceController>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies ServiceController objects that represent the services to remove. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-Service { param([ServiceController]$InputObject, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Renames a computer.

`Rename-Computer [-ComputerName <String>] [-PassThru] [-DomainCredential <PSCredential>] [-LocalCredential <PSCredential>] [-NewName] <String> [-Force] [-Restart] [-WsmanAuthentication <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Renames the specified remote computer. The default is the local computer.
.PARAMETER PassThru
Returns the results of the command. Otherwise, this cmdlet does not generate any output.
.PARAMETER DomainCredential
Specifies a user account that has permission to connect to the domain. Explicit credentials are required to rename a computer that is joined to a domain.
.PARAMETER LocalCredential
Specifies a user account that has permission to connect to the computer specified by the ComputerName parameter. The default is the current user.
.PARAMETER NewName
Specifies a new name for the computer. This parameter is required.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER Restart
Indicates that this cmdlet restarts the computer that was renamed. A restart is often required to make the change effective.
.PARAMETER WsmanAuthentication
Specifies the mechanism that is used to authenticate the user credentials when this cmdlet uses the WSMan protocol. The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Rename-Computer { param([String]$ComputerName, [switch]$PassThru, [PSCredential]$DomainCredential, [PSCredential]$LocalCredential, [String]$NewName, [switch]$Force, [switch]$Restart, [String]$WsmanAuthentication, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Renames an item in a PowerShell provider namespace.

`Rename-Item [-Path] <String> [-NewName] <String> [-Force] [-PassThru] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the item to rename.
.PARAMETER NewName
Specifies the new name of the item. Enter only a name, not a path and name. If you enter a path that differs from the path that is specified in the Path parameter, Rename-Item generates an error. To rename and move an item, use Move-Item.
.PARAMETER Force
Forces the cmdlet to rename items that can't otherwise be changed, such as hidden or read-only files or read-only aliases or variables. The cmdlet can't change constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER PassThru
Returns an object that represents the item to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Rename-Item { param([String]$Path, [String]$NewName, [switch]$Force, [switch]$PassThru, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Renames an item in a PowerShell provider namespace.

`Rename-Item -LiteralPath <String> [-NewName] <String> [-Force] [-PassThru] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER NewName
Specifies the new name of the item. Enter only a name, not a path and name. If you enter a path that differs from the path that is specified in the Path parameter, Rename-Item generates an error. To rename and move an item, use Move-Item.
.PARAMETER Force
Forces the cmdlet to rename items that can't otherwise be changed, such as hidden or read-only files or read-only aliases or variables. The cmdlet can't change constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER PassThru
Returns an object that represents the item to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Rename-Item { param([String]$LiteralPath, [String]$NewName, [switch]$Force, [switch]$PassThru, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Renames a property of an item.

`Rename-ItemProperty [-Path] <String> [-Name] <String> [-NewName] <String> [-PassThru] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies a path to the item. Wildcard characters are permitted.
.PARAMETER Name
Specifies the current name of the property to rename.
.PARAMETER NewName
Specifies the new name for the property.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to rename a property of an object that cannot otherwise be accessed by the user. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Rename-ItemProperty { param([String]$Path, [String]$Name, [String]$NewName, [switch]$PassThru, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Renames a property of an item.

`Rename-ItemProperty -LiteralPath <String> [-Name] <String> [-NewName] <String> [-PassThru] [-Force] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to the item. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Name
Specifies the current name of the property to rename.
.PARAMETER NewName
Specifies the new name for the property.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to rename a property of an object that cannot otherwise be accessed by the user. Implementation varies from provider to provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Rename-ItemProperty { param([String]$LiteralPath, [String]$Name, [String]$NewName, [switch]$PassThru, [switch]$Force, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Resolves the wildcard characters in a path, and displays the path contents.

`Resolve-Path [-Path] <string[]> [-Relative] [-RelativeBasePath <string>] [-Credential <pscredential>] [-Force] [<CommonParameters>]`
.PARAMETER Path
Specifies the PowerShell path to resolve. This parameter is required. You can also pipe a path string to Resolve-Path. Wildcard characters are permitted.
.PARAMETER Relative
Indicates that this cmdlet returns a relative path.
.PARAMETER RelativeBasePath
Specifies a path to resolve the relative path from. When you use this parameter, the cmdlet returns the System.Management.Automation.PathInfo object for the resolved path.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER Force
Allows the cmdlet to get items that otherwise can't be accessed by the user, such as hidden or system files. The Force parameter doesn't override security restrictions. Implementation varies among providers. For more information, see about_Providers.
#>
function Resolve-Path { param([string[]]$Path, [switch]$Relative, [string]$RelativeBasePath, [pscredential]$Credential, [switch]$Force) }

<#
.SYNOPSIS
Resolves the wildcard characters in a path, and displays the path contents.

`Resolve-Path -LiteralPath <string[]> [-Relative] [-RelativeBasePath <string>] [-Credential <pscredential>] [-Force] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to be resolved. The value of the LiteralPath parameter is used exactly as typed. No characters are interpreted as wildcard characters. If the path includes escape characters, enclose it in single quotation marks ('). Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Relative
Indicates that this cmdlet returns a relative path.
.PARAMETER RelativeBasePath
Specifies a path to resolve the relative path from. When you use this parameter, the cmdlet returns the System.Management.Automation.PathInfo object for the resolved path.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER Force
Allows the cmdlet to get items that otherwise can't be accessed by the user, such as hidden or system files. The Force parameter doesn't override security restrictions. Implementation varies among providers. For more information, see about_Providers.
#>
function Resolve-Path { param([string[]]$LiteralPath, [switch]$Relative, [string]$RelativeBasePath, [pscredential]$Credential, [switch]$Force) }

<#
.SYNOPSIS
Restarts the operating system on local and remote computers.

`Restart-Computer [-WsmanAuthentication <String>] [[-ComputerName] <String[]>] [[-Credential]<PSCredential>] [-Force] [-Wait] [-Timeout <Int32>] [-For <WaitForServiceTypes>] [-Delay <Int16>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER WsmanAuthentication
Specifies the mechanism that is used to authenticate the user credentials. This parameter was introduced in Windows PowerShell 3.0.
.PARAMETER ComputerName
Specifies one computer name or a comma-separated array of computer names. Restart-Computer accepts ComputerName objects from the pipeline or variables.
.PARAMETER Credential
Specifies a user account that has permission to do this action. The default is the current user.
.PARAMETER Force
Forces an immediate restart of the computer.
.PARAMETER Wait
Restart-Computer suppresses the PowerShell prompt and blocks the pipeline until the computers have restarted. You can use this parameter in a script to restart computers and then continue to process when the restart is finished.
.PARAMETER Timeout
Specifies the duration of the wait, in seconds. When the timeout elapses, Restart-Computer returns to the command prompt, even if the computers aren't restarted.
.PARAMETER For
Specifies the behavior of PowerShell as it waits for the specified service or feature to become available after the computer restarts. This parameter is only valid with the Wait parameter.
.PARAMETER Delay
Specifies the frequency of queries, in seconds. PowerShell queries the service specified by the For parameter to determine whether the service is available after the computer is restarted.
.PARAMETER WhatIf
Shows what would happen if the Restart-Computer runs. The Restart-Computer cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running Restart-Computer.
#>
function Restart-Computer { param([String]$WsmanAuthentication, [String[]]$ComputerName, [PSCredential]$Credential, [switch]$Force, [switch]$Wait, [Int32]$Timeout, [WaitForServiceTypes]$For, [Int16]$Delay, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops and then starts one or more services.

`Restart-Service [-Force] [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER InputObject
Specifies ServiceController objects that represent the services to restart. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services that this cmdlet restarts. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Restart-Service { param([switch]$Force, [ServiceController[]]$InputObject, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops and then starts one or more services.

`Restart-Service [-Force] [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER Name
Specifies the service names of the services to restart.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services that this cmdlet restarts. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Restart-Service { param([switch]$Force, [String[]]$Name, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops and then starts one or more services.

`Restart-Service [-Force] [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER DisplayName
Specifies the display names of the services to restarted. Wildcard characters are permitted.
.PARAMETER Include
Specifies services that this cmdlet restarts. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Restart-Service { param([switch]$Force, [switch]$PassThru, [String[]]$DisplayName, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Resumes one or more suspended (paused) services.

`Resume-Service [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies ServiceController objects that represent the services to resumed. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services to resume. The value of this parameter qualifies Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Resume-Service { param([ServiceController[]]$InputObject, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Resumes one or more suspended (paused) services.

`Resume-Service [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the service names of the services to be resumed.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services to resume. The value of this parameter qualifies Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Resume-Service { param([String[]]$Name, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Resumes one or more suspended (paused) services.

`Resume-Service [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER DisplayName
Specifies the display names of the services to be resumed. Wildcard characters are permitted.
.PARAMETER Include
Specifies services to resume. The value of this parameter qualifies Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Resume-Service { param([switch]$PassThru, [String[]]$DisplayName, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sets the contents of the clipboard.

`Set-Clipboard [-Value] <string[]> [-Append] [-PassThru] [-AsOSC52] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Value
The string values to be added to the clipboard.
.PARAMETER Append
Indicates that the cmdlet should add to the clipboard instead of replacing it. By default, the cmdlet clears the current content from the clipboard and sets it to the new content. When this parameter is specified, the cmdlet appends the new content after a newline to the current content.
.PARAMETER PassThru
Returns an object representing the item with which you're working. By default, this cmdlet does not generate any output.
.PARAMETER AsOSC52
When connected to a remote session over SSH, Set-Clipboard sets the clipboard of the remote machine, not the local host. When you use this parameter, Set-Clipboard uses the OSC52 ANSI escape sequence to set the clipboard of the local machine.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Clipboard { param([string[]]$Value, [switch]$Append, [switch]$PassThru, [switch]$AsOSC52, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Writes new content or replaces existing content in a file.

`Set-Content [-Path] <string[]> [-Value] <Object[]> [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-NoNewline] [-Encoding <Encoding>] [-AsByteStream] [-Stream <string>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the item that receives the content. Wildcard characters are permitted.
.PARAMETER Value
Specifies the new content for the item.
.PARAMETER PassThru
Returns an object that represents the content. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Forces the cmdlet to set the contents of a file, even if the file is read-only. Implementation varies from provider to provider. For more information, see about_Providers. The Force parameter does not override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER NoNewline
This is a dynamic parameter made available by the FileSystem provider. For more information, see about_FileSystem_Provider.
.PARAMETER Encoding
This is a dynamic parameter made available by the FileSystem provider. For more information, see about_FileSystem_Provider.
.PARAMETER AsByteStream
This is a dynamic parameter made available by the FileSystem provider. For more information, see about_FileSystem_Provider.
.PARAMETER Stream
This is a dynamic parameter made available by the FileSystem provider. This Parameter is only available on Windows. For more information, see about_FileSystem_Provider.
#>
function Set-Content { param([string[]]$Path, [Object[]]$Value, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [switch]$NoNewline, [Encoding]$Encoding, [switch]$AsByteStream, [string]$Stream) }

<#
.SYNOPSIS
Writes new content or replaces existing content in a file.

`Set-Content [-Value] <Object[]> -LiteralPath <string[]> [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-NoNewline] [-Encoding <Encoding>] [-AsByteStream] [-Stream <string>] [<CommonParameters>]`
.PARAMETER Value
Specifies the new content for the item.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER PassThru
Returns an object that represents the content. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Forces the cmdlet to set the contents of a file, even if the file is read-only. Implementation varies from provider to provider. For more information, see about_Providers. The Force parameter does not override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER NoNewline
This is a dynamic parameter made available by the FileSystem provider. For more information, see about_FileSystem_Provider.
.PARAMETER Encoding
This is a dynamic parameter made available by the FileSystem provider. For more information, see about_FileSystem_Provider.
.PARAMETER AsByteStream
This is a dynamic parameter made available by the FileSystem provider. For more information, see about_FileSystem_Provider.
.PARAMETER Stream
This is a dynamic parameter made available by the FileSystem provider. This Parameter is only available on Windows. For more information, see about_FileSystem_Provider.
#>
function Set-Content { param([Object[]]$Value, [string[]]$LiteralPath, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [switch]$NoNewline, [Encoding]$Encoding, [switch]$AsByteStream, [string]$Stream) }

<#
.SYNOPSIS
Writes new content or replaces existing content in a file.

`Set-Content [-Path] <string[]> [-Value] <Object[]> [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the item that receives the content. Wildcard characters are permitted.
.PARAMETER Value
Specifies the new content for the item.
.PARAMETER PassThru
Returns an object that represents the content. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Forces the cmdlet to set the contents of a file, even if the file is read-only. Implementation varies from provider to provider. For more information, see about_Providers. The Force parameter does not override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Content { param([string[]]$Path, [Object[]]$Value, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Writes new content or replaces existing content in a file.

`Set-Content [-Value] <Object[]> -LiteralPath <string[]> [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Force] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Value
Specifies the new content for the item.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER PassThru
Returns an object that represents the content. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Force
Forces the cmdlet to set the contents of a file, even if the file is read-only. Implementation varies from provider to provider. For more information, see about_Providers. The Force parameter does not override security restrictions.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Content { param([Object[]]$Value, [string[]]$LiteralPath, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [switch]$Force, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the value of an item to the value specified in the command.

`Set-Item [-Path] <String[]> [[-Value] <Object>] [-Force] [-PassThru] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies a path of the location of the items. Wildcard characters are permitted.
.PARAMETER Value
Specifies a new value for the item.
.PARAMETER Force
Forces the cmdlet to set items that cannot otherwise be changed, such as read-only alias or variables. The cmdlet cannot change constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet cannot override security restrictions.
.PARAMETER PassThru
Passes an object that represents the item to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Item { param([String[]]$Path, [Object]$Value, [switch]$Force, [switch]$PassThru, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the value of an item to the value specified in the command.

`Set-Item -LiteralPath <String[]> [[-Value] <Object>] [-Force] [-PassThru] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-Credential <PSCredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Value
Specifies a new value for the item.
.PARAMETER Force
Forces the cmdlet to set items that cannot otherwise be changed, such as read-only alias or variables. The cmdlet cannot change constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet cannot override security restrictions.
.PARAMETER PassThru
Passes an object that represents the item to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Item { param([String[]]$LiteralPath, [Object]$Value, [switch]$Force, [switch]$PassThru, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [PSCredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the value of an item to the value specified in the command.

`Set-Item [-Path] <string[]> [[-Value] <Object>] [-Force] [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Options <ScopedItemOptions>] [<CommonParameters>]`
.PARAMETER Path
Specifies a path of the location of the items. Wildcard characters are permitted.
.PARAMETER Value
Specifies a new value for the item.
.PARAMETER Force
Forces the cmdlet to set items that cannot otherwise be changed, such as read-only alias or variables. The cmdlet cannot change constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet cannot override security restrictions.
.PARAMETER PassThru
Passes an object that represents the item to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Options
This is a dynamic parameter made available by the Alias and Function providers. For more information, see about_Alias_Provider and about_Function_Provider.
#>
function Set-Item { param([string[]]$Path, [Object]$Value, [switch]$Force, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [ScopedItemOptions]$Options) }

<#
.SYNOPSIS
Changes the value of an item to the value specified in the command.

`Set-Item [[-Value] <Object>] -LiteralPath <string[]> [-Force] [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Options <ScopedItemOptions>] [<CommonParameters>]`
.PARAMETER Value
Specifies a new value for the item.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Force
Forces the cmdlet to set items that cannot otherwise be changed, such as read-only alias or variables. The cmdlet cannot change constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet cannot override security restrictions.
.PARAMETER PassThru
Passes an object that represents the item to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Options
This is a dynamic parameter made available by the Alias and Function providers. For more information, see about_Alias_Provider and about_Function_Provider.
#>
function Set-Item { param([Object]$Value, [string[]]$LiteralPath, [switch]$Force, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [ScopedItemOptions]$Options) }

<#
.SYNOPSIS
Changes the value of an item to the value specified in the command.

`Set-Item [-Path] <string[]> [[-Value] <Object>] [-Force] [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Type <RegistryValueKind>] [<CommonParameters>]`
.PARAMETER Path
Specifies a path of the location of the items. Wildcard characters are permitted.
.PARAMETER Value
Specifies a new value for the item.
.PARAMETER Force
Forces the cmdlet to set items that cannot otherwise be changed, such as read-only alias or variables. The cmdlet cannot change constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet cannot override security restrictions.
.PARAMETER PassThru
Passes an object that represents the item to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Type
This is a dynamic parameter made available by the Registry provider. The Registry provider and this parameter are only available on Windows.
#>
function Set-Item { param([string[]]$Path, [Object]$Value, [switch]$Force, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [RegistryValueKind]$Type) }

<#
.SYNOPSIS
Changes the value of an item to the value specified in the command.

`Set-Item [[-Value] <Object>] -LiteralPath <string[]> [-Force] [-PassThru] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Type <RegistryValueKind>] [<CommonParameters>]`
.PARAMETER Value
Specifies a new value for the item.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Force
Forces the cmdlet to set items that cannot otherwise be changed, such as read-only alias or variables. The cmdlet cannot change constant aliases or variables. Implementation varies from provider to provider. For more information, see about_Providers. Even using the Force parameter, the cmdlet cannot override security restrictions.
.PARAMETER PassThru
Passes an object that represents the item to the pipeline. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Type
This is a dynamic parameter made available by the Registry provider. The Registry provider and this parameter are only available on Windows.
#>
function Set-Item { param([Object]$Value, [string[]]$LiteralPath, [switch]$Force, [switch]$PassThru, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [RegistryValueKind]$Type) }

<#
.SYNOPSIS
Creates or changes the value of a property of an item.

`Set-ItemProperty [-Path] <string[]> [-Name] <string> [-Value] <Object> [-PassThru] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the items with the property to modify. Wildcard characters are permitted.
.PARAMETER Name
Specifies the name of the property.
.PARAMETER Value
Specifies the value of the property.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to set a property on items that cannot otherwise be accessed by the user. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-ItemProperty { param([string[]]$Path, [string]$Name, [Object]$Value, [switch]$PassThru, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates or changes the value of a property of an item.

`Set-ItemProperty [-Path] <string[]> -InputObject <psobject> [-PassThru] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the items with the property to modify. Wildcard characters are permitted.
.PARAMETER InputObject
Specifies the object that has the properties that this cmdlet changes. Enter a variable that contains the object or a command that gets the object.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to set a property on items that cannot otherwise be accessed by the user. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-ItemProperty { param([string[]]$Path, [psobject]$InputObject, [switch]$PassThru, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates or changes the value of a property of an item.

`Set-ItemProperty [-Name] <string> [-Value] <Object> -LiteralPath <string[]> [-PassThru] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the property.
.PARAMETER Value
Specifies the value of the property.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to set a property on items that cannot otherwise be accessed by the user. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-ItemProperty { param([string]$Name, [Object]$Value, [string[]]$LiteralPath, [switch]$PassThru, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates or changes the value of a property of an item.

`Set-ItemProperty -LiteralPath <string[]> -InputObject <psobject> [-PassThru] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER InputObject
Specifies the object that has the properties that this cmdlet changes. Enter a variable that contains the object or a command that gets the object.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to set a property on items that cannot otherwise be accessed by the user. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-ItemProperty { param([string[]]$LiteralPath, [psobject]$InputObject, [switch]$PassThru, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates or changes the value of a property of an item.

`Set-ItemProperty [-Path] <string[]> [-Name] <string> [-Value] <Object> [-PassThru] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Type <RegistryValueKind>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the items with the property to modify. Wildcard characters are permitted.
.PARAMETER Name
Specifies the name of the property.
.PARAMETER Value
Specifies the value of the property.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to set a property on items that cannot otherwise be accessed by the user. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Type
This is a dynamic parameter made available by the Registry provider. The Registry provider and this parameter are only available on Windows.
#>
function Set-ItemProperty { param([string[]]$Path, [string]$Name, [Object]$Value, [switch]$PassThru, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [RegistryValueKind]$Type) }

<#
.SYNOPSIS
Creates or changes the value of a property of an item.

`Set-ItemProperty [-Path] <string[]> -InputObject <psobject> [-PassThru] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Type <RegistryValueKind>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path of the items with the property to modify. Wildcard characters are permitted.
.PARAMETER InputObject
Specifies the object that has the properties that this cmdlet changes. Enter a variable that contains the object or a command that gets the object.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to set a property on items that cannot otherwise be accessed by the user. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Type
This is a dynamic parameter made available by the Registry provider. The Registry provider and this parameter are only available on Windows.
#>
function Set-ItemProperty { param([string[]]$Path, [psobject]$InputObject, [switch]$PassThru, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [RegistryValueKind]$Type) }

<#
.SYNOPSIS
Creates or changes the value of a property of an item.

`Set-ItemProperty [-Name] <string> [-Value] <Object> -LiteralPath <string[]> [-PassThru] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Type <RegistryValueKind>] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the property.
.PARAMETER Value
Specifies the value of the property.
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to set a property on items that cannot otherwise be accessed by the user. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Type
This is a dynamic parameter made available by the Registry provider. The Registry provider and this parameter are only available on Windows.
#>
function Set-ItemProperty { param([string]$Name, [Object]$Value, [string[]]$LiteralPath, [switch]$PassThru, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [RegistryValueKind]$Type) }

<#
.SYNOPSIS
Creates or changes the value of a property of an item.

`Set-ItemProperty -LiteralPath <string[]> -InputObject <psobject> [-PassThru] [-Force] [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-Credential <pscredential>] [-WhatIf] [-Confirm] [-Type <RegistryValueKind>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to one or more locations. The value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER InputObject
Specifies the object that has the properties that this cmdlet changes. Enter a variable that contains the object or a command that gets the object.
.PARAMETER PassThru
Returns an object that represents the item property. By default, this cmdlet does not generate any output.
.PARAMETER Force
Forces the cmdlet to set a property on items that cannot otherwise be accessed by the user. Implementation varies by provider. For more information, see about_Providers.
.PARAMETER Filter
Specifies a filter to qualify the Path parameter. The FileSystem provider is the only installed PowerShell provider that supports the use of filters. You can find the syntax for the FileSystem filter language in about_Wildcards. Filters are more efficient than other parameters, because the provider applies them when the cmdlet gets the objects rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Specifies, as a string array, an item or items that this cmdlet includes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as "*.txt". Wildcard characters are permitted. The Include parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER Exclude
Specifies, as a string array, an item or items that this cmdlet excludes in the operation. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted. The Exclude parameter is effective only when the command includes the contents of an item, such as C:\Windows\*, where the wildcard character specifies the contents of the C:\Windows directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
.PARAMETER Type
This is a dynamic parameter made available by the Registry provider. The Registry provider and this parameter are only available on Windows.
#>
function Set-ItemProperty { param([string[]]$LiteralPath, [psobject]$InputObject, [switch]$PassThru, [switch]$Force, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [pscredential]$Credential, [switch]$WhatIf, [switch]$Confirm, [RegistryValueKind]$Type) }

<#
.SYNOPSIS
Sets the current working location to a specified location.

`Set-Location [[-Path] <String>] [-PassThru] [<CommonParameters>]`
.PARAMETER Path
Specify the path of a new working location. If no path is provided, Set-Location defaults to the current user's home directory. When wildcards are used, the cmdlet chooses the container (directory, registry key, certificate store) that matches the wildcard pattern. If the wildcard pattern matches more than one container, the cmdlet returns an error.
.PARAMETER PassThru
Returns a PathInfo object that represents the location. By default, this cmdlet does not generate any output.
#>
function Set-Location { param([String]$Path, [switch]$PassThru) }

<#
.SYNOPSIS
Sets the current working location to a specified location.

`Set-Location -LiteralPath <String> [-PassThru] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path of the location. The value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcard characters. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER PassThru
Returns a PathInfo object that represents the location. By default, this cmdlet does not generate any output.
#>
function Set-Location { param([String]$LiteralPath, [switch]$PassThru) }

<#
.SYNOPSIS
Sets the current working location to a specified location.

`Set-Location [-PassThru] [-StackName <String>] [<CommonParameters>]`
.PARAMETER PassThru
Returns a PathInfo object that represents the location. By default, this cmdlet does not generate any output.
.PARAMETER StackName
Specifies an existing location stack name that this cmdlet makes the current location stack. Enter a location stack name. To indicate the unnamed default location stack, type $null or an empty string ("").
#>
function Set-Location { param([switch]$PassThru, [String]$StackName) }

<#
.SYNOPSIS
Starts, stops, and suspends a service, and changes its properties.

`Set-Service [-Name] <String> [-DisplayName <String>] [-Credential <PSCredential>] [-Description <String>] [-StartupType <ServiceStartupType>] [-Status <String>] [-SecurityDescriptorSddl <String>] [-Force] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the service name of the service to be changed. Wildcard characters aren't permitted. You can use the pipeline to send a service name to Set-Service.
.PARAMETER DisplayName
Specifies a new display name for the service.
.PARAMETER Credential
Specifies the account used by the service as the Service Logon Account.
.PARAMETER Description
Specifies a new description for the service.
.PARAMETER StartupType
Specifies the start mode of the service.
.PARAMETER Status
Specifies the status for the service.
.PARAMETER SecurityDescriptorSddl
Specifies the SecurityDescriptor for the service in Sddl format. The account calling Set-Service with this parameter must have the WRITE_DAC and WRITE_OWNER permissions. For more information, see Service security and access rights.
.PARAMETER Force
Specifies the Stop mode of the service. This parameter only works when -Status Stopped is used. If enabled, Set-Service stops the dependent services before the target service is stopped. By default, exceptions are raised when other running services depend on the target service.
.PARAMETER PassThru
Returns a ServiceController object that represents the services that were changed. By default, Set-Service doesn't generate any output.
.PARAMETER WhatIf
Shows what would happen if Set-Service runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running Set-Service.
#>
function Set-Service { param([String]$Name, [String]$DisplayName, [PSCredential]$Credential, [String]$Description, [ServiceStartupType]$StartupType, [String]$Status, [String]$SecurityDescriptorSddl, [switch]$Force, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Starts, stops, and suspends a service, and changes its properties.

`Set-Service [-InputObject] <ServiceController> [-DisplayName <String>] [-Credential <PSCredential>] [-Description <String>] [-StartupType <ServiceStartupType>] [-SecurityDescriptorSddl <String>] [-Status <String>] [-Force] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies a ServiceController object that represents the service to change. Enter a variable that contains the object, or type a command or expression that gets the object, such as a Get-Service command. You can use the pipeline to send a service object to Set-Service.
.PARAMETER DisplayName
Specifies a new display name for the service.
.PARAMETER Credential
Specifies the account used by the service as the Service Logon Account.
.PARAMETER Description
Specifies a new description for the service.
.PARAMETER StartupType
Specifies the start mode of the service.
.PARAMETER SecurityDescriptorSddl
Specifies the SecurityDescriptor for the service in Sddl format. The account calling Set-Service with this parameter must have the WRITE_DAC and WRITE_OWNER permissions. For more information, see Service security and access rights.
.PARAMETER Status
Specifies the status for the service.
.PARAMETER Force
Specifies the Stop mode of the service. This parameter only works when -Status Stopped is used. If enabled, Set-Service stops the dependent services before the target service is stopped. By default, exceptions are raised when other running services depend on the target service.
.PARAMETER PassThru
Returns a ServiceController object that represents the services that were changed. By default, Set-Service doesn't generate any output.
.PARAMETER WhatIf
Shows what would happen if Set-Service runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running Set-Service.
#>
function Set-Service { param([ServiceController]$InputObject, [String]$DisplayName, [PSCredential]$Credential, [String]$Description, [ServiceStartupType]$StartupType, [String]$SecurityDescriptorSddl, [String]$Status, [switch]$Force, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sets the system time zone to a specified time zone.

`Set-TimeZone [-Name] <String> [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the time zone that this cmdlet sets. A full list of Time Zone names can be obtained by running the following command: Get-TimeZone -ListAvailable.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-TimeZone { param([String]$Name, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sets the system time zone to a specified time zone.

`Set-TimeZone -Id <String> [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the ID of the time zone that this cmdlet sets.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-TimeZone { param([String]$Id, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sets the system time zone to a specified time zone.

`Set-TimeZone [-InputObject] <TimeZoneInfo> [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies a TimeZoneInfo object to use as input.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-TimeZone { param([TimeZoneInfo]$InputObject, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Returns the specified part of a path.

`Split-Path [-Path] <String[]> [-Parent] [-Resolve] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to be split. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks. You can also pipe a path to this cmdlet.
.PARAMETER Parent
Split-Path returns only the parent container portion of the path string supplied. If the Path string doesn't contain a parent container, Split-Path returns an empty string.
.PARAMETER Resolve
Indicates that this cmdlet displays the items that are referenced by the resulting split path instead of displaying the path elements.
#>
function Split-Path { param([String[]]$Path, [switch]$Parent, [switch]$Resolve, [PSCredential]$Credential) }

<#
.SYNOPSIS
Returns the specified part of a path.

`Split-Path [-Path] <String[]> -Leaf [-Resolve] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to be split. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks. You can also pipe a path to this cmdlet.
.PARAMETER Leaf
When using the Leaf parameter, Split-Path returns only the last item in the path string supplied, regardless whether that item is a file or a directory.
.PARAMETER Resolve
Indicates that this cmdlet displays the items that are referenced by the resulting split path instead of displaying the path elements.
#>
function Split-Path { param([String[]]$Path, [switch]$Leaf, [switch]$Resolve, [PSCredential]$Credential) }

<#
.SYNOPSIS
Returns the specified part of a path.

`Split-Path [-Path] <String[]> -LeafBase [-Resolve] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to be split. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks. You can also pipe a path to this cmdlet.
.PARAMETER LeafBase
Indicates that this cmdlet returns only base name of the leaf. For example, in the path C:\Test\Logs\Pass1.log, it returns only Pass1.
.PARAMETER Resolve
Indicates that this cmdlet displays the items that are referenced by the resulting split path instead of displaying the path elements.
#>
function Split-Path { param([String[]]$Path, [switch]$LeafBase, [switch]$Resolve, [PSCredential]$Credential) }

<#
.SYNOPSIS
Returns the specified part of a path.

`Split-Path [-Path] <String[]> -Extension [-Resolve] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to be split. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks. You can also pipe a path to this cmdlet.
.PARAMETER Extension
Indicates that this cmdlet returns only the extension of the leaf. For example, in the path C:\Test\Logs\Pass1.log, it returns only .log.
.PARAMETER Resolve
Indicates that this cmdlet displays the items that are referenced by the resulting split path instead of displaying the path elements.
#>
function Split-Path { param([String[]]$Path, [switch]$Extension, [switch]$Resolve, [PSCredential]$Credential) }

<#
.SYNOPSIS
Returns the specified part of a path.

`Split-Path [-Path] <String[]> -Qualifier [-Resolve] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to be split. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks. You can also pipe a path to this cmdlet.
.PARAMETER Qualifier
Indicates that this cmdlet returns only the qualifier of the specified path. For the FileSystem or Registry providers, the qualifier is the drive of the provider path, such as C: or HKCU:.
.PARAMETER Resolve
Indicates that this cmdlet displays the items that are referenced by the resulting split path instead of displaying the path elements.
#>
function Split-Path { param([String[]]$Path, [switch]$Qualifier, [switch]$Resolve, [PSCredential]$Credential) }

<#
.SYNOPSIS
Returns the specified part of a path.

`Split-Path [-Path] <String[]> -NoQualifier [-Resolve] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to be split. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks. You can also pipe a path to this cmdlet.
.PARAMETER NoQualifier
Indicates that this cmdlet returns the path without the qualifier. For the FileSystem or registry providers, the qualifier is the drive of the provider path, such as C: or HKCU:. For example, in the path C:\Test\Logs\Pass1.log, it returns only \Test\Logs\Pass1.log.
.PARAMETER Resolve
Indicates that this cmdlet displays the items that are referenced by the resulting split path instead of displaying the path elements.
#>
function Split-Path { param([String[]]$Path, [switch]$NoQualifier, [switch]$Resolve, [PSCredential]$Credential) }

<#
.SYNOPSIS
Returns the specified part of a path.

`Split-Path [-Path] <String[]> [-Resolve] -IsAbsolute [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies the paths to be split. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks. You can also pipe a path to this cmdlet.
.PARAMETER Resolve
Indicates that this cmdlet displays the items that are referenced by the resulting split path instead of displaying the path elements.
.PARAMETER IsAbsolute
Indicates that this cmdlet returns $true if the path is absolute and $false if it's relative. On Windows, an absolute path string must start with a provider drive specifier, like C: or HKCU:. A relative path starts with a dot (.) or a dot-dot (..).
#>
function Split-Path { param([String[]]$Path, [switch]$Resolve, [switch]$IsAbsolute, [PSCredential]$Credential) }

<#
.SYNOPSIS
Returns the specified part of a path.

`Split-Path -LiteralPath <String[]> [-Resolve] [-Credential <PSCredential>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the paths to be split. Unlike Path, the value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcard characters. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Resolve
Indicates that this cmdlet displays the items that are referenced by the resulting split path instead of displaying the path elements.
#>
function Split-Path { param([String[]]$LiteralPath, [switch]$Resolve, [PSCredential]$Credential) }

<#
.SYNOPSIS
Starts one or more processes on the local computer.

`Start-Process [-FilePath] <string> [[-ArgumentList] <string[]>] [-Credential <pscredential>] [-WorkingDirectory <string>] [-LoadUserProfile] [-NoNewWindow] [-PassThru] [-RedirectStandardError <string>] [-RedirectStandardInput <string>] [-RedirectStandardOutput <string>] [-WindowStyle <ProcessWindowStyle>] [-Wait] [-UseNewEnvironment] [-Environment <hashtable>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER FilePath
Specifies the optional path and filename of the program that runs in the process. Enter the name of an executable file or of a document, such as a .txt or .doc file, that's associated with a program on the computer. This parameter is required.
.PARAMETER ArgumentList
Specifies parameters or parameter values to use when this cmdlet starts the process. Arguments can be accepted as a single string with the arguments separated by spaces, or as an array of strings separated by commas. The cmdlet joins the array into a single string with each element of the array separated by a single space.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. By default, the cmdlet uses the credentials of the current user.
.PARAMETER WorkingDirectory
Specifies the location that the new process should start in.
.PARAMETER LoadUserProfile
Indicates that this cmdlet loads the Windows user profile stored in the HKEY_USERS registry key for the current user. The parameter doesn't apply to non-Windows systems.
.PARAMETER NoNewWindow
Start the new process in the current console window. By default on Windows, PowerShell opens a new window. On non-Windows systems, you never get a new window.
.PARAMETER PassThru
Returns a process object for each process that the cmdlet started. By default, this cmdlet doesn't generate any output.
.PARAMETER RedirectStandardError
Specifies a file. This cmdlet sends any errors generated by the process to a file that you specify. Enter the path and filename. By default, the errors are displayed in the console.
.PARAMETER RedirectStandardInput
Specifies a file. This cmdlet reads input from the specified file. Enter the path and filename of the input file. By default, the process gets its input from the keyboard.
.PARAMETER RedirectStandardOutput
Specifies a file. This cmdlet sends the output generated by the process to a file that you specify. Enter the path and filename. By default, the output is displayed in the console.
.PARAMETER WindowStyle
Specifies the state of the window that's used for the new process. The default value is Normal. The acceptable values for this parameter are:
.PARAMETER Wait
Indicates that this cmdlet waits for the specified process and its descendants to complete before accepting more input. This parameter suppresses the command prompt or retains the window until the processes finish.
.PARAMETER UseNewEnvironment
Indicates that this cmdlet uses new environment variables specified for the process. By default, the started process runs with the environment variables inherited from the parent process.
.PARAMETER Environment
Specifies one or more environment variables to override for the process as a hash table. Specify the name of an environment variable as a key in the hash table and the desired value. To unset an environment variable, specify its value as $null.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Start-Process { param([string]$FilePath, [string[]]$ArgumentList, [pscredential]$Credential, [string]$WorkingDirectory, [switch]$LoadUserProfile, [switch]$NoNewWindow, [switch]$PassThru, [string]$RedirectStandardError, [string]$RedirectStandardInput, [string]$RedirectStandardOutput, [ProcessWindowStyle]$WindowStyle, [switch]$Wait, [switch]$UseNewEnvironment, [hashtable]$Environment, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Starts one or more processes on the local computer.

`Start-Process [-FilePath] <string> [[-ArgumentList] <string[]>] [-WorkingDirectory <string>] [-PassThru] [-Verb <string>] [-WindowStyle <ProcessWindowStyle>] [-Wait] [-Environment <hashtable>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER FilePath
Specifies the optional path and filename of the program that runs in the process. Enter the name of an executable file or of a document, such as a .txt or .doc file, that's associated with a program on the computer. This parameter is required.
.PARAMETER ArgumentList
Specifies parameters or parameter values to use when this cmdlet starts the process. Arguments can be accepted as a single string with the arguments separated by spaces, or as an array of strings separated by commas. The cmdlet joins the array into a single string with each element of the array separated by a single space.
.PARAMETER WorkingDirectory
Specifies the location that the new process should start in.
.PARAMETER PassThru
Returns a process object for each process that the cmdlet started. By default, this cmdlet doesn't generate any output.
.PARAMETER Verb
Specifies a verb to use when this cmdlet starts the process. The verbs that are available are determined by the filename extension of the file that runs in the process.
.PARAMETER WindowStyle
Specifies the state of the window that's used for the new process. The default value is Normal. The acceptable values for this parameter are:
.PARAMETER Wait
Indicates that this cmdlet waits for the specified process and its descendants to complete before accepting more input. This parameter suppresses the command prompt or retains the window until the processes finish.
.PARAMETER Environment
Specifies one or more environment variables to override for the process as a hash table. Specify the name of an environment variable as a key in the hash table and the desired value. To unset an environment variable, specify its value as $null.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Start-Process { param([string]$FilePath, [string[]]$ArgumentList, [string]$WorkingDirectory, [switch]$PassThru, [string]$Verb, [ProcessWindowStyle]$WindowStyle, [switch]$Wait, [hashtable]$Environment, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Starts one or more stopped services.

`Start-Service [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies ServiceController objects representing the services to be started. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services that this cmdlet starts. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Start-Service { param([ServiceController[]]$InputObject, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Starts one or more stopped services.

`Start-Service [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the service names for the service to be started.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services that this cmdlet starts. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Start-Service { param([String[]]$Name, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Starts one or more stopped services.

`Start-Service [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER DisplayName
Specifies the display names of the services to start. Wildcard characters are permitted.
.PARAMETER Include
Specifies services that this cmdlet starts. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Start-Service { param([switch]$PassThru, [String[]]$DisplayName, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops (shuts down) local and remote computers.

`Stop-Computer [-WsmanAuthentication <String>] [[-ComputerName] <String[]>] [[-Credential] <PSCredential>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER WsmanAuthentication
Specifies the mechanism that is used to authenticate the user credentials when this cmdlet uses the WSMan protocol. The default value is Default.
.PARAMETER ComputerName
Specifies the computers to stop. The default is the local computer.
.PARAMETER Credential
Specifies a user account that has permission to do this action. The default is the current user.
.PARAMETER Force
Forces an immediate shut down of the computer.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Computer { param([String]$WsmanAuthentication, [String[]]$ComputerName, [PSCredential]$Credential, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops one or more running processes.

`Stop-Process [-Id] <Int32[]> [-PassThru] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the process IDs of the processes to stop. To specify multiple IDs, use commas to separate the IDs. To find the PID of a process, type Get-Process.
.PARAMETER PassThru
Returns an object that represents the process. By default, this cmdlet does not generate any output.
.PARAMETER Force
Stops the specified processes without prompting for confirmation. By default, Stop-Process prompts for confirmation before stopping any process that is not owned by the current user.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Process { param([Int32[]]$Id, [switch]$PassThru, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops one or more running processes.

`Stop-Process -Name <String[]> [-PassThru] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the process names of the processes to stop. You can type multiple process names, separated by commas, or use wildcard characters.
.PARAMETER PassThru
Returns an object that represents the process. By default, this cmdlet does not generate any output.
.PARAMETER Force
Stops the specified processes without prompting for confirmation. By default, Stop-Process prompts for confirmation before stopping any process that is not owned by the current user.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Process { param([String[]]$Name, [switch]$PassThru, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops one or more running processes.

`Stop-Process [-InputObject] <Process[]> [-PassThru] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the process objects to stop. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER PassThru
Returns an object that represents the process. By default, this cmdlet does not generate any output.
.PARAMETER Force
Stops the specified processes without prompting for confirmation. By default, Stop-Process prompts for confirmation before stopping any process that is not owned by the current user.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Process { param([Process[]]$InputObject, [switch]$PassThru, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops one or more running services.

`Stop-Service [-Force] [-NoWait] [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Forces the cmdlet to stop a service even if that service has dependent services.
.PARAMETER NoWait
Indicates that this cmdlet uses the no wait option.
.PARAMETER InputObject
Specifies ServiceController objects that represent the services to stop. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services that this cmdlet stops. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Service { param([switch]$Force, [switch]$NoWait, [ServiceController[]]$InputObject, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops one or more running services.

`Stop-Service [-Force] [-NoWait] [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Forces the cmdlet to stop a service even if that service has dependent services.
.PARAMETER NoWait
Indicates that this cmdlet uses the no wait option.
.PARAMETER Name
Specifies the service names of the services to stop. Wildcard characters are permitted.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services that this cmdlet stops. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Service { param([switch]$Force, [switch]$NoWait, [String[]]$Name, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops one or more running services.

`Stop-Service [-Force] [-NoWait] [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Forces the cmdlet to stop a service even if that service has dependent services.
.PARAMETER NoWait
Indicates that this cmdlet uses the no wait option.
.PARAMETER PassThru
Returns an object that represents the service. By default, this cmdlet does not generate any output.
.PARAMETER DisplayName
Specifies the display names of the services to stop. Wildcard characters are permitted.
.PARAMETER Include
Specifies services that this cmdlet stops. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services that this cmdlet omits. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as s*. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Service { param([switch]$Force, [switch]$NoWait, [switch]$PassThru, [String[]]$DisplayName, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Suspends (pauses) one or more running services.

`Suspend-Service [-InputObject] <ServiceController[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies ServiceController objects that represent the services to suspend. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services to suspend. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services to omit from the specified services. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Suspend-Service { param([ServiceController[]]$InputObject, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Suspends (pauses) one or more running services.

`Suspend-Service [-Name] <String[]> [-PassThru] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the service names of the services to suspend. Wildcard characters are permitted.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Include
Specifies services to suspend. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services to omit from the specified services. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Suspend-Service { param([String[]]$Name, [switch]$PassThru, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Suspends (pauses) one or more running services.

`Suspend-Service [-PassThru] -DisplayName <String[]> [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER DisplayName
Specifies the display names of the services to be suspended. Wildcard characters are permitted.
.PARAMETER Include
Specifies services to suspend. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcard characters are permitted.
.PARAMETER Exclude
Specifies services to omit from the specified services. The value of this parameter qualifies the Name parameter. Enter a name element or pattern, such as "s*". Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Suspend-Service { param([switch]$PassThru, [String[]]$DisplayName, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sends ICMP echo request packets, or pings, to one or more computers.

`Test-Connection [-TargetName] <string[]> [-Ping] [-IPv4] [-IPv6] [-ResolveDestination] [-Source <string>] [-MaxHops <int>] [-Count <int>] [-Delay <int>] [-BufferSize <int>] [-DontFragment] [-Quiet] [-TimeoutSeconds <int>] [<CommonParameters>]`
.PARAMETER TargetName
Specifies the computer(s) to test. Type the computer names or type IP addresses in IPv4 or IPv6 format.
.PARAMETER Ping
Causes the cmdlet to do a ping test. This is the default mode for the Test-Connection cmdlet.
.PARAMETER IPv4
Forces the cmdlet to use the IPv4 protocol for the test.
.PARAMETER IPv6
Forces the cmdlet to use the IPv6 protocol for the test.
.PARAMETER ResolveDestination
Causes the cmdlet to attempt to resolve the DNS name of the target. When used in conjunction with the Traceroute parameter, the DNS names of all intermediate hosts will also be retrieved, if possible.
.PARAMETER Source
Specifies the names of the computers where the ping originates. Enter a comma-separated list of computer names. The default is the local computer.
.PARAMETER MaxHops
Sets the maximum number of hops that an ICMP request message can be sent. The default value is controlled by the operating system. The default value for Windows 10 and higher is 128 hops.
.PARAMETER Count
Specifies the number of echo requests to send. The default value is 4.
.PARAMETER Delay
Specifies the interval between pings, in seconds.
.PARAMETER BufferSize
Specifies the size, in bytes, of the buffer sent with this command. The default value is 32.
.PARAMETER DontFragment
This parameter sets the Don't Fragment flag in the IP header. You can use this parameter with the BufferSize parameter to test the Path MTU size. For more information about Path MTU, see the Path MTU Discovery article in wikipedia.
.PARAMETER Quiet
The Quiet parameter returns a Boolean value. Using this parameter suppresses all errors.
.PARAMETER TimeoutSeconds
Sets the timeout value for the test. The test fails if a response isn't received before the timeout expires. The default is five seconds.
#>
function Test-Connection { param([string[]]$TargetName, [switch]$Ping, [switch]$IPv4, [switch]$IPv6, [switch]$ResolveDestination, [string]$Source, [int]$MaxHops, [int]$Count, [int]$Delay, [int]$BufferSize, [switch]$DontFragment, [switch]$Quiet, [int]$TimeoutSeconds) }

<#
.SYNOPSIS
Sends ICMP echo request packets, or pings, to one or more computers.

`Test-Connection [-TargetName] <string[]> -Repeat [-Ping] [-IPv4] [-IPv6] [-ResolveDestination] [-Source <string>] [-MaxHops <int>] [-Delay <int>] [-BufferSize <int>] [-DontFragment] [-Quiet] [-TimeoutSeconds <int>] [<CommonParameters>]`
.PARAMETER TargetName
Specifies the computer(s) to test. Type the computer names or type IP addresses in IPv4 or IPv6 format.
.PARAMETER Repeat
Causes the cmdlet to send ping requests continuously. When the value of TargetName is an array of targets, the cmdlet repeats the ping requests for the first target only. It ignores the remaining targets. This parameter can't be used with the Count parameter.
.PARAMETER Ping
Causes the cmdlet to do a ping test. This is the default mode for the Test-Connection cmdlet.
.PARAMETER IPv4
Forces the cmdlet to use the IPv4 protocol for the test.
.PARAMETER IPv6
Forces the cmdlet to use the IPv6 protocol for the test.
.PARAMETER ResolveDestination
Causes the cmdlet to attempt to resolve the DNS name of the target. When used in conjunction with the Traceroute parameter, the DNS names of all intermediate hosts will also be retrieved, if possible.
.PARAMETER Source
Specifies the names of the computers where the ping originates. Enter a comma-separated list of computer names. The default is the local computer.
.PARAMETER MaxHops
Sets the maximum number of hops that an ICMP request message can be sent. The default value is controlled by the operating system. The default value for Windows 10 and higher is 128 hops.
.PARAMETER Delay
Specifies the interval between pings, in seconds.
.PARAMETER BufferSize
Specifies the size, in bytes, of the buffer sent with this command. The default value is 32.
.PARAMETER DontFragment
This parameter sets the Don't Fragment flag in the IP header. You can use this parameter with the BufferSize parameter to test the Path MTU size. For more information about Path MTU, see the Path MTU Discovery article in wikipedia.
.PARAMETER Quiet
The Quiet parameter returns a Boolean value. Using this parameter suppresses all errors.
.PARAMETER TimeoutSeconds
Sets the timeout value for the test. The test fails if a response isn't received before the timeout expires. The default is five seconds.
#>
function Test-Connection { param([string[]]$TargetName, [switch]$Repeat, [switch]$Ping, [switch]$IPv4, [switch]$IPv6, [switch]$ResolveDestination, [string]$Source, [int]$MaxHops, [int]$Delay, [int]$BufferSize, [switch]$DontFragment, [switch]$Quiet, [int]$TimeoutSeconds) }

<#
.SYNOPSIS
Sends ICMP echo request packets, or pings, to one or more computers.

`Test-Connection [-TargetName] <string[]> -Traceroute [-IPv4] [-IPv6] [-ResolveDestination] [-Source <string>] [-MaxHops <int>] [-Quiet] [-TimeoutSeconds <int>] [<CommonParameters>]`
.PARAMETER TargetName
Specifies the computer(s) to test. Type the computer names or type IP addresses in IPv4 or IPv6 format.
.PARAMETER Traceroute
Causes the cmdlet to do a traceroute test. When this parameter is used, the cmdlet returns a TestConnectionCommand+TraceStatus object.
.PARAMETER IPv4
Forces the cmdlet to use the IPv4 protocol for the test.
.PARAMETER IPv6
Forces the cmdlet to use the IPv6 protocol for the test.
.PARAMETER ResolveDestination
Causes the cmdlet to attempt to resolve the DNS name of the target. When used in conjunction with the Traceroute parameter, the DNS names of all intermediate hosts will also be retrieved, if possible.
.PARAMETER Source
Specifies the names of the computers where the ping originates. Enter a comma-separated list of computer names. The default is the local computer.
.PARAMETER MaxHops
Sets the maximum number of hops that an ICMP request message can be sent. The default value is controlled by the operating system. The default value for Windows 10 and higher is 128 hops.
.PARAMETER Quiet
The Quiet parameter returns a Boolean value. Using this parameter suppresses all errors.
.PARAMETER TimeoutSeconds
Sets the timeout value for the test. The test fails if a response isn't received before the timeout expires. The default is five seconds.
#>
function Test-Connection { param([string[]]$TargetName, [switch]$Traceroute, [switch]$IPv4, [switch]$IPv6, [switch]$ResolveDestination, [string]$Source, [int]$MaxHops, [switch]$Quiet, [int]$TimeoutSeconds) }

<#
.SYNOPSIS
Sends ICMP echo request packets, or pings, to one or more computers.

`Test-Connection [-TargetName] <string[]> -MtuSize [-IPv4] [-IPv6] [-ResolveDestination] [-Quiet] [-TimeoutSeconds <int>] [<CommonParameters>]`
.PARAMETER TargetName
Specifies the computer(s) to test. Type the computer names or type IP addresses in IPv4 or IPv6 format.
.PARAMETER MtuSize
This parameter is used to discover the Path MTU size. The cmdlet returns a PingReply#MTUSize object that contains the Path MTU size to the target. For more information about Path MTU, see the Path MTU Discovery article in wikipedia.
.PARAMETER IPv4
Forces the cmdlet to use the IPv4 protocol for the test.
.PARAMETER IPv6
Forces the cmdlet to use the IPv6 protocol for the test.
.PARAMETER ResolveDestination
Causes the cmdlet to attempt to resolve the DNS name of the target. When used in conjunction with the Traceroute parameter, the DNS names of all intermediate hosts will also be retrieved, if possible.
.PARAMETER Quiet
The Quiet parameter returns a Boolean value. Using this parameter suppresses all errors.
.PARAMETER TimeoutSeconds
Sets the timeout value for the test. The test fails if a response isn't received before the timeout expires. The default is five seconds.
#>
function Test-Connection { param([string[]]$TargetName, [switch]$MtuSize, [switch]$IPv4, [switch]$IPv6, [switch]$ResolveDestination, [switch]$Quiet, [int]$TimeoutSeconds) }

<#
.SYNOPSIS
Sends ICMP echo request packets, or pings, to one or more computers.

`Test-Connection [-TargetName] <string[]> -TcpPort <int> [-IPv4] [-IPv6] [-ResolveDestination] [-Source <string>] [-Count <int>] [-Delay <int>] [-Repeat] [-Quiet] [-TimeoutSeconds <int>] [-Detailed] [<CommonParameters>]`
.PARAMETER TargetName
Specifies the computer(s) to test. Type the computer names or type IP addresses in IPv4 or IPv6 format.
.PARAMETER TcpPort
Specifies the TCP port number on the target to be used in the TCP connection test.
.PARAMETER IPv4
Forces the cmdlet to use the IPv4 protocol for the test.
.PARAMETER IPv6
Forces the cmdlet to use the IPv6 protocol for the test.
.PARAMETER ResolveDestination
Causes the cmdlet to attempt to resolve the DNS name of the target. When used in conjunction with the Traceroute parameter, the DNS names of all intermediate hosts will also be retrieved, if possible.
.PARAMETER Source
Specifies the names of the computers where the ping originates. Enter a comma-separated list of computer names. The default is the local computer.
.PARAMETER Count
Specifies the number of echo requests to send. The default value is 4.
.PARAMETER Delay
Specifies the interval between pings, in seconds.
.PARAMETER Repeat
Causes the cmdlet to send ping requests continuously. When the value of TargetName is an array of targets, the cmdlet repeats the ping requests for the first target only. It ignores the remaining targets. This parameter can't be used with the Count parameter.
.PARAMETER Quiet
The Quiet parameter returns a Boolean value. Using this parameter suppresses all errors.
.PARAMETER TimeoutSeconds
Sets the timeout value for the test. The test fails if a response isn't received before the timeout expires. The default is five seconds.
.PARAMETER Detailed
When you use the Detailed parameter, this cmdlet returns a detailed information about the status of the TCP connection attempts.
#>
function Test-Connection { param([string[]]$TargetName, [int]$TcpPort, [switch]$IPv4, [switch]$IPv6, [switch]$ResolveDestination, [string]$Source, [int]$Count, [int]$Delay, [switch]$Repeat, [switch]$Quiet, [int]$TimeoutSeconds, [switch]$Detailed) }

<#
.SYNOPSIS
Determines whether all elements of a path exist.

`Test-Path [-Path] <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-PathType <TestPathType>] [-IsValid] [-Credential <PSCredential>] [-OlderThan <DateTime>] [-NewerThan <DateTime>] [<CommonParameters>]`
.PARAMETER Path
Specifies a path to be tested. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks.
.PARAMETER Filter
Specifies a filter in the format or language of the provider. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcard characters, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when it retrieves the objects instead of having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies paths that this cmdlet tests. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies items that this cmdlet omits. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted.
.PARAMETER PathType
Specifies the type of the final element in the path. This cmdlet returns $true if the element is of the specified type and $false if it's not. The acceptable values for this parameter are:
.PARAMETER IsValid
Indicates that this cmdlet tests the syntax of the path, regardless of whether the elements of the path exist. This cmdlet returns $true if the path syntax is valid and $false if it's not. If the path being tested includes a drive specification, the cmdlet returns false when the drive does not exist. PowerShell returns false because it doesn't know which drive provider to test.
.PARAMETER OlderThan
This is a dynamic parameter made available by the FileSystem provider.
.PARAMETER NewerThan
This is a dynamic parameter made available by the FileSystem provider.
#>
function Test-Path { param([String[]]$Path, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [TestPathType]$PathType, [switch]$IsValid, [PSCredential]$Credential, [DateTime]$OlderThan, [DateTime]$NewerThan) }

<#
.SYNOPSIS
Determines whether all elements of a path exist.

`Test-Path -LiteralPath <String[]> [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-PathType <TestPathType>] [-IsValid] [-Credential <PSCredential>] [-OlderThan <DateTime>] [-NewerThan <DateTime>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to be tested. Unlike Path, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcard characters. If the path includes characters that could be interpreted by PowerShell as escape sequences, you must enclose the path in single quote so that they won't be interpreted.
.PARAMETER Filter
Specifies a filter in the format or language of the provider. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcard characters, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when it retrieves the objects instead of having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies paths that this cmdlet tests. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies items that this cmdlet omits. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted.
.PARAMETER PathType
Specifies the type of the final element in the path. This cmdlet returns $true if the element is of the specified type and $false if it's not. The acceptable values for this parameter are:
.PARAMETER IsValid
Indicates that this cmdlet tests the syntax of the path, regardless of whether the elements of the path exist. This cmdlet returns $true if the path syntax is valid and $false if it's not. If the path being tested includes a drive specification, the cmdlet returns false when the drive does not exist. PowerShell returns false because it doesn't know which drive provider to test.
.PARAMETER OlderThan
This is a dynamic parameter made available by the FileSystem provider.
.PARAMETER NewerThan
This is a dynamic parameter made available by the FileSystem provider.
#>
function Test-Path { param([String[]]$LiteralPath, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [TestPathType]$PathType, [switch]$IsValid, [PSCredential]$Credential, [DateTime]$OlderThan, [DateTime]$NewerThan) }

<#
.SYNOPSIS
Determines whether all elements of a path exist.

`Test-Path [-Path] <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-PathType <TestPathType>] [-IsValid] [-Credential <pscredential>] [<CommonParameters>]`
.PARAMETER Path
Specifies a path to be tested. Wildcard characters are permitted. If the path includes spaces, enclose it in quotation marks.
.PARAMETER Filter
Specifies a filter in the format or language of the provider. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcard characters, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when it retrieves the objects instead of having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies paths that this cmdlet tests. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies items that this cmdlet omits. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted.
.PARAMETER PathType
Specifies the type of the final element in the path. This cmdlet returns $true if the element is of the specified type and $false if it's not. The acceptable values for this parameter are:
.PARAMETER IsValid
Indicates that this cmdlet tests the syntax of the path, regardless of whether the elements of the path exist. This cmdlet returns $true if the path syntax is valid and $false if it's not. If the path being tested includes a drive specification, the cmdlet returns false when the drive does not exist. PowerShell returns false because it doesn't know which drive provider to test.
#>
function Test-Path { param([string[]]$Path, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [TestPathType]$PathType, [switch]$IsValid, [pscredential]$Credential) }

<#
.SYNOPSIS
Determines whether all elements of a path exist.

`Test-Path -LiteralPath <string[]> [-Filter <string>] [-Include <string[]>] [-Exclude <string[]>] [-PathType <TestPathType>] [-IsValid] [-Credential <pscredential>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path to be tested. Unlike Path, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcard characters. If the path includes characters that could be interpreted by PowerShell as escape sequences, you must enclose the path in single quote so that they won't be interpreted.
.PARAMETER Filter
Specifies a filter in the format or language of the provider. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcard characters, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when it retrieves the objects instead of having PowerShell filter the objects after they're retrieved.
.PARAMETER Include
Specifies paths that this cmdlet tests. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted.
.PARAMETER Exclude
Specifies items that this cmdlet omits. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcard characters are permitted.
.PARAMETER PathType
Specifies the type of the final element in the path. This cmdlet returns $true if the element is of the specified type and $false if it's not. The acceptable values for this parameter are:
.PARAMETER IsValid
Indicates that this cmdlet tests the syntax of the path, regardless of whether the elements of the path exist. This cmdlet returns $true if the path syntax is valid and $false if it's not. If the path being tested includes a drive specification, the cmdlet returns false when the drive does not exist. PowerShell returns false because it doesn't know which drive provider to test.
#>
function Test-Path { param([string[]]$LiteralPath, [string]$Filter, [string[]]$Include, [string[]]$Exclude, [TestPathType]$PathType, [switch]$IsValid, [pscredential]$Credential) }

<#
.SYNOPSIS
Waits for the processes to be stopped before accepting more input.

`Wait-Process [-Name] <String[]> [[-Timeout] <Int32>] [-Any] [-PassThru] [<CommonParameters>]`
.PARAMETER Name
Specifies the process names of the processes. To specify multiple names, use commas to separate the names. Wildcard characters are not supported.
.PARAMETER Timeout
Specifies the maximum time, in seconds, that this cmdlet waits for the specified processes to stop. When this interval expires, the command displays a non-terminating error that lists the processes that are still running, and ends the wait. By default, there is no time-out.
.PARAMETER Any
When multiple processes are passed into Wait-Process, the cmdlet waits for all processes to exit before returning. With this parameter, the cmdlet returns when any of the processes exits. The remaining processes continue to run.
.PARAMETER PassThru
By default, this cmdlet doesn't output anything. With this parameter, the cmdlet returns objects representing the processes that were waited on.
#>
function Wait-Process { param([String[]]$Name, [Int32]$Timeout, [switch]$Any, [switch]$PassThru) }

<#
.SYNOPSIS
Waits for the processes to be stopped before accepting more input.

`Wait-Process [-Id] <Int32[]> [[-Timeout] <Int32>] [-Any] [-PassThru] [<CommonParameters>]`
.PARAMETER Id
Specifies the process IDs of the processes. To specify multiple IDs, use commas to separate the IDs. To find the PID of a process, type Get-Process.
.PARAMETER Timeout
Specifies the maximum time, in seconds, that this cmdlet waits for the specified processes to stop. When this interval expires, the command displays a non-terminating error that lists the processes that are still running, and ends the wait. By default, there is no time-out.
.PARAMETER Any
When multiple processes are passed into Wait-Process, the cmdlet waits for all processes to exit before returning. With this parameter, the cmdlet returns when any of the processes exits. The remaining processes continue to run.
.PARAMETER PassThru
By default, this cmdlet doesn't output anything. With this parameter, the cmdlet returns objects representing the processes that were waited on.
#>
function Wait-Process { param([Int32[]]$Id, [Int32]$Timeout, [switch]$Any, [switch]$PassThru) }

<#
.SYNOPSIS
Waits for the processes to be stopped before accepting more input.

`Wait-Process [[-Timeout] <Int32>] [-Any] [-PassThru] -InputObject <Process[]> [<CommonParameters>]`
.PARAMETER Timeout
Specifies the maximum time, in seconds, that this cmdlet waits for the specified processes to stop. When this interval expires, the command displays a non-terminating error that lists the processes that are still running, and ends the wait. By default, there is no time-out.
.PARAMETER Any
When multiple processes are passed into Wait-Process, the cmdlet waits for all processes to exit before returning. With this parameter, the cmdlet returns when any of the processes exits. The remaining processes continue to run.
.PARAMETER PassThru
By default, this cmdlet doesn't output anything. With this parameter, the cmdlet returns objects representing the processes that were waited on.
.PARAMETER InputObject
Specifies the processes by submitting process objects. Enter a variable that contains the process objects, or type a command or expression that gets the process objects, such as the Get-Process cmdlet.
#>
function Wait-Process { param([Int32]$Timeout, [switch]$Any, [switch]$PassThru, [Process[]]$InputObject) }

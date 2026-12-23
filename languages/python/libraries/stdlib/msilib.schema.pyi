"""
Import `msilib.schema` to access `ActionText`, `AdminExecuteSequence`, `Condition`, `AdminUISequence`.
"""

ActionText: Table
"""
Access `msilib.schema.ActionText` as a `Table` value after importing `msilib.schema`.
"""

AdminExecuteSequence: Table
"""
Access `msilib.schema.AdminExecuteSequence` as a `Table` value after importing `msilib.schema`.
"""

Condition: Table
"""
Access `msilib.schema.Condition` as a `Table` value after importing `msilib.schema`.
"""

AdminUISequence: Table
"""
Access `msilib.schema.AdminUISequence` as a `Table` value after importing `msilib.schema`.
"""

AdvtExecuteSequence: Table
"""
Access `msilib.schema.AdvtExecuteSequence` as a `Table` value after importing `msilib.schema`.
"""

AdvtUISequence: Table
"""
Access `msilib.schema.AdvtUISequence` as a `Table` value after importing `msilib.schema`.
"""

AppId: Table
"""
Access `msilib.schema.AppId` as a `Table` value after importing `msilib.schema`.
"""

AppSearch: Table
"""
Access `msilib.schema.AppSearch` as a `Table` value after importing `msilib.schema`.
"""

Property: Table
"""
Access `msilib.schema.Property` as a `Table` value after importing `msilib.schema`.
"""

BBControl: Table
"""
Access `msilib.schema.BBControl` as a `Table` value after importing `msilib.schema`.
"""

Billboard: Table
"""
Access `msilib.schema.Billboard` as a `Table` value after importing `msilib.schema`.
"""

Feature: Table
"""
Add a new record to the `Feature` table, using the values *id*, *parent.id*, *title*, *desc*, *display*, *level*, *directory*, and *attributes*. The resulting feature object can be passed to the `start_component` method of `Directory`.
"""

Binary: Table
"""
Represents entries in the Binary table; inserting such an object using `add_data` reads the file named *filename* into the table.
"""

BindImage: Table
"""
Access `msilib.schema.BindImage` as a `Table` value after importing `msilib.schema`.
"""

File: Table
"""
Access `msilib.schema.File` as a `Table` value after importing `msilib.schema`.
"""

CCPSearch: Table
"""
Access `msilib.schema.CCPSearch` as a `Table` value after importing `msilib.schema`.
"""

CheckBox: Table
"""
Access `msilib.schema.CheckBox` as a `Table` value after importing `msilib.schema`.
"""

Class: Table
"""
Access `msilib.schema.Class` as a `Table` value after importing `msilib.schema`.
"""

Component: Table
"""
Access `msilib.schema.Component` as a `Table` value after importing `msilib.schema`.
"""

Icon: Table
"""
Access `msilib.schema.Icon` as a `Table` value after importing `msilib.schema`.
"""

ProgId: Table
"""
Access `msilib.schema.ProgId` as a `Table` value after importing `msilib.schema`.
"""

ComboBox: Table
"""
Access `msilib.schema.ComboBox` as a `Table` value after importing `msilib.schema`.
"""

CompLocator: Table
"""
Access `msilib.schema.CompLocator` as a `Table` value after importing `msilib.schema`.
"""

Complus: Table
"""
Access `msilib.schema.Complus` as a `Table` value after importing `msilib.schema`.
"""

Directory: Table
"""
Create a new directory in the Directory table. There is a current component at each point in time for the directory, which is either explicitly created through `start_component`, or implicitly when files are added for the first time. Files are added into the current component, and into the cab file.
"""

Control: Table
"""
Base class of the dialog controls. *dlg* is the dialog object the control belongs to, and *name* is the control's name.
"""

Dialog: Table
"""
Return a new `Dialog` object. An entry in the `Dialog` table is made, with the specified coordinates, dialog attributes, title, name of the first, default, and cancel controls.
"""

ControlCondition: Table
"""
Access `msilib.schema.ControlCondition` as a `Table` value after importing `msilib.schema`.
"""

ControlEvent: Table
"""
Access `msilib.schema.ControlEvent` as a `Table` value after importing `msilib.schema`.
"""

CreateFolder: Table
"""
Access `msilib.schema.CreateFolder` as a `Table` value after importing `msilib.schema`.
"""

CustomAction: Table
"""
Access `msilib.schema.CustomAction` as a `Table` value after importing `msilib.schema`.
"""

DrLocator: Table
"""
Access `msilib.schema.DrLocator` as a `Table` value after importing `msilib.schema`.
"""

DuplicateFile: Table
"""
Access `msilib.schema.DuplicateFile` as a `Table` value after importing `msilib.schema`.
"""

Environment: Table
"""
Access `msilib.schema.Environment` as a `Table` value after importing `msilib.schema`.
"""

Error: Table
"""
Access `msilib.schema.Error` as a `Table` value after importing `msilib.schema`.
"""

EventMapping: Table
"""
Access `msilib.schema.EventMapping` as a `Table` value after importing `msilib.schema`.
"""

Extension: Table
"""
Access `msilib.schema.Extension` as a `Table` value after importing `msilib.schema`.
"""

MIME: Table
"""
Reference `msilib.schema.MIME` by name instead of assuming a particular numeric value. Check availability with `hasattr(msilib.schema, 'MIME')` on other platforms.
"""

FeatureComponents: Table
"""
Access `msilib.schema.FeatureComponents` as a `Table` value after importing `msilib.schema`.
"""

FileSFPCatalog: Table
"""
Access `msilib.schema.FileSFPCatalog` as a `Table` value after importing `msilib.schema`.
"""

SFPCatalog: Table
"""
Access `msilib.schema.SFPCatalog` as a `Table` value after importing `msilib.schema`.
"""

Font: Table
"""
Access `msilib.schema.Font` as a `Table` value after importing `msilib.schema`.
"""

IniFile: Table
"""
Access `msilib.schema.IniFile` as a `Table` value after importing `msilib.schema`.
"""

IniLocator: Table
"""
Access `msilib.schema.IniLocator` as a `Table` value after importing `msilib.schema`.
"""

InstallExecuteSequence: Table
"""
Access `msilib.schema.InstallExecuteSequence` as a `Table` value after importing `msilib.schema`.
"""

InstallUISequence: Table
"""
Access `msilib.schema.InstallUISequence` as a `Table` value after importing `msilib.schema`.
"""

IsolatedComponent: Table
"""
Access `msilib.schema.IsolatedComponent` as a `Table` value after importing `msilib.schema`.
"""

LaunchCondition: Table
"""
Access `msilib.schema.LaunchCondition` as a `Table` value after importing `msilib.schema`.
"""

ListBox: Table
"""
Access `msilib.schema.ListBox` as a `Table` value after importing `msilib.schema`.
"""

ListView: Table
"""
Access `msilib.schema.ListView` as a `Table` value after importing `msilib.schema`.
"""

LockPermissions: Table
"""
Access `msilib.schema.LockPermissions` as a `Table` value after importing `msilib.schema`.
"""

Media: Table
"""
Access `msilib.schema.Media` as a `Table` value after importing `msilib.schema`.
"""

MoveFile: Table
"""
Access `msilib.schema.MoveFile` as a `Table` value after importing `msilib.schema`.
"""

MsiAssembly: Table
"""
Access `msilib.schema.MsiAssembly` as a `Table` value after importing `msilib.schema`.
"""

MsiAssemblyName: Table
"""
Access `msilib.schema.MsiAssemblyName` as a `Table` value after importing `msilib.schema`.
"""

MsiDigitalCertificate: Table
"""
Access `msilib.schema.MsiDigitalCertificate` as a `Table` value after importing `msilib.schema`.
"""

MsiDigitalSignature: Table
"""
Access `msilib.schema.MsiDigitalSignature` as a `Table` value after importing `msilib.schema`.
"""

MsiFileHash: Table
"""
Access `msilib.schema.MsiFileHash` as a `Table` value after importing `msilib.schema`.
"""

MsiPatchHeaders: Table
"""
Access `msilib.schema.MsiPatchHeaders` as a `Table` value after importing `msilib.schema`.
"""

ODBCAttribute: Table
"""
Access `msilib.schema.ODBCAttribute` as a `Table` value after importing `msilib.schema`.
"""

ODBCDriver: Table
"""
Access `msilib.schema.ODBCDriver` as a `Table` value after importing `msilib.schema`.
"""

ODBCDataSource: Table
"""
Access `msilib.schema.ODBCDataSource` as a `Table` value after importing `msilib.schema`.
"""

ODBCSourceAttribute: Table
"""
Access `msilib.schema.ODBCSourceAttribute` as a `Table` value after importing `msilib.schema`.
"""

ODBCTranslator: Table
"""
Access `msilib.schema.ODBCTranslator` as a `Table` value after importing `msilib.schema`.
"""

Patch: Table
"""
Access `msilib.schema.Patch` as a `Table` value after importing `msilib.schema`.
"""

PatchPackage: Table
"""
Access `msilib.schema.PatchPackage` as a `Table` value after importing `msilib.schema`.
"""

PublishComponent: Table
"""
Access `msilib.schema.PublishComponent` as a `Table` value after importing `msilib.schema`.
"""

RadioButton: Table
"""
Access `msilib.schema.RadioButton` as a `Table` value after importing `msilib.schema`.
"""

Registry: Table
"""
Access `msilib.schema.Registry` as a `Table` value after importing `msilib.schema`.
"""

RegLocator: Table
"""
Access `msilib.schema.RegLocator` as a `Table` value after importing `msilib.schema`.
"""

RemoveFile: Table
"""
Access `msilib.schema.RemoveFile` as a `Table` value after importing `msilib.schema`.
"""

RemoveIniFile: Table
"""
Access `msilib.schema.RemoveIniFile` as a `Table` value after importing `msilib.schema`.
"""

RemoveRegistry: Table
"""
Access `msilib.schema.RemoveRegistry` as a `Table` value after importing `msilib.schema`.
"""

ReserveCost: Table
"""
Access `msilib.schema.ReserveCost` as a `Table` value after importing `msilib.schema`.
"""

SelfReg: Table
"""
Access `msilib.schema.SelfReg` as a `Table` value after importing `msilib.schema`.
"""

ServiceControl: Table
"""
Access `msilib.schema.ServiceControl` as a `Table` value after importing `msilib.schema`.
"""

ServiceInstall: Table
"""
Access `msilib.schema.ServiceInstall` as a `Table` value after importing `msilib.schema`.
"""

Shortcut: Table
"""
Access `msilib.schema.Shortcut` as a `Table` value after importing `msilib.schema`.
"""

Signature: Table
"""
Access `msilib.schema.Signature` as a `Table` value after importing `msilib.schema`.
"""

TextStyle: Table
"""
Access `msilib.schema.TextStyle` as a `Table` value after importing `msilib.schema`.
"""

TypeLib: Table
"""
Access `msilib.schema.TypeLib` as a `Table` value after importing `msilib.schema`.
"""

UIText: Table
"""
Access `msilib.schema.UIText` as a `Table` value after importing `msilib.schema`.
"""

Upgrade: Table
"""
Access `msilib.schema.Upgrade` as a `Table` value after importing `msilib.schema`.
"""

Verb: Table
"""
Access `msilib.schema.Verb` as a `Table` value after importing `msilib.schema`.
"""

tables: list[Table]
"""
Access `msilib.schema.tables` as a `list[Table]` value after importing `msilib.schema`.
"""

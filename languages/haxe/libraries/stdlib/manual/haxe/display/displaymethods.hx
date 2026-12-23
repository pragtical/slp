import haxe.display.Display.DisplayMethods;

/** Methods of the JSON-RPC-based --display protocol in Haxe 4. A lot of the methods are inspired by the Language Server Protocol, but there is no intention to be directly compatible with it. */
class DisplayMethods {

  /** The completion request is sent from the client to Haxe to request code completion. Haxe automatically determines the type of completion to use based on the passed position, see CompletionResultKind. */
  static var Completion: HaxeRequestMethod<CompletionParams, CompletionResult> = new HaxeRequestMethod<CompletionParams,CompletionResult>("display/completion")

  /** The request is sent from the client to Haxe to resolve additional information for a given completion item. */
  static var CompletionItemResolve: HaxeRequestMethod<CompletionItemResolveParams, CompletionItemResolveResult> = new HaxeRequestMethod<CompletionItemResolveParams,CompletionItemResolveResult>("display/completionItem/resolve")

  /** The defines request is sent from the client to Haxe to get a list of all registered defines and their documentation. */
  static var Defines: HaxeRequestMethod<DefinesParams, DefinesResult> = new HaxeRequestMethod<DefinesParams,DefinesResult>("display/defines")

  /** This request is sent from the client to Haxe to determine the package for a given file, based on class paths configuration. */
  static var DeterminePackage: HaxeRequestMethod<FileParams, DeterminePackageResult> = new HaxeRequestMethod<FileParams,DeterminePackageResult>("display/package")

  /** The request is sent from the client to Haxe to get diagnostics for a specific file, a list of files or the whole project. */
  static var Diagnostics: HaxeRequestMethod<DiagnosticsParams, DiagnosticsResult> = new HaxeRequestMethod<DiagnosticsParams,DiagnosticsResult>("display/diagnostics")

  /** The find references request is sent from the client to Haxe to find locations that reference the symbol at a given text document position. */
  static var FindReferences: HaxeRequestMethod<FindReferencesParams, GotoDefinitionResult> = new HaxeRequestMethod<FindReferencesParams,GotoDefinitionResult>("display/references")

  /** The goto definition request is sent from the client to Haxe to resolve the definition location(s) of a symbol at a given text document position. */
  static var GotoDefinition: HaxeRequestMethod<PositionParams, GotoDefinitionResult> = new HaxeRequestMethod<PositionParams,GotoDefinitionResult>("display/definition")

  /** The goto implementation request is sent from the client to Haxe to resolve the implementation location(s) of a symbol at a given text document position. */
  static var GotoImplementation: HaxeRequestMethod<PositionParams, GotoDefinitionResult> = new HaxeRequestMethod<PositionParams,GotoDefinitionResult>("display/implementation")

  /** The goto type definition request is sent from the client to Haxe to resolve the type definition location(s) of a symbol at a given text document position. */
  static var GotoTypeDefinition: HaxeRequestMethod<PositionParams, GotoTypeDefinitionResult> = new HaxeRequestMethod<PositionParams,GotoTypeDefinitionResult>("display/typeDefinition")

  /** The hover request is sent from the client to Haxe to request hover information at a given text document position. */
  static var Hover: HaxeRequestMethod<PositionParams, HoverResult> = new HaxeRequestMethod<PositionParams,HoverResult>("display/hover")

  /** The metadata request is sent from the client to Haxe to get a list of all registered metadata and their documentation. */
  static var Metadata: HaxeRequestMethod<MetadataParams, MetadataResult> = new HaxeRequestMethod<MetadataParams,MetadataResult>("display/metadata")

  /** The signature help request is sent from the client to Haxe to request signature information at a given cursor position. */
  static var SignatureHelp: HaxeRequestMethod<SignatureHelpParams, SignatureHelpResult> = new HaxeRequestMethod<SignatureHelpParams,SignatureHelpResult>("display/signatureHelp")

}

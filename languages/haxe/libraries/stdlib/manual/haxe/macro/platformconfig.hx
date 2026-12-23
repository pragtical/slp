import haxe.macro.PlatformConfig;

/** Represents the internal structure generated with options assigned based on the target platform. */
class PlatformConfig {

  /** Use `PlatformConfig.usesUtf16:Bool` in the `haxe.macro.PlatformConfig` API. */
  var usesUtf16: Bool

  /** Use `PlatformConfig.thisBeforeSuper:Bool` in the `haxe.macro.PlatformConfig` API. */
  var thisBeforeSuper: Bool

  /** Use `PlatformConfig.sys:Bool` in the `haxe.macro.PlatformConfig` API. */
  var sys: Bool

  /** Use `PlatformConfig.supportsUnicode:Bool` in the `haxe.macro.PlatformConfig` API. */
  var supportsUnicode: Bool

  /** Use `PlatformConfig.supportsThreads:Bool` in the `haxe.macro.PlatformConfig` API. */
  var supportsThreads: Bool

  /** Use `PlatformConfig.supportsRestArgs:Bool` in the `haxe.macro.PlatformConfig` API. */
  var supportsRestArgs: Bool

  /** Use `PlatformConfig.supportsFunctionEquality:Bool` in the `haxe.macro.PlatformConfig` API. */
  var supportsFunctionEquality: Bool

  /** Use `PlatformConfig.supportsAtomics:Bool` in the `haxe.macro.PlatformConfig` API. */
  var supportsAtomics: Bool

  /** Use `PlatformConfig.staticTypeSystem:Bool` in the `haxe.macro.PlatformConfig` API. */
  var staticTypeSystem: Bool

  /** Use `PlatformConfig.scoping:VarScopingConfig` in the `haxe.macro.PlatformConfig` API. */
  var scoping: VarScopingConfig

  /** Use `PlatformConfig.reservedTypePaths:Array<TypePath>` in the `haxe.macro.PlatformConfig` API. */
  var reservedTypePaths: Array<TypePath>

  /** Use `PlatformConfig.padNulls:Bool` in the `haxe.macro.PlatformConfig` API. */
  var padNulls: Bool

  /** Use `PlatformConfig.overloadFunctions:Bool` in the `haxe.macro.PlatformConfig` API. */
  var overloadFunctions: Bool

  /** Use `PlatformConfig.exceptions:ExceptionsConfig` in the `haxe.macro.PlatformConfig` API. */
  var exceptions: ExceptionsConfig

  /** Use `PlatformConfig.capturePolicy:CapturePolicy` in the `haxe.macro.PlatformConfig` API. */
  var capturePolicy: CapturePolicy

  /** Use `PlatformConfig.canSkipNonNullableArgument:Bool` in the `haxe.macro.PlatformConfig` API. */
  var canSkipNonNullableArgument: Bool

  /** Use `PlatformConfig.addFinalReturn:Bool` in the `haxe.macro.PlatformConfig` API. */
  var addFinalReturn: Bool

}

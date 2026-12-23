import haxe.macro.PlatformConfig.CapturePolicy;

/** Import `haxe.macro.PlatformConfig.CapturePolicy` to access its members. */
enum CapturePolicy {

  /** Do nothing, let the platform handle it */
  None;

  /** Wrap all captured variables into a single-element array to allow modifications */
  WrapRef;

  /** Similar to wrap ref, but will only apply to the locals that are declared in loops */
  LoopVars;

}

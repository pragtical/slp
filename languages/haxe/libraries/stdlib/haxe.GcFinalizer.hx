import haxe.GcFinalizer;
/** A GC finalizer registry that invokes a callback when a watched object is garbage-collected. Modeled after JavaScript's `FinalizationRegistry`. */
class GcFinalizer {

  /** Registers `target` for clean-up. When `target` is garbage-collected, the callback will be invoked with `heldValue`. */
  function register(target:{}, heldValue:T): IHandle
}

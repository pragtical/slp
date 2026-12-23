/**
 * Finalization registry interface. Members include `register`, `unregister` and `prototype`.
 */
declare class FinalizationRegistry {

  /**
   * Registers a value with the registry. In es2023 the value can be either a symbol or an object, in previous versions only object is permissible.
   */
  register(target: WeakKey, heldValue: T, unregisterToken?: WeakKey): void;

  /**
   * Unregisters a value from the registry. In es2023 the value can be either a symbol or an object, in previous versions only object is permissible.
   */
  unregister(unregisterToken: WeakKey): boolean;

  /**
   * Prototype providing shared instance members of `FinalizationRegistry`. Changes can affect existing instances.
   */
  static prototype: FinalizationRegistry<any>;

  /**
   * Construct an instance with `new FinalizationRegistry(cleanupCallback)`.
   *
   * Creates a finalization registry with an associated cleanup callback
   * @param cleanupCallback The callback to call after a value in the registry has been reclaimed.
   */
  constructor(cleanupCallback: (heldValue: T) => void);
}

/**
 * Options for event modifier. Supported fields include `altKey`, `ctrlKey`, `metaKey` and `modifierAltGraph`.
 */
declare class EventModifierInit extends UIEventInit {

  /**
   * Optional alt key for `EventModifierInit`. Supply the field as `altKey: boolean`.
   */
  altKey: boolean;

  /**
   * Optional ctrl key for `EventModifierInit`. Supply the field as `ctrlKey: boolean`.
   */
  ctrlKey: boolean;

  /**
   * Optional meta key for `EventModifierInit`. Supply the field as `metaKey: boolean`.
   */
  metaKey: boolean;

  /**
   * Optional modifier alt graph for `EventModifierInit`. Supply the field as `modifierAltGraph: boolean`.
   */
  modifierAltGraph: boolean;

  /**
   * Optional modifier caps lock for `EventModifierInit`. Supply the field as `modifierCapsLock: boolean`.
   */
  modifierCapsLock: boolean;

  /**
   * Optional modifier function for `EventModifierInit`. Supply the field as `modifierFn: boolean`.
   */
  modifierFn: boolean;

  /**
   * Optional modifier function lock for `EventModifierInit`. Supply the field as `modifierFnLock: boolean`.
   */
  modifierFnLock: boolean;

  /**
   * Optional modifier hyper for `EventModifierInit`. Supply the field as `modifierHyper: boolean`.
   */
  modifierHyper: boolean;

  /**
   * Optional modifier number of lock for `EventModifierInit`. Supply the field as `modifierNumLock: boolean`.
   */
  modifierNumLock: boolean;

  /**
   * Optional modifier scroll lock for `EventModifierInit`. Supply the field as `modifierScrollLock: boolean`.
   */
  modifierScrollLock: boolean;

  /**
   * Optional modifier super for `EventModifierInit`. Supply the field as `modifierSuper: boolean`.
   */
  modifierSuper: boolean;

  /**
   * Optional modifier symbol for `EventModifierInit`. Supply the field as `modifierSymbol: boolean`.
   */
  modifierSymbol: boolean;

  /**
   * Optional modifier symbol lock for `EventModifierInit`. Supply the field as `modifierSymbolLock: boolean`.
   */
  modifierSymbolLock: boolean;

  /**
   * Optional shift key for `EventModifierInit`. Supply the field as `shiftKey: boolean`.
   */
  shiftKey: boolean;
}

/**
 * Pass an options object to `new CommandEvent()`. Supported fields include `command` and `source`.
 */
declare class CommandEventInit extends EventInit {

  /**
   * A string containing the command for the controlled element to take. While manually instantiating a `CommandEvent` it is possible to use any string value, but it is recommended to use one of the built-in names or prefix with two dashes (`--`) to ensure forward compatibility.
   */
  command: string;

  /**
   * An `HTMLButtonElement` representing the button that was interacted with to cause this event. This can be any element but we recommend only using button as a source to avoid surprises.
   */
  source: Element | null;
}

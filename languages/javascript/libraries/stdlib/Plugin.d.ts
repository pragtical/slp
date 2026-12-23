/**
 * The **`Plugin`** interface provides information about a browser plugin.
 */
declare class Plugin {

  /**
   * Returns the plugin's description.
   */
  description: string;

  /**
   * Returns the plugin library's filename, if applicable on the current platform.
   */
  filename: string;

  /**
   * Returns the number of MIME types, represented by MimeType objects, supported by the plugin.
   */
  length: number;

  /**
   * Returns the plugin's name.
   */
  name: string;

  /**
   * Returns the specified MimeType object.
   */
  item(index: number): MimeType | null;

  /**
   * Named item on `Plugin`. Returns `MimeType | null`.
   */
  namedItem(name: string): MimeType | null;

  /**
   * Prototype shared by instances of `Plugin`. Use it to inspect the instance API.
   */
  static prototype: Plugin;

  /**
   * Construct an instance with `new Plugin()`.
   *
   * The **`Plugin`** interface provides information about a browser plugin.
   */
  constructor();
}

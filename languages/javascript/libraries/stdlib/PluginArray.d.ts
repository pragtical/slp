/**
 * The **`PluginArray`** interface is used to store a list of Plugin objects; it's returned by the navigator.plugins property. The PluginArray is not a JavaScript array, but has the length property and supports accessing individual items using bracket notation (plugins[2]), as well as via item(index) and namedItem("name") methods.
 */
declare class PluginArray {

  /**
   * Required length for `PluginArray`. Supply the field as `length: number`.
   */
  length: number;

  /**
   * Item on `PluginArray`. Returns `Plugin | null`.
   */
  item(index: number): Plugin | null;

  /**
   * Named item on `PluginArray`. Returns `Plugin | null`.
   */
  namedItem(name: string): Plugin | null;

  /**
   * Refresh on `PluginArray`. Invoke on an existing instance.
   */
  refresh(): void;

  /**
   * Prototype shared by instances of `PluginArray`. Use it to inspect the instance API.
   */
  static prototype: PluginArray;

  /**
   * Construct an instance with `new PluginArray()`.
   *
   * The **`PluginArray`** interface is used to store a list of Plugin objects; it's returned by the navigator.plugins property. The PluginArray is not a JavaScript array, but has the length property and supports accessing individual items using bracket notation (plugins[2]), as well as via item(index) and namedItem("name") methods.
   */
  constructor();
}

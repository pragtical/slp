/**
 * The **`Worklet`** interface is a lightweight version of Web Workers and gives developers access to low-level parts of the rendering pipeline. Available only in secure contexts.
 */
declare class Worklet {

  /**
   * The **`addModule()`** method of the Worklet interface loads the module in the given JavaScript file and adds it to the current Worklet.
   */
  addModule(moduleURL: string | URL, options?: WorkletOptions): Promise<void>;

  /**
   * Prototype shared by instances of `Worklet`. Use it to inspect the instance API.
   */
  static prototype: Worklet;

  /**
   * Construct an instance with `new Worklet()`.
   *
   * The **`Worklet`** interface is a lightweight version of Web Workers and gives developers access to low-level parts of the rendering pipeline. Available only in secure contexts.
   */
  constructor();
}

/**
 * External interface. Members include `AddSearchProvider` and `IsSearchProviderInstalled`.
 */
declare class External {

  /**
   * Add search provider on `External`. Invoke on an existing instance.
   */
  AddSearchProvider(): void;

  /**
   * Is search provider installed on `External`. Invoke on an existing instance.
   */
  IsSearchProviderInstalled(): void;

  /**
   * Prototype shared by instances of `External`. Use it to inspect the instance API.
   */
  static prototype: External;

  /**
   * Construct an instance with `new External()`.
   */
  constructor();
}

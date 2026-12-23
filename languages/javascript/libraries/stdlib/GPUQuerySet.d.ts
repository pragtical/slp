/**
 * The **`GPUQuerySet`** interface of the WebGPU API is used to record the results of queries on passes, such as occlusion or timestamp queries. Available only in secure contexts.
 */
declare class GPUQuerySet extends GPUObjectBase {

  /**
   * The **`count`** read-only property of the GPUQuerySet interface is a number specifying the number of queries managed by the GPUQuerySet.
   */
  count: GPUSize32Out;

  /**
   * The **`type`** read-only property of the GPUQuerySet interface is an enumerated value specifying the type of queries managed by the GPUQuerySet.
   */
  type: GPUQueryType;

  /**
   * The **`destroy()`** method of the GPUQuerySet interface destroys the GPUQuerySet.
   */
  destroy(): void;

  /**
   * Prototype shared by instances of `GPUQuerySet`. Use it to inspect the instance API.
   */
  static prototype: GPUQuerySet;

  /**
   * Construct an instance with `new GPUQuerySet()`.
   *
   * The **`GPUQuerySet`** interface of the WebGPU API is used to record the results of queries on passes, such as occlusion or timestamp queries. Available only in secure contexts.
   */
  constructor();
}

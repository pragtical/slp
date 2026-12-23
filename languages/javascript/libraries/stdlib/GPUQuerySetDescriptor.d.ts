/**
 * Options for GPU query set. Pass to `GPUDevice.createQuerySet()`. Include `count` and `type`.
 */
declare class GPUQuerySetDescriptor extends GPUObjectDescriptorBase {

  /**
   * Set the initial `count` value for `GPUQuerySet`. The `count` read-only property of the `GPUQuerySet` interface is a number specifying the number of queries managed by the `GPUQuerySet`.
   */
  count: GPUSize32;

  /**
   * Set the initial `type` value for `GPUQuerySet`. The `type` read-only property of the `GPUQuerySet` interface is an enumerated value specifying the type of queries managed by the `GPUQuerySet`.
   */
  type: GPUQueryType;
}

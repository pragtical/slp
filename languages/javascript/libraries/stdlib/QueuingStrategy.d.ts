/**
 * Queuing strategy interface. Members include `highWaterMark` and `size`.
 */
declare class QueuingStrategy {

  /**
   * Optional high water mark for `QueuingStrategy`. Supply the field as `highWaterMark: number`.
   */
  highWaterMark: number;

  /**
   * Optional size for `QueuingStrategy`. Supply the field as `size: QueuingStrategySize<T>`.
   */
  size: QueuingStrategySize<T>;
}

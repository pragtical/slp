/**
 * Promise like interface. Pass to `PaymentRequestUpdateEvent.updateWith()` and `Promise.all()`.
 */
declare class PromiseLike {

  /**
   * Attaches callbacks for the resolution and/or rejection of the Promise.
   */
  then(onfulfilled?: ((value: T) => TResult1 | PromiseLike<TResult1>) | undefined | null, onrejected?: ((reason: any) => TResult2 | PromiseLike<TResult2>) | undefined | null): PromiseLike<TResult1 | TResult2>;
}

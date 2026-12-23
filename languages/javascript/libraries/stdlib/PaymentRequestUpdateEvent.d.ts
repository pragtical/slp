/**
 * The **`PaymentRequestUpdateEvent`** interface is used for events sent to a PaymentRequest instance when changes are made to shipping-related information for a pending PaymentRequest. Those events are: Available only in secure contexts.
 */
declare class PaymentRequestUpdateEvent extends Event {

  /**
   * The **`updateWith()`** method of the PaymentRequestUpdateEvent interface updates the details of an existing PaymentRequest.
   */
  updateWith(detailsPromise: PaymentDetailsUpdate | PromiseLike<PaymentDetailsUpdate>): void;

  /**
   * Prototype shared by instances of `PaymentRequestUpdateEvent`. Use it to inspect the instance API.
   */
  static prototype: PaymentRequestUpdateEvent;

  /**
   * Construct an instance with `new PaymentRequestUpdateEvent(type, eventInitDict)`.
   *
   * The **`PaymentRequestUpdateEvent`** interface is used for events sent to a PaymentRequest instance when changes are made to shipping-related information for a pending PaymentRequest. Those events are: Available only in secure contexts.
   */
  constructor(type: string, eventInitDict?: PaymentRequestUpdateEventInit);
}

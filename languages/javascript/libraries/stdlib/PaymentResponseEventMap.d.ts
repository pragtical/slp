/**
 * Payment response event map interface. Pass to `PaymentResponse.addEventListener()` and `PaymentResponse.removeEventListener()`.
 */
declare class PaymentResponseEventMap {

  /**
   * The `payerdetailchange` event supplies a `PaymentRequestUpdateEvent` to a listener registered for this name.
   */
  payerdetailchange: PaymentRequestUpdateEvent;
}

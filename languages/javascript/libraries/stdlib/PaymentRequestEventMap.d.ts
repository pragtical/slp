/**
 * Payment request event map interface. Pass to `PaymentRequest.addEventListener()` and `PaymentRequest.removeEventListener()`.
 */
declare class PaymentRequestEventMap {

  /**
   * The `paymentmethodchange` event supplies a `PaymentMethodChangeEvent` to a listener registered for this name.
   */
  paymentmethodchange: PaymentMethodChangeEvent;

  /**
   * The `shippingaddresschange` event supplies a `PaymentRequestUpdateEvent` to a listener registered for this name.
   */
  shippingaddresschange: PaymentRequestUpdateEvent;

  /**
   * The `shippingoptionchange` event supplies a `PaymentRequestUpdateEvent` to a listener registered for this name.
   */
  shippingoptionchange: PaymentRequestUpdateEvent;
}

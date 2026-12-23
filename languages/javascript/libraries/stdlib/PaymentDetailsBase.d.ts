/**
 * Payment details base interface. Members include `displayItems`, `modifiers` and `shippingOptions`.
 */
declare class PaymentDetailsBase {

  /**
   * An array of optional line items for the payment request that the user agent may
   */
  displayItems: PaymentItem[];

  /**
   * An `Array` of `PaymentDetailsModifier` objects, whose properties are described in `PaymentRequestEvent.modifiers`.
   */
  modifiers: PaymentDetailsModifier[];

  /**
   * An array of objects, each describing one available shipping option from which the user may choose.
   */
  shippingOptions: PaymentShippingOption[];
}

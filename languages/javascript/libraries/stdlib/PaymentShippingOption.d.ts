/**
 * Payment shipping option interface. Members include `amount`, `id`, `label` and `selected`.
 */
declare class PaymentShippingOption {

  /**
   * Required amount for `PaymentShippingOption`. Supply the field as `amount: PaymentCurrencyAmount`.
   */
  amount: PaymentCurrencyAmount;

  /**
   * Required ID for `PaymentShippingOption`. Supply the field as `id: string`.
   */
  id: string;

  /**
   * A string specifying a human-readable name or description of the item or service being charged for. This may be displayed to the user by the `user agent`, depending on the design of the interface.
   */
  label: string;

  /**
   * Optional selected for `PaymentShippingOption`. Supply the field as `selected: boolean`.
   */
  selected: boolean;
}

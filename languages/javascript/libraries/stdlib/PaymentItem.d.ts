/**
 * Payment item interface. Members include `amount`, `label` and `pending`.
 */
declare class PaymentItem {

  /**
   * Required amount for `PaymentItem`. Supply the field as `amount: PaymentCurrencyAmount`.
   */
  amount: PaymentCurrencyAmount;

  /**
   * A string specifying a human-readable name or description of the item or service being charged for. This may be displayed to the user by the `user agent`, depending on the design of the interface.
   */
  label: string;

  /**
   * A Boolean value which is `true` if the specified `amount` has not yet been finalized. This can be used to show items such as shipping or tax amounts that depend upon the selection of shipping address, shipping option, or so forth. The user agent may show this information but is not required to do so.
   */
  pending: boolean;
}

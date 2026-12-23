/**
 * Options for payment details. Include `total`.
 */
declare class PaymentDetailsInit extends PaymentDetailsBase {

  /**
   * Optional ID for `PaymentDetailsInit`. Supply the field as `id: string`.
   */
  id: string;

  /**
   * An object with the same properties as the objects in `displayItems` providing an updated total for the payment. Make sure this equals the sum of all of the items in `displayItems`. _This is not calculated automatically_. You must update this value yourself anytime the total amount due changes. This lets you have flexibility for how to handle things like tax, discounts, and other adjustments to the total price charged.
   */
  total: PaymentItem;
}

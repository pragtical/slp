/**
 * Extends `PaymentDetailsBase` with payment details update behavior. Pass to `PaymentRequestUpdateEvent.updateWith()` and `PaymentRequest.show()`.
 */
declare class PaymentDetailsUpdate extends PaymentDetailsBase {

  /**
   * A string specifying an error message to present to the user. When calling `updateWith()`, including `error` in the updated data causes the `user agent` to display the text as a general error message. For address-field specific errors, use the `shippingAddressErrors` field.
   */
  error: string;

  /**
   * An object containing validation errors for the payment method, if any.
   */
  paymentMethodErrors: any;

  /**
   * An object which includes an error message for each property of the shipping address that could not be validated.
   */
  shippingAddressErrors: AddressErrors;

  /**
   * An object with the same properties as the objects in `displayItems` providing an updated total for the payment. Make sure this equals the sum of all of the items in `displayItems`. _This is not calculated automatically_. You must update this value yourself anytime the total amount due changes. This lets you have flexibility for how to handle things like tax, discounts, and other adjustments to the total price charged.
   */
  total: PaymentItem;
}

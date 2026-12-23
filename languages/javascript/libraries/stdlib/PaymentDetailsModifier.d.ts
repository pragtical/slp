/**
 * Payment details modifier interface. Members include `additionalDisplayItems`, `data`, `supportedMethods` and `total`.
 */
declare class PaymentDetailsModifier {

  /**
   * An `Array` of objects provide additional display items that are appended to the `displayItems` property of the `detailsPromise` parameter if this payment method is selected by the user. This property is commonly used to add a discount or surcharge line item indicating the reason for the different total amount for the selected payment method that the user agent may display.
   */
  additionalDisplayItems: PaymentItem[];

  /**
   * Optional data for `PaymentDetailsModifier`. Supply the field as `data: any`.
   */
  data: any;

  /**
   * A string that represents the payment method identifier. The payment method identifier only applies if the user selects this payment method.
   */
  supportedMethods: string;

  /**
   * An object with the same properties as the objects in `displayItems` providing an updated total for the payment. Make sure this equals the sum of all of the items in `displayItems`. _This is not calculated automatically_. You must update this value yourself anytime the total amount due changes. This lets you have flexibility for how to handle things like tax, discounts, and other adjustments to the total price charged.
   */
  total: PaymentItem;
}

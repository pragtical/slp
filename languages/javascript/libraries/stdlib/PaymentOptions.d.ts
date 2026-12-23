/**
 * Options for payment. Supported fields include `requestPayerEmail`, `requestPayerName`, `requestPayerPhone` and `requestShipping`.
 */
declare class PaymentOptions {

  /**
   * A Boolean indicating whether the user agent should collect the payer's email
   */
  requestPayerEmail: boolean;

  /**
   * A Boolean indicating whether the user agent should collect the payer's name and
   */
  requestPayerName: boolean;

  /**
   * A Boolean indicating whether the user agent should collect the payer's phone
   */
  requestPayerPhone: boolean;

  /**
   * A Boolean indicating whether the user agent should collect the payer's shipping
   */
  requestShipping: boolean;

  /**
   * Lets you specify how the user interface refers to shipping when the word
   */
  shippingType: PaymentShippingType;
}

/**
 * Payment method data interface. Members include `data` and `supportedMethods`.
 */
declare class PaymentMethodData {

  /**
   * Optional data for `PaymentMethodData`. Supply the field as `data: any`.
   */
  data: any;

  /**
   * A string that represents the payment method identifier. The payment method identifier only applies if the user selects this payment method.
   */
  supportedMethods: string;
}

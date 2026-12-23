/**
 * Pass an options object to `new PaymentMethodChangeEvent()`. Supported fields include `methodDetails` and `methodName`.
 */
declare class PaymentMethodChangeEventInit extends PaymentRequestUpdateEventInit {

  /**
   * An object providing payment method-specific information describing the changes
   */
  methodDetails: any;

  /**
   * A string containing the payment method identifier for the
   */
  methodName: string;
}

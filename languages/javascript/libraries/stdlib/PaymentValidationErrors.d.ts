/**
 * Payment validation errors interface. Pass to `PaymentResponse.retry()`.
 */
declare class PaymentValidationErrors {

  /**
   * A general description of a payment error from which the user may attempt to recover by retrying the payment, possibly after correcting mistakes in the payment information. `error` can be provided all by itself to provide only a generic error message, or in concert with the other properties to serve as an overview while other properties' values guide the user to errors in specific fields in the payment form.
   */
  error: string;

  /**
   * Optional payer for `PaymentValidationErrors`. Pass to `PaymentResponse.retry()`.
   */
  payer: PayerErrors;

  /**
   * The payment app will provide the shipping address whenever it is needed.
   */
  shippingAddress: AddressErrors;
}

/**
 * The **`PaymentMethodChangeEvent`** interface of the Payment Request API describes the paymentmethodchange event which is fired by some payment handlers when the user switches payment instruments (e.g., a user selects a "store" card to make a purchase while using Apple Pay). Available only in secure contexts.
 */
declare class PaymentMethodChangeEvent extends PaymentRequestUpdateEvent {

  /**
   * The read-only **`methodDetails`** property of the PaymentMethodChangeEvent interface is an object containing any data the payment handler may provide to describe the change the user has made to their payment method. The value is null if no details are available.
   */
  methodDetails: any;

  /**
   * The read-only **`methodName`** property of the PaymentMethodChangeEvent interface is a string which uniquely identifies the payment handler currently selected by the user. The payment handler may be a payment technology, such as Apple Pay or Android Pay, and each payment handler may support multiple payment methods; changes to the payment method within the payment handler are described by the PaymentMethodChangeEvent.
   */
  methodName: string;

  /**
   * Prototype shared by instances of `PaymentMethodChangeEvent`. Use it to inspect the instance API.
   */
  static prototype: PaymentMethodChangeEvent;

  /**
   * Construct an instance with `new PaymentMethodChangeEvent(type, eventInitDict)`.
   *
   * The **`PaymentMethodChangeEvent`** interface of the Payment Request API describes the paymentmethodchange event which is fired by some payment handlers when the user switches payment instruments (e.g., a user selects a "store" card to make a purchase while using Apple Pay). Available only in secure contexts.
   */
  constructor(type: string, eventInitDict?: PaymentMethodChangeEventInit);
}

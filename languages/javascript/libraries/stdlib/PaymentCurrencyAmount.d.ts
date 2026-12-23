/**
 * Payment currency amount interface. Members include `currency` and `value`.
 */
declare class PaymentCurrencyAmount {

  /**
   * A string containing a valid 3-letter ISO 4217 currency identifier (ISO 4217) indicating the currency used for the payment `value`.
   */
  currency: string;

  /**
   * A string containing a valid decimal value representing the mount of currency constituting the payment amount. This string must only contain an optional leading "-" to indicate a negative value, then one or more digits from 0 to 9, and an optional decimal point (".", regardless of locale) followed by at least one more digit. No whitespace is permitted.
   */
  value: string;
}

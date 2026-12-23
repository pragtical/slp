/**
 * The **`ContactAddress`** interface of the Contact Picker API represents a physical address. Instances of this interface are retrieved from the address property of the objects returned by ContactsManager.getProperties().
 */
declare class PaymentAddress {

  /**
   * The **`addressLine`** read-only property of the ContactAddress interface is an array of strings, each specifying a line of the address that is not covered by one of the other properties of ContactAddress. The array may include the street name, the house number, apartment number, the rural delivery route, descriptive instructions, or the post office box.
   */
  addressLine: ReadonlyArray<string>;

  /**
   * The **`city`** read-only property of the ContactAddress interface returns a string containing the city or town portion of the address.
   */
  city: string;

  /**
   * The **`country`** read-only property of the ContactAddress interface is a string identifying the address's country using the ISO 3166-1 alpha-2 standard. The string is always in its canonical upper-case form.
   */
  country: string;

  /**
   * The read-only **`dependentLocality`** property of the ContactAddress interface is a string containing a locality or sublocality designation within a city, such as a neighborhood, borough, district, or, in the United Kingdom, a dependent locality. Also known as a post town.
   */
  dependentLocality: string;

  /**
   * The **`organization`** read-only property of the ContactAddress interface returns a string containing the name of the organization, firm, company, or institution at the address.
   */
  organization: string;

  /**
   * The read-only **`phone`** property of the ContactAddress interface returns a string containing the telephone number of the recipient or contact person at the address.
   */
  phone: string;

  /**
   * The **`postalCode`** read-only property of the ContactAddress interface returns a string containing a code used by a jurisdiction for mail routing, for example, the ZIP Code in the United States or the Postal Index Number (PIN code) in India.
   */
  postalCode: string;

  /**
   * The read-only **`recipient`** property of the ContactAddress interface returns a string containing the name of the recipient, purchaser, or contact person at the address.
   */
  recipient: string;

  /**
   * The read-only **`region`** property of the ContactAddress interface returns a string containing the top-level administrative subdivision of the country in which the address is located. This may be a state, province, oblast, or prefecture.
   */
  region: string;

  /**
   * The **`sortingCode`** read-only property of the ContactAddress interface returns a string containing a postal sorting code such as is used in France.
   */
  sortingCode: string;

  /**
   * The **`toJSON()`** method of the ContactAddress interface is a standard serializer that returns a JSON representation of the ContactAddress object's properties.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `PaymentAddress`. Use it to inspect the instance API.
   */
  static prototype: PaymentAddress;

  /**
   * Construct an instance with `new PaymentAddress()`.
   *
   * The **`ContactAddress`** interface of the Contact Picker API represents a physical address. Instances of this interface are retrieved from the address property of the objects returned by ContactsManager.getProperties().
   */
  constructor();
}

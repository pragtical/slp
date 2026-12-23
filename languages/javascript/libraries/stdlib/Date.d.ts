/**
 * Enables basic storage and retrieval of dates and times.
 */
declare class Date {

  /**
   * Construct an instance with `new Date(value)`.
   */
  constructor(value: number | string | Date);

  /**
   * Returns the number of milliseconds between midnight, January 1, 1970 Universal Coordinated Time (UTC) (or GMT) and the specified date.
   */
  static UTC(year: number, monthIndex?: number, date?: number, hours?: number, minutes?: number, seconds?: number, ms?: number): number;

  /**
   * Converts a date and time to a string by using the current or specified locale.
   */
  toLocaleString(locales?: Intl.LocalesArgument, options?: Intl.DateTimeFormatOptions): string;

  /**
   * Converts a date to a string by using the current or specified locale.
   */
  toLocaleDateString(locales?: Intl.LocalesArgument, options?: Intl.DateTimeFormatOptions): string;

  /**
   * Converts a time to a string by using the current or specified locale.
   */
  toLocaleTimeString(locales?: Intl.LocalesArgument, options?: Intl.DateTimeFormatOptions): string;

  /**
   * Returns a string representation of a date. The format of the string depends on the locale.
   */
  toString(): string;

  /**
   * Returns a date as a string value.
   */
  toDateString(): string;

  /**
   * Returns a time as a string value.
   */
  toTimeString(): string;

  /**
   * Returns a value as a string value appropriate to the host environment's current locale.
   */
  toLocaleString(): string;

  /**
   * Returns a date as a string value appropriate to the host environment's current locale.
   */
  toLocaleDateString(): string;

  /**
   * Returns a time as a string value appropriate to the host environment's current locale.
   */
  toLocaleTimeString(): string;

  /**
   * Returns the stored time value in milliseconds since midnight, January 1, 1970 UTC.
   */
  valueOf(): number;

  /**
   * Returns the stored time value in milliseconds since midnight, January 1, 1970 UTC.
   */
  getTime(): number;

  /**
   * Gets the year, using local time.
   */
  getFullYear(): number;

  /**
   * Gets the year using Universal Coordinated Time (UTC).
   */
  getUTCFullYear(): number;

  /**
   * Gets the month, using local time.
   */
  getMonth(): number;

  /**
   * Gets the month of a Date object using Universal Coordinated Time (UTC).
   */
  getUTCMonth(): number;

  /**
   * Gets the day-of-the-month, using local time.
   */
  getDate(): number;

  /**
   * Gets the day-of-the-month, using Universal Coordinated Time (UTC).
   */
  getUTCDate(): number;

  /**
   * Gets the day of the week, using local time.
   */
  getDay(): number;

  /**
   * Gets the day of the week using Universal Coordinated Time (UTC).
   */
  getUTCDay(): number;

  /**
   * Gets the hours in a date, using local time.
   */
  getHours(): number;

  /**
   * Gets the hours value in a Date object using Universal Coordinated Time (UTC).
   */
  getUTCHours(): number;

  /**
   * Gets the minutes of a Date object, using local time.
   */
  getMinutes(): number;

  /**
   * Gets the minutes of a Date object using Universal Coordinated Time (UTC).
   */
  getUTCMinutes(): number;

  /**
   * Gets the seconds of a Date object, using local time.
   */
  getSeconds(): number;

  /**
   * Gets the seconds of a Date object using Universal Coordinated Time (UTC).
   */
  getUTCSeconds(): number;

  /**
   * Gets the milliseconds of a Date, using local time.
   */
  getMilliseconds(): number;

  /**
   * Gets the milliseconds of a Date object using Universal Coordinated Time (UTC).
   */
  getUTCMilliseconds(): number;

  /**
   * Gets the difference in minutes between Universal Coordinated Time (UTC) and the time on the local computer.
   */
  getTimezoneOffset(): number;

  /**
   * Sets the date and time value in the Date object.
   */
  setTime(time: number): number;

  /**
   * Sets the milliseconds value in the Date object using local time.
   */
  setMilliseconds(ms: number): number;

  /**
   * Sets the milliseconds value in the Date object using Universal Coordinated Time (UTC).
   */
  setUTCMilliseconds(ms: number): number;

  /**
   * Sets the seconds value in the Date object using local time.
   */
  setSeconds(sec: number, ms?: number): number;

  /**
   * Sets the seconds value in the Date object using Universal Coordinated Time (UTC).
   */
  setUTCSeconds(sec: number, ms?: number): number;

  /**
   * Sets the minutes value in the Date object using local time.
   */
  setMinutes(min: number, sec?: number, ms?: number): number;

  /**
   * Sets the minutes value in the Date object using Universal Coordinated Time (UTC).
   */
  setUTCMinutes(min: number, sec?: number, ms?: number): number;

  /**
   * Sets the hour value in the Date object using local time.
   */
  setHours(hours: number, min?: number, sec?: number, ms?: number): number;

  /**
   * Sets the hours value in the Date object using Universal Coordinated Time (UTC).
   */
  setUTCHours(hours: number, min?: number, sec?: number, ms?: number): number;

  /**
   * Sets the numeric day-of-the-month value of the Date object using local time.
   */
  setDate(date: number): number;

  /**
   * Sets the numeric day of the month in the Date object using Universal Coordinated Time (UTC).
   */
  setUTCDate(date: number): number;

  /**
   * Sets the month value in the Date object using local time.
   */
  setMonth(month: number, date?: number): number;

  /**
   * Sets the month value in the Date object using Universal Coordinated Time (UTC).
   */
  setUTCMonth(month: number, date?: number): number;

  /**
   * Sets the year of the Date object using local time.
   */
  setFullYear(year: number, month?: number, date?: number): number;

  /**
   * Sets the year value in the Date object using Universal Coordinated Time (UTC).
   */
  setUTCFullYear(year: number, month?: number, date?: number): number;

  /**
   * Returns a date converted to a string using Universal Coordinated Time (UTC).
   */
  toUTCString(): string;

  /**
   * Returns a date as a string value in ISO format.
   */
  toISOString(): string;

  /**
   * Used by the JSON.stringify method to enable the transformation of an object's data for JavaScript Object Notation (JSON) serialization.
   */
  toJSON(key?: any): string;

  /**
   * Construct an instance with `new Date()`.
   *
   * Enables basic storage and retrieval of dates and times.
   */
  constructor();

  /**
   * Construct an instance with `new Date(value)`.
   *
   * Enables basic storage and retrieval of dates and times.
   */
  constructor(value: number | string);

  /**
   * Construct an instance with `new Date(year, monthIndex, date, hours, minutes, seconds, ms)`.
   *
   * Creates a new Date.
   * @param year The full year designation is required for cross-century date accuracy. If year is between 0 and 99 is used, then year is assumed to be 1900 + year.
   * @param monthIndex The month as a number between 0 and 11 (January to December).
   * @param date The date as a number between 1 and 31.
   * @param hours Must be supplied if minutes is supplied. A number from 0 to 23 (midnight to 11pm) that specifies the hour.
   * @param minutes Must be supplied if seconds is supplied. A number from 0 to 59 that specifies the minutes.
   * @param seconds Must be supplied if milliseconds is supplied. A number from 0 to 59 that specifies the seconds.
   * @param ms A number from 0 to 999 that specifies the milliseconds.
   */
  constructor(year: number, monthIndex: number, date?: number, hours?: number, minutes?: number, seconds?: number, ms?: number);

  /**
   * Prototype providing shared instance members of `Date`. Changes can affect existing instances.
   */
  static prototype: Date;

  /**
   * Parses a string containing a date, and returns the number of milliseconds between that date and midnight, January 1, 1970.
   */
  static parse(s: string): number;

  /**
   * Returns the number of milliseconds between midnight, January 1, 1970 Universal Coordinated Time (UTC) (or GMT) and the specified date.
   */
  static UTC(year: number, monthIndex: number, date?: number, hours?: number, minutes?: number, seconds?: number, ms?: number): number;

  /**
   * Returns the number of milliseconds elapsed since midnight, January 1, 1970 Universal Coordinated Time (UTC).
   */
  static now(): number;

  /**
   * Converts a date and time to a string by using the current or specified locale.
   */
  toLocaleString(locales?: string | string[], options?: Intl.DateTimeFormatOptions): string;

  /**
   * Converts a date to a string by using the current or specified locale.
   */
  toLocaleDateString(locales?: string | string[], options?: Intl.DateTimeFormatOptions): string;

  /**
   * Converts a time to a string by using the current or specified locale.
   */
  toLocaleTimeString(locales?: string | string[], options?: Intl.DateTimeFormatOptions): string;
}

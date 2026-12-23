<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Atom (example: 2005-08-15T15:52:01+00:00); compatible with ISO-8601, RFC 3339, and
 * XML Schema
 * @var string
 */
const DATE_ATOM = UNKNOWN;

/**
 * HTTP Cookies (example: Monday, 15-Aug-2005 15:52:01 UTC)
 * @var string
 */
const DATE_COOKIE = UNKNOWN;

/**
 * ISO-8601-like (example: 2005-08-15T15:52:01+0000)
 * @var string
 */
const DATE_ISO8601 = UNKNOWN;

/**
 * ISO-8601 Expanded (example: +10191-07-26T08:59:52+01:00)
 * @var string
 */
const DATE_ISO8601_EXPANDED = UNKNOWN;

/**
 * RFC 1036 (example: Mon, 15 Aug 05 15:52:01 +0000)
 * @var string
 */
const DATE_RFC1036 = UNKNOWN;

/**
 * RFC 1123 (example: Mon, 15 Aug 2005 15:52:01 +0000)
 * @var string
 */
const DATE_RFC1123 = UNKNOWN;

/**
 * RFC 2822 (example: Mon, 15 Aug 2005 15:52:01 +0000)
 * @var string
 */
const DATE_RFC2822 = UNKNOWN;

/**
 * Same as `DATE_ATOM`
 * @var string
 */
const DATE_RFC3339 = UNKNOWN;

/**
 * RFC 3339 EXTENDED format (example: 2005-08-15T15:52:01.000+00:00)
 * @var string
 */
const DATE_RFC3339_EXTENDED = UNKNOWN;

/**
 * RFC 7231 (since PHP 7.0.19 and 7.1.5) (example: Sat, 30 Apr 2016 17:52:13 GMT)
 * @var string
 */
const DATE_RFC7231 = UNKNOWN;

/**
 * RFC 822 (example: Mon, 15 Aug 05 15:52:01 +0000)
 * @var string
 */
const DATE_RFC822 = UNKNOWN;

/**
 * RFC 850 (example: Monday, 15-Aug-05 15:52:01 UTC)
 * @var string
 */
const DATE_RFC850 = UNKNOWN;

/**
 * RSS (example: Mon, 15 Aug 2005 15:52:01 +0000)
 * @var string
 */
const DATE_RSS = UNKNOWN;

/**
 * World Wide Web Consortium (example: 2005-08-15T15:52:01+00:00)
 * @var string
 */
const DATE_W3C = UNKNOWN;

/**
 * Thrown when the timezone database is not found, or contains invalid data.
 * @link https://www.php.net/manual/en/class.dateerror.php
 */
class DateError extends Error {}

/**
 * Parent class of Date/Time exceptions, for issues that come to light due to user input, or free
 *     form text arguments that need to be parsed.
 * @link https://www.php.net/manual/en/class.dateexception.php
 */
class DateException extends Exception {}

/**
 * Represents a date interval.
 * @link https://www.php.net/manual/en/class.dateinterval.php
 */
class DateInterval
{
    /**
     * Creates a new DateInterval object
     * @param string $duration An interval specification.
     * @link https://www.php.net/manual/en/dateinterval.construct.php
     */
    public function __construct(string $duration) {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Reconstruct the object from its exported state.
     */
    public static function __set_state(array $array): DateInterval {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * **Deprecated since 8.5.** this method is obsolete, as serialization hooks are provided by
     *     __unserialize() and __serialize()
     * Restore internal state after deserialization.
     */
    public function __wakeup(): void {}

    /**
     * Sets up a DateInterval from the relative parts of the string
     * @param string $datetime A date with relative parts. Specifically, the relative formats
     *     supported by the parser used for `DateTimeImmutable`, `DateTime`, and `strtotime` will be used
     *     to construct the DateInterval.
     * @return DateInterval Returns `DateInterval` on success.
     * @link https://www.php.net/manual/en/dateinterval.createfromdatestring.php
     */
    public static function createFromDateString(string $datetime): DateInterval {}

    /**
     * Formats the interval
     * @param string $format The following characters are recognized in the `format` parameter string.
     *     Each format character must be prefixed by a percent sign (`%`).
     * @return string Returns the formatted interval.
     * @link https://www.php.net/manual/en/dateinterval.format.php
     */
    public function format(string $format): string {}
}

/**
 * Thrown by `DateTimeImmutable::sub` and `DateTime::sub` when an unsupported operation is
 *     attempted.
 * @link https://www.php.net/manual/en/class.dateinvalidoperationexception.php
 */
class DateInvalidOperationException extends DateException {}

/**
 * Thrown when an incorrect value is passed to `DateTimeZone::__construct`.
 * @link https://www.php.net/manual/en/class.dateinvalidtimezoneexception.php
 */
class DateInvalidTimeZoneException extends DateException {}

/**
 * Thrown when an invalid `duration` argument is passed to `DateInterval::__construct`.
 * @link https://www.php.net/manual/en/class.datemalformedintervalstringexception.php
 */
class DateMalformedIntervalStringException extends DateException {}

/**
 * Thrown when an invalid `isostr` argument is passed to `DatePeriod::__construct`.
 * @link https://www.php.net/manual/en/class.datemalformedperiodstringexception.php
 */
class DateMalformedPeriodStringException extends DateException {}

/**
 * Thrown when an invalid Date/Time string is detected.
 * @link https://www.php.net/manual/en/class.datemalformedstringexception.php
 */
class DateMalformedStringException extends DateException {}

/**
 * Thrown when one of the Date/Time classes has not been correctly initialised.
 * @link https://www.php.net/manual/en/class.dateobjecterror.php
 */
class DateObjectError extends DateError {}

/**
 * Represents a date period.
 * @link https://www.php.net/manual/en/class.dateperiod.php
 */
class DatePeriod
{
    /**
     * During iteration this will contain the current date within the period.
     * @var ?DateTimeInterface
     */
    public $current;

    /**
     * The end date of the period.
     * @var ?DateTimeInterface
     */
    public $end;

    /**
     * Whether to include the end date in the set of recurring dates or not.
     * @var bool
     */
    public $include_end_date;

    /**
     * Whether to include the start date in the set of recurring dates or not.
     * @var bool
     */
    public $include_start_date;

    /**
     * An ISO 8601 repeating interval specification.
     * @var ?DateInterval
     */
    public $interval;

    /**
     * The minimum amount of instances as returned by the iterator.
     * @var int
     */
    public $recurrences;

    /**
     * The start date of the period.
     * @var ?DateTimeInterface
     */
    public $start;

    /**
     * Exclude start date, used in `DatePeriod::__construct`.
     * @var int
     */
    public const EXCLUDE_START_DATE = UNKNOWN;

    /**
     * Include end date, used in `DatePeriod::__construct`.
     * @var int
     */
    public const INCLUDE_END_DATE = UNKNOWN;

    /**
     * Creates a new DatePeriod object
     * @param mixed $start The start date of the period. Included by default in the result set.
     * @param mixed $interval The interval between recurrences within the period.
     * @param mixed $end The end date of the period. Excluded by default from the result set.
     * @param mixed $options A bit field which can be used to control certain behaviour with start-
     *     and end- dates.
     * @link https://www.php.net/manual/en/dateperiod.construct.php
     */
    public function __construct($start, $interval = null, $end = null, $options = null) {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Reconstruct the object from its exported state.
     */
    public static function __set_state(array $array): DatePeriod {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * **Deprecated since 8.5.** this method is obsolete, as serialization hooks are provided by
     *     __unserialize() and __serialize()
     * Restore internal state after deserialization.
     */
    public function __wakeup(): void {}

    /**
     * Creates a new DatePeriod object from an ISO8601 string
     * @param string $specification A subset of the ISO 8601 repeating interval specification.
     * @param int $options A bit field which can be used to control certain behaviour with start- and
     *     end- dates.
     * @return static Creates a new DatePeriod object.
     * @link https://www.php.net/manual/en/dateperiod.createfromiso8601string.php
     */
    public static function createFromISO8601String(string $specification, int $options = 0): static {}

    /**
     * Gets the interval
     * @return DateInterval Returns a `DateInterval` `object`
     * @link https://www.php.net/manual/en/dateperiod.getdateinterval.php
     */
    public function getDateInterval(): DateInterval {}

    /**
     * Gets the end date
     * @return ?DateTimeInterface Returns `null` if the `DatePeriod` does not have an end date. For
     *     example, when initialized with the `recurrences` parameter, or the `isostr` parameter without
     *     an end date.
     * @link https://www.php.net/manual/en/dateperiod.getenddate.php
     */
    public function getEndDate(): ?DateTimeInterface {}

    /**
     * Iterate through the dates in this period.
     */
    public function getIterator(): Iterator {}

    /**
     * Gets the number of recurrences
     * @return ?int The number of recurrences as set by explicitly passing the `$recurrences` to the
     *     constructor of the `DatePeriod` class, or `null` otherwise.
     * @link https://www.php.net/manual/en/dateperiod.getrecurrences.php
     */
    public function getRecurrences(): ?int {}

    /**
     * Gets the start date
     * @return DateTimeInterface Returns a `DateTimeImmutable` `object` when the `DatePeriod` is
     *     initialized with a `DateTimeImmutable` `object` as the `start` parameter.
     * @link https://www.php.net/manual/en/dateperiod.getstartdate.php
     */
    public function getStartDate(): DateTimeInterface {}
}

/**
 * Thrown by `DateTime::getTimestamp`, `DateTimeImmutable::getTimestamp`, and
 *     `date_timestamp_get`, on 32-bit platforms if the date object represents a date outside of the
 *     32-bit signed range.
 * @link https://www.php.net/manual/en/class.daterangeerror.php
 */
class DateRangeError extends DateError {}

/**
 * Representation of date and time.
 * @link https://www.php.net/manual/en/class.datetime.php
 */
class DateTime
{
    /**
     * Returns new DateTime object
     * @param ?DateTimeZone $timezone A `DateTimeZone` object representing the timezone of `datetime`.
     * @return mixed Returns a new DateTime instance.
     * @link https://www.php.net/manual/en/datetime.construct.php
     */
    public function __construct(string $datetime = 'now', ?DateTimeZone $timezone = NULL) {}

    /**
     * Serialize a DateTime
     * @return array The serialized representation of the `DateTime` object.
     * @link https://www.php.net/manual/en/datetime.serialize.php
     */
    public function __serialize(): array {}

    /**
     * The __set_state handler
     * @param array $array Initialization array.
     * @return DateTime Returns a new instance of a DateTime object.
     * @link https://www.php.net/manual/en/datetime.set-state.php
     */
    public static function __set_state(array $array): DateTime {}

    /**
     * Unserialize an Datetime
     * @param array $data The serialized `DateTime`.
     * @link https://www.php.net/manual/en/datetime.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * **Deprecated since 8.5.** this method is obsolete, as serialization hooks are provided by
     *     __unserialize() and __serialize()
     * The __wakeup handler
     * @return void Initializes a DateTime object.
     * @link https://www.php.net/manual/en/datetime.wakeup.php
     */
    public function __wakeup(): void {}

    /**
     * Modifies a DateTime object, with added amount of days, months, years, hours, minutes and
     *     seconds
     * @param DateInterval $interval A `DateInterval` object
     * @link https://www.php.net/manual/en/datetime.add.php
     */
    public function add(DateInterval $interval): DateTime {}

    /**
     * Parses a time string according to a specified format
     * @return DateTime|false Returns a new DateTime instanceReturns false on failure..
     * @link https://www.php.net/manual/en/datetime.createfromformat.php
     */
    public static function createFromFormat(string $format, string $datetime, ?DateTimeZone $timezone = NULL): DateTime|false {}

    /**
     * Returns new DateTime instance encapsulating the given DateTimeImmutable object
     * @param DateTimeImmutable $object The immutable `DateTimeImmutable` object that needs to be
     *     converted to a mutable version. This object is not modified, but instead a new `DateTime`
     *     instance is created containing the same date, time, and timezone information.
     * @return static Returns a new `DateTime` instance.
     * @link https://www.php.net/manual/en/datetime.createfromimmutable.php
     */
    public static function createFromImmutable(DateTimeImmutable $object): static {}

    /**
     * Returns new DateTime object encapsulating the given DateTimeInterface object
     * @param DateTimeInterface $object The `DateTimeInterface` object that needs to be converted to a
     *     mutable version. This object is not modified, but instead a new `DateTime` object is created
     *     containing the same date, time, and timezone information.
     * @return DateTime Returns a new `DateTime` instance.
     * @link https://www.php.net/manual/en/datetime.createfrominterface.php
     */
    public static function createFromInterface(DateTimeInterface $object): DateTime {}

    /**
     * Creates an instance from a Unix timestamp
     * @param int|float $timestamp Unix timestamp representing the date. A `float` value is also
     *     accepted which allows for microsecond precision.
     * @return static Returns a new `DateTime` instance.
     * @link https://www.php.net/manual/en/datetime.createfromtimestamp.php
     */
    public static function createFromTimestamp(int|float $timestamp): static {}

    /**
     * Returns the difference between two DateTime objects
     * @param DateTimeInterface $targetObject The date to compare to.
     * @param bool $absolute Should the interval be forced to be positive?
     * @return DateInterval The `DateInterval` object represents the difference between the two dates.
     * @link https://www.php.net/manual/en/datetime.diff.php
     */
    public function diff(DateTimeInterface $targetObject, bool $absolute = false): DateInterval {}

    /**
     * Returns date formatted according to given format
     * @param string $format The format of the outputted date `string`. See the formatting options
     *     below. There are also several predefined date constants that may be used instead, so for
     *     example `DATE_RSS` contains the format string `'D, d M Y H:i:s'`.
     * @return string Returns the formatted date string on success.
     * @link https://www.php.net/manual/en/datetime.format.php
     */
    public function format(string $format): string {}

    /**
     * `DateTimeImmutable::getLastErrors`
     * @link https://www.php.net/manual/en/datetime.getlasterrors.php
     */
    public static function getLastErrors(): array|false {}

    /**
     * Gets the microsecond part of the Unix timestamp
     * @return int Returns the microsecond part of the Unix timestamp representing the date.
     * @link https://www.php.net/manual/en/datetimeinterface.getmicrosecond.php
     */
    public function getMicrosecond(): int {}

    /**
     * Returns the timezone offset
     * @return int Returns the timezone offset in seconds from UTC on success.
     * @link https://www.php.net/manual/en/datetime.getoffset.php
     */
    public function getOffset(): int {}

    /**
     * Gets the Unix timestamp
     * @return int Returns the Unix timestamp representing the date.
     * @link https://www.php.net/manual/en/datetime.gettimestamp.php
     */
    public function getTimestamp(): int {}

    /**
     * Return time zone relative to given DateTime
     * @return DateTimeZone|false Returns a `DateTimeZone` object on success Returns false on
     *     failure..
     * @link https://www.php.net/manual/en/datetime.gettimezone.php
     */
    public function getTimezone(): DateTimeZone|false {}

    /**
     * Alters the timestamp
     * @return DateTime Returns `DateTime` on success.
     * @link https://www.php.net/manual/en/datetime.modify.php
     */
    public function modify(string $modifier): DateTime {}

    /**
     * Sets the date
     * @param int $year Year of the date.
     * @param int $month Month of the date.
     * @param int $day Day of the date.
     * @link https://www.php.net/manual/en/datetime.setdate.php
     */
    public function setDate(int $year, int $month, int $day): DateTime {}

    /**
     * Sets the ISO date
     * @param int $year Year of the date.
     * @param int $week Week of the date.
     * @param int $dayOfWeek The ISO day of the week, from 1 (Monday) to 7 (Sunday). Values outside
     *     this range are adjusted into other weeks.
     * @link https://www.php.net/manual/en/datetime.setisodate.php
     */
    public function setISODate(int $year, int $week, int $dayOfWeek = 1): DateTime {}

    /**
     * Sets microsecond part of the time
     * @param int $microsecond The microsecond value to set (`0` to `999999`).
     * @link https://www.php.net/manual/en/datetime.setmicrosecond.php
     */
    public function setMicrosecond(int $microsecond): static {}

    /**
     * Sets the time
     * @param int $hour Hour of the time.
     * @param int $minute Minute of the time.
     * @param int $second Second of the time.
     * @param int $microsecond Microsecond of the time.
     * @link https://www.php.net/manual/en/datetime.settime.php
     */
    public function setTime(int $hour, int $minute, int $second = 0, int $microsecond = 0): DateTime {}

    /**
     * Sets the date and time based on an Unix timestamp
     * @param int $timestamp Unix timestamp representing the date. Setting timestamps outside the
     *     range of `integer` is possible by using `DateTimeImmutable::modify` with the `@` format.
     * @link https://www.php.net/manual/en/datetime.settimestamp.php
     */
    public function setTimestamp(int $timestamp): DateTime {}

    /**
     * Sets the time zone for the DateTime object
     * @param DateTimeZone $timezone A `DateTimeZone` object representing the desired time zone.
     * @return DateTime Returns the `DateTime` object for method chaining. The underlying
     *     point-in-time is not changed when calling this method.
     * @link https://www.php.net/manual/en/datetime.settimezone.php
     */
    public function setTimezone(DateTimeZone $timezone): DateTime {}

    /**
     * Subtracts an amount of days, months, years, hours, minutes and seconds from a DateTime object
     * @param DateInterval $interval A `DateInterval` object
     * @link https://www.php.net/manual/en/datetime.sub.php
     */
    public function sub(DateInterval $interval): DateTime {}
}

/**
 * Representation of date and time.
 * @link https://www.php.net/manual/en/class.datetimeimmutable.php
 */
class DateTimeImmutable
{
    /**
     * Returns new DateTimeImmutable object
     * @param ?DateTimeZone $timezone A `DateTimeZone` object representing the timezone of `datetime`.
     * @return mixed Returns a new DateTimeImmutable instance.
     * @link https://www.php.net/manual/en/datetimeimmutable.construct.php
     */
    public function __construct(string $datetime = 'now', ?DateTimeZone $timezone = NULL) {}

    /**
     * Serialize a DateTime
     * @return array The serialized representation of the `DateTime` object.
     * @link https://www.php.net/manual/en/datetime.serialize.php
     */
    public function __serialize(): array {}

    /**
     * The __set_state handler
     * @param array $array Initialization array.
     * @return DateTimeImmutable Returns a new instance of a DateTimeImmutable object.
     * @link https://www.php.net/manual/en/datetimeimmutable.set-state.php
     */
    public static function __set_state(array $array): DateTimeImmutable {}

    /**
     * Unserialize an Datetime
     * @param array $data The serialized `DateTime`.
     * @link https://www.php.net/manual/en/datetime.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * **Deprecated since 8.5.** this method is obsolete, as serialization hooks are provided by
     *     __unserialize() and __serialize()
     * The __wakeup handler
     * @return void Initializes a DateTime object.
     * @link https://www.php.net/manual/en/datetime.wakeup.php
     */
    public function __wakeup(): void {}

    /**
     * Returns a new object, with added amount of days, months, years, hours, minutes and seconds
     * @param DateInterval $interval A `DateInterval` object
     * @link https://www.php.net/manual/en/datetimeimmutable.add.php
     */
    public function add(DateInterval $interval): DateTimeImmutable {}

    /**
     * Parses a time string according to a specified format
     * @param string $format The format that the passed in `string` should be in. See the formatting
     *     options below. In most cases, the same letters as for the `date` can be used.
     * @param string $datetime String representing the time.
     * @param ?DateTimeZone $timezone A `DateTimeZone` object representing the desired time zone.
     * @return DateTimeImmutable|false Returns a new DateTimeImmutable instanceReturns false on
     *     failure..
     * @link https://www.php.net/manual/en/datetimeimmutable.createfromformat.php
     */
    public static function createFromFormat(string $format, string $datetime, ?DateTimeZone $timezone = NULL): DateTimeImmutable|false {}

    /**
     * Returns new DateTimeImmutable object encapsulating the given DateTimeInterface object
     * @param DateTimeInterface $object The `DateTimeInterface` object that needs to be converted to
     *     an immutable version. This object is not modified, but instead a new `DateTimeImmutable` object
     *     is created containing the same date, time, and timezone information.
     * @return DateTimeImmutable Returns a new `DateTimeImmutable` instance.
     * @link https://www.php.net/manual/en/datetimeimmutable.createfrominterface.php
     */
    public static function createFromInterface(DateTimeInterface $object): DateTimeImmutable {}

    /**
     * Returns new DateTimeImmutable instance encapsulating the given DateTime object
     * @param DateTime $object The mutable `DateTime` object that you want to convert to an immutable
     *     version. This object is not modified, but instead a new `DateTimeImmutable` instance is created
     *     containing the same date time and timezone information.
     * @return static Returns a new `DateTimeImmutable` instance.
     * @link https://www.php.net/manual/en/datetimeimmutable.createfrommutable.php
     */
    public static function createFromMutable(DateTime $object): static {}

    /**
     * Creates an instance from a Unix timestamp
     * @param int|float $timestamp Unix timestamp representing the date. A `float` value is also
     *     accepted which allows for microsecond precision.
     * @return static Returns a new `DateTimeImmutable` instance.
     * @link https://www.php.net/manual/en/datetimeimmutable.createfromtimestamp.php
     */
    public static function createFromTimestamp(int|float $timestamp): static {}

    /**
     * Returns the difference between two DateTime objects
     * @param DateTimeInterface $targetObject The date to compare to.
     * @param bool $absolute Should the interval be forced to be positive?
     * @return DateInterval The `DateInterval` object represents the difference between the two dates.
     * @link https://www.php.net/manual/en/datetime.diff.php
     */
    public function diff(DateTimeInterface $targetObject, bool $absolute = false): DateInterval {}

    /**
     * Returns date formatted according to given format
     * @param string $format The format of the outputted date `string`. See the formatting options
     *     below. There are also several predefined date constants that may be used instead, so for
     *     example `DATE_RSS` contains the format string `'D, d M Y H:i:s'`.
     * @return string Returns the formatted date string on success.
     * @link https://www.php.net/manual/en/datetime.format.php
     */
    public function format(string $format): string {}

    /**
     * Returns the warnings and errors
     * @return array|false Returns array containing info about warnings and errors, or `false` if
     *     there are neither warnings nor errors.
     * @link https://www.php.net/manual/en/datetimeimmutable.getlasterrors.php
     */
    public static function getLastErrors(): array|false {}

    /**
     * Gets the microsecond part of the Unix timestamp
     * @return int Returns the microsecond part of the Unix timestamp representing the date.
     * @link https://www.php.net/manual/en/datetimeinterface.getmicrosecond.php
     */
    public function getMicrosecond(): int {}

    /**
     * Returns the timezone offset
     * @return int Returns the timezone offset in seconds from UTC on success.
     * @link https://www.php.net/manual/en/datetime.getoffset.php
     */
    public function getOffset(): int {}

    /**
     * Gets the Unix timestamp
     * @return int Returns the Unix timestamp representing the date.
     * @link https://www.php.net/manual/en/datetime.gettimestamp.php
     */
    public function getTimestamp(): int {}

    /**
     * Return time zone relative to given DateTime
     * @return DateTimeZone|false Returns a `DateTimeZone` object on success Returns false on
     *     failure..
     * @link https://www.php.net/manual/en/datetime.gettimezone.php
     */
    public function getTimezone(): DateTimeZone|false {}

    /**
     * Creates a new object with modified timestamp
     * @return DateTimeImmutable Returns `DateTimeImmutable` on success.
     * @link https://www.php.net/manual/en/datetimeimmutable.modify.php
     */
    public function modify(string $modifier): DateTimeImmutable {}

    /**
     * Sets the date
     * @param int $year Year of the date.
     * @param int $month Month of the date.
     * @param int $day Day of the date.
     * @link https://www.php.net/manual/en/datetimeimmutable.setdate.php
     */
    public function setDate(int $year, int $month, int $day): DateTimeImmutable {}

    /**
     * Sets the ISO date
     * @param int $year Year of the date.
     * @param int $week Week of the date.
     * @param int $dayOfWeek The ISO day of the week, from 1 (Monday) to 7 (Sunday). Values outside
     *     this range are adjusted into other weeks.
     * @link https://www.php.net/manual/en/datetimeimmutable.setisodate.php
     */
    public function setISODate(int $year, int $week, int $dayOfWeek = 1): DateTimeImmutable {}

    /**
     * Sets microsecond part of the time
     * @param int $microsecond The microsecond value to set (`0` to `999999`).
     * @link https://www.php.net/manual/en/datetimeimmutable.setmicrosecond.php
     */
    public function setMicrosecond(int $microsecond): static {}

    /**
     * Sets the time
     * @param int $hour Hour of the time.
     * @param int $minute Minute of the time.
     * @param int $second Second of the time.
     * @param int $microsecond Microsecond of the time.
     * @link https://www.php.net/manual/en/datetimeimmutable.settime.php
     */
    public function setTime(int $hour, int $minute, int $second = 0, int $microsecond = 0): DateTimeImmutable {}

    /**
     * Sets the date and time based on a Unix timestamp
     * @param int $timestamp Unix timestamp representing the date. Setting timestamps outside the
     *     range of `integer` is possible by using `DateTimeImmutable::modify` with the `@` format.
     * @link https://www.php.net/manual/en/datetimeimmutable.settimestamp.php
     */
    public function setTimestamp(int $timestamp): DateTimeImmutable {}

    /**
     * Sets the time zone
     * @param DateTimeZone $timezone A `DateTimeZone` object representing the desired time zone.
     * @return DateTimeImmutable Returns a new modified `DateTimeImmutable` object for method
     *     chaining. The underlying point-in-time is not changed when calling this method.
     * @link https://www.php.net/manual/en/datetimeimmutable.settimezone.php
     */
    public function setTimezone(DateTimeZone $timezone): DateTimeImmutable {}

    /**
     * Subtracts an amount of days, months, years, hours, minutes and seconds
     * @param DateInterval $interval A `DateInterval` object
     * @link https://www.php.net/manual/en/datetimeimmutable.sub.php
     */
    public function sub(DateInterval $interval): DateTimeImmutable {}
}

/**
 * DateTimeInterface was created so that parameter, return, or property type declarations may
 *     accept either `DateTimeImmutable` or `DateTime` as a value. It is not possible to implement
 *     this interface with userland classes.
 * @link https://www.php.net/manual/en/class.datetimeinterface.php
 */
interface DateTimeInterface
{
    /**
     * Atom (example: 2005-08-15T15:52:01+00:00); compatible with ISO-8601, RFC
     * 3339, and XML Schema
     * @var string
     */
    public const ATOM = UNKNOWN;

    /**
     * HTTP Cookies (example: Monday, 15-Aug-2005 15:52:01 UTC)
     * @var string
     */
    public const COOKIE = UNKNOWN;

    /**
     * ISO-8601-like (example: 2005-08-15T15:52:01+0000)
     * @var string
     */
    public const ISO8601 = UNKNOWN;

    /**
     * ISO-8601 Expanded (example: +10191-07-26T08:59:52+01:00)
     * @var string
     */
    public const ISO8601_EXPANDED = UNKNOWN;

    /**
     * RFC 1036 (example: Mon, 15 Aug 05 15:52:01 +0000)
     * @var string
     */
    public const RFC1036 = UNKNOWN;

    /**
     * RFC 1123 (example: Mon, 15 Aug 2005 15:52:01 +0000)
     * @var string
     */
    public const RFC1123 = UNKNOWN;

    /**
     * RFC 2822 (example: Mon, 15 Aug 2005 15:52:01 +0000)
     * @var string
     */
    public const RFC2822 = UNKNOWN;

    /**
     * Same as `DATE_ATOM`
     * @var string
     */
    public const RFC3339 = UNKNOWN;

    /**
     * RFC 3339 EXTENDED format (example: 2005-08-15T15:52:01.000+00:00)
     * @var string
     */
    public const RFC3339_EXTENDED = UNKNOWN;

    /**
     * RFC 7231 (since PHP 7.0.19 and 7.1.5) (example: Sat, 30 Apr 2016 17:52:13
     * GMT)
     * @var string
     */
    public const RFC7231 = UNKNOWN;

    /**
     * RFC 822 (example: Mon, 15 Aug 05 15:52:01 +0000)
     * @var string
     */
    public const RFC822 = UNKNOWN;

    /**
     * RFC 850 (example: Monday, 15-Aug-05 15:52:01 UTC)
     * @var string
     */
    public const RFC850 = UNKNOWN;

    /**
     * RSS (example: Mon, 15 Aug 2005 15:52:01 +0000)
     * @var string
     */
    public const RSS = UNKNOWN;

    /**
     * World Wide Web Consortium (example: 2005-08-15T15:52:01+00:00)
     * @var string
     */
    public const W3C = UNKNOWN;

    /**
     * Serialize a DateTime
     * @return array The serialized representation of the `DateTime` object.
     * @link https://www.php.net/manual/en/datetime.serialize.php
     */
    public function __serialize(): array;

    /**
     * Unserialize an Datetime
     * @param array $data The serialized `DateTime`.
     * @link https://www.php.net/manual/en/datetime.unserialize.php
     */
    public function __unserialize(array $data): void;

    /**
     * **Deprecated since 8.5.** this method is obsolete, as serialization hooks are provided by
     *     __unserialize() and __serialize()
     * The __wakeup handler
     * @return void Initializes a DateTime object.
     * @link https://www.php.net/manual/en/datetime.wakeup.php
     */
    public function __wakeup(): void;

    /**
     * Returns the difference between two DateTime objects
     * @param DateTimeInterface $targetObject The date to compare to.
     * @param bool $absolute Should the interval be forced to be positive?
     * @return DateInterval The `DateInterval` object represents the difference between the two dates.
     * @link https://www.php.net/manual/en/datetime.diff.php
     */
    public function diff(DateTimeInterface $targetObject, bool $absolute = false): DateInterval;

    /**
     * Returns date formatted according to given format
     * @param string $format The format of the outputted date `string`. See the formatting options
     *     below. There are also several predefined date constants that may be used instead, so for
     *     example `DATE_RSS` contains the format string `'D, d M Y H:i:s'`.
     * @return string Returns the formatted date string on success.
     * @link https://www.php.net/manual/en/datetime.format.php
     */
    public function format(string $format): string;

    /**
     * Gets the microsecond part of the Unix timestamp
     * @return int Returns the microsecond part of the Unix timestamp representing the date.
     * @link https://www.php.net/manual/en/datetimeinterface.getmicrosecond.php
     */
    public function getMicrosecond(): int;

    /**
     * Returns the timezone offset
     * @return int Returns the timezone offset in seconds from UTC on success.
     * @link https://www.php.net/manual/en/datetime.getoffset.php
     */
    public function getOffset(): int;

    /**
     * Gets the Unix timestamp
     * @return int Returns the Unix timestamp representing the date.
     * @link https://www.php.net/manual/en/datetime.gettimestamp.php
     */
    public function getTimestamp(): int;

    /**
     * Return time zone relative to given DateTime
     * @return DateTimeZone|false Returns a `DateTimeZone` object on success Returns false on
     *     failure..
     * @link https://www.php.net/manual/en/datetime.gettimezone.php
     */
    public function getTimezone(): DateTimeZone|false;
}

/**
 * Representation of time zone.
 * @link https://www.php.net/manual/en/class.datetimezone.php
 */
class DateTimeZone
{
    /**
     * Africa time zones.
     * @var int
     */
    public const AFRICA = UNKNOWN;

    /**
     * All time zones.
     * @var int
     */
    public const ALL = UNKNOWN;

    /**
     * All time zones including backwards compatible.
     * @var int
     */
    public const ALL_WITH_BC = UNKNOWN;

    /**
     * America time zones.
     * @var int
     */
    public const AMERICA = UNKNOWN;

    /**
     * Antarctica time zones.
     * @var int
     */
    public const ANTARCTICA = UNKNOWN;

    /**
     * Arctic time zones.
     * @var int
     */
    public const ARCTIC = UNKNOWN;

    /**
     * Asia time zones.
     * @var int
     */
    public const ASIA = UNKNOWN;

    /**
     * Atlantic time zones.
     * @var int
     */
    public const ATLANTIC = UNKNOWN;

    /**
     * Australia time zones.
     * @var int
     */
    public const AUSTRALIA = UNKNOWN;

    /**
     * Europe time zones.
     * @var int
     */
    public const EUROPE = UNKNOWN;

    /**
     * Indian time zones.
     * @var int
     */
    public const INDIAN = UNKNOWN;

    /**
     * Pacific time zones.
     * @var int
     */
    public const PACIFIC = UNKNOWN;

    /**
     * Time zones per country.
     * @var int
     */
    public const PER_COUNTRY = UNKNOWN;

    /**
     * UTC time zones.
     * @var int
     */
    public const UTC = UNKNOWN;

    /**
     * Creates new DateTimeZone object
     * @param string $timezone One of the supported timezone names, an offset value (+0200), or a
     *     timezone abbreviation (BST).
     * @return mixed Returns `DateTimeZone` on success.
     * @link https://www.php.net/manual/en/datetimezone.construct.php
     */
    public function __construct(string $timezone) {}

    /**
     * Return the state to save when serializing this object.
     */
    public function __serialize(): array {}

    /**
     * Reconstruct the object from its exported state.
     */
    public static function __set_state(array $array): DateTimeZone {}

    /**
     * Restore the object from the array returned by `__serialize()`.
     */
    public function __unserialize(array $data): void {}

    /**
     * **Deprecated since 8.5.** this method is obsolete, as serialization hooks are provided by
     *     __unserialize() and __serialize()
     * Restore internal state after deserialization.
     */
    public function __wakeup(): void {}

    /**
     * Returns location information for a timezone
     * @return array|false Returns an array containing location information for a timezone identifier.
     *     Returns `false` if the `DateTimeZone` object represents a UTC offset or a timezone
     *     abbreviation.
     * @link https://www.php.net/manual/en/datetimezone.getlocation.php
     */
    public function getLocation(): array|false {}

    /**
     * Returns the name of the timezone
     * @return string Depending on zone type, UTC offset (type 1), timezone abbreviation (type 2), and
     *     timezone identifiers as published in the IANA timezone database (type 3), the descriptor string
     *     to create a new `DateTimeZone` object with the same offset and/or rules.
     * @link https://www.php.net/manual/en/datetimezone.getname.php
     */
    public function getName(): string {}

    /**
     * Returns the timezone offset from GMT
     * @param DateTimeInterface $datetime DateTime that contains the date/time to compute the offset
     *     from.
     * @return int Returns time zone offset in seconds.
     * @link https://www.php.net/manual/en/datetimezone.getoffset.php
     */
    public function getOffset(DateTimeInterface $datetime): int {}

    /**
     * Returns all transitions for the timezone
     * @param int $timestampBegin Begin timestamp.
     * @param int $timestampEnd End timestamp.
     * @return array|false Returns a numerically indexed array of transition arrays on success,
     *     Returns false on failure.. DateTimeZone objects wrapping type 1 (UTC offsets) and type 2
     *     (abbreviations) do not contain any transitions, and calling this method on them will return
     *     `false`.
     * @link https://www.php.net/manual/en/datetimezone.gettransitions.php
     */
    public function getTransitions(int $timestampBegin = PHP_INT_MIN, int $timestampEnd = 2147483647): array|false {}

    /**
     * Returns associative array containing dst, offset and the timezone name
     * @return array Returns the array of timezone abbreviations.
     * @link https://www.php.net/manual/en/datetimezone.listabbreviations.php
     */
    public static function listAbbreviations(): array {}

    /**
     * Returns a numerically indexed array containing all defined timezone identifiers
     * @param int $timezoneGroup One of the `DateTimeZone` class constants (or a combination).
     * @param ?string $countryCode A two-letter (uppercase) ISO 3166-1 compatible country code.
     * @return array Returns the array of timezone identifiers. Only non-outdated items are returned.
     *     To get all, including outdated timezone identifiers, use the `DateTimeZone::ALL_WITH_BC` as
     *     value for `timezoneGroup`.
     * @link https://www.php.net/manual/en/datetimezone.listidentifiers.php
     */
    public static function listIdentifiers(int $timezoneGroup = DateTimeZone::ALL, ?string $countryCode = NULL): array {}
}

/**
 * Hours as floating point number (example `8.75`)
 * @var int
 */
const SUNFUNCS_RET_DOUBLE = UNKNOWN;

/**
 * Hours:minutes (example: `08:02`)
 * @var int
 */
const SUNFUNCS_RET_STRING = UNKNOWN;

/**
 * Timestamp
 * @var int
 */
const SUNFUNCS_RET_TIMESTAMP = UNKNOWN;

/**
 * Validate a Gregorian date
 * @param int $month The month is between 1 and 12 inclusive.
 * @param int $day The day is within the allowed number of days for the given `month`. Leap
 *     `year`s are taken into consideration.
 * @param int $year The year is between 1 and 32767 inclusive.
 * @return bool Returns `true` if the date given is valid; otherwise returns `false`.
 * @link https://www.php.net/manual/en/function.checkdate.php
 */
function checkdate(int $month, int $day, int $year): bool {}

/**
 * Format a Unix timestamp
 * @param string $format Format accepted by `DateTimeInterface::format`.
 * @return string Returns a formatted date string.
 * @link https://www.php.net/manual/en/function.date.php
 */
function date(string $format, ?int $timestamp = NULL): string {}

/**
 * Modifies a DateTime object, with added amount of days, months, years, hours, minutes and
 *     seconds
 * @param DateInterval $interval A `DateInterval` object
 * @link https://www.php.net/manual/en/datetime.add.php
 */
function date_add(DateTime $object, DateInterval $interval): DateTime {}

/**
 * create a new `DateTime` object
 * @return DateTime|false Returns a new DateTime instance Returns false on failure.
 * @link https://www.php.net/manual/en/function.date-create.php
 */
function date_create(string $datetime = 'now', ?DateTimeZone $timezone = NULL): DateTime|false {}

/**
 * Parses a time string according to a specified format
 * @return DateTime|false Returns a new DateTime instanceReturns false on failure..
 * @link https://www.php.net/manual/en/datetime.createfromformat.php
 */
function date_create_from_format(string $format, string $datetime, ?DateTimeZone $timezone = NULL): DateTime|false {}

/**
 * Returns new DateTimeImmutable object
 * @param ?DateTimeZone $timezone A `DateTimeZone` object representing the timezone of `datetime`.
 * @return DateTimeImmutable|false Returns a new DateTimeImmutable instance.
 * @link https://www.php.net/manual/en/datetimeimmutable.construct.php
 */
function date_create_immutable(string $datetime = 'now', ?DateTimeZone $timezone = NULL): DateTimeImmutable|false {}

/**
 * Parses a time string according to a specified format
 * @param string $format The format that the passed in `string` should be in. See the formatting
 *     options below. In most cases, the same letters as for the `date` can be used.
 * @param string $datetime String representing the time.
 * @param ?DateTimeZone $timezone A `DateTimeZone` object representing the desired time zone.
 * @return DateTimeImmutable|false Returns a new DateTimeImmutable instanceReturns false on
 *     failure..
 * @link https://www.php.net/manual/en/datetimeimmutable.createfromformat.php
 */
function date_create_immutable_from_format(string $format, string $datetime, ?DateTimeZone $timezone = NULL): DateTimeImmutable|false {}

/**
 * Sets the date
 * @param int $year Year of the date.
 * @param int $month Month of the date.
 * @param int $day Day of the date.
 * @link https://www.php.net/manual/en/datetime.setdate.php
 */
function date_date_set(DateTime $object, int $year, int $month, int $day): DateTime {}

/**
 * Gets the default timezone used by all date/time functions in a script
 * @return string Returns a `string`.
 * @link https://www.php.net/manual/en/function.date-default-timezone-get.php
 */
function date_default_timezone_get(): string {}

/**
 * Sets the default timezone used by all date/time functions in a script
 * @param string $timezoneId The timezone identifier, like `UTC`, `Africa/Lagos`,
 *     `Asia/Hong_Kong`, or `Europe/Lisbon`. The list of valid identifiers is available in the .
 * @return bool This function returns `false` if the `timezoneId` isn't valid, or `true`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.date-default-timezone-set.php
 */
function date_default_timezone_set(string $timezoneId): bool {}

/**
 * Returns the difference between two DateTime objects
 * @param DateTimeInterface $baseObject Procedural style only: The date and time to compare from.
 * @param DateTimeInterface $targetObject The date to compare to.
 * @param bool $absolute Should the interval be forced to be positive?
 * @return DateInterval The `DateInterval` object represents the difference between the two dates.
 * @link https://www.php.net/manual/en/datetime.diff.php
 */
function date_diff(DateTimeInterface $baseObject, DateTimeInterface $targetObject, bool $absolute = false): DateInterval {}

/**
 * Returns date formatted according to given format
 * @param string $format The format of the outputted date `string`. See the formatting options
 *     below. There are also several predefined date constants that may be used instead, so for
 *     example `DATE_RSS` contains the format string `'D, d M Y H:i:s'`.
 * @return string Returns the formatted date string on success.
 * @link https://www.php.net/manual/en/datetime.format.php
 */
function date_format(DateTimeInterface $object, string $format): string {}

/**
 * `DateTimeImmutable::getLastErrors`
 * @link https://www.php.net/manual/en/function.date-get-last-errors.php
 */
function date_get_last_errors(): array|false {}

/**
 * `DateInterval::createFromDateString`
 * @link https://www.php.net/manual/en/function.date-interval-create-from-date-string.php
 */
function date_interval_create_from_date_string(string $datetime): DateInterval|false {}

/**
 * `DateInterval::format`
 * @link https://www.php.net/manual/en/function.date-interval-format.php
 */
function date_interval_format(DateInterval $object, string $format): string {}

/**
 * Sets the ISO date
 * @param int $year Year of the date.
 * @param int $week Week of the date.
 * @param int $dayOfWeek The ISO day of the week, from 1 (Monday) to 7 (Sunday). Values outside
 *     this range are adjusted into other weeks.
 * @link https://www.php.net/manual/en/datetime.setisodate.php
 */
function date_isodate_set(DateTime $object, int $year, int $week, int $dayOfWeek = 1): DateTime {}

/**
 * Alters the timestamp
 * @return DateTime|false Returns `DateTime` on success.
 * @link https://www.php.net/manual/en/datetime.modify.php
 */
function date_modify(DateTime $object, string $modifier): DateTime|false {}

/**
 * Returns the timezone offset
 * @return int Returns the timezone offset in seconds from UTC on success.
 * @link https://www.php.net/manual/en/datetime.getoffset.php
 */
function date_offset_get(DateTimeInterface $object): int {}

/**
 * Returns associative array with detailed info about given date/time
 * @param string $datetime Date/time in format accepted by `DateTimeImmutable::__construct`.
 * @return array Returns `array` with information about the parsed date/time.
 * @link https://www.php.net/manual/en/function.date-parse.php
 */
function date_parse(string $datetime): array {}

/**
 * Get info about given date formatted according to the specified format
 * @param string $format Documentation on how the `format` is used, please refer to the
 *     documentation of `DateTimeImmutable::createFromFormat`. The same rules apply.
 * @param string $datetime String representing the date/time.
 * @return array Returns associative array with detailed info about given date/time.
 * @link https://www.php.net/manual/en/function.date-parse-from-format.php
 */
function date_parse_from_format(string $format, string $datetime): array {}

/**
 * Subtracts an amount of days, months, years, hours, minutes and seconds from a DateTime object
 * @param DateInterval $interval A `DateInterval` object
 * @link https://www.php.net/manual/en/datetime.sub.php
 */
function date_sub(DateTime $object, DateInterval $interval): DateTime {}

/**
 * Returns an array with information about sunset/sunrise and twilight begin/end
 * @param int $timestamp Unix timestamp.
 * @param float $latitude Latitude in degrees.
 * @param float $longitude Longitude in degrees.
 * @return array Returns an array whose structure is detailed in the following list:
 * @link https://www.php.net/manual/en/function.date-sun-info.php
 */
function date_sun_info(int $timestamp, float $latitude, float $longitude): array {}

/**
 * **Deprecated since 8.1.** use date_sun_info() instead
 * Returns time of sunrise for a given day and location
 * @param int $timestamp The `timestamp` of the day from which the sunrise time is taken.
 * @param int $returnFormat `returnFormat` constants constant description example
 *     SUNFUNCS_RET_STRING returns the result as `string` 16:46 SUNFUNCS_RET_DOUBLE returns the result
 *     as `float` 16.78243132 SUNFUNCS_RET_TIMESTAMP returns the result as `int` (timestamp)
 *     1095034606
 * @param ?float $latitude Defaults to North, pass in a negative value for South. See also:
 *     date.default_latitude
 * @param ?float $longitude Defaults to East, pass in a negative value for West. See also:
 *     date.default_longitude
 * @param ?float $zenith `zenith` is the angle between the center of the sun and a line
 *     perpendicular to earth's surface. It defaults to date.sunrise_zenith Common `zenith` angles
 *     Angle Description 90°50' Sunrise: the point where the sun becomes visible. 96° Civil
 *     twilight: conventionally used to signify the start of dawn.
 * @param ?float $utcOffset Specified in hours. The `utcOffset` is ignored, if `returnFormat` is
 *     `SUNFUNCS_RET_TIMESTAMP`.
 * @return string|int|float|false Returns the sunrise time in a specified `returnFormat` on
 *     successReturns false on failure.. One potential reason for failure is that the sun does not
 *     rise at all, which happens inside the polar circles for part of the year.
 * @link https://www.php.net/manual/en/function.date-sunrise.php
 */
function date_sunrise(int $timestamp, int $returnFormat = SUNFUNCS_RET_STRING, ?float $latitude = NULL, ?float $longitude = NULL, ?float $zenith = NULL, ?float $utcOffset = NULL): string|int|float|false {}

/**
 * **Deprecated since 8.1.** use date_sun_info() instead
 * Returns time of sunset for a given day and location
 * @param int $timestamp The `timestamp` of the day from which the sunset time is taken.
 * @param int $returnFormat `returnFormat` constants constant description example
 *     SUNFUNCS_RET_STRING returns the result as `string` 16:46 SUNFUNCS_RET_DOUBLE returns the result
 *     as `float` 16.78243132 SUNFUNCS_RET_TIMESTAMP returns the result as `int` (timestamp)
 *     1095034606
 * @param ?float $latitude Defaults to North, pass in a negative value for South. See also:
 *     date.default_latitude
 * @param ?float $longitude Defaults to East, pass in a negative value for West. See also:
 *     date.default_longitude
 * @param ?float $zenith `zenith` is the angle between the center of the sun and a line
 *     perpendicular to earth's surface. It defaults to date.sunset_zenith Common `zenith` angles
 *     Angle Description 90°50' Sunset: the point where the sun becomes invisible. 96° Civil
 *     twilight: conventionally used to signify the end of dusk.
 * @param ?float $utcOffset Specified in hours. The `utcOffset` is ignored, if `returnFormat` is
 *     `SUNFUNCS_RET_TIMESTAMP`.
 * @return string|int|float|false Returns the sunset time in a specified `returnFormat` on
 *     successReturns false on failure.. One potential reason for failure is that the sun does not set
 *     at all, which happens inside the polar circles for part of the year.
 * @link https://www.php.net/manual/en/function.date-sunset.php
 */
function date_sunset(int $timestamp, int $returnFormat = SUNFUNCS_RET_STRING, ?float $latitude = NULL, ?float $longitude = NULL, ?float $zenith = NULL, ?float $utcOffset = NULL): string|int|float|false {}

/**
 * Sets the time
 * @param int $hour Hour of the time.
 * @param int $minute Minute of the time.
 * @param int $second Second of the time.
 * @param int $microsecond Microsecond of the time.
 * @link https://www.php.net/manual/en/datetime.settime.php
 */
function date_time_set(DateTime $object, int $hour, int $minute, int $second = 0, int $microsecond = 0): DateTime {}

/**
 * Gets the Unix timestamp
 * @return int Returns the Unix timestamp representing the date.
 * @link https://www.php.net/manual/en/datetime.gettimestamp.php
 */
function date_timestamp_get(DateTimeInterface $object): int {}

/**
 * Sets the date and time based on an Unix timestamp
 * @param int $timestamp Unix timestamp representing the date. Setting timestamps outside the
 *     range of `integer` is possible by using `DateTimeImmutable::modify` with the `@` format.
 * @link https://www.php.net/manual/en/datetime.settimestamp.php
 */
function date_timestamp_set(DateTime $object, int $timestamp): DateTime {}

/**
 * Return time zone relative to given DateTime
 * @return DateTimeZone|false Returns a `DateTimeZone` object on success Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/datetime.gettimezone.php
 */
function date_timezone_get(DateTimeInterface $object): DateTimeZone|false {}

/**
 * Sets the time zone for the DateTime object
 * @param DateTimeZone $timezone A `DateTimeZone` object representing the desired time zone.
 * @return DateTime Returns the `DateTime` object for method chaining. The underlying
 *     point-in-time is not changed when calling this method.
 * @link https://www.php.net/manual/en/datetime.settimezone.php
 */
function date_timezone_set(DateTime $object, DateTimeZone $timezone): DateTime {}

/**
 * Get date/time information
 * @return array Returns an associative `array` of information related to the `timestamp`.
 *     Elements from the returned associative array are as follows:
 * @link https://www.php.net/manual/en/function.getdate.php
 */
function getdate(?int $timestamp = NULL): array {}

/**
 * Format a GMT/UTC date/time
 * @param string $format The format of the outputted date `string`. See the formatting options for
 *     the `date` function.
 * @return string Returns a formatted date string.
 * @link https://www.php.net/manual/en/function.gmdate.php
 */
function gmdate(string $format, ?int $timestamp = NULL): string {}

/**
 * Get Unix timestamp for a GMT date
 * @param int $hour The number of the hour relative to the start of the day determined by `month`,
 *     `day` and `year`. Negative values reference the hour before midnight of the day in question.
 *     Values greater than 23 reference the appropriate hour in the following day(s).
 * @param ?int $minute The number of the minute relative to the start of the `hour`. Negative
 *     values reference the minute in the previous hour. Values greater than 59 reference the
 *     appropriate minute in the following hour(s).
 * @param ?int $second The number of seconds relative to the start of the `minute`. Negative
 *     values reference the second in the previous minute. Values greater than 59 reference the
 *     appropriate second in the following minute(s).
 * @param ?int $month The number of the month relative to the end of the previous year. Values 1
 *     to 12 reference the normal calendar months of the year in question. Values less than 1
 *     (including negative values) reference the months in the previous year in reverse order, so 0 is
 *     December, -1 is November, etc.
 * @param ?int $day The number of the day relative to the end of the previous month. Values 1 to
 *     28, 29, 30 or 31 (depending upon the month) reference the normal days in the relevant month.
 * @param ?int $year The year
 * @return int|false Returns a `int` Unix timestamp on success, or `false` if the timestamp
 *     doesn't fit in a PHP integer.
 * @link https://www.php.net/manual/en/function.gmmktime.php
 */
function gmmktime(int $hour, ?int $minute = NULL, ?int $second = NULL, ?int $month = NULL, ?int $day = NULL, ?int $year = NULL): int|false {}

/**
 * **Deprecated since 8.1.** use IntlDateFormatter::format() instead
 * Format a GMT/UTC time/date according to locale settings
 * @param string $format See description in `strftime`.
 * @return string|false Returns a string formatted according to the given format string using the
 *     given `timestamp` or the current local time if no timestamp is given. Month and weekday names
 *     and other language dependent strings respect the current locale set with `setlocale`. On
 *     failure, `false` is returned.
 * @link https://www.php.net/manual/en/function.gmstrftime.php
 */
function gmstrftime(string $format, ?int $timestamp = NULL): string|false {}

/**
 * Format a local time/date part as integer
 * @return int|false Returns an `int` on success, Returns false on failure..
 * @link https://www.php.net/manual/en/function.idate.php
 */
function idate(string $format, ?int $timestamp = NULL): int|false {}

/**
 * Get the local time
 * @param bool $associative Determines whether the function should return a regular, numerically
 *     indexed array, or an associative one.
 * @return array If `associative` is set to `false` or not supplied then the array is returned as
 *     a regular, numerically indexed array. If `associative` is set to `true` then `localtime`
 *     returns an associative array containing the elements of the structure returned by the C
 *     function call to localtime.
 * @link https://www.php.net/manual/en/function.localtime.php
 */
function localtime(?int $timestamp = NULL, bool $associative = false): array {}

/**
 * Get Unix timestamp for a date
 * @param int $hour The number of the hour relative to the start of the day determined by `month`,
 *     `day` and `year`. Negative values reference the hour before midnight of the day in question.
 *     Values greater than 23 reference the appropriate hour in the following day(s).
 * @param ?int $minute The number of the minute relative to the start of the `hour`. Negative
 *     values reference the minute in the previous hour. Values greater than 59 reference the
 *     appropriate minute in the following hour(s).
 * @param ?int $second The number of seconds relative to the start of the `minute`. Negative
 *     values reference the second in the previous minute. Values greater than 59 reference the
 *     appropriate second in the following minute(s).
 * @param ?int $month The number of the month relative to the end of the previous year. Values 1
 *     to 12 reference the normal calendar months of the year in question. Values less than 1
 *     (including negative values) reference the months in the previous year in reverse order, so 0 is
 *     December, -1 is November, etc.
 * @param ?int $day The number of the day relative to the end of the previous month. Values 1 to
 *     28, 29, 30 or 31 (depending upon the month) reference the normal days in the relevant month.
 * @param ?int $year The number of the year, may be a two or four digit value, with values between
 *     0-69 mapping to 2000-2069 and 70-100 to 1970-2000. On systems where time_t is a 32bit signed
 *     integer, as most common today, the valid range for `year` is somewhere between 1901 and 2038.
 * @return int|false `mktime` returns the Unix timestamp of the arguments given, or `false` if the
 *     timestamp doesn't fit in a PHP integer.
 * @link https://www.php.net/manual/en/function.mktime.php
 */
function mktime(int $hour, ?int $minute = NULL, ?int $second = NULL, ?int $month = NULL, ?int $day = NULL, ?int $year = NULL): int|false {}

/**
 * **Deprecated since 8.1.** use IntlDateFormatter::format() instead
 * Format a local time/date according to locale settings
 * @return string|false Returns a string formatted according `format` using the given `timestamp`
 *     or the current local time if no timestamp is given. Month and weekday names and other
 *     language-dependent strings respect the current locale set with `setlocale`.
 * @link https://www.php.net/manual/en/function.strftime.php
 */
function strftime(string $format, ?int $timestamp = NULL): string|false {}

/**
 * Parse about any English textual datetime description into a Unix timestamp
 * @param ?int $baseTimestamp The timestamp which is used as a base for the calculation of
 *     relative dates.
 * @return int|false Returns a timestamp on success, `false` otherwise.
 * @link https://www.php.net/manual/en/function.strtotime.php
 */
function strtotime(string $datetime, ?int $baseTimestamp = NULL): int|false {}

/**
 * Return current Unix timestamp
 * @return int Returns the current timestamp.
 * @link https://www.php.net/manual/en/function.time.php
 */
function time(): int {}

/**
 * Returns associative array containing dst, offset and the timezone name
 * @return array Returns the array of timezone abbreviations.
 * @link https://www.php.net/manual/en/datetimezone.listabbreviations.php
 */
function timezone_abbreviations_list(): array {}

/**
 * Returns a numerically indexed array containing all defined timezone identifiers
 * @param int $timezoneGroup One of the `DateTimeZone` class constants (or a combination).
 * @param ?string $countryCode A two-letter (uppercase) ISO 3166-1 compatible country code.
 * @return array Returns the array of timezone identifiers. Only non-outdated items are returned.
 *     To get all, including outdated timezone identifiers, use the `DateTimeZone::ALL_WITH_BC` as
 *     value for `timezoneGroup`.
 * @link https://www.php.net/manual/en/datetimezone.listidentifiers.php
 */
function timezone_identifiers_list(int $timezoneGroup = DateTimeZone::ALL, ?string $countryCode = NULL): array {}

/**
 * Returns location information for a timezone
 * @return array|false Returns an array containing location information for a timezone identifier.
 *     Returns `false` if the `DateTimeZone` object represents a UTC offset or a timezone
 *     abbreviation.
 * @link https://www.php.net/manual/en/datetimezone.getlocation.php
 */
function timezone_location_get(DateTimeZone $object): array|false {}

/**
 * Returns a timezone name by guessing from abbreviation and UTC offset
 * @param string $abbr Time zone abbreviation.
 * @param int $utcOffset Offset from GMT in seconds. Defaults to -1 which means that first found
 *     time zone corresponding to `abbr` is returned. Otherwise exact offset is searched and only if
 *     not found then the first time zone with any offset is returned.
 * @param int $isDST Daylight saving time indicator. Defaults to -1, which means that whether the
 *     time zone has daylight saving or not is not taken into consideration when searching.
 * @return string|false Returns time zone name on successReturns false on failure..
 * @link https://www.php.net/manual/en/function.timezone-name-from-abbr.php
 */
function timezone_name_from_abbr(string $abbr, int $utcOffset = -1, int $isDST = -1): string|false {}

/**
 * Returns the name of the timezone
 * @param DateTimeZone $object The `DateTimeZone` for which to get a name.
 * @return string Depending on zone type, UTC offset (type 1), timezone abbreviation (type 2), and
 *     timezone identifiers as published in the IANA timezone database (type 3), the descriptor string
 *     to create a new `DateTimeZone` object with the same offset and/or rules.
 * @link https://www.php.net/manual/en/datetimezone.getname.php
 */
function timezone_name_get(DateTimeZone $object): string {}

/**
 * Returns the timezone offset from GMT
 * @param DateTimeInterface $datetime DateTime that contains the date/time to compute the offset
 *     from.
 * @return int Returns time zone offset in seconds.
 * @link https://www.php.net/manual/en/datetimezone.getoffset.php
 */
function timezone_offset_get(DateTimeZone $object, DateTimeInterface $datetime): int {}

/**
 * Creates new DateTimeZone object
 * @param string $timezone One of the supported timezone names, an offset value (+0200), or a
 *     timezone abbreviation (BST).
 * @return DateTimeZone|false Returns `DateTimeZone` on success.
 * @link https://www.php.net/manual/en/datetimezone.construct.php
 */
function timezone_open(string $timezone): DateTimeZone|false {}

/**
 * Returns all transitions for the timezone
 * @param int $timestampBegin Begin timestamp.
 * @param int $timestampEnd End timestamp.
 * @return array|false Returns a numerically indexed array of transition arrays on success,
 *     Returns false on failure.. DateTimeZone objects wrapping type 1 (UTC offsets) and type 2
 *     (abbreviations) do not contain any transitions, and calling this method on them will return
 *     `false`.
 * @link https://www.php.net/manual/en/datetimezone.gettransitions.php
 */
function timezone_transitions_get(DateTimeZone $object, int $timestampBegin = PHP_INT_MIN, int $timestampEnd = 2147483647): array|false {}

/**
 * Gets the version of the timezonedb
 * @return string Returns a `string` in the format `YYYY.increment`, such as `2022.2`.
 * @link https://www.php.net/manual/en/function.timezone-version-get.php
 */
function timezone_version_get(): string {}

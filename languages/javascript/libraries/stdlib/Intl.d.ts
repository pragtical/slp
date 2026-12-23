/**
 * Format dates, numbers and strings with locale-aware constructors such as `new Intl.DateTimeFormat(locale)`.
 */
declare namespace Intl {

  /**
   * The `Intl.getCanonicalLocales()` method returns an array containing the canonical locale names. Duplicates will be omitted and elements will be validated as structurally valid language tags.
   */
  function getCanonicalLocales(locale?: string | readonly string[]): string[];

  /**
   * Interface for `Intl.DateTimeFormatPartTypesRegistry` values. Access the members on an instance.
   */
  interface DateTimeFormatPartTypesRegistry {

    /**
     * Access `day` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    day: any;

    /**
     * Access `dayPeriod` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    dayPeriod: any;

    /**
     * Access `era` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    era: any;

    /**
     * Access `hour` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    hour: any;

    /**
     * Access `literal` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    literal: any;

    /**
     * Access `minute` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    minute: any;

    /**
     * Access `month` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    month: any;

    /**
     * Access `second` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    second: any;

    /**
     * Access `timeZoneName` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    timeZoneName: any;

    /**
     * Access `weekday` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    weekday: any;

    /**
     * Access `year` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    year: any;

    /**
     * Access `unknown` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `never`.
     */
    unknown: never;

    /**
     * Access `fractionalSecond` on an `Intl.DateTimeFormatPartTypesRegistry` value. Its type is `any`.
     */
    fractionalSecond: any;
  }

  /**
   * Interface for `Intl.DateTimeFormatPart` values. Access the members on an instance.
   */
  interface DateTimeFormatPart {

    /**
     * Access `type` on an `Intl.DateTimeFormatPart` value. Its type is `DateTimeFormatPartTypes`.
     */
    type: DateTimeFormatPartTypes;

    /**
     * Access `value` on an `Intl.DateTimeFormatPart` value. Its type is `string`.
     */
    value: string;
  }

  /**
   * Interface for `Intl.DateTimeFormat` values. Access the members on an instance.
   */
  interface DateTimeFormat {

    /**
     * Access `formatToParts` on an `Intl.DateTimeFormat` value. The call returns `DateTimeFormatPart[]`.
     */
    formatToParts(date?: Date | number): DateTimeFormatPart[];

    /**
     * Access `formatRange` on an `Intl.DateTimeFormat` value. The call returns `string`.
     */
    formatRange(startDate: Date | number | bigint, endDate: Date | number | bigint): string;

    /**
     * Access `formatRangeToParts` on an `Intl.DateTimeFormat` value. The call returns `DateTimeRangeFormatPart[]`.
     */
    formatRangeToParts(startDate: Date | number | bigint, endDate: Date | number | bigint): DateTimeRangeFormatPart[];

    /**
     * Access `format` on an `Intl.DateTimeFormat` value. The call returns `string`.
     */
    format(date?: Date | number): string;

    /**
     * Access `resolvedOptions` on an `Intl.DateTimeFormat` value. The call returns `ResolvedDateTimeFormatOptions`.
     */
    resolvedOptions(): ResolvedDateTimeFormatOptions;
  }

  /**
   * Interface for `Intl.PluralRulesOptions` values. Access the members on an instance.
   */
  interface PluralRulesOptions {

    /**
     * Pass `localeMatcher` in the options for `Intl.PluralRules`. Accepted type: `"lookup" | "best fit" | undefined`.
     */
    localeMatcher: "lookup" | "best fit" | undefined;

    /**
     * Pass `type` in the options for `Intl.PluralRules`. Accepted type: `PluralRuleType | undefined`.
     */
    type: PluralRuleType | undefined;

    /**
     * Pass `minimumIntegerDigits` in the options for `Intl.PluralRules`. Accepted type: `number | undefined`.
     */
    minimumIntegerDigits: number | undefined;

    /**
     * Pass `minimumFractionDigits` in the options for `Intl.PluralRules`. Accepted type: `number | undefined`.
     */
    minimumFractionDigits: number | undefined;

    /**
     * Pass `maximumFractionDigits` in the options for `Intl.PluralRules`. Accepted type: `number | undefined`.
     */
    maximumFractionDigits: number | undefined;

    /**
     * Pass `minimumSignificantDigits` in the options for `Intl.PluralRules`. Accepted type: `number | undefined`.
     */
    minimumSignificantDigits: number | undefined;

    /**
     * Pass `maximumSignificantDigits` in the options for `Intl.PluralRules`. Accepted type: `number | undefined`.
     */
    maximumSignificantDigits: number | undefined;
  }

  /**
   * Interface for `Intl.ResolvedPluralRulesOptions` values. Access the members on an instance.
   */
  interface ResolvedPluralRulesOptions {

    /**
     * Pass `locale` in the options for `Intl.ResolvedPluralRules`. Accepted type: `string`.
     */
    locale: string;

    /**
     * Pass `pluralCategories` in the options for `Intl.ResolvedPluralRules`. Accepted type: `LDMLPluralRule[]`.
     */
    pluralCategories: LDMLPluralRule[];

    /**
     * Pass `type` in the options for `Intl.ResolvedPluralRules`. Accepted type: `PluralRuleType`.
     */
    type: PluralRuleType;

    /**
     * Pass `minimumIntegerDigits` in the options for `Intl.ResolvedPluralRules`. Accepted type: `number`.
     */
    minimumIntegerDigits: number;

    /**
     * Pass `minimumFractionDigits` in the options for `Intl.ResolvedPluralRules`. Accepted type: `number`.
     */
    minimumFractionDigits: number;

    /**
     * Pass `maximumFractionDigits` in the options for `Intl.ResolvedPluralRules`. Accepted type: `number`.
     */
    maximumFractionDigits: number;

    /**
     * Pass `minimumSignificantDigits` in the options for `Intl.ResolvedPluralRules`. Accepted type: `number`.
     */
    minimumSignificantDigits: number;

    /**
     * Pass `maximumSignificantDigits` in the options for `Intl.ResolvedPluralRules`. Accepted type: `number`.
     */
    maximumSignificantDigits: number;
  }

  /**
   * Interface for `Intl.PluralRules` values. Access the members on an instance.
   */
  interface PluralRules {

    /**
     * Access `resolvedOptions` on an `Intl.PluralRules` value. The call returns `ResolvedPluralRulesOptions`.
     */
    resolvedOptions(): ResolvedPluralRulesOptions;

    /**
     * Access `select` on an `Intl.PluralRules` value. The call returns `LDMLPluralRule`.
     */
    select(n: number): LDMLPluralRule;
  }

  /**
   * Use `new Intl.PluralRules(...)` to construct an instance. Check runtime support first.
   */
  const PluralRules: PluralRulesConstructor;

  /**
   * Interface for `Intl.NumberFormatPartTypeRegistry` values. Access the members on an instance.
   */
  interface NumberFormatPartTypeRegistry {

    /**
     * Access `literal` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    literal: never;

    /**
     * Access `nan` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    nan: never;

    /**
     * Access `infinity` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    infinity: never;

    /**
     * Access `percent` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    percent: never;

    /**
     * Access `integer` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    integer: never;

    /**
     * Access `group` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    group: never;

    /**
     * Access `decimal` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    decimal: never;

    /**
     * Access `fraction` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    fraction: never;

    /**
     * Access `plusSign` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    plusSign: never;

    /**
     * Access `minusSign` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    minusSign: never;

    /**
     * Access `percentSign` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    percentSign: never;

    /**
     * Access `currency` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    currency: never;

    /**
     * Access `compact` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    compact: never;

    /**
     * Access `exponentInteger` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    exponentInteger: never;

    /**
     * Access `exponentMinusSign` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    exponentMinusSign: never;

    /**
     * Access `exponentSeparator` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    exponentSeparator: never;

    /**
     * Access `unit` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    unit: never;

    /**
     * Access `unknown` on an `Intl.NumberFormatPartTypeRegistry` value. Its type is `never`.
     */
    unknown: never;
  }

  /**
   * Interface for `Intl.NumberFormatPart` values. Access the members on an instance.
   */
  interface NumberFormatPart {

    /**
     * Access `type` on an `Intl.NumberFormatPart` value. Its type is `NumberFormatPartTypes`.
     */
    type: NumberFormatPartTypes;

    /**
     * Access `value` on an `Intl.NumberFormatPart` value. Its type is `string`.
     */
    value: string;
  }

  /**
   * Interface for `Intl.NumberFormat` values. Access the members on an instance.
   */
  interface NumberFormat {

    /**
     * Access `formatToParts` on an `Intl.NumberFormat` value. The call returns `NumberFormatPart[]`.
     */
    formatToParts(number?: number | bigint): NumberFormatPart[];

    /**
     * Access `format` on an `Intl.NumberFormat` value. The call returns `string`.
     */
    format(value: number | bigint): string;

    /**
     * Access `format` on an `Intl.NumberFormat` value. The call returns `string`.
     */
    format(value: number | bigint | StringNumericLiteral): string;

    /**
     * Access `formatToParts` on an `Intl.NumberFormat` value. The call returns `NumberFormatPart[]`.
     */
    formatToParts(value: number | bigint | StringNumericLiteral): NumberFormatPart[];

    /**
     * Access `formatRange` on an `Intl.NumberFormat` value. The call returns `string`.
     */
    formatRange(start: number | bigint | StringNumericLiteral, end: number | bigint | StringNumericLiteral): string;

    /**
     * Access `formatRangeToParts` on an `Intl.NumberFormat` value. The call returns `NumberRangeFormatPart[]`.
     */
    formatRangeToParts(start: number | bigint | StringNumericLiteral, end: number | bigint | StringNumericLiteral): NumberRangeFormatPart[];

    /**
     * Access `format` on an `Intl.NumberFormat` value. The call returns `string`.
     */
    format(value: number): string;

    /**
     * Access `resolvedOptions` on an `Intl.NumberFormat` value. The call returns `ResolvedNumberFormatOptions`.
     */
    resolvedOptions(): ResolvedNumberFormatOptions;
  }

  /**
   * An object with some or all of properties of `options` parameter of `Intl.RelativeTimeFormat` constructor.
   */
  interface RelativeTimeFormatOptions {

    /**
     * The locale matching algorithm to use. For information about this option, see [Intl page](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl#Locale_negotiation).
     */
    localeMatcher: RelativeTimeFormatLocaleMatcher;

    /**
     * The format of output message.
     */
    numeric: RelativeTimeFormatNumeric;

    /**
     * The length of the internationalized message.
     */
    style: RelativeTimeFormatStyle;
  }

  /**
   * An object with properties reflecting the locale and formatting options computed during initialization of the `Intl.RelativeTimeFormat` object
   */
  interface ResolvedRelativeTimeFormatOptions {

    /**
     * Pass `locale` in the options for `Intl.ResolvedRelativeTimeFormat`. Accepted type: `UnicodeBCP47LocaleIdentifier`.
     */
    locale: UnicodeBCP47LocaleIdentifier;

    /**
     * Pass `style` in the options for `Intl.ResolvedRelativeTimeFormat`. Accepted type: `RelativeTimeFormatStyle`.
     */
    style: RelativeTimeFormatStyle;

    /**
     * Pass `numeric` in the options for `Intl.ResolvedRelativeTimeFormat`. Accepted type: `RelativeTimeFormatNumeric`.
     */
    numeric: RelativeTimeFormatNumeric;

    /**
     * Pass `numberingSystem` in the options for `Intl.ResolvedRelativeTimeFormat`. Accepted type: `string`.
     */
    numberingSystem: string;
  }

  /**
   * Interface for `Intl.RelativeTimeFormat` values. Access the members on an instance.
   */
  interface RelativeTimeFormat {

    /**
     * Formats a value and a unit according to the locale and formatting options of the given [`Intl.RelativeTimeFormat`](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/RelativeTimeFormat) object.
     */
    format(value: number, unit: RelativeTimeFormatUnit): string;

    /**
     * Returns an array of objects representing the relative time format in parts that can be used for custom locale-aware formatting.
     */
    formatToParts(value: number, unit: RelativeTimeFormatUnit): RelativeTimeFormatPart[];

    /**
     * Provides access to the locale and options computed during initialization of this `Intl.RelativeTimeFormat` object.
     */
    resolvedOptions(): ResolvedRelativeTimeFormatOptions;
  }

  /**
   * The [`Intl.RelativeTimeFormat`](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/RelativeTimeFormat) object is a constructor for objects that enable language-sensitive relative time formatting.
   */
  const RelativeTimeFormat: { new (locales?: LocalesArgument, options?: RelativeTimeFormatOptions): RelativeTimeFormat; supportedLocalesOf(locales?: LocalesArgument, options?: RelativeTimeFormatOptions): UnicodeBCP47LocaleIdentifier[]; };

  /**
   * Interface for `Intl.NumberFormatOptionsStyleRegistry` values. Access the members on an instance.
   */
  interface NumberFormatOptionsStyleRegistry {

    /**
     * Access `unit` on an `Intl.NumberFormatOptionsStyleRegistry` value. Its type is `never`.
     */
    unit: never;

    /**
     * Access `decimal` on an `Intl.NumberFormatOptionsStyleRegistry` value. Its type is `never`.
     */
    decimal: never;

    /**
     * Access `percent` on an `Intl.NumberFormatOptionsStyleRegistry` value. Its type is `never`.
     */
    percent: never;

    /**
     * Access `currency` on an `Intl.NumberFormatOptionsStyleRegistry` value. Its type is `never`.
     */
    currency: never;
  }

  /**
   * Interface for `Intl.NumberFormatOptionsCurrencyDisplayRegistry` values. Access the members on an instance.
   */
  interface NumberFormatOptionsCurrencyDisplayRegistry {

    /**
     * Access `narrowSymbol` on an `Intl.NumberFormatOptionsCurrencyDisplayRegistry` value. Its type is `never`.
     */
    narrowSymbol: never;

    /**
     * Access `code` on an `Intl.NumberFormatOptionsCurrencyDisplayRegistry` value. Its type is `never`.
     */
    code: never;

    /**
     * Access `symbol` on an `Intl.NumberFormatOptionsCurrencyDisplayRegistry` value. Its type is `never`.
     */
    symbol: never;

    /**
     * Access `name` on an `Intl.NumberFormatOptionsCurrencyDisplayRegistry` value. Its type is `never`.
     */
    name: never;
  }

  /**
   * Interface for `Intl.NumberFormatOptionsSignDisplayRegistry` values. Access the members on an instance.
   */
  interface NumberFormatOptionsSignDisplayRegistry {

    /**
     * Access `auto` on an `Intl.NumberFormatOptionsSignDisplayRegistry` value. Its type is `never`.
     */
    auto: never;

    /**
     * Access `never` on an `Intl.NumberFormatOptionsSignDisplayRegistry` value. Its type is `never`.
     */
    never: never;

    /**
     * Access `always` on an `Intl.NumberFormatOptionsSignDisplayRegistry` value. Its type is `never`.
     */
    always: never;

    /**
     * Access `exceptZero` on an `Intl.NumberFormatOptionsSignDisplayRegistry` value. Its type is `never`.
     */
    exceptZero: never;

    /**
     * Access `negative` on an `Intl.NumberFormatOptionsSignDisplayRegistry` value. Its type is `never`.
     */
    negative: never;
  }

  /**
   * Interface for `Intl.NumberFormatOptions` values. Access the members on an instance.
   */
  interface NumberFormatOptions {

    /**
     * Pass `numberingSystem` in the options for `Intl.NumberFormat`. Accepted type: `string | undefined`.
     */
    numberingSystem: string | undefined;

    /**
     * Pass `compactDisplay` in the options for `Intl.NumberFormat`. Accepted type: `"short" | "long" | undefined`.
     */
    compactDisplay: "short" | "long" | undefined;

    /**
     * Pass `notation` in the options for `Intl.NumberFormat`. Accepted type: `"standard" | "scientific" | "engineering" | "compact" | undefined`.
     */
    notation: "standard" | "scientific" | "engineering" | "compact" | undefined;

    /**
     * Pass `signDisplay` in the options for `Intl.NumberFormat`. Accepted type: `NumberFormatOptionsSignDisplay | undefined`.
     */
    signDisplay: NumberFormatOptionsSignDisplay | undefined;

    /**
     * Pass `unit` in the options for `Intl.NumberFormat`. Accepted type: `string | undefined`.
     */
    unit: string | undefined;

    /**
     * Pass `unitDisplay` in the options for `Intl.NumberFormat`. Accepted type: `"short" | "long" | "narrow" | undefined`.
     */
    unitDisplay: "short" | "long" | "narrow" | undefined;

    /**
     * Pass `currencySign` in the options for `Intl.NumberFormat`. Accepted type: `"standard" | "accounting" | undefined`.
     */
    currencySign: "standard" | "accounting" | undefined;

    /**
     * Pass `roundingPriority` in the options for `Intl.NumberFormat`. Accepted type: `"auto" | "morePrecision" | "lessPrecision" | undefined`.
     */
    roundingPriority: "auto" | "morePrecision" | "lessPrecision" | undefined;

    /**
     * Pass `roundingIncrement` in the options for `Intl.NumberFormat`. Accepted type: `1 | 2 | 5 | 10 | 20 | 25 | 50 | 100 | 200 | 250 | 500 | 1000 | 2000 | 2500 | 5000 | undefined`.
     */
    roundingIncrement: 1 | 2 | 5 | 10 | 20 | 25 | 50 | 100 | 200 | 250 | 500 | 1000 | 2000 | 2500 | 5000 | undefined;

    /**
     * Pass `roundingMode` in the options for `Intl.NumberFormat`. Accepted type: `"ceil" | "floor" | "expand" | "trunc" | "halfCeil" | "halfFloor" | "halfExpand" | "halfTrunc" | "halfEven" | undefined`.
     */
    roundingMode: "ceil" | "floor" | "expand" | "trunc" | "halfCeil" | "halfFloor" | "halfExpand" | "halfTrunc" | "halfEven" | undefined;

    /**
     * Pass `trailingZeroDisplay` in the options for `Intl.NumberFormat`. Accepted type: `"auto" | "stripIfInteger" | undefined`.
     */
    trailingZeroDisplay: "auto" | "stripIfInteger" | undefined;

    /**
     * Pass `localeMatcher` in the options for `Intl.NumberFormat`. Accepted type: `"lookup" | "best fit" | undefined`.
     */
    localeMatcher: "lookup" | "best fit" | undefined;

    /**
     * Pass `style` in the options for `Intl.NumberFormat`. Accepted type: `NumberFormatOptionsStyle | undefined`.
     */
    style: NumberFormatOptionsStyle | undefined;

    /**
     * Pass `currency` in the options for `Intl.NumberFormat`. Accepted type: `string | undefined`.
     */
    currency: string | undefined;

    /**
     * Pass `currencyDisplay` in the options for `Intl.NumberFormat`. Accepted type: `NumberFormatOptionsCurrencyDisplay | undefined`.
     */
    currencyDisplay: NumberFormatOptionsCurrencyDisplay | undefined;

    /**
     * Pass `useGrouping` in the options for `Intl.NumberFormat`. Accepted type: `NumberFormatOptionsUseGrouping | undefined`.
     */
    useGrouping: NumberFormatOptionsUseGrouping | undefined;

    /**
     * Pass `minimumIntegerDigits` in the options for `Intl.NumberFormat`. Accepted type: `number | undefined`.
     */
    minimumIntegerDigits: number | undefined;

    /**
     * Pass `minimumFractionDigits` in the options for `Intl.NumberFormat`. Accepted type: `number | undefined`.
     */
    minimumFractionDigits: number | undefined;

    /**
     * Pass `maximumFractionDigits` in the options for `Intl.NumberFormat`. Accepted type: `number | undefined`.
     */
    maximumFractionDigits: number | undefined;

    /**
     * Pass `minimumSignificantDigits` in the options for `Intl.NumberFormat`. Accepted type: `number | undefined`.
     */
    minimumSignificantDigits: number | undefined;

    /**
     * Pass `maximumSignificantDigits` in the options for `Intl.NumberFormat`. Accepted type: `number | undefined`.
     */
    maximumSignificantDigits: number | undefined;
  }

  /**
   * Interface for `Intl.ResolvedNumberFormatOptions` values. Access the members on an instance.
   */
  interface ResolvedNumberFormatOptions {

    /**
     * Pass `compactDisplay` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `"short" | "long"`.
     */
    compactDisplay: "short" | "long";

    /**
     * Pass `notation` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `"standard" | "scientific" | "engineering" | "compact"`.
     */
    notation: "standard" | "scientific" | "engineering" | "compact";

    /**
     * Pass `signDisplay` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `NumberFormatOptionsSignDisplay`.
     */
    signDisplay: NumberFormatOptionsSignDisplay;

    /**
     * Pass `unit` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `string`.
     */
    unit: string;

    /**
     * Pass `unitDisplay` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `"short" | "long" | "narrow"`.
     */
    unitDisplay: "short" | "long" | "narrow";

    /**
     * Pass `currencySign` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `"standard" | "accounting"`.
     */
    currencySign: "standard" | "accounting";

    /**
     * Pass `roundingPriority` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `"auto" | "morePrecision" | "lessPrecision"`.
     */
    roundingPriority: "auto" | "morePrecision" | "lessPrecision";

    /**
     * Pass `roundingMode` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `"ceil" | "floor" | "expand" | "trunc" | "halfCeil" | "halfFloor" | "halfExpand" | "halfTrunc" | "halfEven"`.
     */
    roundingMode: "ceil" | "floor" | "expand" | "trunc" | "halfCeil" | "halfFloor" | "halfExpand" | "halfTrunc" | "halfEven";

    /**
     * Pass `roundingIncrement` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `1 | 2 | 5 | 10 | 20 | 25 | 50 | 100 | 200 | 250 | 500 | 1000 | 2000 | 2500 | 5000`.
     */
    roundingIncrement: 1 | 2 | 5 | 10 | 20 | 25 | 50 | 100 | 200 | 250 | 500 | 1000 | 2000 | 2500 | 5000;

    /**
     * Pass `trailingZeroDisplay` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `"auto" | "stripIfInteger"`.
     */
    trailingZeroDisplay: "auto" | "stripIfInteger";

    /**
     * Pass `locale` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `string`.
     */
    locale: string;

    /**
     * Pass `numberingSystem` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `string`.
     */
    numberingSystem: string;

    /**
     * Pass `style` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `NumberFormatOptionsStyle`.
     */
    style: NumberFormatOptionsStyle;

    /**
     * Pass `currency` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `string`.
     */
    currency: string;

    /**
     * Pass `currencyDisplay` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `NumberFormatOptionsCurrencyDisplay`.
     */
    currencyDisplay: NumberFormatOptionsCurrencyDisplay;

    /**
     * Pass `minimumIntegerDigits` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `number`.
     */
    minimumIntegerDigits: number;

    /**
     * Pass `minimumFractionDigits` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `number`.
     */
    minimumFractionDigits: number;

    /**
     * Pass `maximumFractionDigits` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `number`.
     */
    maximumFractionDigits: number;

    /**
     * Pass `minimumSignificantDigits` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `number`.
     */
    minimumSignificantDigits: number;

    /**
     * Pass `maximumSignificantDigits` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `number`.
     */
    maximumSignificantDigits: number;

    /**
     * Pass `useGrouping` in the options for `Intl.ResolvedNumberFormat`. Accepted type: `ResolvedNumberFormatOptionsUseGrouping`.
     */
    useGrouping: ResolvedNumberFormatOptionsUseGrouping;
  }

  /**
   * Interface for `Intl.DateTimeFormatOptions` values. Access the members on an instance.
   */
  interface DateTimeFormatOptions {

    /**
     * Pass `calendar` in the options for `Intl.DateTimeFormat`. Accepted type: `string | undefined`.
     */
    calendar: string | undefined;

    /**
     * Pass `dayPeriod` in the options for `Intl.DateTimeFormat`. Accepted type: `"narrow" | "short" | "long" | undefined`.
     */
    dayPeriod: "narrow" | "short" | "long" | undefined;

    /**
     * Pass `numberingSystem` in the options for `Intl.DateTimeFormat`. Accepted type: `string | undefined`.
     */
    numberingSystem: string | undefined;

    /**
     * Pass `dateStyle` in the options for `Intl.DateTimeFormat`. Accepted type: `"full" | "long" | "medium" | "short" | undefined`.
     */
    dateStyle: "full" | "long" | "medium" | "short" | undefined;

    /**
     * Pass `timeStyle` in the options for `Intl.DateTimeFormat`. Accepted type: `"full" | "long" | "medium" | "short" | undefined`.
     */
    timeStyle: "full" | "long" | "medium" | "short" | undefined;

    /**
     * Pass `hourCycle` in the options for `Intl.DateTimeFormat`. Accepted type: `"h11" | "h12" | "h23" | "h24" | undefined`.
     */
    hourCycle: "h11" | "h12" | "h23" | "h24" | undefined;

    /**
     * Pass `formatMatcher` in the options for `Intl.DateTimeFormat`. Accepted type: `"basic" | "best fit" | "best fit" | undefined`.
     */
    formatMatcher: "basic" | "best fit" | "best fit" | undefined;

    /**
     * Pass `dateStyle` in the options for `Intl.DateTimeFormat`. Accepted type: `"full" | "long" | "medium" | "short" | undefined`.
     */
    dateStyle: "full" | "long" | "medium" | "short" | undefined;

    /**
     * Pass `timeStyle` in the options for `Intl.DateTimeFormat`. Accepted type: `"full" | "long" | "medium" | "short" | undefined`.
     */
    timeStyle: "full" | "long" | "medium" | "short" | undefined;

    /**
     * Pass `dayPeriod` in the options for `Intl.DateTimeFormat`. Accepted type: `"narrow" | "short" | "long" | undefined`.
     */
    dayPeriod: "narrow" | "short" | "long" | undefined;

    /**
     * Pass `fractionalSecondDigits` in the options for `Intl.DateTimeFormat`. Accepted type: `1 | 2 | 3 | undefined`.
     */
    fractionalSecondDigits: 1 | 2 | 3 | undefined;

    /**
     * Pass `localeMatcher` in the options for `Intl.DateTimeFormat`. Accepted type: `"best fit" | "lookup" | undefined`.
     */
    localeMatcher: "best fit" | "lookup" | undefined;

    /**
     * Pass `weekday` in the options for `Intl.DateTimeFormat`. Accepted type: `"long" | "short" | "narrow" | undefined`.
     */
    weekday: "long" | "short" | "narrow" | undefined;

    /**
     * Pass `era` in the options for `Intl.DateTimeFormat`. Accepted type: `"long" | "short" | "narrow" | undefined`.
     */
    era: "long" | "short" | "narrow" | undefined;

    /**
     * Pass `year` in the options for `Intl.DateTimeFormat`. Accepted type: `"numeric" | "2-digit" | undefined`.
     */
    year: "numeric" | "2-digit" | undefined;

    /**
     * Pass `month` in the options for `Intl.DateTimeFormat`. Accepted type: `"numeric" | "2-digit" | "long" | "short" | "narrow" | undefined`.
     */
    month: "numeric" | "2-digit" | "long" | "short" | "narrow" | undefined;

    /**
     * Pass `day` in the options for `Intl.DateTimeFormat`. Accepted type: `"numeric" | "2-digit" | undefined`.
     */
    day: "numeric" | "2-digit" | undefined;

    /**
     * Pass `hour` in the options for `Intl.DateTimeFormat`. Accepted type: `"numeric" | "2-digit" | undefined`.
     */
    hour: "numeric" | "2-digit" | undefined;

    /**
     * Pass `minute` in the options for `Intl.DateTimeFormat`. Accepted type: `"numeric" | "2-digit" | undefined`.
     */
    minute: "numeric" | "2-digit" | undefined;

    /**
     * Pass `second` in the options for `Intl.DateTimeFormat`. Accepted type: `"numeric" | "2-digit" | undefined`.
     */
    second: "numeric" | "2-digit" | undefined;

    /**
     * Pass `timeZoneName` in the options for `Intl.DateTimeFormat`. Accepted type: `"short" | "long" | "shortOffset" | "longOffset" | "shortGeneric" | "longGeneric" | undefined`.
     */
    timeZoneName: "short" | "long" | "shortOffset" | "longOffset" | "shortGeneric" | "longGeneric" | undefined;

    /**
     * Pass `formatMatcher` in the options for `Intl.DateTimeFormat`. Accepted type: `"best fit" | "basic" | undefined`.
     */
    formatMatcher: "best fit" | "basic" | undefined;

    /**
     * Pass `hour12` in the options for `Intl.DateTimeFormat`. Accepted type: `boolean | undefined`.
     */
    hour12: boolean | undefined;

    /**
     * Pass `timeZone` in the options for `Intl.DateTimeFormat`. Accepted type: `string | undefined`.
     */
    timeZone: string | undefined;
  }

  /**
   * Interface for `Intl.LocaleOptions` values. Access the members on an instance.
   */
  interface LocaleOptions {

    /**
     * A string containing the language, and the script and region if available.
     */
    baseName: string;

    /**
     * The part of the Locale that indicates the locale's calendar era.
     */
    calendar: string;

    /**
     * Flag that defines whether case is taken into account for the locale's collation rules.
     */
    caseFirst: LocaleCollationCaseFirst;

    /**
     * The collation type used for sorting
     */
    collation: string;

    /**
     * The time keeping format convention used by the locale.
     */
    hourCycle: LocaleHourCycleKey;

    /**
     * The primary language subtag associated with the locale.
     */
    language: string;

    /**
     * The numeral system used by the locale.
     */
    numberingSystem: string;

    /**
     * Flag that defines whether the locale has special collation handling for numeric characters.
     */
    numeric: boolean;

    /**
     * The region of the world (usually a country) associated with the locale. Possible values are region codes as defined by ISO 3166-1.
     */
    region: string;

    /**
     * The script used for writing the particular language used in the locale. Possible values are script codes as defined by ISO 15924.
     */
    script: string;
  }

  /**
   * Interface for `Intl.Locale` values. Access the members on an instance.
   */
  interface Locale {

    /**
     * A string containing the language, and the script and region if available.
     */
    baseName: string;

    /**
     * The primary language subtag associated with the locale.
     */
    language: string;

    /**
     * Gets the most likely values for the language, script, and region of the locale based on existing values.
     */
    maximize(): Locale;

    /**
     * Attempts to remove information about the locale that would be added by calling `Locale.maximize()`.
     */
    minimize(): Locale;

    /**
     * Returns the locale's full locale identifier string.
     */
    toString(): UnicodeBCP47LocaleIdentifier;
  }

  /**
   * Constructor creates [Intl.Locale](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl/Locale) objects
   */
  const Locale: { new (tag: UnicodeBCP47LocaleIdentifier | Locale, options?: LocaleOptions): Locale; };

  /**
   * Interface for `Intl.DisplayNamesOptions` values. Access the members on an instance.
   */
  interface DisplayNamesOptions {

    /**
     * Pass `localeMatcher` in the options for `Intl.DisplayNames`. Accepted type: `RelativeTimeFormatLocaleMatcher`.
     */
    localeMatcher: RelativeTimeFormatLocaleMatcher;

    /**
     * Pass `style` in the options for `Intl.DisplayNames`. Accepted type: `RelativeTimeFormatStyle`.
     */
    style: RelativeTimeFormatStyle;

    /**
     * Pass `type` in the options for `Intl.DisplayNames`. Accepted type: `DisplayNamesType`.
     */
    type: DisplayNamesType;

    /**
     * Pass `languageDisplay` in the options for `Intl.DisplayNames`. Accepted type: `DisplayNamesLanguageDisplay`.
     */
    languageDisplay: DisplayNamesLanguageDisplay;

    /**
     * Pass `fallback` in the options for `Intl.DisplayNames`. Accepted type: `DisplayNamesFallback`.
     */
    fallback: DisplayNamesFallback;
  }

  /**
   * Interface for `Intl.ResolvedDisplayNamesOptions` values. Access the members on an instance.
   */
  interface ResolvedDisplayNamesOptions {

    /**
     * Pass `locale` in the options for `Intl.ResolvedDisplayNames`. Accepted type: `UnicodeBCP47LocaleIdentifier`.
     */
    locale: UnicodeBCP47LocaleIdentifier;

    /**
     * Pass `style` in the options for `Intl.ResolvedDisplayNames`. Accepted type: `RelativeTimeFormatStyle`.
     */
    style: RelativeTimeFormatStyle;

    /**
     * Pass `type` in the options for `Intl.ResolvedDisplayNames`. Accepted type: `DisplayNamesType`.
     */
    type: DisplayNamesType;

    /**
     * Pass `fallback` in the options for `Intl.ResolvedDisplayNames`. Accepted type: `DisplayNamesFallback`.
     */
    fallback: DisplayNamesFallback;

    /**
     * Pass `languageDisplay` in the options for `Intl.ResolvedDisplayNames`. Accepted type: `DisplayNamesLanguageDisplay`.
     */
    languageDisplay: DisplayNamesLanguageDisplay;
  }

  /**
   * Interface for `Intl.DisplayNames` values. Access the members on an instance.
   */
  interface DisplayNames {

    /**
     * Receives a code and returns a string based on the locale and options provided when instantiating [`Intl.DisplayNames()`](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl/DisplayNames)
     */
    of(code: string): string | undefined;

    /**
     * Returns a new object with properties reflecting the locale and style formatting options computed during the construction of the current [`Intl/DisplayNames`](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl/DisplayNames) object.
     */
    resolvedOptions(): ResolvedDisplayNamesOptions;
  }

  /**
   * The [`Intl.DisplayNames()`](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl/DisplayNames) object enables the consistent translation of language, region and script display names.
   */
  const DisplayNames: { prototype: DisplayNames; new (locales: LocalesArgument, options: DisplayNamesOptions): DisplayNames; supportedLocalesOf(locales?: LocalesArgument, options?: { localeMatcher?: RelativeTimeFormatLocaleMatcher; }): UnicodeBCP47LocaleIdentifier[]; };

  /**
   * Interface for `Intl.DateTimeRangeFormatPart` values. Access the members on an instance.
   */
  interface DateTimeRangeFormatPart {

    /**
     * Access `source` on an `Intl.DateTimeRangeFormatPart` value. Its type is `"startRange" | "endRange" | "shared"`.
     */
    source: "startRange" | "endRange" | "shared";
  }

  /**
   * Interface for `Intl.ResolvedDateTimeFormatOptions` values. Access the members on an instance.
   */
  interface ResolvedDateTimeFormatOptions {

    /**
     * Pass `formatMatcher` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `"basic" | "best fit" | "best fit"`.
     */
    formatMatcher: "basic" | "best fit" | "best fit";

    /**
     * Pass `dateStyle` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `"full" | "long" | "medium" | "short"`.
     */
    dateStyle: "full" | "long" | "medium" | "short";

    /**
     * Pass `timeStyle` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `"full" | "long" | "medium" | "short"`.
     */
    timeStyle: "full" | "long" | "medium" | "short";

    /**
     * Pass `hourCycle` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `"h11" | "h12" | "h23" | "h24"`.
     */
    hourCycle: "h11" | "h12" | "h23" | "h24";

    /**
     * Pass `dayPeriod` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `"narrow" | "short" | "long"`.
     */
    dayPeriod: "narrow" | "short" | "long";

    /**
     * Pass `fractionalSecondDigits` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `1 | 2 | 3`.
     */
    fractionalSecondDigits: 1 | 2 | 3;

    /**
     * Pass `locale` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    locale: string;

    /**
     * Pass `calendar` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    calendar: string;

    /**
     * Pass `numberingSystem` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    numberingSystem: string;

    /**
     * Pass `timeZone` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    timeZone: string;

    /**
     * Pass `hour12` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `boolean`.
     */
    hour12: boolean;

    /**
     * Pass `weekday` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    weekday: string;

    /**
     * Pass `era` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    era: string;

    /**
     * Pass `year` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    year: string;

    /**
     * Pass `month` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    month: string;

    /**
     * Pass `day` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    day: string;

    /**
     * Pass `hour` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    hour: string;

    /**
     * Pass `minute` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    minute: string;

    /**
     * Pass `second` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    second: string;

    /**
     * Pass `timeZoneName` in the options for `Intl.ResolvedDateTimeFormat`. Accepted type: `string`.
     */
    timeZoneName: string;
  }

  /**
   * An object with some or all properties of the `Intl.ListFormat` constructor `options` parameter.
   */
  interface ListFormatOptions {

    /**
     * The locale matching algorithm to use. For information about this option, see [Intl page](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl#Locale_negotiation).
     */
    localeMatcher: ListFormatLocaleMatcher | undefined;

    /**
     * The format of output message.
     */
    type: ListFormatType | undefined;

    /**
     * The length of the internationalized message.
     */
    style: ListFormatStyle | undefined;
  }

  /**
   * Interface for `Intl.ResolvedListFormatOptions` values. Access the members on an instance.
   */
  interface ResolvedListFormatOptions {

    /**
     * Pass `locale` in the options for `Intl.ResolvedListFormat`. Accepted type: `string`.
     */
    locale: string;

    /**
     * Pass `style` in the options for `Intl.ResolvedListFormat`. Accepted type: `ListFormatStyle`.
     */
    style: ListFormatStyle;

    /**
     * Pass `type` in the options for `Intl.ResolvedListFormat`. Accepted type: `ListFormatType`.
     */
    type: ListFormatType;
  }

  /**
   * Interface for `Intl.ListFormat` values. Access the members on an instance.
   */
  interface ListFormat {

    /**
     * Returns a string with a language-specific representation of the list.
     */
    format(list: Iterable<string>): string;

    /**
     * Returns an Array of objects representing the different components that can be used to format a list of values in a locale-aware fashion.
     */
    formatToParts(list: Iterable<string>): { type: "element" | "literal"; value: string; }[];

    /**
     * Returns a new object with properties reflecting the locale and style formatting options computed during the construction of the current `Intl.ListFormat` object.
     */
    resolvedOptions(): ResolvedListFormatOptions;
  }

  /**
   * Use `new Intl.ListFormat(...)` to construct an instance. Check runtime support first.
   */
  const ListFormat: { prototype: ListFormat; new (locales?: LocalesArgument, options?: ListFormatOptions): ListFormat; supportedLocalesOf(locales: LocalesArgument, options?: Pick<ListFormatOptions, "localeMatcher">): UnicodeBCP47LocaleIdentifier[]; };

  /**
   * An object with some or all properties of the `Intl.Segmenter` constructor `options` parameter.
   */
  interface SegmenterOptions {

    /**
     * The locale matching algorithm to use. For information about this option, see [Intl page](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl#Locale_negotiation).
     */
    localeMatcher: "best fit" | "lookup" | undefined;

    /**
     * The type of input to be split
     */
    granularity: "grapheme" | "word" | "sentence" | undefined;
  }

  /**
   * The `Intl.Segmenter` object enables locale-sensitive text segmentation, enabling you to get meaningful items (graphemes, words or sentences) from a string.
   */
  interface Segmenter {

    /**
     * Returns `Segments` object containing the segments of the input string, using the segmenter's locale and granularity.
     */
    segment(input: string): Segments;

    /**
     * The `resolvedOptions()` method of `Intl.Segmenter` instances returns a new object with properties reflecting the options computed during initialization of this `Segmenter` object.
     */
    resolvedOptions(): ResolvedSegmenterOptions;
  }

  /**
   * Interface for `Intl.ResolvedSegmenterOptions` values. Access the members on an instance.
   */
  interface ResolvedSegmenterOptions {

    /**
     * Pass `locale` in the options for `Intl.ResolvedSegmenter`. Accepted type: `string`.
     */
    locale: string;

    /**
     * Pass `granularity` in the options for `Intl.ResolvedSegmenter`. Accepted type: `"grapheme" | "word" | "sentence"`.
     */
    granularity: "grapheme" | "word" | "sentence";
  }

  /**
   * Interface for `Intl.SegmentIterator` values. Access the members on an instance.
   */
  interface SegmentIterator {
  }

  /**
   * A `Segments` object is an iterable collection of the segments of a text string. It is returned by a call to the `segment()` method of an `Intl.Segmenter` object.
   */
  interface Segments {

    /**
     * Returns an object describing the segment in the original string that includes the code unit at a specified index.
     */
    containing(codeUnitIndex?: number): SegmentData | undefined;
  }

  /**
   * Interface for `Intl.SegmentData` values. Access the members on an instance.
   */
  interface SegmentData {

    /**
     * A string containing the segment extracted from the original input string.
     */
    segment: string;

    /**
     * The code unit index in the original input string at which the segment begins.
     */
    index: number;

    /**
     * The complete input string that was segmented.
     */
    input: string;

    /**
     * A boolean value only if granularity is "word"; otherwise, undefined. If granularity is "word", then isWordLike is true when the segment is word-like (i.e., consists of letters/numbers/ideographs/etc.); otherwise, false.
     */
    isWordLike: boolean;
  }

  /**
   * The `Intl.Segmenter` object enables locale-sensitive text segmentation, enabling you to get meaningful items (graphemes, words or sentences) from a string.
   */
  const Segmenter: { prototype: Segmenter; new (locales?: LocalesArgument, options?: SegmenterOptions): Segmenter; supportedLocalesOf(locales: LocalesArgument, options?: Pick<SegmenterOptions, "localeMatcher">): UnicodeBCP47LocaleIdentifier[]; };

  /**
   * Returns a sorted array of the supported collation, calendar, currency, numbering system, timezones, and units by the implementation. [MDN](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl/supportedValuesOf)
   */
  function supportedValuesOf(key: "calendar" | "collation" | "currency" | "numberingSystem" | "timeZone" | "unit"): string[];

  /**
   * Interface for `Intl.NumberFormatOptionsUseGroupingRegistry` values. Access the members on an instance.
   */
  interface NumberFormatOptionsUseGroupingRegistry {

    /**
     * Access `min2` on an `Intl.NumberFormatOptionsUseGroupingRegistry` value. Its type is `never`.
     */
    min2: never;

    /**
     * Access `auto` on an `Intl.NumberFormatOptionsUseGroupingRegistry` value. Its type is `never`.
     */
    auto: never;

    /**
     * Access `always` on an `Intl.NumberFormatOptionsUseGroupingRegistry` value. Its type is `never`.
     */
    always: never;
  }

  /**
   * Interface for `Intl.NumberFormatRangePartTypeRegistry` values. Access the members on an instance.
   */
  interface NumberFormatRangePartTypeRegistry {

    /**
     * Access `approximatelySign` on an `Intl.NumberFormatRangePartTypeRegistry` value. Its type is `never`.
     */
    approximatelySign: never;
  }

  /**
   * Interface for `Intl.NumberRangeFormatPart` values. Access the members on an instance.
   */
  interface NumberRangeFormatPart {

    /**
     * Access `type` on an `Intl.NumberRangeFormatPart` value. Its type is `NumberFormatRangePartTypes`.
     */
    type: NumberFormatRangePartTypes;

    /**
     * Access `value` on an `Intl.NumberRangeFormatPart` value. Its type is `string`.
     */
    value: string;

    /**
     * Access `source` on an `Intl.NumberRangeFormatPart` value. Its type is `"startRange" | "endRange" | "shared"`.
     */
    source: "startRange" | "endRange" | "shared";
  }

  /**
   * An object with some or all properties of the `Intl.DurationFormat` constructor `options` parameter.
   */
  interface DurationFormatOptions {

    /**
     * Pass `localeMatcher` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatLocaleMatcher | undefined`.
     */
    localeMatcher: DurationFormatLocaleMatcher | undefined;

    /**
     * Pass `numberingSystem` in the options for `Intl.DurationFormat`. Accepted type: `string | undefined`.
     */
    numberingSystem: string | undefined;

    /**
     * Pass `style` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatStyle | undefined`.
     */
    style: DurationFormatStyle | undefined;

    /**
     * Pass `years` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | undefined`.
     */
    years: "long" | "short" | "narrow" | undefined;

    /**
     * Pass `yearsDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    yearsDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `months` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | undefined`.
     */
    months: "long" | "short" | "narrow" | undefined;

    /**
     * Pass `monthsDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    monthsDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `weeks` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | undefined`.
     */
    weeks: "long" | "short" | "narrow" | undefined;

    /**
     * Pass `weeksDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    weeksDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `days` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | undefined`.
     */
    days: "long" | "short" | "narrow" | undefined;

    /**
     * Pass `daysDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    daysDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `hours` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | "2-digit" | undefined`.
     */
    hours: "long" | "short" | "narrow" | "numeric" | "2-digit" | undefined;

    /**
     * Pass `hoursDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    hoursDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `minutes` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | "2-digit" | undefined`.
     */
    minutes: "long" | "short" | "narrow" | "numeric" | "2-digit" | undefined;

    /**
     * Pass `minutesDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    minutesDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `seconds` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | "2-digit" | undefined`.
     */
    seconds: "long" | "short" | "narrow" | "numeric" | "2-digit" | undefined;

    /**
     * Pass `secondsDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    secondsDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `milliseconds` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | undefined`.
     */
    milliseconds: "long" | "short" | "narrow" | "numeric" | undefined;

    /**
     * Pass `millisecondsDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    millisecondsDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `microseconds` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | undefined`.
     */
    microseconds: "long" | "short" | "narrow" | "numeric" | undefined;

    /**
     * Pass `microsecondsDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    microsecondsDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `nanoseconds` in the options for `Intl.DurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | undefined`.
     */
    nanoseconds: "long" | "short" | "narrow" | "numeric" | undefined;

    /**
     * Pass `nanosecondsDisplay` in the options for `Intl.DurationFormat`. Accepted type: `DurationFormatDisplayOption | undefined`.
     */
    nanosecondsDisplay: DurationFormatDisplayOption | undefined;

    /**
     * Pass `fractionalDigits` in the options for `Intl.DurationFormat`. Accepted type: `0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | undefined`.
     */
    fractionalDigits: 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | undefined;
  }

  /**
   * The Intl.DurationFormat object enables language-sensitive duration formatting.
   */
  interface DurationFormat {

    /**
     * Access `format` on an `Intl.DurationFormat` value. The call returns `string`.
     */
    format(duration: Partial<Record<DurationFormatUnit, number>>): string;

    /**
     * Access `formatToParts` on an `Intl.DurationFormat` value. The call returns `DurationFormatPart[]`.
     */
    formatToParts(duration: Partial<Record<DurationFormatUnit, number>>): DurationFormatPart[];

    /**
     * [MDN](https://developer.mozilla.org/docs/Web/JavaScript/Reference/Global_Objects/Intl/DurationFormat/resolvedOptions).
     */
    resolvedOptions(): ResolvedDurationFormatOptions;
  }

  /**
   * Interface for `Intl.ResolvedDurationFormatOptions` values. Access the members on an instance.
   */
  interface ResolvedDurationFormatOptions {

    /**
     * Pass `locale` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `UnicodeBCP47LocaleIdentifier`.
     */
    locale: UnicodeBCP47LocaleIdentifier;

    /**
     * Pass `numberingSystem` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `string`.
     */
    numberingSystem: string;

    /**
     * Pass `style` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatStyle`.
     */
    style: DurationFormatStyle;

    /**
     * Pass `years` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow"`.
     */
    years: "long" | "short" | "narrow";

    /**
     * Pass `yearsDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    yearsDisplay: DurationFormatDisplayOption;

    /**
     * Pass `months` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow"`.
     */
    months: "long" | "short" | "narrow";

    /**
     * Pass `monthsDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    monthsDisplay: DurationFormatDisplayOption;

    /**
     * Pass `weeks` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow"`.
     */
    weeks: "long" | "short" | "narrow";

    /**
     * Pass `weeksDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    weeksDisplay: DurationFormatDisplayOption;

    /**
     * Pass `days` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow"`.
     */
    days: "long" | "short" | "narrow";

    /**
     * Pass `daysDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    daysDisplay: DurationFormatDisplayOption;

    /**
     * Pass `hours` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | "2-digit"`.
     */
    hours: "long" | "short" | "narrow" | "numeric" | "2-digit";

    /**
     * Pass `hoursDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    hoursDisplay: DurationFormatDisplayOption;

    /**
     * Pass `minutes` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | "2-digit"`.
     */
    minutes: "long" | "short" | "narrow" | "numeric" | "2-digit";

    /**
     * Pass `minutesDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    minutesDisplay: DurationFormatDisplayOption;

    /**
     * Pass `seconds` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric" | "2-digit"`.
     */
    seconds: "long" | "short" | "narrow" | "numeric" | "2-digit";

    /**
     * Pass `secondsDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    secondsDisplay: DurationFormatDisplayOption;

    /**
     * Pass `milliseconds` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric"`.
     */
    milliseconds: "long" | "short" | "narrow" | "numeric";

    /**
     * Pass `millisecondsDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    millisecondsDisplay: DurationFormatDisplayOption;

    /**
     * Pass `microseconds` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric"`.
     */
    microseconds: "long" | "short" | "narrow" | "numeric";

    /**
     * Pass `microsecondsDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    microsecondsDisplay: DurationFormatDisplayOption;

    /**
     * Pass `nanoseconds` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `"long" | "short" | "narrow" | "numeric"`.
     */
    nanoseconds: "long" | "short" | "narrow" | "numeric";

    /**
     * Pass `nanosecondsDisplay` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `DurationFormatDisplayOption`.
     */
    nanosecondsDisplay: DurationFormatDisplayOption;

    /**
     * Pass `fractionalDigits` in the options for `Intl.ResolvedDurationFormat`. Accepted type: `0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9`.
     */
    fractionalDigits: 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9;
  }

  /**
   * Use `new Intl.DurationFormat(...)` to construct an instance. Check runtime support first.
   */
  const DurationFormat: { prototype: DurationFormat; new (locales?: LocalesArgument, options?: DurationFormatOptions): DurationFormat; supportedLocalesOf(locales?: LocalesArgument, options?: { localeMatcher?: DurationFormatLocaleMatcher; }): UnicodeBCP47LocaleIdentifier[]; };

  /**
   * Interface for `Intl.CollatorOptions` values. Access the members on an instance.
   */
  interface CollatorOptions {

    /**
     * Pass `usage` in the options for `Intl.Collator`. Accepted type: `"sort" | "search" | undefined`.
     */
    usage: "sort" | "search" | undefined;

    /**
     * Pass `localeMatcher` in the options for `Intl.Collator`. Accepted type: `"lookup" | "best fit" | undefined`.
     */
    localeMatcher: "lookup" | "best fit" | undefined;

    /**
     * Pass `numeric` in the options for `Intl.Collator`. Accepted type: `boolean | undefined`.
     */
    numeric: boolean | undefined;

    /**
     * Pass `caseFirst` in the options for `Intl.Collator`. Accepted type: `"upper" | "lower" | "false" | undefined`.
     */
    caseFirst: "upper" | "lower" | "false" | undefined;

    /**
     * Pass `sensitivity` in the options for `Intl.Collator`. Accepted type: `"base" | "accent" | "case" | "variant" | undefined`.
     */
    sensitivity: "base" | "accent" | "case" | "variant" | undefined;

    /**
     * Pass `collation` in the options for `Intl.Collator`. Accepted type: `"big5han" | "compat" | "default" | "dict" | "direct" | "ducet" | "emoji" | "eor" | "gb2312" | "phonebk" | "phonetic" | "pinyin" | "reformed" | "searchjl" | "stroke" | "trad" | "unihan" | "zhuyin" | undefined`.
     */
    collation: "big5han" | "compat" | "default" | "dict" | "direct" | "ducet" | "emoji" | "eor" | "gb2312" | "phonebk" | "phonetic" | "pinyin" | "reformed" | "searchjl" | "stroke" | "trad" | "unihan" | "zhuyin" | undefined;

    /**
     * Pass `ignorePunctuation` in the options for `Intl.Collator`. Accepted type: `boolean | undefined`.
     */
    ignorePunctuation: boolean | undefined;
  }

  /**
   * Interface for `Intl.ResolvedCollatorOptions` values. Access the members on an instance.
   */
  interface ResolvedCollatorOptions {

    /**
     * Pass `locale` in the options for `Intl.ResolvedCollator`. Accepted type: `string`.
     */
    locale: string;

    /**
     * Pass `usage` in the options for `Intl.ResolvedCollator`. Accepted type: `string`.
     */
    usage: string;

    /**
     * Pass `sensitivity` in the options for `Intl.ResolvedCollator`. Accepted type: `string`.
     */
    sensitivity: string;

    /**
     * Pass `ignorePunctuation` in the options for `Intl.ResolvedCollator`. Accepted type: `boolean`.
     */
    ignorePunctuation: boolean;

    /**
     * Pass `collation` in the options for `Intl.ResolvedCollator`. Accepted type: `string`.
     */
    collation: string;

    /**
     * Pass `caseFirst` in the options for `Intl.ResolvedCollator`. Accepted type: `string`.
     */
    caseFirst: string;

    /**
     * Pass `numeric` in the options for `Intl.ResolvedCollator`. Accepted type: `boolean`.
     */
    numeric: boolean;
  }

  /**
   * Interface for `Intl.Collator` values. Access the members on an instance.
   */
  interface Collator {

    /**
     * Access `compare` on an `Intl.Collator` value. The call returns `number`.
     */
    compare(x: string, y: string): number;

    /**
     * Access `resolvedOptions` on an `Intl.Collator` value. The call returns `ResolvedCollatorOptions`.
     */
    resolvedOptions(): ResolvedCollatorOptions;
  }

  /**
   * Use `new Intl.Collator(...)` to construct an instance. Check runtime support first.
   */
  const Collator: CollatorConstructor;

  /**
   * Use `new Intl.NumberFormat(...)` to construct an instance. Check runtime support first.
   */
  const NumberFormat: NumberFormatConstructor;

  /**
   * Use `new Intl.DateTimeFormat(...)` to construct an instance. Check runtime support first.
   */
  const DateTimeFormat: DateTimeFormatConstructor;
}

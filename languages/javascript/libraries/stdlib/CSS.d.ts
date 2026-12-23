/**
 * The **`CSS`** interface holds useful CSS-related methods. No objects with this interface are implemented: it contains only static methods and is therefore a utilitarian interface.
 */
declare namespace CSS {

  /**
   * The static, read-only **`highlights`** property of the CSS interface provides access to the HighlightRegistry used to style arbitrary text ranges using the CSS Custom Highlight API.
   */
  const highlights: HighlightRegistry;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function Hz(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function Q(value: number): CSSUnitValue;

  /**
   * Create a typed CSS length in `cap` units. For example, `CSS.cap(2)` returns a CSSUnitValue.
   */
  function cap(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function ch(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function cm(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function cqb(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function cqh(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function cqi(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function cqmax(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function cqmin(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function cqw(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function deg(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dpcm(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dpi(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dppx(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dvb(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dvh(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dvi(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dvmax(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dvmin(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function dvw(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function em(value: number): CSSUnitValue;

  /**
   * The **`CSS.escape()`** static method returns a string containing the escaped string passed as parameter, mostly for use as part of a CSS selector.
   */
  function escape(ident: string): string;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function ex(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function fr(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function grad(value: number): CSSUnitValue;

  /**
   * Create a typed CSS length in `ic` units. For example, `CSS.ic(2)` returns a CSSUnitValue.
   */
  function ic(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function kHz(value: number): CSSUnitValue;

  /**
   * Create a typed CSS length in `lh` units. For example, `CSS.lh(2)` returns a CSSUnitValue.
   */
  function lh(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function lvb(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function lvh(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function lvi(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function lvmax(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function lvmin(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function lvw(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function mm(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function ms(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function number(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function pc(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function percent(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function pt(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function px(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function rad(value: number): CSSUnitValue;

  /**
   * Create a typed CSS length in `rcap` units. For example, `CSS.rcap(2)` returns a CSSUnitValue.
   */
  function rcap(value: number): CSSUnitValue;

  /**
   * Create a typed CSS length in `rch` units. For example, `CSS.rch(2)` returns a CSSUnitValue.
   */
  function rch(value: number): CSSUnitValue;

  /**
   * The **`CSS.registerProperty()`** static method registers custom properties, allowing for property type checking, default values, and properties that do or do not inherit their value.
   */
  function registerProperty(definition: PropertyDefinition): void;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function rem(value: number): CSSUnitValue;

  /**
   * Create a typed CSS length in `rex` units. For example, `CSS.rex(2)` returns a CSSUnitValue.
   */
  function rex(value: number): CSSUnitValue;

  /**
   * Create a typed CSS length in `ric` units. For example, `CSS.ric(2)` returns a CSSUnitValue.
   */
  function ric(value: number): CSSUnitValue;

  /**
   * Create a typed CSS length in `rlh` units. For example, `CSS.rlh(2)` returns a CSSUnitValue.
   */
  function rlh(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function s(value: number): CSSUnitValue;

  /**
   * The **`CSS.supports()`** static method returns a boolean value indicating if the browser supports a given CSS feature, or not.
   */
  function supports(property: string, value: string): boolean;

  /**
   * Test a CSS condition such as `CSS.supports('display: grid')` before enabling a feature.
   */
  function supports(conditionText: string): boolean;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function svb(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function svh(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function svi(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function svmax(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function svmin(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function svw(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function turn(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function vb(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function vh(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function vi(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function vmax(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function vmin(value: number): CSSUnitValue;

  /**
   * The **CSS numeric factory functions**, such as `CSS.em()` and `CSS.turn()` are methods that return CSSUnitValues with the value being the numeric argument and the unit being the name of the method used. These functions create new numeric values less verbosely than using the `CSSUnitValue()` constructor.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/CSS/factory_functions_static)
   */
  function vw(value: number): CSSUnitValue;
}

/**
 * Timeline range offset interface. Members include `offset` and `rangeName`.
 */
declare class TimelineRangeOffset {

  /**
   * An integer greater than or equal to zero describing the position inside `referenceNode` of the point to be checked. If `referenceNode` is a `Node` of type `Text`, `Comment`, or `CDATASection`, then `offset` is the number of characters from the start of `referenceNode`. For other `Node` types, `offset` is the number of child nodes from the start of the `referenceNode`.
   */
  offset: CSSNumericValue;

  /**
   * Optional range name for `TimelineRangeOffset`. Supply the field as `rangeName: string | null`.
   */
  rangeName: string | null;
}

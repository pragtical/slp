/**
 * The DOM **`StaticRange`** interface extends AbstractRange to provide a method to specify a range of content in the DOM whose contents don't update to reflect changes which occur within the DOM tree.
 */
declare class StaticRange extends AbstractRange {

  /**
   * Prototype shared by instances of `StaticRange`. Use it to inspect the instance API.
   */
  static prototype: StaticRange;

  /**
   * Construct an instance with `new StaticRange(init)`.
   *
   * The DOM **`StaticRange`** interface extends AbstractRange to provide a method to specify a range of content in the DOM whose contents don't update to reflect changes which occur within the DOM tree.
   */
  constructor(init: StaticRangeInit);
}

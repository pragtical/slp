/**
 * Pass an options object to `new IntersectionObserver()`. Supported fields include `root`, `rootMargin`, `scrollMargin` and `threshold`.
 */
declare class IntersectionObserverInit {

  /**
   * An `Element` or `Document` object which is an ancestor of the intended target, whose bounding rectangle will be considered the viewport.
   */
  root: Element | Document | null;

  /**
   * A string which specifies a set of offsets to add to the root's `bounding_box` when calculating intersections, effectively shrinking
   */
  rootMargin: string;

  /**
   * A string that specifies the offsets to add to every `scroll container` on path to the target when calculating intersections, effectively shrinking or growing the clip rectangles used to calculate intersections.
   */
  scrollMargin: string;

  /**
   * Either a single number or an array of numbers between 0.0 and 1.0, specifying a ratio of intersection area to total bounding box area for the observed target.
   */
  threshold: number | number[];
}

/**
 * The **`IntersectionObserver`** interface of the Intersection Observer API provides a way to asynchronously observe changes in the intersection of a target element with an ancestor element or with a top-level document's viewport. The ancestor element or viewport is referred to as the root.
 */
declare class IntersectionObserver {

  /**
   * The **`root`** read-only property of the IntersectionObserver interface identifies the Element or Document whose bounds are treated as the bounding box of the viewport for the element which is the observer's target.
   */
  root: Element | Document | null;

  /**
   * The **`rootMargin`** read-only property of the IntersectionObserver interface is a string with syntax similar to that of the CSS margin property.
   */
  rootMargin: string;

  /**
   * The **`scrollMargin`** read-only property of the IntersectionObserver interface adds a margin to all nested scroll containers within the root element, including the root element if it is a scroll container.
   */
  scrollMargin: string;

  /**
   * The **`thresholds`** read-only property of the IntersectionObserver interface returns the list of intersection thresholds that was specified when the observer was instantiated with IntersectionObserver().
   */
  thresholds: ReadonlyArray<number>;

  /**
   * The **`disconnect()`** method of the IntersectionObserver interface stops the observer watching all of its target elements for visibility changes.
   */
  disconnect(): void;

  /**
   * The **`observe()`** method of the IntersectionObserver interface adds an element to the set of target elements being watched by the IntersectionObserver. One observer has one set of thresholds and one root, but can watch multiple target elements for visibility changes in keeping with those.
   */
  observe(target: Element): void;

  /**
   * The **`takeRecords()`** method of the IntersectionObserver interface returns an array of IntersectionObserverEntry objects, one for each targeted element which has experienced an intersection change since the last time the intersections were checked, either explicitly through a call to this method or implicitly by an automatic call to the observer's callback.
   */
  takeRecords(): IntersectionObserverEntry[];

  /**
   * The **`unobserve()`** method of the IntersectionObserver interface instructs the IntersectionObserver to stop observing the specified target element.
   */
  unobserve(target: Element): void;

  /**
   * Prototype shared by instances of `IntersectionObserver`. Use it to inspect the instance API.
   */
  static prototype: IntersectionObserver;

  /**
   * Construct an instance with `new IntersectionObserver(callback, options)`.
   *
   * The **`IntersectionObserver`** interface of the Intersection Observer API provides a way to asynchronously observe changes in the intersection of a target element with an ancestor element or with a top-level document's viewport. The ancestor element or viewport is referred to as the root.
   */
  constructor(callback: IntersectionObserverCallback, options?: IntersectionObserverInit);
}

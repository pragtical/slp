/**
 * Use `PromiseSettledResult` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type PromiseSettledResult<T> = PromiseFulfilledResult<T> | PromiseRejectedResult;

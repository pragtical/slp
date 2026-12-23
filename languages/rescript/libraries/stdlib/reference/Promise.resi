/** Use `Promise` from the ReScript standard library. */
module Promise: {

  /** `resolve(value)` creates a resolved Promise with a given `value`. See [`Promise.resolve`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/resolve) on MDN. */
  let resolve: ('a) => t<'a>

  /** `reject(exn)` reject a Promise. See [`Promise.reject`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/reject) on MDN. */
  let reject: (exn) => t<_>

  /** `make(callback)` creates a new Promise based on a `callback` that receives two uncurried functions `resolve` and `reject` for defining the Promise's result. */
  let make: (('a => unit, 'e => unit) => unit) => t<'a>

  /** `withResolvers()` returns a object containing a new promise with functions to resolve or reject it. See [`Promise.withResolvers`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/withResolvers) on MDN. */
  let withResolvers: (unit) => promiseAndResolvers<_>

  /** `catch(promise, errorCallback)` registers an exception handler in a promise chain. The `errorCallback` receives an `exn` value that can later be refined into a JS error or ReScript error. The `errorCallback` needs to return a promise with the same type as the consumed promise. See [`Promise.catch`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/catch) on MDN. */
  let catch: (t<'a>, exn => t<'a>) => t<'a>

  /** `then(promise, callback)` returns a new promise based on the result of `promise`'s value. The `callback` needs to explicitly return a new promise via `resolve`. It is **not allowed** to resolve a nested promise (like `resolve(resolve(1))`). See [`Promise.then`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/then) on MDN. ## Examples */
  let then: (t<'a>, 'a => t<'b>) => t<'b>

  /** `thenResolve(promise, callback)` converts an encapsulated value of a promise into another promise wrapped value. It is **not allowed** to return a promise within the provided callback (e.g. `thenResolve(value => resolve(value))`). */
  let thenResolve: (t<'a>, 'a => 'b) => t<'b>

  /** `finally(promise, callback)` is used to execute a function that is called no matter if a promise was resolved or rejected. It will return the same `promise` it originally received. See [`Promise.finally`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/finally) on MDN. */
  let finally: (t<'a>, unit => unit) => t<'a>

  /** `race(arr)` runs all promises concurrently and returns promise settles with the eventual state of the first promise that settles. See [`Promise.race`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/race) on MDN. */
  let race: (array<t<'a>>) => t<'a>

  /** `any(arr)` runs all promises concurrently and returns promise fulfills when any of the input's promises fulfills, with this first fulfillment value. See [`Promise.any`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/any) on MDN. */
  let any: (array<t<'a>>) => t<'a>

  /** `all(promises)` runs all promises concurrently and returns a promise fulfills when all of the input's promises fulfill, with an array of the fulfillment values. See [`Promise.all`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/all) on MDN. */
  let all: (array<t<'a>>) => t<array<'a>>

  /** `all2((p1, p2))`. Like `all()`, but with a fixed size tuple of 2 */
  let all2: ((t<'a>, t<'b>)) => t<('a, 'b)>

  /** `all3((p1, p2, p3))`. Like `all()`, but with a fixed size tuple of 3 */
  let all3: ((t<'a>, t<'b>, t<'c>)) => t<('a, 'b, 'c)>

  /** `all4((p1, p2, p3, p4))`. Like `all()`, but with a fixed size tuple of 4 */
  let all4: ((t<'a>, t<'b>, t<'c>, t<'d>)) => t<('a, 'b, 'c, 'd)>

  /** `all5((p1, p2, p3, p4, p5))`. Like `all()`, but with a fixed size tuple of 5 */
  let all5: ((t<'a>, t<'b>, t<'c>, t<'d>, t<'e>)) => t<('a, 'b, 'c, 'd, 'e)>

  /** `all6((p1, p2, p4, p5, p6))`. Like `all()`, but with a fixed size tuple of 6 ") */
  let all6: ((t<'a>, t<'b>, t<'c>, t<'d>, t<'e>, t<'f>)) => t<('a, 'b, 'c, 'd, 'e, 'f)>

  /** `allSettled(promises)` runs all promises concurrently and returns promise fulfills when all of the input's promises settle with an array of objects that describe the outcome of each promise. See [`Promise.allSettled`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Promise/allSettled) on MDN. */
  let allSettled: (array<t<'a>>) => t<array<settledResult<'a>>>

  /** `allSettled2((p1, p2))`. Like `allSettled()`, but with a fixed size tuple of 2 */
  let allSettled2: ((t<'a>, t<'b>)) => t<(settledResult<'a>, settledResult<'b>)>

  /** `allSettled3((p1, p2, p3))`. Like `allSettled()`, but with a fixed size tuple of 3 */
  let allSettled3: ((t<'a>, t<'b>, t<'c>)) => t<(

  /** `allSettled4((p1, p2, p3, p4))`. Like `allSettled()`, but with a fixed size tuple of 4 */
  let allSettled4: ((t<'a>, t<'b>, t<'c>, t<'d>)) => t<(

  /** `allSettled5((p1, p2, p3, p4, p5))`. Like `allSettled()`, but with a fixed size tuple of 5 */
  let allSettled5: ((t<'a>, t<'b>, t<'c>, t<'d>, t<'e>)) => t<(

  /** `allSettled6((p1, p2, p4, p5, p6))`. Like `allSettled()`, but with a fixed size tuple of 6 ") */
  let allSettled6: ((t<'a>, t<'b>, t<'c>, t<'d>, t<'e>, t<'f>)) => t<(

  /** `ignore(promise)` ignores the provided promise and returns unit. */
  let ignore: (promise<'a>) => unit

}

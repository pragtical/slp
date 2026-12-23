import haxe.http.HttpStatus;

/** HTTP Request Status */
class HttpStatus {

  /** Use `HttpStatus.Accepted:HttpStatus = 202` in the `haxe.http.HttpStatus` API. */
  var Accepted: HttpStatus = 202

  /** Use `HttpStatus.AlreadyReported:HttpStatus = 208` in the `haxe.http.HttpStatus` API. */
  var AlreadyReported: HttpStatus = 208

  /** Use `HttpStatus.BadGateway:HttpStatus = 502` in the `haxe.http.HttpStatus` API. */
  var BadGateway: HttpStatus = 502

  /** Use `HttpStatus.BadRequest:HttpStatus = 400` in the `haxe.http.HttpStatus` API. */
  var BadRequest: HttpStatus = 400

  /** Use `HttpStatus.Conflict:HttpStatus = 409` in the `haxe.http.HttpStatus` API. */
  var Conflict: HttpStatus = 409

  /** Use `HttpStatus.Continue:HttpStatus = 100` in the `haxe.http.HttpStatus` API. */
  var Continue: HttpStatus = 100

  /** Use `HttpStatus.Created:HttpStatus = 201` in the `haxe.http.HttpStatus` API. */
  var Created: HttpStatus = 201

  /** Use `HttpStatus.ExpectationFailed:HttpStatus = 417` in the `haxe.http.HttpStatus` API. */
  var ExpectationFailed: HttpStatus = 417

  /** Use `HttpStatus.FailedDependency:HttpStatus = 424` in the `haxe.http.HttpStatus` API. */
  var FailedDependency: HttpStatus = 424

  /** Use `HttpStatus.Forbidden:HttpStatus = 403` in the `haxe.http.HttpStatus` API. */
  var Forbidden: HttpStatus = 403

  /** Use `HttpStatus.Found:HttpStatus = 302` in the `haxe.http.HttpStatus` API. */
  var Found: HttpStatus = 302

  /** Use `HttpStatus.GatewayTimeout:HttpStatus = 504` in the `haxe.http.HttpStatus` API. */
  var GatewayTimeout: HttpStatus = 504

  /** Use `HttpStatus.Gone:HttpStatus = 410` in the `haxe.http.HttpStatus` API. */
  var Gone: HttpStatus = 410

  /** Use `HttpStatus.HTTPVersionNotSupported:HttpStatus = 505` in the `haxe.http.HttpStatus` API. */
  var HTTPVersionNotSupported: HttpStatus = 505

  /** Use `HttpStatus.IMUsed:HttpStatus = 226` in the `haxe.http.HttpStatus` API. */
  var IMUsed: HttpStatus = 226

  /** Use `HttpStatus.ImATeapot:HttpStatus = 418` in the `haxe.http.HttpStatus` API. */
  var ImATeapot: HttpStatus = 418

  /** Use `HttpStatus.InsufficientStorage:HttpStatus = 507` in the `haxe.http.HttpStatus` API. */
  var InsufficientStorage: HttpStatus = 507

  /** Use `HttpStatus.InternalServerError:HttpStatus = 500` in the `haxe.http.HttpStatus` API. */
  var InternalServerError: HttpStatus = 500

  /** Use `HttpStatus.LengthRequired:HttpStatus = 411` in the `haxe.http.HttpStatus` API. */
  var LengthRequired: HttpStatus = 411

  /** Use `HttpStatus.Locked:HttpStatus = 423` in the `haxe.http.HttpStatus` API. */
  var Locked: HttpStatus = 423

  /** Use `HttpStatus.LoopDetected:HttpStatus = 508` in the `haxe.http.HttpStatus` API. */
  var LoopDetected: HttpStatus = 508

  /** Use `HttpStatus.MethodNotAllowed:HttpStatus = 405` in the `haxe.http.HttpStatus` API. */
  var MethodNotAllowed: HttpStatus = 405

  /** Use `HttpStatus.MisdirectedRequest:HttpStatus = 421` in the `haxe.http.HttpStatus` API. */
  var MisdirectedRequest: HttpStatus = 421

  /** Use `HttpStatus.MovedPermanently:HttpStatus = 301` in the `haxe.http.HttpStatus` API. */
  var MovedPermanently: HttpStatus = 301

  /** Use `HttpStatus.MultiStatus:HttpStatus = 207` in the `haxe.http.HttpStatus` API. */
  var MultiStatus: HttpStatus = 207

  /** Use `HttpStatus.MultipleChoices:HttpStatus = 300` in the `haxe.http.HttpStatus` API. */
  var MultipleChoices: HttpStatus = 300

  /** Use `HttpStatus.NetworkAuthenticationRequired:HttpStatus = 511` in the `haxe.http.HttpStatus` API. */
  var NetworkAuthenticationRequired: HttpStatus = 511

  /** Use `HttpStatus.NoContent:HttpStatus = 204` in the `haxe.http.HttpStatus` API. */
  var NoContent: HttpStatus = 204

  /** Use `HttpStatus.NonAuthoritativeInformation:HttpStatus = 203` in the `haxe.http.HttpStatus` API. */
  var NonAuthoritativeInformation: HttpStatus = 203

  /** Use `HttpStatus.NotAcceptable:HttpStatus = 406` in the `haxe.http.HttpStatus` API. */
  var NotAcceptable: HttpStatus = 406

  /** Use `HttpStatus.NotExtended:HttpStatus = 510` in the `haxe.http.HttpStatus` API. */
  var NotExtended: HttpStatus = 510

  /** Use `HttpStatus.NotFound:HttpStatus = 404` in the `haxe.http.HttpStatus` API. */
  var NotFound: HttpStatus = 404

  /** Use `HttpStatus.NotImplemented:HttpStatus = 501` in the `haxe.http.HttpStatus` API. */
  var NotImplemented: HttpStatus = 501

  /** Use `HttpStatus.NotModified:HttpStatus = 304` in the `haxe.http.HttpStatus` API. */
  var NotModified: HttpStatus = 304

  /** Use `HttpStatus.OK:HttpStatus = 200` in the `haxe.http.HttpStatus` API. */
  var OK: HttpStatus = 200

  /** Use `HttpStatus.PartialContent:HttpStatus = 206` in the `haxe.http.HttpStatus` API. */
  var PartialContent: HttpStatus = 206

  /** Use `HttpStatus.PayloadTooLarge:HttpStatus = 413` in the `haxe.http.HttpStatus` API. */
  var PayloadTooLarge: HttpStatus = 413

  /** Use `HttpStatus.PaymentRequired:HttpStatus = 402` in the `haxe.http.HttpStatus` API. */
  var PaymentRequired: HttpStatus = 402

  /** Use `HttpStatus.PermanentRedirect:HttpStatus = 308` in the `haxe.http.HttpStatus` API. */
  var PermanentRedirect: HttpStatus = 308

  /** Use `HttpStatus.PreconditionFailed:HttpStatus = 412` in the `haxe.http.HttpStatus` API. */
  var PreconditionFailed: HttpStatus = 412

  /** Use `HttpStatus.PreconditionRequired:HttpStatus = 428` in the `haxe.http.HttpStatus` API. */
  var PreconditionRequired: HttpStatus = 428

  /** Use `HttpStatus.Processing:HttpStatus = 102` in the `haxe.http.HttpStatus` API. */
  var Processing: HttpStatus = 102

  /** Use `HttpStatus.ProxyAuthenticationRequired:HttpStatus = 407` in the `haxe.http.HttpStatus` API. */
  var ProxyAuthenticationRequired: HttpStatus = 407

  /** Use `HttpStatus.RangeNotSatisfiable:HttpStatus = 416` in the `haxe.http.HttpStatus` API. */
  var RangeNotSatisfiable: HttpStatus = 416

  /** Use `HttpStatus.RequestHeaderFieldsTooLarge:HttpStatus = 431` in the `haxe.http.HttpStatus` API. */
  var RequestHeaderFieldsTooLarge: HttpStatus = 431

  /** Use `HttpStatus.RequestTimeout:HttpStatus = 408` in the `haxe.http.HttpStatus` API. */
  var RequestTimeout: HttpStatus = 408

  /** Use `HttpStatus.ResetContent:HttpStatus = 205` in the `haxe.http.HttpStatus` API. */
  var ResetContent: HttpStatus = 205

  /** Use `HttpStatus.SeeOther:HttpStatus = 303` in the `haxe.http.HttpStatus` API. */
  var SeeOther: HttpStatus = 303

  /** Use `HttpStatus.ServiceUnavailable:HttpStatus = 503` in the `haxe.http.HttpStatus` API. */
  var ServiceUnavailable: HttpStatus = 503

  /** Use `HttpStatus.SwitchProxy:HttpStatus = 306` in the `haxe.http.HttpStatus` API. */
  var SwitchProxy: HttpStatus = 306

  /** Use `HttpStatus.SwitchingProtocols:HttpStatus = 101` in the `haxe.http.HttpStatus` API. */
  var SwitchingProtocols: HttpStatus = 101

  /** Use `HttpStatus.TemporaryRedirect:HttpStatus = 307` in the `haxe.http.HttpStatus` API. */
  var TemporaryRedirect: HttpStatus = 307

  /** Use `HttpStatus.TooManyRequests:HttpStatus = 429` in the `haxe.http.HttpStatus` API. */
  var TooManyRequests: HttpStatus = 429

  /** Use `HttpStatus.URITooLong:HttpStatus = 414` in the `haxe.http.HttpStatus` API. */
  var URITooLong: HttpStatus = 414

  /** Use `HttpStatus.Unauthorized:HttpStatus = 401` in the `haxe.http.HttpStatus` API. */
  var Unauthorized: HttpStatus = 401

  /** Use `HttpStatus.UnavailableForLegalReasons:HttpStatus = 451` in the `haxe.http.HttpStatus` API. */
  var UnavailableForLegalReasons: HttpStatus = 451

  /** Use `HttpStatus.UnprocessableEntity:HttpStatus = 422` in the `haxe.http.HttpStatus` API. */
  var UnprocessableEntity: HttpStatus = 422

  /** Use `HttpStatus.UnsupportedMediaType:HttpStatus = 415` in the `haxe.http.HttpStatus` API. */
  var UnsupportedMediaType: HttpStatus = 415

  /** Use `HttpStatus.UpgradeRequired:HttpStatus = 426` in the `haxe.http.HttpStatus` API. */
  var UpgradeRequired: HttpStatus = 426

  /** Use `HttpStatus.UseProxy:HttpStatus = 305` in the `haxe.http.HttpStatus` API. */
  var UseProxy: HttpStatus = 305

  /** Use `HttpStatus.VariantAlsoNegotiates:HttpStatus = 506` in the `haxe.http.HttpStatus` API. */
  var VariantAlsoNegotiates: HttpStatus = 506

}

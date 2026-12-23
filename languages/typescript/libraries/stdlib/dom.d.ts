/**
 * Use `NodeFilter` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type NodeFilter = ((node: Node) => number) | { acceptNode(node: Node): number; };

/**
 * Use `XPathNSResolver` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type XPathNSResolver = ((prefix: string | null) => string | null) | { lookupNamespaceURI(prefix: string | null): string | null; };

/**
 * Use `SVGMatrix` as a type annotation. The alias has no runtime constructor.
 */
type SVGMatrix = DOMMatrix;

/**
 * Use `WebKitCSSMatrix` as a type annotation. The alias has no runtime constructor.
 */
type WebKitCSSMatrix = DOMMatrix;

/**
 * Use `SVGPoint` as a type annotation. The alias has no runtime constructor.
 */
type SVGPoint = DOMPoint;

/**
 * Use `SVGRect` as a type annotation. The alias has no runtime constructor.
 */
type SVGRect = DOMRect;

/**
 * Use `webkitURL` as a type annotation. The alias has no runtime constructor.
 */
type webkitURL = URL;

/**
 * Use `ElementTagNameMap` as a type annotation. The alias has no runtime constructor.
 */
type ElementTagNameMap = HTMLElementTagNameMap & Pick<SVGElementTagNameMap, Exclude<keyof SVGElementTagNameMap, keyof HTMLElementTagNameMap>>;

/**
 * Use `AlgorithmIdentifier` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type AlgorithmIdentifier = Algorithm | string;

/**
 * Use `AllowSharedBufferSource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type AllowSharedBufferSource = ArrayBufferLike | ArrayBufferView<ArrayBufferLike>;

/**
 * Use `AutoFill` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type AutoFill = AutoFillBase | `${OptionalPrefixToken<AutoFillSection>}${OptionalPrefixToken<AutoFillAddressKind>}${AutoFillField}${OptionalPostfixToken<AutoFillCredentialField>}`;

/**
 * Use `AutoFillField` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type AutoFillField = AutoFillNormalField | `${OptionalPrefixToken<AutoFillContactKind>}${AutoFillContactField}`;

/**
 * Use `AutoFillSection` as a type annotation. The alias has no runtime constructor.
 */
type AutoFillSection = `section-${string}`;

/**
 * Use `Base64URLString` as a type annotation. The alias has no runtime constructor.
 */
type Base64URLString = string;

/**
 * Use `BigInteger` as a type annotation. The alias has no runtime constructor.
 */
type BigInteger = Uint8Array<ArrayBuffer>;

/**
 * Use `BlobPart` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type BlobPart = BufferSource | Blob | string;

/**
 * Use `BodyInit` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type BodyInit = ReadableStream | XMLHttpRequestBodyInit;

/**
 * Use `BufferSource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type BufferSource = ArrayBufferView<ArrayBuffer> | ArrayBuffer;

/**
 * Use `COSEAlgorithmIdentifier` as a type annotation. The alias has no runtime constructor.
 */
type COSEAlgorithmIdentifier = number;

/**
 * Use `CSSKeywordish` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type CSSKeywordish = string | CSSKeywordValue;

/**
 * Use `CSSNumberish` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type CSSNumberish = number | CSSNumericValue;

/**
 * Use `CSSPerspectiveValue` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type CSSPerspectiveValue = CSSNumericValue | CSSKeywordish;

/**
 * Use `CSSUnparsedSegment` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type CSSUnparsedSegment = string | CSSVariableReferenceValue;

/**
 * Use `CanvasImageSource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type CanvasImageSource = HTMLOrSVGImageElement | HTMLVideoElement | HTMLCanvasElement | ImageBitmap | OffscreenCanvas | VideoFrame;

/**
 * Use `ClipboardItemData` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ClipboardItemData = Promise<string | Blob>;

/**
 * Use `ClipboardItems` as a type annotation. The alias has no runtime constructor.
 */
type ClipboardItems = ClipboardItem[];

/**
 * Use `ConstrainBoolean` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ConstrainBoolean = boolean | ConstrainBooleanParameters;

/**
 * Use `ConstrainBooleanOrDOMString` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ConstrainBooleanOrDOMString = boolean | string | ConstrainBooleanOrDOMStringParameters;

/**
 * Use `ConstrainDOMString` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ConstrainDOMString = string | string[] | ConstrainDOMStringParameters;

/**
 * Use `ConstrainDouble` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ConstrainDouble = number | ConstrainDoubleRange;

/**
 * Use `ConstrainULong` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ConstrainULong = number | ConstrainULongRange;

/**
 * Use `CookieList` as a type annotation. The alias has no runtime constructor.
 */
type CookieList = CookieListItem[];

/**
 * Use `DOMHighResTimeStamp` as a type annotation. The alias has no runtime constructor.
 */
type DOMHighResTimeStamp = number;

/**
 * Use `EpochTimeStamp` as a type annotation. The alias has no runtime constructor.
 */
type EpochTimeStamp = number;

/**
 * Use `EventListenerOrEventListenerObject` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type EventListenerOrEventListenerObject = EventListener | EventListenerObject;

/**
 * Use `FileSystemWriteChunkType` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type FileSystemWriteChunkType = BufferSource | Blob | string | WriteParams;

/**
 * Use `Float32List` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type Float32List = Float32Array<ArrayBufferLike> | GLfloat[];

/**
 * Use `FormDataEntryValue` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type FormDataEntryValue = File | string;

/**
 * Use `GLbitfield` as a type annotation. The alias has no runtime constructor.
 */
type GLbitfield = number;

/**
 * Use `GLboolean` as a type annotation. The alias has no runtime constructor.
 */
type GLboolean = boolean;

/**
 * Use `GLclampf` as a type annotation. The alias has no runtime constructor.
 */
type GLclampf = number;

/**
 * Use `GLenum` as a type annotation. The alias has no runtime constructor.
 */
type GLenum = number;

/**
 * Use `GLfloat` as a type annotation. The alias has no runtime constructor.
 */
type GLfloat = number;

/**
 * Use `GLint` as a type annotation. The alias has no runtime constructor.
 */
type GLint = number;

/**
 * Use `GLint64` as a type annotation. The alias has no runtime constructor.
 */
type GLint64 = number;

/**
 * Use `GLintptr` as a type annotation. The alias has no runtime constructor.
 */
type GLintptr = number;

/**
 * Use `GLsizei` as a type annotation. The alias has no runtime constructor.
 */
type GLsizei = number;

/**
 * Use `GLsizeiptr` as a type annotation. The alias has no runtime constructor.
 */
type GLsizeiptr = number;

/**
 * Use `GLuint` as a type annotation. The alias has no runtime constructor.
 */
type GLuint = number;

/**
 * Use `GLuint64` as a type annotation. The alias has no runtime constructor.
 */
type GLuint64 = number;

/**
 * Use `GPUBindingResource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type GPUBindingResource = GPUSampler | GPUTexture | GPUTextureView | GPUBuffer | GPUBufferBinding | GPUExternalTexture;

/**
 * Use `GPUBufferDynamicOffset` as a type annotation. The alias has no runtime constructor.
 */
type GPUBufferDynamicOffset = number;

/**
 * Use `GPUBufferUsageFlags` as a type annotation. The alias has no runtime constructor.
 */
type GPUBufferUsageFlags = number;

/**
 * Use `GPUColor` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type GPUColor = number[] | GPUColorDict;

/**
 * Use `GPUColorWriteFlags` as a type annotation. The alias has no runtime constructor.
 */
type GPUColorWriteFlags = number;

/**
 * Use `GPUCopyExternalImageSource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type GPUCopyExternalImageSource = ImageBitmap | ImageData | HTMLImageElement | HTMLVideoElement | VideoFrame | HTMLCanvasElement | OffscreenCanvas;

/**
 * Use `GPUDepthBias` as a type annotation. The alias has no runtime constructor.
 */
type GPUDepthBias = number;

/**
 * Use `GPUExtent3D` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type GPUExtent3D = GPUIntegerCoordinate[] | GPUExtent3DDict;

/**
 * Use `GPUFlagsConstant` as a type annotation. The alias has no runtime constructor.
 */
type GPUFlagsConstant = number;

/**
 * Use `GPUIndex32` as a type annotation. The alias has no runtime constructor.
 */
type GPUIndex32 = number;

/**
 * Use `GPUIntegerCoordinate` as a type annotation. The alias has no runtime constructor.
 */
type GPUIntegerCoordinate = number;

/**
 * Use `GPUIntegerCoordinateOut` as a type annotation. The alias has no runtime constructor.
 */
type GPUIntegerCoordinateOut = number;

/**
 * Use `GPUMapModeFlags` as a type annotation. The alias has no runtime constructor.
 */
type GPUMapModeFlags = number;

/**
 * Use `GPUOrigin2D` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type GPUOrigin2D = GPUIntegerCoordinate[] | GPUOrigin2DDict;

/**
 * Use `GPUOrigin3D` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type GPUOrigin3D = GPUIntegerCoordinate[] | GPUOrigin3DDict;

/**
 * Use `GPUPipelineConstantValue` as a type annotation. The alias has no runtime constructor.
 */
type GPUPipelineConstantValue = number;

/**
 * Use `GPUSampleMask` as a type annotation. The alias has no runtime constructor.
 */
type GPUSampleMask = number;

/**
 * Use `GPUShaderStageFlags` as a type annotation. The alias has no runtime constructor.
 */
type GPUShaderStageFlags = number;

/**
 * Use `GPUSignedOffset32` as a type annotation. The alias has no runtime constructor.
 */
type GPUSignedOffset32 = number;

/**
 * Use `GPUSize32` as a type annotation. The alias has no runtime constructor.
 */
type GPUSize32 = number;

/**
 * Use `GPUSize32Out` as a type annotation. The alias has no runtime constructor.
 */
type GPUSize32Out = number;

/**
 * Use `GPUSize64` as a type annotation. The alias has no runtime constructor.
 */
type GPUSize64 = number;

/**
 * Use `GPUSize64Out` as a type annotation. The alias has no runtime constructor.
 */
type GPUSize64Out = number;

/**
 * Use `GPUStencilValue` as a type annotation. The alias has no runtime constructor.
 */
type GPUStencilValue = number;

/**
 * Use `GPUTextureUsageFlags` as a type annotation. The alias has no runtime constructor.
 */
type GPUTextureUsageFlags = number;

/**
 * Use `HTMLOrSVGImageElement` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type HTMLOrSVGImageElement = HTMLImageElement | SVGImageElement;

/**
 * Use `HTMLOrSVGScriptElement` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type HTMLOrSVGScriptElement = HTMLScriptElement | SVGScriptElement;

/**
 * Use `HashAlgorithmIdentifier` as a type annotation. The alias has no runtime constructor.
 */
type HashAlgorithmIdentifier = AlgorithmIdentifier;

/**
 * Use `HeadersInit` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type HeadersInit = [string, string][] | Record<string, string> | Headers;

/**
 * Use `IDBValidKey` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type IDBValidKey = number | string | Date | BufferSource | IDBValidKey[];

/**
 * Use `ImageBitmapSource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ImageBitmapSource = CanvasImageSource | Blob | ImageData;

/**
 * Use `ImageBufferSource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ImageBufferSource = AllowSharedBufferSource | ReadableStream;

/**
 * Use `ImageDataArray` as a type annotation. The alias has no runtime constructor.
 */
type ImageDataArray = Uint8ClampedArray<ArrayBuffer>;

/**
 * Use `Int32List` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type Int32List = Int32Array<ArrayBufferLike> | GLint[];

/**
 * Use `LineAndPositionSetting` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type LineAndPositionSetting = number | AutoKeyword;

/**
 * Use `MediaProvider` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type MediaProvider = MediaStream | MediaSource | Blob;

/**
 * Use `MessageEventSource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type MessageEventSource = WindowProxy | MessagePort | ServiceWorker;

/**
 * Use a supported string literal such as `"attributes"` where `MutationRecordType` is expected.
 */
type MutationRecordType = "attributes" | "characterData" | "childList";

/**
 * Use `NamedCurve` as a type annotation. The alias has no runtime constructor.
 */
type NamedCurve = string;

/**
 * Use `OffscreenRenderingContext` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type OffscreenRenderingContext = OffscreenCanvasRenderingContext2D | ImageBitmapRenderingContext | WebGLRenderingContext | WebGL2RenderingContext | GPUCanvasContext;

/**
 * Use `OnBeforeUnloadEventHandler` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type OnBeforeUnloadEventHandler = OnBeforeUnloadEventHandlerNonNull | null;

/**
 * Use `OnErrorEventHandler` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type OnErrorEventHandler = OnErrorEventHandlerNonNull | null;

/**
 * Use `OptionalPostfixToken` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type OptionalPostfixToken<T extends string> = ` ${T}` | "";

/**
 * Use `OptionalPrefixToken` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type OptionalPrefixToken<T extends string> = `${T} ` | "";

/**
 * Use `PerformanceEntryList` as a type annotation. The alias has no runtime constructor.
 */
type PerformanceEntryList = PerformanceEntry[];

/**
 * Use `PublicKeyCredentialClientCapabilities` as a type annotation. The alias has no runtime constructor.
 */
type PublicKeyCredentialClientCapabilities = Record<string, boolean>;

/**
 * Use `RTCRtpReceiverTransform` as a type annotation. The alias has no runtime constructor.
 */
type RTCRtpReceiverTransform = RTCRtpScriptTransform;

/**
 * Use `RTCRtpSenderTransform` as a type annotation. The alias has no runtime constructor.
 */
type RTCRtpSenderTransform = RTCRtpScriptTransform;

/**
 * Use `ReadableStreamController` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ReadableStreamController<T> = ReadableStreamDefaultController<T> | ReadableByteStreamController;

/**
 * Use `ReadableStreamReadResult` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ReadableStreamReadResult<T> = ReadableStreamReadValueResult<T> | ReadableStreamReadDoneResult<T>;

/**
 * Use `ReadableStreamReader` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type ReadableStreamReader<T> = ReadableStreamDefaultReader<T> | ReadableStreamBYOBReader;

/**
 * Use `RenderingContext` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type RenderingContext = CanvasRenderingContext2D | ImageBitmapRenderingContext | WebGLRenderingContext | WebGL2RenderingContext | GPUCanvasContext;

/**
 * Use `ReportList` as a type annotation. The alias has no runtime constructor.
 */
type ReportList = Report[];

/**
 * Use `RequestInfo` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type RequestInfo = Request | string;

/**
 * Use `SanitizerAttribute` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type SanitizerAttribute = string | SanitizerAttributeNamespace;

/**
 * Use `SanitizerElement` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type SanitizerElement = string | SanitizerElementNamespace;

/**
 * Use `SanitizerElementWithAttributes` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type SanitizerElementWithAttributes = string | SanitizerElementNamespaceWithAttributes;

/**
 * Use a supported string literal such as `"forward"` where `SelectionDirection` is expected.
 */
type SelectionDirection = "forward" | "backward" | "none";

/**
 * Use `TexImageSource` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type TexImageSource = ImageBitmap | ImageData | HTMLImageElement | HTMLCanvasElement | HTMLVideoElement | OffscreenCanvas | VideoFrame;

/**
 * Use `TimerHandler` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type TimerHandler = string | Function;

/**
 * Use `Transferable` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type Transferable = OffscreenCanvas | ImageBitmap | MessagePort | MediaSourceHandle | ReadableStream | WritableStream | TransformStream | AudioData | VideoFrame | RTCDataChannel | ArrayBuffer;

/**
 * Use `URLPatternInput` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type URLPatternInput = string | URLPatternInit;

/**
 * Use `Uint32List` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type Uint32List = Uint32Array<ArrayBufferLike> | GLuint[];

/**
 * Use `VibratePattern` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type VibratePattern = number | number[];

/**
 * Use `WindowProxy` as a type annotation. The alias has no runtime constructor.
 */
type WindowProxy = Window;

/**
 * Use `XMLHttpRequestBodyInit` as a type annotation. Narrow the union before accessing a member specific to one alternative.
 */
type XMLHttpRequestBodyInit = Blob | BufferSource | FormData | URLSearchParams | string;

/**
 * Use a supported string literal such as `"aac"` where `AacBitstreamFormat` is expected.
 */
type AacBitstreamFormat = "aac" | "adts";

/**
 * Use a supported string literal such as `"center"` where `AlignSetting` is expected.
 */
type AlignSetting = "center" | "end" | "left" | "right" | "start";

/**
 * Use a supported string literal such as `"discard"` where `AlphaOption` is expected.
 */
type AlphaOption = "discard" | "keep";

/**
 * Use a supported string literal such as `"finished"` where `AnimationPlayState` is expected.
 */
type AnimationPlayState = "finished" | "idle" | "paused" | "running";

/**
 * Use a supported string literal such as `"active"` where `AnimationReplaceState` is expected.
 */
type AnimationReplaceState = "active" | "persisted" | "removed";

/**
 * Use a supported string literal such as `"segments"` where `AppendMode` is expected.
 */
type AppendMode = "segments" | "sequence";

/**
 * Use a supported string literal such as `"direct"` where `AttestationConveyancePreference` is expected.
 */
type AttestationConveyancePreference = "direct" | "enterprise" | "indirect" | "none";

/**
 * Use a supported string literal such as `"balanced"` where `AudioContextLatencyCategory` is expected.
 */
type AudioContextLatencyCategory = "balanced" | "interactive" | "playback";

/**
 * Use a supported string literal such as `"closed"` where `AudioContextState` is expected.
 */
type AudioContextState = "closed" | "interrupted" | "running" | "suspended";

/**
 * Use a supported string literal such as `"f32"` where `AudioSampleFormat` is expected.
 */
type AudioSampleFormat = "f32" | "f32-planar" | "s16" | "s16-planar" | "s32" | "s32-planar" | "u8" | "u8-planar";

/**
 * Use a supported string literal such as `"cross-platform"` where `AuthenticatorAttachment` is expected.
 */
type AuthenticatorAttachment = "cross-platform" | "platform";

/**
 * Use a supported string literal such as `"ble"` where `AuthenticatorTransport` is expected.
 */
type AuthenticatorTransport = "ble" | "hybrid" | "internal" | "nfc" | "usb";

/**
 * Use a supported string literal such as `"billing"` where `AutoFillAddressKind` is expected.
 */
type AutoFillAddressKind = "billing" | "shipping";

/**
 * Use a supported string literal such as `""` where `AutoFillBase` is expected.
 */
type AutoFillBase = "" | "off" | "on";

/**
 * Use a supported string literal such as `"email"` where `AutoFillContactField` is expected.
 */
type AutoFillContactField = "email" | "tel" | "tel-area-code" | "tel-country-code" | "tel-extension" | "tel-local" | "tel-local-prefix" | "tel-local-suffix" | "tel-national";

/**
 * Use a supported string literal such as `"home"` where `AutoFillContactKind` is expected.
 */
type AutoFillContactKind = "home" | "mobile" | "work";

/**
 * Use a supported string literal such as `"webauthn"` where `AutoFillCredentialField` is expected.
 */
type AutoFillCredentialField = "webauthn";

/**
 * Use a supported string literal such as `"additional-name"` where `AutoFillNormalField` is expected.
 */
type AutoFillNormalField = "additional-name" | "address-level1" | "address-level2" | "address-level3" | "address-level4" | "address-line1" | "address-line2" | "address-line3" | "bday-day" | "bday-month" | "bday-year" | "cc-csc" | "cc-exp" | "cc-exp-month" | "cc-exp-year" | "cc-family-name" | "cc-given-name" | "cc-name" | "cc-number" | "cc-type" | "country" | "country-name" | "current-password" | "family-name" | "given-name" | "honorific-prefix" | "honorific-suffix" | "name" | "new-password" | "one-time-code" | "organization" | "postal-code" | "street-address" | "transaction-amount" | "transaction-currency" | "username";

/**
 * Use a supported string literal such as `"auto"` where `AutoKeyword` is expected.
 */
type AutoKeyword = "auto";

/**
 * Use a supported string literal such as `"a-rate"` where `AutomationRate` is expected.
 */
type AutomationRate = "a-rate" | "k-rate";

/**
 * Use a supported string literal such as `"annexb"` where `AvcBitstreamFormat` is expected.
 */
type AvcBitstreamFormat = "annexb" | "avc";

/**
 * Use a supported string literal such as `"arraybuffer"` where `BinaryType` is expected.
 */
type BinaryType = "arraybuffer" | "blob";

/**
 * Use a supported string literal such as `"allpass"` where `BiquadFilterType` is expected.
 */
type BiquadFilterType = "allpass" | "bandpass" | "highpass" | "highshelf" | "lowpass" | "lowshelf" | "notch" | "peaking";

/**
 * Use a supported string literal such as `"constant"` where `BitrateMode` is expected.
 */
type BitrateMode = "constant" | "variable";

/**
 * Use a supported string literal such as `"clamp"` where `CSSMathOperator` is expected.
 */
type CSSMathOperator = "clamp" | "invert" | "max" | "min" | "negate" | "product" | "sum";

/**
 * Use a supported string literal such as `"angle"` where `CSSNumericBaseType` is expected.
 */
type CSSNumericBaseType = "angle" | "flex" | "frequency" | "length" | "percent" | "resolution" | "time";

/**
 * Use a supported string literal such as `""` where `CanPlayTypeResult` is expected.
 */
type CanPlayTypeResult = "" | "maybe" | "probably";

/**
 * Use a supported string literal such as `"inherit"` where `CanvasDirection` is expected.
 */
type CanvasDirection = "inherit" | "ltr" | "rtl";

/**
 * Use a supported string literal such as `"evenodd"` where `CanvasFillRule` is expected.
 */
type CanvasFillRule = "evenodd" | "nonzero";

/**
 * Use a supported string literal such as `"auto"` where `CanvasFontKerning` is expected.
 */
type CanvasFontKerning = "auto" | "none" | "normal";

/**
 * Use a supported string literal such as `"condensed"` where `CanvasFontStretch` is expected.
 */
type CanvasFontStretch = "condensed" | "expanded" | "extra-condensed" | "extra-expanded" | "normal" | "semi-condensed" | "semi-expanded" | "ultra-condensed" | "ultra-expanded";

/**
 * Use a supported string literal such as `"all-petite-caps"` where `CanvasFontVariantCaps` is expected.
 */
type CanvasFontVariantCaps = "all-petite-caps" | "all-small-caps" | "normal" | "petite-caps" | "small-caps" | "titling-caps" | "unicase";

/**
 * Use a supported string literal such as `"butt"` where `CanvasLineCap` is expected.
 */
type CanvasLineCap = "butt" | "round" | "square";

/**
 * Use a supported string literal such as `"bevel"` where `CanvasLineJoin` is expected.
 */
type CanvasLineJoin = "bevel" | "miter" | "round";

/**
 * Use a supported string literal such as `"center"` where `CanvasTextAlign` is expected.
 */
type CanvasTextAlign = "center" | "end" | "left" | "right" | "start";

/**
 * Use a supported string literal such as `"alphabetic"` where `CanvasTextBaseline` is expected.
 */
type CanvasTextBaseline = "alphabetic" | "bottom" | "hanging" | "ideographic" | "middle" | "top";

/**
 * Use a supported string literal such as `"auto"` where `CanvasTextRendering` is expected.
 */
type CanvasTextRendering = "auto" | "geometricPrecision" | "optimizeLegibility" | "optimizeSpeed";

/**
 * Use a supported string literal such as `"clamped-max"` where `ChannelCountMode` is expected.
 */
type ChannelCountMode = "clamped-max" | "explicit" | "max";

/**
 * Use a supported string literal such as `"discrete"` where `ChannelInterpretation` is expected.
 */
type ChannelInterpretation = "discrete" | "speakers";

/**
 * Use a supported string literal such as `"all"` where `ClientTypes` is expected.
 */
type ClientTypes = "all" | "sharedworker" | "window" | "worker";

/**
 * Use a supported string literal such as `"closed"` where `CodecState` is expected.
 */
type CodecState = "closed" | "configured" | "unconfigured";

/**
 * Use a supported string literal such as `"p3"` where `ColorGamut` is expected.
 */
type ColorGamut = "p3" | "rec2020" | "srgb";

/**
 * Use a supported string literal such as `"default"` where `ColorSpaceConversion` is expected.
 */
type ColorSpaceConversion = "default" | "none";

/**
 * Use a supported string literal such as `"accumulate"` where `CompositeOperation` is expected.
 */
type CompositeOperation = "accumulate" | "add" | "replace";

/**
 * Use a supported string literal such as `"accumulate"` where `CompositeOperationOrAuto` is expected.
 */
type CompositeOperationOrAuto = "accumulate" | "add" | "auto" | "replace";

/**
 * Use a supported string literal such as `"deflate"` where `CompressionFormat` is expected.
 */
type CompressionFormat = "deflate" | "deflate-raw" | "gzip";

/**
 * Use a supported string literal such as `"lax"` where `CookieSameSite` is expected.
 */
type CookieSameSite = "lax" | "none" | "strict";

/**
 * Use a supported string literal such as `"conditional"` where `CredentialMediationRequirement` is expected.
 */
type CredentialMediationRequirement = "conditional" | "optional" | "required" | "silent";

/**
 * Use a supported string literal such as `"application/xhtml+xml"` where `DOMParserSupportedType` is expected.
 */
type DOMParserSupportedType = "application/xhtml+xml" | "application/xml" | "image/svg+xml" | "text/html" | "text/xml";

/**
 * Use a supported string literal such as `""` where `DirectionSetting` is expected.
 */
type DirectionSetting = "" | "lr" | "rl";

/**
 * Use a supported string literal such as `"browser"` where `DisplayCaptureSurfaceType` is expected.
 */
type DisplayCaptureSurfaceType = "browser" | "monitor" | "window";

/**
 * Use a supported string literal such as `"exponential"` where `DistanceModelType` is expected.
 */
type DistanceModelType = "exponential" | "inverse" | "linear";

/**
 * Use a supported string literal such as `"complete"` where `DocumentReadyState` is expected.
 */
type DocumentReadyState = "complete" | "interactive" | "loading";

/**
 * Use a supported string literal such as `"hidden"` where `DocumentVisibilityState` is expected.
 */
type DocumentVisibilityState = "hidden" | "visible";

/**
 * Use a supported string literal such as `"delta"` where `EncodedAudioChunkType` is expected.
 */
type EncodedAudioChunkType = "delta" | "key";

/**
 * Use a supported string literal such as `"delta"` where `EncodedVideoChunkType` is expected.
 */
type EncodedVideoChunkType = "delta" | "key";

/**
 * Use a supported string literal such as `"decode"` where `EndOfStreamError` is expected.
 */
type EndOfStreamError = "decode" | "network";

/**
 * Use a supported string literal such as `"native"` where `EndingType` is expected.
 */
type EndingType = "native" | "transparent";

/**
 * Use a supported string literal such as `"directory"` where `FileSystemHandleKind` is expected.
 */
type FileSystemHandleKind = "directory" | "file";

/**
 * Use a supported string literal such as `"auto"` where `FillLightMode` is expected.
 */
type FillLightMode = "auto" | "flash" | "off";

/**
 * Use a supported string literal such as `"auto"` where `FillMode` is expected.
 */
type FillMode = "auto" | "backwards" | "both" | "forwards" | "none";

/**
 * Use a supported string literal such as `"auto"` where `FontDisplay` is expected.
 */
type FontDisplay = "auto" | "block" | "fallback" | "optional" | "swap";

/**
 * Use a supported string literal such as `"error"` where `FontFaceLoadStatus` is expected.
 */
type FontFaceLoadStatus = "error" | "loaded" | "loading" | "unloaded";

/**
 * Use a supported string literal such as `"loaded"` where `FontFaceSetLoadStatus` is expected.
 */
type FontFaceSetLoadStatus = "loaded" | "loading";

/**
 * Use a supported string literal such as `"auto"` where `FullscreenNavigationUI` is expected.
 */
type FullscreenNavigationUI = "auto" | "hide" | "show";

/**
 * Use a supported string literal such as `"clamp-to-edge"` where `GPUAddressMode` is expected.
 */
type GPUAddressMode = "clamp-to-edge" | "mirror-repeat" | "repeat";

/**
 * Use a supported string literal such as `"auto"` where `GPUAutoLayoutMode` is expected.
 */
type GPUAutoLayoutMode = "auto";

/**
 * Use a supported string literal such as `"constant"` where `GPUBlendFactor` is expected.
 */
type GPUBlendFactor = "constant" | "dst" | "dst-alpha" | "one" | "one-minus-constant" | "one-minus-dst" | "one-minus-dst-alpha" | "one-minus-src" | "one-minus-src-alpha" | "src" | "src-alpha" | "src-alpha-saturated" | "zero";

/**
 * Use a supported string literal such as `"add"` where `GPUBlendOperation` is expected.
 */
type GPUBlendOperation = "add" | "max" | "min" | "reverse-subtract" | "subtract";

/**
 * Use a supported string literal such as `"read-only-storage"` where `GPUBufferBindingType` is expected.
 */
type GPUBufferBindingType = "read-only-storage" | "storage" | "uniform";

/**
 * Use a supported string literal such as `"mapped"` where `GPUBufferMapState` is expected.
 */
type GPUBufferMapState = "mapped" | "pending" | "unmapped";

/**
 * Use a supported string literal such as `"opaque"` where `GPUCanvasAlphaMode` is expected.
 */
type GPUCanvasAlphaMode = "opaque" | "premultiplied";

/**
 * Use a supported string literal such as `"extended"` where `GPUCanvasToneMappingMode` is expected.
 */
type GPUCanvasToneMappingMode = "extended" | "standard";

/**
 * Use a supported string literal such as `"always"` where `GPUCompareFunction` is expected.
 */
type GPUCompareFunction = "always" | "equal" | "greater" | "greater-equal" | "less" | "less-equal" | "never" | "not-equal";

/**
 * Use a supported string literal such as `"error"` where `GPUCompilationMessageType` is expected.
 */
type GPUCompilationMessageType = "error" | "info" | "warning";

/**
 * Use a supported string literal such as `"back"` where `GPUCullMode` is expected.
 */
type GPUCullMode = "back" | "front" | "none";

/**
 * Use a supported string literal such as `"destroyed"` where `GPUDeviceLostReason` is expected.
 */
type GPUDeviceLostReason = "destroyed" | "unknown";

/**
 * Use a supported string literal such as `"internal"` where `GPUErrorFilter` is expected.
 */
type GPUErrorFilter = "internal" | "out-of-memory" | "validation";

/**
 * Use a supported string literal such as `"bgra8unorm-storage"` where `GPUFeatureName` is expected.
 */
type GPUFeatureName = "bgra8unorm-storage" | "clip-distances" | "core-features-and-limits" | "depth-clip-control" | "depth32float-stencil8" | "dual-source-blending" | "float32-blendable" | "float32-filterable" | "indirect-first-instance" | "primitive-index" | "rg11b10ufloat-renderable" | "shader-f16" | "subgroups" | "texture-compression-astc" | "texture-compression-astc-sliced-3d" | "texture-compression-bc" | "texture-compression-bc-sliced-3d" | "texture-compression-etc2" | "texture-formats-tier1" | "timestamp-query";

/**
 * Use a supported string literal such as `"linear"` where `GPUFilterMode` is expected.
 */
type GPUFilterMode = "linear" | "nearest";

/**
 * Use a supported string literal such as `"ccw"` where `GPUFrontFace` is expected.
 */
type GPUFrontFace = "ccw" | "cw";

/**
 * Use a supported string literal such as `"uint16"` where `GPUIndexFormat` is expected.
 */
type GPUIndexFormat = "uint16" | "uint32";

/**
 * Use a supported string literal such as `"clear"` where `GPULoadOp` is expected.
 */
type GPULoadOp = "clear" | "load";

/**
 * Use a supported string literal such as `"linear"` where `GPUMipmapFilterMode` is expected.
 */
type GPUMipmapFilterMode = "linear" | "nearest";

/**
 * Use a supported string literal such as `"internal"` where `GPUPipelineErrorReason` is expected.
 */
type GPUPipelineErrorReason = "internal" | "validation";

/**
 * Use a supported string literal such as `"high-performance"` where `GPUPowerPreference` is expected.
 */
type GPUPowerPreference = "high-performance" | "low-power";

/**
 * Use a supported string literal such as `"line-list"` where `GPUPrimitiveTopology` is expected.
 */
type GPUPrimitiveTopology = "line-list" | "line-strip" | "point-list" | "triangle-list" | "triangle-strip";

/**
 * Use a supported string literal such as `"occlusion"` where `GPUQueryType` is expected.
 */
type GPUQueryType = "occlusion" | "timestamp";

/**
 * Use a supported string literal such as `"comparison"` where `GPUSamplerBindingType` is expected.
 */
type GPUSamplerBindingType = "comparison" | "filtering" | "non-filtering";

/**
 * Use a supported string literal such as `"decrement-clamp"` where `GPUStencilOperation` is expected.
 */
type GPUStencilOperation = "decrement-clamp" | "decrement-wrap" | "increment-clamp" | "increment-wrap" | "invert" | "keep" | "replace" | "zero";

/**
 * Use a supported string literal such as `"read-only"` where `GPUStorageTextureAccess` is expected.
 */
type GPUStorageTextureAccess = "read-only" | "read-write" | "write-only";

/**
 * Use a supported string literal such as `"discard"` where `GPUStoreOp` is expected.
 */
type GPUStoreOp = "discard" | "store";

/**
 * Use a supported string literal such as `"all"` where `GPUTextureAspect` is expected.
 */
type GPUTextureAspect = "all" | "depth-only" | "stencil-only";

/**
 * Use a supported string literal such as `"1d"` where `GPUTextureDimension` is expected.
 */
type GPUTextureDimension = "1d" | "2d" | "3d";

/**
 * Use a supported string literal such as `"astc-10x10-unorm"` where `GPUTextureFormat` is expected.
 */
type GPUTextureFormat = "astc-10x10-unorm" | "astc-10x10-unorm-srgb" | "astc-10x5-unorm" | "astc-10x5-unorm-srgb" | "astc-10x6-unorm" | "astc-10x6-unorm-srgb" | "astc-10x8-unorm" | "astc-10x8-unorm-srgb" | "astc-12x10-unorm" | "astc-12x10-unorm-srgb" | "astc-12x12-unorm" | "astc-12x12-unorm-srgb" | "astc-4x4-unorm" | "astc-4x4-unorm-srgb" | "astc-5x4-unorm" | "astc-5x4-unorm-srgb" | "astc-5x5-unorm" | "astc-5x5-unorm-srgb" | "astc-6x5-unorm" | "astc-6x5-unorm-srgb" | "astc-6x6-unorm" | "astc-6x6-unorm-srgb" | "astc-8x5-unorm" | "astc-8x5-unorm-srgb" | "astc-8x6-unorm" | "astc-8x6-unorm-srgb" | "astc-8x8-unorm" | "astc-8x8-unorm-srgb" | "bc1-rgba-unorm" | "bc1-rgba-unorm-srgb" | "bc2-rgba-unorm" | "bc2-rgba-unorm-srgb" | "bc3-rgba-unorm" | "bc3-rgba-unorm-srgb" | "bc4-r-snorm" | "bc4-r-unorm" | "bc5-rg-snorm" | "bc5-rg-unorm" | "bc6h-rgb-float" | "bc6h-rgb-ufloat" | "bc7-rgba-unorm" | "bc7-rgba-unorm-srgb" | "bgra8unorm" | "bgra8unorm-srgb" | "depth16unorm" | "depth24plus" | "depth24plus-stencil8" | "depth32float" | "depth32float-stencil8" | "eac-r11snorm" | "eac-r11unorm" | "eac-rg11snorm" | "eac-rg11unorm" | "etc2-rgb8a1unorm" | "etc2-rgb8a1unorm-srgb" | "etc2-rgb8unorm" | "etc2-rgb8unorm-srgb" | "etc2-rgba8unorm" | "etc2-rgba8unorm-srgb" | "r16float" | "r16sint" | "r16snorm" | "r16uint" | "r16unorm" | "r32float" | "r32sint" | "r32uint" | "r8sint" | "r8snorm" | "r8uint" | "r8unorm" | "rg11b10ufloat" | "rg16float" | "rg16sint" | "rg16snorm" | "rg16uint" | "rg16unorm" | "rg32float" | "rg32sint" | "rg32uint" | "rg8sint" | "rg8snorm" | "rg8uint" | "rg8unorm" | "rgb10a2uint" | "rgb10a2unorm" | "rgb9e5ufloat" | "rgba16float" | "rgba16sint" | "rgba16snorm" | "rgba16uint" | "rgba16unorm" | "rgba32float" | "rgba32sint" | "rgba32uint" | "rgba8sint" | "rgba8snorm" | "rgba8uint" | "rgba8unorm" | "rgba8unorm-srgb" | "stencil8";

/**
 * Use a supported string literal such as `"depth"` where `GPUTextureSampleType` is expected.
 */
type GPUTextureSampleType = "depth" | "float" | "sint" | "uint" | "unfilterable-float";

/**
 * Use a supported string literal such as `"1d"` where `GPUTextureViewDimension` is expected.
 */
type GPUTextureViewDimension = "1d" | "2d" | "2d-array" | "3d" | "cube" | "cube-array";

/**
 * Use a supported string literal such as `"float16"` where `GPUVertexFormat` is expected.
 */
type GPUVertexFormat = "float16" | "float16x2" | "float16x4" | "float32" | "float32x2" | "float32x3" | "float32x4" | "sint16" | "sint16x2" | "sint16x4" | "sint32" | "sint32x2" | "sint32x3" | "sint32x4" | "sint8" | "sint8x2" | "sint8x4" | "snorm16" | "snorm16x2" | "snorm16x4" | "snorm8" | "snorm8x2" | "snorm8x4" | "uint16" | "uint16x2" | "uint16x4" | "uint32" | "uint32x2" | "uint32x3" | "uint32x4" | "uint8" | "uint8x2" | "uint8x4" | "unorm10-10-10-2" | "unorm16" | "unorm16x2" | "unorm16x4" | "unorm8" | "unorm8x2" | "unorm8x4" | "unorm8x4-bgra";

/**
 * Use a supported string literal such as `"instance"` where `GPUVertexStepMode` is expected.
 */
type GPUVertexStepMode = "instance" | "vertex";

/**
 * Use a supported string literal such as `"dual-rumble"` where `GamepadHapticEffectType` is expected.
 */
type GamepadHapticEffectType = "dual-rumble" | "trigger-rumble";

/**
 * Use a supported string literal such as `"complete"` where `GamepadHapticsResult` is expected.
 */
type GamepadHapticsResult = "complete" | "preempted";

/**
 * Use a supported string literal such as `""` where `GamepadMappingType` is expected.
 */
type GamepadMappingType = "" | "standard" | "xr-standard";

/**
 * Use a supported string literal such as `"color"` where `GlobalCompositeOperation` is expected.
 */
type GlobalCompositeOperation = "color" | "color-burn" | "color-dodge" | "copy" | "darken" | "destination-atop" | "destination-in" | "destination-out" | "destination-over" | "difference" | "exclusion" | "hard-light" | "hue" | "lighten" | "lighter" | "luminosity" | "multiply" | "overlay" | "saturation" | "screen" | "soft-light" | "source-atop" | "source-in" | "source-out" | "source-over" | "xor";

/**
 * Use a supported string literal such as `"no-preference"` where `HardwareAcceleration` is expected.
 */
type HardwareAcceleration = "no-preference" | "prefer-hardware" | "prefer-software";

/**
 * Use a supported string literal such as `"smpteSt2086"` where `HdrMetadataType` is expected.
 */
type HdrMetadataType = "smpteSt2086" | "smpteSt2094-10" | "smpteSt2094-40";

/**
 * Use a supported string literal such as `"grammar-error"` where `HighlightType` is expected.
 */
type HighlightType = "grammar-error" | "highlight" | "spelling-error";

/**
 * Use a supported string literal such as `"next"` where `IDBCursorDirection` is expected.
 */
type IDBCursorDirection = "next" | "nextunique" | "prev" | "prevunique";

/**
 * Use a supported string literal such as `"done"` where `IDBRequestReadyState` is expected.
 */
type IDBRequestReadyState = "done" | "pending";

/**
 * Use a supported string literal such as `"default"` where `IDBTransactionDurability` is expected.
 */
type IDBTransactionDurability = "default" | "relaxed" | "strict";

/**
 * Use a supported string literal such as `"readonly"` where `IDBTransactionMode` is expected.
 */
type IDBTransactionMode = "readonly" | "readwrite" | "versionchange";

/**
 * Use a supported string literal such as `"rgba-float16"` where `ImageDataPixelFormat` is expected.
 */
type ImageDataPixelFormat = "rgba-float16" | "rgba-unorm8";

/**
 * Use a supported string literal such as `"flipY"` where `ImageOrientation` is expected.
 */
type ImageOrientation = "flipY" | "from-image" | "none";

/**
 * Use a supported string literal such as `"high"` where `ImageSmoothingQuality` is expected.
 */
type ImageSmoothingQuality = "high" | "low" | "medium";

/**
 * Use a supported string literal such as `"afterbegin"` where `InsertPosition` is expected.
 */
type InsertPosition = "afterbegin" | "afterend" | "beforebegin" | "beforeend";

/**
 * Use a supported string literal such as `"accumulate"` where `IterationCompositeOperation` is expected.
 */
type IterationCompositeOperation = "accumulate" | "replace";

/**
 * Use a supported string literal such as `"jwk"` where `KeyFormat` is expected.
 */
type KeyFormat = "jwk" | "pkcs8" | "raw" | "spki";

/**
 * Use a supported string literal such as `"private"` where `KeyType` is expected.
 */
type KeyType = "private" | "public" | "secret";

/**
 * Use a supported string literal such as `"decrypt"` where `KeyUsage` is expected.
 */
type KeyUsage = "decrypt" | "deriveBits" | "deriveKey" | "encrypt" | "sign" | "unwrapKey" | "verify" | "wrapKey";

/**
 * Use a supported string literal such as `"quality"` where `LatencyMode` is expected.
 */
type LatencyMode = "quality" | "realtime";

/**
 * Use a supported string literal such as `"center"` where `LineAlignSetting` is expected.
 */
type LineAlignSetting = "center" | "end" | "start";

/**
 * Use a supported string literal such as `"exclusive"` where `LockMode` is expected.
 */
type LockMode = "exclusive" | "shared";

/**
 * Use a supported string literal such as `"logged-in"` where `LoginStatus` is expected.
 */
type LoginStatus = "logged-in" | "logged-out";

/**
 * Use a supported string literal such as `"closed"` where `MIDIPortConnectionState` is expected.
 */
type MIDIPortConnectionState = "closed" | "open" | "pending";

/**
 * Use a supported string literal such as `"connected"` where `MIDIPortDeviceState` is expected.
 */
type MIDIPortDeviceState = "connected" | "disconnected";

/**
 * Use a supported string literal such as `"input"` where `MIDIPortType` is expected.
 */
type MIDIPortType = "input" | "output";

/**
 * Use a supported string literal such as `"file"` where `MediaDecodingType` is expected.
 */
type MediaDecodingType = "file" | "media-source" | "webrtc";

/**
 * Use a supported string literal such as `"audioinput"` where `MediaDeviceKind` is expected.
 */
type MediaDeviceKind = "audioinput" | "audiooutput" | "videoinput";

/**
 * Use a supported string literal such as `"record"` where `MediaEncodingType` is expected.
 */
type MediaEncodingType = "record" | "webrtc";

/**
 * Use a supported string literal such as `"individualization-request"` where `MediaKeyMessageType` is expected.
 */
type MediaKeyMessageType = "individualization-request" | "license-release" | "license-renewal" | "license-request";

/**
 * Use a supported string literal such as `"closed-by-application"` where `MediaKeySessionClosedReason` is expected.
 */
type MediaKeySessionClosedReason = "closed-by-application" | "hardware-context-reset" | "internal-error" | "release-acknowledged" | "resource-evicted";

/**
 * Use a supported string literal such as `"persistent-license"` where `MediaKeySessionType` is expected.
 */
type MediaKeySessionType = "persistent-license" | "temporary";

/**
 * Use a supported string literal such as `"expired"` where `MediaKeyStatus` is expected.
 */
type MediaKeyStatus = "expired" | "internal-error" | "output-downscaled" | "output-restricted" | "released" | "status-pending" | "usable" | "usable-in-future";

/**
 * Use a supported string literal such as `"not-allowed"` where `MediaKeysRequirement` is expected.
 */
type MediaKeysRequirement = "not-allowed" | "optional" | "required";

/**
 * Use a supported string literal such as `"nexttrack"` where `MediaSessionAction` is expected.
 */
type MediaSessionAction = "nexttrack" | "pause" | "play" | "previoustrack" | "seekbackward" | "seekforward" | "seekto" | "skipad" | "stop";

/**
 * Use a supported string literal such as `"none"` where `MediaSessionPlaybackState` is expected.
 */
type MediaSessionPlaybackState = "none" | "paused" | "playing";

/**
 * Use a supported string literal such as `"ended"` where `MediaStreamTrackState` is expected.
 */
type MediaStreamTrackState = "ended" | "live";

/**
 * Use a supported string literal such as `"after-transition"` where `NavigationFocusReset` is expected.
 */
type NavigationFocusReset = "after-transition" | "manual";

/**
 * Use a supported string literal such as `"auto"` where `NavigationHistoryBehavior` is expected.
 */
type NavigationHistoryBehavior = "auto" | "push" | "replace";

/**
 * Use a supported string literal such as `"after-transition"` where `NavigationScrollBehavior` is expected.
 */
type NavigationScrollBehavior = "after-transition" | "manual";

/**
 * Use a supported string literal such as `"back_forward"` where `NavigationTimingType` is expected.
 */
type NavigationTimingType = "back_forward" | "navigate" | "reload";

/**
 * Use a supported string literal such as `"push"` where `NavigationType` is expected.
 */
type NavigationType = "push" | "reload" | "replace" | "traverse";

/**
 * Use a supported string literal such as `"auto"` where `NotificationDirection` is expected.
 */
type NotificationDirection = "auto" | "ltr" | "rtl";

/**
 * Use a supported string literal such as `"default"` where `NotificationPermission` is expected.
 */
type NotificationPermission = "default" | "denied" | "granted";

/**
 * Use a supported string literal such as `"2d"` where `OffscreenRenderingContextId` is expected.
 */
type OffscreenRenderingContextId = "2d" | "bitmaprenderer" | "webgl" | "webgl2" | "webgpu";

/**
 * Use a supported string literal such as `"ogg"` where `OpusBitstreamFormat` is expected.
 */
type OpusBitstreamFormat = "ogg" | "opus";

/**
 * Use a supported string literal such as `"any"` where `OrientationLockType` is expected.
 */
type OrientationLockType = "any" | "landscape" | "landscape-primary" | "landscape-secondary" | "natural" | "portrait" | "portrait-primary" | "portrait-secondary";

/**
 * Use a supported string literal such as `"landscape-primary"` where `OrientationType` is expected.
 */
type OrientationType = "landscape-primary" | "landscape-secondary" | "portrait-primary" | "portrait-secondary";

/**
 * Use a supported string literal such as `"custom"` where `OscillatorType` is expected.
 */
type OscillatorType = "custom" | "sawtooth" | "sine" | "square" | "triangle";

/**
 * Use a supported string literal such as `"2x"` where `OverSampleType` is expected.
 */
type OverSampleType = "2x" | "4x" | "none";

/**
 * Use a supported string literal such as `"HRTF"` where `PanningModelType` is expected.
 */
type PanningModelType = "HRTF" | "equalpower";

/**
 * Use a supported string literal such as `"fail"` where `PaymentComplete` is expected.
 */
type PaymentComplete = "fail" | "success" | "unknown";

/**
 * Use a supported string literal such as `"delivery"` where `PaymentShippingType` is expected.
 */
type PaymentShippingType = "delivery" | "pickup" | "shipping";

/**
 * Use a supported string literal such as `"camera"` where `PermissionName` is expected.
 */
type PermissionName = "camera" | "geolocation" | "microphone" | "midi" | "notifications" | "persistent-storage" | "push" | "screen-wake-lock" | "storage-access";

/**
 * Use a supported string literal such as `"denied"` where `PermissionState` is expected.
 */
type PermissionState = "denied" | "granted" | "prompt";

/**
 * Use a supported string literal such as `"alternate"` where `PlaybackDirection` is expected.
 */
type PlaybackDirection = "alternate" | "alternate-reverse" | "normal" | "reverse";

/**
 * Use a supported string literal such as `"auto"` where `PositionAlignSetting` is expected.
 */
type PositionAlignSetting = "auto" | "center" | "line-left" | "line-right";

/**
 * Use a supported string literal such as `"display-p3"` where `PredefinedColorSpace` is expected.
 */
type PredefinedColorSpace = "display-p3" | "srgb";

/**
 * Use a supported string literal such as `"default"` where `PremultiplyAlpha` is expected.
 */
type PremultiplyAlpha = "default" | "none" | "premultiply";

/**
 * Use a supported string literal such as `"attachment"` where `PresentationStyle` is expected.
 */
type PresentationStyle = "attachment" | "inline" | "unspecified";

/**
 * Use a supported string literal such as `"public-key"` where `PublicKeyCredentialType` is expected.
 */
type PublicKeyCredentialType = "public-key";

/**
 * Use a supported string literal such as `"auth"` where `PushEncryptionKeyName` is expected.
 */
type PushEncryptionKeyName = "auth" | "p256dh";

/**
 * Use a supported string literal such as `"balanced"` where `RTCBundlePolicy` is expected.
 */
type RTCBundlePolicy = "balanced" | "max-bundle" | "max-compat";

/**
 * Use a supported string literal such as `"closed"` where `RTCDataChannelState` is expected.
 */
type RTCDataChannelState = "closed" | "closing" | "connecting" | "open";

/**
 * Use a supported string literal such as `"balanced"` where `RTCDegradationPreference` is expected.
 */
type RTCDegradationPreference = "balanced" | "maintain-framerate" | "maintain-resolution";

/**
 * Use a supported string literal such as `"client"` where `RTCDtlsRole` is expected.
 */
type RTCDtlsRole = "client" | "server" | "unknown";

/**
 * Use a supported string literal such as `"closed"` where `RTCDtlsTransportState` is expected.
 */
type RTCDtlsTransportState = "closed" | "connected" | "connecting" | "failed" | "new";

/**
 * Use a supported string literal such as `"data-channel-failure"` where `RTCErrorDetailType` is expected.
 */
type RTCErrorDetailType = "data-channel-failure" | "dtls-failure" | "fingerprint-failure" | "hardware-encoder-error" | "hardware-encoder-not-available" | "sctp-failure" | "sdp-syntax-error";

/**
 * Use a supported string literal such as `"host"` where `RTCIceCandidateType` is expected.
 */
type RTCIceCandidateType = "host" | "prflx" | "relay" | "srflx";

/**
 * Use a supported string literal such as `"rtcp"` where `RTCIceComponent` is expected.
 */
type RTCIceComponent = "rtcp" | "rtp";

/**
 * Use a supported string literal such as `"checking"` where `RTCIceConnectionState` is expected.
 */
type RTCIceConnectionState = "checking" | "closed" | "completed" | "connected" | "disconnected" | "failed" | "new";

/**
 * Use a supported string literal such as `"complete"` where `RTCIceGathererState` is expected.
 */
type RTCIceGathererState = "complete" | "gathering" | "new";

/**
 * Use a supported string literal such as `"complete"` where `RTCIceGatheringState` is expected.
 */
type RTCIceGatheringState = "complete" | "gathering" | "new";

/**
 * Use a supported string literal such as `"tcp"` where `RTCIceProtocol` is expected.
 */
type RTCIceProtocol = "tcp" | "udp";

/**
 * Use a supported string literal such as `"controlled"` where `RTCIceRole` is expected.
 */
type RTCIceRole = "controlled" | "controlling" | "unknown";

/**
 * Use a supported string literal such as `"active"` where `RTCIceTcpCandidateType` is expected.
 */
type RTCIceTcpCandidateType = "active" | "passive" | "so";

/**
 * Use a supported string literal such as `"all"` where `RTCIceTransportPolicy` is expected.
 */
type RTCIceTransportPolicy = "all" | "relay";

/**
 * Use a supported string literal such as `"checking"` where `RTCIceTransportState` is expected.
 */
type RTCIceTransportState = "checking" | "closed" | "completed" | "connected" | "disconnected" | "failed" | "new";

/**
 * Use a supported string literal such as `"closed"` where `RTCPeerConnectionState` is expected.
 */
type RTCPeerConnectionState = "closed" | "connected" | "connecting" | "disconnected" | "failed" | "new";

/**
 * Use a supported string literal such as `"high"` where `RTCPriorityType` is expected.
 */
type RTCPriorityType = "high" | "low" | "medium" | "very-low";

/**
 * Use a supported string literal such as `"bandwidth"` where `RTCQualityLimitationReason` is expected.
 */
type RTCQualityLimitationReason = "bandwidth" | "cpu" | "none" | "other";

/**
 * Use a supported string literal such as `"require"` where `RTCRtcpMuxPolicy` is expected.
 */
type RTCRtcpMuxPolicy = "require";

/**
 * Use a supported string literal such as `"inactive"` where `RTCRtpTransceiverDirection` is expected.
 */
type RTCRtpTransceiverDirection = "inactive" | "recvonly" | "sendonly" | "sendrecv" | "stopped";

/**
 * Use a supported string literal such as `"closed"` where `RTCSctpTransportState` is expected.
 */
type RTCSctpTransportState = "closed" | "connected" | "connecting";

/**
 * Use a supported string literal such as `"answer"` where `RTCSdpType` is expected.
 */
type RTCSdpType = "answer" | "offer" | "pranswer" | "rollback";

/**
 * Use a supported string literal such as `"closed"` where `RTCSignalingState` is expected.
 */
type RTCSignalingState = "closed" | "have-local-offer" | "have-local-pranswer" | "have-remote-offer" | "have-remote-pranswer" | "stable";

/**
 * Use a supported string literal such as `"failed"` where `RTCStatsIceCandidatePairState` is expected.
 */
type RTCStatsIceCandidatePairState = "failed" | "frozen" | "in-progress" | "succeeded" | "waiting";

/**
 * Use a supported string literal such as `"candidate-pair"` where `RTCStatsType` is expected.
 */
type RTCStatsType = "candidate-pair" | "certificate" | "codec" | "data-channel" | "inbound-rtp" | "local-candidate" | "media-playout" | "media-source" | "outbound-rtp" | "peer-connection" | "remote-candidate" | "remote-inbound-rtp" | "remote-outbound-rtp" | "transport";

/**
 * Use a supported string literal such as `"byob"` where `ReadableStreamReaderMode` is expected.
 */
type ReadableStreamReaderMode = "byob";

/**
 * Use a supported string literal such as `"bytes"` where `ReadableStreamType` is expected.
 */
type ReadableStreamType = "bytes";

/**
 * Use a supported string literal such as `"closed"` where `ReadyState` is expected.
 */
type ReadyState = "closed" | "ended" | "open";

/**
 * Use a supported string literal such as `"inactive"` where `RecordingState` is expected.
 */
type RecordingState = "inactive" | "paused" | "recording";

/**
 * Use a supported string literal such as `"always"` where `RedEyeReduction` is expected.
 */
type RedEyeReduction = "always" | "controllable" | "never";

/**
 * Use a supported string literal such as `""` where `ReferrerPolicy` is expected.
 */
type ReferrerPolicy = "" | "no-referrer" | "no-referrer-when-downgrade" | "origin" | "origin-when-cross-origin" | "same-origin" | "strict-origin" | "strict-origin-when-cross-origin" | "unsafe-url";

/**
 * Use a supported string literal such as `"connected"` where `RemotePlaybackState` is expected.
 */
type RemotePlaybackState = "connected" | "connecting" | "disconnected";

/**
 * Use a supported string literal such as `"default"` where `RequestCache` is expected.
 */
type RequestCache = "default" | "force-cache" | "no-cache" | "no-store" | "only-if-cached" | "reload";

/**
 * Use a supported string literal such as `"include"` where `RequestCredentials` is expected.
 */
type RequestCredentials = "include" | "omit" | "same-origin";

/**
 * Use a supported string literal such as `""` where `RequestDestination` is expected.
 */
type RequestDestination = "" | "audio" | "audioworklet" | "document" | "embed" | "font" | "frame" | "iframe" | "image" | "manifest" | "object" | "paintworklet" | "report" | "script" | "sharedworker" | "style" | "track" | "video" | "worker" | "xslt";

/**
 * Use a supported string literal such as `"cors"` where `RequestMode` is expected.
 */
type RequestMode = "cors" | "navigate" | "no-cors" | "same-origin";

/**
 * Use a supported string literal such as `"auto"` where `RequestPriority` is expected.
 */
type RequestPriority = "auto" | "high" | "low";

/**
 * Use a supported string literal such as `"error"` where `RequestRedirect` is expected.
 */
type RequestRedirect = "error" | "follow" | "manual";

/**
 * Use a supported string literal such as `"discouraged"` where `ResidentKeyRequirement` is expected.
 */
type ResidentKeyRequirement = "discouraged" | "preferred" | "required";

/**
 * Use a supported string literal such as `"border-box"` where `ResizeObserverBoxOptions` is expected.
 */
type ResizeObserverBoxOptions = "border-box" | "content-box" | "device-pixel-content-box";

/**
 * Use a supported string literal such as `"high"` where `ResizeQuality` is expected.
 */
type ResizeQuality = "high" | "low" | "medium" | "pixelated";

/**
 * Use a supported string literal such as `"basic"` where `ResponseType` is expected.
 */
type ResponseType = "basic" | "cors" | "default" | "error" | "opaque" | "opaqueredirect";

/**
 * Use a supported string literal such as `"default"` where `SanitizerPresets` is expected.
 */
type SanitizerPresets = "default";

/**
 * Use a supported string literal such as `"block"` where `ScrollAxis` is expected.
 */
type ScrollAxis = "block" | "inline" | "x" | "y";

/**
 * Use a supported string literal such as `"auto"` where `ScrollBehavior` is expected.
 */
type ScrollBehavior = "auto" | "instant" | "smooth";

/**
 * Use a supported string literal such as `"center"` where `ScrollLogicalPosition` is expected.
 */
type ScrollLogicalPosition = "center" | "end" | "nearest" | "start";

/**
 * Use a supported string literal such as `"auto"` where `ScrollRestoration` is expected.
 */
type ScrollRestoration = "auto" | "manual";

/**
 * Use a supported string literal such as `""` where `ScrollSetting` is expected.
 */
type ScrollSetting = "" | "up";

/**
 * Use a supported string literal such as `"enforce"` where `SecurityPolicyViolationEventDisposition` is expected.
 */
type SecurityPolicyViolationEventDisposition = "enforce" | "report";

/**
 * Use a supported string literal such as `"end"` where `SelectionMode` is expected.
 */
type SelectionMode = "end" | "preserve" | "select" | "start";

/**
 * Use a supported string literal such as `"activated"` where `ServiceWorkerState` is expected.
 */
type ServiceWorkerState = "activated" | "activating" | "installed" | "installing" | "parsed" | "redundant";

/**
 * Use a supported string literal such as `"all"` where `ServiceWorkerUpdateViaCache` is expected.
 */
type ServiceWorkerUpdateViaCache = "all" | "imports" | "none";

/**
 * Use a supported string literal such as `"closed"` where `ShadowRootMode` is expected.
 */
type ShadowRootMode = "closed" | "open";

/**
 * Use a supported string literal such as `"manual"` where `SlotAssignmentMode` is expected.
 */
type SlotAssignmentMode = "manual" | "named";

/**
 * Use a supported string literal such as `"aborted"` where `SpeechRecognitionErrorCode` is expected.
 */
type SpeechRecognitionErrorCode = "aborted" | "audio-capture" | "language-not-supported" | "network" | "no-speech" | "not-allowed" | "phrases-not-supported" | "service-not-allowed";

/**
 * Use a supported string literal such as `"audio-busy"` where `SpeechSynthesisErrorCode` is expected.
 */
type SpeechSynthesisErrorCode = "audio-busy" | "audio-hardware" | "canceled" | "interrupted" | "invalid-argument" | "language-unavailable" | "network" | "not-allowed" | "synthesis-failed" | "synthesis-unavailable" | "text-too-long" | "voice-unavailable";

/**
 * Use a supported string literal such as `"background"` where `TaskPriority` is expected.
 */
type TaskPriority = "background" | "user-blocking" | "user-visible";

/**
 * Use a supported string literal such as `"captions"` where `TextTrackKind` is expected.
 */
type TextTrackKind = "captions" | "chapters" | "descriptions" | "metadata" | "subtitles";

/**
 * Use a supported string literal such as `"disabled"` where `TextTrackMode` is expected.
 */
type TextTrackMode = "disabled" | "hidden" | "showing";

/**
 * Use a supported string literal such as `"direct"` where `TouchType` is expected.
 */
type TouchType = "direct" | "stylus";

/**
 * Use a supported string literal such as `"hlg"` where `TransferFunction` is expected.
 */
type TransferFunction = "hlg" | "pq" | "srgb";

/**
 * Use a supported string literal such as `"discouraged"` where `UserVerificationRequirement` is expected.
 */
type UserVerificationRequirement = "discouraged" | "preferred" | "required";

/**
 * Use a supported string literal such as `"bt470bg"` where `VideoColorPrimaries` is expected.
 */
type VideoColorPrimaries = "bt470bg" | "bt709" | "smpte170m";

/**
 * Use a supported string literal such as `"constant"` where `VideoEncoderBitrateMode` is expected.
 */
type VideoEncoderBitrateMode = "constant" | "quantizer" | "variable";

/**
 * Use a supported string literal such as `"environment"` where `VideoFacingModeEnum` is expected.
 */
type VideoFacingModeEnum = "environment" | "left" | "right" | "user";

/**
 * Use a supported string literal such as `"bt470bg"` where `VideoMatrixCoefficients` is expected.
 */
type VideoMatrixCoefficients = "bt470bg" | "bt709" | "rgb" | "smpte170m";

/**
 * Use a supported string literal such as `"BGRA"` where `VideoPixelFormat` is expected.
 */
type VideoPixelFormat = "BGRA" | "BGRX" | "I420" | "I420A" | "I422" | "I444" | "NV12" | "RGBA" | "RGBX";

/**
 * Use a supported string literal such as `"bt709"` where `VideoTransferCharacteristics` is expected.
 */
type VideoTransferCharacteristics = "bt709" | "iec61966-2-1" | "smpte170m";

/**
 * Use a supported string literal such as `"screen"` where `WakeLockType` is expected.
 */
type WakeLockType = "screen";

/**
 * Use a supported string literal such as `"default"` where `WebGLPowerPreference` is expected.
 */
type WebGLPowerPreference = "default" | "high-performance" | "low-power";

/**
 * Use a supported string literal such as `"default"` where `WebTransportCongestionControl` is expected.
 */
type WebTransportCongestionControl = "default" | "low-latency" | "throughput";

/**
 * Use a supported string literal such as `"session"` where `WebTransportErrorSource` is expected.
 */
type WebTransportErrorSource = "session" | "stream";

/**
 * Use a supported string literal such as `"classic"` where `WorkerType` is expected.
 */
type WorkerType = "classic" | "module";

/**
 * Use a supported string literal such as `"seek"` where `WriteCommandType` is expected.
 */
type WriteCommandType = "seek" | "truncate" | "write";

/**
 * Use a supported string literal such as `""` where `XMLHttpRequestResponseType` is expected.
 */
type XMLHttpRequestResponseType = "" | "arraybuffer" | "blob" | "document" | "json" | "text";

/**
 * Svg element tag name map interface. Returned by `Element.closest()` and `Element.getElementsByTagName()`.
 */
declare class SVGElementTagNameMap {

  /**
   * The `a` tag maps to `SVGAElement`. Use `querySelector("a")` and handle a missing element.
   */
  a: SVGAElement;

  /**
   * The `animate` tag maps to `SVGAnimateElement`. Use `querySelector("animate")` and handle a missing element.
   */
  animate: SVGAnimateElement;

  /**
   * The `animateMotion` tag maps to `SVGAnimateMotionElement`. Use `querySelector("animateMotion")` and handle a missing element.
   */
  animateMotion: SVGAnimateMotionElement;

  /**
   * The `animateTransform` tag maps to `SVGAnimateTransformElement`. Use `querySelector("animateTransform")` and handle a missing element.
   */
  animateTransform: SVGAnimateTransformElement;

  /**
   * The `circle` tag maps to `SVGCircleElement`. Use `querySelector("circle")` and handle a missing element.
   */
  circle: SVGCircleElement;

  /**
   * The `clipPath` tag maps to `SVGClipPathElement`. Use `querySelector("clipPath")` and handle a missing element.
   */
  clipPath: SVGClipPathElement;

  /**
   * The `defs` tag maps to `SVGDefsElement`. Use `querySelector("defs")` and handle a missing element.
   */
  defs: SVGDefsElement;

  /**
   * The `desc` tag maps to `SVGDescElement`. Use `querySelector("desc")` and handle a missing element.
   */
  desc: SVGDescElement;

  /**
   * The `ellipse` tag maps to `SVGEllipseElement`. Use `querySelector("ellipse")` and handle a missing element.
   */
  ellipse: SVGEllipseElement;

  /**
   * The `feBlend` tag maps to `SVGFEBlendElement`. Use `querySelector("feBlend")` and handle a missing element.
   */
  feBlend: SVGFEBlendElement;

  /**
   * The `feColorMatrix` tag maps to `SVGFEColorMatrixElement`. Use `querySelector("feColorMatrix")` and handle a missing element.
   */
  feColorMatrix: SVGFEColorMatrixElement;

  /**
   * The `feComponentTransfer` tag maps to `SVGFEComponentTransferElement`. Use `querySelector("feComponentTransfer")` and handle a missing element.
   */
  feComponentTransfer: SVGFEComponentTransferElement;

  /**
   * The `feComposite` tag maps to `SVGFECompositeElement`. Use `querySelector("feComposite")` and handle a missing element.
   */
  feComposite: SVGFECompositeElement;

  /**
   * The `feConvolveMatrix` tag maps to `SVGFEConvolveMatrixElement`. Use `querySelector("feConvolveMatrix")` and handle a missing element.
   */
  feConvolveMatrix: SVGFEConvolveMatrixElement;

  /**
   * The `feDiffuseLighting` tag maps to `SVGFEDiffuseLightingElement`. Use `querySelector("feDiffuseLighting")` and handle a missing element.
   */
  feDiffuseLighting: SVGFEDiffuseLightingElement;

  /**
   * The `feDisplacementMap` tag maps to `SVGFEDisplacementMapElement`. Use `querySelector("feDisplacementMap")` and handle a missing element.
   */
  feDisplacementMap: SVGFEDisplacementMapElement;

  /**
   * The `feDistantLight` tag maps to `SVGFEDistantLightElement`. Use `querySelector("feDistantLight")` and handle a missing element.
   */
  feDistantLight: SVGFEDistantLightElement;

  /**
   * The `feDropShadow` tag maps to `SVGFEDropShadowElement`. Use `querySelector("feDropShadow")` and handle a missing element.
   */
  feDropShadow: SVGFEDropShadowElement;

  /**
   * The `feFlood` tag maps to `SVGFEFloodElement`. Use `querySelector("feFlood")` and handle a missing element.
   */
  feFlood: SVGFEFloodElement;

  /**
   * The `feFuncA` tag maps to `SVGFEFuncAElement`. Use `querySelector("feFuncA")` and handle a missing element.
   */
  feFuncA: SVGFEFuncAElement;

  /**
   * The `feFuncB` tag maps to `SVGFEFuncBElement`. Use `querySelector("feFuncB")` and handle a missing element.
   */
  feFuncB: SVGFEFuncBElement;

  /**
   * The `feFuncG` tag maps to `SVGFEFuncGElement`. Use `querySelector("feFuncG")` and handle a missing element.
   */
  feFuncG: SVGFEFuncGElement;

  /**
   * The `feFuncR` tag maps to `SVGFEFuncRElement`. Use `querySelector("feFuncR")` and handle a missing element.
   */
  feFuncR: SVGFEFuncRElement;

  /**
   * The `feGaussianBlur` tag maps to `SVGFEGaussianBlurElement`. Use `querySelector("feGaussianBlur")` and handle a missing element.
   */
  feGaussianBlur: SVGFEGaussianBlurElement;

  /**
   * The `feImage` tag maps to `SVGFEImageElement`. Use `querySelector("feImage")` and handle a missing element.
   */
  feImage: SVGFEImageElement;

  /**
   * The `feMerge` tag maps to `SVGFEMergeElement`. Use `querySelector("feMerge")` and handle a missing element.
   */
  feMerge: SVGFEMergeElement;

  /**
   * The `feMergeNode` tag maps to `SVGFEMergeNodeElement`. Use `querySelector("feMergeNode")` and handle a missing element.
   */
  feMergeNode: SVGFEMergeNodeElement;

  /**
   * The `feMorphology` tag maps to `SVGFEMorphologyElement`. Use `querySelector("feMorphology")` and handle a missing element.
   */
  feMorphology: SVGFEMorphologyElement;

  /**
   * The `feOffset` tag maps to `SVGFEOffsetElement`. Use `querySelector("feOffset")` and handle a missing element.
   */
  feOffset: SVGFEOffsetElement;

  /**
   * The `fePointLight` tag maps to `SVGFEPointLightElement`. Use `querySelector("fePointLight")` and handle a missing element.
   */
  fePointLight: SVGFEPointLightElement;

  /**
   * The `feSpecularLighting` tag maps to `SVGFESpecularLightingElement`. Use `querySelector("feSpecularLighting")` and handle a missing element.
   */
  feSpecularLighting: SVGFESpecularLightingElement;

  /**
   * The `feSpotLight` tag maps to `SVGFESpotLightElement`. Use `querySelector("feSpotLight")` and handle a missing element.
   */
  feSpotLight: SVGFESpotLightElement;

  /**
   * The `feTile` tag maps to `SVGFETileElement`. Use `querySelector("feTile")` and handle a missing element.
   */
  feTile: SVGFETileElement;

  /**
   * The `feTurbulence` tag maps to `SVGFETurbulenceElement`. Use `querySelector("feTurbulence")` and handle a missing element.
   */
  feTurbulence: SVGFETurbulenceElement;

  /**
   * The `filter` tag maps to `SVGFilterElement`. Use `querySelector("filter")` and handle a missing element.
   */
  filter: SVGFilterElement;

  /**
   * The `foreignObject` tag maps to `SVGForeignObjectElement`. Use `querySelector("foreignObject")` and handle a missing element.
   */
  foreignObject: SVGForeignObjectElement;

  /**
   * The `g` tag maps to `SVGGElement`. Use `querySelector("g")` and handle a missing element.
   */
  g: SVGGElement;

  /**
   * The `image` tag maps to `SVGImageElement`. Use `querySelector("image")` and handle a missing element.
   */
  image: SVGImageElement;

  /**
   * The `line` tag maps to `SVGLineElement`. Use `querySelector("line")` and handle a missing element.
   */
  line: SVGLineElement;

  /**
   * The `linearGradient` tag maps to `SVGLinearGradientElement`. Use `querySelector("linearGradient")` and handle a missing element.
   */
  linearGradient: SVGLinearGradientElement;

  /**
   * The `marker` tag maps to `SVGMarkerElement`. Use `querySelector("marker")` and handle a missing element.
   */
  marker: SVGMarkerElement;

  /**
   * The `mask` tag maps to `SVGMaskElement`. Use `querySelector("mask")` and handle a missing element.
   */
  mask: SVGMaskElement;

  /**
   * The `metadata` tag maps to `SVGMetadataElement`. Use `querySelector("metadata")` and handle a missing element.
   */
  metadata: SVGMetadataElement;

  /**
   * The `mpath` tag maps to `SVGMPathElement`. Use `querySelector("mpath")` and handle a missing element.
   */
  mpath: SVGMPathElement;

  /**
   * The `path` tag maps to `SVGPathElement`. Use `querySelector("path")` and handle a missing element.
   */
  path: SVGPathElement;

  /**
   * The `pattern` tag maps to `SVGPatternElement`. Use `querySelector("pattern")` and handle a missing element.
   */
  pattern: SVGPatternElement;

  /**
   * The `polygon` tag maps to `SVGPolygonElement`. Use `querySelector("polygon")` and handle a missing element.
   */
  polygon: SVGPolygonElement;

  /**
   * The `polyline` tag maps to `SVGPolylineElement`. Use `querySelector("polyline")` and handle a missing element.
   */
  polyline: SVGPolylineElement;

  /**
   * The `radialGradient` tag maps to `SVGRadialGradientElement`. Use `querySelector("radialGradient")` and handle a missing element.
   */
  radialGradient: SVGRadialGradientElement;

  /**
   * The `rect` tag maps to `SVGRectElement`. Use `querySelector("rect")` and handle a missing element.
   */
  rect: SVGRectElement;

  /**
   * The `script` tag maps to `SVGScriptElement`. Use `querySelector("script")` and handle a missing element.
   */
  script: SVGScriptElement;

  /**
   * The `set` tag maps to `SVGSetElement`. Use `querySelector("set")` and handle a missing element.
   */
  set: SVGSetElement;

  /**
   * The `stop` tag maps to `SVGStopElement`. Use `querySelector("stop")` and handle a missing element.
   */
  stop: SVGStopElement;

  /**
   * The `style` tag maps to `SVGStyleElement`. Use `querySelector("style")` and handle a missing element.
   */
  style: SVGStyleElement;

  /**
   * The `svg` tag maps to `SVGSVGElement`. Use `querySelector("svg")` and handle a missing element.
   */
  svg: SVGSVGElement;

  /**
   * The `switch` tag maps to `SVGSwitchElement`. Use `querySelector("switch")` and handle a missing element.
   */
  switch: SVGSwitchElement;

  /**
   * The `symbol` tag maps to `SVGSymbolElement`. Use `querySelector("symbol")` and handle a missing element.
   */
  symbol: SVGSymbolElement;

  /**
   * The `text` tag maps to `SVGTextElement`. Use `querySelector("text")` and handle a missing element.
   */
  text: SVGTextElement;

  /**
   * The `textPath` tag maps to `SVGTextPathElement`. Use `querySelector("textPath")` and handle a missing element.
   */
  textPath: SVGTextPathElement;

  /**
   * The `title` tag maps to `SVGTitleElement`. Use `querySelector("title")` and handle a missing element.
   */
  title: SVGTitleElement;

  /**
   * The `tspan` tag maps to `SVGTSpanElement`. Use `querySelector("tspan")` and handle a missing element.
   */
  tspan: SVGTSpanElement;

  /**
   * The `use` tag maps to `SVGUseElement`. Use `querySelector("use")` and handle a missing element.
   */
  use: SVGUseElement;

  /**
   * The `view` tag maps to `SVGViewElement`. Use `querySelector("view")` and handle a missing element.
   */
  view: SVGViewElement;
}

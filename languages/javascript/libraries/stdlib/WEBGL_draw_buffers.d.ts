/**
 * The **`WEBGL_draw_buffers`** extension is part of the WebGL API and enables a fragment shader to write to several textures, which is useful for deferred shading, for example.
 */
declare class WEBGL_draw_buffers {

  /**
   * The **`WEBGL_draw_buffers.drawBuffersWEBGL()`** method is part of the WebGL API and allows you to define the draw buffers to which all fragment colors are written.
   */
  drawBuffersWEBGL(buffers: GLenum[]): void;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT0_WEBGL: 0x8CE0;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT1_WEBGL: 0x8CE1;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT2_WEBGL: 0x8CE2;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT3_WEBGL: 0x8CE3;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT4_WEBGL: 0x8CE4;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT5_WEBGL: 0x8CE5;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT6_WEBGL: 0x8CE6;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT7_WEBGL: 0x8CE7;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT8_WEBGL: 0x8CE8;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT9_WEBGL: 0x8CE9;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT10_WEBGL: 0x8CEA;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT11_WEBGL: 0x8CEB;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT12_WEBGL: 0x8CEC;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT13_WEBGL: 0x8CED;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT14_WEBGL: 0x8CEE;

  /**
   * Framebuffer color attachment point
   */
  COLOR_ATTACHMENT15_WEBGL: 0x8CEF;

  /**
   * Draw buffer
   */
  DRAW_BUFFER0_WEBGL: 0x8825;

  /**
   * Draw buffer
   */
  DRAW_BUFFER1_WEBGL: 0x8826;

  /**
   * Draw buffer
   */
  DRAW_BUFFER2_WEBGL: 0x8827;

  /**
   * Draw buffer
   */
  DRAW_BUFFER3_WEBGL: 0x8828;

  /**
   * Draw buffer
   */
  DRAW_BUFFER4_WEBGL: 0x8829;

  /**
   * Draw buffer
   */
  DRAW_BUFFER5_WEBGL: 0x882A;

  /**
   * Draw buffer
   */
  DRAW_BUFFER6_WEBGL: 0x882B;

  /**
   * Draw buffer
   */
  DRAW_BUFFER7_WEBGL: 0x882C;

  /**
   * Draw buffer
   */
  DRAW_BUFFER8_WEBGL: 0x882D;

  /**
   * Draw buffer
   */
  DRAW_BUFFER9_WEBGL: 0x882E;

  /**
   * Draw buffer
   */
  DRAW_BUFFER10_WEBGL: 0x882F;

  /**
   * Draw buffer
   */
  DRAW_BUFFER11_WEBGL: 0x8830;

  /**
   * Draw buffer
   */
  DRAW_BUFFER12_WEBGL: 0x8831;

  /**
   * Draw buffer
   */
  DRAW_BUFFER13_WEBGL: 0x8832;

  /**
   * Draw buffer
   */
  DRAW_BUFFER14_WEBGL: 0x8833;

  /**
   * Draw buffer
   */
  DRAW_BUFFER15_WEBGL: 0x8834;

  /**
   * Maximum number of framebuffer color attachment points
   */
  MAX_COLOR_ATTACHMENTS_WEBGL: 0x8CDF;

  /**
   * Maximum number of draw buffers
   */
  MAX_DRAW_BUFFERS_WEBGL: 0x8824;

  /**
   * The **`WEBGL_draw_buffers.drawBuffersWEBGL()`** method is part of the WebGL API and allows you to define the draw buffers to which all fragment colors are written.
   */
  drawBuffersWEBGL(buffers: Iterable<GLenum>): void;
}

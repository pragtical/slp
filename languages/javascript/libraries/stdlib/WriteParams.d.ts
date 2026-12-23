/**
 * Write params interface. Members include `data`, `position`, `size` and `type`.
 */
declare class WriteParams {

  /**
   * Optional data for `WriteParams`. Supply the field as `data: BufferSource | Blob | string | null`.
   */
  data: BufferSource | Blob | string | null;

  /**
   * Optional position for `WriteParams`. Supply the field as `position: number | null`.
   */
  position: number | null;

  /**
   * Optional size for `WriteParams`. Supply the field as `size: number | null`.
   */
  size: number | null;

  /**
   * Required type for `WriteParams`. Supply the field as `type: WriteCommandType`.
   */
  type: WriteCommandType;
}

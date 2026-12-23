/**
 * The type of `import.meta`.
 */
declare class ImportMeta {

  /**
   * Required URL for `ImportMeta`. Supply the field as `url: string`.
   */
  url: string;

  /**
   * Resolve on `ImportMeta`. Returns `string`.
   */
  resolve(specifier: string): string;
}

/**
 * Report interface. Members include `body`, `type` and `url`.
 */
declare class Report {

  /**
   * Optional body for `Report`. Supply the field as `body: ReportBody | null`.
   */
  body: ReportBody | null;

  /**
   * Optional type for `Report`. Supply the field as `type: string`.
   */
  type: string;

  /**
   * Optional URL for `Report`. Supply the field as `url: string`.
   */
  url: string;
}

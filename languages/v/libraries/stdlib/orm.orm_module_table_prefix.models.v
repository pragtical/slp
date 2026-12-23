// Use `import orm.orm_module_table_prefix.models` for models support. The module provides `SendSMSRequest`.
module models
  // Represents send sms request in `orm.orm_module_table_prefix.models`. Inspect `id`, `msg` and `msisdn` on an instance.
  pub struct SendSMSRequest {
  pub:
    // Identifier used to distinguish this `SendSMSRequest` from other entries.
    id int
    // Message of `SendSMSRequest`.
    msg string
    // Msisdn of `SendSMSRequest`.
    msisdn string
    // Sender of `SendSMSRequest`.
    sender string
  }

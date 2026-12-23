// Use `import math.internal` for internal support. Access its declarations through the module namespace.
module internal

  // Use `internal.f32_epsilon` for the declared value `1.1920928955078125e-07`.
  pub const f32_epsilon

  // Use `internal.f32_max` for the declared value `3.4028234663852886e+38`.
  pub const f32_max

  // Use `internal.f32_min` for the declared value `1.1754943508222875e-38`.
  pub const f32_min

  // contants to do fine tuning of precision for the functions
  // implemented in pure V
  pub const f64_epsilon

  // Use `internal.f64_max` for the declared value `1.7976931348623157e+308`.
  pub const f64_max

  // Use `internal.f64_min` for the declared value `2.2250738585072014e-308`.
  pub const f64_min

  // Use `internal.log_f32_epsilon` for the declared value `-1.5942385152878742e+01`.
  pub const log_f32_epsilon

  // Use `internal.log_f32_max` for the declared value `8.8722839052068352e+01`.
  pub const log_f32_max

  // Use `internal.log_f32_min` for the declared value `-8.7336544750553102e+01`.
  pub const log_f32_min

  // Use `internal.log_f64_epsilon` for the declared value `-3.6043653389117154e+01`.
  pub const log_f64_epsilon

  // Use `internal.log_f64_max` for the declared value `7.0978271289338397e+02`.
  pub const log_f64_max

  // Use `internal.log_f64_min` for the declared value `-7.0839641853226408e+02`.
  pub const log_f64_min

  // Use `internal.log_sflt_epsilon` for the declared value `-7.6246189861593985e+00`.
  pub const log_sflt_epsilon

  // Use `internal.max_f64_fact_arg` for the declared value `171.0`.
  pub const max_f64_fact_arg

  // Use `internal.max_int_fact_arg` for the declared value `170`.
  pub const max_int_fact_arg

  // Use `internal.max_long_f64_fact_arg` for the declared value `1755.5`.
  pub const max_long_f64_fact_arg

  // Use `internal.root3_f32_epsilon` for the declared value `4.9215666011518501e-03`.
  pub const root3_f32_epsilon

  // Use `internal.root3_f32_max` for the declared value `6.9814635196223242e+12`.
  pub const root3_f32_max

  // Use `internal.root3_f32_min` for the declared value `2.2737367544323241e-13`.
  pub const root3_f32_min

  // Use `internal.root3_f64_epsilon` for the declared value `6.0554544523933429e-06`.
  pub const root3_f64_epsilon

  // Use `internal.root3_f64_max` for the declared value `5.6438030941222897e+102`.
  pub const root3_f64_max

  // Use `internal.root3_f64_min` for the declared value `2.8126442852362996e-103`.
  pub const root3_f64_min

  // Use `internal.root3_sflt_epsilon` for the declared value `7.8745065618429588e-02`.
  pub const root3_sflt_epsilon

  // Use `internal.root4_f32_epsilon` for the declared value `1.8581361171917516e-02`.
  pub const root4_f32_epsilon

  // Use `internal.root4_f32_max` for the declared value `4.2949672319999986e+09`.
  pub const root4_f32_max

  // Use `internal.root4_f32_min` for the declared value `3.2927225399135965e-10`.
  pub const root4_f32_min

  // Use `internal.root4_f64_epsilon` for the declared value `1.2207031250000000e-04`.
  pub const root4_f64_epsilon

  // Use `internal.root4_f64_max` for the declared value `1.1579208923731620e+77`.
  pub const root4_f64_max

  // Use `internal.root4_f64_min` for the declared value `1.2213386697554620e-77`.
  pub const root4_f64_min

  // Use `internal.root4_sflt_epsilon` for the declared value `1.4865088937534013e-01`.
  pub const root4_sflt_epsilon

  // Use `internal.root5_f32_epsilon` for the declared value `4.1234622211652937e-02`.
  pub const root5_f32_epsilon

  // Use `internal.root5_f32_max` for the declared value `5.0859007855960041e+07`.
  pub const root5_f32_max

  // Use `internal.root5_f32_min` for the declared value `2.5944428542140822e-08`.
  pub const root5_f32_min

  // Use `internal.root5_f64_epsilon` for the declared value `7.4009597974140505e-04`.
  pub const root5_f64_epsilon

  // Use `internal.root5_f64_max` for the declared value `4.4765466227572707e+61`.
  pub const root5_f64_max

  // Use `internal.root5_f64_min` for the declared value `2.9476022969691763e-62`.
  pub const root5_f64_min

  // Use `internal.root5_sflt_epsilon` for the declared value `2.1763764082403100e-01`.
  pub const root5_sflt_epsilon

  // Use `internal.root6_f32_epsilon` for the declared value `7.0153878019335827e-02`.
  pub const root6_f32_epsilon

  // Use `internal.root6_f32_max` for the declared value `2.6422459233807749e+06`.
  pub const root6_f32_max

  // Use `internal.root6_f32_min` for the declared value `4.7683715820312542e-07`.
  pub const root6_f32_min

  // Use `internal.root6_f64_epsilon` for the declared value `2.4607833005759251e-03`.
  pub const root6_f64_epsilon

  // Use `internal.root6_f64_max` for the declared value `2.3756689782295612e+51`.
  pub const root6_f64_max

  // Use `internal.root6_f64_min` for the declared value `5.3034368905798218e-52`.
  pub const root6_f64_min

  // Use `internal.root6_sflt_epsilon` for the declared value `2.8061551207734325e-01`.
  pub const root6_sflt_epsilon

  // Use `internal.sflt_epsilon` for the declared value `4.8828125000000000e-04`.
  pub const sflt_epsilon

  // Use `internal.sqrt_f32_epsilon` for the declared value `3.4526698300124393e-04`.
  pub const sqrt_f32_epsilon

  // Use `internal.sqrt_f32_max` for the declared value `1.8446743523953730e+19`.
  pub const sqrt_f32_max

  // Use `internal.sqrt_f32_min` for the declared value `1.0842021724855044e-19`.
  pub const sqrt_f32_min

  // Use `internal.sqrt_f64_epsilon` for the declared value `1.4901161193847656e-08`.
  pub const sqrt_f64_epsilon

  // Use `internal.sqrt_f64_max` for the declared value `1.3407807929942596e+154`.
  pub const sqrt_f64_max

  // Use `internal.sqrt_f64_min` for the declared value `1.4916681462400413e-154`.
  pub const sqrt_f64_min

  // Use `internal.sqrt_sflt_epsilon` for the declared value `2.2097086912079612e-02`.
  pub const sqrt_sflt_epsilon

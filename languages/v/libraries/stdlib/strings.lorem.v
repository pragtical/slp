// Use `import strings.lorem` for lorem support. The module provides `generate` and `LoremCfg`.
module lorem

  // lorum - pseudo-random text using a Markov chain built from
  // one of several embedded corpora. It produces structured output in the
  // form of paragraphs and sentences, with configurable parameters for:
  //
  // - Markov order (n-gram size)
  // - Words per sentence
  // - Sentences per paragraph
  // - Paragraph count
  // - Optional seed phrases and RNG seed
  // - Optional corpus selection
  //
  pub fn generate(cfg LoremCfg) string

  // LoremCfg
  // - `corpus_name` random if not specified
  // - `seed_text`   random if not specified
  // - `rng_seed`    random if not specified
  pub struct LoremCfg {
  pub:
    // Corpus name of `LoremCfg`. Example initializer: `corpus_name: 'bard'`. Used by `generate()`.
    corpus_name string

    // Defaults to `2` when omitted from the `LoremCfg` initializer.
    markov_order int

    // Defaults to `3` when omitted from the `LoremCfg` initializer.
    paragraphs int
    // Rng seed of `LoremCfg`. Example initializer: `rng_seed: 12345`. Used by `generate()`.
    rng_seed int
    // Seed text of `LoremCfg`. Used by `generate()`.
    seed_text string

    // Defaults to `5` when omitted from the `LoremCfg` initializer.
    sentences_per_paragraph int

    // Defaults to `10` when omitted from the `LoremCfg` initializer.
    words_per_sentence int
  }

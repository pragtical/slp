const std = @import("std");

/// Access `std.os.windows.crypt32` after `const std = @import("std");`.
pub const crypt32 = struct {

  /// Use `std.os.windows.crypt32.HCRYPTPROV_LEGACY` from `std.os.windows.crypt32`. Defined as `enum(usize) { NULL = 0 }`.
  pub const HCRYPTPROV_LEGACY = enum(usize) { NULL = 0 };

  /// Use `std.os.windows.crypt32.CERT_INFO` from `std.os.windows.crypt32`. Defined as `*opaque {}`.
  pub const CERT_INFO = *opaque {};

  /// The `std.os.windows.crypt32.CTL_USAGE` struct in `std.os.windows.crypt32`.
  pub const CTL_USAGE = struct {

    /// Field of `std.os.windows.crypt32.CTL_USAGE` with type `DWORD`.
    cUsageIdentifier: DWORD,

    /// Field of `std.os.windows.crypt32.CTL_USAGE` with type `[*]const LPCSTR`.
    rgpszUsageIdentifier: [*]const LPCSTR,
  };

  /// Use `std.os.windows.crypt32.CERT_ENHKEY_USAGE` from `std.os.windows.crypt32`. Defined as `CTL_USAGE`.
  pub const CERT_ENHKEY_USAGE = CTL_USAGE;

  /// The `std.os.windows.crypt32.ENCODING` enum in `std.os.windows.crypt32`.
  pub const ENCODING = enum {

    /// Use `.UNSPECIFIED` when a `std.os.windows.crypt32.ENCODING` value is expected.
    UNSPECIFIED,

    /// Use `.ASN` when a `std.os.windows.crypt32.ENCODING` value is expected.
    ASN,

    /// Use `.NDR` when a `std.os.windows.crypt32.ENCODING` value is expected.
    NDR,

    /// The `std.os.windows.crypt32.ENCODING.TYPE` struct in `std.os.windows.crypt32.ENCODING`.
    pub const TYPE = struct {

      /// Field of `std.os.windows.crypt32.ENCODING.TYPE` with type `ENCODING`. Defaults to `.UNSPECIFIED`.
      CERT: ENCODING,

      /// Field of `std.os.windows.crypt32.ENCODING.TYPE` with type `ENCODING`. Defaults to `.UNSPECIFIED`.
      CMSG: ENCODING,
    };
  };

  /// Use `std.os.windows.crypt32.HCERTSTORE` from `std.os.windows.crypt32`. Defined as `*opaque {}`.
  pub const HCERTSTORE = *opaque {};

  /// The `std.os.windows.crypt32.CERT_CONTEXT` struct in `std.os.windows.crypt32`.
  pub const CERT_CONTEXT = struct {

    /// Field of `std.os.windows.crypt32.CERT_CONTEXT` with type `ENCODING.TYPE`.
    dwCertEncodingType: ENCODING.TYPE,

    /// Field of `std.os.windows.crypt32.CERT_CONTEXT` with type `[*]BYTE`.
    pbCertEncoded: [*]BYTE,

    /// Field of `std.os.windows.crypt32.CERT_CONTEXT` with type `DWORD`.
    cbCertEncoded: DWORD,

    /// Field of `std.os.windows.crypt32.CERT_CONTEXT` with type `CERT_INFO`.
    pCertInfo: CERT_INFO,

    /// Field of `std.os.windows.crypt32.CERT_CONTEXT` with type `HCERTSTORE`.
    hCertStore: HCERTSTORE,
  };

  /// The `std.os.windows.crypt32.CERT_STORE` struct in `std.os.windows.crypt32`.
  pub const CERT_STORE = struct {

    /// The `std.os.windows.crypt32.CERT_STORE.PROV` enum in `std.os.windows.crypt32.CERT_STORE`.
    pub const PROV = enum {

      /// Use `.MSG` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      MSG,

      /// Use `.MEMORY` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      MEMORY,

      /// Use `.FILE` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      FILE,

      /// Use `.REG` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      REG,

      /// Use `.PKCS7` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      PKCS7,

      /// Use `.SERIALIZED` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      SERIALIZED,

      /// Use `.FILENAME_A` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      FILENAME_A,

      /// Use `.FILENAME_W` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      FILENAME_W,

      /// Use `.SYSTEM_A` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      SYSTEM_A,

      /// Use `.SYSTEM_W` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      SYSTEM_W,

      /// Use `.COLLECTION` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      COLLECTION,

      /// Use `.SYSTEM_REGISTRY_A` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      SYSTEM_REGISTRY_A,

      /// Use `.SYSTEM_REGISTRY_W` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      SYSTEM_REGISTRY_W,

      /// Use `.PHYSICAL_W` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      PHYSICAL_W,

      /// Use `.SMART_CARD_W` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      SMART_CARD_W,

      /// Use `.LDAP_W` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      LDAP_W,

      /// Use `.PKCS12` when a `std.os.windows.crypt32.CERT_STORE.PROV` value is expected.
      PKCS12,

      /// Call `std.os.windows.crypt32.CERT_STORE.PROV.fromString(str: LPCSTR)`. The result type is `PROV`.
      pub fn fromString(str: LPCSTR) PROV { unreachable; }
    };

    /// The `std.os.windows.crypt32.CERT_STORE.FLAG` struct in `std.os.windows.crypt32.CERT_STORE`.
    pub const FLAG = struct {

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      NO_CRYPT_RELEASE: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      SET_LOCALIZED_NAME: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      DEFER_CLOSE_UNTIL_LAST_FREE: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `u1`. Defaults to `0`.
      Reserved3: u1,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      DELETE: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      UNSAFE_PHYSICAL: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      SHARE_STORE: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      SHARE_CONTEXT: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      MANIFOLD: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      ENUM_ARCHIVED: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      UPDATE_KEYID: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      BACKUP_RESTORE: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      MAXIMUM_ALLOWED: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      CREATE_NEW: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      OPEN_EXISTING: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `bool`. Defaults to `false`.
      READONLY: bool,

      /// Field of `std.os.windows.crypt32.CERT_STORE.FLAG` with type `u16`. Defaults to `0`.
      Reserved16: u16,
    };

    /// The `std.os.windows.crypt32.CERT_STORE.ADD` enum in `std.os.windows.crypt32.CERT_STORE`.
    pub const ADD = enum {

      /// Use `.NEW` when a `std.os.windows.crypt32.CERT_STORE.ADD` value is expected.
      NEW,

      /// Use `.USE_EXISTING` when a `std.os.windows.crypt32.CERT_STORE.ADD` value is expected.
      USE_EXISTING,

      /// Use `.REPLACE_EXISTING` when a `std.os.windows.crypt32.CERT_STORE.ADD` value is expected.
      REPLACE_EXISTING,

      /// Use `.ALWAYS` when a `std.os.windows.crypt32.CERT_STORE.ADD` value is expected.
      ALWAYS,

      /// Use `.REPLACE_EXISTING_INHERIT_PROPERTIES` when a `std.os.windows.crypt32.CERT_STORE.ADD` value is expected.
      REPLACE_EXISTING_INHERIT_PROPERTIES,

      /// Use `.REWER` when a `std.os.windows.crypt32.CERT_STORE.ADD` value is expected.
      REWER,

      /// Use `.NEWER_INHERIT_PROPERTIES` when a `std.os.windows.crypt32.CERT_STORE.ADD` value is expected.
      NEWER_INHERIT_PROPERTIES,
    };
  };

  /// The `std.os.windows.crypt32.CERT_CLOSE_STORE_FLAG` struct in `std.os.windows.crypt32`.
  pub const CERT_CLOSE_STORE_FLAG = struct {

    /// Field of `std.os.windows.crypt32.CERT_CLOSE_STORE_FLAG` with type `bool`. Defaults to `false`.
    FORCE: bool,

    /// Field of `std.os.windows.crypt32.CERT_CLOSE_STORE_FLAG` with type `bool`. Defaults to `false`.
    CHECK: bool,

    /// Field of `std.os.windows.crypt32.CERT_CLOSE_STORE_FLAG` with type `u30`. Defaults to `0`.
    Reserved2: u30,
  };

  /// The `std.os.windows.crypt32.HCERTCHAINENGINE` enum in `std.os.windows.crypt32`.
  pub const HCERTCHAINENGINE = enum {

    /// Use `.CURRENT_USER` when a `std.os.windows.crypt32.HCERTCHAINENGINE` value is expected.
    CURRENT_USER,

    /// Use `.LOCAL_MACHINE` when a `std.os.windows.crypt32.HCERTCHAINENGINE` value is expected.
    LOCAL_MACHINE,

    /// Use `.SERIAL_LOCAL_MACHINE` when a `std.os.windows.crypt32.HCERTCHAINENGINE` value is expected.
    SERIAL_LOCAL_MACHINE,

    /// Call `std.os.windows.crypt32.HCERTCHAINENGINE.fromHandle(handle: HANDLE)`. The result type is `HCERTCHAINENGINE`.
    pub fn fromHandle(handle: HANDLE) HCERTCHAINENGINE { unreachable; }
  };

  /// The `std.os.windows.crypt32.CERT_CHAIN` struct in `std.os.windows.crypt32`.
  pub const CERT_CHAIN = struct {

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    CACHE_END_CERT: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    THREAD_STORE_SYNC: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    CACHE_ONLY_URL_RETRIEVAL: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    USE_LOCAL_MACHINE_STORE: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    ENABLE_CACHE_AUTO_UPDATE: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    ENABLE_SHARE_STORE: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `u20`. Defaults to `0`.
    Reserved6: u20,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    REVOCATION_CHECK_OCSP_CERT: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    REVOCATION_ACCUMULATIVE_TIMEOUT: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    REVOCATION_CHECK_END_CERT: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    REVOCATION_CHECK_CHAIN: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    REVOCATION_CHECK_CHAIN_EXCLUDE_ROOT: bool,

    /// Field of `std.os.windows.crypt32.CERT_CHAIN` with type `bool`. Defaults to `false`.
    REVOCATION_CHECK_CACHE_ONLY: bool,

    /// Use `std.os.windows.crypt32.CERT_CHAIN.CONTEXT` from `std.os.windows.crypt32.CERT_CHAIN`. Defined as `opaque {}`.
    pub const CONTEXT = opaque {};

    /// The `std.os.windows.crypt32.CERT_CHAIN.USAGE_MATCH` struct in `std.os.windows.crypt32.CERT_CHAIN`.
    pub const USAGE_MATCH = struct {

      /// Field of `std.os.windows.crypt32.CERT_CHAIN.USAGE_MATCH` with type `TYPE`.
      dwType: TYPE,

      /// Field of `std.os.windows.crypt32.CERT_CHAIN.USAGE_MATCH` with type `CERT_ENHKEY_USAGE`.
      Usage: CERT_ENHKEY_USAGE,

      /// Use `std.os.windows.crypt32.CERT_CHAIN.USAGE_MATCH.TYPE` from `std.os.windows.crypt32.CERT_CHAIN.USAGE_MATCH`. Defined as `enum(DWORD) { AND = 0x00000000, OR = 0x00000001, _ }`.
      pub const TYPE = enum(DWORD) { AND = 0x00000000, OR = 0x00000001, _ };
    };

    /// The `std.os.windows.crypt32.CERT_CHAIN.PARA` struct in `std.os.windows.crypt32.CERT_CHAIN`.
    pub const PARA = struct {

      /// Field of `std.os.windows.crypt32.CERT_CHAIN.PARA` with type `DWORD`. Defaults to `@sizeOf(PARA)`.
      cbSize: DWORD,

      /// Field of `std.os.windows.crypt32.CERT_CHAIN.PARA` with type `USAGE_MATCH`.
      RequestedUsage: USAGE_MATCH,
    };

    /// The `std.os.windows.crypt32.CERT_CHAIN.POLICY` enum in `std.os.windows.crypt32.CERT_CHAIN`.
    pub const POLICY = enum {

      /// Use `.BASE` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      BASE,

      /// Use `.AUTHENTICODE` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      AUTHENTICODE,

      /// Use `.AUTHENTICODE_TS` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      AUTHENTICODE_TS,

      /// Use `.SSL` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      SSL,

      /// Use `.BASIC_CONSTRAINTS` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      BASIC_CONSTRAINTS,

      /// Use `.NT_AUTH` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      NT_AUTH,

      /// Use `.MICROSOFT_ROOT` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      MICROSOFT_ROOT,

      /// Use `.EV` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      EV,

      /// Use `.SSL_F12` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      SSL_F12,

      /// Use `.SSL_HPKP_HEADER` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      SSL_HPKP_HEADER,

      /// Use `.THIRD_PARTY_ROOT` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      THIRD_PARTY_ROOT,

      /// Use `.SSL_KEY_PIN` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      SSL_KEY_PIN,

      /// Use `.CT` when a `std.os.windows.crypt32.CERT_CHAIN.POLICY` value is expected.
      CT,

      /// Call `std.os.windows.crypt32.CERT_CHAIN.POLICY.fromString(str: LPCSTR)`. The result type is `POLICY`.
      pub fn fromString(str: LPCSTR) POLICY { unreachable; }

      /// The `std.os.windows.crypt32.CERT_CHAIN.POLICY.PARA` struct in `std.os.windows.crypt32.CERT_CHAIN.POLICY`.
      pub const PARA = struct {

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.PARA` with type `DWORD`. Defaults to `@sizeOf(POLICY.PARA)`.
        cbSize: DWORD,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.PARA` with type `FLAG`.
        dwFlags: FLAG,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.PARA` with type `?*anyopaque`.
        pvExtraPolicyPara: ?*anyopaque,
      };

      /// The `std.os.windows.crypt32.CERT_CHAIN.POLICY.STATUS` struct in `std.os.windows.crypt32.CERT_CHAIN.POLICY`.
      pub const STATUS = struct {

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.STATUS` with type `DWORD`. Defaults to `@sizeOf(STATUS)`.
        cbSize: DWORD,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.STATUS` with type `windows.Win32Error`.
        dwError: windows.Win32Error,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.STATUS` with type `LONG`.
        lChainIndex: LONG,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.STATUS` with type `LONG`.
        lElementIndex: LONG,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.STATUS` with type `?*anyopaque`.
        pvExtraPolicyStatus: ?*anyopaque,
      };

      /// The `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` struct in `std.os.windows.crypt32.CERT_CHAIN.POLICY`.
      pub const FLAG = struct {

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_NOT_TIME_VALID: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_CTL_NOT_TIME_VALID: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_NOT_TIME_NESTED: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_INVALID_BASIC_CONSTRAINTS: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        ALLOW_UNKNOWN_CA: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_WRONG_USAGE: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_INVALID_NAME: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_INVALID_POLICY: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_END_REV_UNKNOWN: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_CTL_SIGNER_REV_UNKNOWN: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_CA_REV_UNKNOWN: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_ROOT_REV_UNKNOWN: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_PEER_TRUST: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_NOT_SUPPORTED_CRITICAL_EXT: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        TRUST_TESTROOT: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        ALLOW_TESTROOT: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `u11`. Defaults to `0`.
        Reserved16: u11,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `bool`. Defaults to `false`.
        IGNORE_WEAK_SIGNATURE: bool,

        /// Field of `std.os.windows.crypt32.CERT_CHAIN.POLICY.FLAG` with type `u4`. Defaults to `0`.
        Reserved28: u4,
      };
    };
  };

  /// The `std.os.windows.crypt32.HTTPSPolicyCallbackData` struct in `std.os.windows.crypt32`.
  pub const HTTPSPolicyCallbackData = struct {

    /// Field of `std.os.windows.crypt32.HTTPSPolicyCallbackData` with type `DWORD`. Defaults to `@sizeOf(HTTPSPolicyCallbackData)`.
    cbSize: DWORD,

    /// Field of `std.os.windows.crypt32.HTTPSPolicyCallbackData` with type `AUTHTYPE`.
    dwAuthType: AUTHTYPE,

    /// Field of `std.os.windows.crypt32.HTTPSPolicyCallbackData` with type `DWORD`. Defaults to `0`.
    fdwChecks: DWORD,

    /// Field of `std.os.windows.crypt32.HTTPSPolicyCallbackData` with type `?LPCWSTR`. Defaults to `null`.
    pwszServerName: ?LPCWSTR,

    /// Use `std.os.windows.crypt32.HTTPSPolicyCallbackData.AUTHTYPE` from `std.os.windows.crypt32.HTTPSPolicyCallbackData`. Defined as `enum(DWORD) { CLIENT = 1, SERVER = 2, _ }`.
    pub const AUTHTYPE = enum(DWORD) { CLIENT = 1, SERVER = 2, _ };
  };
};

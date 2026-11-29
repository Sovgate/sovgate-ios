// Official Sovgate iOS SDK. Coming soon.
//
// This first release reads a Sovgate API key: which kind it is and which mode
// it works in.

/// The kind of a Sovgate API key.
public enum SovgateKeyKind: Equatable {
    /// `sov_pk_…`: public by design, for apps and web pages.
    case publishable
    /// `sov_sk_…`: full reach, for your servers only.
    case secret
    /// `sov_rk_…`: a secret key limited to the resources it lists.
    case restricted
}

/// The mode a key works in.
public enum SovgateMode: Equatable {
    /// Real payments.
    case live
    /// Test payments only.
    case test
}

/// Reads Sovgate API keys.
public enum SovgateKey {
    /// Reads a key's kind and mode from its prefix, or `nil` when it isn't a
    /// Sovgate API key.
    public static func parse(_ key: String) -> (kind: SovgateKeyKind, mode: SovgateMode)? {
        guard key.hasPrefix("sov_") else { return nil }
        let rest = key.dropFirst(4)
        let kind: SovgateKeyKind
        if rest.hasPrefix("pk_") {
            kind = .publishable
        } else if rest.hasPrefix("sk_") {
            kind = .secret
        } else if rest.hasPrefix("rk_") {
            kind = .restricted
        } else {
            return nil
        }
        let afterKind = rest.dropFirst(3)
        let mode: SovgateMode
        if afterKind.hasPrefix("live_") {
            mode = .live
        } else if afterKind.hasPrefix("test_") {
            mode = .test
        } else {
            return nil
        }
        guard afterKind.count > 5 else { return nil }
        return (kind: kind, mode: mode)
    }
}

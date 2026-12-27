public import Box_Types_1
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLinkOtpWritableAllowlist: Hashable, Sendable, JSON.Coded {
        public let mode: Box.SharedLinkOtpWritableAllowlist.Mode
        public var allowlist: [Box.SharedLinkOtpAllowlistEntryWritable]

        public init(allowlist: [Box.SharedLinkOtpAllowlistEntryWritable]) {
            self.allowlist = allowlist
            self.mode = .allowlist
        }

        private init(mode: Box.SharedLinkOtpWritableAllowlist.Mode, allowlist: [Box.SharedLinkOtpAllowlistEntryWritable]) {
            self.mode = mode
            self.allowlist = allowlist
        }
    }
}

extension Box.SharedLinkOtpWritableAllowlist.Mode {
    public var description: String { rawValue }
}

extension Box.SharedLinkOtpWritableAllowlist {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowlist
    }
}
